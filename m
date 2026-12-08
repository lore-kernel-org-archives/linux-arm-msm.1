Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755405;
	b=btVUKMR1xiMP1ycFkF4dNFoixuO9hiBm44g1O+W/GWNaNusFw2vY5bRHy+PzWiUk7rxX
	 9CIVf2iuawdkkGJ5aMqGrqfoGpTl2aAOJcAfDhvI+BaPy9xi1r6ru9gJK/crM9odbeLL2
	 MoQM8IXdRHqVyY8wlq4MuVqurNXaiDDd8D80NtXxLvNJKKlRRd2WuCjwjatKojCxx56lV
	 nfn5wBjodMfdNzQwh7D8IO6jis7WjOEbHLuXz6xfDhgxL8g/05I02ydiuhsq6ltZwkumO
	 xrA/zCgK4JGsm/j/SLO5KtXc8wmphsfF7Fidl2tolzfJh0fjr5KdSvWj4LH/ntusdDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t3jMDma6HE70rL7TZtH00Ye09uJ/VnyljwpebKI3Dv0=;
	b=Oaba4amvdiCMdXhh496Q7gZVEqwwMvI+Os1h7MTgw/B/0eZQFZ1NrOgMQXzzU5QkwZYi
	 ZuB86drW2r0pu39PpXTEZsAedMPZsPMgwL2PiV2t7DfY2cO8xh7sJ248osGVd6IMQMJNW
	 VsnWJx5QpfhieUhuNz/7w0Drh27KdcrJhvYw6fQhG0OgB0WXg3Wl+s2M4p7gubisVpPdy
	 wEkgNU4/XlL1sR/OTFEIuf0RoGvjB197ipybY6Gs52STY8pJXfUkJB2KrN0KVcxa7+xB4
	 ky2HpF1np+ObK0wgccRdAA//0+V4olAxMo1SKAc7CUdmGP9Ga1NoLHucTu7ADZ2jQag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfUo7VTS;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13310606A6AE
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 18:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13310606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfUo7VTS
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a32576da88so101247f8f.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755403; x=1797360203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t3jMDma6HE70rL7TZtH00Ye09uJ/VnyljwpebKI3Dv0=;
        b=vfUo7VTSeWLihGC2aKZCC0mbUUnyVU9ucn9cqXdYaexldiVFh4Mugzx8scs6oHz2bW
         lpBvukQINBE5T02n7pr4WZmxE1sUCC3csxRwIZe61k84OQSWWznMo8ati8PFPSB3Fp/q
         0SHWdr95oteUORoLzorameYZ2DgJPm1nngBwRJhbTV4Nsu3ZyCvZEZDMZduY6MDv3hMf
         zY9PnoJ39TJ424nWc+DlV8orR1J6UJ3hZy6okahKm+IMK5jKBCFc/8OmV0mKIYe3dKRZ
         qClzgg7Eey/Neh/yQCoch5AL9DcU+z4sLUhwPhA2W795O4qeF4F/Hi7hT6bkKCR1rE7U
         BOjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755403; x=1797360203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t3jMDma6HE70rL7TZtH00Ye09uJ/VnyljwpebKI3Dv0=;
        b=07uYuPhwnSv9sNfpJpw8zKX/zcpA6jxPLy7QnZ71B//+HF7hp+kT3nUUsgmMLf/w9I
         Jz4Yon6iNBAypIbmi9pr26VskZbJLmJ5wGOjVBoiR9PxnMFYYnHJ9POHSMLcyqd310VR
         Yejmx3iVUdgFOlnJF1LfPFzeKAtGeqYjehlTY6E/6AbH1clgDGJpwpUx0kNY34xx/09D
         j0w1Fg0AQlgjAIiLroxo8PewI/2PGqOV0N4yaVF3dcyagtMliATcvo9GhMpdRPiZIKZg
         bYhOQHcHVgL2Nd+3gfuyvf7+QnjAlJrY0TNTfcvvgIc0nwuVHs+xdgTiaceWkPNQSUtZ
         VgBg==
