Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126853;
	b=MtURAGtSqAjJoT7ewS9H9bSqqohVPgnhHkBqvCNiLJIjMQZMLf/W8SssUCjMoiX0nWkG
	 H9XHRjRfYDj6UHJXuKsQg8J2y4PaFlwDpL115S8VUJ7dTuaumUwEobaS4lpzEx4/0pcoi
	 vBpd0QjOiqqstZ9skgdOfSUoJfcwxTFlaDKnI66/TJ4PjQ5nUeq4BlIQJIo6FnjYUUY22
	 7kFRXZlm/D9ImBFRo2fsSJz/OXP/QL28zFl2KjFTWv19fx23v5JL8N0ZMOXRkMIcWe+Mn
	 UBaAzNdXeFJxlsREoYS3hXCKTlEBSGZIZu7oAYHxMA6X7KVtdi4LYSk+dmwgehOFP3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AYA6dh0SfwSJYJDUfVodnoc6iE/oNgqh6sYsmBitjNM=;
	b=DQW5drkuxNCxc8MP1LIwYqX79I5dspdS3WpYtrp4RJT0tZIKwvtvCQfp4mMDlV3LqBVR
	 I3sedDLS8vbnkTm79zpN7kNxn0wC4iW8o64zAHW9QVJCSBMdCx9et8/2W2G4MP0RazMWF
	 pDx+NGekN7CIfkA3IIGtEYO1qMQO57Lcma+M+rsdc+2xECGKBunxjItoW1Le4S3bn/Bwa
	 +cpgV1MDtRxrfV/ze8pFB1SLhcXf9HI/L9zJacwjTq2UlnfImNYJV5a7rFQzCnnV8023G
	 oOJkFI6KgYoxqHlydcLeZeKwkzRZrN/Qd2Q72YFr+o5HyhQRCzQqnb6vltSkvC2xFvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="lYO/7gBE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KLqe5U+g;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF790606A31D
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF790606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYO/7gBE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KLqe5U+g
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIajQb1647896
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AYA6dh0SfwSJYJDUfVodnoc6iE/oNgqh6sYsmBitjNM=; b=lYO/7gBEK9vkp+3k
	PLfjIHTvglU5dyiPpRLS+xylQSW0Wr+ULlIjPyHuUTqaTUcY5swqAGIrUuEa5Mby
	uo0hbIO9da1+ETfo7kIr+k6JmtVQj2gFdOFWR74NVV2/l1AS2Fhoy2ScehhcYBC3
	TPP8Y55BDoTiX0XCVUIUY+qeK0wdjphkMdiA+Pw9CYuQjFJ/Bl757HCZ97Tw4enS
	4SIXJQLNORr3cDfMq+vGiIugXo+Kn/EvMIpimLOsFmihLj+TrlVySfmbheYabpWx
	oov33tHy9OrdL8ICgFNmc/SQhngMdIy27PloBLBKPvqJiZepY41F04EgmtZkUxNk
	X20+9Q==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk61sx1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:11 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9210bbc04abso41630246d6.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 17:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126851; x=1797731651; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AYA6dh0SfwSJYJDUfVodnoc6iE/oNgqh6sYsmBitjNM=;
        b=KLqe5U+g/9mlV3TVelMrZb/sxY3DiDfD+62u/qFVOGse1Zv3SxBzrClxuEGbFIs7gf
         QpT9TUIv9PtQH3msaq49XkEyeaeAdEXlw/5TOyB50YKzHzgZvbuMdilFUTTcdzDnJ/tj
         q5MCMW51Qacy7pfYVrPBiQjmSGvSQD/cA8FAiOVwpV1ki0o6YWmBj1puenOXmh9OY/Bc
         0b6f6aXOxpApxdNsGeQ8F2XAidsWbern952QYMZ3mqgQpOyhbkVr21MgyyfXaxhO5MYh
         rdRAp8LNp8kC1KBJFxX0++LqPfuO86WcCi9gJQilg1sj9gi7Q3/9GyFUE90xkRX4po4r
         QSwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126851; x=1797731651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYA6dh0SfwSJYJDUfVodnoc6iE/oNgqh6sYsmBitjNM=;
        b=VoRyNLmEqsR2XXeOIa5G/p+na3xqsZNqq+79rWRvLQO0XJOTEkrQEcYGYKeVV0YBTy
         0KvHuC8OpwTxsRIO20zB0ATuutd9MoFwTB/C8TeGoojW5rFISvjaCyRIv1Yg4F2WoJip
         R/+pnsO8m+QmatAWa74pMHWqPwRfV68ik5k5BYlMpFXyUTqW5+N7MNp2ih1pJeQjnHf6
         QVg0EJxPQ0RcOP9gsFNe8+A4m37ZEpJHlRaoOFEzYRUZ+LZwOL+Df2ehXS9hbqXdjXUv
         k6eO14zkMbBsKgtA+tPRWZz+dfaK9lDuAo4PMpwtgLzdigsSUrfBwXwBjyJRpkcmmlX/
         T+Bg==
