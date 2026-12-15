Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360719;
	b=DYY4x3aty2+M3TOEA3LmfYfMesnmF0lXLgtcbdiQMPXJJVdfgxBN2WagpjmMfrCnesMl
	 6FFE1b0mSlo6hRPv6VUZtpFQMhXC/cr8ma1+EPy/U0thek6YvOq1IT8zt/eAfMTWmw25I
	 guoKcTEdfsC/oK9vP7uYQUMJBgcHE2J21p3ekBXgPvRbnPM4HPK6mbSTYseRcL9ojikzq
	 bPLINvfVdd79Ei3Iv9FMeg84qaei9EL9gIkNukhQJkhnbkh6DkSZf7cLhnB8t52/WEcAV
	 kJs09Z/8EqvSPMu8OriFaXqCkSskqXRWtgVcYObPCrdLAL9xH1wcawEuH75nL5Rd7fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360719;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HGRqNPYhFcGEkbeeaMTucekt+O2FmCnaA1mqntNJuCw=;
	b=S1w3YNtP3AMWH3W7BhxXYbEGn6Un08GFbrk+vvnbAJ+8+IGc29B6h2RdRADMo3vpI6fW
	 I2YXJ62VXSt1B2fFaTio7XWKh9/5M0NmEAz7XoPK+juur1TnhpfG53I3b77QlUp2XM2Ac
	 9lFXrbC5kzfvPkF14unyLTIrmu57e9WgTdq0VwR201Blbk3ZQ51Oc4v8gbFLPgkoUjjD9
	 gQiOyGnbAll1LET3cA6Er5cFkAsYy/xcfIv7VfbrUNsJRKRUgy8HTGyB0OEYF+5duqRMJ
	 YlgdrLjf0xHED10X1ebMOhvpaNi12ud2r7458jiH9VvfHgj7osKDeaDB2ShoCKJrWtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="X0c/UBiQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BNCVMQ/B";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 605B6606A32E
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 605B6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X0c/UBiQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BNCVMQ/B
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFIe5sn2028731
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:51:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HGRqNPYhFcGEkbeeaMTucekt+O2FmCnaA1mqntNJuCw=; b=X0c/UBiQE8nnTlZw
	o95R3oQZgFPP5vjrKmfuCu619Pd99MxwHKV6YEYGmYoRB2Oc5Fnyra8l6Ivxo7cN
	29P9Mz2M5v2pCbohqj9ZD9pLTzTzPl2D1NbESZGk2GL1gPQep+NhUHxPhTCXvn4P
	miWT21LWfbeIFpf5NP0og0oyVXhTRXv0i20y1i5u7N1F6h3OL+m8vheaH+/6ZL6K
	vrrAWCOKz6/b55ofQOv7723XgpELoFMOMYpe5Ggb0pTzwQN0V+JSQIyPF2GwjY5u
	rkZpnmns/WKOOrgmLzUvDgWl1SbGmtAxiLuQ2YkHkcvUFBL12Kxsiq0aR7+u9xg1
	7iyQaw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f01cq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:51:58 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e66b88b31so16210631cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360717; x=1797965517; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HGRqNPYhFcGEkbeeaMTucekt+O2FmCnaA1mqntNJuCw=;
        b=BNCVMQ/BqbM3yYjx5RCuRiXqIfPoqUg/30ChhOFAqm7X4g5PUN9u4uHbseTfyHxhGh
         mq0d+5/3lHon7o1ePBP6i5vT35cxNhd061mjfybThc9h2HvNY1+QQB7/0ej3v1nv81w7
         go0TSOiVEaziIAIRD3gIRg9onhcSp8Uh52oL1OsuzQ03CGTk4wwju7FFR/VTwrLb+Xrp
         FYGwAI/R10piK1YrwJahlYb5lqkEAPl1kAw9gkk7mksEmqm8pNYgsbrVAXsNN9e2/FqS
         LlPgizX2fqbiyYifp0nHQ9GYgHJIZVd2RcvuKA5rz46SNeXpva5tX2lpoKMEveYv8/GW
         MX1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360717; x=1797965517;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HGRqNPYhFcGEkbeeaMTucekt+O2FmCnaA1mqntNJuCw=;
        b=w8ty9wfbeJYTHh66t7ohE/yUJEGL0bM7jtIrpiAb3SXr8K+f+0Qs/CUcVqSmdf9oa8
         p2QANn2UV3ns4wA99HxEf//cyhu1qK8j1H/QLDPIQngr6BBwA1nVFpQsqypQxE6sPudx
         ZA/YCU+9Ad2toYYHwA4NrrD6MoNiYlirJRaWH3hcwO8OZZAIHLDtCnNGuszTUJ+wl4N8
         ZuXJZZrYh0KiFIinqaSEDWYNpzYtT6H4wzTzHaUV9pP5lIC/fFBNfJL0DvtLBK2cKiBj
         5cSLY/HaPCnJbqZAzXwcTPS4GcB8xXf6WB0Y0sG/mIUs84SLuWVtg8c1/2kMqNPBcVgc
         3hew==
X-Forwarded-Encrypted: i=1; AL+hErG2ystLyy5lAQIbRsznWywhwOjj2I7RfIsVKEMDEUnZzdn3LFVhX1UyUrxpkRRGeYx0EeAiSE7OSjLJ7iJo@vger.kernel.org
X-Gm-Message-State: AB4q+uHY3h9IediRyY9uUoApiCihhAjpLKCrP+pR/8Mk8hlllEKeHAwN
	1NCvBqmk3pRKTyfo8tHSWJ2/1omWydOsaTMmXyScj7mtSsbxSmCE8+Y2MRiXFXJqSTaalFcJk1Y
	EF8NJEeF4sODNfSyPv5eYfAOrXwbzbjIJBQZDeufA3GU3NxiThHtwQJU1cGUbOk3Me8V+
