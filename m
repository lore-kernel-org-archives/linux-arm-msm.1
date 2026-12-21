Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867721;
	b=aXVqV3AMdCsTVZwjdNqMsnn1ekegL+1iLd/yO+nwk7gYHddzj+3AzXc8cVShfN1oH/Vp
	 5LVRIOdxoqXGOY65bM7Nr/CnGUIzDYPToeiqh4yX/PQ0RhR5vXMBCj0Tbky7YS/zh3WNz
	 5jWv2YtRDOsoPakultru0UAnXHWzxS/DUPzciih8beHDTw8NyfaN8OBwOTblvQHQJ0neU
	 lp8xNIFIXSWqgbz4+jF+C6YS4dFrHfjmjYm/3nNEfECs0GAlIAq76ib9KrLdFpmjaOc7z
	 y28y54BFfzXnTvOmZdEwMSVA8aR5+MArSr2SU0aBNbJo6c0+9L8rnAcJOQ2l5A7PFWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867721;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bgIvwFt3pbJauqAeKtRgU+OHBrV7mt/29INfws6u0EQ=;
	b=rySzMsSG6EiMS9rwjqmB8yToOPEFSl5Wh945LqQG8zA7rE/Chj0V79oFjLgUwbBu77lT
	 dCmJYC7Oxfi2hc5twS3UhVwef5+ZzKC5eunIVlYaK2NHsm2LMLK3KPoa8BygZ+led1whP
	 THXqklPOYh8yWypiy3ImiESGtePMQq+pKZibCPPAgRqnwz5fNr7CSloyvNX2Toig9rC9d
	 vqmpcp9vX+rShQvdGea76v1JkazWWlH+7IkNHZcNhdMMqsjrzkrXi5PlrlyE9aNcbtSoV
	 0JGmQmZFMi2PEx/CAc+hPMlwSs9AuURpdc5barr0e1sgYjN+LJVk5Rz7s3g7qCbYbVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fPBvu4LX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RMUw7T8A;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264CC606A333
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 15:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 264CC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fPBvu4LX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RMUw7T8A
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFR51u938731
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 15:41:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bgIvwFt3pbJauqAeKtRgU+
	OHBrV7mt/29INfws6u0EQ=; b=fPBvu4LX/ByJ2UGth9oLLtETz+tOaSwaJF7n3F
	unJn9Tgpn/mmaPHVpaeVgpzv69rYvlnHzoRdO1ZrcHprcgNm8IfvVhNJ3RkkgC7I
	Dld2bQuf5CEJbHJVmccurZrwzJiHoO+Lo+n5dA9gaNVq0FpWE/z0Hiahc/0YwdMD
	sKRGV2q4HZt+uJy5dSgpSFal6s91wbYCvgc3OTWYSp2ez7Z1wF69IrbaiW96Ccax
	HxNfgMiCZQ5qBbzfYtuCfQQCco+hJ/4ZUR3EgbjvbbhCYzN7OuwlabIoYDvPweSc
	ZAbAd4FxxUCcw9g07bA+aQPQ3xv/VrnpFs3sqcLUTsEv52JA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3ge8rhs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 15:41:59 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b0b5cdadfso60353685a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:41:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797867719; x=1798472519; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bgIvwFt3pbJauqAeKtRgU+OHBrV7mt/29INfws6u0EQ=;
        b=RMUw7T8AWDmg0YBeu8og0YtmsUMCrAwDgcn09BjC2wVsI8iXq5HORdAyrJy4TAqtJ0
         ZA2V6VaSQkmv997cNhQCsxQAsPrxukAOsrPXvIPwE0hTr2qvje8gKWSvYdGQp/EwLQ9u
         lLHlUtbFm55cMc/E19pOjrPdj55/MwwFWfC2sUm1u7OizaTj1DMZaibWvI/3pTILNULp
         VmsBzqZuelOoP6t1jveai312LVQmoIc+HFPJcS1WtJyIoZLm71Wz1P/8MY/ykx5X3/Kk
         uvy1DkEozBIodBYTmcuH/LAI5wGzDPBw0gGQTwjz16dp372FLpSDO+8AUOkgHM/phgBk
         jdIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867719; x=1798472519;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bgIvwFt3pbJauqAeKtRgU+OHBrV7mt/29INfws6u0EQ=;
        b=XUsBdtcrPdkJu0ZqVH2dM6hJsU4bhZWthIeQUYgNZFWHASvVPTeNFPQn9xAg4dO3ER
         jW02K0/LZcgWLMbsoaufH2/o7SZ/e39iOSJhp51wV4FlXrBXatW23azePFzmjsGIvUL5
         f8/st3+tadon3t1XC5zeEh27HX5HOMWkBuUMxZJCZWbX9rL+/eOKrN0oXCfuwgOkbAFA
         ZyZXlfg6Bu+YAGLWou2x2OJSINhSlDOd+w/5OHeq2Ve88+a3WQZUSG3uHkQOFNTORpJw
         xnSJVx12ZHjMrPsWU6nQqVz4MnNxK0Qg6vIZvvZ/khQwljMeSz7gKPlN7qlVDUpd0kvK
         01Lw==
