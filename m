Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755408;
	b=FAzk2c+7NjW8weU0jiLTZOGUVDyROr7EkiP3WFh1hczLKaa5bVcWyf+KBzsAvaEZYZ3u
	 eZTN6Wa4Fwaq3n0YPbEklQMjBS8Ghgou8tQpZBz+skirSRvsDYNavSVEdlm84q1Ixxws1
	 ZWBfOkjLdq8i+2IODtlkFpNKpeDvGDIYlQk2SfXecz9yI9uUoH4u66ZcukLHOb2QJ0WFI
	 wIBpphv0ujnYq6nf1VQKxTIfMpnlp0Az/92GrL2eDUeIPx7LSY/byvvIiAWGpRWYzrnxE
	 7dKfL/37kuUGun4xB6D0tSagXXzuKDEjXtIqDy7lNQ/QyKEru5iqfz9bm6r6xQY2+ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pSo0c2qbG8JS7Yon53gmgfvmk7azsavSl672srHsIr0=;
	b=koMpqJgfQSqhlqgKB+CoYQiOsYpd4NK2ju9mCgrErOOYikybtm2VQOlMmQbYL1+7NQ9S
	 dl/01/Y/kXUOklVTZwsNrRctMOlirRhbD15FDlexb1gym+xrEX6ucCl0s1GaqPViyR/db
	 pBEmSgQdfzM+4o7AnFHYKE7qBuE4gsH9B73WpEQ5BPKddRBx33kvozMt5gZFYNODx30XK
	 hp3xgv/S2aU07MsEeApgzmDVab2PbUzmVo8xr7k4m79B7b7nx+neT25dm3fNpocpewRDP
	 dcQ9fK24EmQZrd+6/q+u3wPUk7xTx1r8clT74Vt1YBW96waKrvRQIDmZTzX9CR3ciog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVG+a8qb;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E68660A2621
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 18:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E68660A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVG+a8qb
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso435615e9.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755406; x=1797360206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pSo0c2qbG8JS7Yon53gmgfvmk7azsavSl672srHsIr0=;
        b=SVG+a8qbaWXxQVGw0uHy8Uvud/6y3goKkarPFxWshIyHXONO3bNmjO+msnrlWNEPpf
         vxtQfczSYT6Pxv77cqWPF9C8s0JBEF0Kr2u2MUkhiI+mWXfD1LLtC1F9P1vQ7jUXu+wq
         d3ubGkCEOO1B5maAS+FHQtTTQW4WT+P60hKfKKdZoadgJiBb8RYGkRdGw22du3TA6Rrz
         D/gSDB/CmAJp0cTHluEHvWv6dYm/wi24MvVwhD41cy2jefN+jHtZfLxIX0DCEF7Pc4dz
         yc+m9u8x8JG7WjC383L8Y3eUX+Wkyvtqx1OyGNj9muSeqpzwXAPLdxqSpwrkjT9EbMM8
         PLZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755406; x=1797360206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pSo0c2qbG8JS7Yon53gmgfvmk7azsavSl672srHsIr0=;
        b=TlAtlJUIsAAjkAjiaq/+iZdU6+spMNCrtiZpRh7uqgemslJuCyrGwO2RgzdmXE2wjg
         gZgldvFIrD9qjlva7iGm//PohaPvyBKiXKrpfe4qNTtytTotOINthT6j+SXwRzxkncxF
         Cuyz474wWyt4Wi8K5fw2FjWLxazNiqkbLqtpU+uNYnesDtDzAVhdrqWGQRonuxTLSh6c
         aneKHI0siJk/s2pTF1hGnJp0oP5UVYk2278LFOzTdrMuqk4O54H1FTFJNgXUMnga+npz
         62wiv54H0WpndwstIZgSoA/u8wnVv+LI/zXjT4Fv4HwTE0PxDiJiBeU7q+lWn9ZRSXp1
         k7hA==
