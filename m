Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755401;
	b=pk94xH4DbOOeIGjsZBVll5o0O6rZZZe+//CE9O6jh72B2hM8LEuPl+5iKeCl+UK2UUSH
	 sIXFZu7vKCwx1Yta3qZYdMa9Q8TQWhnDgnEbEUWf+B+ieV/1ftyB1/WV0u3EBTirn/nwC
	 PMnqjU9c96HKcAYlRWOsU8cKQs88mQlz67VRy/h6T7jVoAX3DdDf78g7YvmS2y2Yramps
	 ywwD/GAz21DrRBbNi0nf0v0ZGb2BiQRmM0kF7H94VpR8IgaLGNm6ho9snfJ52khmi5mbZ
	 qcZxxXp2Mr/Kt4Lpnp12RmOF9fZuSRk2aWxtfPNF7532SQpofGDJJw6rWCcV5Qx4ePA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xFivo8bV2xK5TT9fg/jKnjCiLFguzq0lminCG0Dbm9w=;
	b=tYGOI4aixkoZLErprPhTuvANCaKapA1xl3Fj4SwUOPSFFGtDVk51ahI+iqSKydWl0e5m
	 I9Es9rTOeSK2NxLkwP+JaxyL9D9xCLsBK4XC4OpAO8FwT3vWya+f88c5TCD+rt7H++H+3
	 Y/zi3/c8HhjR9TThvI4EHtOknHLUZsDefP1OsrmUZ73DbTQ/VzH3+nJucPHjq8oZEKiRb
	 ToWMdmADN1Y2juTsEfswiVi8232uschpdyOXfB/gJBMRdyIcHL+l6/bDxBSXWtiS7paYq
	 gMRw5/YwA+JdOnQ/TchKLeo+UeBBxZy2fqdhveEfzpG44o+a/qKJvRMY6wm+0DfUhgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ffn58TcM;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64CA9606A6BF
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 18:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64CA9606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ffn58TcM
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so501595e9.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755399; x=1797360199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xFivo8bV2xK5TT9fg/jKnjCiLFguzq0lminCG0Dbm9w=;
        b=ffn58TcMRMnsiYX4iLW1UV7vLxk5ekmI/KQ2gmg7q0+W9zI6+vVzPNx5GeXmbU4ZUV
         SxsMsvyqXui0Zwqim8LYT5o6lzfh3pf3fjg9JPTsCoi5OO5KQ+Ao/QgKWIr8ayXWCEdn
         PVNqnY/UkHiJGwYhMmVRWYVy4EDDsO4DOu4cUqbnNdNZI22MAbyrsrfS6CbZxT/FJh+h
         TB/YM/MfPnneC5jaIaIW65GkuCkGIJpG6llS7wqUhv7qCCRSVjQZnDNK3poUSsPcqG7V
         1BOMKIODobhau+pV9flSnkmB6szvhh/TMnVM5No4re4/FVAnj/RMLTApBz5i36jcdU6f
         sjQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755399; x=1797360199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xFivo8bV2xK5TT9fg/jKnjCiLFguzq0lminCG0Dbm9w=;
        b=RJ8d3qlzG+p8QNQzaQSmlYLJ6Ga7HK71yW4JgAqJLxZX/NPjz6ZLh5C7tdhRXRtxeV
         gVQIOioVjTwmB9IWpyf7nWuTccxYwew99N0uqgnFC3eRlIc0AdQs7Iu2VDz2l6f8jOUR
         4diPDu7ePczrcsnpp2GRM8wpooxX/RehGtXIMPoZpEBwGD3PhR00+8LZ9eIFD1C5rgaw
         dHF675wFgS3TuU9gMXS8rihwJMk28LeOicJ/FKCvVUJcSvGxWUi1AhPXnSAPrD7m7YgB
         Uh2ZYWFmh30Kzd4HfPc90JmYKfY9Vo2Ol4a8gN/rcIzVdFsQIVgxDUBMMXHYVZaUei4R
         tpWA==
X-Forwarded-Encrypted: i=1; AL+hErEqXrQ+TKtmKdHjMAfa3y98cFQ0bhsOxY6j4va2r/vXFpeu2Yo6LyaNTGeeuW5AzcD57k4JWe5LJLAp5VaN@vger.kernel.org
X-Gm-Message-State: APuU4Z/tbKrxa04kZlp3rVRjx6ywFUJjWW/iiQwztZZ1rE4t34LT/qxq
	WuPESMnzocOdf8jkrE1Qlh4OOL+M2epFkel8iY/UAY9NJya7A84Vz+PW
