Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060494;
	b=rSC5eYzy7ezJFn0EtN6BBYTOkfzydQBUR34EXehQ7izlvbmuMlMFH5mCdCbiAGtZpt8/
	 pH7cgrn6WJHAL0NFUo3msCZzEQ27q/INg9kUIvlYxBLb8yWFPoOZzyp7I4K1XCXzu+7Hu
	 aK9Kb2BlrFy1yJzB5EG51yeD6vMKM3SZQ9vjBjShhzd0ReUAzjEI42oK4dzGdv95zrLcm
	 yVZyVmDgU7ENYgS0OhkiWlv5+XdaGl4t/mycpSlOKwzaLhSQqo3ajN8Jyjf4/IPZxjd3G
	 cvl3N5d/yzNUhwoMWYsAXEKVKFFP804sC5gK9EwQdpQwsmud0ZvlsaIiOZDWhMgxOMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060494;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G9KmhdWF0qnXCObPlwW11ejRhnOtiDfSkRU3vnj7UHo=;
	b=EaI0Xak3zPdnELJEaZdiEAzU+dRCIDN+RSxwxdqlDMxjcfp+VYfSWzhpyegxaCwryXum
	 sb7NAzaMSrS8WCdYEVd3/rSchTb+hWZQdw07egvyFfGo3pesFOTA+wb0lElUCF44srb+i
	 WG6tBiWcmO2qGEn8D/UQyTYtvnqH5A5pcgQEY7sYAXGVDJQi1df5YLF7J/n9HJGU5NGN/
	 WRe3HxnjQV0WuMp3H/+BIGKnFV8aGXVuj8hdVShflAxp3wWENB79QUyIUtYPseyRDaYbC
	 zylnEY/V9o/BD9K2SptlgSovayT1ZFgR1bvMfoWJe2BbUdq9G0yFq21oyKu3nvfCs0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O55Pq98V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kKHvdDjQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E677606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 17:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E677606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O55Pq98V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kKHvdDjQ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjunn1406635
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 17:41:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	G9KmhdWF0qnXCObPlwW11ejRhnOtiDfSkRU3vnj7UHo=; b=O55Pq98VAZWGaJEp
	prFdQO38GQ9R0PO07z1dlCQBiTWbZlPj7LT2MP3huU4ccSKNv1fyavF+bIWd3OSb
	68tY59yKMpFItQvUsAqi/L+GGbE0xowtJItcwmSOhOX+vGSJBFDfeyVvWpoc3tp3
	Zy6Qx3zrra4ivA4QJnbHmNcUijK158lqCenCsxIgXZV9LDKUJljuNdMjitXj3wsj
	vUQSc8UzaJ0zUfi9sX4FHKUyRo2+ffdA7k+JBnbIMbQvaNr+rTag7Qf/LI0qs6ye
	4b0QK0AT/zqqEFQtN7VKr3F9DdmFroXQ0z2OJFuO79S8tKYNo0N3ShCcZBGQHUFB
	JOI1gw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrjh2m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 17:41:32 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso10655083eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796060492; x=1796665292; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G9KmhdWF0qnXCObPlwW11ejRhnOtiDfSkRU3vnj7UHo=;
        b=kKHvdDjQnXJtpu+SSm+UqgEydqBwyC8G/UCYXo0/5PZE0+XOyzWEnUoxHWTkLb3hso
         NQtoDgw7n6pTB9K6owT0vVo497avO+oewmJjRHz6BLnx53ZYepbDwJNVl9GiAV+EqCz9
         eJBbg2PF73OfqLBZ7sKrNnFvQjfryOJmX5/B2pxzoO3ZSuhRk1s3RMDKKalS3JKV3Gvv
         GEft3FJ8TSn/QPDCqvB9Dwymecp965jDrTq1y60LiUdm8b+9DOtL+/Z7vmvmGMV1muuy
         NGwDQ4y1MjbPRTo42ITHWNp45RpTG0mZX7M5txhe69JZHq8KkU+UrqvBDoZy0lFeJq77
         DiUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060492; x=1796665292;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G9KmhdWF0qnXCObPlwW11ejRhnOtiDfSkRU3vnj7UHo=;
        b=sQDhvL6Agy323uDAQ02Kf48l48uRjLaoYM6N1VQIbiaStKL7lI8SQ7kUyzfDlfNRUD
         GZOGhf2xaRO9OVWWr/x1SkoEcT47cY7VDLk8nkyBZPu6dvMDMTDLX5ipDaJvqej4FzC2
         KDkRxPxWSze2/d36j17BNgSPM4YUqFOiU0dZt1fSfRPt+YAvDR43B3ojtVd/oqLL9bU3
         KDu8Dku4of3dBrTVaprzmiV6mx2XGsEIFwGH8KuMsNj5ftivwq6Qo1v7bkpduI5fbspd
         WPSigdzahVFWp7ZXMklU44Jxmu4LnqFy5OqxA62IpO8qMpbtKH6GdcSVIzFg5qIXD8HO
         szXw==
