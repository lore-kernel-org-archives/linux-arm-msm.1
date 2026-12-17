Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533386;
	b=z0Py6EY2liR1Cb3e4P/Hk47n0dwgGEq4dh+U8nkqfmzVx9r28Vt+qIfqu2AtElcibLsV
	 Iam8y2QTCFCkBiXvUzZoBVuj5dQDLbgt1g7UTEAPV4Aw/xPR5PCzGrqbWITYXyV3aBo0I
	 5GErCnd7sUsZEXAS9kp5pEBt91R0BF89iQg2moCachC5R2d53xbNAu/2/MyQa5nz9UJze
	 ZEBB0arJcvUIh1xvakWDKotYKkZWWKFo/4H8Qx+5r4KQrVkFcQU+QOx+OXQfgFamEOKOy
	 pnJe0QkEHY7s/rJAqztC5BFbKqT8Xw2U0agEV4t0WnOXYTcZQlx0iBrUZFGgzIRe/Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533386;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m6ZoE+6wFtKkiZx4B7ZxQ2jESnpZi4JvrI4wzU2bztM=;
	b=NJSwduuhY90blCPuK01mXb3ZaVkG3/IP39EZ4/OD8TMyNUhNohSlhdZvqhFUUkr94jzU
	 gxt87LwpJJir9xuzu2MRbXn6zGnRShnR4u/16EVPQod16muuEn7/8ER/zSB19RKfjGprR
	 xCUfjy3vp0QopEyicy9e0O4nwDScid2SQfKrp2HByCigkbFrmQG4pGn3Mg83PtFqfJdJI
	 3S5t2sQGcl+AJtrUJnWYyin/G5zXOjN3RpMsN+uV6wboTvMkFdfyamuw918q2jqQ5HJds
	 kXkGwjsrWuw/R0zjwHSmnuT4IUlQr9tKsjL6RSrj2E1AaJdKPa2lvSZHqQm6GS/Prlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pgWzWLJq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aUK6qrcp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FBBD6072638
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FBBD6072638
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pgWzWLJq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aUK6qrcp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8ViR2713787
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:49:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=m6ZoE+6wFtK
	kiZx4B7ZxQ2jESnpZi4JvrI4wzU2bztM=; b=pgWzWLJqqjMG47HzX9IFd6GbdOC
	mIoDt7nYIc0v9NCu5ZXHz4XQJKFWDVBuNBoK9jA16YjF5VOOh9CE47fyd5QhL1NW
	MVQmHcL5uKGS2+0ChMnq30P9nPzLV25B+3y2khuOA/UaH03xnsxWCb98eWUZZ4bi
	ij7KEoU4ytiDmSURL49kTjiXw0KkdmleJGZEdcSZqMxnKZz8TZbxnvuSZhJ5teE3
	4ShiEE1wxCxKKGGQXHctHHjKAtTES7PDXKEHZ7ebGtHM+WEfXJnmLJ04XGobCRSr
	dctDtrEAvneW1IDQ3YhfumygOfWaFaIKWc1kmQP5CTQLbS/48o6YDPNrTFg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxu6k0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:49:44 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so18225425ad.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533383; x=1798138183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6ZoE+6wFtKkiZx4B7ZxQ2jESnpZi4JvrI4wzU2bztM=;
        b=aUK6qrcpomQtUFTpEMNwm/3+O2zKsnGWpBjAnvrqBM2SfQdwjKAZISouwQ68EROV0G
         b3f1mZxRMscUGdPDd3kLFJvv9tzDgch6GznhofJfEtSjpWVeYX2pZSiS9qyzJviKHN2v
         w5Q+4VvZRMzRPs8/wYeQgHO+y2snBHRrlhhc9EMpvx++PrZFtLKtmpSrehIsYuFvEqqS
         8kqjk7B47tJbXXwU+oKzwgulRNSrUCTGQ4pxv05pBgDpinAeTdX4CSqGoxoFEGDfK1yZ
         3H51dvORs9dsc86He6B0QAicc2jq0VmxxCJZLUBX7bozPfJUWGSRKyUBYVuXIIIPU4F2
         5Nnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533383; x=1798138183;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6ZoE+6wFtKkiZx4B7ZxQ2jESnpZi4JvrI4wzU2bztM=;
        b=cG1X+PhMHC7ckBWb3LJvTJ8aYX8H6wBESLLEo5vl5znd9e7ihe9tDxyXnVXmpxezR0
         2/GyCcVuWGa7GfOqzGcCpoqV0i1Ihne4Vkk7yBB0Icoq2W8SHKoz+b7JZ9X0UdmfIU/d
         HprnfVmOkZVzvKZt1yy+t/ZhO50npmyo4Hf9F4A7pOKGV7J2fC6SIMuCw2tnd8cB3NbN
         PjrD30+gFUQzZbwU4YKTAQPWVNH1SzP9kpqfzJI0SrDFuM53ty9wnEnEq8jxR4LQGWu/
         Xu9PE65/QAFDHJ4/5gLBcwXLLjebJ1ddfJgA3X16zsoWNtVLEGTphTCuJhOpVD6e7BbT
         Wf9A==
