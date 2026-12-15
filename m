Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292832;
	b=DiyHItQ4SqT9Cqx4LEtC5b9sO9z/+WjD3Ksf5cMfk4biIDsm/i0+E+V4qfx/sipeGqTk
	 zBXqWi2qEJNXnAbCEQh5SMEJ1jZ9emxC25wHxEy7nTjoeF9G+5F3JSVT/XX+27rafaUnF
	 0CMKU3uEqfKwwyiitJ3qbh75IEP95qGHp7DtWaP5J93ob+AUPW2QvVxW/gza7wMwYk8w7
	 SviNk2xCBszJqzwekDerr9rY6auUY/fipei2PoGtDuuGqHGtzNnMiCmRBj1du51R59pL4
	 vbr4dT1RCsus/zYhfRjclo4dp+5fLUl9XnO4dXSVFuu1YSYIQqrE1700VZqqVyo6ZoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GFQ1vufHmn0Zhs1HdW+B7yiboXX/H90LeYAXW3djlxg=;
	b=OjHkIoKnzRhZIXHOrZaqB2hRcV6FQZ02MKICgHncWxA7RdlRorSeVyR+YOTX9aWYwoKu
	 dQpwXlzk4+CoAUiSgns+A45fJp+f9XLZjyJHp8qVTV3/OGGTXRb5SrgQntczi9J3EvWln
	 QtGqFATs/06Vxx672dZ66LeKP+JUz3+HZCGECHPFbg4lclROa4yMmVfbQMWaSAMnizjeH
	 PJVjJU0CpYOLjtGC0wn4cnkNtxD3Yj0dWCtJhVZHgyWusExV3W0ntF/DT5pDfeqQuADII
	 gLe39MaPwBRNIhD22Mv5e6ser2r/mSgkSGwS6wf/PNrto6lWfmGRoyGzUUDG4DOjQbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cPFw9m9S;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF12606A32E
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF12606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cPFw9m9S
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-389abda70cbso193186eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 16:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292831; x=1797897631; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GFQ1vufHmn0Zhs1HdW+B7yiboXX/H90LeYAXW3djlxg=;
        b=cPFw9m9SqU1p6vcChkwYplQEM3Qhseg77186G09J11H9X3fXAF+0Ajz1BpfwL1/+K4
         Ir6h6fLQ3V+2qTBfIWg398Zjfis6RZAfQs/nbwrG2tiAiUsY3IQk/5oIFY1iROWahx6l
         BVGpm4rOx/P1iARD36cbB84UH2KWREFNTAJcbQQcJzZLT96kW8o406HCkkI/OkgV20dK
         m8laWGaJ/qqdPVuC9VCL8u4zVd2KWgIDv+9Kmv4WBqrzEWzH9uqS16KGytR1rGLxrB4R
         gNvQQ59LGFdsuDteN6Z20jPg2w0wLtjGULkEtOe6MYlxdiyHcxlBJJlDa+HMsj08u9aw
         SFjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292831; x=1797897631;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GFQ1vufHmn0Zhs1HdW+B7yiboXX/H90LeYAXW3djlxg=;
        b=PH5Q1wUnRuNwaTnSi/xU/WaWXT/WHDIMBlnjgitmZtlMTF2SN3fotcE2D6Xh85Nya5
         2tYu+1zmdE95daBeSof1jVTPPsma2Ub4CYviMfRwD4hxW89Xza4QBfVeUESWoxyWnf0K
         syDgBdAIvJXv3/R2Tj3hMRu+mloy/0mnV+r9Y8EzLuozj/3iOCHrbTO9t8N1iLeQ5TWs
         zWU7ZLMoJeuOptMvTbL81Ka2psjW3NE4YsFw4oFrIxqz1jfLZigB8seW1kzIape6NLM1
         v3SbqawpD6IpKUN0PN6zs52WkZXb3LyC+0p+8aJx9TO6a3lAflpJmdilH1fKo08Ezdnu
         BfLQ==