X-Forwarded-Encrypted: i=1; AL+hErES96GOF2LsovXVXx0CIArJkPegZWCrgE9Fsf9g1G+kb+59zpf8RfnT+5CUcyCN9aJkbtIC0SHffn46dEg/@vger.kernel.org
X-Gm-Message-State: APuU4Z8B4Vc5SU9nDFAJ6skLSPCcdbmRKYTgAQESzzKIxWxvrFo5NyhL
	wrq1YyAhfoh7L2RE9drPI5OSHSEdBn+0WTCPjyx7YnlkM4zK1f+qs8kJ
X-Gm-Gg: AZFdTZcmfohgu8Awtv6WCAzLc2KK5o5RBxG3JUcWAX/K7i5VGJ2LAW7PbGpR1nBAaTT
	OjeGL/Jjk6a6PJ7KovpmsNraeaGw/Fw8bG0OKpTCsUZSW2VTYSbrgn0jtm6dtKTKHJlDzJKBuE9
	6onZ5B2BDaKS3lHgYximSK+pyI320Jutf+VgPlWT4zYwBNVK7NfnvjCjZ2tVumi0n7avVnG9F1h
	ii0MMMR0aPp69R0ciNct+oqROPDCuUa/qc/XABnRo+8/kx3W10MbfefDcH68KjUbzAi8L1QEc0o
	O915OHmCI+R4Bn1DSMWjpPZwl7H6Z/yLWitpviOp0vthngZd0wTlRuNgm7svTbau5sVkR+tJoCu
	0PblHW5113q7pMNl9l6vDrtGgzPa09onas3x/nk521g1WOShzwCkSk0bwHiztEv4gYc/GxnkC7c
	TcvObSh6tMaEVsQTBKL3HOF/c3L+y+KWAFL+n+dw2OlR/wFkDT7igBQ1uyRUmekkALTJqvJ658S
	+9dymRIR9KuG1tc9M4QCWdwdj+B5T0e5hGFKSdGnYXaRBKjTM0xD8S2jQXqNjzh6/0Ud900Lxfr
	XxewcJOY7A8eRyKZOt5cpRDIdCimd/xUB5n8KJ26VYMZ1pLWU9vBP8fPvF9ixOWZX7MHfWdhP+d
	lF+SQ2NJAZmMzkg8mSQE/MGvBkKWKNK/I5GbTdOc4Hlk=
X-Received: by 2002:a05:600c:674d:b0:4bc:4a5:e2de with SMTP id 5b1f17b1804b1-4bc0ecc4345mr4945185e9.1.1796755406058;
        Tue, 08 Dec 2026 10:43:26 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:25 -0800 (PST)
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
Subject: [PATCH 7/7] media: iris: do not lose a CAPTURE buffer that carries a stale LAST flag
Date: Tue,  8 Dec 2026 18:42:53 +0000
Message-ID: <20261208184253.3579777-8-ramonjesusmiranda@gmail.com>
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

iris_hfi_gen2_handle_output_buffer() returns early when the firmware
marks a buffer with HFI_BUF_FW_FLAG_LAST or HFI_BUF_FW_FLAG_PSC_LAST and
the instance is not in the matching drain or source change state. That
happens when the sequence was aborted by restarting OUTPUT, or when a
second flag arrives. The buffer is then never marked as dequeued, and
userspace never gets it back.

Drop the flag that does not match the state and return the buffer
normally. A buffer left empty this way is flagged with
V4L2_BUF_FLAG_ERROR, like other empty buffers. Keep the flag when the
same LAST was already announced by a session info packet.

