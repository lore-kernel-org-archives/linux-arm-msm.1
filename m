Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730450;
	b=Npiz1snkSbXKnGdaALaLA4fgRZ+mJxOIOEvB/CuNpFgIlP3IgiH8FxwY7hi3sG0+jotL
	 U48NQT/RuO6UEmqw29KSZ4IsXCCR3mkS8pVJJJhGmvJouE2RWgChoCc1oZpDoEY0eq/2C
	 nJSvHRJ2hJ/0U+bX3e0f6LFG05eCpSXj3o5azS670tCUXh4kxVzX6s9q4nYqcz5sS2WQR
	 kjTndpvVcyA1m9COQ/hv/hiDILU/wPMDjM5tahuA1QqDXZR30n8Vp1UC8xMoGfQt/RdcG
	 4LvTLR8NQMnZwdQxehZGmwJjCiCYIYzS+gBdBsEMtD60G8erDBmBvs8U1XcRoC5c+pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AmA1Niq7YgEpOa9yhZZUnmrvrjaS5rz57bBnneWT2gg=;
	b=0MneE/O70GvI00aatosULG/OVWSX5Jt35FjoOkr/u5rndfGmnSfEzdbdKnRIxcafUb96
	 ay0kr7WNR0yXBDZabaZ8XwrGN4ovOtd7khs5NW60XuuqM6C/OiTrdYc1VXyQYGm0N0m5x
	 vVrzvb+hptElh78ikJ8HCHIKV2nvaFLmJ9kIW2NYV531NqrRuTzMRuuz7jA2LCxOPQqw1
	 RBxD6arONFlt021v14y1TTJepMl8s6RORTKaI46wSJoH1Q2k2Un+kzDyaVB/DOlVljO0L
	 YmA3dJ6D9/VZH49elMdT6614XgjkOr0kv/BTQUOgMld/KDPo8Ovc3z6LvM12RLFCHIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LHz+xL1u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZ5vxMgG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FCF606A68E
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33FCF606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LHz+xL1u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZ5vxMgG
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCff9W046168
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AmA1Niq7YgEpOa9yhZZUnmrvrjaS5rz57bBnneWT2gg=; b=LHz+xL1uYxah9k1g
	HmWKlCSwwTI9Hkz0IfPMlPIJJU/L6DRsHkl0UyyhnquboR0PCIAMfW/8VJ7zAdik
	TUJ04LlOiF1gMwmfcF1GibM6VOAsWrA0eECl5Y816VNc+dqlN4+UZYa43x+qBcI6
	+uTYCphT1Xi5rDWaUampH4i7qPPVgmbpB1E1t1ow7ONwqiispOsmUAVcx5dqJdQn
	WYh4wpjiJp7ECUR90CNpV9E6foGIauEepOxRLAT0STkKM3cZTqGnPrySbspOv+3V
	WSBtZEcRgPRRlHx06PX9exxjbk9ShehyoEgw6OIpZrJiuaSEzDVOTrVZAP6/Jx0e
	MpTrQA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu41p8k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:49 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9528b562a8eso1148253585a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 07:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730449; x=1799335249; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmA1Niq7YgEpOa9yhZZUnmrvrjaS5rz57bBnneWT2gg=;
        b=jZ5vxMgGjUAxP5IPpGpqKNCmPAQquCLAAel58ky4sqQr9NywV3tXzzoJiAEbv6O/xO
         D/qZO3FdzzCW9mq1BaPqv7IEAbvwBJ6/kMp/VRmra5Og1+GfXCBVUU4cEYwiTYNLMh8f
         NlPQ3qxuX00p08IUOw6YDcjUHA9HnhhOHI4qTN/1NyYYjWNa9S4HV4T7ZcHs8WA7KDIg
         2JATUUegc7EqveLSKuLpdwwq2LcIZHMwAnE3H1yVxlRurYYrdQ3XU0GpkpxZnRXpJp+E
         3hLwNcREc0aSTjXx6lF1s4KQWHl4mu+Ub6U5PZdYEOBWS83azvUtf3RoYt/mttRUnbIH
         89sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730449; x=1799335249;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmA1Niq7YgEpOa9yhZZUnmrvrjaS5rz57bBnneWT2gg=;
        b=uRHdqQABVR/C9C7zPXlCDKGS5g6Ep9PJy1VuGY7LMG0evyy7hO0pZmvNUKlbPpWSrg
         vRdObAbFrvIRdeOlMi2pIh/2IXvtV0+9o5ixUJIiraQzqoNMVis+93klFhA0LRM8Gz2O
         OHYoufS+gGqVBEY7RIFpyf2oPRkI951CG/5Mb4rjx9bE70qaN3p02FbfqmV9HQYKRclR
         tu1hvRBJiTH/cAKPANjW7iLHcCOy53XVKL4UbG1QEDLCrfekhq+s4Qv19mYsl6VuFPz+
         D40jCefEF/mhDDvaBc6knuOmi+14NAZUyTANIHzoX04nrogGJcfWqD4SIB7WrwFlcts9
         nPRw==
