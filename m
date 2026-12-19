Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687731;
	b=5JM+63Cg75BVijR3gL797adjEVBZE7RpQxSsqtgeYx/9KfDAc/LqNx9opMBs00p1nlt1
	 QhRFwvXzppw9KKbOFdo3QG7SwfXZereHixKkqh14WLnhNrT/uY0YwPWcorYYE91XS3v3V
	 P+SJU21AQahFmJtQwiIp47pTQUTudLURBg9Mk8VQKJdQ6qRgzWUSZGJODC8zplb4j4tky
	 uZ6+pKYgh1GI7LNVdVmbPpE5WySH961lHmXlkyEq0jqQPeFDh4gNm6wwgI+1CprZd3dvs
	 itLflnlaiajKtm1ptvdvvTPHun7Jpka7sBH4pmTPxp17rXv9hdO6LUMSWcS11aTKEBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:To:Cc:Reply-To:Message-ID;
	bh=6opxBR2+iNlliP1AenoFRlHsmnE/F3iwzPwRwzw1ajo=;
	b=m8hHiypRBBY2wpyDV3/LL6mdGyyLyD6T3o+qF3rSbV5YNrF9ntwpa8btlrznI+nqBSZs
	 3EARVXNU0JlPoWuBgHjpO1ZgZj+Yvilwcvy0Mxs9bTWzdNdEmW6qUwxdBVfJ10fwb7ENg
	 8qs2Y7wiznFY61rD1Un7n+WSRl5xcAfdNhZewulstfDo6GT+E4fS21cJP4bWHcgM9mPrX
	 Btr0onlXSz7eJ0LluCiPsRJmjvAXlbCTusQpiaTpntTHc9rGIHpLfuLAT4k4gNCngoXu8
	 uMaQfhi6y0TZwrrgBrxd0N7ajnBdyV7G5bTIrIUqqjUYjbD3fmiudAUcP6JgepxPmcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6BcTeIi;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B410606A336
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 13:42:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B410606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6BcTeIi
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f14dd53363so12591975ad.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 05:42:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687730; x=1798292530; darn=vger.kernel.org;
        h=message-id:reply-to:cc:to:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6opxBR2+iNlliP1AenoFRlHsmnE/F3iwzPwRwzw1ajo=;
        b=g6BcTeIioY4ivOUqJJTum3e9/dNbiwr8zF767X8YbKTQtXqPkBkxrfityXF28utTr1
         XrLuGfrrwL8Cwis3gf4LeRJU+3zon667BuNH9D3FMBhpBKLkCJv3lLqwx697smfZTGrZ
         AAEZW5ZZk29cIEQ23UsWvydsleUAtqMKoLpk/al7+P8nfzzQbFRPMKif85PmcyYGY+yr
         J5FeIoo4dEcHky0ADB8P9xPFBr3kGczE/4yxnHCEmgS45tLigQxe0JuXbvZhOCbka673
         ptnip/6kNTthLlJhJpQ88vHDfBMHVO4LAXJsonQI32GTe1FRO9o3G7kOuf5WyvDTHR6P
         d3zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687730; x=1798292530;
        h=message-id:reply-to:cc:to:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6opxBR2+iNlliP1AenoFRlHsmnE/F3iwzPwRwzw1ajo=;
        b=2fzqEYQ6/7zYrHs3QNpUCAbG4iQlCcdxhB9nJUODunwM2skVlSBd1gHMXnF3VlOJuQ
         /eQDP4ju66g8M/E4vw+RP+8C28wj+LFOt14E/fKUA0Se+Cdp/WgPsoJeYknGlp2vmlvJ
         3fQslOT9ULAd11/l3XVaPFCcWAC18TgkmjvHB0CgaVYeZOHsKSd1f0fXpF+ZTWPxcFUJ
         2G3sI/geacchefvoVPrS3wrDEJJ2LuXpUxQFxEMtLmrJKCOTDvNKyqHHQZRhr/FEM0WI
         PYurKPq/gf3NSbn2eeTowaC6m1I4W/ijY+yhvvzlYDKz//+ITUJdR0ryXJszaE+9Et2O
         RoxQ==
X-Forwarded-Encrypted: i=1; AL+hErEL281pDLsURr/b5EbKxHRFbe/Sdd15huxfX0MaDb5YOMiOu9DegdGvI94LfKDSu18/HlI2NE7kgi3aDalz@vger.kernel.org
X-Gm-Message-State: AB4q+uE0FXVRdE/AVWif7Z5hWPv6pd0QSQzqR9DpLUSZOi2VTPLbNZsu
	48QupwjLaBXY5eBNS+61mQDqpStUKwiJzpRwAGbmU0nzAI1eVbifQ6n/
X-Gm-Gg: AZFdTZdAYWqGqdnT00jMxeQ5VMjRSpbVPon/0HBhaChB7sE1MhHB17UHgzaVW/HEZAe
	u52ctJxYL9wWB6lCfro2dYzRsp8evw2vtk52FlCO0osdWwEvZAVcOW4gzYiWogxs+H3PBklxUd9
	qe9gSYLeLwB9M8ZGSLxIXnKg8Xct3tqCQlhoHNhAjk9Bbz4c3Ax9vgxFnZmDIPw8YiS2Na7XUbr
	503HI5sDKShfEDMMunnAjSq3C5HtxWhx7TyCYTyLIem1mSHihaZezsNmhax4y4beQu7LHjjEnLZ
	oxqEKprko495An+0Dc47vrP1CCuXo8tt+ipEjLKNvaUWdf0fsMP4kySgoyaMAtH72C3ejcyBX8M
	xqYRgf+58S6XWb+AibwoDWa4hiDb6j5w+aJTmvbFeEdLtbhs/x+u3de0eOuVQltcFAfC5F7IOuK
	hp2yx9fUgxw/zVH7DVjYI2TZALtd8YoLvO36yiXm/i2mY0s4+Qb8iB2Ih0FE2QXVDMUBGbaD2et
	otNz21wFddt+Fz8SOsOMdSph+8wKAjFm3CVsJJt3nc6ka/UbVAQ0vW25i1w1lNoRflJZtYcQg+j
	B8Ua1HJytzePSfH68BDyR97NeJ3yE4WE
