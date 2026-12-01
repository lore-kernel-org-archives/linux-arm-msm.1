Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095725;
	b=Ug8PU0hxnJfz4SJXOD64NZxOTx4fgdUUg1OWBtrxnf0GXI3LEWtUDbbCb7kqEfFRXQ0D
	 ptM+u3ESh0mAFZC3eTHqdWm+QjfdtyyapklT3eMWY02z07uxxRmyd8wzstuFP1wNdWFQe
	 GUKBWp4akgwDYQmhYBFBvwx9D29ech0lzRhmPOmGeXXVUngwK7PUbZ9+THIayLcZ3joq2
	 ErQdjsKJqQzDNMHH9m38T3IVPAByzvDP/2jnSZA67MNdwN5aft3DsUfoCjgf9qRnAFFV3
	 3wi1sfQJlYiufaUvz6+x7F4+GcqE3saBHJk/kDu2w6MXxa+cbrhnzJTqaWwVNyU7Yew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZA+7kTH2yM0MQa0NUTQDEkDLFWdCF4ExCvTV0ZLvE8A=;
	b=33DO2jd0flC6NucuDiY5WA2oKyMICiwDOn8uWL1EKerv4egCFoQMPEkev6sZJeBoFuL6
	 EX7IW3mKuWyjs/2jCsjsxYWSjqPhKmRxmP2/hXcxEQfmLqcIWr6i6BA3PRVOfjWJJAtu1
	 Iz6E1Z2691+iENzQiCD806NYEzHSI0Ry89Bs6v9SSMJTZkR7H/djB5bwHfETYk7WCS9kj
	 Z/0lp4b+52UYDw4LWUX7KsEfSWPdobVrtDH5KC6RcLBKe52XEnA/t+6g9PQ1yOYlroPJ0
	 TGDSv9QL3VFfcnmqGcXLWXxDIXjy1ofVBeke3i83JYs1MzcxNyo3MnlfT3fqyiLFvdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fEIRkLvq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SHM3vqir;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948C2606A32A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 03:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 948C2606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fEIRkLvq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SHM3vqir
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L0323575646
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 03:28:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZA+7kTH2yM0MQa0NUTQDEkDLFWdCF4ExCvTV0ZLvE8A=; b=fEIRkLvqAZHOYlzs
	68qdJ6q8fVz+T53KnYanepwH4SQN0xz1jb1MgUtaNnAIssP3W3k8HU7IUjReDI+C
	dU/rKcaSAA2x0yAwq5iE6iRWMANnI3Olh/w02nShU8/vqQgTiHxxQk6wrH78pkpd
	g80/q/INxQQk9ZIw/FHrPB7AU4Ia29tzhPiPkZoYfsomIZXFwFysQrtJPJwq257c
	kYmxEi5/2T82/MqHqHGBb5rtLNV8Ft0bPJaDaZOyEf9qESBXYlavATAIXJjZsWBU
	GHnTOrOp2aiHp1MxNy1pQ5onAlEV53qD4bOb8iReqvIxu8t5e3XIRVYThuaXPxXW
	exfCig==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972duupn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 03:28:43 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844e383so1625359285a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 19:28:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796095723; x=1796700523; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZA+7kTH2yM0MQa0NUTQDEkDLFWdCF4ExCvTV0ZLvE8A=;
        b=SHM3vqirR7ses5k53ApEiE+Z/lQBvLRG/VtZVXj5Wnllo8VKixs/QIAsHcihnolzID
         jWWmtc+PmV6fD+D3z3XodISMZwLr5HsJrb/yGDd2zd4y85sVJBtQofqYzA9JvgS4/T1Y
         VQL9D7ovA3DGUiMTxa9hQZ4xwz3Vhf+1B9TARSOCvns6wM3UpWBUqS+yjqJnAWeDOTDV
         Vzb4lyQNesKEnz8r9kYsH24QYTw2DGVHXkTPwNhvGD8A71qr+7t7M5pPHrJ87bGG9yiv
         eilwYQHACp9B2vNJJy9DIY5QjnIPj5wZ1tYL1dFcONvJfSvikznnUnoLT419fFn5ZCVx
         LIhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796095723; x=1796700523;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZA+7kTH2yM0MQa0NUTQDEkDLFWdCF4ExCvTV0ZLvE8A=;
        b=ZQKgkv0AR1qLV/CArGmD161NX1tACduuvy5qGFeBspV5e/1IbJfTbYsqPWcY3gQq4B
         +S7WyaDFYmq5uWMHMbKhLXp0BwzCnNrpWhWXuQTwzPTnrSOchSewFQNxFolX7Hgqph51
         wcaNCkm+ejp9TPgwn//mTu1Uu69QfsNN43QyWz2DPaqHFvVp0vyKciwoNBtIw8gsFdHR
         R7KT6y1TiCGlM8l/rhOiDqsJt8ndKIDw13R7jYg/oyfqi3K8Q151pHNQs5GCom8NuT3L
         OXpYx98VIZS4F6phFoAjktXbKTfioLpG5kOEikmFOZs/lwqSgp7OnVozCAOgd9/qFwts
         uj2Q==
X-Gm-Message-State: APuU4Z/bBLKjah1nhuKqF7/tID0UDOaZ80ctAF+o8oS0i3DKnoYAI/xM
	bqenB/5zUfbBUx9rWAagBe3caw9lh5lqS/7SKAg0Pd6EKcT45EQUAWxk6UWyYTooOfnadFvUwZZ
	jvU/BlJGcX7ED2ZD8F+7lQ15FFiknQnpf9GitdUpdkacEyinkIW+3wagwNL0VcS4wJQwO