X-Forwarded-Encrypted: i=1; AL+hErE//vuU2MmPrCh3pHTCcj1PEu0+yhUCU3bmgVRqpVyZV/IxWIxt/xPlnd+vi2gphtUxC02kW8AfBDvrN4Mk@vger.kernel.org
X-Gm-Message-State: AB4q+uG+00eVJLuLyezdqhcGKNk7EhWZE22H+58JCHpTpWv53CBWa44d
	rRBlseMcANOWVKQUlsxNHqIzGN9VrIHkb/SRAzS95ogimwRPwZ6bBCOcl8rgzVqpfBAngKVucEs
	CHquAv2L6362pWXQqFmREeDVQoIpuwgfu9sRExXfze1b9xKWW4qBEbRiqAmid5DsdBbtt
X-Gm-Gg: AZFdTZfveDo2dXuNxcj6nbohoMK7wSNYof88dGS7lcjnHwPIBN977RGCjfZR2r/lOAo
	E47pg5XNnF4Q4URBKKWP+7wK2Z551Q/33pdQgoRyLWY7d8kY8HrjjARleE2Z7YmAvUszRlL8eSQ
	5lEq2nLWswGgoanpIwMDLHfpG/yHdCpAkbr1dhLncND55oPUmILS7eD8dzEPJRpNG5DB8o8h76l
	XmCIGcXCFu7KyK+4swfYgYFnUzJBy9Mpl87VzNh6Qsxg0bHFhe31MYcj6bSxCjvNYIu5wHy6d8E
	UyGFfj6LdKo0VYm2usKW0YT08faIr8dTcrBlwXJI/SgtxmhXLvxo7pLZag6jPhpOjwufsZxqM1f
	UUeqZEmZn9jbNiI/ow2m903zATeKyTq8PW/ORfAoZgsHGUGeTBAK0nf7mYOx3vYN0/av11t4pWO
	6tSB9G8j2W2nKSTjs4tr4sWu77Bhfz31sM5+ZfDP9b/dnAa0fuDXzmse/8z5fXp9o5zoJFtrvK
X-Received: by 2002:a05:620a:4506:b0:93f:17e6:6ee2 with SMTP id af79cd13be357-9562983dfb3mr5140931085a.6.1798730448587;
        Thu, 31 Dec 2026 07:20:48 -0800 (PST)
X-Received: by 2002:a05:620a:4506:b0:93f:17e6:6ee2 with SMTP id af79cd13be357-9562983dfb3mr5140926885a.6.1798730447979;
        Thu, 31 Dec 2026 07:20:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:20 +0200
