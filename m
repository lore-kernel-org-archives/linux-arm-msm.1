Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594985;
	b=i3rvzz9qGInrae9OY1AKqvxczR5teQptlZg0xHZjUl4KkjZbCpQ/ySbWYhuqvmdYao7p
	 Z4yPYfZh8xCjp6VSMolQeCSgnqxdobaXLNgShNdw5iI2pSKRZjXul7oPv/ABR3mBrDlLp
	 Hhj4VCJoBXNmjrEfdLNwWwnHIkr0zyy6GnaIy+i5Tc9VFEekMd8vVLmCrQQi5U9Gv27+X
	 9fUH4teO+ePFbKYxDjts06kN+pxZPQ6d2SxsIHBCGVcg5O2miEJmIhK2aFkX/pAgxnOzu
	 0GbRdXxjudprPOsqR42LUcHwS9NZIQdEXdR5OP8aJYkmj+1fWU+fubDPd4FSifMABgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594985;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ktd71DpkWEY9H9LuUCUIa5hx/hTUGXBDbwVLI9iAsz4=;
	b=vrzQnfyH108+Ozh2LRkqTlPxObrcHotYuhnlbVoGVx5QVd0ZkuOFVIZOXygfPJkUvLI+
	 F0UUGbXNs3Qk6N5JPPd46kBK6HwbeKsoqiFRT64PDvw4fdqf/S9ZNNJyv7MKeqyAzN9/m
	 c0T358A+2WGk9bAPTjCN2du+KM5V+92AtgiMW5PcYgOJ2ldcdG7j3JM3uiWBbhYdYj/ih
	 kRAbtHQo2R2FWL+J3wv7Fvl/q8Ey9TETBPn6m6hOOh119m5v/MTNxKlJZHydLlqQ3qG0M
	 mf1u+5dYM/tnaXRHO/ljOwBbqG9Os/5/xTDyr5NqdJ27WVpjDSeIFEtnZOBiWRN7uHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TGALR2pN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RWJ9pSSz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629E760A381F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 629E760A381F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TGALR2pN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RWJ9pSSz
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsOj1523763
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ktd71DpkWEY9H9LuUCUIa5hx/hTUGXBDbwVLI9iAsz4=; b=TGALR2pNFPQA3FbN
	UIgGTuWV7Xdk1f5+VEIyQk9gcX1J1cEpR3yBXOW+kIczIJbVEvMZXOCRE1lv2CLF
	Hz952x/t4xqx7exuWn5Pp5/3SPL+Ak6GDWuw+uEU6c1FfPy+gbmF1j0ONSj2oY/4
	No0uSgi/AlVLgXxlGI3EB6ggr+QZFiC3YFMEfom/uLUyFRsNmx//X70vD6plYCUO
	fEfmslGW3u2SdsvCWU9Eo80VZHNYjTu+LbJg6hkC/3HzFoR4guw97ZQzanhgdf4t
	5X8AnpAWaNZsV60XMZeQl2leTiswZkp+CH9OryDySTfC5bfKaH5B1SI3oWtunmLM
	2qrd9w==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5huge5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:23 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9211d51dd37so46720096d6.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594983; x=1798199783; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ktd71DpkWEY9H9LuUCUIa5hx/hTUGXBDbwVLI9iAsz4=;
        b=RWJ9pSSzNW8cDebzWVSvjCmnoRoSBQ1Kjfqxoy0t7CkzzQ0PGySrTL1WdZ0zadkG2f
         XmEfvpBhXzL5CkkqGM1XH2NJunT5m/cYB5A/u7tUjZBi3y8gTHUcqjaDNIkUZf/W53lf
         2EqyCZxZ2wMwu3CVQHdEOfMa0WItW7R1lj69PxgBLxZ7FnfTHA9NFDklUPq10EftPR3l
         rUao51BHamIVZ92nUZyle0FTPw48RcrZVstihrfkrcIxbU5YhIwlfLHicwoG/kVJDXDl
         s5+IYmTWb7np/MSrFBUX7fzEsNaFE+cZjlgfWTkzntMyKqtuNQ5xoNzWpSXbMLGVZgM/
         s17w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594983; x=1798199783;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ktd71DpkWEY9H9LuUCUIa5hx/hTUGXBDbwVLI9iAsz4=;
        b=Xn84OHupvrxc8wkcYIpcrzcClKEta3e7NIJ1p5DSkYVQ/rhRscHxqhwSbVsQGKrg34
         YXacu2EABk939DRpWJNZlyRf16RpUdAunYIQ88HOfdLf2ZZQSUJcF1rKi0xw9LTv8CcR
         kZhHwURggXGD3d9CBFw2ZoX1DW8Xz5REE6Zn6gFokaB48AV49r4axBpMkKoQnkhlTrXU
         TEZ8voSZ/ZbKSkp4e2UnvqrV/86qQYFjmR3NMUzE9GWzZsh3CwUcB3EFeSrDwE8NqB2O
         Vft1HfN/w3RHZhptROKCHWBDZlFwhv60hWH/RxwmvkZkCVJHr5a5XbKgvYPX/WCOTg+o
         vZzg==
