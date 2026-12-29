Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552650;
	b=RqONEYvi6z68BPre7jDPbNHpM3mJSIsEDoqJk8WUyh/Oq828euatZArqN5gvmKtmI6IJ
	 gcu67NqX0aNH8hMGt3/QWMi74IE5zXiCq9ICe1JYwN//tqIU+a06mDoe1gJCgLTEbuFFu
	 D7Z4U+C3+C8HTJoTUj4F256qzSDU75BrLSobieiv0h4IUe/Gzms0ze/1m/4z2xe8gpho+
	 SBpT7jWAbdFqVHFO2T0OG0sD+ysEc/g61FX/jGwP5+o+lRFLJPnJADrwXunQSTYujKsgx
	 TUV8x4wTGLOAq87OrHvNOXRPIi0MP7/FkxY+wX2EBv+3TiaZ/LB1sOZReNOMDW67a9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1JL4L1rc6DVmhl33mUnMlqFiXe7e/numHfl/HA68u0A=;
	b=31vAz9XjNzEvB4MhzEAzVqGDI912r2c5byTfiAlTJrtqMMU555mOAMaE03B1Jji+JkGO
	 2XkkeFo9hZfrunKCusJVnQtTV42tqwX1PAruKu5YbfeoWdlldHGhFwNrxntRREZrp4SU9
	 YmGbH3G/5X+uGAeYEiYIbq8WzVimrdPmTj7Ysu+Ago/0+2WW+K8UcIr2oDwZO+0JcAqvL
	 cGtUDnOyyeq6WKbPUcbfbprL62NnR/jfjW2pRWcbrfpkVgKLMKLi0JodyVSJrNYfv3vNh
	 tZxl3TRrmQI6w/6HA/eAcNxfbxPQ+K+etKC4dkEy1hzahJmrLQ5zK3Cr2RjDoczOkfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3DbNJG5;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B436606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 13:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B436606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3DbNJG5
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso43057975ad.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 05:57:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552649; x=1799157449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1JL4L1rc6DVmhl33mUnMlqFiXe7e/numHfl/HA68u0A=;
        b=V3DbNJG53VZnpm8TkoYsMnZLSSjKM+gGLf1OgWN2NH+NVfzc8y1Tqh+sIqOtgCeZDY
         LJLxElv3jA1h76nwDG6VjibjEWSV3iUHF1+Hk5bgxmK1B9vfUs3ob5XASLTkIk1nv9hB
         XVLNSyQfne2x8Td44hzcTj6x3InX3OXe/h+dEmoAjrr5D9LVL2ArnKvnDfhLwORReRrN
         PW+Hu+K3yws+oeFLKFxI5YidmQoSDYTdXAd1beU1RvfMw5ZvQbvsf+4L1lBCXz/wRudK
         +MqKne9WQDQOxL5LAQGA5Qa7yf8n6hu4w0q2BQklQqbLrmZe/3ifw/U61de0VVHsRhSv
         mYWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552649; x=1799157449;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1JL4L1rc6DVmhl33mUnMlqFiXe7e/numHfl/HA68u0A=;
        b=u9DKEBIby7mWYCkW9DigxmBLvLspEV8JSPG1+p2Vn29611DHdZKu76vDDvSGbMbuCu
         LVA83Fs0ngxEau3nVgVoszIIMf2Y8j/so+VowbPNrXq+deT85J4t6I/rO7lvlK6cWwKV
         WfsCSYrdPzCmku0rphpBzEbXh6eZJHeKA3zUTJ8WwT4EPh+EqSl0STXwEnlt+hwQS8Ia
         vT90QtbezTVMw2E/0+KerOaMmfr0Uec/YbPTxbsWpQd45uMhpokjtvV09NS25J8p7XWI
         3AFWl25C96Cl1zHYL7pdfYpzsUhlJrM6n7xh6mGz6zwWe6a5GkXh0XNOPMYEOlWmdTrR
         EVOA==
X-Gm-Message-State: AB4q+uHmxZFfCBTTMcGAVh/zcgbDMZN0wqCmBz/h0bOywCVqieWffUzZ
	G6HOdqbCKTAJrKaeTii8f3Y6EBy47zhRGyR+/MO/jNauB53Q4E369dZ1TClAzdwSa9g=
X-Gm-Gg: AZFdTZcvX8naqnjZe5hR8DfkIPsY4KgsTljJnvdqLUsvEXlPrmzw50uru+wgqCYeqKQ
	l5w67NFroNuYke32lfG6trFcvxnv/HIm5Lo/jn5wZGd5YweCkQwI4dU9opXFw4lLa5WLKtcOzfJ
	HX32jGSww+KLsbAkJrVSGRNhKVWy5XiR6l2uaDNCMKhIuPvTU51OvjsBhK0Xs66+XOTFNru6yjb
	Zl2wG2hnJ48IC+ryWuLI23cDm0+6kPr3JxdtSN8v6vbh2XWkeui2V+ZsuURnRnGkNpQqj+pfK6J
	rZL4FeGoFZ8lXnMzuhWLtBCv0g2yF/NZkdrNuowEHa4xO2/e44DdJ+7bqNbb0n1AqeNTsUTm1jj
	hUIkR3N4H8C3F7cRUTJISYInKBvRZeH9w1GHY6F2HOhfuhOTSbNVCNqZoxgyJZICO/z6iFebkBh
	mmMrlWNQwt8DWuLOkh3gxRHFarZCgO8GuU11JblyS2PejWIlmYEPRQiamEjVwTdvjcx0EgF1pdT
	6zRmCmH9zZsLmlECXdJri/YUKsOi4hBKJv1mC/CHSUgm9zqD1ksX5nAuTSTOovvcw7+/ia8HAWk
	KcgRZufrjL0XABH/yeMhztwKSHXuauglbC57CvxQjrukIrx+Noj8b9yIWGX6zzJ2sEIx1JE+pYd
	dd4IP7QA=