X-Forwarded-Encrypted: i=1; AL+hErHDhEkLaVKXU56+jsJiHucRerW+GZyOwmpnBv2yMEZdQntLySy6lAKSfG8BjnEo2gVIRuL00txpYV4G/sQa@vger.kernel.org
X-Gm-Message-State: APuU4Z8yhL7dXwDndJ0BhUvdVVlPxFJGVH6e7IKHyuF2/zey9mik7wHe
	vKiLOsc3eB+fr2XM5EpwOa8QlWlcEe5wchZzYI3RqYyiY71mSko0brUsdhrRQlRiacgRP5R+Ugp
	jVSf0GmrBLwTw3L0xUO8iPA5CgXmRvSnQsVZBVlKih8xIrtvfHRFCN4NRQjoHMNP5jJxx
X-Gm-Gg: AZFdTZdr4+4a2u//oDOvSz56lj045x3aao+8VG9vlHejQqQ841pRsUyl9akN77+59qk
	Lgtkon7rAgsWiU0c8ftUQH5CWXcMadLFX+srNHqLdmgSDvOzLgWliygOh8a0xR2Be9CoxjgBhRQ
	haBKB67ouguNvyfIvC0+ITKKde3X/Z+D+WaYrAp4BM7HBh3rU/F4rztCuK59kMXC4IizK4sIR0c
	hZlIKHH67xa6NUQCB3sxUx1E7T53hw2wK6/PeX0wvMy4KDFwcB5NjSnl9R6vNAQ0HrsZwh8ixY6
	ufcEPMNfKTLqbGEdTXJmidLDIur0ptWhmXjF+kYMsIprkQIR+XEEKzL5JV4u2FHSWW/Mzr95BvB
	CszHiZB4ig6o6Qekq5g1TDFKM4m7Ax++1+dGhY1l0jTk1QgHatm8gY10ZBGW9/BVvYOZbyuSFU4
	zzzn2w/7q1B4H+aZSrWytiJFv0ZT5WTRnZD/OXQWUmXByS+xYmEYlRrJEwv7WNuQ==
X-Received: by 2002:ae9:e517:0:b0:94b:4841:66b5 with SMTP id af79cd13be357-94b48417ad4mr126192285a.3.1797126850899;
        Sat, 12 Dec 2026 17:54:10 -0800 (PST)
X-Received: by 2002:ae9:e517:0:b0:94b:4841:66b5 with SMTP id af79cd13be357-94b48417ad4mr126189785a.3.1797126850403;
        Sat, 12 Dec 2026 17:54:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:53:54 +0200
Subject: [PATCH v3 01/15] media: iris: apply the capture buffer minimum in
 queue_setup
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
Message-Id: <20261213-iris-vp8-v3-1-5ad9bb1e08a8@oss.qualcomm.com>
References: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3776;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=0TVVRqJHWA7Qocxo4Qmp04oB5voukhvipuZExoQhdsU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq0Fy3i57L1b17jh7lJXgnrgW2i+j6/yiw+O
 uAy4D9tiGCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36tAAKCRCLPIo+Aiko
 1dNYB/4tuzzDYv2a6sDKWpe9/bD6nO3NFxb2NpFtX5O/ZuXQDpIdncBk8hJ9h+K1Vd38pSJqCMe
 x5Cwl6HzF4i/pgeyBrTXcKMnlQenpWKo9OVDjFwN4RHCP5ttNSy3/DsAhkDduvy8r68PyfTjPmq
 rofOQzycErh/aOyjDjdRLjyPmHEKZSylBnMbKkZV27h/43Z5tH1rKmUN7wu0vtzyRGDmhgjtI4B
 jSWOzo01yUaL2k85auFJH4zg9tbzPcPTH5UygwysypCTJuZibvbIrYZNOB/oSWQoGdDG28iCbHf
 dxTBMZT7B7DQ4cLpVROV0eSino11KVlEIH8XpwrUG+ZRvq/N
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX60DeqgPc4otX
 A7NLvY7nVfOQQWRVWLXWUarlyTG4tCzkmxN9Pm2mQR+DvMJRb18z7ICHCFXUclJIfMl1pgWz7r9
 GkobCKOgtGa8UczjVhyFjHg+VYUey30f1Q1Bfp62CWjkCZst7lNiww+9bNrLtqmGrAcSLzATKrG
 H8zGfI9w7hQHYFxbJ5hbxtZsgHM9S2+xWYhkN7tHyvs/pi91572NLH1fCfN++loPm57pNRc1F8W
 vRyLMjLT14GZ0jY0Fur+jbiNqr6na1763Qs1/Go8uoucNHful64d81yHnfA4pls0Uhn3IfnK4ma
 DsxOQPqukisj2WNWKXcJbAxJtZlTCnCZAK5mwCmp0Llj01THC/ard32xtm4gtmtmYnT9YrsdvTR
 EwFAuGni3kiD0IuPi7uzm/bg7GFTZnuWJ/LKZ/Xfn0b3aToK8YmH6G+qkmtP8w0VZcp6xjZ5sZL
 EpMCqdwtiiXHYLD8TeA==
