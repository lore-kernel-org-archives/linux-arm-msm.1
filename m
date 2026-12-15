Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354912;
	b=0jqlfno3EMYU4IqEnn9VXuvMrZ2BVbbrTrBecGImhqnfXAWYX4PaQm5PwCNHzHthXlSa
	 vF0yGP/8z/s2VdxwT+Xz/AbZ/rAdB5ReiGs+AY0w2T0B8LiZrgoTH0TednqHs6A22NoPF
	 erE21psSIPogdV3PCTslb3kz43y1rx6mdI48q0F2bCrjbNYeeeNKDtK9m3x6xqp+s60Fv
	 u2rK3jctoQlkFgtAYwsIWePoodjSX7e+8AfLXZj5zvoCYUnZYCZWjeVoqgvh7IlAr6DsT
	 HsHkbhwanm12FjmqI1bQLDRWokfJH83djGADO0rSg0RZpXAeaxr6uZQlDBb6xrma3tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cacAJn5VC6OZCcNTn6BixFvOVvW0BT4DLV4ApON/QRo=;
	b=UDBF054UZJBwua0YzsnqafFXt2VXPx/WuvjoPXKeQ4tnh7ggMtY9fQfKatHCzTkfciyA
	 AUw5O9iAkteQp6EwJ5ON3rMi0wC+M4mlZlnFsBv8ngPfjSpxdNJhAXEkbZQRLUHXu7qcH
	 z2Mi2JI7jwLFREwbWEhn0cbPz5ZQKSD/kbY2try5sMd2cjBCQkcnO0xH9+qCS44/YSarY
	 fW2sZjQeHx2p1EGYaGjto3YLoHfOrjw88ZXNT6SZiIvhcu5A1aUWgMqAQ9lS/2j+Vo+8Y
	 /2ukAVNBvGTCzdMHngYnA/m5Oq4QJrwDaezYSUtfIfl3Zj4ZHAoAextEU0N4HONd+zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g2ZX2Eui;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Paxei4P6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4E1606A32E
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C4E1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g2ZX2Eui;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Paxei4P6
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwB3m889063
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cacAJn5VC6OZCcNTn6BixFvOVvW0BT4DLV4ApON/QRo=; b=g2ZX2EuiCFUT0Q/z
	WYobeMbOpuFltTY7PWnY2XbuQsx31HMIxE4I2csTu4tp94Ewc4RbNwOf/m7xeEy4
	j74N2cGjnV2SpBZ7iL+aUQtlbOhLIKyWbc7ZqnujqTPDwG6v9YmGqKjyNprMkTqn
	jPi4XUHcN9muffqCkAl3UODgHoJhzQqJeTCm3pxxG7pWqqHmOqcz8OBwIvg72y2x
	kKsEWQ3EzeOyUtg/8+EOH1NHHC49Wi0BcXWPDqGvecauX3jyRx1LRF+LhfgYaiNw
	nragzsan/hybzOF1G5xRzoKUeTQH/16FarHb5752aOmSP32DqyeK3LTjIfic5Hcl
	qq00lw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m48b0v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:11 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-990aa76e3daso200703241.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354910; x=1797959710; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cacAJn5VC6OZCcNTn6BixFvOVvW0BT4DLV4ApON/QRo=;
        b=Paxei4P6mmFKIlMsC3GHr8snV6d6c4dKFiLAC12r9QooPG5dahS0r2Z5pcLit4iRa+
         39qoJQQIPX/VwKiPkM3EMazUzPd/X/SM39mC+r8gKc7Wweu9pQ4OjQBYf8/sNLI+y7xh
         /bEm0h5CGdeTdxiFvbkYOl9ORtrMtw/JoOPJet76XfJgwjGWBlozGHNzqKRjbqyhBXp8
         +6u23ICeWQ39m3Gg2ObVWSoYIHXeG9YokYKKFXj7spj5+aGevAM4XfegEiMNHM2utJ/u
         IWRuMG9MiMFZuEMZ4cGGifOMr+jhBhd0Jzrze80lJvkpF9BMTfCOnjcRFRkgU9zQ+zDq
         6wtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354910; x=1797959710;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cacAJn5VC6OZCcNTn6BixFvOVvW0BT4DLV4ApON/QRo=;
        b=cu0H1BnDueLqwORkvwKnkr2HyrisJf3nl0EUBZM5wCW8R9CIAtnuOfg2Q+V2+D7lmn
         XlVLW9NErEwkQEZFkFgRmhmeSjrcgit/LnhZWV9dzoCy5GLULDD69W5R3SAQd034A7d4
         6njX7yoD2r1WX1z87o3bZmKllGcFIklrJzFjb1M6nQeIRR22gKhl7bzofsZEyZjnJyta
         fXyKCX8c9SfmOL1gE/IGuQ9RkFnVkRzHuWgnopThTBTyJgdkAD/kuuQtAXxKlxP1Eorn
         6vO++/gOs5NXxIvwJ+caXD93eLZ3W7eTeqBRuNYh2PecY/mEOKP0/Nm741XpxcYbfV+i
         5wRg==
X-Gm-Message-State: AB4q+uE3qA9hk3zPUIR5cvDX8nLpTNMyvExNqWmWVEjB91cGCarZl1YG
	ATGOboUzx7T25r+Rq2DzSUsnFZaY5dyU5rhfEIjyuOv8w43U9w11Rf9/ynBOULKjn+VYnO+NoY6
	/jM4q2Ei8Z9QLpxrhsh9QZIf/gomzEF4Aj5ZlK9yEWKv65k/5PdSBaVM9bUe13q6gojKA
