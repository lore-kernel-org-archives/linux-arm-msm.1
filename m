Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018707;
	b=lm628deLrUHLGYKXbjlcx4TWhcBSBTRsocMuUGmqh8BODASMjzmeydzs7BjvGvnLagZm
	 LiH7WZk06EHbtgypf2FnBt+reJhfWrieHybcv4frnIk5Yd2EAovKTHLBpBrh0GC1VAmxj
	 753BJGRPeCUsAxt0QzM0fYayUn+nMVVYqe/ltAAqy40etax6leuEHsWzR3yV99ZFc9Ewf
	 Hnxz9IdDF2/7wMUI4PFRrS31OdWDTQbtczkzBzuwcutYTyY23sO9i72qepeaGXtjyMPfE
	 PO6E3Xyio/FDBazi6W0IwHUiBg19lHP5WMnbJQ+zcw87Petv2/oikS8ABzR09SAXUvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018707;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s1B3QZ8rWENEg17Uri09RH2fwBQIJbuNEzw3ni1AlCg=;
	b=cY45o9EO9p62SZNNTfb/wOnc3MfwlILHBMJe8NeecUxaDXAhLZ9xLfW2LHbJ36FZz0QH
	 362POTd9eTUNrtJJunxDsCQqK8X59MruvhYedmJrL3ufajhloRN9ThoUeEapZArd6z6GM
	 gOoXWp6M6P4MA/PYM63Hjcx1Qnn4cKFjIpZI5scFJ291du2jlvRnOIA2cMWBB2S19hvzv
	 dLva9gWjH/suozgCT48jUZCGnwGfWfrx9kdzE7lZ4qeG6OxqirOj4S00MXdAKJlM13Q6R
	 y5z8uMLzFjV6cLe1KbML7+3Q2MTO7Rztf7oMVCzoEVoQrA+rRIIGpYPsPhjEByvkZvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G9LfV3TS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NyDlj+n2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A202606A33B
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 09:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A202606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G9LfV3TS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NyDlj+n2
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pTmc2160841
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 09:38:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=s1B3QZ8rWEN
	Eg17Uri09RH2fwBQIJbuNEzw3ni1AlCg=; b=G9LfV3TSA/YauItw67zl54I6LNV
	x6kVYzk7ZUBgZPVC4Cwv/oQk10dZ7g2u3hwUMpee13uDBXsOp5btKs3yZf51kMFZ
	DyBherJEUO76oqfO2Tq+5TXaJm2z3R9DR5xM+sKZVpaGjj12DuqYGDSmATZg+sj5
	pprysW3TSHKXhGA36uI4RQ/ebQzg4TZs1W/QztC+bqOxFFcVYpvXKeQb0EZvYe9V
	C/A/wtGqm9uWiug56vdgNPrdqVGoKlGi2jpwGbgZaKSsMOMREpFQeM746Jcfhk/C
	uI0jW5kAtYW9o1kUCXWZT5djeLOgH727ZZIxxFCFqynUbjmT0fVXFVtLycw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st8fhb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 09:38:26 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso2310671eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 01:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798018705; x=1798623505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s1B3QZ8rWENEg17Uri09RH2fwBQIJbuNEzw3ni1AlCg=;
        b=NyDlj+n2/fcEHMb310PPCgW2atAZG+7ri89AqVIx7phpRrWVev+DNM19Gqgp2nvvip
         yeyYoahaiJBY1p+YiygQq/FN4MLepdcNKg9wFtWIbFO9lOkTCWW7iUuE/6dB8cWeFL0l
         vcf4tlsYjl7fGDI69EDEpMMgNBrM/68ApNLwXzIvZkRz62GBNPHZuaqpgbopNjU+QlDn
         CwYorecrOljYzHWs54u4Hh0yZqtHTQp1gntG0CJW11G4rKbgzmvkxCtLxqqbPj1946j2
         iR65qY3qcctYcNtaOuB3eas/4A+ODLqCtI401FVYtsSubm2kaKCr5ctfzAnro3NJ4W8f
         g3Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018705; x=1798623505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s1B3QZ8rWENEg17Uri09RH2fwBQIJbuNEzw3ni1AlCg=;
        b=xfKf8qQAznzDlabuC8Jll1NF7nlFBvgB1XnHgqNux5P3DiiYrHS++DswtK7G/QzqvO
         L4KG7+hpvjsZ2UkWXguyq5FZ4nvidO/Fu28M4pEV9Ivx7G++jTTXt5RKE//u6XwSm6fp
         9PVPhtdnumki/Y8hPefnuJTE4W+D+komX9bOPsyOLCvq1vy04sstSJ01X5/Gkpjrd2lo
         kJm5ykhmnL9PDo1WFulVuXFEYankqnsGeJgaG2C4tZaRxsWStfqmWA2ktOuL3/J6LkxU
         O53YwfwDFkK0ezRYSOg1cnqPGVEcOjVWODL4asiVP6SVpiSW2spouoAXOtBDMRk7sYlL
         TLag==