X-Received: by 2002:a17:903:22ca:b0:2ed:4c7a:31e4 with SMTP id d9443c01a7336-2f58cb3219fmr16079965ad.1.1797687729777;
        Sat, 19 Dec 2026 05:42:09 -0800 (PST)
Received: from [10.31.1.2] ([2408:824e:4509:a8f0::34e])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50f4acsm12069975ad.44.2026.12.19.05.42.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:42:09 -0800 (PST)
From: Alex Ray <rayalexs@gmail.com>
Date: Sat, 19 Dec 2026 21:39:28 +0800
Subject: [PATCH] media: iris: fix runtime-PM deadlock and unbalanced PM
 references
To: mchehab@kernel.org, vikash.garodia@oss.qualcomm.com, dikshita.agarwal@oss.qualcomm.com, abhinav.kumar@linux.dev, bod@kernel.org
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
Reply-To: Alex Ray <knightac@live.com>
Message-ID: <3e55fbec-e620-419b-9c92-5589a680b98a@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

iris_vb2_buf_queue() and the HFI command path can call
pm_runtime_resume_and_get() while holding inst->lock or core->lock.
The runtime-suspend path in turn waits for the HFI IRQ thread, which
needs inst->lock to dispatch responses. When system suspend races with
an active decode session, resume waits for suspend to finish and
suspend waits for the lock held by the resuming thread, producing
hung task warnings and a wedged video device.

Resume the device before taking inst->lock in the vb2 buffer queue
path and drop the runtime-PM reference after releasing the lock.

In iris_hfi_queue_cmd_write(), a failed pm_runtime_resume_and_get()
jumps to the exit path which calls pm_runtime_put_sync(), dropping a
reference that was never acquired. Return the error directly instead.
Use pm_runtime_put_autosuspend() on the write error path so a failed
command does not force a synchronous power-down.

Tested on a Lenovo TB710FU (SM8650): repeated suspend/resume cycles
with active VAAPI decode no longer produce hung tasks.

Fixes: bb8a95aa038e ("media: iris: implement power management")
Cc: stable@vger.kernel.org
Signed-off-by: Alex Ray <rayalexs@gmail.com>
---

Note: this patch was developed with the assistance of an AI coding
agent (root-cause analysis and patch preparation) under my direction.
I reviewed the code, cross-built it and verified the fix on my own
Lenovo TB710FU (SM8650) hardware as described above.
 drivers/media/platform/qcom/iris/iris_hfi_queue.c |  8 ++------
 drivers/media/platform/qcom/iris/iris_vb2.c       | 10 ++++++++++
 2 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_queue.c b/drivers/media/platform/qcom/iris/iris_hfi_queue.c
index bf6db23b5..e6f3eab21 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_queue.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_queue.c
@@ -132,7 +132,7 @@ int iris_hfi_queue_cmd_write(struct iris_core *core, void *pkt, u32 pkt_size)
 
 	ret = pm_runtime_resume_and_get(core->dev);
 	if (ret < 0)
-		goto exit;
+		return ret;
 
 	mutex_lock(&core->lock);
 	ret = iris_hfi_queue_cmd_write_locked(core, pkt, pkt_size);
@@ -142,12 +142,8 @@ int iris_hfi_queue_cmd_write(struct iris_core *core, void *pkt, u32 pkt_size)
 	}
 	mutex_unlock(&core->lock);
 
-	pm_runtime_put_autosuspend(core->dev);
-
-	return 0;
-
 exit:
-	pm_runtime_put_sync(core->dev);
+	pm_runtime_put_autosuspend(core->dev);
 
 	return ret;
 }
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 8faf709c2..dcd4a361b 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -6,6 +6,7 @@
 #include <media/videobuf2-dma-contig.h>
 #include <media/v4l2-event.h>
 #include <media/v4l2-mem2mem.h>
+#include <linux/pm_runtime.h>
 
 #include "iris_common.h"
 #include "iris_instance.h"
@@ -295,9 +296,17 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 	struct v4l2_m2m_ctx *m2m_ctx;
 	struct iris_inst *inst;
 	int ret = 0;
+	int pm_ret;
 
 	inst = vb2_get_drv_priv(vb2->vb2_queue);
 
+	/* Runtime suspend waits for the IRQ thread, which may need inst->lock. */
+	pm_ret = pm_runtime_resume_and_get(inst->core->dev);
+	if (pm_ret < 0) {
+		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_ERROR);
+		return;
+	}
+
 	mutex_lock(&inst->lock);
 	if (inst->state == IRIS_INST_ERROR) {
 		ret = -EBUSY;
@@ -346,4 +355,5 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_ERROR);
 	}
 	mutex_unlock(&inst->lock);
+	pm_runtime_put_autosuspend(inst->core->dev);
 }
-- 
2.56.1