X-Forwarded-Encrypted: i=1; AL+hErFB3za82Ddnma03E43CybcQZbBPFZ+BDbBnV9GNj9alvn4mSm4wO44EPGtX1zz3SibJWl4AmdRYHQihsL88@vger.kernel.org
X-Gm-Message-State: AB4q+uFneL5s5GNUQsAyuqVxleILm0jDCaOWeynd4c1FCWMqcihQKQXN
	xjH4ED4l7fZMSMN1UhuhDJQIX3g2Zi0vWN2B5K/2/tkpC5dtKGCyO5SwVFqv8MCXRgDG7pSxCht
	AIt38T54l6nQWUZ3BfjvAJ77AtQyXknUqtRiC3PLMGanoyCmXISwDPHK+At2U7Vbis71P
X-Gm-Gg: AZFdTZfiaeUEVPHB/PBhdEwXnIlXxYklLikpi6S1AZamnxprH9BClauOK7v2LqpSUFa
	K8w310WNgXGleCBxq6WGcn/BmBmuTW0UVHQaOxvfxZHJRzgRVZmCTDRhpCJIrPYCkGi1TeqnDYg
	9N61+//AeX1K+xQ76r2O6Y8v88e4rYbHfeRQphv5E9tt1chirkeQJN+czHqh276GR7XiJINRfrM
	vZV8TUxuBS1Cnfld3/WGHUbFeOQiwMRU/vvBjTd0XiR9sgzLEIzQJAibn2K7Gu1G16kSp+eHKZU
	M4yhcSMzTmC+J4bpg9POsgAuWiPUe4R5IGFR8BIHjKSrlQQ7c1Y+82qdnU9yOZYcApmnDmvN3XW
	rjg7u48NnjOtubyEm7gbNxzybj48HmBFE3BSVARtzfMouel9qj5WvqxSu6486rT9fbp0r3/mtGX
	T4/fzflvjsCX5JMuH6JhMNocwceFfczEtCS5fVnd1xTV3IESJl6cGJtxuY6b2D9g5MbFrF/ncE
X-Received: by 2002:ad4:5cec:0:b0:924:39bb:387f with SMTP id 6a1803df08f44-9245336eeadmr99884996d6.22.1797594982763;
        Fri, 18 Dec 2026 03:56:22 -0800 (PST)
X-Received: by 2002:ad4:5cec:0:b0:924:39bb:387f with SMTP id 6a1803df08f44-9245336eeadmr99884676d6.22.1797594982168;
        Fri, 18 Dec 2026 03:56:22 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:20 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:40 +0200
