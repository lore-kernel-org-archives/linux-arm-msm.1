Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380799;
	b=x8bmZ4vCc6JGAGzGCFv+dSsdg6ee5d6hRQgLemtqCYnd0IyKaaucrfQF1rGiyUVRD0tF
	 84FQKm3J+3e4KJftpjZ9Q/qG1QZOJV0nNZxGRLRVGXj/G4zG3uILcqhrKX1Bt1DO1/SUo
	 8bYo42jStPApjIonB5Mi2lwm7jn3sIDVvZ5mzem0yKrqWXrVHTbwWnhRnB60K5ZD3hPDe
	 F0XhYqQF2zOxH9kQPtASuLyiHlV4GH7ZvtvDnD5P5j7y2Zc/+64gLeAu7XHC9evJ/PNxO
	 QR+o/15nBZr5OcRIA6S0ZUKr2r2Yaf9DybEJ2eIPQHgMgsY139/SQy2nDQr6XGNlD4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380799;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aEf0OKzsbDNCncoDBltqq6CpVVvVqXdCGG1AnYnZW4c=;
	b=gvOJHAnhMZprtW5DRSLPuxNtCY1sbJWUhpRIk7Pty+r6+7fkvJBjf9pRcall279jUr5Y
	 WDkMyurnSA4z/NrUmH3nsasm01hgwKqItBag3jLAr5d4Oyu6lblTIoiNlO6VRxLzBnAi5
	 0AQzzkLGiFq80fBmJLNO9snsL5rQ1XB3N5mU9jG8iWD8O6k7ONyVTh+ztjG5Y4eEOghl8
	 PClQtLjI9trToXdoCbfTnI1ck4ZEIejtxA1hz1CHpM9V1SZpttSW+Cm8XjAC9qbasxFVd
	 go1OsQnHAdZO5potnnkyBgWQfv9O5nCMEIE6Gr4lkDzfJQ9jNui2Ool904bi1JP1sQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="nQSDO/Z2";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J4l0A+a8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBBC8606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBBC8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nQSDO/Z2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J4l0A+a8
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGusf1462261
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aEf0OKzsbDNCncoDBltqq6CpVVvVqXdCGG1AnYnZW4c=; b=nQSDO/Z2RDHyAMwC
	G/49UBrOzNlBsPzppVRVxITxURALtroXrMQtBi0inKQyqIGKHIdXK58JtVxtVrxK
	IZp2qIheKgLUevd4nJTuhPhWgUh9XRQXXKlneh0p7/J8Wi2HnE/Nd7OYj9jOJvcU
	pdW/EM2ByWdGDG7rjpdpXbJqC/0hFUAQvKLPfFwU5hwRrIgwLkpnese61y9zQpQh
	ld6RzrgjG+gF94aiqzTzpx4nTIrNd+4w3Egrk2PKYGRWjPEsbYUP1g/Ku2lxevq8
	/uio9gVjrNhUuiBcADr34RYoo6X1zUy9sAcxEZeQ37uEBSnK7S2DMF3udAfIP/4r
	T/2nFg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m49qqg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:38 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536720195ebso26378251cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380797; x=1797985597; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aEf0OKzsbDNCncoDBltqq6CpVVvVqXdCGG1AnYnZW4c=;
        b=J4l0A+a8YX+pHDUKZhv7U33uMmgCSpXABRB97kE0wdptrnuLDZTgu17cBBdZu6/R2U
         3xFIku671nswMGu9IbKyKmdVRdiS1deTbQymtHKt3vczWpHwFRYQf5x58xWs9/PszIcK
         7T/ZadFYUg7+JN9VLWiX6qG6ozb48ZYzUkimqHsqmS+dpqFqlf+EYfBOsK+HS27FDLJH
         m6wVzsBGln6Xd6aV5I56tDNBpQWiF2mq/p6VekJ1jkQlwkX4FXljxP0CVFAdIZpPcyal
         6ejxyNo+KgqWPqR9xHpthJZkHnisk7RiKWLQTnNXl3e3XSSMqorL5T2e1aGXoRuvoAeR
         JRTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380797; x=1797985597;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aEf0OKzsbDNCncoDBltqq6CpVVvVqXdCGG1AnYnZW4c=;
        b=wcA9vUpvfsKXf5McUzflMGbpIoN/wuaP7HWgJKMjOO1ZVg4wrls5QuGnR3o8mtS/kQ
         a7yM3XZXontNbmBWJgHtZLgdvce5JBp99HmjMfa8jEAIKCRmrchMiFWot0RVjw5Larb7
         b3sCiALjg/ftjdBNXjlqMZBMLq0Y9d2EUbaO3mznNBV2EefwgZSXYYvEpmmlsfyjYgB9
         0kV1Wk0qT1YKAU3YKzb6MF/daAwmYM3mO+ataWKKHr7Ealjr3myCgUo2URijKR5xIHro
         ojzt2hV1hBM3uxYmPOng6N8MCoHO7LY6Mf/ze9jjnxkkXFQKuIBEKJ1y2H/kGIppvscT
         udLA==
