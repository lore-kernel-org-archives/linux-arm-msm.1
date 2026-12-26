Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798243688;
	b=gCNBnoHRAO2a2eLkdsfvIruw544f3pwyUmIntnhUfWUFn9xXV9Agh44FMVlYBP0wodph
	 bUrv+Y5XiKvpFMJasdW9to+x+50EwZdF/O2palYcm4VVrKL8kjCxjC9n8+Z7DxPxVTeCB
	 zNxNmXD/ZyuwFbn6Uwkyk4C/1HpCaQLLEx6/ePvRwLmV7c5Jnw8GVZJMuJhB9zZ5KTyhC
	 Sf6e0SoPPfmzHMocMVsRzHsiekD/wlG6YtOTxexJz+66t5FmUvbv31l0buUJ+FItcouUV
	 //OmUpE4smvG8kXMLsRNX5Ue5FXJfQcZ3Ugb9nYqxzRlTAPbIc/k7aNhuVNm/g/KeuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798243688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M3gwZq5KHtokE9i4dQmHFY3V7LwX79n1aE9umiuzmLo=;
	b=mx36JyIxhOYhXDQ9qInTH2eg7xi2DPoCID9c+xqAcnUoHoFMkMplhJSPHXM+Ekn+N5/9
	 04gZlxIsehPhfc6dDHIMmNzA0Cc55R6YaBi2Bsc1WQseD7RXdrCWX4ACA7sGhiH/E9hwi
	 64/iEo0gk+OZ0J6/4pMNKLiA8lIMQiqZlztsZ/ojf07l98MinAZB2xdNUkIlskUGWEWsm
	 g6oMAKCJ6KHf2LunRloKtQlY4IYUz2aDN/AEtj7SUZmvGg0nV5tGFoAd3MH6GjCSBGSHg
	 7biEbGTsCHfGN/kVW3V5LLbqkqy7rmEkJMfV5iYllRlfjRBuZH1ABAXp9/1r+Vl5+PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sbERgMbK;
	arc=none smtp.remote-ip=74.125.229.138