Subject: [PATCH v2 17/26] media: iris: don't signal end of stream on a
 resolution change LAST buffer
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
Message-Id: <20261218-iris-gen1-fixes-v2-17-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2239;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=HgZ+cBcSOtlDZeh39qBTYpFy0WClhOpQwQ1wk3OrGik=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR85qCbbDRTMwYSksDQHJRdeBBkNsqVXFCcwC
 P7SqhY231SJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfOQAKCRCLPIo+Aiko
 1fXfB/93NeouMJRkCo/AoYBHw7MDx+s+gC3ZuhXpT3IMR/Ob5dkKqjXrtJi7YKBN8gMtoeEVrP3
 BxfaWcDKjq9gPaPkuJvhbKMHRqIGvXNt1gVQKoXv1wo944TN4kTGH6seAvq1bPMqPwAG3onjwQA
 k2NxGYIJWEKM4H/fQDeCaXuVQNfM1NQ1sFmdKCr2cJDvdTStHDMJcsg3MwNXiSl21VUgyR5LnWa
 sNGoQaQm2AbrUxX0Uh8hq9LOHwLPo1TybRLCzC64ndtal7BshExIVGjIxMiEonUC6n7/bT5zcCJ
 zBy1I+XSp00oolfKuryhiRvwHtjFE5RbpCYfANoVEgiG5cR4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251f67 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=HCfOW19tE_2dJwMoGqoA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: CrXo4CUw9A0JYEpsDZVk96P7W1UBCeAY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX3+vWvR2IEq3h
 b8ojTBSWlBiLKihOZ7Yc1zr7QwkzCH9PzIiUa9I9d3U21udotHssorxwhaEExx6+YkO16HzsvZE
 wP7OW6iwb1UvHsSXgM+Jd+mIj9VcwxxrieZ/+nV2H4ArcHi3TxHKlk/9INma9kwLt2X5MFdXEwL
 O1ZZNeVm2n8zgzkrIhDFfDBIYdtr93WWy7D0uXVMcnkYvY8gUruMo1EPMbwQJ8ZLI73zPfsXwor
 Nl5Y+UFQonPqA4pdAqB3oEJsu/QU5dvbGOKUrilHedNT0/Ydm65GaNPkIkPMFPVte44EDb0Gwzc
 MxGd57YMnBakJYdu+Ih3cnz0+Q26iDFd5M1CUL2JZZenzG1Tqj//a+HNZv6MPwBfnvmlEsq2OVq
 sLeG/EI1Fg1v3DcjYW1NJgwx0+1Zsz/KPWb9dVOkiTU4bz7G8PczxddF6y1dUPy3XFweuRPPNLR
 m5MHazdp9Rk8337SaHQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX7p9qnd103SAy
 RqqloKuoQAH9MjrvLpI+KJF6ElCkEbXpgY85BUFluSUEFiFBG59f8YJnU43eHa4I9MsnL/TUT5y
 lQ6fim19tqQWjFoaGw5qSI8TOPP1uJY=
X-Proofpoint-GUID: CrXo4CUw9A0JYEpsDZVk96P7W1UBCeAY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

FFmpeg stops decoding a VP9 stream at its first mid-stream resolution
change. The capture buffer that ends the old sequence carries
V4L2_BUF_FLAG_LAST, and both the firmware response path and buf_queue()
treat every LAST buffer as the end of a drain: they queue V4L2_EVENT_EOS
and mark the m2m context stopped. FFmpeg takes the EOS event as the end
of the stream.

The LAST buffer of a resolution change only ends the current sequence.
Send EOS and mark the context stopped only when the LAST buffer does not
belong to a resolution change.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c | 3 ++-
 drivers/media/platform/qcom/iris/iris_vb2.c    | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index bcd958fd97fc..6137666ed7d7 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -951,7 +951,8 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
 	}
 
 	if (vbuf->flags & V4L2_BUF_FLAG_LAST) {
-		if (!v4l2_m2m_has_stopped(m2m_ctx)) {
+		if (!(inst->sub_state & IRIS_INST_SUB_DRC_LAST) &&
+		    !v4l2_m2m_has_stopped(m2m_ctx)) {
 			const struct v4l2_event ev = { .type = V4L2_EVENT_EOS };
 
 			v4l2_event_queue_fh(&inst->fh, &ev);
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index e9daa3a765ce..54792b48a832 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -347,7 +347,8 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 			vbuf->field = V4L2_FIELD_NONE;
 			vb2_set_plane_payload(vb2, 0, 0);
 			v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_DONE);
-			if (!v4l2_m2m_has_stopped(m2m_ctx)) {
+			if (!(inst->sub_state & IRIS_INST_SUB_DRC_LAST) &&
+			    !v4l2_m2m_has_stopped(m2m_ctx)) {
 				v4l2_event_queue_fh(&inst->fh, &eos);
 				v4l2_m2m_mark_stopped(m2m_ctx);
 			}

-- 
2.47.3