X-Gm-Message-State: AB4q+uEm/BUmdedzENK4VjAdGgg61AHyjirSKKcs9tTNLJFJzTRni5BJ
	XB/jHBWrbC0Q/Eh65cYSMhI2RIgD8LTaXFWTomR/cJaqQlLlDuZSTnIkdUJchvqctwVz60o7GDI
	n0R0LK8vkmtJSEcBkH8K/AjQvnMuiQLDHm2COAuHehNlCra9RsJ0jE9OpOYxEcuALZ0zK
X-Gm-Gg: AZFdTZf+7/IA5rOL7qDZghN4gps0U+9I1BV9Yc3UF3rkyRbZxLeYmZ+QREnDAaS/myV
	8XURNukuEvFYB1ZSyAfpUx7QMYmblvHiTxg74NeYzFlfTwIvlJUIOo5JKNiXCqS/2DuXCazkLEg
	/T+8KrTOmywe+xWko8wPNnsrnpgWWPOlVWsAUSMwynJKb04aDi5367yd/3UtaF5gVCIxyfK8faz
	j2trxr0MwvSm6LDLmKTdaxCK7oz7Kwk5a1Wv+Q0dBMdNWSEPdluvkDQOtm3ciMlHoEbQ+hS4qmn
	Hr0+qIB8qFV3wXbUITDmwqpL2EIlEIHalaymJuxY7XgzPj3gugk+JI1tMvHGpOFAGWiFdWXXeep
	NWt5t3hhVUt8HACXfDtQNgWtd30leaoHkSIjMwh80DX7ifOEG1DcvBaESNvI7MIrnR82fmQ9ocV
	+Vsu3Jg1WM3cP1ge5WLGGgdVqChTNh936de7S3WmhdzQKG6RMGElS++V2eP8Xim14j4h3damCg
X-Received: by 2002:a05:622a:44e:b0:560:4203:6a8c with SMTP id d75a77b69052e-56042037365mr719701cf.31.1797380797078;
        Tue, 15 Dec 2026 16:26:37 -0800 (PST)
X-Received: by 2002:a05:622a:44e:b0:560:4203:6a8c with SMTP id d75a77b69052e-56042037365mr719091cf.31.1797380796563;
        Tue, 15 Dec 2026 16:26:36 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:14 +0200
Subject: [PATCH v3 07/18] phy: qcom-ipq806x-usb: fix the PHY_PARAM_CTRL1
 field masks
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
Message-Id: <20261216-msm8974-usb3-v3-7-22f424155c58@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3748;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wAXlpGxTsdLJjafYhYuNbVjlVVvZM5CPDqBbpmjG8RM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqoVnpgW56lhKIZcv3sTqFimpGAYIv7UfzCG
 F9bFgWPIJ+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqAAKCRCLPIo+Aiko
 1R5XB/9RlYXT/is9Lj0/Qd/vEGdpYyX/qKjax+UZ5PXq8RETH7UjvroFoZ6N5QrB2bA2m3zqqCg
 3FjfQ2IfK3HJnZOU7YglMK2Tmi2myEj+3YQjXt8CUNPxkspcA5kudjm5qkeepD2OMfuIEAC1Sly
 BMY65TL8dfTtLEIaos+JOqORRqswy1DbQaZ0gy5eZDft5RvQ81MraC6PPW/r9zfHaMpakzln7YA
 AeSGufnJgbq8A/++juzbOy9sNhqFnSLgFfk9kEuro4EzvC2EO2Jw9MYsVBe1gvAM2yQp6iiUmfM
 4M1kfRWqBkfGfkw94KQqUwFnk8B+VUxmpP8DiPHSMapehBlb
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXzAFKyMUuX9Se
 6/gyJZTyB1CUtAiVpc7MbWXwhTISqXIcJt4yQZylqVWAqDRJZntdrlQyy+Y7ytPCvQogci4gnCd
 u6lzXWGj4vTFOMfX5RNc+mnAH8R0Qbw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXx0kPu1b9Ol/J
 fSaeXQIZb13czNVPekgwqrnhOtI0gsaf2UCVQhbzRUTd45r6D29ZNYZ8D28A6J/3QgDIpaYnyEF
 ij+kLxkQ4/uUKjc57A16BFmZhhV73B7HPa4vZAVAerWF4HtD327Q2LXe6qnFy+ucS6gHFjuja+k
 PEiJCpMw/Yqp223PxunbE+oc/yXHAd6qXASI9mYGo9HQyBHx2nKoSf4CwDcaXI20t7b30MDDO/N
 hAmZcYdfk6qnwFjqifzbZlPOnkBpGEeGkdaOQVn08Aoea76dq8Nfe5eDDbXujxtw9qXckJhu+y1
 WVQD22P/Izjx4MNOosMukkQs4X6E3Luv3JZs1TPVXZdJpNwYI2Yyj4IxSxr3p7IUDYBcMsqMxqc
 qUsd3F4a0toT/iq4YsKch/raAKRR+tecNw425YFbCMJeBm+azY1aivQCEmaBN4AX3Lco+DF2Cze
 DSO67K9i80pYUZ/QgmQ==
