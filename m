Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380807;
	b=p68BC0XpqCBfNI2dMgPLpBC3cus3WbZpG8ooLDycvA0RzNO57kk0sYjWzrr6YRmUuDHn
	 or1l14g3Jh5RHRuHTDTJQ8/6zQgbYhofOWy7OowCPHsKYnhm8kppBM5OsyLFoYVvBYsR4
	 PXc13cIhEcWsSB9wLUXde/KE/IYH9c/DO9aYA+AB0axhVX2uc8C3e+DBzolTrUi7zrlm0
	 +Zb4lw50D6UyWqPeiF31A5aaIFjpkWKVb2jDIoKJ5PXGKu7v23uYD5ZFQi+GQXsy3bkx4
	 zKOIS3pIkiGSurg5a1iIgyI4k955NkWQEKF5OiaevFoRGBJeV0wOZbrKgtszVVTtcGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RIJEwF2tVG199+TMog912aCNQ8PdSdbEPn+djhs6Rt4=;
	b=17SHxI0r9AhSnQjXZsmF+Qi6Fz+LgnpN5zkh4vo/LVnHyQY3DpQRDJZOuHGcctjnDHjM
	 0AjlUj5ytVxfv3D7kf6AoxtLarXDKjB6GZNdQdtvlvoU3js5mmrFTY0vePc8vjzSBHvaW
	 3TIS8PZEeqyR7qagCNIsPxazwutaJ3ZkVVOvQDQBy+12ubQmIOgHCisuTtXBayqP4OfuM
	 utkfr1TPB2hr4n9Vfxi28f1jpbegMpstYbTFp6hWNlTf9cVVK/3ghOoS8dxknmW8bJZX0
	 RldvnZq4xbqSZhLEh9hmr/uceL9/MKPGcjyBNzggFuocieRilldVuCKBsjxyIWct+Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=et0wC5Bg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PIMy7JZV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC467606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC467606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=et0wC5Bg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PIMy7JZV
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGhjV1982971
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RIJEwF2tVG199+TMog912aCNQ8PdSdbEPn+djhs6Rt4=; b=et0wC5Bg+DktG7Za
	UsYzZwX3pWZhpL6GhTmqDDFkaXZRSypGzsYjH9yGmXLtB9XEEJbG4yWW903rGpz1
	FgS5Y6mN6EmUNO7DzfIWmOyQjI0C7N4Po3j1HSs0JEyAy2JN96y9Bc6tBdje28D4
	WkTwfm7fdACsYvXgIdEG/+d1wpag9uYx3r+One61zRwoAZf5FliLl/rDjaWAj0js
	pyDW14Pj2XbeQtX2dZADoNe2Q/qlyszd7dE8M8bi7jVMYrjpW4OK3olVgE4T+/7G
	crrSD0XKoX1ihDXfjPmARMKYKoUxasQ/xEQLBW3RQ2omR5GF/sfj2QXehSeW4ATF
	rNo1ig==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0cft1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:46 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9213659143bso27228156d6.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380805; x=1797985605; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RIJEwF2tVG199+TMog912aCNQ8PdSdbEPn+djhs6Rt4=;
        b=PIMy7JZVztCKqvPkKV/qtOu8j8B3SYOkN62yTsXag53j9sSz8LiSZOLnfPDIOjwmme
         5Ei6VWZSn9qpFD12vKX+KAl65SyZ7hcoeWxnPDCQKtipoEpeL617gWpoALzv63BnY3Nz
         db3yuhZs8uIBgf4AjwL1ELQ69/njYq+6rshFXLvD6suNGm3pEtQ6wP13of2+82xwcIwm
         xpujvcUg6LX6SEx4MdEax2UPG81J0rFPpLEtN00L29nwAC3ZaecI7JMvHfyfheyUpVqi
         yaxCY2S+sq5gOJooL8fWhJPusuXid4d7NLmVSup99OinI/r6KdMkQuRyBdJq+1ng2/ME
         TVfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380805; x=1797985605;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RIJEwF2tVG199+TMog912aCNQ8PdSdbEPn+djhs6Rt4=;
        b=VMNdx1GqfADc1qrwRo4GkZ+oDgx/X9gvdnLPZod80SiLVWYXuQDoiMS+uyDG+dPrsz
         Z0fq0IBaVH9khM/DEvXo1YsU/Sy9Vai+vTWsM8jNsa73LrZju4Ca8P/O8zpNShpd+Hbv
         rs1ibLOlv6tf0Dseltxh8th0U2VuzlMdHmdrusDOIelA2cK0+YcGCoxqVS2Ieo+ZWDG6
         W4yEBPmw1qOWyZ3+lnzuAscpRTZxrM7Ix1xgZysrr0H5/X9Ojzcj+WQNNGXd9FDaueWe
         G2bxPM7c0EcwtcDnfyYSMfFbws8A0xr7k0bLK/RIu+JWgg2v85p0U0x7lTognqjt7AYJ
         8frQ==
X-Gm-Message-State: AB4q+uE6pDi+oe1/yP6Rjw/DAgdqXjZotj0cD7dNuoUBt1WGSjx3zwTh
	J1qZVT0ai+TRwP1HBlYPePGeBxw9M57m6C/jnMMZvRkgw1onz469bPOlpKSAcSpPtq7tvPWd1tX
	StvITVxDhOdaw0yT+07Lmt+T1mnboGKKkVVylhpAfypvJ3zRjFKpmzv0StAXkmSFa1nEe