X-Gm-Gg: AZFdTZcgzKdRUH+H6/7IAJ/DuTwFw5prU2lqKo4UsPI3bdmSQTRGAZQsKcDdZ6gf24v
	D6CMZ3zNEo0EkEPRwG4voeG7upTfjiWlBGSjvRWYdixmzsXH1yG6/4g3+XnVRh+otwCi77T4MGQ
	oaZIvYnI1Gj7PAvy/YjaN6UE6Hyyvkssvi5cJBuEcKAXPrEDlbp8W9dvHqU/c7gclLAkNEya+wg
	EzzWZkzw+SIXtvQEvvMgOVlyvg3p6COnL3y7eNFgqYLaCDYfFjnJT+a6kJgKGqHUCtTiuoELoON
	LiM9QKJgnZYq0R3CCE0pb32YJXzpTAeLBSrRZT0ToXxboc7psBPsC5tHqy9fS5EZSd6tGAm/EWk
	Fus9wZeeI9MpBp+rrh778rOW6PweSAXVaWtoZFYYUplpvuXSnMlTxYpANLhtUr2XNfGFa07P1Qv
	CIdTzSbaHqBR5tz5FSderzforW203ss5sT6BdgizYwjBKuMivrlFlULyrEz46y9J6Eax/jFXWx
X-Received: by 2002:a05:622a:a10:b0:55f:bbc0:7d22 with SMTP id d75a77b69052e-5603dcfe130mr4801651cf.61.1797360717561;
        Tue, 15 Dec 2026 10:51:57 -0800 (PST)
X-Received: by 2002:a05:622a:a10:b0:55f:bbc0:7d22 with SMTP id d75a77b69052e-5603dcfe130mr4801271cf.61.1797360717104;
        Tue, 15 Dec 2026 10:51:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:43 +0200
Subject: [PATCH v2 6/8] ARM: dts: qcom: msm8974: attach the CX power domain
 to the GCC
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
Message-Id: <20261215-msm8974-usb-hsic-v2-6-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1032;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=w2ar7sVX2fplDj3CVG0wRsoFIgwzNUFpbYWyRB/PA5U=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw+PL6v5zrijEbQGps+0bD9bG/Ojic13XC3H
 B9gR8JSq9uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPgAKCRCLPIo+Aiko
 1Sd9B/4haE1/JkLF0LHNv0EHjHSvd/NGyxwSQ63SjtkUqWgaRR52xlcQmG4argla0+zu7o8AKuK
 f+5Esb4hR+SF+Z/UkWXMgWzKcznW1E/NLOmEUYJqIcMO1h2MQREvzUfwGfp2yPHMXKFwGrWAGGM
 afl6xSgC0iAD/hZz9yDoddtWk5bAbJJCcUogXBoVy/3BgBgio3czD3TyjXGEK7qPas7EFB7btuM
 GYUwIJ/8Pv4r508mLXhjGv9XO5qv6Ivf/b+HPnmdDpXPu7YrL21ugKU5XMfAH3pw0sL9ZisQ49Q
 FXqnSQBP5JEhtpQoBe6Kykie1OPykMlcopJbMGj6CBsWe1uo
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: xNlT_ErZbHHzPHEDs_KY7rEE1oiqXuyu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfXz/dJxp8GQurc
 5p2c9EPbGbSe9LJ4dGfMKBW0H296+zp4PfO6Rw2Nf0mhMHtO4DzV/RWCExAlNoA8dJR+sGjG5b2
 zA9AnUq+OqHHO7enEOMEmJzVjbmJNZ5dQazS+U87eLMemo+A26N42x6pJp83MM6Ecmlv0SdwKRN
 CSSUiNC4u/S16MmazUQV+m0gh4WlV9bhmTaDiR6CBXt3yukYcvYER4FfHVo0efp9Q52Vlr/ZT+f
 rNIDci6feYZ7vJow/skZ2a7AT3zZzUewmORAusMjUQjAuus0UC9BjVlLQUlZDmaXZM6PS6/u1m9
 rFnreJSAba+rGrfiCfLM13qkhP7UYmn7p/+o3lPRnZOZY0ib1MdesFC7XJuaw31gWH0J9fyA8Tw
 05xtGg2dptx9TmbmheBG7vdu4Y79yGROSY4TZm1WOznr34eyLY8Tss3Pyvbwk2T0nFujoozxSlg
 vtN7ITyZNjEuevj2iTQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX7PU9DUt4+XNl
 ut44KXi93Y0MRUDtrJjTBs7yapz+HFWLCXs6AeY0X2OibpEzt6/wfRBgT6cWiz6WBXx+TQ9QNl9
 LprzJBIWRKbLF+FDvBK3dtqh4MA37dA=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b218c4e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=EszvqpDiBnmCf9ad25UA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: xNlT_ErZbHHzPHEDs_KY7rEE1oiqXuyu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The GCC power domains (GDSCs) are supplied from the VDDCX rail, but
the GCC node carries no power-domain link, so consumer votes on the
GDSCs cannot be translated into VDDCX corner requests towards the RPM.

Attach the RPM VDDCX power domain to the GCC: the genpd hierarchy then
propagates the required performance state of any GDSC consumer up to
the rail.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index f427c92eebb0..4c7a46e92d13 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -1193,6 +1193,7 @@ gcc: clock-controller@fc400000 {
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;
 			reg = <0xfc400000 0x4000>;
+			power-domains = <&rpmpd MSM8974_VDDCX>;
 
 			clocks = <&rpmcc RPM_SMD_XO_CLK_SRC>,
 				 <&sleep_clk>;

-- 
2.47.3

