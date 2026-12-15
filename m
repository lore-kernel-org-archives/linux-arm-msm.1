Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292833;
	b=2hKidM8e0AhR9/msUXgGuT0HGH0DNiI0/t2Vxi09fnETs/UD6O+nMvvvSgoTC/Xf4onK
	 ar5M9JWHmDsEKn1maZdwlgzojka4IMZTSsV5EOL9vYCuw7PLjWIcZsz2Vr8Os5pYR6V3t
	 0iLV6Po7WsiElYNTv2Czh8zSKXGcs+YTqGn+zO/8/k2Qox914KYlsCyhhoXL5dl1XPX29
	 +RwzSTub15qVkx/hibqbhY9jnhRhI7SHblfB6ubcZ3lUi17dHXhGxQitZfEZ8NZ5MIbaK
	 KbuA7tto5v94r707Dk/4ykEEeqXjzHZo0tNpQvVCHLDRIDbGJcSVPomyAIV4Gn6Z0QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=MlJJ6rHTPjkyBhNH3p7oR5AA4enZPCa2vhaJro/O1QA=;
	b=QYn+xMmIQ7BM+BzFd68/hLx8LbKnU7aXmjGq4QY6vU7AkrX4D4ysa8WvKoklwbZIYons
	 DjldPYQfZwwRIP+ZmijAYruWW0etv/edl7EGu4GSDaaHNsG40CagR5MO8EoHuOhLwZPex
	 zWqiGgvn+2+pBC/CnsCnFT+bcyXcfvJaf92h66XLhfhpc9+fYgiZmB9EjkIHa47LHutry
	 /TLCl3cvYn4CEoPVuFZ/aBGDLZp6CDphAUqNn3UuHig+2nTF2SSMw1DdcWvCoqnpucFCA
	 ALlEvq3oCvWms/Ao7mJLIcZtbNPguXuDzZnPaCl707FfJQaZBCzPJpi6agSOdkXUGoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hNYircso;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A79606A681
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54A79606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hNYircso
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1aefd1bf74aso111966c88.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 16:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292832; x=1797897632; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MlJJ6rHTPjkyBhNH3p7oR5AA4enZPCa2vhaJro/O1QA=;
        b=hNYircsoOgqpJS+Pg0Jy6BvJ/LSuYtHP9VhXQ9r9BCW5sQbcXvyFWEv0jkmamQqNJU
         4+pL4g0MAeMaHFLKbd1WrCYnOuhy2bNr/+A7S1lm4NYzhLn5h9Om9MzITfa/kDa9/xqF
         ul6hWn75GQ1juG0QLdZ41GLZXIQLN55wthM2MnTLty5OVuDPRijQJ9NQRg033y4ZR/GD
         Tg+HerhV8u/9Qtw8AXGQMaY1K7uCcgJmOJQwJ3tBhEpybscQAqOWxOxiSNdBNe/oZaLe
         XTWSS2da3Pl89gVcAzdKjv3UGjOkE7dr6KaKT9BcHZpSpyAREePQVsFBO9x9G+JlVh+r
         uAJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292832; x=1797897632;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MlJJ6rHTPjkyBhNH3p7oR5AA4enZPCa2vhaJro/O1QA=;
        b=y+pgui0GKJtVF2ieo6Q/QC2GM8HU7RDQrFAjGiYG4Zm49w9a3quv4rjh8KGkJjn3+K
         BY2p+DC6gRF3AMc4FCmZSGGnpFyAGHD7qWIFvgpNR9WeUDiXNH94VMhT6sUghGsES3iV
         ojLlmIfazQNfMlPMYVaLk+VabbPp8adhx+HJ3jdarJgORoIo4N54HqpXUhl5Y75+diIo
         5TOv5eqTNOKQeczeCyoV3xv+n0utIPYgNx6jPB78sVwn7U7kpkI1GFoR+4qFVwNlfg8T
         88MfTd97I8HtjR8mAo0SB0iJuZIqJ+2TYd1YPAQBBnOVvgrr6GHegHb6JBr300wTOkGJ
         gjXg==
