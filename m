Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632741;
	b=voZFowzEdWKjyvZOUSrABiMlbFlGw3Cc3tRAAEP9YuTerKhONOznYbikh8trXf3aTEEs
	 zG2a1ljTQVPa3Z8isV1YZtNiAIgetPiw2SI6axGFUFiX3MIFLnqt976FEmAR6PNsK7IFK
	 w+PhzG771uZH/cg81VEumvmPQtl4NntMq0UsTK6u47CxwYYzUxR7hmyezuI8LaLqZgLC9
	 RrC502KxvjgcxbMaQ6NTQlacubsLC+kslFe42ORUnLzFeJs9VV5drl3c08wEw8pGJcJSu
	 Hj+uk2fr4y9RhiUnGrPowmQARlIH+UPoC5kSae67J05f3PUTEulVmE44LadOLHYqbCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MSPgRDdFyDcmj2FqaDSYYuHEfU27lZ5pEK3yqrPIy5I=;
	b=TRt7T4yPbTTBO0xWh/5BLTWOiPQ36cA2KB7S0UjlOD6oSrnNpsESA9l2QfzIX1LKzqv+
	 V6bzktcBn/sRjzQECfpLuVKnUWKLLdIk1pYAHQ668x6fZZiWDaHxbVQ0Qhx3VVsTz0pvO
	 ggl01FJcw+aDKwQD+uqWMp/2dVpAhTJiXvSphEj2gB/wzrDoJ1Y2dyuTEO+vRJGyiXVPo
	 ADIsrRqZ7jiDLsGCVjNuPp8FG/RBkP2jLTvFagBun6jGJWNBv9dcRKJ58o06dzmbuWvmp
	 WeeJf3mKilVfU0kl+ejy4YwcPw9Xjm+5Pwa0M6z2dyX+RjsAQBcW72x5F6vBgQjRwwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cUkOuD7z;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABCC606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 12:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ABCC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cUkOuD7z
Received: by mail-pj2-f6.google.com with SMTP id 98e67ed59e1d1-3bc20fdd96dso1261362a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 04:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632741; x=1799237541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MSPgRDdFyDcmj2FqaDSYYuHEfU27lZ5pEK3yqrPIy5I=;
        b=cUkOuD7z/RpMZQxMo1qOxX14LSbnFNH26Jb/cddk0PsEtdt0s6iQDow1LZlo6taN3e
         FqyZ8v3RG7ZFMVQVbtd4mCJWWwdJqt0PCmGEMCpyiehNytcFAeOb3jjpszUQbP3dpSXf
         3Q7umeWKVKXQMtVqwMqIuN5VjwEnRgUw2EJIIdIngf7k9lL1LRbSkXDVs112ssMN5p9V
         9dE0W/uM+pyGyvyEF3RSFDGIx9yUxMYi8IFxNkCc8Ct2ye3rime6H4cjsr/hfUdiWLbb
         Ok2YjlBZuNZ+Gm/bLmd6eOZbwfz/KdkRpE3TEWpXZJ3Ig14Uv6ClLcPU09utxa2iAoJk
         K5QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632741; x=1799237541;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MSPgRDdFyDcmj2FqaDSYYuHEfU27lZ5pEK3yqrPIy5I=;
        b=LilDV0PKF+69sbZ8KXls+6GKbkYv3vYPhhZ9KkJ7kpYbajWRzC64/drGjKj4gLR/Y5
         as/Mu8D6fPPgWdQwzQvl+bonR0shQUcIIq4yR7Xvum2+mN2t8zz1/ppmNyQyLGGIwsYm
         ceDrxavLeitf0EVNo/KVwXCYuCrlxDCOJWE3kJGWEL+nUxiz7CW2PYS7DFZqvvCwi+Z4
         3W5kQyyJlTabF53AqXvVe6c2fR1iQT3MNVNNQQ7S80H9oKe6he4t5nrB4dgl7bFT/jnu
         G4GkC6yw7Jp9nBrodBahEUiDZqP1RzB8NLZ20wWQ0cQmCNcUY1hfTQtfZ2Mgte6uQyA/
         1vSg==
X-Forwarded-Encrypted: i=1; AL+hErGAcuxHFZj0UGPHXz2IFeZWk+eu3gNeCo6D2mWgKJvoLw3BvBs7pXileoEZYoluz4I7iS1ZRHKUwDWXoVyD@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ24nIV9Qn6oOCjrZNE9gRmqlIIc8tkrAshUEw76kYcj5iHdtR
	T+/cOD/AiwovRTpP/WJJa0mSd+XfeMcDwiBdzckVt8VuPRGBlLyOEQgX