X-Forwarded-Encrypted: i=1; AL+hErEHByPcX3blenNtXJluCVof/I9HXlaSl6L4AJj4EOHTDWM5u/W0+pnqGs8HETeW50Qtpd8zg1g9EnKVjJXp@vger.kernel.org
X-Gm-Message-State: AB4q+uGvnlyf/bkVYTvoe2GYjHYLeuLpxlDTpii43E9QKHanyZRp2qaC
	vixGKpGg2hoSPKrtNo0bUuCTSisjbaqnxO1pTTPPLXIV4Hg16jeg3H8WFn76AV8kjuqQHAXs7fo
	Dwlcu7E0zpEf8sznWkLEuw7GosBF96O0S4OCndlm2z1Z4mmN07m+mPxcNpXOSJO8Ie/q6
X-Gm-Gg: AZFdTZdF8OixvKWuppCxorwQK9v8HKtJR/Dms67/+95lOzaL4bhsFdX/pXeTqmziy1a
	IavjrZ/G4vGHgRPNo4W7Nv1ibxt/XO7/BkqZsXp4U8XQMluUYasgxAf4F0x5GZI7gMTEcJpSkZs
	PpTb+zkXEneMSmprc4H2ffJU7y1JIJVhK/vT3fea8UYzPmXbuCyQ6oftbFXZDpwmCOnv0VC3F/5
	QhrG+gSsUQ15NqOrYBiPKMCfqU7TuT1BkVFCDlzzvcqUsHD6yXWocWmr82Hy8ZNAy6Ka3/zk0Lx
	CESl6bU2WR3MUhO9UOAhav5BHEplocFA44hTfkCWlHojk+A4Xc7BboB1n7wl5mGdoKuiq5pDAjJ
	nv7mPevss3jbFqkfAk16QnqrXE7YsrQLb3HISWuD4IbofX183s+9CaJNbUONmRF5knwt4KTtEms
	FToDmNyefAdSsp
X-Received: by 2002:a17:902:e845:b0:2f5:29b3:c94a with SMTP id d9443c01a7336-2f54871cacfmr26662855ad.0.1797533383342;
        Thu, 17 Dec 2026 10:49:43 -0800 (PST)
X-Received: by 2002:a17:902:e845:b0:2f5:29b3:c94a with SMTP id d9443c01a7336-2f54871cacfmr26662555ad.0.1797533382779;
        Thu, 17 Dec 2026 10:49:42 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.49.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:49:42 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 26/36] media: qcom: av1e: Copy the timestamp flags to the encoded frames