X-Received: by 2002:a17:903:ac7:b0:2f5:7bd4:c728 with SMTP id d9443c01a7336-2f772387711mr176811235ad.61.1798552649330;
        Tue, 29 Dec 2026 05:57:29 -0800 (PST)
Received: from localhost.localdomain ([175.159.215.58])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7ee188cafsm74754695ad.23.2026.12.29.05.57.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 05:57:28 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: srini@kernel.org,
	ekansh.gupta@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH] misc: fastrpc: Protect cctx->rpdev with a rwsem to avoid races
Date: Tue, 29 Dec 2026 21:57:24 +0800
Message-ID: <20261229135724.24220-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.46.0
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

fastrpc_internal_invoke() checks cctx->rpdev without a lock and sends 
the message if the non-null check passes. However, the removal side
can concurrently clear the cctx->rpdev field:

  CPU0 						   	CPU1
  fastrpc_internal_invoke()    	fastrpc_rpmsg_remove()
  if (!fl->cctx->rpdev)			    spin_lock_irqsave(&cctx->lock);
  	return -EPIPE;
                                    cctx->rpdev = NULL
									spin_unlock_irqrestore(&cctx->lock);

  fastrpc_invoke_send()
    rpmsg_send(cctx->rpdev->ept)    -> NULL pointer dereference

This can happen whenever the DSP stops or restarts during an ioctl. Even
if rpdev is still set, the rpmsg core destroys the endpoint as soon as the
remove callback returns.

This patches adds an small rwsem to protect the concurrent access to 
cctx->rpdev. The cctx->lock is not used to protect the read side in
fastrpc_internal_invoke() because rpmsg_send() may sleep.

Found by an experimental static analyzer for concurrency bugs. The patch
is manually written, with partial textual assistance from Claude. The 
bug was examined through source-code inspection.

Fixes: 2e369878bd43 ("misc: fastrpc: Don't reference rpmsg_device after remove")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/misc/fastrpc.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -17,6 +17,7 @@
 #include <linux/sort.h>
 #include <linux/of_platform.h>
 #include <linux/rpmsg.h>
+#include <linux/rwsem.h>
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
 #include <linux/firmware/qcom/qcom_scm.h>
@@ -304,6 +305,8 @@ struct fastrpc_channel_ctx {
 	int sesscount;
 	int vmcount;
 	struct qcom_scm_vmperm vmperms[FASTRPC_MAX_VMIDS];
+	/* held for reading and clearing the rpdev field. */
+	struct rw_semaphore rpdev_sem;
 	struct rpmsg_device *rpdev;
 	struct fastrpc_session_ctx session[FASTRPC_MAX_SESSIONS];
 	spinlock_t lock;
@@ -1276,7 +1279,12 @@ static int fastrpc_invoke_send(struct fastrpc_session_ctx *sctx,
 	msg->size = roundup(ctx->msg_sz, PAGE_SIZE);
 	fastrpc_context_get(ctx);
 
-	ret = rpmsg_send(cctx->rpdev->ept, (void *)msg, sizeof(*msg));
+	down_read(&cctx->rpdev_sem);
+	if (cctx->rpdev)
+		ret = rpmsg_send(cctx->rpdev->ept, (void *)msg, sizeof(*msg));
+	else
+		ret = -EPIPE;
+	up_read(&cctx->rpdev_sem);
 
 	if (ret)
 		fastrpc_context_put(ctx);
@@ -2634,6 +2642,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	INIT_LIST_HEAD(&data->users);
 	INIT_LIST_HEAD(&data->invoke_interrupted_mmaps);
 	spin_lock_init(&data->lock);
+	init_rwsem(&data->rpdev_sem);
 	idr_init(&data->ctx_idr);
 	data->domain_id = domain_id;
 	data->rpdev = rpdev;
@@ -2676,11 +2685,13 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 	unsigned long flags;
 
 	/* No invocations past this point */
+	down_write(&cctx->rpdev_sem);
 	spin_lock_irqsave(&cctx->lock, flags);
 	cctx->rpdev = NULL;
 	list_for_each_entry(user, &cctx->users, user)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);
+	up_write(&cctx->rpdev_sem);
 
 	if (cctx->fdevice)
 		misc_deregister(&cctx->fdevice->miscdev);
-- 
2.46.0