X-Forwarded-Encrypted: i=1; AL+hErF2CLvb7E4l1UquiF7RN9zN6BMVC6jbVA3BbH3CznvULa8MoePpdaMimY4dHcQfmbGiSo1zbOMmk20fb5ct@vger.kernel.org
X-Gm-Message-State: AB4q+uF8ZbKvIDMSpZPjiF4UiZ9fe8aNEDrSoSApR3GQSWXyCOxXMUEi
	Y7HtjHxsD3CHD2P4a1cOhoG6W90D4I3cxafim2Cw4XfrAoUH8Mfp1PJm
X-Gm-Gg: AZFdTZecZ87EUBqUmKFLsDsAETPYPFkOKoH71ryWJ1iCZLZ+wJs55MWZTzSKKwvtTR3
	YRTsT8yc5v/ELkMiX6y6SomNoDmTevq5iDqV+OwhTLMU3HNiodENwklk7OtGwxf/+JXBpEEBkiT
	JfRKMvuEOMsycCce+ka2m4KfogGmWlHYff1BMo8rmQg5XHIaYik6R2NHsTRRUpzhe0nTPY8uvTq
	VlaA8wHjXUjz320sh+H8EH8zbSjuQruK77KfyPA6DjZcRM0ntRDvyTq/ZoczZDbiI2KsTeXXP2t
	mIHJUSNUECmVTDoZNFW6jTY4ZjjpaLBb37VWzxZwuLXmyu0RGpLZbBP94FNkYLUHUoe7AiKRUjc
	sK6GWEWwLnyyRViB0ocTm/k/4ijnTFubZtLmwEKwTB5p5b6s7SoTv3maraDDmb2pW3rn8I2oiSW
	ZtOza2iWlvoZ1p6J95z1JdgpXHG/fECcJuCLNJZDlBeqaFUHuBaN+qe/dQUrfqK1iTJCe1JAgvj
	XbhNpVGL6MDCB6K6oSkCcqfhAHuqhiLfgKGDG56PV0fbOIjCcR3ENq0lMB/ix0RU5iokXKQHi0c
	yPUP33maHb+D8dufuUZcO54lIzlVfWgWgn3cErtlJjm1noRmKJe+anhE19qmrd27vfKKrFm6xeJ
	W6FgGtz7mS6EbFqL6DYgVBnq/+gad+cBPhOud/GsRFwE=
X-Received: by 2002:a05:6000:29c8:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4e03fc98d29mr473129f8f.6.1796755403539;
        Tue, 08 Dec 2026 10:43:23 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:23 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 6/7] media: iris: abort a pending source change or drain when OUTPUT is restarted
Date: Tue,  8 Dec 2026 18:42:52 +0000
Message-ID: <20261208184253.3579777-7-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
References: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Restarting the OUTPUT queue starts a seek. The decoder interface says it
aborts a source change sequence and finishes or aborts a drain, and that
decoding then resumes without V4L2_DEC_CMD_START.

iris keeps DRC/DRC_LAST or DRAIN/DRAIN_LAST across STREAMOFF/STREAMON of
OUTPUT, and iris_process_streamon_input() pauses the input port again
because of them. The CAPTURE queue also keeps last_buffer_dequeued, so
VIDIOC_DQBUF keeps returning -EPIPE. A client that follows the
specification waits forever. With DRC still set, the source change that
the firmware reports for the new position is rejected by
iris_inst_sub_state_change_drc() and no event is queued for it. Seen
with FFmpeg's v4l2m2m decoder in mpv and Firefox: H.264 stopped after a
few consecutive seeks (9 of 40), HEVC as well.