Date: Fri, 18 Dec 2026 00:16:14 +0530
Message-ID: <20261217184700.2460913-27-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b242ec8 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=HZ3S_o25nkzCnX65cNYA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: UwOf43xMvQPZWOga-rAi_VjC-H9PBo5T
X-Proofpoint-GUID: UwOf43xMvQPZWOga-rAi_VjC-H9PBo5T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX2og89UKwBCCQ
 d/Ovn1G8izs7ZdxhBii8UqTXtK+KvAJ5vPMIy4+/On0opf7g3Tmo8GtFzC/wawL9nqcyL2sGF7J
 lg1P6UN6kxR8Ijx/xFOGIE6KWy/LDvTxZ6HcsUlcGTFqrnifQ8jF4PRq+nY6WqQmrClmQDd/E0O
 6m+5wMmA4CoSUg41hkFgEkCI4svIDAFKswHHuPhF4h7mcfI5uyZ0ZIAjznz8Yk4cn6hkEbYNO3e
 bvn+/mYHl2+MhoN1bE8uFX02O5cZZ+UivKejTQGiPBoKRAT7Ab6hRF4o8ug5O4qaCYcxVZAi22N
 /i51a87Eam8HSrgiQI/6PsdGXY5IpGrW2LLPtpHpIVWrMF7KuzHpqCp90qSaeN5Vh50dx4zCRFX
 wyGYOJfQY5AwvaJ+WnQIIgFWM1WVCwLqeUJWRAgQWSfbF9QANpUyllHC2jD2wL30CnUQJAFbSi6
 2YChL1FJjuVXGcOA7Gw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX/QH2FBdPQlJR
 vWYTTqpflJa6w+KZUhjPokzn1WZZ5jO7jOQHXWD9nFqQCGn0Setr18ZHRUNFVU31oBA7v/YFaCx
 ut2Xvrl8270y2pZENFUrUBPrHtTP/3Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

The firmware only returns the timestamp of a frame. Keep the timecode
and the timestamp flags of each queued OUTPUT buffer in a small ring
indexed by submission, and copy them to the CAPTURE buffer carrying the
same timestamp, as required for V4L2_BUF_FLAG_TIMESTAMP_COPY.

v4l2_m2m_buf_copy_metadata() can't be used, the firmware reorders
frames so an OUTPUT and a CAPTURE buffer are not completed as a pair.
The lookup runs in the same buf_lock section that takes the CAPTURE
buffer off the in-flight list, and a CAPTURE buffer without a match
gets its timecode cleared. Timestamps need not be unique, so a slot is
used once and the frame tag picks among equal timestamps.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_vidc.c | 61 ++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media/platform/qcom/av1e/av1e_vidc.c
index e7258c4ce05f..551cd35a989f 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
+++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c
@@ -59,6 +59,9 @@
 /* Upper bound for a user supplied CAPTURE sizeimage */
 #define AV1E_MAX_BITS_SIZE		SZ_32M
 
+/* OUTPUT buffer flags handed to the CAPTURE buffer with the same timestamp */
+#define AV1E_TS_META_FLAGS		(V4L2_BUF_FLAG_TIMECODE | V4L2_BUF_FLAG_TSTAMP_SRC_MASK)
+
 /* Frames queued to the FW per session */
 #define AV1E_MAX_INFLIGHT		8
 
@@ -76,6 +79,17 @@ struct av1e_buf {
 	u32 tag;
 };
 