X-Forwarded-Encrypted: i=1; AL+hErHj6gJpGSN6BBHQ3AwIIoaqxpjHKTwOPwtwT58muyMr1KGRt7Mna4czEEjxVreouJqChWddwo9KPziDtJRd@vger.kernel.org
X-Gm-Message-State: AB4q+uF6HmJLK2Qvgt09Vk/tPL01PZ5v5er3AsdPqTjww0mQKI3Q9hhy
	SQH8u1liIgQKzYLIQRuJGsqULj+gIhgrm21iE1zY4GTUBAs/szaFa7wYAVo6pXC4dTezHT7X/lc
	iL9K91z3rxR04T7M+uNwf4tuhB85hTjFxXOEBSRN4Qf5tOZA01FuaO9KLn27wTCvGdbxC
X-Gm-Gg: AZFdTZd+pHwOLTJGQZQVvH0IJJfvgiNDZLZMuXRu/6Tzfs/U1JtGy5xf3XShGIciGGK
	5j0DHXv7GwH/xAL62JIiOK5XSDcFDXcwhXU5Kv/H9sj9WNuWj/HTdtIJe3Kyf1GyLjdVpJ70LZ8
	6W/AEQyYYFxkVEsNk9dk0RQCUsD6Sos1H8QjI6o8qm7udcJEXLvY6h+afsbSPgZWMi3VH4F2ka0
	IBeBZ9MF7p0yRyn5OiNN8LCuukSAZ8fzYs1uzfqm05gGQBOrVvfqSS8CUo2VPX0jJbIjDHXilSd
	Ra55QzGFOswXirv0euBRC97QM0Q/B7gCM5McJPE6r34RH0rsoaT+5LqAcfPB6D9GlCoOOFL1kxn
	qzPfW4KnBUG1alrAFdEk8CfVzCjfjIs0qDaAwXJHotSPStROE1wvBwSf/cxRWYoapAdbC+dM0sw
	WHY6FiEA13d0tP1zus/ca5YS2RohreW4xCS8jGuxHUdsQ=
X-Received: by 2002:a05:7300:5b83:b0:38a:9c53:d583 with SMTP id 5a478bee46e88-38b27893cfamr6868301eec.9.1798018704853;
        Wed, 23 Dec 2026 01:38:24 -0800 (PST)
X-Received: by 2002:a05:7300:5b83:b0:38a:9c53:d583 with SMTP id 5a478bee46e88-38b27893cfamr6868270eec.9.1798018704240;
        Wed, 23 Dec 2026 01:38:24 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm2902617eec.8.2026.12.23.01.38.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:38:23 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2 3/3] arm64: dts: qcom: nord-rrd: Enable Ethernet