X-Forwarded-Encrypted: i=1; AL+hErE7PZxTAVsGy/xRTpOUluuha+yER5f0hLnTVQewJmN5QS8Fws099iLklHYwre4aKcy+e2YUghrGr53ooct3@vger.kernel.org
X-Gm-Message-State: APuU4Z9USKqOMx03WG9TKHT8pBvzbDzv8400TyWkW8O1orZ5xpiCt9qt
	OxnAy5I0ZSamlwKQGuUk0s1Fxlx6Ctp9My/Wq7zeTlLDux1h/XpZ+yn/w51udlgvDYk=
X-Gm-Gg: AZFdTZeYQ5qoc0494But05odNXdYyDiuYGRPTvtrNdcBkFxPoxA9NnmrbkoZJtBnvxx
	ss8UU8YoW6+fQMAQ81bQ3SkA+zn36K1Xt//ANanCqrAwvhkdbVWVzVeBV75t/itNi/XFMp+PKST
	ELZFs+W4o2IrKJft61LJteVcDjDZ+yJFdMfwlJVBqbFSESMo3DF5t8SN9rplXMI5ZFrLIRwtOjA
	QpfJR7Qs70UjVEH0p6Dej7ICGjzTQBlMaOpBw7r6NWMX5qm5iCGyr7R2CE8JT0ux67jDZ/9J8s3
	LNUwypYAr+jlKTfiGq1Ku9O31+NF+6Eo/WDwd42j3Kpv0Zjaea/7jLCW3GJ4RVbzPODXnwPZCHe
	MRVij19+G4VdpegqR1TpU4yHbs8+Fx5HQLU1idmOQmUAUWqbDG063us0FP+rXJEliFgP8hMLYYQ
	LN0FdmJuh+9amgDkuEy3Uu4RlxZ8ZPfFYzZq68d0Be5ZUHpa7NY1u3ktIkN8ygvqulMbsYUPDAG
	0TlSZcCXEZ9+FE/jdukOR1jleXaJgG2cbkBktc01a7NnqPU5gCdf2xdzoMNQdDR4rYKklebO5tS
	686z1LponJbafPSqbKl27K7dh3+3Lo3JH5S9+cFrDa8gRSRyMvxsh3Y7Iok3aw1t372sK7ZkGqt
	041eOBUw9GfhysbEC4i2F5bS/zi3mFA4LXxGtejf6TYtd0q13
X-Received: by 2002:a05:7300:542:b0:389:9758:295f with SMTP id 5a478bee46e88-38a40b4e207mr425465eec.29.1797292830865;
        Mon, 14 Dec 2026 16:00:30 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm273075c88.4.2026.12.14.16.00.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:00:30 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 14 Dec 2026 17:00:28 -0700
Subject: [PATCH net-next v2 1/2] net: qrtr: tun: report the file as
 writable in poll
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
Message-Id: <20261214-nowait-qrtr-v2-1-3f7bc8d87107@kernel.dk>
References: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
In-Reply-To: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
To: Manivannan Sadhasivam <mani@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-arm-msm@vger.kernel.org, 
 netdev@vger.kernel.org
X-Mailer: b4 0.15.2

qrtr_tun_poll() only ever reports EPOLLIN. A write doesn't wait for
anything, it copies the packet and posts it to the endpoint, but poll
never says that the file is writable. Anyone waiting for EPOLLOUT waits
forever, and that includes io_uring, which polls a file that doesn't
set FMODE_NOWAIT before it attempts the write.

Always report the file as writable.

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
 net/qrtr/tun.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/qrtr/tun.c b/net/qrtr/tun.c
index 9726db31fc7e..3115cdc7d08c 100644
--- a/net/qrtr/tun.c
+++ b/net/qrtr/tun.c
@@ -114,7 +114,8 @@ static ssize_t qrtr_tun_write_iter(struct kiocb *iocb, struct iov_iter *from)
 static __poll_t qrtr_tun_poll(struct file *filp, poll_table *wait)
 {
 	struct qrtr_tun *tun = filp->private_data;
-	__poll_t mask = 0;
+	/* a write never waits */
+	__poll_t mask = EPOLLOUT | EPOLLWRNORM;
 
 	poll_wait(filp, &tun->readq, wait);
 

-- 
2.55.0

