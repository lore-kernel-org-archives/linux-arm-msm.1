Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574199;
	b=j5PUev1QjR8UrkQy2Vidt3WcVd8I8jSO2GsawcOEa9qznbIGV3A51aQYUtX6/+KnW01x
	 cGhb1M/lks050VoZDHjmpXPUsmUJimjmuKob4IG+zhiAgy28XQ/3SPT4nf48DFTlWboPN
	 6gAL4lW0/Dxi8xN02PeZDu5JkTrWdYaznvBBlLah0OaBdZu4+D1ZQQIvvAhZODi6d+J3x
	 ttfgannHJx3d1rYWKLD4bKvv2KLSXPH94X63dmNKNsBGX5NZfogzHC1F0xxJryNlzjrjE
	 kWc3LNkevb6WenrN6Pc2W5Q2OKpLuk3r9PUx4uMCcHvj/Mo/papVbmmgveCgXMx8q6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dIQILYZlPZqxifPAt8MtzegK0dffdn+o362LxLi0jCE=;
	b=eBbStBH6GXL0eWKp7IAwG2/QjuWRbn1aAIzjHiCe1KxfLyeAxqQZoKMij0yDvn8nf8eo
	 AgMK2BjCJ47sznknmsQ7Ly5J9O4c+LKm+tMkMiqONlhktTJaNS5ZNAJUW+L9uu64TfFco
	 QAXbwIa+dqlVyVj5SoBtLR3oNIbW8K7CkTNBgnQdpvsEAY+4ttOnk0oN6dHFCK6139W0G
	 BO0t0XrDFtVy4L9ZPZ560M17VILFOUNurb7rESink3sJq/inRauVKc39IBzVulsfWt5rO
	 bZsFgaOwx/JaTKTOfqOuvYMpXdxq1c5KHJtpGROafa/VnK+UFGs5lEy3xzbL4Y3p0QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AY1iKUpd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ca2oYbo5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213C8606A32C
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 213C8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AY1iKUpd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ca2oYbo5
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bLxD1305366
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:09:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dIQILYZlPZqxifPAt8MtzegK0dffdn+o362LxLi0jCE=; b=AY1iKUpdd5DS1Dgc
	zx5Q8pqS+GkMRXRlb91KbXZP5O4WbDI6uRyefw2k38i2tMKmAW1kLDfJ4+URDEbF
	vdVvbOKyQCBcgRM91etyLP2hvDNuMlggVN3L3vY4O1lqhq9nUqaVFlZudVVpYuLg
	So5RPOdyBI1sdJ7NHa3MkP47uy+WvNfseOqjCe3Z+wPGATZYezz0w/W0W6HApigc
	i2iaK28gMxYHPzdknwiBZFjQ89kaP8DgddLjeADlVGnyrbIAgCqH0GnSOIWDWZod
	SXzv5mg98uSeBK8Vvnw73R/H3xgCtxUo4AFcVgZV0dXtQbu0/GXTWl0gR2FFGSf2
	qEP+AA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a145k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:09:58 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9211d51dd37so38822046d6.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574197; x=1798178997; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dIQILYZlPZqxifPAt8MtzegK0dffdn+o362LxLi0jCE=;
        b=Ca2oYbo5uy27Kx678qX5GG4cah7Zowbs2yI2kMWEEM/1ICgo3RU3dkkfnY2Dtc7Nuo
         tcjw95clPgNAOYBbQzHnRQ81GJdlx8ar2/edG5RYANCZClMIUQXT7ElDmJbPMY3HrvYx
         8kCnSZ8t82sAbAGLq+td+HTXBo9mVJZUl+Lt/DyYdBh6FFy46iiQNWhtxBHfD1Rvl9aZ
         gLKlA8bO8+ZD9E5BRJBXtKnZzHUuelmGvOUIbVJ56fu9lSBNYcVSh4T0BV5CZJWoFcm5
         3XN55Jn9tVY07vx3oPXSeYC9doVheieRSd5igOS4Vz1nhtxEJcuJ/ZLHlvoWnZ16tzoF
         kmPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574197; x=1798178997;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dIQILYZlPZqxifPAt8MtzegK0dffdn+o362LxLi0jCE=;
        b=xgisew0D14prTeJsc6FN+iVZjKo0XgB85KgMEPBBVeY2sZX0J2Rklmyaj7TdZ8NgjP
         r9Xxrzty5X94eMDd1u0vcy18p35PRjc6MuNFtp9QjkUXq2mQ1hQS53D+g2cgRnojkWLc
         tKySLbwpgo1uRIPuRDo3ZlPpPLMYY5jnuZBjcUni6uXPf9tOGwGCz1NjIQ9vMHdqojcn
         dyrtlrKdqEp2DhRZs3PXbk5ROrPdde2rzBUPPmMFOQNrB2eCeEsn7fDzJ/Q87R6U5LEA
         oIl9e+1BmbKLJuEA/WS7Dk/X1GB8jVdi8eEIJtSj47TTibjrb/t64VC27WE7z/4aa9l9
         5yjw==