X-Proofpoint-ORIG-GUID: adTbwGygOsfQu-ffeUDeov4cIV5Of764
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b21dabe cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=mTUWZjoPrKRc7TSpsEkA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: adTbwGygOsfQu-ffeUDeov4cIV5Of764
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

Each of the PHY_PARAM_CTRL1 field masks extends one bit below its
documented field: TX_FULL_SWING [26:20] is coded as GENMASK(26, 19),
TX_DEEMPH_6DB [19:14] as GENMASK(19, 13), TX_DEEMPH_3_5DB [13:8] as
GENMASK(13, 7) and the [7:3] field as GENMASK(7, 2). Since the switch
to FIELD_PREP() every value lands one bit below its field and corrupts
its neighbour, so the masked write-readback in the SS PHY init reports
'write: ... to QSCRATCH: 4 FAILED'. The readback check is also handed
the whole register value instead of the masked fields, so any bit set
outside the mask fails it too.

The field at [7:3] is LOS_LEVEL rather than LOS_BIAS, which sits at
[2:0]. Align the masks with the documented field positions, rename the
LOS field, and pass only the field values to the write-readback.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index d708f06d3a10..e3b1e7a1666f 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -63,16 +63,16 @@
 #define SSPHY_MPLL_VALUE		0
 
 /* QSCRATCH PHY_PARAM_CTRL1 fields */
-#define PHY_PARAM_CTRL1_TX_FULL_SWING_MASK	GENMASK(26, 19)
-#define PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK	GENMASK(19, 13)
-#define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK	GENMASK(13, 7)
-#define PHY_PARAM_CTRL1_LOS_BIAS_MASK		GENMASK(7, 2)
+#define PHY_PARAM_CTRL1_TX_FULL_SWING_MASK	GENMASK(26, 20)
+#define PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK	GENMASK(19, 14)
+#define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK	GENMASK(13, 8)
+#define PHY_PARAM_CTRL1_LOS_LEVEL_MASK		GENMASK(7, 3)
 
 #define PHY_PARAM_CTRL1_MASK				\
 		(PHY_PARAM_CTRL1_TX_FULL_SWING_MASK |	\
 		 PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK |	\
 		 PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK |	\
-		 PHY_PARAM_CTRL1_LOS_BIAS_MASK)
+		 PHY_PARAM_CTRL1_LOS_LEVEL_MASK)
 
 #define PHY_PARAM_CTRL1_TX_FULL_SWING(x)	\
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_FULL_SWING_MASK, (x))
@@ -80,8 +80,8 @@
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK, (x))
 #define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(x)	\
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK, x)
-#define PHY_PARAM_CTRL1_LOS_BIAS(x)	\
-		FIELD_PREP(PHY_PARAM_CTRL1_LOS_BIAS_MASK, (x))
+#define PHY_PARAM_CTRL1_LOS_LEVEL(x)	\
+		FIELD_PREP(PHY_PARAM_CTRL1_LOS_LEVEL_MASK, (x))
 
 /* RX OVRD IN HI bits */
 #define RX_OVRD_IN_HI_RX_RESET_OVRD		BIT(13)
@@ -412,16 +412,12 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	 * TX_FULL_SWING [26:20] amplitude to 110
 	 * TX_DEEMPH_6DB [19:14] to 32
 	 * TX_DEEMPH_3_5DB [13:8] set based on SoC version
-	 * LOS_BIAS [7:3] to 9
+	 * LOS_LEVEL [7:3] to 9
 	 */
-	data = readl(phy_dwc3->base + SSUSB_PHY_PARAM_CTRL_1);
-
-	data &= ~PHY_PARAM_CTRL1_MASK;
-
-	data |= PHY_PARAM_CTRL1_TX_FULL_SWING(0x6e) |
-		PHY_PARAM_CTRL1_TX_DEEMPH_6DB(0x20) |
-		PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(phy_dwc3->tx_deamp_3_5db) |
-		PHY_PARAM_CTRL1_LOS_BIAS(0x9);
+	data = PHY_PARAM_CTRL1_TX_FULL_SWING(0x6e) |
+	       PHY_PARAM_CTRL1_TX_DEEMPH_6DB(0x20) |
+	       PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(phy_dwc3->tx_deamp_3_5db) |
+	       PHY_PARAM_CTRL1_LOS_LEVEL(0x9);
 
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_PARAM_CTRL_1,
 			       PHY_PARAM_CTRL1_MASK, data);

-- 
2.47.3