X-Forwarded-Encrypted: i=1; AL+hErHODToiky1Juy3rsik2X/k+Gvimfh4y6XSP2vgp+U6cvsEjSXMydIpUERw+9HVOGRAHRwXQ2dfiTy/AI6kC@vger.kernel.org
X-Gm-Message-State: APuU4Z8LgX0oJePQFvcZ9g9pWq/J724y+u+JzrONDB0XXWglIuPvNwCJ
	wvzEm2Oqvb2Qb5eM31EVHodgnL+XkkcEsSzcCbRW9R5npGm8Cuom9XNLwH9TMlAidnF64a1MiRc
	1wkaJI9sbKUsGA5lqrroTWR7o1vhAFzUYH7qrrnCDstUDuUKH70GCFaL1TVLMQpdmT67a
X-Gm-Gg: AZFdTZc2k10kKArjiO4XY7nY8Tq5bVdrE7sPP8pzQpDtAdpqxgIqPWsF2WHcZC6S+no
	LXGlZ/SClw8lo/KlJDIuGWAYoUIcKNCcUSWOU7plEeAGj3+xsPdefNEoxs1yZox6lqcS7aGAiZZ
	QFu4dDg2MmAkxMGSIDt/FyJzqR3m/5V8cyKDGx/TEllA52/+Cd6B4bvwtHBYNq9962fbjt31Ryd
	/ZSL0/eqeR8pYydkSeiqszLiZq+/RxhA30uTirUhcDAIWbwf1Ph9O6RJqElC/P/VgF6kRGNzU5K
	QnHbFkKrqMrEDQoWamBT1cf+JsDfBFlt+iVpueh4lGa0k3TIS31MTb3jCZarV5h51x8NU7mXeoJ
	EGOWwiEF+V+Q3oHnpiEQ7mxnYTtpeI+ebrj4LFHWTL5Fff6tlx0SaAGm9oGL8rns8O0tObq1bxE
	dCR/+n6tsK9R22yfdihvd8azhXft8bOXyWPzH5cgnc9xA=
X-Received: by 2002:a05:693c:41d0:10b0:386:b950:6ed with SMTP id 5a478bee46e88-386b9500827mr22942310eec.38.1796060491992;
        Mon, 30 Nov 2026 09:41:31 -0800 (PST)
X-Received: by 2002:a05:693c:41d0:10b0:386:b950:6ed with SMTP id 5a478bee46e88-386b9500827mr22942292eec.38.1796060491525;
        Mon, 30 Nov 2026 09:41:31 -0800 (PST)
Received: from hu-kriskura-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm124156668eec.10.2026.11.30.09.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:41:31 -0800 (PST)
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 23:11:12 +0530
Subject: [PATCH RFC 1/2] usb: dwc3: qcom: Refactor DDR ICC bandwidth
 setting into helper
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
Message-Id: <20261130-dynamic-icc-voting-v1-1-1a05a5320adc@oss.qualcomm.com>
References: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
In-Reply-To: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Peter Chen <peter.chen@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060483; l=2177;
 i=krishna.kurapati@oss.qualcomm.com; s=20260707; h=from:subject:message-id;
 bh=UhbTCmp6pFde0Qx9ib+/9dpHPh9SjPXKeLm1XRu2/B4=;
 b=U2XCMPP4H4LwaInDp/BamVA0jquusMU6dLOzQwKTa1gppHFa6QgcXcOEP1LMOWHmd7ZeYgcj0
 GSh2ADJjcSzDEUsgpQiaa6D8f6U0Kt2R1Prg5e5yPE4XtxpopJNopIG
