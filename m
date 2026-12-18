Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594986;
	b=zmH/UAmJynJl45L8jeGG3kUR7ZiGhW+6J/BJG+eC0GNUlwXvLbAaYll98bUzBmlVuLBk
	 88y/x8mRicVM1EynZhmKAGWYIjpYvqB0i74YUNnObaZkBiX2Oq486qL7+F241sB5LXJrO
	 eZ2nkpuSL2mZ0MJsSMkEBvhW1J0c8g0qa+ULVyrgae3xYYm1viQOoXaRXG8dtf4SGzL+a
	 lvns9Mh7vH5IQF1ldCvPvjgAPKcbrV/lTXwgOP50g64xKGSVwtGctLAn6GQOQS8krBMqp
	 23w/OooZ/xFXZBBYtUnVEOPc2h4MLf48uT19BJvSpnWW/HxqeeNT0QEyxGcOcjWbOuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594986;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yTrkyD7Vum791mFcrHL/xLHHcl2OTnBTmmYnnlwaqhw=;
	b=Tc1RhjCORgSRPtN+od1frQi8cvLXHQfxPG+w+8+/VlDkDMfSuG8cTptcDeHWhFMtn0nW
	 z2oGHZn4DpdtiimZyZCCAa/Q3nllZ+KjJoO3gaIE6LUcLqEaikzWOonD3Zk8st4K2jUnr
	 YZEkUNXaPHySTKNbL4yc/nsttLxEeLjO4GI10kg40RnFQ19kk8+3/un31Qx1mmFDBtxcC
	 UayB5pgOJ+n4J/4YjxhFbjoAv5sBZovJ5/aBxOzk6ssQjlN1ZBjYQGI2Ad7fI45sWoX3y
	 +Qxj/pX+b+KsnWeOHs8DiJMlXz50Cb6fnMD8Mskn3b2QO7qOVPXgEoycL+71AwVR90w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oQrkdKyj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S17vBhJk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD62860A3834
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD62860A3834
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oQrkdKyj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S17vBhJk
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsBX2436773
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yTrkyD7Vum791mFcrHL/xLHHcl2OTnBTmmYnnlwaqhw=; b=oQrkdKyjbdOFqRg1
	sFyaSTTmT9cP30A1k1byda16h8DirJXa2NUo698U8vHt8FpD9V0j0wqfMeN73rUM
	j/tFDIAxqcFXO0g15PARVotmpNm3ZsQmfmXrAyYarT7s5e59j0DymCmMJHR2YXjf
	zRCwbSMgBcXCbETn5caMJNinCbD80mjyO58iYDHvJGD4gMwfGQqb68z0nplbJQX6
	yxU2te8JbCA+DBF5exKRG/Sn4el6HLsFx0AsHxtWhY2xu6ALShIC70tPpVmxF079
	xWDLHjYreGgPsR3V7MrKkeJRLBLD0iZRE8VLpznSX5LSh1MTMtDsd6EBvOF20THc
	8RuSqQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2fc4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:25 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37beso476739485a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594984; x=1798199784; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yTrkyD7Vum791mFcrHL/xLHHcl2OTnBTmmYnnlwaqhw=;
        b=S17vBhJkOoV9rLgI7+ra1CuY3yFrGmNXNYngpX91+W2y7Xfrav6OUECvK4wN9qpz/S
         S+mq3xADmaaVmUHdZcWX9WMlAF9rAAvJA87I6mggJsPYs8pMmFGvp4XzwVFpEazcJ0hC
         BBp++G7ZoWgSqnDiz6Bo3jqsZH4GL7An2MwOXehCe+HU3OYO0IYMjn/W41m11Uir8fPh
         v0Wr8BR3BpU9kj+nPbtH3SY+Rvm4SqfEjSVwN6vnOS4uCZhR4QBkQpjbN5dADm9Nse9t
         uUd8en722O8phqqNY1kDCptHVz4DIr+R9H4G+72DDEtwdUwYi3RScdF1QMWccfsROX7m
         hRkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594984; x=1798199784;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yTrkyD7Vum791mFcrHL/xLHHcl2OTnBTmmYnnlwaqhw=;
        b=cr7iulUZklyKB+4kG4fkweEVrP7oq5OtpheKglAR8IPksXyfiuBDrzYXXUlMRM2Oz+
         r3wqlTthG9SuWqf7hoa/GRzKOL/RpfjIOTgpPqqsPrEbI6SPj0Hr1DV9hri2455wkpOz
         230U9cihHbCQOUn5BMrSLpaOrRy2EtcWbeYIJ/69vaWzUx5H3pLMBRc3wWWX8Usdw5qH
         22JztbCiiR1GFjlJJqdJIGCSz+sUn6kDDliY+ctCq88XnfXEaEugNCoZQKXppu6BgnE6
         c+bJUmxvpUrwlyv4GnAFTbWpVaLWvuV13yxkLAMQwCabQ7ZTOQ2uaFNw6iPCUNi01E52
         A7Rw==
