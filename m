Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730445;
	b=yhVAPnzQ8khu6n4u8YA7sK663oG7jkRtiZTGDxWHCJOTfSnffpEw5R0N606E0we8eAxs
	 nC2UA+GvV7p4UotiGTlQpHR7EiV1lFJ5xm9skIgSofvuDFozomAHBTxpgczi3m6KGItpi
	 2spqjhbRlBce+2ce6RvxBoOe1lRlZpa8eaU0DMuyvbtt8vFOpinRUFmvh/jHqSRTa1Kwy
	 DWiVFHuQFNgJLNlsB8G3Aba1vaMKOhKOqA78dPigiuvsCBRiq0Nl2JcMIkiGvRTb3XiXF
	 jC3TfIbHVx9iX5bKF2vdje9ebHLmK+AQqvAW2mYNKq9gS0vTUPgOkO7LaJlqoSaZ1rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730445;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kW2wyaQXY3A8VbA87FIqHB/g8/KPZXPubsqJ3+SBoDo=;
	b=oN4Ty7YEn52LVdaiSb58PRLvSGnOfESSmxj93rqVTVv4NP7e3VnsuWQYNPFy8jkrwG6R
	 WaO9xuUH1pPTBogfhRXoASGMiU7QYHVD5zwjIhxUgl4PPnqvumidSoBl44YWjbqmYyl4i
	 U5JJoRrPlSDBYPVpMQA+yKEryM9V8N6hW5cQCoLEX2dw/bG37xNvGtQmriT0POHSo7UGt
	 81CMvYYpAqRGQv8N33csb3OkQs3dDCfDQfVV3KDGkylfIeNOKKt+BL4LHTwmx2Jw0wtVo
	 hclwi5ulkh43/dz9cPXv+Ub6/SXQTJIehU7RXqurkftG7YZYQqdV3MV+zoAex6YE9cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vp0n+QPM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yn+GIsTF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBDC606A685
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BBDC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vp0n+QPM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yn+GIsTF
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCg3rr3145045
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kW2wyaQXY3A8VbA87FIqHB/g8/KPZXPubsqJ3+SBoDo=; b=Vp0n+QPMAkgrO/JR
	RPNwajg03AqYX4QdCBvB2u/ry1u5TbEbel7X4eBn/zNLISGXkQ2GiugQ5tcyuFB8
	+5ytBlwiCrtOyAFVpzsJatYOqty5lI/fbl+NbHIoZ1rLP0SX3tq7OCCslYx7+J+E
	XYXR/sRDZDBWivECJDirYMbyr8YyKEQPA/yZVYXv7HIq5OvO8UscvaFVtIdjqT4C
	Ww7vyIOebq77KnY2YjL6IRuDVvtzvehoRj9ox8cJ3HLz7ocWcdEYn3ZRYWET1qGT
	2zUavbx7CKaEiURvHDvlNG2uR8Ah81PCloCoPRJnw5ZjSfGCl4cuMrdeiHg17jad
	fszoUQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6u6vf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:43 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95266775625so1596414285a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 07:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730443; x=1799335243; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kW2wyaQXY3A8VbA87FIqHB/g8/KPZXPubsqJ3+SBoDo=;
        b=Yn+GIsTFuISPkRipL9rpDSdfvwOY5rDTDpqPeKJJAa01KayMaOiZWYLedZ0f8+LkOE
         XfrBGr3kpXKOxNnNU3aNBCwMc7VSv6XTJ7iH+bxEeTP5oKnO8okBjUUfKIM9dsN7piaU
         EpO2+KFmUFAj1yxZdll+ZPKzJFkeGYKVX72M42e9YZQM0T+KyOBkAlframXAbAh7t+ie
         JrRzdsHIsQia2naPUrRFqQkaFN1K56ryb+OxFoo86aLUa5wmLUvEDU+BiBjWVB5VnjZs
         NsiEJ996+bRPmu4AjD8s8PZ8TOIZWo3L/nwD18WNGgudeUvDObvpldnDRnnG8YwdTuoe
         cu0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730443; x=1799335243;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kW2wyaQXY3A8VbA87FIqHB/g8/KPZXPubsqJ3+SBoDo=;
        b=qC0zX8z0XtZqTWEG0xg3VZ7nb9JfDhNcSZBcTz63P3DOHA3FwBTmWV1/5BOYJ9PZur
         j8ZMDC4XvVk8/52zUFpYI3zeP/4FfiHg82fKs6FuKLDg7TWbIBpq1IJXDIqZvPP/+opq
         dEk87Llh/+x4u5gEStNnpkltN+shJyrtF4hpi+vWOhCmFE8A65p19f0mU2oaQ7tf71Cj
         VxbgR0MWQYbLMKseiL1pMFsFy/xMhJUTwFxUDOmw4ifLPqCw74N1DFtIPBPDXLiL63uN
         DPw7uI5ib0v35TC7Zx6mUijZu5fLWfhzyI2B/me68uhJGnlOf99vHlSlWfki0Hj7ZgmL
         S2tg==