Received: from mail-dl2-f10.google.com (mail-dl2-f10.google.com [74.125.229.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C88C606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 00:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C88C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sbERgMbK
Received: by mail-dl2-f10.google.com with SMTP id a92af1059eb24-1b56273f6d0so963272c88.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:08:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798243687; x=1798848487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3gwZq5KHtokE9i4dQmHFY3V7LwX79n1aE9umiuzmLo=;
        b=sbERgMbKETW428qR0EcVlPnWPtY0IUkET3BEE5J8ITqeHFMNUUXqTfn9lHMX8WYkwj
         oYBPczbd1NQlyrCiQPgqbNpMotnLGSxOLHX+sZTHBEJCL9NoB60lt0VnMsH7POLamaZB
         5F42LLEoLgKAfdjlUY4m7O6yaZcvNOB4afXL9N5McG/Z5SHHhO7vtSRIBoOK0EBsr0ft
         G96K9atvPNp0x7EF3Y6xF6D/286toM9+b24gI3bsOH+CankiQufUCxQq2D1tdQsUbUTS
         O3eD59kLQbBNpA54z8PspXIJU75OhIZoXQs9c2ZVmG6tSIz1Nyt9YlmOL6B5qsWGUQlP
         uhfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798243687; x=1798848487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3gwZq5KHtokE9i4dQmHFY3V7LwX79n1aE9umiuzmLo=;
        b=t3786gkpCTn5/I3+b2bvn4pEO/ULdOX31zV0XgI8qfUCzSHb5vcLZptOsbYtwYOPMV
         HRww7SeHdvCgN6AtKGY9vsEeTY3IQ73f/gc7yMUdaNzmtfITfJljf7aa0McslNDhbTNN
         s6waWyyq2ha0m8Fu3/hneFgL9Tuya6J7F9aLWO6FwdJSheJaNE1nGey2kjHbt3SwkDBa
         93aT9rDqiVepMpeyfTOAU3T+9pp2QnM9WqXl9JmBRddcn+gbmGeOTP4o4268omnnyvdI
         /ZoXSdICbQUNSACDE8l1j4EASH6m6gw23qK2NBJQdVFk0P2cfQulx1Ew9t3gX4wLoTrE
         ZRzg==
X-Forwarded-Encrypted: i=1; AL+hErENBNPoz+E3mH0fNyWqZOY/Eak9NdwMHAniqE9ySonrsB/AyOgySQ2NUf6CbjEB61Uwqir/6FiUvlTR6GD8@vger.kernel.org
X-Gm-Message-State: AB4q+uGzey181JK2nF4ee3u8BDxKm9zi2IsvtyyuaPqAZ+bhPU7TALUf
	O6B497wLWOczhbJBFEj3+8nBNCSdJAKXoIdf16AVjfYmJ4KgvCKw7oni
X-Gm-Gg: AZFdTZcyNer7DORFmI4ryODo8I95So4jhAvJG8Hzf++/yqGsIhZEl/yWszNWpidJgGL
	I0N/AdQeqG/2vmDW75dGZq1rAbLzAVEd0o6LVYSszS5p/XNGF30/yOfQzSM13mwlSAdDxQPefFl
	0dPEkLPAonaZMIZca4FUXXPOIyHvUDof1XbCm06DZI3n8OSvetMsapuXlJC0Meo8iSQbPN71AhW
	N2YhcmvjnHLFcli5HFf5mDUB3OQuyLNNup5iCvojmpjUbZXgcNSTKiNRr0QDA3VFfVnws/p4W6B
	oKK5YkPuTtEjGa3qzk103tMDYlJlWjiUhg/iMcwHIZF9HUZISgjuGAP/QQUoauKX85eck0kC0Oy
	7cu2q1Yda/N/AMROomxi2bFW6JQnwGN6vqIIh02GKW2r6V/klciIOBnZCiPw9tXJZCHpsfWSW+h
	7DPZGKUm/LaowqwF8xK5JTrButq5tlLzC3Ot5iutcbjD5E1UiWcZ+vJ1MxGPjzeQQVvzd6zQktO
	pr+QzFwx1+9d/YVCaJAqG+TUIG6ZF0rMGmcKFAqt/Z0DTkTVun/FV0k5NkKs+Jmk5+hXybAkKe5
	YOiJ0k0DG/pq5Y4C52L8QNcZbBNEhbKQTkXEp8i7fabSFOEp0T353CifnaOY7qGyhAnh2e1LQsa
	uIwjoPqikLysapvQjK5KmKpNY+uXurzy3INFla5fjTvffBWRIEG7xsTben34Yd2Xln9skKwFQeJ
	o+owCbzzi7W6b4IUVk7Ow=
X-Received: by 2002:a05:7300:2d07:b0:38d:1577:6877 with SMTP id 5a478bee46e88-38d15778dfamr11847833eec.12.1798243687437;
        Fri, 25 Dec 2026 16:08:07 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm28231361eec.28.2026.12.25.16.08.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:08:07 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>
Cc: Sumit Garg <sumit.garg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH] tee: qcomtee: user: reject a response to a release request
Date: Sat, 26 Dec 2026 00:07:50 +0000
Message-ID: <20261226000750.58504-1-dennylin0707@gmail.com>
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

To fix this, return -EINVAL for a release request and leave it in the
queue, so that the supplicant can still receive it.

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 drivers/tee/qcomtee/user_obj.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/tee/qcomtee/user_obj.c b/drivers/tee/qcomtee/user_obj.c
index ff424fc364b5..e5efd8a6afb6 100644
--- a/drivers/tee/qcomtee/user_obj.c
+++ b/drivers/tee/qcomtee/user_obj.c
@@ -671,6 +671,11 @@ int qcomtee_user_object_submit(struct tee_context *ctx,
 	/* See comments for reqs_lock in qcomtee_user_object_select(). */
 	guard(mutex)(&ctxdata->reqs_lock);
 
+	/* RELEASE does not require any response. */
+	ureq = idr_find(&ctxdata->reqs_idr, req_id);
+	if (ureq && ureq->op == QCOMTEE_MSG_OBJECT_OP_RELEASE)
+		return -EINVAL;
+
 	ureq = ureq_dequeue(ctxdata, req_id);
 	if (!ureq)
 		return -EINVAL;
-- 
2.43.0