X-Forwarded-Encrypted: i=1; AL+hErExHXLPvXHPUDExgM3AWCePyPV/GpPMk+2EjHv0Osl28lGZDI7vfLdKgIravPF99mOZqt8H+D3g2xmuPr4/@vger.kernel.org
X-Gm-Message-State: AB4q+uG7J+FH3EtJKmUcsR0KCpzVM2X2gasFo5gPrMRcZGNlDV6O6kkd
	7gDanUm0T9a01pXQznd1/yn+5xfcrzICrhOZdVc1jENXdZc0eDwvJsdACl7gL6Hu5j4CeFwT7Iu
	eh1TeAaOzEhfFUYN1FfJAEGMiOdS4N8dcWXNxPe9Jfb0tjnxeoh/UEWHLs6ia+5Ifk+Ew
X-Gm-Gg: AZFdTZdzNGBJkUc9IwuG4Pu7eKYAxqfrTbihgEkKMb9eRmNliTjrb2NgZGxpwg8dRSw
	cjd5iJphDm6qx4TjfoHxQvOkMdTEi/MN2Q5/hjGkCVf0GnXGwDbncIuDihPOCmOxfd+6nYkjyns
	we+SwiroB4HzJSolquqRrhy3pbit60wURwwAxV/zesmSzLOHazvSyyYPVOfofgfKeZUlM6vYynO
	Rdo/kDDrl60otAW3oTokOVhuaUVrk6jKMuE4JK5btwwyX8SQh68f3ZvMTYH4u8QM7tATGxXjnWn
	YjagV5lRhJxawQb471muk1aOl9XOVMx2Z2deOlRNotNuBtFvRJmi6SCxNmMnEjBZnKJOCHFg2xH
	LnJpIrP84Hxrwuu5tgaeotlHbBTOjavD3ZSlRvFnPKnkmfwkqitj00mAl6EaZc5mSIZP+egKG3i
	3yWh9S89BX05hqrX0ObtGWei6KVBewQp7hNuUyk8m7OaRUqwNIn6KoorJsdpKVAvy3Y+J6O3oF
X-Received: by 2002:a05:620a:40cd:b0:947:3673:f902 with SMTP id af79cd13be357-9504e683054mr364648385a.55.1797594984201;
        Fri, 18 Dec 2026 03:56:24 -0800 (PST)
X-Received: by 2002:a05:620a:40cd:b0:947:3673:f902 with SMTP id af79cd13be357-9504e683054mr364645385a.55.1797594983749;
        Fri, 18 Dec 2026 03:56:23 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:41 +0200