X-Forwarded-Encrypted: i=1; AL+hErFMjqvdWTNGXh7q1uJzeU4CzBW/H0LCdqqgYXyjh6/K462CIubHyTaqL+6gfi/CqGfi5pD5ywBNRPHVIcod@vger.kernel.org
X-Gm-Message-State: AB4q+uGtaJg/Uc8NGWX2y7wl/5LRY/G2Uj6PJNNjgN/jvtFn66tO3Yw4
	AO4Mc+RFQ7sV/5d0aJFND9q6zHcAb1Yway6a51Gayir8rpbdp45JRID6FVz2kERze/IGtgctU62
	TWZJKhrbnwHO65sSKBEBlT8A7bbsm6VzITqPdq5kv6c5eE3oH3OybSp8j90I+OOCqWITi
X-Gm-Gg: AZFdTZeEZr0qFSjCvfNg/yYdymmYtClPqkRoX7c8GEdC92FSuG6kNueD8nw7IOKQZlJ
	gqWyoH1jvebu/OkDJt6aLV/P+jYesCM5qpGHTs/Eewx4Lnx8STxCg9gWpzUEV+entabA39WjXMd
	u9wSDBjTSLODo1fMOW6OuOyMGjIyGoY9Q8ZT2dp32tz9YEMNC+yeSgQMUtOzU6hP7YY8O7V8n/Y
	C6MfH0gt5PERq0KWjRxvYHnoQl20p2xfHZkpm38SOKCoFwLJSNx1Y6pY0lhexQCI1xrBBZo0FKv
	6Hx9pNUUhtdfmkY3HN5zh/7BksizzAenEYuP25bxh1tFlAmDEZeDgTXqj8gyMqI5Gm7JFpfKxw3
	DeHja+KQODPo0m9cqVmP1CZvB21Df9Tf0LwN+vki2oBXCaUNAP9bUpCb9JvBsCTCQRg0F1OrF7J
	n64AjWQ8cSFUpJi0ZqtREYc3S6iNzIFfNqlohTSbMRpCBkbBu4NYdGDXqJkhX+p9FcqfHRgZlnO
	UlJqH+bMR9J4A==
X-Received: by 2002:a05:620a:2812:b0:93f:4a02:ed99 with SMTP id af79cd13be357-955a1c82813mr85509285a.20.1797867718970;
        Mon, 21 Dec 2026 07:41:58 -0800 (PST)
X-Received: by 2002:a05:620a:2812:b0:93f:4a02:ed99 with SMTP id af79cd13be357-955a1c82813mr85504585a.20.1797867718473;
        Mon, 21 Dec 2026 07:41:58 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm129439895e9.1.2026.12.21.07.41.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:41:57 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 16:41:57 +0100
Subject: [PATCH] media: qcom: camss: Fix frame height clamping for
 line-based video nodes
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
Message-Id: <20261221-fix-camss-height-clamping-v1-1-08f4bd28eec4@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBCF4auUWTtgQnHhVaSL6WSSTGnTkqkil
 N7dqMsP3vsPMKkqBvfugCovNV1Lg7t0wJlKEtTQDP7qb857h1HfyLSYYRZNeUeeadm0JOyjCxS
 Ixz4KtP9WpY1/7cfwtz3HSXj/BuE8P8LneUZ9AAAA
