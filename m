Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998752;
	b=KULufGEwukNukdafmHa5UVOWoOX9YuM2sUlutPmfG0gkWXIT41ov/14LqZOboVS5KGEP
	 TCpIVgBPfsRl2BMIiofsnr4DJdfFnCi+LoW+i15gTcGeJLd8WDj+sh767LtPr2GVzww2a
	 Cupl38ZLc/QO+cLSKH0asDXuzF4fB4I2c1v9+L73wgMK7+G0TkXQ5WUZGbJaESFF2gEC7
	 aHFD2ipyKT4W9jKfJ0oOsLIKDZJYsZ+mOzhY9Jp21Ri4dwt7N14eWYIB05cktrn64WDUU
	 N/EN8ikbPL3WEtItAmfBjNTXZyJm0I89Bmftit8D2m2VH+YDSqvwfWLHMHKDmr927Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998752;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=m0he+QPFLSePd9hmwK1CZsTRzY+vkYCppWpy5YW7niU=;
	b=emiJnIvK2XlQMMAT8C6sQPvxv0FjhpgngcFV9Gv5dw8p2YFEW/QvXRa/wGjW2p9X5mdw
	 DTJdUfUdQT5+bw1O6lLsK6jz5E7qd3MRhVXsVilmSY4TZb1DxOOf7jkQTZW7YsDjZFvn7
	 zCGUWl3c++C3uB2gSu8D1k7RW0JfBFY92hKd+bABAGd3aUhepVn+0DK6kWExJMvVPHmU3
	 BnReVVwjaEdUy6+tT1xIAt7+wW7LyNp2paaXQqiAoh0L9Q8QeWK1NwMHOtXP2QDpGaEMk
	 4sUA+Fl5KdN30Wrz5ZJoA1avyuWUvCfJ+L3T2vys4ZlaULDaiLgGdgrkKcBPoHsbhiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fta4BpVo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mg2PJcjx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C786F606A691
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C786F606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fta4BpVo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mg2PJcjx
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8po9A904612
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:19:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m0he+QPFLSePd9hmwK1CZsTRzY+vkYCppWpy5YW7niU=; b=Fta4BpVoOLpj3DoR
	yCqnq28TCb0SboBukQfPUZ+42uqyILyAfqQJuKVJZHnQ0NxGxyHidHSBshtvTZYT
	i5rdN+EnDhC64hZILb8PkwGNo6yS7GJ2Yz6D1D/A8k7VHzyV3lhK9e+CHPbut+cJ
	oNAO1A7ngpohiLkTJIx4bOjsoFrJbfSlfBfIcfeZLSqVkkxx8gJckspqILTwaczQ
	Gbji3gERW07R+qHn+FceKmE9NZEYU0jXaQhE4SqVAq44p0H/mlIFfszOctCA35bs
	NfczYksQkVmjakAR6q0OUirMLQccAdhCjiR4OyrMxdj9vEWdVq1Anue0TEAfUnxg
	1+k47g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpaqyw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:19:09 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso1570148b3a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998749; x=1797603549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m0he+QPFLSePd9hmwK1CZsTRzY+vkYCppWpy5YW7niU=;
        b=Mg2PJcjxFyiCysoDDU+xnYm/KxfCV1d3DtIhSxtHzzoh2+xRcOv/00CXNgMgZyT5F9
         TG7V4rC7sB6stK1X+dQtrNfHcTREBvK/DS3ZStl4x6q0PSVwZ/EBb1NcuibXghfaHwN6
         qJZ3+5O/Ho8pYj5J1dNQKcdLsgZEa2aNUAp1y4Gy9mF5exQnaGxb8sLTqP6LxPb2kT91
         h5wS+HGjQ+LApbT2nt8k4uDVPtb0ruHGdmqTKk1I3uBjU5rTsOSHRrMQI5GPF5VVHCEf
         oC2oDcl4RZ6hojF91u8aMjZwF6CHlQbbul31FtS7MH+ciX2yvOTlTibfqBZjLcLOV4Eh
         IAgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998749; x=1797603549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m0he+QPFLSePd9hmwK1CZsTRzY+vkYCppWpy5YW7niU=;
        b=CohepI6HTdZMK+od3HQXAtqgFIpN4YzkgprEmboqCmwpHaowHbdynnAs3E/M9C+XwE
         yR8olTDPmeYGJmy71sY9u+OjFCgbksAlGHQNIDsfPboJHJxtrAIuJOPP/rYKCWfToKGO
         hYBInZAR2C8IvijgfPeIrbVu3PzySxLN20ncwuuaTjXNDiDtX9sCjQD4UuSume16j5EA
         8G1Ct61i1ghUco5yfBKZrA7KaZkbJd2SO01hzlyNHVXkiAJb7SjFhoXo6VsWgMZVu02T
         BgjtMoFe1GCpkTJhhQWkbwzFKUxvYzTu10hoSkztw8WdLAgYvjnE692kaKXseFtgIgpm
         o3lA==
X-Gm-Message-State: AB4q+uGJE0BrqYkleEOtW8CtYFPXSP1tUKe2C4TWlNmVwip1qr6Lbwon
	4vsC3AHyfINHBM8s8f3FIzbiPq93Ysrnr7DyakTTYRlgsf43HXozbT6R/SHQbdC4yRi+YBq73pZ
	eCoNowRjrOZ4Finbcobh4AqP3t4G6aCqzTmRDaYRZU1F96w7I1ETSf/ZMHK01jGxeqWBD
