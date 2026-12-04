Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370845;
	b=MctgjnycVPL8ZTkaDG75e8VeWPmQeE+rTH2u8N3S9uLdDNA7iK+ItK/QrifMarR7VNOX
	 Q3Vu8sAKr7uXBxrBOYaXsHOeNZ4/Jm9JCI3E6MXu6OMrDRGDEJCwR7fPZvrJwPgEjT5Nc
	 inEcE7LRlyL30fsAIf+6Q2j0H+SH55yKxX1s8L9WT7Z6IDeuIgHHFbD63SSbMrQrUCjS8
	 gQsvOta98wE2SN3EsFokQby3MMIw9sq34UUJ9DVJSs3AE8W9du5fFEUG4HOdtPbNz82+L
	 xJ1dd+MvOcQJ1W/Au2IrumD8h0YWZ57yisKJiwAbd/P3/VAYxKUg8L6rec4GB/5haBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370845;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J77vPqD8T0UyU4WFKsROyHObYSSdOslKbja5aba0tNo=;
	b=anbs9bi+bfBQzd5t25DAgORk1bAE+WlXojzUYeQYDN99moBjg2nn6EPBwwL8xEFK9D7r
	 ynH6bkepBqSGPSOn4tLzsmxClvM6bys42CSonaonm91F+GjdJqJvcKxjPRWP+9kz4ti6k
	 OGNPcyI8+qbA+tBWeTbgzUZStaBSTo5MwnuoiapQadp7VGjc52MjtmrG1V9WpAqMIXWDE
	 /tUkH5xRPHXSSBayVPW4JWK4ddItzvv9bVufpB7qqU6cAlRjEtzVSXU8KBsF+/mguM4j6
	 WiCadtGg2Bygbtaum9SaeFA0+U7FmsXhY1jx4K+mvyya78du9hqbVH3361fHcVY/U+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NFNEkftl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wv00wNfn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DE9606A6A8
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 07:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4DE9606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NFNEkftl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wv00wNfn
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Gah32348261
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 07:54:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=J77vPqD8T0U
	yU4WFKsROyHObYSSdOslKbja5aba0tNo=; b=NFNEkftlvZqHFWg2DsgynXay2B6
	vQEhFnJZkGK/VoM4T+Z8HsrIX4G36LtImENBO9KhkQtpaN+Xo4ZJyLXfvsUbZ6i9
	MhXeE+CbALb5OZzJ90VJbTkRBoFHFzOROgpaB2TgkYkcozx1wEkERd93TF2EEhjI
	2oEw+pJxgGrHOU46U3PHOYb2WyxKJ7PGT25BRWOtav2TYAj5czP7SnXKye7lTB+W
	VyWlxfqyaKozO7OU5r65fJx70S/UTo36ISBM3Sgu28V15L6VV0ONxmKGuiemdJVK
	9DWPBMbxVJDdq+9uVFV3VaCzEDhPrsFWpRWMO8s3S4i8L7tRXZ3w58effHA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7uge4j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:54:04 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e109028b4so449500241.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 23:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370843; x=1796975643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J77vPqD8T0UyU4WFKsROyHObYSSdOslKbja5aba0tNo=;
        b=Wv00wNfna70A9by84r+bVkhK02e6zNsHX2zt80oLZRkKNdVpujZsbz81iN/6EjMXk+
         J+D8wWkUbjyRsRBPEx4zEN7l+EwGaSGzi0hJ1qGuFy8JC43DKxezIblqtyg4IlD253jE
         Ds8U8mHaUxFp6UEoXXMi66dSewZR0tQvmj1LTrC+IRoIbrFztEmgddT0QqEc60k076YX
         yz12Npz7wnzbFPOOOZ4/fMZHz0boC82wMu9TKMolAn2FfAdX06XrMatr+CBzSwJY29tS
         mJVt/s/++g+THl/nXEyd/HKh38k83JrRP7wATT/+gOQ9L3JemT4VNbjEHjDrBk/t51FH
         gHfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370843; x=1796975643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J77vPqD8T0UyU4WFKsROyHObYSSdOslKbja5aba0tNo=;
        b=M9VLhb7QC7V/zJ9zZ9xs4pb/XgvRdCwgSmwWFVnyZserb3HbUYa08vMfr1gmWWruv3
         YaMycYKeqn2jUCiEAUm25Nvayv2zrU8RU/ULpmAEzFYEwYZrJDjdLGlFaYzd+msZDD8G
         eZOmUUDtb+PLOslrTnhPbYYT+YQUZ0HyQdu1eKe8w1EvhIZF0iP5vSnumZeCgEEt5w74
         XglNwF1TXbHbgLn0Nn5uMnqkXqdY8SM1y8G1JvKGJC3ZmBmQLAkEsiebAI2mMM+pkJjX
         BilYmosao1Rk01JNhhPDbU4NusfxR6mpUovIYwj5TgRWta0vZuS59FQnpWVsj8AiTtrY
         oKYg==