Subject: [PATCH v3 7/7] ARM: dts: qcom: apq8074-dragonboard: enable the
 HSIC host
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
Message-Id: <20261231-msm8974-usb-hsic-v3-7-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1982;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=sRkbT4F1d/1vC+U9g/w0b2nuDYxttY9vzg2u2aa1hV4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK+yXEcf4wSKSiF5SSvgImZsWuHmiji/ceI0
 nGGtNotXnmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyvgAKCRCLPIo+Aiko
 1S/rB/0T8K+XoSXaP1HrMpR2ReAyOQnt7MTzL3ZUmWd+Q/vpINrXDmu1wd6YZoUbMQlyq/JeJih
 LmxSuYmaqGaRaFGEAFOzpRRe1MHIueojdYjLIZJYcQ47ZRQOOC8L1K0sDCwev5lvnHJozTbQXQl
 nxvDJ/y7d8HHu3Pt5N1NAceRnXo9GdtqsT74J+pjjwaWsUhWOEPXepdGeyWusETDOnHSc06dVE1
 6e2d9uqm1GMmtFedWr0HLpOXxT5lNf0e75hO8BypJISW9eLtDca9RbuYuPH/XAunk0BS+iIwXWv
 D1BR7ZP1jT3gBnEA2tSmUEro9l55eWI4bjBtczXl4xGgOtD9
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfXxIKr0F+8VEry
 y4QZDEAAZaB3QO5zrCSd1MlpU5Kvrk1zyiOZ7CVrf9OlMsl31veaWoKjGoEkRAOVJQGuDlq1ilF
 yLD09rWMLm7X4Q++LPbLsCx0ZJ4/8ao=
X-Proofpoint-GUID: XUvpcn80y1MSuVKjcZI2MnW11aoCuruB
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b3672d1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=VFyZVMh9rlY2QtTs7IkA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX6TBuuln+1RnY
 2W54VEF3X1o58GVNu7sYt3KR3c8/YmWFWFQ5FLnxt9OaUv6YwJePftYKD6nako3zXOVUDdblLm7
 cu38179M7lcZpFoCLWoo4nzSRDmR7udTMT/YwFAG1b47recMvVWwcIAkZKKEK6e2vQN/uLx+hKB
 kR9o16XsmpSPAx6XSj/hHQ3gIAZIZbeRRo1EKPBsR/t+rIJL3wbZ4DzkxrOQUiX59wjX0aLP+1A
 xklkliRPfZt0mjPEoHW50o3x1274cfrf8vioeq7Xq4oikYMNdfJbOu0Fo7HxU6g3rLSWBCMSJBs
 eN/X/VoIn5MOWP55GOeBqCV4XqfYcLRbexulVZoLrj/+J79NtsPQ7vszcie8k0mpX+lJeuHmfi+
 QJCK50MA5xIq7pmRyigarxOuE4cHFYl3q+1mH55R6lzqUhrxbOE1cC28CE8XyfalOnLmgz5QxZR
 rf0CDoklmVIK5DkuW0w==
X-Proofpoint-ORIG-GUID: XUvpcn80y1MSuVKjcZI2MnW11aoCuruB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310061

The dragonboard carries an SMSC USB4604 HSIC hub, but with the HSIC
controller undescribed the whole HSIC-attached part of the board is
dead.

Enable the HSIC controller. The USB4604 hub isn't controllable through
the I2C because of the board design issues, so reference it as a simple
USB device, describing the reset line and the supplies: VPH_PWR feeds
the main supply (VBAT) and the 1.8 V S3 rail the core regulator.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 28 ++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
index 96d8f7eb6e86..acf1bca818f6 100644
--- a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
+++ b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
@@ -208,6 +208,14 @@ &mdss {
 };
 
 &pm8941_gpios {
+	hsic_hub_rst_default: hsic-hub-rst-state {
+		pins = "gpio8";
+		function = "normal";
+		drive-push-pull;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_MED>;
+		power-source = <PM8941_GPIO_VPH>;
+	};
+
 	msm_keys_default: pm8941-gpio-keys-state {
 		pins = "gpio5", "gpio23";
 		function = "normal";
@@ -548,6 +556,26 @@ &usb_hs2_phy {
 	qcom,init-seq = /bits/ 8 <0x1 0x63>;
 };
 
+&usb_hsic {
+	pinctrl-0 = <&hsic_hub_rst_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	/* SMSC USB4604 hub, standalone mode (SMBus config not usable) */
+	hub@1 {
+		compatible = "usb424,4604";
+		reg = <1>;
+		clocks = <&rpmcc RPM_SMD_CXO_D1>;
+		reset-gpios = <&pm8941_gpios 8 GPIO_ACTIVE_LOW>;
+		vdd-supply = <&vreg_vph_pwr>;
+		vddcorereg-supply = <&pm8941_s3>;
+	};
+};
+
 &usb3 {
 	dr_mode = "host";
 

-- 
2.47.3