The session info packets HFI_INFO_HFI_FLAG_DRAIN_LAST and
HFI_INFO_HFI_FLAG_PSC_LAST have the same problem: a stale one makes
iris_hfi_gen2_handle_session_info() return -EINVAL, and the instance is
moved to IRIS_INST_ERROR. Log it and ignore it instead.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org # 6.17
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 .../qcom/iris/iris_hfi_gen2_response.c        | 39 ++++++++++++-------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 0c4ee6361e40..d37e942b5dcc 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -215,11 +215,15 @@ static int iris_hfi_gen2_handle_session_info(struct iris_inst *inst,
 		break;
 	case HFI_INFO_HFI_FLAG_DRAIN_LAST:
 		info = "drain last flag";
-		ret = iris_inst_sub_state_change_drain_last(inst);
+		/* stale after an aborted drain: not an error of the session */
+		if (iris_inst_sub_state_change_drain_last(inst))
+			info = "stale drain last flag (dropped)";
 		break;
 	case HFI_INFO_HFI_FLAG_PSC_LAST:
 		info = "drc last flag";
-		ret = iris_inst_sub_state_change_drc_last(inst);
+		/* stale after an aborted source change: not an error */
+		if (iris_inst_sub_state_change_drc_last(inst))
+			info = "stale drc last flag (dropped)";
 		break;
 	default:
 		info = "unknown";
@@ -350,20 +354,29 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 {
 	struct v4l2_m2m_ctx *m2m_ctx = inst->m2m_ctx;
 	struct v4l2_m2m_buffer *m2m_buffer, *n;
+	u32 hfi_flags = hfi_buffer->flags;
 	struct iris_buffer *buf;
 	bool found = false;
-	int ret;
 
-	if (hfi_buffer->flags & HFI_BUF_FW_FLAG_LAST) {
-		ret = iris_inst_sub_state_change_drain_last(inst);
-		if (ret)
-			return ret;
+	/*
+	 * A LAST flag that no longer matches the state (the drain or source
+	 * change was aborted by restarting OUTPUT) is dropped, but the buffer
+	 * is still returned: bailing out here would leave it queued forever.
+	 * A flag for a LAST already announced by a session info packet is
+	 * kept.
+	 */
+	if (hfi_flags & HFI_BUF_FW_FLAG_LAST &&
+	    !(inst->sub_state & IRIS_INST_SUB_DRAIN_LAST) &&
+	    iris_inst_sub_state_change_drain_last(inst)) {
+		dev_dbg(inst->core->dev, "stale drain last flag dropped\n");
+		hfi_flags &= ~HFI_BUF_FW_FLAG_LAST;
 	}
 
-	if (hfi_buffer->flags & HFI_BUF_FW_FLAG_PSC_LAST) {
-		ret = iris_inst_sub_state_change_drc_last(inst);
-		if (ret)
-			return ret;
+	if (hfi_flags & HFI_BUF_FW_FLAG_PSC_LAST &&
+	    !(inst->sub_state & IRIS_INST_SUB_DRC_LAST) &&
+	    iris_inst_sub_state_change_drc_last(inst)) {
+		dev_dbg(inst->core->dev, "stale drc last flag dropped\n");
+		hfi_flags &= ~HFI_BUF_FW_FLAG_PSC_LAST;
 	}
 
 	v4l2_m2m_for_each_dst_buf_safe(m2m_ctx, m2m_buffer, n) {
@@ -388,10 +401,10 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 	buf->attr &= ~BUF_ATTR_QUEUED;
 	buf->attr |= BUF_ATTR_DEQUEUED;
 
-	buf->flags = iris_hfi_gen2_get_driver_buffer_flags(inst, hfi_buffer->flags);
+	buf->flags = iris_hfi_gen2_get_driver_buffer_flags(inst, hfi_flags);
 
 	if (!buf->data_size && inst->state == IRIS_INST_STREAMING &&
-	    !(hfi_buffer->flags & HFI_BUF_FW_FLAG_LAST)) {
+	    !(hfi_flags & HFI_BUF_FW_FLAG_LAST)) {
 		buf->flags |= V4L2_BUF_FLAG_ERROR;
 	}
 
-- 
2.43.0

