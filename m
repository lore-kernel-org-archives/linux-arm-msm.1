Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004597;
	b=Fba3+IBhrrFAeJglf5irNg5Wpc69glICvETD+QXW5O1lvfGsXL1Q/Osc2cjY/oWH3evS
	 fpcwE7tIvGb+JMQSHSBRlspWh/PPmSAfWlZqoxTW4FvgJ0JBpVkMp/8JzKWe4EdrHCFJ7
	 WkRIQr6BgoMj4g/0/eMR3r41oUMxpT62c1xjP2qwig8mX7roe7rBMeMAfn74MAIPxD9Oh
	 DW49ZOQUAeVZpXI370rRcgf+8gh6uLRSipnX9xl12BwyuJxfU/00KkfWnXT0gYr4WAs62
	 BBqfuy3G6hFA/9iKapa5v0wZEc9nciIiQO99CeHe0KkYp4qZ6d2BR2gRs3+Ec2sdKRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004597;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=plTbmn03VrrvuVhe2ISl2j2f09ubsPDEoQm+ljJv4c8=;
	b=y55f5KnbBX/NnpMQpVFN1Qx+9zax6SGmo1xDyBiPLrDon1h4SEUQ8/S7MawZ2LnXhZ10
	 YtYcbuls6dHhbN7oQYGcViIfh/RbJ+9c5qR2vBLWk8ecUTsztorIl0HTFnc8w/E0HTPb/
	 vEJvHnxuzLvUUO0Gslx11jgYyedThfb1ZhMbDXkEhD//qu0n+PO4piwinNh7k0Feg3HW9
	 cS9Z5RZsVY/hNqLi2i1q3U7Iz9Zlw4VProqcjjonka4SM7JAaU4QCkLME/75qplZXL+mD
	 jglpD9VDtGnxy9OIAX3CMTQhVqhfns86RI5lLR3Wi7Mx0eRsuLElSnBKiBqIAQnmOAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ts3PRncr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VMaJW1jg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF059606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF059606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ts3PRncr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VMaJW1jg
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41nV91116807
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	plTbmn03VrrvuVhe2ISl2j2f09ubsPDEoQm+ljJv4c8=; b=Ts3PRncrPKeAmgrL
	+kQH/jLlmRSY77uQPCOGOTXvtVk6z3EOidN9tWvvuaXhX+N77OZapbyK38+vp814
	XgnjyIV7wBJmguAv3msm3OY0JsMIJ1xQbMnYMls1MEpoTQ9RS9xRNcl+ILd/3Rl/
	0GmKAPwTARdcV6FKnPa4ieKZIZDsqcuYsdnrz77qfX6LDW9mT96zegLrfk1rBvfA
	kGVUZEqHR31byjsygexSTqKF89XUcojZ+VZh5gaFtblYbPr57XxYcLzSV9WUZA5R
	1kMT1sErFiJdJEizSMkd5XZblTzWv3ZlMcBqYAWa87Y3JOvnwaLpvhmYHkPd3Hyr
	exjJkA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb2pjk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:15 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38acecf9349so3984826eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004587; x=1798609387; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=plTbmn03VrrvuVhe2ISl2j2f09ubsPDEoQm+ljJv4c8=;
        b=VMaJW1jgCAsDKwZ1nHVj5zTII/VI/vqBZZMrzQOjSS/3smYuKnwUZPspUmQS8Mx3d/
         NKH8GXdt6kSpzEPnJq1Osy9CRRs1BXa/1+sImhEOPO3s6avPGnYXQIiB4vTRYz8U0dLe
         UPf3dq2rH++s4Y0RwuQ16YRJaXgPZkjKBrchA8it+85bg/ZEIUUaM4WUj0stE5X0wrgL
         JzrnQWi4QDtoeXbtyozq44wnOQZuR3VdYHYhY6ZHrzNueV4D79sY84HIJSilRk+8IRoT
         8jOVrfxqxatimNooN4Nopg0t8NeBB3i1oav847SWRX24t5T3hCRDCGDBiMqT2gql6LlX
         XDRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004587; x=1798609387;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=plTbmn03VrrvuVhe2ISl2j2f09ubsPDEoQm+ljJv4c8=;
        b=Mi+8b3eMZ809W2bMDuIsGxASHlfBsYfLxcGyYxBm4BQYXRXkuJs0/tpN6oV9so3l/f
         sdfPDGHUCh3zo1TvvQcQprAaHNuI+XRzpd48/jcIqB55L2fuIp90IYtcTtpw2/vdNO56
         pnaG+9TBrHZEgKNoG8083yh9Y/QmAkyRZSs7xO/vEQj8+aIVtU2d5FT6SatBeO5kM1wL
         qOTpECzogxXvgM8reepTobUMMkbZkqh6eOCqB95aTn7p77vs4wLtIepYLGREKjICHaYJ
         2yLhJT/77Lp6l3gHOid8JgAAjv90W6X/OjVEWvP1YafiuLrV/W3cZQvo6qDZEHNOW+yy
         C+zw==