+/*
+ * OUTPUT buffer metadata the FW does not carry, matched on the timestamp.
+ * @tag is the frame tag, 0 once the slot is used.
+ */
+struct av1e_ts_meta {
+	u64 ts;
+	u32 tag;
+	u32 flags;
+	struct v4l2_timecode tc;
+};
+
 /*
  * struct av1e_inst - one open file
  *
@@ -98,6 +112,8 @@ struct av1e_buf {
  * @last_pending: drain completed with no CAPTURE buffer for FLAG_LAST.
  * @closing: release in progress, no new job is started.
  *	The IRQ thread must not queue @work either.
+ * @ts_meta: flags and timecode of the last submitted OUTPUT buffers,
+ *	@ts_meta_idx is the next slot.
  */
 struct av1e_inst {
 	struct v4l2_fh fh;
@@ -141,6 +157,8 @@ struct av1e_inst {
 	bool last_pending;
 	bool error;
 	bool closing;
+	struct av1e_ts_meta ts_meta[VIDEO_MAX_FRAME];
+	u32 ts_meta_idx;
 };
 
 static struct av1e_inst *av1e_fh_to_inst(struct v4l2_fh *fh)
@@ -450,6 +468,39 @@ static u32 av1e_finish_bitstream(struct av1e_inst *inst, struct vb2_v4l2_buffer
 	return len;
 }
 
+/*
+ * The FW may reorder frames, so look the OUTPUT buffer up by its timestamp.
+ * Timestamps need not be unique: the slot with the frame tag as well wins,
+ * else the oldest unused one with the timestamp. Called with buf_lock held.
+ */
+static void av1e_copy_ts_meta(struct av1e_inst *inst, struct vb2_v4l2_buffer *vbuf, u64 ts,
+			      u32 tag)
+{
+	struct av1e_ts_meta *meta, *best = NULL;
+	u32 i;
+
+	vbuf->flags &= ~AV1E_TS_META_FLAGS;
+	memset(&vbuf->timecode, 0, sizeof(vbuf->timecode));
+
+	for (i = 0; i < ARRAY_SIZE(inst->ts_meta); i++) {
+		meta = &inst->ts_meta[i];
+		if (!meta->tag || meta->ts != ts)
+			continue;
+		if (meta->tag == tag) {
+			best = meta;
+			break;
+		}
+		if (!best || (s32)(meta->tag - best->tag) < 0)
+			best = meta;
+	}
+
+	if (best) {
+		vbuf->flags |= best->flags;
+		vbuf->timecode = best->tc;
+		best->tag = 0;
+	}
+}
+
 static void av1e_frame_done(struct av1e_session *sess,
 			    const struct av1e_hfi_cmd_encode_frame_done *done, bool error)
 {
@@ -474,6 +525,8 @@ static void av1e_frame_done(struct av1e_session *sess,
 		if (dst) {
 			list_del_init(&dst->list);
 			inst->num_dst_inflight--;
+			av1e_copy_ts_meta(inst, &dst->m2m.vb,
+					  ((u64)done->pts_hi << 32) | done->pts_lo, done->tag);
 		}
 	}
 
@@ -665,6 +718,7 @@ static void av1e_device_run(void *priv)
 	struct av1e_enc_frame frame = { };
 	struct av1e_dyn_props dyn;
 	struct av1e_buf *src, *dst;
+	struct av1e_ts_meta *meta;
 	unsigned long flags;
 	bool queue_work;
 	int ret;
@@ -701,6 +755,11 @@ static void av1e_device_run(void *priv)
 		inst->drain_left--;
 	dyn = inst->dyn;
 	memset(&inst->dyn, 0, sizeof(inst->dyn));
+	meta = &inst->ts_meta[inst->ts_meta_idx++ % ARRAY_SIZE(inst->ts_meta)];
+	meta->ts = src_vb->vb2_buf.timestamp;
+	meta->tag = src->tag;
+	meta->flags = src_vb->flags & AV1E_TS_META_FLAGS;
+	meta->tc = src_vb->timecode;
 	spin_unlock_irqrestore(&inst->buf_lock, flags);
 
 	/* Linear NV12 in one buffer: input[1] = Y, input[3] = UV, metadata 0 */
@@ -1026,6 +1085,8 @@ static int av1e_start_streaming(struct vb2_queue *q, unsigned int count)
 	inst->last_pending = false;
 	inst->tag = 0;
 	memset(&inst->dyn, 0, sizeof(inst->dyn));
+	memset(inst->ts_meta, 0, sizeof(inst->ts_meta));
+	inst->ts_meta_idx = 0;
 	spin_unlock_irqrestore(&inst->buf_lock, flags);
 
 	av1e_grab_ctrls(inst, true);
-- 
2.43.0