X-Gm-Message-State: AB4q+uFCEHUqIFIqpEGzcoTTB0x/Zaffeqo5KLT0jr33PoZhR6ykoNqa
	OnmEn5aaRySgIwqsGynA/JI/v/SXejsquFUGXU7dActrp97NQss1ulRXnXQ3EV+savKBBEVddo2
	4Jdtaj087BOFBZ0E5vOXDhYvaRfHtOzNK0O2x/e/0iY+E6OYdb+UCQXSN938SQEUxbiZD
X-Gm-Gg: AZFdTZdWxjtjfNe45+LYkE9WMe5gpv7trxffR0M368DtuQzNtZUi6pG+cZYu6yTnZM2
	ZlEPMqhIu8rHunyVTC3bPzxbhzF0/GBASXrUQbxD+hLLZhBvj6Fcu11bgc77pCJ4Qtj3DoaICDr
	MfYPNcO6LTwOv6wkjkN+pFYuD3x0a81YNzBzRvErUYjrPX6KyMxkeIBtAJYHh+2nrRDJA+pT7I1
	VxV2N7bi8SL3rXnIYhEG7fTkLPgiZ+0+Arx8fGUj51R1nQeYnOpbYdQeI8IHbMrj9Ph90+DWDcU
	WpMjwe8u/tG+DyHZMTpPGBrRZ7m4p+BZPRRQLhBCMbC0PiMQEmV0TlI8eF1xjK0OaMcbhJLkKVd
	ZBnMa52AxEbkakwn5c8DakErEaWNCjfw1RPygsvirYQMC6WMRIRngjeSMPShQjzl3261g6q4dHt
	xko7PVGyk/d6oxsm7kMZOvbCerEZjQsT6UEwt/WrtZbhghEsMEcA9SuNkK09lekCOp3CUq91Ep
X-Received: by 2002:a05:6214:f2b:b0:91e:a12c:df21 with SMTP id 6a1803df08f44-92453386475mr94021526d6.33.1797574197486;
        Thu, 17 Dec 2026 22:09:57 -0800 (PST)
X-Received: by 2002:a05:6214:f2b:b0:91e:a12c:df21 with SMTP id 6a1803df08f44-92453386475mr94021246d6.33.1797574196962;
        Thu, 17 Dec 2026 22:09:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:54 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:28 +0200
Subject: [PATCH v4 07/17] phy: qcom-ipq806x-usb: power the SS PHY down if
 init fails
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
Message-Id: <20261218-msm8974-usb3-v4-7-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3236;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=EXylQshO3wxabKdWX6iFo10v0DCVCzMTtItka6YQ46E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4euFYlJCvRt5bDLXLjkrUeBRX4SgC6jsh9w
 mMNlZdwlvWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOHgAKCRCLPIo+Aiko
 1VKMCACei58Qh3M7MhV6LiYRnjSFzGhEtgM6t9qkjMKWYvsEnclJoscL8kRWAn69sVu+07HE+zQ
 LSQhQCMyYchh6Qcn8sSP/hMXpvKco+SodbD/HH3Fu+ZYqZIVaKuMz+2BO3GSCKG8etSn4DacwPB
 xO2NkTGqf+aIf1Y3M8NGdxvssETYzTNG04m/93ZjEmsvh8G3akT+aEAakfKEu64zvvooDmRUugk
 bJZBotPx8gmaUPlJQWtl2XOqUlCaeajIjG6YsjyqzLXBvsNlO9N4bjEOyiYB2P11IskdR1JhVkx
 FSxrhT9dv+nwQOB/9FDzKvREcKLmpLz7OnOuLpm2N6Xkvz9C
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24ce36 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=6aNcIduoA1qweQH8xVcA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX8lYthOoN1I6Q
 Ke1CufcqIL/onA60PQN2UcdYaJYEnBm0UbmQd8YY1J5VP3BBodH6jjrSqoiIQ2obrpmtMxY/xo7
 l+pMvgE+kwM5zu1WX1Dmf06FXF4phwkMkrhUmsrteAH6g/XOoNR7QmZQvMBnqejAXfs7JYs/MG0
 YjIrIxvQwjnHdW2pmrDy4TCLwOXIgzNfm9y4Q6GifnZBUDymyP2RQEJIzc/HiclkrmMlfFfsx+O
 JkWAgfXEtPx7LYTLMkDW+Db3brlzFaj/v/kjgAsTw8PUfN1LxCKQl9jVJnyoHn62m28uzTmwbos
 adqad/qlIzyspbkOMtAkz6F/GbkiU1Nv0k0ThM90KBKhEsrr0nWDiAP4GjlmgLdwllwqe+xUKf9
 ET4Qmyy8G2TT1jBGJZSPyNACw6YZPQtiMJ40+tiRU2N2HkwpoaH/vt2vD4DFeyLfkw5zhNV1M0E
 jfjtlllaF39AfHqKf9Q==
