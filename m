Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755391;
	b=q7y+WrXZxbWSrvD42maDFoBwVdo6wHGWFS9iLaKq/HmsGXZQ05Ga0gZVWmV4ozm84CM/
	 GNYRTE2UkXDZTBlXpjkNFe2dWVAnX37V1JS328w08g17GouIBIvQyM4+VjWw2s4I+iYJi
	 aIfmkKigfLy3aIm7a2Rwc8OgwzWtNwAwKyxKbuKtaD9uTPQ50noQ5zqypaa27VeZyhNz6
	 gkLWg6JZBYEthzSWDxYcxGbQxlI9XNEospdkyWDEj3YVTvnh3+FhxxhdQDWxxcbZ0vX7A
	 DmSSMSTLS/qfyGY+YiO7yPra9DjliVkHeAu/EblyO6nBfB23X1ZjbUZWn6C4Fc0WeOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ed+z0gJbBAAEr+uJI2F4gOggOfk0t8C1Q/1rxUTBUTA=;
	b=u0MG5RhKI6V8ST1xzxyhR+OJXIue1G9/tlNTTe7+GKiGgVUs0kPXj2ZK1b0abejRvZ2c
	 yQHYP6a/u2iJMux6oY7mb3ymMp+gOFGTleqBDBfmgwcwsa1FKK73KcYI9xVVTu2fz2MP6
	 rzSPalBDkFQv7g38NBTYJCZ1JTzoU7ZnG0MM/cBkFca6h952kTrvBQIubEuXqToXqJrBG
	 qJff0f2c0uM8RasHeFEPtKsvJSPmCVhlXtZbJT1T13HwDvjkXPqu6XGg9Ay1W3aIjA5oJ
	 xtjSJ2x4oT4o4QHSv8juNhDpnH/mNzeyJYh23ipk/5whFkv+76m+jTtwkVFSrAH9Kyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TMbdbOGR;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B31D606A334
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 18:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B31D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TMbdbOGR
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491846221ffso149572f8f.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755390; x=1797360190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ed+z0gJbBAAEr+uJI2F4gOggOfk0t8C1Q/1rxUTBUTA=;
        b=TMbdbOGRkYyI/RCkNun1xzinwxBuQow+nhxS932xrvzl6vbJ5wTa6Klb4rX3PvcITt
         V0NS9nMu1Kb6pblnkyeq6GxoZzRpTSQh0JOB42/y+WR9tXlZ/TSLefJ0i0HixQTCSIhc
         cRLqVf8N058MwKuxZ5JjoobX8HcFv58q7j5jXj2CmEd72jUt37QB5AJxqI+J9Zzp07x0
         v1T4y+mXImRKi7Cp4zrju4tCXSZiMTVspHzg9+DrrkgxFlP+OM9BU2p7+eTa9OSzhncQ
         niAAqj4a0yPZrtAE+dkHk9UbwJTb1jRJtjyQ9TvwIB2MqYoDV1GG4EvSK4jTpUudxjrS
         kVSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755390; x=1797360190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ed+z0gJbBAAEr+uJI2F4gOggOfk0t8C1Q/1rxUTBUTA=;
        b=PHGgmbkcL3XywRnylNiC1gr1skSXyRnYuKm9mJw0H4zSX4rbw/gccCA+okdQeaCvac
         uai0UpCi0p6PNwv+HGWasVeEICvKVkQKcvSU1DOkQhvbz3dsNaFbCM+qm33vG66jDErR
         rdNhVjF2KUYIx466JKXqmy+LUP2O1lMyMcAXW/KzHORjsrIyzhtcS+J9NqtQnuYEcRZq
         s3qRZi6z58YJC7WICipRn4Ps08Jt+HlyUoNTn9oR5qq1f9QbLsFxOY5tbuGgWnMAvrgp
         VbVjNVOp9ZbBnBNEAeZjE1e3uVdl0MhSNQWr/f1MROj5PtMAQnpg3FeuiHJF+7cHSWyu
         RIdQ==