X-Gm-Gg: AZFdTZcHLRMfzmQVln3dcj5J2juEcKqtoyb0txcPUSAn79J4NBfuOC/l+GRi7nEW2tK
	6HCnen06AAwSWH95synIa/9mthYeBKlF9T9hkbUxY3ZfwbSxQ3HkrHUlMxnZT8+YSUU3iHP/eOQ
	zbAqUR+hJ8LbO7pbDMF6oBa372dHEMbl/xTzC3CZM76CJxih/vm1Sc4qMaxsdfLcJw67IBrnngh
	0vCAHjgWk3QOb5zNH3RW6n3jsHGW8lx1Y896RJLZ5rLnf/EjSIAKx1dKIom5hXocu/Hqbxxv/25
	7+X0pwai9VJ77nFJhAyrbDXa7I5hSzHBSFEJwr3YSBAwB1W2iRXQz2Vks2xZimpsXXv88WOZJwC
	uS6bvJI48rZaY0Nj9ruchccWlOZBVlIFbHOUBd3AHKZF6MC6M9SV9xCRMuWLymdfmj5IOdFa/ib
	8Hkm3X7Gxp2esOLGmbI8PxW6jZFoMfKft75hHYMZBKlXJJGOcPPW3H33jBt5/v7m2dgFf7oyZ6R
	/7jHyLMDfaJlxZvbEhaBy8WIjhK555SnK8/8tlKQgWN6cIHQpYkk0a42ckKY/eV3/94F5gy4OLq
	3mKub/jZB3PW3hyV6dNFk39+yKqJ7Ba/i/J1wkojzRlAkSsn5CxjqPfQOugBAF4aoOxzW5lcMgf
	mR3fxroNRYXmHLNGHkJtFShBiwIIWwHkjgHEhnHequV5wKQ+01pmYC/m+PsChdXgEUervp4Pq7i
	b9jUihWn6J0B8oiVo03V6YiNSCamTB/duOWbcwqlqHanqsym24T3Ls5d7evddP74f1
X-Received: by 2002:a17:90b:3a43:b0:3b3:c675:d923 with SMTP id 98e67ed59e1d1-3bbbb455566mr20812384a91.28.1798632740451;
        Wed, 30 Dec 2026 04:12:20 -0800 (PST)
Received: from localhost.localdomain (111-242-155-113.dynamic-ip.hinet.net. [111.242.155.113])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm54636383a91.13.2026.12.30.04.12.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:12:20 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>
Cc: Sumit Garg <sumit.garg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v2] tee: qcomtee: user: reject a response to a release request
Date: Wed, 30 Dec 2026 12:11:48 +0000
Message-ID: <20261230121148.79656-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

qcomtee_user_object_release() queues a request to tell the supplicant that
an object has been released. No one waits for the response, so the
completion in this request is never initialized. However,
qcomtee_user_object_submit() only looks up the request by its ID and then
calls complete() on it. A supplicant that answers a release request with
TEE_IOC_SUPPL_SEND while it is still queued makes complete() use the
uninitialized completion, which crashes the kernel.

To fix this, only accept a response to a request in the
QCOMTEE_REQ_PROCESSING state, and dequeue a release request in
qcomtee_user_object_select() before dropping reqs_lock, so that
qcomtee_user_object_submit() never sees it in that state. A request that is
still queued now stays in the queue when the supplicant answers it, so that
the supplicant can still receive it.

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Suggested-by: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
Changes in v2:
- Check for QCOMTEE_REQ_PROCESSING in qcomtee_user_object_submit()
  instead of the release operation, and dequeue a release request before
  dropping reqs_lock in qcomtee_user_object_select() (Amirreza)
- Link to v1: https://lore.kernel.org/r/20261226000750.58504-1-dennylin0707@gmail.com

 drivers/tee/qcomtee/user_obj.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/tee/qcomtee/user_obj.c b/drivers/tee/qcomtee/user_obj.c
index ff424fc364b5..9d5f338b3b45 100644
--- a/drivers/tee/qcomtee/user_obj.c
+++ b/drivers/tee/qcomtee/user_obj.c
@@ -619,8 +619,16 @@ int qcomtee_user_object_select(struct tee_context *ctx,
 			ret = qcomtee_cb_params_from_args(params, ureq->args,
 							  num_params, uaddr,
 							  size, ctx);
-			if (ret >= 0)
-				goto done_request;
+			if (ret >= 0) {
+				/* No one is waiting for the response. */
+				if (data->op == QCOMTEE_MSG_OBJECT_OP_RELEASE) {
+					ureq_dequeue(ctxdata, data->id);
+					kfree(ureq);
+				}
+
+				data->np = ret;
+				return 0;
+			}
 
 			/* Something is wrong with the request: */
 			ureq_dequeue(ctxdata, data->id);
@@ -637,18 +645,6 @@ int qcomtee_user_object_select(struct tee_context *ctx,
 		if (wait_for_completion_interruptible(&ctxdata->req_c))
 			return -ERESTARTSYS;
 	}
-
-done_request:
-	/* No one is waiting for the response. */
-	if (data->op == QCOMTEE_MSG_OBJECT_OP_RELEASE) {
-		scoped_guard(mutex, &ctxdata->reqs_lock)
-			ureq_dequeue(ctxdata, data->id);
-		kfree(ureq);
-	}
-
-	data->np = ret;
-
-	return 0;
 }
 
 /**
@@ -671,6 +667,10 @@ int qcomtee_user_object_submit(struct tee_context *ctx,
 	/* See comments for reqs_lock in qcomtee_user_object_select(). */
 	guard(mutex)(&ctxdata->reqs_lock);
 
+	ureq = idr_find(&ctxdata->reqs_idr, req_id);
+	if (!ureq || ureq->state != QCOMTEE_REQ_PROCESSING)
+		return -EINVAL;
+
 	ureq = ureq_dequeue(ctxdata, req_id);
 	if (!ureq)
 		return -EINVAL;
-- 
2.43.0