X-Proofpoint-ORIG-GUID: BtAiWKpmPfHHBSaAZJiEZ8j4ZXAfYVWl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX2/g8EI1qqh6Q
 mq3gd+tLE2p6Rrz3BAjwMo2IstL/3bbxfEqeUnsiGwCLa+M1a012yWUPiIudEX1EULaWlvKFfab
 U/yFLjySO6Ekj3uqIKr75t/vk2upQNU=
X-Proofpoint-GUID: BtAiWKpmPfHHBSaAZJiEZ8j4ZXAfYVWl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

When accessing the SS PHY control registers times out, the SS PHY init
returns the error with the PHY enabled and the reference and XO clocks
still running. The PHY core does not call phy_exit() after a failed
phy_init(), so the PHY is never put back into the low power state and
the clocks are never disabled again.

Run the exit sequence on the error path, powering the PHY down before
disabling the clocks. Move the exit function before the init one to
avoid a forward declaration.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 50 ++++++++++++++++-------------
 1 file changed, 27 insertions(+), 23 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index ede53e1de00b..a228be0d5977 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -298,6 +298,29 @@ static int qcom_ipq806x_usb_hs_phy_exit(struct phy *phy)
 	return 0;
 }
 
+static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
+{
+	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
+
+	/* Sequence to put SSPHY in low power state:
+	 * 1. Clear REF_PHY_EN in PHY_CTRL_REG
+	 * 2. Clear REF_USE_PAD in PHY_CTRL_REG
+	 * 3. Set TEST_POWERED_DOWN in PHY_CTRL_REG to enable PHY retention
+	 */
+	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
+			       SSUSB_CTRL_SS_PHY_EN, 0x0);
+	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
+			       SSUSB_CTRL_REF_USE_PAD, 0x0);
+	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
+			       SSUSB_CTRL_TEST_POWERDOWN,
+			       SSUSB_CTRL_TEST_POWERDOWN);
+
+	clk_disable_unprepare(phy_dwc3->ref_clk);
+	clk_disable_unprepare(phy_dwc3->xo_clk);
+
+	return 0;
+}
+
 static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 {
 	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
@@ -422,31 +445,12 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_PARAM_CTRL_1,
 			       PHY_PARAM_CTRL1_MASK, data);
 
-err_phy_trans:
-	return ret;
-}
-
-static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
-{
-	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
-
-	/* Sequence to put SSPHY in low power state:
-	 * 1. Clear REF_PHY_EN in PHY_CTRL_REG
-	 * 2. Clear REF_USE_PAD in PHY_CTRL_REG
-	 * 3. Set TEST_POWERED_DOWN in PHY_CTRL_REG to enable PHY retention
-	 */
-	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
-			       SSUSB_CTRL_SS_PHY_EN, 0x0);
-	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
-			       SSUSB_CTRL_REF_USE_PAD, 0x0);
-	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
-			       SSUSB_CTRL_TEST_POWERDOWN,
-			       SSUSB_CTRL_TEST_POWERDOWN);
+	return 0;
 
-	clk_disable_unprepare(phy_dwc3->ref_clk);
-	clk_disable_unprepare(phy_dwc3->xo_clk);
+err_phy_trans:
+	qcom_ipq806x_usb_ss_phy_exit(phy);
 
-	return 0;
+	return ret;
 }
 
 static const struct phy_drvdata qcom_ipq806x_usb_hs_drvdata = {

-- 
2.47.3