X-Forwarded-Encrypted: i=1; AL+hErFysryEICDSBr2IaqiOjH6HJxiDj64Qp79Ukbqh7ygqRjfXFlS+4qqf7HP68xsoAGXnGQVJw42pEGZz73+r@vger.kernel.org
X-Gm-Message-State: APuU4Z8ObxJAkZxXFvQwvuaApLsajlo1x8OH6gU/MUPk70iii2GSMJ+Y
	Ema9+LRWHwo1xON9liifxLO+S5CKdVDXmWxm+AO06pOmjRklr1qfmtg3NC7JiYq8Py5bJ+A0jTM
	dW94NhVl9D1Pa/8OH7hgQFkFRbcAFMDvQHoNieq212ugtoT56baOaW5mnJOBW+xu/VVvB
X-Gm-Gg: AZFdTZf0jZ2AjTyiPSbjTQZ3rnqt2ka/mpq0SlzZwaeG2/cAEtXyLaq2s6yQz/jzgXS
	vGvOH1NkYSF8/MuJP/MheW5QTC7KUk4xABcGFZ8ebT63pM9xL9ZzdkHLy32wS4IpY0W5BJbNoOx
	uoKzwNmsox+pKJK7Rm5Y1ANI1fD2UTq2lsalxzAofiFb794qSo5ubFV7Cp9MbPuGj3Eoz0yMqYU
	qzEwTN8sdzxLj7SYvBELuPXGspM9qwr1JN8+PJK9FASoZXY27nS1oud+AzdYbl/IAe/BTg1DISC
	PL7jkv8AC1pij9FHigwsdQ4u8XX761rBVERfQrq8gzsTmy+TgOa6cWnwSbuWfxDPa4ca+TGMMEx
	6cRZyZ7b85gNJoZxnx2h6vtRDxjjTmDNFB8mBKcsdg1ClGu4JII5zE0TNco2XFJA1bZlbI9NC
X-Received: by 2002:a05:6102:548a:b0:7cc:3eb0:6ece with SMTP id ada2fe7eead31-7daec8df698mr872560137.33.1796370843208;
        Thu, 03 Dec 2026 23:54:03 -0800 (PST)
X-Received: by 2002:a05:6102:548a:b0:7cc:3eb0:6ece with SMTP id ada2fe7eead31-7daec8df698mr872549137.33.1796370842799;
        Thu, 03 Dec 2026 23:54:02 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.54.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:54:01 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v2 09/10] arm64: dts: qcom: sc7280: add the Titan camera NoC node
Date: Fri,  4 Dec 2026 09:53:38 +0200
Message-Id: <20261204075339.4077387-10-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 87e8YaM54IEC4o1id-TtCWDE1wb9tVkK
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b12719c cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Psu7JJmxz8zWmvWn8HYA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX9ld+g2fTiIc3
 7vpCDrALatrxNkQRY4ld4Goinh2maDHE9T9QQgenYTGOxwXiK+JT8qPOLTTriiz03kt9ErZlolj
 pB16U+nWyougkjakWjUdajB0PwcoOyAx2k6VbxKwFIok9N132QjSLtRo44qEdpmQswsm/TV3nhu
 w9HSh35zFzNzfZwFi8kTeGgbbtRktDgvrwg0a4jSTD6sBmJzusfNPDUhG7jTicmOPUFjDeseE3O
 IpCe+A30w54JprRSvFRtm8ma1t4KP2w29B6dEKytqjeMuHFwdWHvENZ1waBVoKDsyAQ5LIms+Mr
 fpG2kubXTNgiyUIn6zL1EqKA6hZagg1iyLXRhZ2I3etqylvVrtmOfmsYPSKJVrK4HhDBcpAcwGw
 TL8pSqgaVvrINc9pJHudF8p2VNQRRQxVizWp/Rq19ZhRb4WNaNVwa56aL+r8IcHoItWoGR9zkXk
 CYrQQsOZZQOtt9u2bVA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX4GVmHODYt0wh
 gTdBd1L7GnaW7u8BDjf5hJLsAxG4d3TM8x6IDTczKbRQTizYsD1epIC8nu5yUwAw1FC5fmsTizS
 HhjhiHYT2bH/FtvknflRRnzHfxrGTVQ=
X-Proofpoint-GUID: 87e8YaM54IEC4o1id-TtCWDE1wb9tVkK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040031

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 61 ++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 10e9a5279ed6..b331a4461719 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -5179,6 +5179,67 @@ cci1_i2c1: i2c-bus@1 {
 			};
 		};
 
+		cam_icc: interconnect@ac9f000 {
+			compatible = "qcom,sc7280-cam-icc";
+			reg = <0 0x0ac9f000 0 0x10000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "cpas_ahb",
+				      "camnoc_axi";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+					<&rpmhpd SC7280_CX>;
+			power-domain-names = "top", "cx";
+
+			operating-points-v2 = <&cam_icc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+					 &cnoc2 SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			cam_icc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-150000000 {
+					opp-hz = /bits/ 64 <150000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-240000000 {
+					opp-hz = /bits/ 64 <240000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+
+				opp-320000000 {
+					opp-hz = /bits/ 64 <320000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+				};
+
+				opp-480000000 {
+					opp-hz = /bits/ 64 <480000000>;
+					required-opps = <&rpmhpd_opp_turbo>;
+				};
+			};
+		};
+
 		camss: isp@acb3000 {
 			compatible = "qcom,sc7280-camss";
 
-- 
2.34.1