X-Forwarded-Encrypted: i=1; AL+hErEqA1EE55mjqNgA3+R+ZfOpFiedt5HwXpaCFhxIfpOo1SAaBsbZE2y4FEZo4FoWId4k2skZqtePQ9Old0Uz@vger.kernel.org
X-Gm-Message-State: APuU4Z87t5aAAC5xhCf5krwLvpJGaYam0f/H2qMEHn77wQDLiTbNIZ17
	HQL6OrsFboWZ8YlPvv795+ggOLS1rfk6HAsgtfrxvCAVbChFCZ37aP4lX3pEGgcmsCQ=
X-Gm-Gg: AZFdTZcFQBUKdOkWeTg2WE6OdFoXVxO8P2ZH78Hmjt8XI/ryMRhXcRy6y5ddZ3HkYsw
	RQXWeUeNHsOmZ+t8XxgJ2YIZKiiYMV4e/5qguiXMT2GUd9pnx+nYqe/yFV6GVHDXQ+w9XzWj47l
	4eophEGKejJ7lsQGi9fvut7AuE/JJKA/PeGOnmIqA882DtY3m5NWEUqbYwvpqvaxcL+bv+kFil/
	2540EOYgFW14e3p/A+BrpWA0roUvXCRODaVxWmyZ4/R8B0ze5UytgF6CIPs1fQht9/zLNDbwo42
	xzBTWtU1KO1rGn1yNyViBQ9k0Yr17YN3udCZABtQzdOY2dA8qDqirq4sevoYI2F58Qm6UdvW7Xp
	WfPcT4ZGTJaB6rQpE/Usfr+Id7M65rn8MeW+x8xuyVZjlmxvv+ptu851j5m5+D5FV0VvAQ+qSF5
	jPobtcgcuoY9wb4wK8tqYdE1NhUfIvdrJBlWJaxl5cC8QqsYRB3b41UJS0mna8Ja1EE1pCIdNNL
	tLWrdVmqnQTggwY8MoaqrzKqjPjkBqLP9KeSrHfMqonr41M0TpZtRAiURK22/4My2XmH/7aiDpe
	L5ATUNFmbrWa68DN8DQBfL5PtvWUpzwMjwIcr8AVkDLDK0z5TttTwUqUV0cRe1VcAZBeNBWfH+D
	2ZNFznTnWOCpE1wUcjkROup0WuSv4Rppwx9OZL+QH4EAUeHwX
X-Received: by 2002:a05:701b:2213:b0:1b7:735d:e4e with SMTP id a92af1059eb24-1b78226913emr588264c88.1.1797292832208;
        Mon, 14 Dec 2026 16:00:32 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm273075c88.4.2026.12.14.16.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:00:31 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 14 Dec 2026 17:00:29 -0700
Subject: [PATCH net-next v2 2/2] net: qrtr: tun: honor IOCB_NOWAIT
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
Message-Id: <20261214-nowait-qrtr-v2-2-3f7bc8d87107@kernel.dk>
References: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
In-Reply-To: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
To: Manivannan Sadhasivam <mani@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-arm-msm@vger.kernel.org, 
 netdev@vger.kernel.org
X-Mailer: b4 0.15.2

Treat IOCB_NOWAIT like O_NONBLOCK when waiting for a packet, and set
FMODE_NOWAIT on the tun file so io_uring can attempt reads and writes
inline, and RWF_NOWAIT can be used.

Nothing is needed on the write side, as a write never waits. It
allocates a buffer, copies the packet into it, and posts it to the
endpoint, which doesn't sleep.

Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 net/qrtr/tun.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/qrtr/tun.c b/net/qrtr/tun.c
index 3115cdc7d08c..c74eca310f08 100644
--- a/net/qrtr/tun.c
+++ b/net/qrtr/tun.c
@@ -43,6 +43,7 @@ static int qrtr_tun_open(struct inode *inode, struct file *filp)
 	tun->ep.xmit = qrtr_tun_send;
 
 	filp->private_data = tun;
+	filp->f_mode |= FMODE_NOWAIT;
 
 	ret = qrtr_endpoint_register(&tun->ep, QRTR_EP_NID_AUTO);
 	if (ret)
@@ -64,7 +65,8 @@ static ssize_t qrtr_tun_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	int count;
 
 	while (!(skb = skb_dequeue(&tun->queue))) {
-		if (filp->f_flags & O_NONBLOCK)
+		if (filp->f_flags & O_NONBLOCK ||
+		    iocb->ki_flags & IOCB_NOWAIT)
 			return -EAGAIN;
 
 		/* Wait until we get data or the endpoint goes away */

-- 
2.55.0