X-Gm-Gg: AZFdTZeAIBhzCxfNbt48Viu36zx0wtyU8OxpH9SItvKwrFZ7iLCcmKqq9WqGVQy/X/L
	wygHg5ADL9yPgaS8Lc55Nd/VzB5JSwOqGJgInS60b8kydY7ht8Ykz5v4VfMKwQx/R1B8+GUaiKy
	Vt+f4ssVkYkNCHdTmM7kzHArUMiUImYmwoa/nkmtdteqT3eKhqkDEHF31LSHhXT7OsL0FiigFmX
	Cr8tW/ZAtQ9/0V4Fo74yfl2ORTPdosGYNBiDp6Kz9P+Z9SdnvWYEx/VP0/mOyW4hDXEPiMTt+x9
	DWlHH/2hzAvR40ZL2am5AUdU+wWdzgEAwIxMIY25ggYBsSwlEhT/AJAMRULdziz8e78VIHaZr8j
	S4dJMPgypYCcF0g8J6Dfm59eyyZzVy2KEP//q2PRnTosxqNiTX8oqI9yiJLEcOK33sfysekXz9a
	/fyxjjHEG00PMegQUPcG9xfTRaRViFS1Ws4BjDFltBl+d7zP3GnbwzpYic1gp9FkItcyM4nBvOF
	R1ZKi+CXb1MvD3lWOfBq2iQ0GLCZV6r1fep2wBgPyYACmv2KrojwtrQlvKOdJ5Rjv0aFb4Y7bDP
	4DgRHw5wiQwayoime5HI7Uj4+QeEeZOc4SxxdPUrVxHFmiJVP+HQaGZzsSKn1w7pn8iIRaJbh4m
	QA+U822zbV8P65uq62smCaISOIvoOH4N/gI24kMU04Ss=
X-Received: by 2002:a05:600c:4fd4:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bc0ed3a664mr5054235e9.11.1796755398740;
        Tue, 08 Dec 2026 10:43:18 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:18 -0800 (PST)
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
Subject: [PATCH 5/7] media: iris: complete a source change when CAPTURE is restarted without LAST
Date: Tue,  8 Dec 2026 18:42:51 +0000
Message-ID: <20261208184253.3579777-6-ramonjesusmiranda@gmail.com>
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

The decoder interface allows the client to resume after a source change
either with V4L2_DEC_CMD_START or with VIDIOC_STREAMOFF/VIDIOC_STREAMON on
the CAPTURE queue. iris_process_streamon_output() only completes the
sequence when the firmware has already sent PSC_LAST (DRC and DRC_LAST
both set). If CAPTURE is restarted before that, DRC is left set, the
input port is not resumed, and iris_inst_sub_state_change_drc() rejects
the next source change with -EINVAL, so its event is never queued.

This is not only a race: on X1E80100 (Surface Pro 11) the firmware does
not send PSC_LAST at all for the source change that follows a seek in
VP9 or AV1 streams (traced with kprobes on
iris_hfi_gen2_handle_output_buffer: H.264 returns an empty CAPTURE buffer
with HFI_BUF_FW_FLAG_PSC_LAST right after the source change, VP9 returns
nothing while 16-19 CAPTURE buffers are queued to the firmware), so a
client can only resume by restarting CAPTURE.

Treat a pending source change as active on STREAMON(CAPTURE) whether or
not the LAST flag arrived.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: c1f8b2cc72ec ("media: iris: handle streamoff/on from client in dynamic resolution change")
Cc: stable@vger.kernel.org # 6.18
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_common.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_common.c b/drivers/media/platform/qcom/iris/iris_common.c
index 2ff15edeac28..62842c3ac220 100644
--- a/drivers/media/platform/qcom/iris/iris_common.c
+++ b/drivers/media/platform/qcom/iris/iris_common.c
@@ -102,8 +102,18 @@ int iris_process_streamon_output(struct iris_inst *inst)
 	drain_active = inst->sub_state & IRIS_INST_SUB_DRAIN &&
 		inst->sub_state & IRIS_INST_SUB_DRAIN_LAST;
 
+	/*
+	 * A source change may also be completed by restarting the CAPTURE
+	 * queue without waiting for the buffer marked LAST (dev-decoder.rst,
+	 * Dynamic Resolution Change). The firmware does not always send
+	 * PSC_LAST (VP9 and AV1 after a seek do not), so do not require
+	 * DRC_LAST while OUTPUT is streaming: otherwise DRC stays set and the
+	 * next source change event is dropped. With OUTPUT stopped, the
+	 * sequence is aborted when OUTPUT is restarted.
+	 */
 	drc_active = inst->sub_state & IRIS_INST_SUB_DRC &&
-		inst->sub_state & IRIS_INST_SUB_DRC_LAST;
+		(inst->sub_state & IRIS_INST_SUB_DRC_LAST ||
+		 inst->state == IRIS_INST_INPUT_STREAMING);
 
 	if (drc_active)
 		clear_sub_state = IRIS_INST_SUB_DRC | IRIS_INST_SUB_DRC_LAST;
-- 
2.43.0