X-Forwarded-Encrypted: i=1; AL+hErFPQEII8tJCYGXzDIG+cWFgJmQgQYzxJVa7ZLnMUS/LeUd3xgbb/JcZuEERN621ggBRazX3ugjxbP2Mig5/@vger.kernel.org
X-Gm-Message-State: AB4q+uHgraXq5kjnUpFNB/W9vDurPDH6dxsHlfzFtEs2/UOGjLMQhSd+
	f5H4tMSUukWnJ1P4+jxHzaHj9t0SUGaOX/BuQiMZcTU+dGIrANdo3Zln
X-Gm-Gg: AZFdTZc8iUkxnPl5EkrPEUB9V7O0cBrK2gnvV7ZqkZFe43G0ehgfN9CIlU6G1xgSuef
	xMvjkwoluSoTPhSODDiaIdL2+iz+coYJPW35LiS4uXeo9QPIGS6jDp+or8LTovr+8Un48mOImQU
	YtToHxfEouPTyc3fyDsVq6yb8MY53q1cv+mcpuSsov4wKi1mdINLQj0BTnaeuThD4MwgNzgL6sW
	ht2HhiiJa5n0WX75Zah82eMQrLW5KmdZe0VDVRnNndro5i+qDSSmtJPeu2wFXq/Xew3WEhMnDJi
	DC5FLGgdsAIGMB+g6S629XRVwRMdt0rm94Tne5teseddh18oFPAyW6HCZR1F5pBck1TqTvKdxG9
	WIetyKDrxJPT/qdZ8UXxQDnOT3INvUsDlknUMWrjJNeQ7964H+qatfGrNowKZvvrwX9SAj474Nw
	PrymFeiK8hFpOEUPNEAHveP3ROA7wrFqDlWUmLY+f+JotbNvIVTNhSMGBScbsUeWCUjzYtRVsn/
	MMkt3CXzoTkmr2l/N9mBwCiEC4I+dB5JLnrOGnMQZpafwKt+4JKyYhBoSIyEspbfkdOLb0Uinu0
	/9garYBLb+aK8uUEHoyjEsQz26xmdIaEXVHU1vVRUcW/xPhLiruCKvCrvrI1qVx/GB4huCjdvDm
	MReM3SruHIGBlmRdEH4onWFXTbfY9KIWdXNaUcxarr7wN
X-Received: by 2002:adf:e014:0:10b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4e0427bda51mr426840f8f.2.1796755389583;
        Tue, 08 Dec 2026 10:43:09 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:09 -0800 (PST)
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
Subject: [PATCH 1/7] media: iris: return pre-queued buffers as QUEUED when the instance is in error
Date: Tue,  8 Dec 2026 18:42:47 +0000
Message-ID: <20261208184253.3579777-2-ramonjesusmiranda@gmail.com>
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

iris_vb2_buf_queue() completes the buffer with VB2_BUF_STATE_ERROR when the
instance is in the error state. For buffers queued before STREAMON that
happens from vb2_start_streaming(), where a buffer may only be given back
in the QUEUED state: the buffer lands on the done list while it stays on
the queued list, start_streaming() then fails with -EBUSY and vb2 warns:

  WARNING: drivers/media/common/videobuf2/videobuf2-core.c:1821 at vb2_start_streaming

The next STREAMON repeats it with the same buffer and list debugging
reports 'list_add double add' for its done_entry. A client that keeps
retrying STREAMON on a session in error produced 43807 such warnings in
two minutes on a Surface Pro 11 (X1E80100).

Give the buffer back as QUEUED when streaming has not been started.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: 17f2a485ca67 ("media: iris: implement vb2 ops for buf_queue and firmware response")
Cc: stable@vger.kernel.org # 6.15
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_vb2.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 8faf709c26c1..f3be4cd35ad9 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -343,7 +343,13 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 exit:
 	if (ret) {
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
-		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_ERROR);
+		/*
+		 * Buffers queued before STREAMON are handed over from
+		 * vb2_start_streaming(): they have to go back in the QUEUED
+		 * state, or start_streaming() finds them on the done list.
+		 */
+		v4l2_m2m_buf_done(vbuf, vb2_start_streaming_called(vb2->vb2_queue) ?
+				  VB2_BUF_STATE_ERROR : VB2_BUF_STATE_QUEUED);
 	}
 	mutex_unlock(&inst->lock);
 }
-- 
2.43.0