On STREAMON(OUTPUT), clear a pending DRC or DRAIN sequence. If the
firmware paused the CAPTURE port at the LAST buffer, resume it the same
way V4L2_DEC_CMD_START does. Clear last_buffer_dequeued on the CAPTURE
queue and the mem2mem stopped state; without the latter, a later drain
never queues V4L2_EVENT_EOS again, because iris only queues it when
v4l2_m2m_has_stopped() is false and nothing clears it.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: c1f8b2cc72ec ("media: iris: handle streamoff/on from client in dynamic resolution change")
Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org # 6.18
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 .../media/platform/qcom/iris/iris_common.c    | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_common.c b/drivers/media/platform/qcom/iris/iris_common.c
index 62842c3ac220..c6b6aa20a3e4 100644
--- a/drivers/media/platform/qcom/iris/iris_common.c
+++ b/drivers/media/platform/qcom/iris/iris_common.c
@@ -46,6 +46,53 @@ void iris_set_ts_metadata(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
 	inst->tss[inst->metadata_idx].ts_ns = vb->timestamp;
 }
 
+/*
+ * Restarting the OUTPUT queue starts a seek: it aborts a source change or a
+ * drain sequence that is still pending, and decoding resumes without
+ * V4L2_DEC_CMD_START (dev-decoder.rst, Drain and Dynamic Resolution Change).
+ * Resume the CAPTURE port if the firmware paused it at the LAST buffer, and
+ * let the CAPTURE queue be dequeued again.
+ */
+static int iris_abort_drc_and_drain(struct iris_inst *inst)
+{
+	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
+	struct vb2_queue *dst_vq = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
+	enum iris_inst_sub_state clear_sub_state = 0;
+	int ret = 0;
+
+	if (inst->sub_state & IRIS_INST_SUB_DRC)
+		clear_sub_state |= IRIS_INST_SUB_DRC | IRIS_INST_SUB_DRC_LAST;
+	if (inst->sub_state & IRIS_INST_SUB_DRAIN)
+		clear_sub_state |= IRIS_INST_SUB_DRAIN | IRIS_INST_SUB_DRAIN_LAST;
+
+	if (!clear_sub_state)
+		return 0;
+
+	/*
+	 * The firmware pauses the CAPTURE port at the LAST buffer of the
+	 * sequence. Resume it only in that case and only while CAPTURE is
+	 * streaming: a stopped CAPTURE port is restarted by STREAMON(CAPTURE).
+	 */
+	if (inst->sub_state & IRIS_INST_SUB_OUTPUT_PAUSE &&
+	    inst->sub_state & (IRIS_INST_SUB_DRC_LAST | IRIS_INST_SUB_DRAIN_LAST) &&
+	    vb2_is_streaming(dst_vq)) {
+		if (inst->sub_state & IRIS_INST_SUB_DRC_LAST)
+			ret = hfi_ops->session_resume_drc(inst,
+							  V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+		else if (hfi_ops->session_resume_drain)
+			ret = hfi_ops->session_resume_drain(inst,
+							    V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+		if (ret)
+			return ret;
+		clear_sub_state |= IRIS_INST_SUB_OUTPUT_PAUSE;
+	}
+
+	vb2_clear_last_buffer_dequeued(dst_vq);
+	v4l2_m2m_clear_state(inst->m2m_ctx);
+
+	return iris_inst_change_sub_state(inst, clear_sub_state, 0);
+}
+
 int iris_process_streamon_input(struct iris_inst *inst)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
@@ -64,6 +111,12 @@ int iris_process_streamon_input(struct iris_inst *inst)
 			return ret;
 	}
 
+	if (inst->domain == DECODER) {
+		ret = iris_abort_drc_and_drain(inst);
+		if (ret)
+			return ret;
+	}
+
 	if (inst->domain == DECODER &&
 	    (inst->sub_state & IRIS_INST_SUB_DRC ||
 	     inst->sub_state & IRIS_INST_SUB_DRAIN ||
-- 
2.43.0