X-Forwarded-Encrypted: i=1; AL+hErHZP6ue3w90kcu7hlrhJFCjo1GW5aZEyNowBrAME/Nbs5HwkGOrzX531IrsiuDdBbymXsyDRBzTkwGS5hy1@vger.kernel.org
X-Gm-Message-State: AB4q+uF9xi4CptmLptF00aqmJgDSz54SvpNtzqCr7vNwdvTzU1v4yfxI
	kifttVGeQW2QdzmNC/flg//Ds3leghO1yi5IS52FKXBU4T2guRP0C2fg5yJS5cW+HytaOZPLksz
	P1Mb3Ft1uPpS9IZxS4JaddfWPNgp7jQvJyNC1FAki57nEM1AuHgP1z0wIVCpPSnDuDvga
X-Gm-Gg: AZFdTZeV0oQ4nUP9wdg4Oj+JrWcQwTeUUpvx1SCZUi/oI5pf2xSQxhAB9huaCbopa7T
	PXFGRcTxDEZZuDGJXq1jc2I+JNakZpgTNdcXd+EwDrOla3eX9ATnpmb5KCfCrvbqOMfZ7lkQLPL
	3Z23MHkRO4UkxxmP4eh7/NSNQhAWrx3Mg1qIBMMYz7wcr6GwXeU0hWPCIBz196bfV+HeH/NI0y6
	T24d+OElXo/Pp+o++m4aNmKmz7IyEW5FbUPjb4UgTR8ZpL8d6BcEUg0rm48i3vQn3nlQkrMdaX7
	k833qqDuuODCxlY5m3zePnKytSQemxdtA9b91ztlYL4kjxlaoCu/yKbWiY/8vZtLtC6xszPDEsi
	yxdEBm3C1dgEOLLnw9cr6MQ/OK4Mg8l7qJVjy3/CKoR63Ffc5n3DM5juRHctvn2Svcv7Uoi+u/S
	s8EYPR2qsTxGVq6AsGz4HLal01t8vgPrgGqj8lwr4K/7LqAW62YB4OwwVKhTYBIc/f6djR4fHM
X-Received: by 2002:a05:620a:3915:b0:947:7f5e:2b64 with SMTP id af79cd13be357-9562b366658mr5343084085a.18.1798730442817;
        Thu, 31 Dec 2026 07:20:42 -0800 (PST)
X-Received: by 2002:a05:620a:3915:b0:947:7f5e:2b64 with SMTP id af79cd13be357-9562b366658mr5343075785a.18.1798730441973;
        Thu, 31 Dec 2026 07:20:41 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:40 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:17 +0200
Subject: [PATCH v3 4/7] phy: qcom-usb-hsic: engage HSIC mode from
 phy_calibrate()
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
Message-Id: <20261231-msm8974-usb-hsic-v3-4-d48dbdedb45d@oss.qualcomm.com>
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
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3025;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=76Wad3evzQ/cpKnofDp+HvrxeO34iWBMIdKASCzVijc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK7Ysf7CpSV6WP3/O2f4G67Nrfnw7x5pJ9Io
 mEBG14o2CCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyuwAKCRCLPIo+Aiko
 1TbmB/4kA8rufZunAnA7p3Wn+4d+hpkJbNo7vKYbbljot8+ry9nUCegda2L4ZCIVIAlmo0mqq4Z
 YDEAPzspmKfifNPU1hzlBrZfUTR7tQqLYI5F1KEioYZ2sqht1yirPAQHcsmMjjU4wyg2zBSIJgj
 +eS0Nkxc+6e0pBaIxXHUX3m8RqmoxN6t/3K+UCpA+qPPjANlcczh5u6jKuTM3CFOkkN8s0Pqa9u
 lCgSf4Ebr4ocxh7lpChWTilIG5cMQ+Ko2YKxbBGYNbGtFTQaHaDn/DqjRYs86V0H2VAUw6OYEFY
 VmEjtSjI8swnF4DMt2S6+/7F73Wp+HlYrwd8tKwcD02HylVQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: lhWuwiPYqRna1dSAIGXK4ucHgCoJhe4J
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b3672cb cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=0xrA-bSJ-g1zX4FYa4YA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfXyr0AsQnSyqe+
 gKZfk+qjDLO76XndVFcbR2oIpGeLqOEwiovooZTPox3R0O0v8hQw3MYehF8RpEHe00DkUNADwws
 59U9T415w+jG7bk7EmdAMLJbwltTPFg=
