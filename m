Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316823;
	b=yLN3pkeVMY/ugZG+KpbMYAuc7chcKCCclZOocAiVjYDGwJ7idQZxVV+O97q3EQF+9R1G
	 /A4k3cJ8oY9bu9+Ff+mHGNIJ8yD00eYfNSh6vJamtNiFl5xvWiChqcsRtp9r0q+r+Gc6c
	 b1Xe93uZ0mTfd3dCt+BS+65W3RQhfgf/yEcC82eXw9q8K7la511dfx5nY/zmuCCg9fF/x
	 PShCL/ptfUmyNOOvOC4SJSlbEKrfKv/RjQ8zNPo89f1BZPjEOYU+lx+c4BuiMDbgT1eKr
	 rz2VqxhU77loJ0zFJOCIVI3oYhF/JkwHk0RWud4b2OQHhqdQ9dZp+qGYKtw+aEe3VUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316823;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bsDak7LPjoQFfNBXCtUZz9w5Uj6r27oMOHOX0CcB2Dc=;
	b=GO5WBMVHVCOzu254hXH/G/HG5f2MRJXTQgxw1Ls2f4AYf4pq0b9uSsLHsUQJ4s+LtFEl
	 TJjPaiVKiSIJDJ0geprQd0JwrGix25oxODKrUV7Rmwt6OHMJtEljIx1oWmG+LBG4Uhaob
	 i4UbaM8HzuDd4T7LxhTi76cFND2LXom454cNrbxfi6X/leHsleXw9BfwbIisTOpmvy2KR
	 VAMVHFDK2AKjKUBoRSFlN4kkODIOyU6F/3W0Zvta7i97ISc0m2pETtalYwW2YRPJywmXB
	 ONCK1MSGQ1ijRbxX7cy51VR9myKClXd7X6SEPpBuMwFIsip9Jusvr+oBOuoB6aOkDCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CjAIFJm8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZQrB56y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46083606A334
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46083606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CjAIFJm8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZQrB56y
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmfCU3919257
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 16:53:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bsDak7LPjoQFfNBXCtUZz9w5Uj6r27oMOHOX0CcB2Dc=; b=CjAIFJm8HpWLkNI2
	N44aoH+eaOItn/Ua+l5hgzue1p+iJ9C1fL6DPWnY0c8ptY/aIBPs9b17hHeYbJcA
	UJpd64NqT0czPaODuZmmf4W4dyorUGXJsjhXbo4gY+CYFCWmJ4dr2v2hE/M1p97f
	3jZsU/8QRhgqsiCD8XO247TSuvNog8nJtqtBM8Brr8vUddXEnWHxgybS1BxyiSln
	Sl00uWpK8saW7zzOLDek8N06kthUsYqC5J6tnIC7tdaVvXujOcY0ljZ83vRb0IBH
	UovkaIw5enxFnyVb2yj+z0ArAifn+iWcDolRbWS+twJ/iBODQbJs9+c+HBhixIeh
	pj1nsA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb7xq1829-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 16:53:42 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9493e89d4f9so1965014885a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316821; x=1796921621; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bsDak7LPjoQFfNBXCtUZz9w5Uj6r27oMOHOX0CcB2Dc=;
        b=SZQrB56yuIf0PedopRcInC0pgu1eP4Nyfo0LqFFH1c0uYwALEHSj/Ji4xUOn3NjhAe
         YEEAt3j+WLgy00KxIOAYWFUFMAbX8OmvvSZ/ctCWyRFstsRH7L1y4JKvKHTb9CRU3sfq
         UkD3emrilMDWLOWtErGyj9VGQ/tZwXMsuQ0z2SjrvmsSK3BbR9k9TdEIJnTs5y5aI9Wp
         PFDMxwYjmDyRisNoyFnfC8Xj/RSAA8e9HtLvm2YQBrCcsAWYWJr+CZkfAoCm9F1oVO5k
         o45jfo30rSwojNQKMBIaVr0ytTSnHJ8JzHBOkfL+wNQ7n6QO1VkDmjohOuW2niUBYE9B
         yhFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316821; x=1796921621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bsDak7LPjoQFfNBXCtUZz9w5Uj6r27oMOHOX0CcB2Dc=;
        b=zxg+tTfptVb+zlN7Yi8C4FvA4XcJ04EOyaQI+Nz4NON0+7c3wLMu45Bj7dvJ12Ycd2
         zMjVhqdkhO3gzGd72M7DGZidDE2svJpgXVZqZyFlNj/yZaVe4PacmuYCrnhZ9MZ8G6lm
         +beSZI0jNRbsS+j+Z0KzI6OI2A9hjccxHY9BoqRN4I6KxBf2CwKNNyr7W24S4YEsCkVQ
         7u0A6gANjgC+ZgJY0zcy5vvK7zV0wc8qMcD+NbMOT+ZLj/aX6BkUpON59TuiRaKGKyQ8
         F+Y03M33mRi2Tn3MI7CdKy2cAMWUBM4w6OdMMykDWy4s3m1VcTw68S/urtD1vaM7rMO5
         AMLQ==
X-Forwarded-Encrypted: i=1; AL+hErHmcxeFyO4Y5qV6jBQSda2Orpy+doqZCjxYGmuyahbBnIuFV7cH2BUPDHfmhrhg9IiGclnSKEZ4vY+STamC@vger.kernel.org
X-Gm-Message-State: APuU4Z9IwisEfDN+4Y19KPlVLpvjvcVDZtj6lWVrDSH2kp9354Tbwsih
	6lrtkH3zBWo0m+7aFs5f9+4HI9IloftaKcl82TWY07AfsoaGhatMHIEJLyEgPyGAVDMcn0sT4m+
	vDbyXDZHGWlJJFE1C4g9m4Oy1bYmLTK95WkKNrgpL/f4HrSRZ9/i8UWVZ5E5vVfq9KoK9
