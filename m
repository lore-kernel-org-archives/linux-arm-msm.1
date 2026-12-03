Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293365;
	b=mkpce6tRPHMZ+TM3qh2I1NrZ8SkqBspL+VjY0ySuUZHBV3hTKMGdap/UvgxlKEQHE1Tz
	 5MYsZcnDzVS4HHMTNH3T8fcH+JqjbqSFbSIKDys5I8nEJS2Z494TPE4iixOBqxBd8/38K
	 2Lcc8ZgL58DF2HxGfjnKuW08wA9zR6OyLhjv86wFH3qXIdcp4Mn89qhSPvkuPZ3yAIDX3
	 SMza8JoRc5Yf3oggNN8YOWPRHffLlXbgHBHsQO4AUpjvmrny8tx4nepFxjGrQTrcH0AwP
	 Vh8BWtV9VdMjt2BPXJqQWTeCHUg7a0VXB6JsOWJ1PKZsSnBww0ZPIEh+OgwW5OJnEJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293365;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5C/TSknilaNq7WXYzDmht/zyNGa3Yo8OqXvxzSRDsDM=;
	b=n+QFRuHUj4cFUW171koKaXRgpUja6Dh07udyHEIgWSbn73qM7WS0iYv8l2y0y95loGWL
	 eSJ+pVLpYtQSyEiGYkD+r1b0E7FU+RdlAKIME1dV1nTOOBIKnYwia9voeP7czElZZKCOI
	 KAwpSrTUtGnyaRYC3pYTwIlXuh8G1xC+irugZ1qaJZVxxN25Bdac9Suf8/U2D+ICp0/nM
	 maeYGmQioDYDJz9Qg1+f8QN0P3/cUPKwjfgNWO21B9nAv+xwUqapWjRAU+eM2TrxpEICv
	 KxGnqIxmzc3Lh8th2ozkSbE0DPPvqux4yHEDfvi9Ot9bhHvu+Kug9MKWVe6b328R8VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jU4oGo67;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XvzG0xU4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055E6606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 10:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 055E6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jU4oGo67;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XvzG0xU4
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AHDhW1091146
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 10:22:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5C/TSknilaNq7WXYzDmht/zyNGa3Yo8OqXvxzSRDsDM=; b=jU4oGo67086cLIhp
	YBnIvh63LB/5fs1iYyY5FuEOx/6QMTq8mOsomke5HUMWsFeeojfHfQKHTSVoxuyo
	wZZ+mYSWQK65/BO+RLhyRH5kPCv90AczPJPqpfNQJ0YwKuXjSQlX1pKPKlLSrW81
	H5P1ro/fEsTcXzOGQ/ZM5mkrFBMC7JJAqmAWE13wt9Pg5pLrlKgF1p8dTj3Gs4Sq
	PHA6CjH6Czmjj3MNA6hjgYp5HcUC/jv9rOWdJMR/5rJqesMXPAXn8elJB8SuT9Q6
	M4EVcFFrb4NdW5162zPkm7jzlsQnX2mQ1RdatgMJ6hEdj1CKLknlxXGaXKxZZJWG
	MkyyRw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdt0a0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 10:22:43 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so13985741a12.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 02:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796293363; x=1796898163; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5C/TSknilaNq7WXYzDmht/zyNGa3Yo8OqXvxzSRDsDM=;
        b=XvzG0xU4j7iLw21y2T9R4OfKZM0WZCK8SPmAcpLP1ig69ehLFFnBdaB4yHnCjYIOao
         W7y9n5myv6xB28IOA/7hxIwcKF5rTmCiQjMUbI7OJPao2AQ1fO2vqXeXbxDqULv/w6Ml
         aRH9TV9GrxjQrrH0B7wx8uIrkBs+WGQLELUlTTYziNKR9QR8c7r1cYeEHZYtc2kQu63G
         evt9OQaAOaM3yuT7C+dM79RSMvMniC3u7V1Zcl5A3j6gmoiRAWFlf6JM1oCr9LvgRC+H
         4OJLPWCA01h618QY8n0NBDrhUk1gmYB+nRfS0fi9Rg9gbhWzTfmvLCFNoYXBHrhCULgW
         e4yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293363; x=1796898163;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5C/TSknilaNq7WXYzDmht/zyNGa3Yo8OqXvxzSRDsDM=;
        b=DfmzCRyp5MndB08CvtxvLoxVJPDtlJjd1yizcIY2OB0NQIIUbFZe16Lh1x0+aCDxZM
         oWgm8JNPVduc7goPYS183SYp0IMB8R6f+U/Iu4DrAv/rv971ojPbTq8eFFbUUekjXJhd
         v1ZAfY/qSx4HjZDdVuQxGlM+nZM+aZTGmOPjTZcegkpnIkU/36TbSeHcP0PFMT5VFHUA
         4+UGQ6jv0FKBBL5tJksAKEZvf8en7/KHVihjolhFNqVlVBmsBKy9sA9R/hogdGlV9Bmy
         FqMJsn/0HGFW2zn9pETQ8gNlN76Dt3wb5PwMMA8d1VfXMwUx7zgobhWsh9IcEd8BIN7y
         Bkcw==
X-Forwarded-Encrypted: i=1; AL+hErEOSi5SfzMb+CnDfENBwecULo2BLucX3kP8VrRVxsXudgP5sGCjW8K6flDwPa5db513KoORPwXoSlQrUoXB@vger.kernel.org
X-Gm-Message-State: APuU4Z/rUsJswtwQmg+4V2eNAr2AfK53/c0gsor2kAuIQuRS0CoAq1qg
	xDLxwKOgseZXLdQWiYWnbJ4YOlH9B03W3Kdg3FpZd7Z61wX1iEMe7XcI8BStQkpDxAvfafj+bBC
	sYOP2hcDyj0TNzaq8trqJQaF23/w/5tU2mRlokmRnBlqAkW6VpzPetIO9G/roF7B6UVr8