X-Developer-Key: i=krishna.kurapati@oss.qualcomm.com; a=ed25519;
 pk=6PmiuwGCdov3wRO+bdmRlRxRtmJyDKz3ED57LLPVgds=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX1N7gn7uzqRFv
 JvEK3P5gdHkr8PHtW97MePUA2NdgQiZJzHnFaz3kCzkJzGkKnAucB8lQvk3dhR2luj0s6VGAAsB
 cNSIuCu4VZI11amm0yW9eAyiuMTSSkmQjhbJgV4yfl78XeCyoFqyswbDYQNDZs2YiodnoaeiO92
 E6VBrOgoGEf1/RFJ6HHR5qv8dFDZq13PwrqEzRthGF71TFatymUnJDa5HlW28ZO34UInk4vGWf1
 ORNzM1Vdw+LsP+X4HaTtH9s5eCN6wnMs7NNeyJIs0D2n13NWD4VCzx0do3XTj9bXmN/UsjgglYI
 mlQhAcRd3G1H7Goy0GUrqFU1GtvSyuxZqa22Wx6V2CBdG/78/s32SXKsqBOjRBs5QbPh19cSfNV
 fQ3kNSDCI7xVr1VUD3bF1ObWihXLjxAMIFq0DoehUdYtiTvSxCOkU048Ng1VvtXOMFE7ZidbT5Z
 yEtTdica4AkTJG1az7A==
X-Proofpoint-ORIG-GUID: lGC9HFrRbaeRMrxQ3tw_BMm4N-AhL6Qa
X-Proofpoint-GUID: lGC9HFrRbaeRMrxQ3tw_BMm4N-AhL6Qa
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0db54c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=4vb95QTPhOayPOp286oA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX6f0lTlQ0Yp83
 Ori2xG9MNpgTITAiLpPwE8REEGDGmBF3zE4EdsDYsd72kqxk2SN5UtDFdATciLPIWTlENovBUZ5
 diWwdJpIieEzK1tTMUTmg7cm7GvybWk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300070

Extract the icc_set_bw() calls for the DDR path from interconnect_init()
into a new helper function. This avoids code duplication and prepares a
reusable interface for future callers that need to update the DDR
interconnect vote at runtime based on the connected USB device speed.

No functional change intended.

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 30 ++++++++++++++++++++----------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index 5a68025ccea5..52ec7a0709ef 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -159,6 +159,24 @@ static int dwc3_qcom_interconnect_disable(struct dwc3_qcom *qcom)
 	return ret;
 }
 
+static int dwc3_qcom_interconnect_set_ddr_bw(struct dwc3_qcom *qcom,
+					     enum usb_device_speed max_speed)
+{
+	struct device *dev = qcom->dev;
+	int ret;
+
+	if (max_speed >= USB_SPEED_SUPER || max_speed == USB_SPEED_UNKNOWN)
+		ret = icc_set_bw(qcom->icc_path_ddr,
+				 USB_MEMORY_AVG_SS_BW, USB_MEMORY_PEAK_SS_BW);
+	else
+		ret = icc_set_bw(qcom->icc_path_ddr,
+				 USB_MEMORY_AVG_HS_BW, USB_MEMORY_PEAK_HS_BW);
+	if (ret)
+		dev_err(dev, "failed to set bandwidth for usb-ddr path: %d\n", ret);
+
+	return ret;
+}
+
 /**
  * dwc3_qcom_interconnect_init() - Get interconnect path handles
  * and set bandwidth.
@@ -185,17 +203,9 @@ static int dwc3_qcom_interconnect_init(struct dwc3_qcom *qcom)
 	}
 
 	max_speed = usb_get_maximum_speed(qcom->dwc.dev);
-	if (max_speed >= USB_SPEED_SUPER || max_speed == USB_SPEED_UNKNOWN) {
-		ret = icc_set_bw(qcom->icc_path_ddr,
-				USB_MEMORY_AVG_SS_BW, USB_MEMORY_PEAK_SS_BW);
-	} else {
-		ret = icc_set_bw(qcom->icc_path_ddr,
-				USB_MEMORY_AVG_HS_BW, USB_MEMORY_PEAK_HS_BW);
-	}
-	if (ret) {
-		dev_err(dev, "failed to set bandwidth for usb-ddr path: %d\n", ret);
+	ret = dwc3_qcom_interconnect_set_ddr_bw(qcom, max_speed);
+	if (ret)
 		goto put_path_apps;
-	}
 
 	ret = icc_set_bw(qcom->icc_path_apps, APPS_USB_AVG_BW, APPS_USB_PEAK_BW);
 	if (ret) {

-- 
2.34.1

