Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969312;
	b=wOG3PrD1IgHbQ9HoByRzXYMSRxHTfmputRSDkkiPDmrhzd/OyvQ2Xhb21Fhp5RwrUneW
	 Cw8phN7PRJ0O+/Qs1pn3NFL3uO8+IOendgDQKIlNE9ewDmnhLUetS8fnFVN6lMyZlZshU
	 iXmTOD5XH6sn+LpTVgN69wVT60uiuXRaUEGm5Sb7Ch38p3YvcdSzlPdCiSU1SldY3SinV
	 YsmiFAuARwv4vvjweJfh0dxLzkfhCFn8X8uALptXL0e0PY7d2eaL/7NgFfmGWyGWi+yty
	 dKZjJ41vHxA4i1Nn/+7/Kv+yAjPxSkIBQcDtPQkc4gP35fj+PYAVTptX+08Q1Udyjag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ejVM4wkSwSmCWVGbFrCGYBrrcNbpKsTNIM0YcEzbq1o=;
	b=jfpnHngzV4OWMOI1iHIUR5aTmUo5bxA7tGPlyPqXL18jUHm8lNR39l3+S+jDzdQEAPp2
	 L3ebwDGdVLFjQb3hVMzEiYuADDMV1ySXCqvxYAYnZD2R94F4B4cPAdNNhQ/V5Yi4nUoZy
	 ye8XnVZvi0C5NNb0r3t6kPp3n5+cGpqPr7fwGF+bbMUMUKz5ZBPMf8Nl4g087fYNJdwPD
	 74q+wGsFyBEyKcXjiaUe6Uxd+cqRkQseLEYXsHt3xyIMLriYWTtnjigqz/TYMeE1hEY3Y
	 +UeKDl92D3WTMWVkBV5Pp/JqExwRacLmDlZAcmYcPAthsHa1mPjoP7nl4tFCAfvcF7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lNzPgvPu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M0EWgJrw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A8F606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A8F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lNzPgvPu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M0EWgJrw
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u2DG2870093
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:08:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ejVM4wkSwSmCWVGbFrCGYBrrcNbpKsTNIM0
	YcEzbq1o=; b=lNzPgvPuoEB0OdO3nChFCnX7bTMWkG1WG2yAYMzJbkZfsZaC6PN
	3En4W/3DQseVyZuqaHGK4MXmKobCxnuHJAbG6HM4/2EbwO02NbYu/KREr2ZgiOKk
	dKrnuv/xKuP+ymius2NVuJwzpRN/ddZFNSJtVsbKdEiY1LpihT3ksCWokaDIenLW
	BUWkI5KHJqDWrtJI7vY7c79qVUWAL0QJrljhDSOG+iNEsT/q6mHJH1hKaLIv2Pn5
	gWp/qMpKiVEw36+gmKzc8gyKBSEikfDw21InsYhg8yz1jOUGsI9LYSuVGPwsrAZo
	F2rVGaDv/bx25ynF4YXO6cOXzTnU98KZWEg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb965a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:08:30 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso519009a91.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 22:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796969310; x=1797574110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ejVM4wkSwSmCWVGbFrCGYBrrcNbpKsTNIM0YcEzbq1o=;
        b=M0EWgJrw5KyC8euZEcTjt96JPOtD4eYdHnaj6D/pE9HsZz7J+flj9MFb12nzFc5M7j
         L4sFiiLo8jmGQ8Eh3i7DB9bq90tO+cgDd/J25o7bGlQiudgtmjmR70J9f8WCgZxIeHr8
         4/nlbh9bsy/iO8Vc5JvlaHw9eZgPDIJe1dgmvyZPmKKLwzrQmuiPLsqKfJ0jENrsEY6S
         uRO9ZF4wu9SToTLPTTTnDXPZxojkbtSK2xYexmDCqV5JMksydJK7CPJVJ/0b1dIHkkEr
         aKV2klDBxBgws1V288GzmkVrvBNT5Hy2EppVY7y3a3Ohck4CGbzmsWOwptDvpxo6HiOk
         Jsjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969310; x=1797574110;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ejVM4wkSwSmCWVGbFrCGYBrrcNbpKsTNIM0YcEzbq1o=;
        b=zfUk5CusEJj19U4JgOVA1cQ/r3hu3gGzNEqjbMx8Y+ZrdrWJuhexWoIWknuMYbneG5
         /2X60KHXNp2ftw8OeANakvbzt6DJBcZL7OeJSJ1+3i10cqT4VZPgy4D5hoNeHvRAIsVB
         GszHYyYEfJVl/yuW9kNHUBuPmEvPcXEj+zy2CARr7TuWewS4OBJ7QnauFq+9HQKth8qG
         cIxtqEk9x9Hjuqva/Zei+B9CqHdH0lLpBzWrn1Hg4gMN/1FSI8dx3OMChrik+++vWHQ3
         uFOqoV2EZ/quvA8IEPoehqUClEPMsr2z9lKbpIqqp0Gt6/DDFSbRO5H0vwLLzHp2k+N2
         37Jw==