X-Proofpoint-GUID: lhWuwiPYqRna1dSAIGXK4ucHgCoJhe4J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX8A0EZRRU5QXC
 Q/mBhOhO42B+JAuuEumskkufgZd/Kw98p6Y+FtU6O+haiZaXUSzUVXxdA8v4ZzxPzNJhljJWYWy
 eyk7pGLEZV3KJXW6C44W85W+rdn6sxbWBdHNXeWI0N1KNMKqJ/MjcQPeJOG9aMe5XwxacRwUWTv
 /5bjA0FcMkf45PhySRx5Y8ZwNFXkWpfxJF9MxiHPrpQi9u3xzE4XBY/I6GnmRarZdJoNiXsxyQG
 KVJSouhQi4cVZiGcHxIHPYRJ6GdsqhOlvmyl7wnljWlpHD/E3CGrGThiR4pSwZGjU0hfrFHpz1l
 V43QzB6+DHsMRPn0DaytbjJh3XC5EZs+/Ya1Lu+9rqKc0P367u5CKZirejTLvmmpHpUtBrtiZ4C
 4xjs651onE2gWRNsyX3CZoNemoWsDayDURCpF864JMX3Ug6UxysFDdqGmGpjO94UNmtnc260V4x
 C2GJzEAtuXKHpHzmXAQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310061

The PHY power-on sequence ends by engaging HSIC mode. With chipidea,
power-on runs before the host is started, and the HSIC connect of an
already-present device is latched at the moment HSIC mode is engaged:
performed before the host runs (and before an onboard hub is taken out
of reset), the connect is lost and the device is never seen. This is
why the APQ8074 dragonboard USB4604 hub never enumerated on mainline
while the vendor kernel - which performs the whole PHY sequence after
usb_add_hcd() - sees it on every boot.

Keep the calibration setup and the pad mux in power-on, and move the
HSIC mode enable (and the auto-resume disable) into the calibrate op,
which the chipidea host now invokes after the host is up and the
onboard device reset has been released.

Fixes: 605b8652f7f0 ("phy: Add support for Qualcomm's USB HSIC phy")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-usb-hsic.c | 32 +++++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
index 46f3a64f728b..a5bb386b2103 100644
--- a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
+++ b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
@@ -63,17 +63,6 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 	}
 
 	ret = pinctrl_select_state(uphy->pctl, pins_default);
-	if (ret)
-		goto err_ulpi;
-
-	 /* Enable HSIC mode in HSIC_CFG register */
-	ret = ulpi_write(ulpi, ULPI_SET(ULPI_HSIC_CFG), 0x01);
-	if (ret)
-		goto err_ulpi;
-
-	/* Disable auto-resume */
-	ret = ulpi_write(ulpi, ULPI_CLR(ULPI_IFC_CTRL),
-			 ULPI_IFC_CTRL_AUTORESUME);
 	if (ret)
 		goto err_ulpi;
 
@@ -85,6 +74,26 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 	return ret;
 }
 
+static int qcom_usb_hsic_phy_calibrate(struct phy *phy)
+{
+	struct qcom_usb_hsic_phy *uphy = phy_get_drvdata(phy);
+	struct ulpi *ulpi = uphy->ulpi;
+	int ret;
+
+	/*
+	 * Engage HSIC mode only now, with the host running and the
+	 * downstream device out of reset: the connect is latched at this
+	 * point, and a hub that has already booted asserts it right away.
+	 */
+	ret = ulpi_write(ulpi, ULPI_SET(ULPI_HSIC_CFG), 0x01);
+	if (ret)
+		return ret;
+
+	/* Disable auto-resume */
+	return ulpi_write(ulpi, ULPI_CLR(ULPI_IFC_CTRL),
+			  ULPI_IFC_CTRL_AUTORESUME);
+}
+
 static int qcom_usb_hsic_phy_power_off(struct phy *phy)
 {
 	struct qcom_usb_hsic_phy *uphy = phy_get_drvdata(phy);
@@ -97,6 +106,7 @@ static int qcom_usb_hsic_phy_power_off(struct phy *phy)
 
 static const struct phy_ops qcom_usb_hsic_phy_ops = {
 	.power_on = qcom_usb_hsic_phy_power_on,
+	.calibrate = qcom_usb_hsic_phy_calibrate,
 	.power_off = qcom_usb_hsic_phy_power_off,
 	.owner = THIS_MODULE,
 };

-- 
2.47.3