X-Gm-Gg: AZFdTZfPU3DVo9KOzXebOmiQa/y4kGpMx053/6ObU68R6jSFxsXJPOZyYpyLxykTSWN
	jDBHjH2NM47NbAVQgabQAzGdLF7bqHFGguQnwi0a5R4aV/yxwBexkDf2P/3ene9Ry6eIQKmLUnL
	vGTbjmzK5QwRPEeZuq363CRjdJAeP1cnGsAxlRwcGizDU+pg7dErj/rSlltjfo5QSHCfaFZe1ky
	h86i+SSPSy/PAWi2qCCwDhQF9n5Unzkp2yVqwxopVxzOk7KlvQI1LX3AgxLrH6tRxk6gaNmL9kK
	cAkAYZMjJUiACaePztWNvLdb7UNTqIYxcEwQqT3Q8e4w0EDFf/jNkFf6cZgC8Ot2v7fM3hforhM
	Dynqt8ebsR5JwxGKrucm/vdqW2q88d4n6glW/3mvM04A3nYLMOnw8YD3pKJrx/AdwTiU8d0SSQv
	/v8BL7VkLr
X-Received: by 2002:a05:6a00:1408:b0:8b1:e8dc:c894 with SMTP id d2e1a72fcca58-8e7c469c24fmr2945902b3a.5.1796998748620;
        Fri, 11 Dec 2026 06:19:08 -0800 (PST)
X-Received: by 2002:a05:6a00:1408:b0:8b1:e8dc:c894 with SMTP id d2e1a72fcca58-8e7c469c24fmr2945843b3a.5.1796998748036;
        Fri, 11 Dec 2026 06:19:08 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a1e24sm1897141b3a.10.2026.12.11.06.19.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:19:07 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:48:49 +0530
Subject: [PATCH v5 3/3] arm64: dts: qcom: glymur: Add SPEL node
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
Message-Id: <20261211-qcom_spel_driver_upstream-v5-3-0224cd457550@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
In-Reply-To: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998730; l=1198;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=lqaA7zaXycrwfdcUL1gQS7G5xe8tsgeoWJjBlPG/qlA=;
 b=mZSgF3+FDOAA/CFrD9BOvlNIRKbniG9kw0as87f6PBadfG9kAlcpLam4W9YSTpQXG55nVViEq
 US7cxhoQsH/CkhGBOF1Srsj7eFRIwDij8wHzG88/RokW5Y1TdiFM2Lz
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX07LAOH+11KQ8
 +WzdDHVC1Nu5X02nejzdbfJAn42B8I3VhSHa0wGDswPoosXMFTHlr5YHlkNL62Tbg2PUUB9/UTK
 gc6OOTBbymjaHVjlEnZyxnnjKO+jknA=
X-Proofpoint-GUID: sf5QBjJwnFc6QDwys8cWRpWLqq40qJwi
X-Proofpoint-ORIG-GUID: sf5QBjJwnFc6QDwys8cWRpWLqq40qJwi
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c065d cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=O8dm-XbEgrUGq90DOXoA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXxFzJijxiloly
 2sXuBTXam/v8Injo+2G8awmn/S/F1hzcmWuLsEdq5UxlK0iEgDYv/w+9XCAz4QDNia47DDqMJOO
 zjSmds8aCelBQQ7HUAnkZzUbjQMJP4pdGJ3m9FS0VDw00++0LBb2tMwI3Eem4fvD4xPgZZNBix7
 yCpfbsVlQOMuiVU5kUnkP05RIw4GyNWa4U+0dZn1OHmyR/OgOsdn1FU0rEajjJanS80TpRBWqHg
 cLP273bT6qHG4FLyruCgll8TNcCJYe3vKmlN1R1ZFLr4paskeIEcHtfJOqEAebStKvUw7B0YJpG
 8FS/KHsUAsA9B+a0bP5vd/GOyAFVgQkcKfoSJf7iLg02LNlF48HQkPDogCLuy2sIJfAoOtXeJkt
 kUcKPbo2b/Hm1DKVjldPPzNWgIJRVzHiUah/VlZXkpFVkQhSmAp8Fxm/GxUrb2LjRf+Sdjm+THg
 uS2JISiblqm+3F5ZNHw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
based power monitoring and limiting capabilities for various power
domains including System, SoC, CPU clusters, GPU, and various other
subsystems for glymur.

Add the power-limits node so the qcom_spel driver can bind to it via
the qcom,glymur-spel compatible.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 9cb7506656fb..a4dfa01e55f0 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -6302,6 +6302,16 @@ spmi_bus2: spmi@c448000 {
 			};
 		};
 
+		power-limits@ef3b000 {
+			compatible = "qcom,glymur-spel";
+			reg = <0x0 0x0ef3b000 0x0 0x1000>,
+			      <0x0 0x0ef3d000 0x0 0x1000>,
+			      <0x0 0x0ef3e000 0x0 0x1000>;
+			reg-names = "config",
+				    "constraints",
+				    "nodes";
+		};
+
 		tlmm: pinctrl@f100000 {
 			compatible = "qcom,glymur-tlmm";
 			reg = <0x0 0x0f100000 0x0 0xf00000>;

-- 
2.43.0