X-Gm-Gg: AZFdTZdj3FD4Ssw6zxuGpmXY9/cAgVgddhliH9C4/h6V+ijXcuue1ONI+2zzl3TOmm+
	Lfg8wTDTNGIPhIll2X52IgbPPjViJf13k1fbtztsxWinlLvzUqdyrLrm+WevaNZ9ZnXntYa/4Td
	A8nPOkAAJXWCRe6nIWRoYrg560rLkuOt0KbaQ/ZNJPz8cbIwJuI116yMr8ZC90mKm/sfZocl4nL
	+ZKMpWP8IVBRd+btRsdQWX4OnpChl+Obr63Zsd8ujJ7IyKr/mNRvUdKp9j316Frhi20r52LmOKT
	EjCoAdDxZeQncBiXWXr1i6/x+eKlHD9vwdnzr1/AukZarcxN/ZKCE/liOiCfuL56G25zI14ExCA
	2uVJ/+AiTqHl9U0U1CrgSzej8XDr/vBHvDTE5XPrb5DfjENW7b4LAyRlVWHQAqJ4fwvl339NKoO
	pGDRzmKQ5jYVD4qanOfn36ZCvypSBgUeXn4Ljw0Zp4UNwi+p9CAUJIlEXhhTfRvdoSB/uOz3to
X-Received: by 2002:ac8:5fd5:0:b0:533:33ed:c39d with SMTP id d75a77b69052e-5603fd76922mr6533951cf.7.1797380805334;
        Tue, 15 Dec 2026 16:26:45 -0800 (PST)
X-Received: by 2002:ac8:5fd5:0:b0:533:33ed:c39d with SMTP id d75a77b69052e-5603fd76922mr6533551cf.7.1797380804849;
        Tue, 15 Dec 2026 16:26:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:18 +0200
Subject: [PATCH v3 11/18] phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db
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
Message-Id: <20261216-msm8974-usb3-v3-11-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1376;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZZqdbfU4LlWcZ4LNYhdUFvfF0KK55w1f8Pj3o6EM4Yc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqq/xeoeTn2uA1FHzaod/PNL14TnetXgKtqG
 CSLnAjBPJqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqgAKCRCLPIo+Aiko
 1WLZCACIfOQUFYw5r2jEefWjMRv+iYd08+tejH0hSJEywkbkh4muTvBWG2Bz2cO/DiayR5igsIj
 fEBbM8j5Jdjsv6CW696jr7vx0sulpZ480HtNNE2IH14Pj3ghk3xv9+WQ0LYyjMNxEzbILgQKns2
 QfffTYO3CpYrSVa+u3F5VnkdMsxl6S7G9Ftzg4JoFk1TOiUXXxfcbh+g5E2MAuZEYX+Fy4kZIZQ
 scYneOTuB6S9ZZqgifC68xv2c5+WvSjjsMF+RngpcDKQ7zZC4tTrxly/3bDAHYGm8S9+saAk5iC
 NZf/hqZnTbJK0B1QB3inS6LZyD8kaTHLr/1aD6gaKcRjvdhS
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX/bsv8jQbWhkX
 Pntgp9iUcwpbOlfY1OhHZ0FiJ6HArHe1znxjttPwRRHQLJxq+U14Go6GF5KoWZ4bYRGrmH2TRrO
 Uj1/++AM8ugcwC7nL9dlFcM5q8igZVoiZEpG5sqcLqd/xw7/hoU8h+lfnheYDNyzmtecg/DodAw
 2VryHQdVwgc3dH9U3MU8RsFobqonv2ygt2x/KzUOJ6V3l0ngHhBlXhE4gPcJWrl6pbjYdKBmnYZ
 K5JTgxqtLEA4F88BhNKRFastM/IJWWkScz7a9+ozvMKGLjC02q90D63IkNqt7uXrdGkDurgB+x1
 GMWw2bm8VKaV+vD0czVJ2vw49pZuJC0f9dkdx0pufrJW0W8Ofzl+K+g2kJOw5nV6zDRQV7UTAPU
 8pSXVmVXtoMf7ZfxXZIOb9qYf4DtnvEMKixdKzJWZelNIjslE3T9RQeVMJSTRf5iFR7mqiS9WzN
 SxH1P4fWPEKT6hiVRLA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21dac6 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=l02VEh0-TEfkkUfrjp4A:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX7o+gAnndMQl3
 78kS/7hUDXNM6DowHqKs1MpV6IWWBVqNIFswS12OSxbg3kC2HxI2SbZ0/Lk6EeFW3wJjsMSBrc0
 522sfzK9Q06gY+VAzaFb87V2mang37c=
X-Proofpoint-ORIG-GUID: Y9P6fyjjTn0-cbG6h16d-m-jabF9IHOT
X-Proofpoint-GUID: Y9P6fyjjTn0-cbG6h16d-m-jabF9IHOT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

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
index 3d8c6c1ec7fd..1a0531d5edb8 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -526,7 +526,9 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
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