X-Change-ID: 20261221-fix-camss-height-clamping-4f1dadacb4fe
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org, Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: Zm44cjk7hxMGu4br8w6QGohv_-2S4Rew
X-Proofpoint-GUID: Zm44cjk7hxMGu4br8w6QGohv_-2S4Rew
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzOCBTYWx0ZWRfX+mHuwtZAnBj4
 rf0I2CFh5mdfx63Z7Q2ejKyCAvIEpFokiZqnEx/CdA85dYntKMaRYps5BKQlIg9EotUrbJe8MOv
 VV28b34bzkHZ4Ji2SIXGYXcXJoMitF1DddCg6AMlB0XnG6J8B2pylPgybmjmf9USR+wxct36DVa
 9Ylm7vRd9Uez+ofLUrvME5Twa80zky+PGsIFXYNqtr2qIcJ+V1j/pS56qASwu5/opHYag3kdF4/
 1FRFwCVtm7NGzVyXHpZwRFq3MQLMWvIJBYHfs5/iRKhF9dFZ6IGinCHupahl1WOROHGe4omPUNR
 mBaHz5/17+4hO5gl5FAUd5OQ0giFKB3ajbM3sM4yxW+OkUreCSKb9vQV+5UEYQZor5rCCOHkS8F
 qGFVd3HMoFuzE6Eunip81jdCNDONG+9y5mgEjCIHsj1Mzf0taKM9ouSHolf68F37dRyJWid+gDA
 8lj3Ej8KJI1+dtAkffw==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2948c7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=GDvpT2jtYqnhNENhHWIA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzOCBTYWx0ZWRfX5UZwO3V/bKW1
 Fv1OGwQ69D0jC1/aTvQ6OcUd+hlXkhp6eJo8dU3sXKsQWLOCGAZ6txgk00BqKAf7ujPubwY1xv0
 kgmeHfiRWm9ELb4kXh+9oCPA5mB/nqc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210038

__video_try_fmt() unconditionally clamps the requested frame height to
CAMSS_FRAME_MAX_HEIGHT_RDI (8191), while for line-based (PIX) video
nodes the plane sizeimage is capped to CAMSS_FRAME_MAX_HEIGHT_PIX (4096)
lines.

A line-based node can therefore accept a height of up to 8191 lines
with buffers only sized for 4096 lines. As pix_mp->height is later used
to program the VFE write master, the hardware can DMA past the end of
the buffer and corrupt memory.

Compute the maximum height once, based on the node type, and use it for
both the height and the sizeimage clamping.

Fixes: 7b4aff6f8104 ("media: camss: vfe: Support for frame padding")
Cc: stable@vger.kernel.org
Link: https://sashiko.dev/#/bug/linux-3a25c105-f8a3-4839-9583-7899449acf5a
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-video.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
index 678d1cae8dae..02f339ace4a3 100644
--- a/drivers/media/platform/qcom/camss/camss-video.c
+++ b/drivers/media/platform/qcom/camss/camss-video.c
@@ -476,6 +476,8 @@ static int video_g_fmt(struct file *file, void *fh, struct v4l2_format *f)
 static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 {
 	unsigned int alignment = video->bpl_alignment;
+	u32 max_height = video->line_based ? CAMSS_FRAME_MAX_HEIGHT_PIX :
+					     CAMSS_FRAME_MAX_HEIGHT_RDI;
 	struct v4l2_pix_format_mplane *pix_mp;
 	const struct camss_format_info *fi;
 	struct v4l2_plane_pix_format *p;
@@ -494,7 +496,7 @@ static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 						  1, 65528);
 			sizeimage[i] = clamp_t(u32, p->sizeimage,
 					       bytesperline[i],
-					       bytesperline[i] * CAMSS_FRAME_MAX_HEIGHT_PIX);
+					       bytesperline[i] * max_height);
 		}
 
 	for (j = 0; j < video->nformats; j++)
@@ -515,7 +517,7 @@ static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 
 	pix_mp->pixelformat = fi->pixelformat;
 	pix_mp->width = clamp_t(u32, width, 1, CAMSS_FRAME_MAX_WIDTH);
-	pix_mp->height = clamp_t(u32, height, 1, CAMSS_FRAME_MAX_HEIGHT_RDI);
+	pix_mp->height = clamp_t(u32, height, 1, max_height);
 	pix_mp->num_planes = fi->planes;
 	for (i = 0; i < pix_mp->num_planes; i++) {
 		bpl = pix_mp->width / fi->hsub[i].numerator *
@@ -541,7 +543,7 @@ static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 						  1, 65528);
 			p->sizeimage = clamp_t(u32, p->sizeimage,
 					       p->bytesperline,
-					       p->bytesperline * CAMSS_FRAME_MAX_HEIGHT_PIX);
+					       p->bytesperline * max_height);
 			lines = p->sizeimage / p->bytesperline;
 
 			if (p->bytesperline < bytesperline[i])

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261221-fix-camss-height-clamping-4f1dadacb4fe

Best regards,
--  
Loic Poulain <loic.poulain@oss.qualcomm.com>