X-Forwarded-Encrypted: i=1; AL+hErEO07Cq3EMlziEyNZWo8ynIQiEwbKAYzJ27cbpqymQMVHPJXW3bCOw55MwDynTkjRU1a8qDL0mDUZJVcMpH@vger.kernel.org
X-Gm-Message-State: AB4q+uGG6BlvUUZAKm5a5trGaKVrncgt44CIqkl8pdm/Ir8xeK/evSVa
	VnGFxosq5HL/6mItwCcIvM+Eklbk4oYLecYwzlYgtdLvwk8QJascd3n3GDved9ceXulfkh8fV4l
	1WhbH6Y2KY0Vg61A9PaQrpP/t9+E2HjtvmAmfO0+jm2GfdGMLbUH9730q8qRmdW/pHQ8e
X-Gm-Gg: AZFdTZfLtldlvXWO7AMl5RBaoRT1F7d9rRVzIsZmbapbw4le3BV7vTbtgRdGXZwtKHq
	+J9jeI4BBPptrQl37byqM8R5S9FCdaUNFNw/xH7aG+oNGW2ElDBqGiS9XhLOCcmk9qPhkpKnEHl
	A9dX1u0NCg2S4rPpUbmyYzjNezgbSjQBub+P3+xo/JDfDKapctLcZHAVpYBZUglV5VHNtK3bvNj
	zkkQvcPSCEoWb/+wV3hEGy/RyJtKCS20/419YBWyOc5vm4LK8ezFp51tcViA0X/IMu4LJacSngA
	O0xZ8rC4ECehbSLWKTC65nB6CPdOLRqpQL6UU2sqpIecENLD038MxuM5Hxl22xyj41rOKNQs8HL
	YZ9Ftp6FLpOhxL6cQh8ZnsgTaIMmeL40vv5gndSC1Zf+DhT4TZCTFKRo61THIW2xaiSd8FqJ5z5
	HCYvQ=
X-Received: by 2002:a17:90a:d003:b0:3ac:4e18:237c with SMTP id 98e67ed59e1d1-3b8ba01cef2mr1281598a91.0.1796969310169;
        Thu, 10 Dec 2026 22:08:30 -0800 (PST)
X-Received: by 2002:a17:90a:d003:b0:3ac:4e18:237c with SMTP id 98e67ed59e1d1-3b8ba01cef2mr1281582a91.0.1796969309710;
        Thu, 10 Dec 2026 22:08:29 -0800 (PST)