X-Gm-Message-State: AB4q+uGQ+iZn/baTEb4b3ZnjyfEVYrQCY1aJqKdC5R4z24x99nOxt4KY
	J1NuHPPBQyv/PZ3ABmDFqQtiD0Hz0El+458nynWiPd+6Faf8MOTevqaKrbiTjDE+3AMUZOvMcaX
	N/H49mgx6XgBUbqDlVUjZkNMKE9Hml/bGnAqWcivhJZaxYMl0ukkZ4nw4M5Dr8n1ZhAg+gRR0Yc
	/Q
X-Gm-Gg: AZFdTZeWcLoVxrXpPzOREyS1hcK3YJ3ZrfY1LElHm10pcQ7SSt0Yc6LZBOcAMabiSl0
	t7/w3ww4dP8oA6BbvUpkJeKkhb3kzSD/JQg8ErIKwkM1W7ejnfLXl4iAyV3O9ZnKWBcANixw9pQ
	/9VP20nk9ItyIwG+/6wBG1xp55iUW6A+sY+VXhs69awlDRnebbJ0kp39wIX2xUzALVoR01MFg/f
	UdoMRb9s6knMscC8Up7LPJ652Icyou6W7tUDWISIDCIyWZj3UdSBzDsO5jJ5MWZ31Xp5mEIuyLj
	PXf66wwPH9LYPQCLr0wjunJ8bZcBr2bfu4YQE+pxBKArfoeuRB9chtyK2uuPu/6F/YQdqjiQ4Vv
	AxjFQKyw110USmKK3Mu8xnRK6uEBspXHsdBACDYLktoBqymchoufd8TII8gPysTxvTFTU4f4KvR
	M5H5FLGjDNCpPbtS4LQHQ=
X-Received: by 2002:a05:693c:2d91:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38b2795c505mr6269059eec.31.1798004586960;
        Tue, 22 Dec 2026 21:43:06 -0800 (PST)
X-Received: by 2002:a05:693c:2d91:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38b2795c505mr6269024eec.31.1798004586428;
        Tue, 22 Dec 2026 21:43:06 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:06 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:48 +0530