X-Gm-Gg: AZFdTZciq6RDAzA8LyC+/8Nost0Pqd0QvJbrpTkVUOUFuumIvYWu1k/5VHt1KBPfTL2
	K3u40NxZxRsiqKJlfVitg5WeTSbOXc8dtOsQq90YvpqRIED7H0H6E3vtBFxIRuROFpuAMxVp513
	y2c3kKtYKyMQ5MZeGtoe06RXWdl+GdgzWhrcaWLX9WNQibFXtg34rvqp39ZhATFVi861Idowmzh
	ZDy14a3wcu9MtaYAwg+B8/wiS73dt/N3C2rAZuANJmtB/bkSHrJoZDHUOfxwSvR9kFFd/+qz7Am
	lYVzwM2G38AozL6VxYpetvb75L+m4zzu1R5WwWYRbXfe1+d5/DHCEolZxpPC+n39wcR2U8yRR7W
	a1rSjPCUKOnvs2q49DOkk68//EsvsZtaeHYuEHJsrAWC0ufaRrcjFBjGHfD9ztXhDu+pQzwvwtj
	Yi2+h9kkmY7XVC50rw3bI4OPiEf7KiGdbnPN0/zQNe
X-Received: by 2002:a05:620a:6011:b0:949:733e:ddd8 with SMTP id af79cd13be357-949ba9ef1c1mr5830383685a.54.1796095722870;
        Mon, 30 Nov 2026 19:28:42 -0800 (PST)
X-Received: by 2002:a05:620a:6011:b0:949:733e:ddd8 with SMTP id af79cd13be357-949ba9ef1c1mr5830381085a.54.1796095722417;
        Mon, 30 Nov 2026 19:28:42 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb418241sm2679643285a.38.2026.11.30.19.28.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:28:42 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 11:26:08 +0800
Subject: [PATCH v3 2/3] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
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
Message-Id: <20261201-hamoa_evk-v3-2-d3dba76b3267@oss.qualcomm.com>
References: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
In-Reply-To: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bryan O'Donoghue <bod@kernel.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796095663; l=1848;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=pF/Tgx8ats0ga3dV0XaXVtRiK49jFy3qRrcqgWnVl9g=;
 b=+ssITW4r/GIYTEkvVQIID+9WNDQY8NQnRk66psFvhakfKGjx1UluzIEHEsIiuFXxwlCnUXTgY
 G1jsyKA90dbCHq+JO5MjxCN0lrVpky52C1Rc7EdEs0GtH5EoxI9WzrQ
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-ORIG-GUID: Nq5bLlQ8-9rlO6jE80KZ2W4ao-pi5GG4
X-Proofpoint-GUID: Nq5bLlQ8-9rlO6jE80KZ2W4ao-pi5GG4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxMyBTYWx0ZWRfX7o+5KstnIt4K
 oYFSD1uCAaUPkZnOmRZ52yw74TwPvs3DIHTDW/3wEGM5BUNnxYkQgLlDKUBwbUZXwyM4WtHGeLb
 0MAF74WS7Lb9s+WUGs2OokpXb/nbhsd57hV7BE++VeM79Lm0765CfcXvYAFwtmFAOJHdQZEw5jX
 pfYhlMlmZmPObv/gvomTKb6nhtpkk7xxM+i6889LmbM1Iszuhd5938RT9BlrcO0Sbu1hQ8qLrx8
 e74NFn5AcXQHaTVfiZ2fJOqLEeegBdyAx5MkUFtibYThvyJDO0NDUdMLfa+QCaQkl8C21d7x8G5
 FeoH3rGng470oDnMSZDD3DDTDSfoPgvqXdJU3r6BJKc1yg7Cynjf78pGG5Yfh3PKZ60pKXwV4Qj
 XqY7gtYZKYwi0xoTgYcVhjLx/0121ID165sRjbbe+RFjSzspVWJhbUcnkTXgOGe333JK7QujwD5
 c2QbVjnWh4B4LDoiaPA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxMyBTYWx0ZWRfXywyVBsbFXiEs
 fFY3zAdOJwnWXwA1RsZHigd4E30DtsdxzpxWOoBSfRK+xemMnRM3bPnbSUEd5Pabxnp9qeB5Nx+
 nkimmoJgnfezU09gBOBDM03aaJ6DzzA=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0e3eeb cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=RSBLeK-T4UO3RqISSHwA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010013

The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
by TLMM GPIO19. Describe it as a fixed regulator together with its enable
pin state, and add the CAM1 MCLK and reset pin states, so that camera
module overlays can reference them.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
index 484cb9ee18a22540561d1320f6921db37b849312..821d1960de6089833874419334297c0913650855 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
+++ b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
@@ -221,6 +221,21 @@ pmic_glink_ss2_con_sbu_in: endpoint {
 		};
 	};
 
+	vreg_cam1_3p3: regulator-cam1-3p3 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_CAM1_3P3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		startup-delay-us = <1000>;
+
+		gpio = <&tlmm 19 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&cam1_reg_en>;
+		pinctrl-names = "default";
+	};
+
 	vreg_nvme: regulator-nvme {
 		compatible = "regulator-fixed";
 
@@ -1249,6 +1264,29 @@ right_tweeter: speaker@0,1 {
 };
 
 &tlmm {
+	cam1_default: cam1-default-state {
+		mclk-pins {
+			pins = "gpio97";
+			function = "cam_mclk";
+			drive-strength = <16>;
+			bias-disable;
+		};
+
+		reset-n-pins {
+			pins = "gpio110";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+	};
+
+	cam1_reg_en: cam1-reg-en-state {
+		pins = "gpio19";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	ec_int_n_default: ec-int-n-state {
 		pins = "gpio66";
 		function = "gpio";

-- 
2.34.1