X-Gm-Gg: AZFdTZf+vkzuEB6RG01rSJLQdvlWzAQxGjglsAD8vWWzKij7g/5wlbhmSBzHzT5YQ4H
	f89nRxqqIRRwV0BxHTwrYCclTPJ0Uzi1f+4pyZB3txmmYwdUVX75IwuDsFXnKpQ/PeUEFK6jr6c
	QmZP/9PI7bMcd51IqFq256tX/BgTuz7naOR0Uwm8iSjT479bqPmkppciAWsk12l03cT2daAHUDx
	QK8lxLNZ0Z2GjRW0LFQzTLIPq6yN5dtg7iIjBtHXf9sMUFVzaQwFEY2NenutyeBp/oBfMeM0CDB
	1txM8v03jzMFO0dK6S15PaXCgmijhniU26PdFl9aDvfceRnuvwSEdPqt8l1qskb8KXZBSU4N1TD
	E+VHQTfq9rLgl6mZ6Ba9ts+5TO4rbEnxEM6MWKU9JPx/ScL51OBvPsuZbWVt06dgfPsvEyYx9Ey
	51FEhT
X-Received: by 2002:a17:903:1ae8:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f0b56fd90emr366219855ad.31.1796293362711;
        Thu, 03 Dec 2026 02:22:42 -0800 (PST)
X-Received: by 2002:a17:903:1ae8:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f0b56fd90emr366219525ad.31.1796293362272;
        Thu, 03 Dec 2026 02:22:42 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f17040cc30sm37274135ad.16.2026.12.03.02.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:22:41 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:52:07 +0530
Subject: [PATCH 3/4] media: iris: Return the real error when the m2m setup
 in iris_open fails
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
Message-Id: <20261203-iris-core-open-error-fixes-v1-3-c932ddcee73a@oss.qualcomm.com>
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796293340; l=1482;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=kXDL/JcQTjGEmNGjdRmyJulj2/VzxZig9vNyDTYsJ1M=;
 b=hf1tybPQ1KigrlLTva4JUYo7wFi72QqP1BGrE68zbVuvE5yPhoIsQWgtugFszT5V1axsJSpwl
 CLq9kQxYSa/CtyqZOYhhxsjya8PHcKLSGhly1Cls/VpWXRAYmhkOBbm
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-ORIG-GUID: NzzrCcXtcfkizztQUAQ6EGMuD7rPYzdJ
X-Proofpoint-GUID: NzzrCcXtcfkizztQUAQ6EGMuD7rPYzdJ
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b1142f3 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FYjA5w2XPjueDDeaJRkA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX++/l3TN1kEgX
 QMWYdF9sH71OGAk2yq8xdM0X/N0pCCtl18HsqfBH8Hck75I6LZjmbYF3bVcvvRf90l0Jux8iNmB
 owymA9R0cHqIMZ3CvbNhkZEJxtOhVps=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX7wLSK8+i7Hdk
 WFSWaOpRiEqxh6xhjbtU2EXs4JMTPVjNMcdmdvlPv7TinBTE9QzdOHxT8nWA5op9HGo27q9dQKN
 lcsh0e5WHySbsouIgnA5ddBsHU8G23SnrL0/dkUjFWwbGb2KIPyHxpXgXac8mOhrGVF8ySd/lb8
 IerjpteU5t/wk/pPFid2Ggk/1ptXK82fewJctlyBEeQoYXxbVsmln53gu/YwYShTrasZiItUM56
 NsH9ytw2e7mSf21kaUQdITkzgCkypzAJUpj2l9TzXnWoEReQikkv2ndpMFiAzXq8U34wUP9iP8l
 uebyB/onxCBgtWrWmqH7EEq0H/hNetEBYvMcsQ3S+85NR2tpkbrMgLapZS0DFgucX9jR/CDil1y
 VBLB4+lkRcF4ZylItpg9U4WRuG5IRdS/Tgi/+s8RoksGifp1Bji3AIoTo06I632SWXXDoigzwQB
 NPtqFvlwRFRUFGM2XMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030041

Creating the m2m device and context returns an ERR_PTR() carrying the
reason for the failure, but open replaces it with -EINVAL. User space
therefore cannot tell an out-of-memory condition from an invalid
request, and may treat a transient failure as a programming error.

Neither function returns NULL, so use IS_ERR() instead of
IS_ERR_OR_NULL() and return the error from the pointer.

Cc: stable@vger.kernel.org
Fixes: fa186c97e3d2 ("media: iris: implement iris v4l2 file ops")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vidc.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index b99375d7138cf..e7e58790375f8 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -205,14 +205,14 @@ int iris_open(struct file *filp)
 	iris_v4l2_fh_init(inst, filp);
 
 	inst->m2m_dev = v4l2_m2m_init(&iris_m2m_ops);
-	if (IS_ERR_OR_NULL(inst->m2m_dev)) {
-		ret = -EINVAL;
+	if (IS_ERR(inst->m2m_dev)) {
+		ret = PTR_ERR(inst->m2m_dev);
 		goto fail_v4l2_fh_deinit;
 	}
 
 	inst->m2m_ctx = v4l2_m2m_ctx_init(inst->m2m_dev, inst, iris_m2m_queue_init);
-	if (IS_ERR_OR_NULL(inst->m2m_ctx)) {
-		ret = -EINVAL;
+	if (IS_ERR(inst->m2m_ctx)) {
+		ret = PTR_ERR(inst->m2m_ctx);
 		goto fail_m2m_release;
 	}
 

-- 
2.34.1