Subject: [PATCH 03/22] arm64: dts: qcom: lemans: Add OPP tables for PCIe
 controllers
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
Message-Id: <20261223-qcom_pcie_opp-v1-3-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
In-Reply-To: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, mani@kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=5929;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=5mC40L9skoa4y6gvT6JIf4krkqocOKpnbMyA27xmqiI=;
 b=WmlWk4f49oOselCMZk4QUAYHLX9LW484MXFmotGf1C7TmNQS1YtNLcDVcl/+JVo0rBSEALAJN
 LAamzHf6HmZD982EsUOj2VQzvBuA0LNt/6DhaRFydZBLLO9jIrbMu0E
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: QdRBjAQgE5rZBYquidokhQDPIBjsuAU0
X-Proofpoint-ORIG-GUID: QdRBjAQgE5rZBYquidokhQDPIBjsuAU0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX2iyaW6n2KIpi
 DmvZrryFO90wGiS+8Hmv2FpvARW9mUCeprYn7e8D7wb41DmTRWZDPYSMkECSFxCNkbQ7u9VyPv3
 btthKjqr5T8Wr0eolFv633rhL8Xuw84=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX6EiG2mb+aKQG
 6BFmmC2E8jyJadGqsIyQB0zhbo7di/XYWm+U6muCWmtZDYR+wY4hmFWm1RHTlZpv3NYdkjEbGTr
 vBf0InAIs0+1Z78czEDWsL/Dhq8BZcPKoaFv0MXvLEcMjkX9UEwq9uhvri+3bnTzYXANelFEvla
 EpicmLs/54sXYRSG92DCnRUYcx+gqIoVeVuJ0oKV8uBRQRQfQOEpoXwZhUrRasP6zfAuP4whgxy
 koRPxHv8yvBXk0ea8qAzfCTuL/oHlO74x0M9QLfyTJ3SICzm/DfRaRpVrAdEsc6XicyLK6xnEDh
 t3sopSBBOJxMGb0ma1zK77uqh641bogQjE/aKVDKL/AhwL0k66qXMW7uFTCvnz4Xk6Jke1y1uP4
 K9fkxhmOgDfsrCuDoWo5cRsEGPdrnPD6Hps1RRQULmR/I9GW0E2GC/ZMNHR48MsJM6CNiro8s3P
 L5SFze53r2yjXAIL+/A==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b5f73 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=hNZP5i6h11z2s_4BSHIA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230020

Add Operating Performance Points (OPP) tables for the PCIe controllers
on Lemans to describe the supported link speeds and widths along with
their corresponding power domain performance states and interconnect
bandwidth requirements.

These tables allow the PCIe controllers to scale their power and
interconnect bandwidth requirements based on the negotiated link speed
and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 172 +++++++++++++++++++++++++++++++++++
 1 file changed, 172 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 1fdb72fa5518..4cd5497d332c 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -2699,6 +2699,8 @@ pcie0: pcie@1c00000 {
 			linux,pci-domain = <0>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie0_opp_table>;
+
 			interrupts = <GIC_SPI 307 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 308 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 309 IRQ_TYPE_LEVEL_HIGH>,
@@ -2758,6 +2760,74 @@ pcie0: pcie@1c00000 {
 
 			status = "disabled";
 
+			pcie0_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+
+				/* 16.0 GT/s x1 */
+				opp-16000000-4 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <4>;
+				};
+
+				/* 16.0 GT/s x2 */
+				opp-32000000-4 {
+					opp-hz = /bits/ 64 <32000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <3938000 1>;
+					opp-level = <4>;
+				};
+			};
+
 			pcieport0: pcie@0 {
 				compatible = "pciclass,0604";
 				device_type = "pci";
@@ -2872,6 +2942,8 @@ pcie1: pcie@1c10000 {
 			linux,pci-domain = <1>;
 			num-lanes = <4>;
 
+			operating-points-v2 = <&pcie1_opp_table>;
+
 			interrupts = <GIC_SPI 519 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 140 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 141 IRQ_TYPE_LEVEL_HIGH>,
@@ -2931,6 +3003,106 @@ pcie1: pcie@1c10000 {
 
 			status = "disabled";
 
+			pcie1_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x4 */
+				opp-10000000-1 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x4 */
+				opp-20000000-2 {
+					opp-hz = /bits/ 64 <20000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <2000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x4 */
+				opp-32000000-3 {
+					opp-hz = /bits/ 64 <32000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <3938000 1>;
+					opp-level = <3>;
+				};
+
+				/* 16.0 GT/s x1 */
+				opp-16000000-4 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <4>;
+				};
+
+				/* 16.0 GT/s x2 */
+				opp-32000000-4 {
+					opp-hz = /bits/ 64 <32000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <3938000 1>;
+					opp-level = <4>;
+				};
+
+				/* 16.0 GT/s x4 */
+				opp-64000000-4 {
+					opp-hz = /bits/ 64 <64000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <7876000 1>;
+					opp-level = <4>;
+				};
+			};
+
 			pcie1_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;

-- 
2.34.1