Date: Wed, 23 Dec 2026 17:37:42 +0800
Message-ID: <20261223093742.1029267-4-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
References: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX+97AbxmAWO0E
 y8kJBWQNH6aNKIqI0vrm/cbKk1ymCkeUgS6nmBF2tTCrj1hpYyjZpdOEjkrAdGyGM1Jat93NFbS
 sdZaSlormN0eS7ebrH3zDoXp9RXlP08=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX064FAClZHHhh
 Ija3ogilXr4Eo0gix7xK14wxlRSHuF4v72TiPiyG8nB4QJNP7gE79wUy67wosb9Xhy94c8PuKo2
 gmhisy1RtORCErf7U5XuQjukGJ2aecNWjpMN/fTnvr+WhjUUoBkZMO+oY3jeKwEtykZUOSFwWV9
 eJAXxJf2006VKmFQ321uMG6H28LYtm3P4DceART8OBePgW0yqB3pg6CojDVLghEYETrZASgzAnz
 hv8+2tioV0Bmw29LMRDE2ETJJGlpiElL2ocrpQyHR1M4IY6adOQUe2z7pRnhDEWwDnrzGQKelQy
 vbIltGe/3OA3fi9//xpGqet/bqfpHPgpd70Cs6Z+43rDdC8eFoA4gBWrefYtW4LfNgU1nF6hfpW
 uu65ox/YeFrCV/7pqSHlqsUZJLGlQ9FLDcC8gACnA54HDAF33JDpTf5FLwQvNDEOmvG+l+fJoYJ
 fiyek2ALvi72jbAFIqw==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2b9692 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=gIG512RHl6OACX9OBTEA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: sLoJXn6PJAfF12CunEwETCq4jtZMtQXe
X-Proofpoint-GUID: sLoJXn6PJAfF12CunEwETCq4jtZMtQXe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036

From: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>

Enable both Ethernet ports on the Nord RRD board, each connected over
USXGMII to an Aquantia AQR113C PHY managed through the controller's MDIO
bus.

Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 80 +++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 8606e8d17647..57e2f51a0f9b 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -622,6 +622,56 @@ vreg_l3l_1p8: ldo3 {
 	};
 };
 
+&ethernet0 {
+	pinctrl-0 = <&ethernet0_default>, <&ethernet0_phy_int>;
+	pinctrl-names = "default";
+
+	phy-mode = "usxgmii";
+	phy-handle = <&sgmii_phy0>;
+
+	status = "okay";
+
+	mdio {
+		compatible = "snps,dwmac-mdio";
+		#address-cells = <1>;
+		#size-cells = <0>;
+		reset-gpios = <&pmau0102_e_gpios 5 GPIO_ACTIVE_LOW>;
+		reset-delay-us = <11000>;
+		reset-post-delay-us = <70000>;
+
+		sgmii_phy0: ethernet-phy@0 {
+			compatible = "ethernet-phy-ieee802.3-c45";
+			reg = <0x0>;
+			interrupts-extended = <&tlmm 141 IRQ_TYPE_EDGE_FALLING>;
+		};
+	};
+};
+
+&ethernet1 {
+	pinctrl-0 = <&ethernet1_default>, <&ethernet1_phy_int>;
+	pinctrl-names = "default";
+
+	phy-mode = "usxgmii";
+	phy-handle = <&sgmii_phy1>;
+
+	status = "okay";
+
+	mdio {
+		compatible = "snps,dwmac-mdio";
+		#address-cells = <1>;
+		#size-cells = <0>;
+		reset-gpios = <&pmau0102_f_gpios 7 GPIO_ACTIVE_LOW>;
+		reset-delay-us = <11000>;
+		reset-post-delay-us = <70000>;
+
+		sgmii_phy1: ethernet-phy@8 {
+			compatible = "ethernet-phy-ieee802.3-c45";
+			reg = <0x8>;
+			interrupts-extended = <&tlmm 55 IRQ_TYPE_EDGE_FALLING>;
+		};
+	};
+};
+
 &i2c7 {
 	clock-frequency = <400000>;
 
@@ -830,10 +880,40 @@ &remoteproc_cdsp3 {
 	status = "okay";
 };
 
+&serdes0 {
+	vdda-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-1p2-supply = <&vreg_l2h_1p2>;
+
+	status = "okay";
+};
+
+&serdes1 {
+	vdda-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-1p2-supply = <&vreg_l2h_1p2>;
+
+	status = "okay";
+};
+
 &spi16 {
 	status = "okay";
 };
 
+&tlmm {
+	ethernet0_phy_int: ethernet0-phy-int-state {
+		pins = "gpio141";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-up;
+	};
+
+	ethernet1_phy_int: ethernet1-phy-int-state {
+		pins = "gpio55";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-up;
+	};
+};
+
 &uart4 {
 	status = "okay";
 };
-- 
2.43.0