Subject: [PATCH v2 18/26] media: iris: don't return a LAST buffer while the
 capture queue starts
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
Message-Id: <20261218-iris-gen1-fixes-v2-18-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1753;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+6LfejesuaXHPojxAfvKYmsblUL+/9KIVCbyBqIZI1I=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR86BijAyU3caYoO73uE8RlIYlfHjORN6Iqr2
 sX7ZX3KZl+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfOgAKCRCLPIo+Aiko
 1cyyB/0fXzGqVSM3fZqmU1iKKHqz31Nrh5wsYsr/uX7cSQKYFd9l2Ju/VF4g/vSaATaCkoSg/9D
 lP3BjMBpZ0D3PAxaexiey4pEOTGjQiv2BMFr4/9iQUA/48DOYZw89nNxrBgYlrFn0yT1dE7YEOI
 zRPmpTgvefU0Fg5lFC78+jvBMP/UR3FzA0QtDqDTlfns9mG8A0ylFmqJjI2cxoGRWwyD0lWFDfx
 s9+bc5Ytn3cY+ny/Sbk2Ugur3G0jZSDVDBGSclBGPaGFrbuZeQxta6xqvusJCk6lcgHfltIJj4d
 2eVL8yX/X5y6Y0lBLiwdlywYWTRivRPqpo7Rh9635Sv863TD
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b251f69 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RlkS5Wjw0XufI0C43dAA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX5Pn5N8xLSBaa
 VWYZyWQmaZFvGsxpEiImiu8aMj+nWGLNxXf2suR1dtThUrCctSkI8rUC2rx6F1f474vbRHOrR2T
 Cq9dkkqL1qal7tFDLxN0XKAH4A2nfp8ZApcVJsPblQLwgj0OmZvR2psEH/peRY4p/TvE2KwxLlG
 kUjrujw7S3L4awq5poXOV4ztsCjZ+EEbbQ/4jLgON2QoB3ssCf4BGVbGfYSlvpmEto5CH22PygE
 4WIhyjPQ+uyfbfP/c+yKK9wLbpAYcICIFuT7/J723tzmoEfpswGxVGGfPksCF13RvyG1uS3rm59
 5nS+MyGySlzEvb0cb7eiCM9Lh/WaDJjmkU5vv1E/PV6x/FluR6UQ9idC2XuZbUxzV8RltXgi5g1
 bdPK+kPq0VCSwyejPilFcXAhSuY0gnKokk2jn42yMh67pFPmyJ0bMZxnNIlBAM3G7HBE3L6aK+y
 kiAhR0JgqNxmcGI/cTg==
X-Proofpoint-ORIG-GUID: S8nQequcNnAj_tbp930-YaOZ94pLEJ8l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXwieDMXVvUijF
 ZOvKgr+z1XvcfVmQYWtR4d5F5GtZYPL4Xb4ky30YoJkKXJt2NSMbF1fykPwLKz0hvQwL3hiZYxB
 se2TLzz25yvTj++9HwirIuvYUx0+rSw=
X-Proofpoint-GUID: S8nQequcNnAj_tbp930-YaOZ94pLEJ8l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

FFmpeg ends a VP9 stream early after a resolution change on Gen2
firmware. FFmpeg stops the capture queue as soon as it gets the source
change event, so it never dequeues the LAST buffer of the old sequence
and last_buffer_dequeued stays false. When it then restarts the capture
queue, vb2 hands the queued buffers to buf_queue() before calling
start_streaming(). The resolution change is still marked as pending at
that point, so buf_queue() completes the first buffer as an empty LAST
buffer, and FFmpeg reads it as the end of the stream.

A LAST buffer only makes sense while the queue is streaming:
start_streaming() finishes the resolution change. Return the LAST buffer
from buf_queue() only once the capture queue is streaming.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vb2.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 54792b48a832..16402938aae0 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -337,7 +337,8 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 		goto exit;
 	}
 
-	if (!inst->last_buffer_dequeued && V4L2_TYPE_IS_CAPTURE(vb2->vb2_queue->type)) {
+	if (!inst->last_buffer_dequeued && V4L2_TYPE_IS_CAPTURE(vb2->vb2_queue->type) &&
+	    vb2_is_streaming(vb2->vb2_queue)) {
 		if ((inst->sub_state & IRIS_INST_SUB_DRC &&
 		     inst->sub_state & IRIS_INST_SUB_DRC_LAST) ||
 		    (inst->sub_state & IRIS_INST_SUB_DRAIN &&

-- 
2.47.3