Received: from hu-taparana-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf343cfesm1626117a91.3.2026.12.10.22.08.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:08:29 -0800 (PST)
From: Tapas Rana <tapas.rana@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, Tapas Rana <tapas.rana@oss.qualcomm.com>
Subject: [PATCH] phy: qcom: qmp-combo: tune glymur USB3 PLL bias and PCS power state
Date: Fri, 11 Dec 2026 11:38:24 +0530
Message-ID: <20261211060824.538995-1-tapas.rana@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-ORIG-GUID: eZGsTD0hd6jrvVsofPkggxBKBCcOFwBe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfXwI7PL2MNvWKM
 sphbn7cV82ctRfJJkTK8GQ6K+Alynhfw9l0JR6McksOQO6Bip2r87f8OemYXX9PIop5UR1VpWbE
 HK/dxjfR6FGuWl0CFNb//8EcToSlJ4TsDSyyj48ibAiDWyC2NspkkXVI2e4s1NhigqKF+SINsqQ
 Y+Mhz35Qj64W3YB2nS6C6Cc2ULuddXCEmAWHxwvImJpTi+xOZ1ywFWyBuzzf3i/CZ9pxb6zbIof
 DPEc/88MzAzvwhFk9uPcsdm8Gf8ibKse4qjcw4OLL+g9uSj0rxeWky1nUVXx1R3miiKI1MT8pan
 h5TvihIhyVMuYe8LL0z4iAzNs4ifObrm7jwJpACUpM4n+4Q58y5HNgQ1sYGaqZdytG3QRBVdi27
 d/Ev39YMCHCkG0qbVfHdP1lcxr0gnIUbI9Ggfkc530gFeyEd6AW+Ix8CkVMzTKl7a4WLuubzH24
 pOsRf0bhsL3es5crcIQ==
X-Proofpoint-GUID: eZGsTD0hd6jrvVsofPkggxBKBCcOFwBe
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1b935e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Y6yTTiLKD-yg5Fc4XskA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX6fIVXSI6LNhX
 h1iHFb+7W1NSWR1qmJQYLzCGBFBSrwTdYrxevS7V9MC5vNXrs8+uwwEgrFWn+QiuMhHJw6dhy8J
 tjtljvyBz1bVUu2oPqi7K8STguJzFXE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110024

Two registers in the glymur USB3/DP combo PHY init tables are left at
their power-on-reset (POR) values, which differ from the characterized
targets. Program both so the PHY runs at its validated operating point.

QSERDES_V8_USB43_COM_CMN_IETRIM sets the PLL IE-branch bias-current
trim. POR is 0x20; the characterized trim is 0x0a. At POR the
charge-pump/VCO bias runs well above target, shifting Kvco and
charge-pump balance off the characterized point and degrading PLL lock
margin and jitter across PVT corners.

QPHY_V8_PCS_USB_POWER_STATE_CONFIG2 POR is 0x0d; the target 0x3d also
sets G12S1_EN_VREG_USE and G3S2_EN_VREG_USE, sourcing lane bias from the
shared lane LDO in the G12S1 and G3S2 low-power sub-states (P1/P2)
instead of the always-on analog supplies. Without them the PHY forgoes
the lane-LDO power optimization and loses the margin downstream blocks
expect in those sub-states.

Fixes: 5b289913959b ("phy: qualcomm: qmp-combo: Update QMP PHY with Glymur settings")
Signed-off-by: Tapas Rana <tapas.rana@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 813a0955c591..cc30036e33e5 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -386,6 +386,7 @@ static const struct qmp_phy_init_tbl glymur_usb43dp_serdes_tbl[] = {
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_BUF_ENABLE, 0x0a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_IVCO, 0x0f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_IVCO_MODE1, 0x0f),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_IETRIM, 0x0a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_EN_SEL, 0x1a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP_EN, 0x04),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP_CFG, 0x04),
@@ -430,6 +431,7 @@ static const struct qmp_phy_init_tbl glymur_usb43dp_pcs_tbl[] = {
 static const struct qmp_phy_init_tbl glymur_usb43dp_pcs_usb_tbl[] = {
 	QMP_PHY_INIT_CFG(QPHY_V8_PCS_USB_LFPS_DET_HIGH_COUNT_VAL, 0xf8),
 	QMP_PHY_INIT_CFG(QPHY_V8_PCS_USB_RXEQTRAINING_DFE_TIME_S2, 0x07),
+	QMP_PHY_INIT_CFG(QPHY_V8_PCS_USB_POWER_STATE_CONFIG2, 0x3d),
 };
 
 static const struct qmp_phy_init_tbl glymur_usb43dp_lalb_tbl[] = {
-- 
2.43.0