X-Gm-Gg: AZFdTZcCCzmhaLVszTdh/jeTLlX/cMotWLjwfgkWkfrfUSPUhz/+ZsfbLTSagQfsWeY
	8eUK2Ow44tq1BfaOAgRqq0QM5w2/0rh3lqh9AQR5nG8SwMKMzgpEC4alV5bfiBeLGWa/qlOZz52
	Ogp8odCCnTM3lkDRbS2BqBDs6OgHRgTk4aXSiGfU0YOoXhtFsAY3W3E8Cgy2V/IJWeKy3ZBtA3B
	5tQXukKxfMG+BG3dwCjTd8XZtkQ0iqVoDy9e8mVKUdNz9RWFtx/FfSlcmrK7/q2ifEtd+za14rc
	LRH3/IYu/17GK+59+SleM6jZ6kXBEggTOflFFYzd2Jc1TcdR4ClzlvZesBWuIZ6i+MV6U4PfAKm
	hWmsNlc7T8v70zK0sa84vCjTY2RnkJrAZgt49jNcBPwagg1gdMzmBFCR08pboG36LJnKVubhu3a
	cZqoIycBqMQYymBvmoZgvbO52+tg8v15GC6vDkjwXshGDunuL1XRavdTzYHjjdN4WMRFQw/O6Ps
	7IziwYlGFEPm7tivtGyKhGlm1gT
X-Received: by 2002:a05:620a:5390:20b0:94a:11fe:4d50 with SMTP id af79cd13be357-94a11fe4dcemr3610451085a.44.1796316821472;
        Thu, 03 Dec 2026 08:53:41 -0800 (PST)
X-Received: by 2002:a05:620a:5390:20b0:94a:11fe:4d50 with SMTP id af79cd13be357-94a11fe4dcemr3610445785a.44.1796316820883;
        Thu, 03 Dec 2026 08:53:40 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:40 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:36 +0100
Subject: [PATCH v4 01/14] media: qcom: camss: Add csid pad to port helper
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
Message-Id: <20261203-camss-hw-ts-v4-1-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXwHQ/oZETnwA3
 cQS4ZEXWdzJk/7eZqRSjA6kihYzWxl+/Sjv2K/BgwgTJ/c/tjncz51OsvDo9hZWY+ESgycGu45a
 MSQDryMOKL/5FC9AJBnTfZtLuk3Xl+Q=
X-Proofpoint-ORIG-GUID: M97SB19rUJy8j2jrs50vH_NzeB7A0av-
X-Proofpoint-GUID: M97SB19rUJy8j2jrs50vH_NzeB7A0av-
X-Authority-Analysis: v=2.4 cv=cMh1IVeN c=1 sm=1 tr=0 ts=6b119e96 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=gL8YbPdMY_OOZm72eTgA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX5a0BRlTQNBwr
 CGOG9/7Ve+jnK2jqBdSRCee6LAP+djGKbqW/WWfKy3xlv9DCw9hbvL1rgwHDBp6EXZNUbbDwyZy
 N0reJ9gF99Sdkte653WCzYwzcUsS3e+GxuaIwuun1QACae7F+Fg7SaQNLMj5+GUIN7fIuXjSzrR
 XtSIEP4W2j5cZ/dPXgSalZ+KDiJBx84XctAeiA7G8tpQu8c9MgWADdpzpt4+dPAustcBKc9N0R9
 hlGtSf9LeV5KYApWhw4X9nL4LCPvO2u5+TjjpiiU55DkFpPWa5dvmhirL0y9AheaFb0+ZjAds0x
 4EZmzZgAqPrH+UJhsz01Ua9anynTuMc0jNJoWhxXT3NCP5x/AiAzfbmcMQP5wLXGuLUFu9wG7G7
 tPzNdy2X2bfoJAhgGkKN+WrcyO+KZEJdLBPKfBqh7JLcItlME27TVTv6/PBpUBRHRZTgmF7/v2P
 oCIlPIpphYmiedgFhYw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

From: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

The function to convert a source pad number to its port
index, and use it in csid_get_sof_seq instead of the inline
subtraction.

Signed-off-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
index 588122beec854ae5b78de9997b68c7a81d4207e1..0f819c34e760e2df1aebf2215b8717521f11bb86 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.c
+++ b/drivers/media/platform/qcom/camss/camss-csid.c
@@ -1356,6 +1356,17 @@ static int csid_subscribe_event(struct v4l2_subdev *sd, struct v4l2_fh *fh,
 	return v4l2_event_subscribe(fh, sub, 0, &csid_frame_sync_ops);
 }
 
+/*
+ * csid_pad_to_port - Convert a CSID source pad number to its port index
+ * @pad: Source pad number (MSM_CSID_PAD_FIRST_SRC or greater)
+ *
+ * Return the zero-based port index corresponding to @pad
+ */
+static inline unsigned int csid_pad_to_port(u32 pad)
+{
+	return pad - MSM_CSID_PAD_FIRST_SRC;
+}
+
 atomic_t *csid_get_sof_seq(struct media_pad *pad)
 {
 	struct csid_device *csid;
@@ -1367,7 +1378,7 @@ atomic_t *csid_get_sof_seq(struct media_pad *pad)
 	if (!csid->res->frame_sync_en)
 		return NULL;
 
-	return &csid->sof_seq[pad->index - MSM_CSID_PAD_FIRST_SRC];
+	return &csid->sof_seq[csid_pad_to_port(pad->index)];
 }
 
 void csid_sof_event(struct csid_device *csid, unsigned int id)

-- 
2.34.1

