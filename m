Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929502;
	b=ungalLMoc7+fztTwC6AUMASlAFoeppGYatgwjXtbKd38yrLzxgdxg4sRgUD+U3UQiySf
	 NF4/DLLDzvVGIzHvA+UjeuonAuo1f1IZCG/LSE9Bms+o6/xNZwGv1Q74d2LY9H1x4GhY3
	 FWoANj48pW06L2mEOILr/kJwa1ZJrBsM5WYV2ymBsa9tJOo4/wjo3CKJ6o/RI1oM0Noo1
	 3AAFrZ/XrehjHS5Z69Dujh3s+V+YoNYwVfLrPz0OJ6RIxdsznsuqDnN8BuDtXgiGtHHCg
	 Mzy8GNPUh8HfX6/FnH/8FDCsKeMzfUdeu7w2PjzRTO9bFDHdq6NMydbmUluC4ehlSPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929502;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HWhsNwQBX0dGY9CBEVN+9o0FxfS4qf0dSoepadYw0kY=;
	b=smzu4qNMpifxKON462g5BKMaz9KBnVTvhEAjaxMwyw+mCXJCYVJXGZR2Co7iAeAoRcDW
	 RszR/iEJsrY1d2SxITrEjOLcEEi2YaBDa4tOwlMfk/5sS/HoHF6d9P8skqS//V+WJz8kV
	 BEcjILf2oq3BGOLbAfvuOotL0qpBRm2wlhOtek1Y8O+LZp4Zbx3j6Ci4c5znDioFrzXW7
	 c9YD3LLLgRAe+3lelxE2VMCsiaLQixzKW/75C7vD4uRQCf2MCvha3hDWlxtPmHQB78WZ3
	 z3x/yL0jMk3rPMM0IDDBFNgi8F7YJN6HuCIe3Y7ZyPG9RfrqkDwIZjI6hq6PZT0T+sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R22X3gwA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fkqicYOC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5262606A333
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 08:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5262606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R22X3gwA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fkqicYOC
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5V3XQ1518778
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 08:51:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HWhsNwQBX0dGY9CBEVN+9o0FxfS4qf0dSoepadYw0kY=; b=R22X3gwAUySE0Jsk
	WLKp3zbvK9x05A6Ol+BzIs684jGa78ey+ic3Q985W/TlQIcCgY949YbhYy+sIQKm
	ggyHyXG/kokVsOORAiKQ9/ib+DXxdif83ullCMcZqT7BI0FiCwJ/JikDQYIMeLU6
	RNUF5aCcJQQkC5bKBorvWY/RbiwKpK8JgVSfxksfhCrOMb+26aFZc9ctwgtJCpIL
	B56JEePwR/DR5C7WvU1gB0RySz6cLOZeVyvKedMFY7wqWw40SDGDjmY/Mu/YxXoy
	ug/q9zyB8aPVjoAjoyYK+yYVreHCwlTatL099HqAf3meI3C+lUh7RjJTv22CUanV
	mI/VbQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvat0rq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 08:51:40 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f23cefc9deso468729b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 00:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797929500; x=1798534300; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWhsNwQBX0dGY9CBEVN+9o0FxfS4qf0dSoepadYw0kY=;
        b=fkqicYOCSc4P6IdAbzLbTTJd8oM6sD7WWjbWRP9T0DNedLPXWUqD2dwjANc58lQxwH
         gJWHDbwi2FfBwju3X3kxRbTNlueH8wqo/VI5/ltDdIFdDOL9MORBkF4rlwfIqoe/Dw+r
         h6RfBfMjRFb0cQ2qtGem1jZwG35aT0gc1MOu396cHG3sCUbh3rnnVKyTJ90v5uftaTGb
         GCUpkdpisfNytjJUuUppiM8XF7T9Or3rOFX4Cflj4nzfZsXeYV2ouoLvIVUWow0mdVHF
         pVrOcUpLxX5eDew7BKa/f2gtlKtygBBLbqwr3EBTdtbwWqHoFSlQFBYiQNjdsJM4YkTm
         tDAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929500; x=1798534300;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HWhsNwQBX0dGY9CBEVN+9o0FxfS4qf0dSoepadYw0kY=;
        b=DoToWdniXUVuNQTUF0jImCVCTudwfpQzlYLeG5WmLbfcL9R4W1TWTCYaLTkE++kJx0
         dTa1hx5de69tfzdIQgKoXbWNH6kGWEQKwgEg7JaOBHj75bMy/OK/yLaCFDf1hHeMkzIC
         4zWnt1a/KRM/DykZ9awLjuu9k9CkLvg/4pKhz/v7tfQtcmIBI9YPekwMUWFFMnpijQA6
         upDBM0UQwS7JKAJMqn+rXQDkkTO85SjgcUC05droqo8Mprh6PA1JHBN1KjJdzB+AeXuv
         HeRUnO06+2Xps6dia+nfcU2jw38GemDaSOBhEBTM/W7yml5Ngbrfv1ZvAjUKO3lGpan+
         /zjw==
X-Gm-Message-State: AB4q+uGglPlGNJlRxLWisqQ4p1w9Q+PC2itT+IKbtHVMs3bn/cLqaStC
	1dNgPZwH+Lc4rzGJdcP13r6yIf/+0qgdg0Bm8eIKUUi+9G41hRlqpu7qUfIxeAVbmUL65Dmmck+
	RjFGFFV9yJOTJOnbKs9ECmJb5sFOo2ZTpoj7d71cmsJRTc1dAbiH+vdGCdghyHCH4jXJc