X-Gm-Gg: AZFdTZd6JJXz4C8VHS/bUb3MFuh5mpw52KqiRN4LsorGvFzpW8ySiSmqbKhGVUexubn
	tC+60BBww11M27s7orXThjbTQ+BCwlBaGm8Pbc6VfL9QHoJEtwj0qj/M7Gn8xM6lH6E3TY7nukD
	u9MYrHkzlV1tCWSRDv1ndEKz5zY07uVJDniWAsliPWgkAFyXF7sF/D1FaoHNV82RPL5a5515Pbt
	9nJHsoMuJhEr47u/cDqvRuMTXQcOJ0PDvs3A+Kw07rVXJpjUnTyIclGldW1nDRLvhc+or4kILzy
	c5uluFyoEHCsxIgkf/JY+4gESrRj//rQtqQPQDzy3IrRaIjfVzVLdS3YdoXOVoMduiTGAhTjR5g
	8DgtaqhUaOJngYbQovYDOm3pBaLzrCybOhMA++MvBgJ/2qArElWywmgBkGkBkvAXKY7FzU0MOgb
	oCWXIH5e1yKC5fJ13aIrqhT+YnDRf42QEbZxnnV488EbU1on4hmjv8ansxKn/IoqrSqmtIq1J3
X-Received: by 2002:a05:6102:2c82:b0:7d2:9cb2:88 with SMTP id ada2fe7eead31-7dbd04adb18mr21217137.32.1797354910306;
        Tue, 15 Dec 2026 09:15:10 -0800 (PST)
X-Received: by 2002:a05:6102:2c82:b0:7d2:9cb2:88 with SMTP id ada2fe7eead31-7dbd04adb18mr21190137.32.1797354909737;
        Tue, 15 Dec 2026 09:15:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:47 +0200
Subject: [PATCH v2 09/14] phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db
 property as documented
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
Message-Id: <20261215-msm8974-usb3-v2-9-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1376;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/fgZowrWg3Dr9AhZGMy+CfKsP4VcxmJJuEgiyIiypSU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWHmNT4aqkL/2V2L6DFJ4vug02nHQcCpADeA
 tgndZVuLK2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1hwAKCRCLPIo+Aiko
 1W/7B/9nNExB4LjNHB2sWOhV3xxss+OSJtcsErvt3qgFmQZ3OnzqZjlsRvsuFB4Igm2pN0CZz1I
 Ma0SrbY/tBk6J7SFFvHO43JZMZlYNPdf9gtWuUwCr0AxcLmL/64YDmn1rNhed3QbJ21XWm0CPeq
 tYB7GcGL140rHbJI9jkTQ2FI9hGPFymnRW7I1OkRdkiCHhK0oGcd78wPzC1TxOrHtO3OfekyGJd
 prw6WSaPkIPJ3INoYQPkgcz413nF4BtuQP01QIFxl6eltua8OZh+uwZpobHSCdrBCDonKzmwmkX
 7UCMPsb/RAUOoMdILb88ymtacBhMwzimVwJ60EKTPlR8kcxA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX8tAdzRfJyufw
 LV3HTV2H2x00zeOQzyM3B7MWEReeRi/Yd/Cwbcd9DTpJNAxdgbE5GYr5ewtUQ1IKVdU/x1vSSR1
 RCZsR+KhemapQEqyNbXipUp/ghGETVM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXzwMwSS05RZK8
 Pp8rC+2DI1BHOr/Kqwj0TmReDcZ23LwoUO1uUSIn2bi+OAylZLpqPikt/9K4xPJbiFzRGij/RGK
 Dair0slgV2WN9kyjeRlHf008Qc08lHkUVn0hjfIl9aWcQnTE69oyRm/7Pq55KHZr8IKdnnnqAB1
 0ISTjk0Fc/avWNv6vaNbO7HI7TJ7BAzfNNjSKXdrwkSWN8zGVP4U+Xeu/rb6v3pLv1LgkDYErOI
 pvqRfwdNipuk3vnoYr2MmHlIQ2+NKLy7ze6s58Z5t3Z4hxoTrBFEA/NckbWDfj+X69zBTHf0pxj
 Zts71qBWt9rFFUhJwMbqLrBRUDuE/DKMUiUgzU8xEMFYULww0YI/pzRtY4mhtI51dBcMj1yDNY/
 g17At02ev4Qe+NX11Z5RBuF0IuhtES8wepkRrRrl/gREc7YD7fBp32LUVmVMgwUZ6GwHwUIIrd7
 OtHd0ZygPb7nkjAt0ig==
X-Proofpoint-ORIG-GUID: NYA5A2-gLc3rFdu8GwGv1V8e-_OJ3A54
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b21759f cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=l02VEh0-TEfkkUfrjp4A:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: NYA5A2-gLc3rFdu8GwGv1V8e-_OJ3A54
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068

The driver reads the transmit de-emphasis override from
qcom,tx-deamp_3_5db while the binding documents qcom,tx-deamp-3_5db,
so a device tree following the binding is silently ignored and the
default is used instead.

Parse the property under its documented name, falling back to the
undocumented spelling, which existing IPQ8064 device trees use.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index f3a0999f6f6b..86caf9320683 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -527,7 +527,9 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 				     &phy_dwc3->rx_eq))
 		phy_dwc3->rx_eq = SSPHY_RX_EQ_VALUE;
 
-	if (device_property_read_u32(&pdev->dev, "qcom,tx-deamp_3_5db",
+	if (device_property_read_u32(&pdev->dev, "qcom,tx-deamp-3_5db",
+				     &phy_dwc3->tx_deamp_3_5db) &&
+	    device_property_read_u32(&pdev->dev, "qcom,tx-deamp_3_5db",
 				     &phy_dwc3->tx_deamp_3_5db))
 		phy_dwc3->tx_deamp_3_5db = SSPHY_TX_DEEMPH_3_5DB;
 

-- 
2.47.3