X-Proofpoint-GUID: _xwpTYM_V6ok6uzqmOVaIrmV3KJ-OG0E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX94gSVtg29jpK
 Sp22D7f8wU1JzEsRkG0sXNM5dpQXnIM7p2WBfsKiGlPnM7NEOagh0Md1SuafeLSeIxYVooB6A1a
 d9ID/do/iL59N3xvo2KUkHftOuRiTRo=
X-Proofpoint-ORIG-GUID: _xwpTYM_V6ok6uzqmOVaIrmV3KJ-OG0E
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1dfac3 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=-9yjMmHvulDaJydWnA4A:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130007

Decoding a small VP8 stream with FFmpeg fails with -ENOMEM from the
first VIDIOC_REQBUFS on the capture queue. The sequence change handler
sets min_reqbufs_allocation on the capture queue from the firmware's
buffer count, but it runs from the HFI response path without the queue
lock. When the event arrives while REQBUFS is in progress, vb2 sizes the
request with the old minimum and then checks the allocation against the
new, larger one, and fails.

Leave min_reqbufs_allocation alone and raise the requested count to the
firmware minimum in queue_setup instead, which runs with the instance
lock held, the same lock the sequence change handler holds while it
updates that minimum.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 3 ---
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c | 3 ---
 drivers/media/platform/qcom/iris/iris_vb2.c               | 4 ++++
 3 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index ffa98139f0eb..a1167ce524ff 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -32,7 +32,6 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	struct hfi_bit_depth *pixel_depth;
 	struct hfi_pic_struct *pic_struct;
 	struct hfi_framesize *frame_sz;
-	struct vb2_queue *dst_q;
 	struct v4l2_ctrl *ctrl;
 	u32 full_range, ptype;
 
@@ -162,8 +161,6 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	if (ctrl)
 		v4l2_ctrl_s_ctrl(ctrl, inst->buffers[BUF_OUTPUT].min_count);
 
-	dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
-	dst_q->min_reqbufs_allocation = inst->buffers[BUF_OUTPUT].min_count;
 
 	if (event.bit_depth || !event.pic_struct) {
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index f0782c4b1e6e..69d5f0639fae 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -532,7 +532,6 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
 	u32 video_signal_type_present_flag;
 	struct iris_core *core = inst->core;
 	u32 full_range, width, height;
-	struct vb2_queue *dst_q;
 	struct v4l2_ctrl *ctrl;
 
 	subsc_params = inst_hfi_gen2->src_subcr_params;
@@ -660,8 +659,6 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
 	if (ctrl)
 		v4l2_ctrl_s_ctrl(ctrl, inst->buffers[BUF_OUTPUT].min_count);
 
-	dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
-	dst_q->min_reqbufs_allocation = inst->buffers[BUF_OUTPUT].min_count;
 }
 
 static int iris_hfi_gen2_handle_src_change(struct iris_inst *inst,
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 8faf709c26c1..2d5052782975 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -145,6 +145,10 @@ int iris_vb2_queue_setup(struct vb2_queue *q,
 			goto unlock;
 	}
 
+	if (inst->domain == DECODER && !V4L2_TYPE_IS_OUTPUT(q->type))
+		*num_buffers = clamp(*num_buffers, inst->buffers[BUF_OUTPUT].min_count,
+				     q->max_num_buffers);
+
 	*num_planes = 1;
 	sizes[0] = f->fmt.pix_mp.plane_fmt[0].sizeimage;
 

-- 
2.47.3