X-Gm-Gg: AZFdTZc+Pgfadm7DP1eDzWnESohF0JtC2UK+bVOBF73A8UukynydlCRiSAzVVEvAfTH
	QLyQY7/bxq28DvgiGFJk8MkUxgZcGXli0gRItk3teD9rQ1o8PLRNjIYkYLX1dvnagdHAf55f53J
	AsX+nwEU/pj3pmMxUAKlGCJTNDcs3IPoXc74xwS5yc9LWvacr5pDUSe3A2IWeVvXPRNedvUQMPa
	5N1tl2JhR+umblq7LaFXY8vN0j7SpjIl/eM2n7pf8N2pwjZd/5/Py4jBGD6w7pD4+mmcKTzeE9c
	XYvRxSU8gBZIhG6baK0T8f4+mnl1ArkrM5cghT6PV4qN2szUbI7pDQ4lamiS0AnYnkJu5nPmqHl
	YcpIkqTqMClvjlToLriwLfTspm+E+c6sErfGTAtM5h7BEYHNwQVk5szh1Dcgcv51Bh02Ailo0PR
	BotTIPfRcs3lLvYVHlEzSIpf1w
X-Received: by 2002:a05:6a00:2d14:b0:8f2:3b33:59e7 with SMTP id d2e1a72fcca58-8f274e1df60mr875945b3a.25.1797929499441;
        Tue, 22 Dec 2026 00:51:39 -0800 (PST)
X-Received: by 2002:a05:6a00:2d14:b0:8f2:3b33:59e7 with SMTP id d2e1a72fcca58-8f274e1df60mr875927b3a.25.1797929498909;
        Tue, 22 Dec 2026 00:51:38 -0800 (PST)
Received: from hu-hsreedha-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm7938876b3a.35.2026.12.22.00.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:51:38 -0800 (PST)
From: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:21:19 +0530
Subject: [PATCH 3/3] arm64: dts: qcom: nord: Add vdda-qref supply to PCIe
 PHY
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-nord-pcie-vdda-qref-v1-3-3c60d7d560c5@oss.qualcomm.com>
References: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
In-Reply-To: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797929479; l=1448;
 i=hariharan.sreedhar@oss.qualcomm.com; s=20261127; h=from:subject:message-id;
 bh=TeLNfr2MbdXbtWTnBDy6u/8F82Xc2rryZZjFJmbqKNU=;
 b=YmfjsosD45gI1qOXX11t1AKef20PG6NnqiuaXeHECWRq6LzjoqWZ4wj+BfWXuf+aURw2ULM8w
 g/OMe6D+CUMBAqw5lpdFW75Z2S44JWJXSByaPatcj/sooFoTax8IvC8
X-Developer-Key: i=hariharan.sreedhar@oss.qualcomm.com; a=ed25519;
 pk=IQIpQ+cgN/94LwyXI6ZP0PWPyUZmrnRMQYkbY4j7yhs=
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a3a1c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=hTN1O8pZ8yxOeXiBAugA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX34BmR5ilwgSF
 Ai2hSKD6Ha+rDBIQ7pK/eE6gm+YhIueTp4PQ41ouWenzeB1rOJN5wt6FVJ8kXY4S0wmwr1DmjF5
 UJVI0oxQR8GyVowEL0fuxs9JHc4msJSG4vYwiaT2+R7eM0+raLHrHo34C2pdFH0BYT/K6ef5grx
 DSuDbsNoiJku1u4q9alBNBnp6hYiE+atn733uPslgS81K5Ao0ImRWJuv8OCoK6Xcw4paes8QTVO
 4FfcRZCHq8Ol+j1jHQVvTNGhAYwmEyohx7qYiesmFWXrVUVOJwo24m5Eh066djpaMJ4RLrR/Vp0
 0sV2CJb/G8jvOJZlBCNql74cjL7jjNEb0/gkrDOmdvApmKEGil5Ba6+HcPakR4WYI0tQySZVrOZ
 s+Wt5XonjOV/c01qYf3O77GLPr5i6dpTS7RHNcB1c+K3XqrB9jsTCZrw3rBNad/iMY5z8m3ybJX
 Bth/hybuew7PpTvWu1g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX68T+rxMZJqHv
 Ev23os21TmVRjRm8lqLRWv6GrUdFGFACE4XZSA5681x5Y7i5Tbr6d4YiwUpzR4asyDmR92uClT2
 MX6PTab3LWj3w5+DaUQGmbx6t8lCIlo=
X-Proofpoint-GUID: etL62q4uHfvgmeYI2J1iG81EOBu-kY_X
X-Proofpoint-ORIG-GUID: etL62q4uHfvgmeYI2J1iG81EOBu-kY_X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220018

The PCIe PHY on the Nord RRD and Ride embedded boards does not describe
the supply of the QREF block that generates the PCIe reference clock, so
the driver cannot vote for it.

Add the vdda-qref supply to the PHY node, fed from vreg_l2e_0p9 like the
PHY and PLL supplies.

Signed-off-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts | 1 +
 arch/arm64/boot/dts/qcom/nord-rrd.dts           | 1 +
 2 files changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index cc1c39a1680a..2cc20ff58321 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -631,6 +631,7 @@ &pcie_phy {
 	vdda-pll-b-supply = <&vreg_l2e_0p9>;
 	vdda-pll-c-supply = <&vreg_l2e_0p9>;
 	vdda-pll-d-supply = <&vreg_l2e_0p9>;
+	vdda-qref-supply = <&vreg_l2e_0p9>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 8606e8d17647..d5dac8f3f864 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -642,6 +642,7 @@ &pcie_phy {
 	vdda-pll-b-supply = <&vreg_l2e_0p9>;
 	vdda-pll-c-supply = <&vreg_l2e_0p9>;
 	vdda-pll-d-supply = <&vreg_l2e_0p9>;
+	vdda-qref-supply = <&vreg_l2e_0p9>;
 
 	status = "okay";
 };

-- 
2.34.1

