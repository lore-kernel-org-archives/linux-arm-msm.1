Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821160;
	b=SxoJgdydwhR/Fj7yE8Jl2EkfI4E2qpsvMDnr+CTC4qsgY2OMtJYAO6RSFwDgYfqfiNd6
	 dDo82r8olhwlVX62R6aGO0cKfQU7L7HSdlzVQ8LvR3kKxG5w52PLt3CwFze5eNAGEBMoY
	 99V0Q6CCtnufAhGStFWGWr/4+skSruZS5PE76KeTPGGCHZweZJHP4mD/ys3EUiTO13NJs
	 udXRi0JCZcSkxncP14fkjPhQUS84YtYwPgchl1+87zMfSH177QfqCZfK59xALcIZcclTS
	 q9h67lTOJq+Jq+J93mBDH7sbelyTY2GEDRu84RwNWrnyuvvRcYSfNfzmCCaVWtNNZtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=Hd4yRWgLRwEPrSoSeFWrDRRfyOGavUrSOy8Jt3jOkJQ=;
	b=nVzZ1+JZZanbAOB9PDFqlkb5IvnSNOISqxcN3z8w7LZlvaSvt7WHYzY3uVSj7WRTZY9I
	 D9cQV/hDOaaNbW2PjwIH/Iaz4fv9+crdg1ynuatmOw5cC5MpnSs87LUE0WxUu8RNt9PO6
	 rHq+z3i/mK2lHRVGQFgu85E8boHIg6UwyiLada6ol0Sav3ybyl+8iO2OJHMZ7NvZklhBb
	 rx2YXKgRIn2oM5wgsffkA7ucTK8WXZ/RyBOGWIU0wwWhHKVujuG7Pm181oehObEqvUEb1
	 Wx1eNZsqpg+1ZuwmywPrsyf038ZbgDC2m/a4/uf0CExv2Xmb+zDoS56Rl8WYaswcrcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pLwKNZGi;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CBE8606A334
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 12:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CBE8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pLwKNZGi
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb680f0ac4so6083825e9.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 04:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796821158; x=1797425958; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hd4yRWgLRwEPrSoSeFWrDRRfyOGavUrSOy8Jt3jOkJQ=;
        b=pLwKNZGiUS+vpjAnBJPtC1FuSr/sSuV7HIo83YOyhItW6HRzF8yY2G9+6aPZQ67ISQ
         DNie02UOk8ukp8WXdzqa0f0K9CYRhOtiQParwWFfR5g+t9tnzQNT6jziFBNJtMTzMx6l
         tqFR2e/z32T5l/VX+abcf7Yi2mzodQHHVZVchhjvvpnLVWILn3Fy7g+VSeoY9Av+Y20o
         ZHFrq7t6dcMfjLaqe+KGRVxJQaa7qe86uGlt48ESxFu4f9Q7Be/wI18CstXS1ZoiHVqn
         z75UkgthbXLw+UslC4CQaOjodxxDjhh54xMzD7aCEZ62yY9E7aErTs6z15nevh/WTEv8
         azvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821158; x=1797425958;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hd4yRWgLRwEPrSoSeFWrDRRfyOGavUrSOy8Jt3jOkJQ=;
        b=qRmjnjNXafvL2DMug3bMLC/Oy6HfTveXJRPHiJk5q3KIIKPnfAcgo946dUCJ9W4qcr
         8m8fCKD2i/Zp2nuHrnQe9rI02+Vwl6aOkR89u0JjLq639UzujdsIxwAnWVVUzP5IHpQt
         fUYHUqyIUDxV9gtpq0uD+eH8DC3raxW5kc8ONweMce4jK50YDSGyt++kgIov7IciJ45X
         rNf/7hJFSqN1wFKLqbfQyl48fjt3dRHnmoDT86RErJw5AvFHUnsgwOHR9Is4EfYQ/s+k
         TmAr2pJFvJeoph1m1kAnw8rHoz00Id6AcP4PxJRt4MsfcmmDwh4krT81I9bBcfMmF5Fo
         SBQQ==
X-Gm-Message-State: APuU4Z8kFFMjq1tgSqj2bLE4khYpMsgOhO6Kn/bfyMSow2hdUZD4gZTi
	jzFpNK1DWX/wEfcIg/HzeWj6uqchvx8eiThFXAcS0lu1zmQXYo/LBpQU2B6d0U+/ARImSQmgfWu
	rWejT3fd5lSSf5A==
X-Received: from wmql22.prod.google.com ([2002:a05:600c:4f16:b0:4b2:3c81:ca])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:871a:b0:4bb:6a5a:7824 with SMTP id 5b1f17b1804b1-4bc0ed5b4edmr45424105e9.30.1796821157491;
 Wed, 09 Dec 2026 04:59:17 -0800 (PST)
Date: Wed,  9 Dec 2026 12:58:37 +0000
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209125839.203681-1-smostafa@google.com>
Subject: [PATCH RESEND v3 0/2] dmaengine: qcom: bam_dma: Fixes for unbind
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"

On Lenovo Mini-x Gen 10 (X1P42100 based) I am using VFIO-platform [1]
to assign the QCE/BAM to VMs.

During unbind:
echo 1dc4000.dma-controller > /sys/bus/platform/drivers/bam-dma-engine/unbind
echo 1dfa000.crypto > /sys/bus/platform/drivers/qcrypto/unbind

I see a system reset quite often, looking more into this,
that seems to be related to runtime PM, with those fixes I don't
see that anymore.

[1] https://lore.kernel.org/all/20261024161902.2093581-1-smostafa@google.com/

Changes in v3:
v2: https://lore.kernel.org/all/20261023101536.3965344-1-smostafa@google.com/
- Rebase on 7.4-rc1
- Collect Bartosz Rb

Changes in v2:
v1: https://lore.kernel.org/all/20261020180804.140766-1-smostafa@google.com/
- Collect Frank Rb
- Drop call to pm_runtime_dont_use_autosuspend()

Mostafa Saleh (2):
  dmaengine: qcom: bam_dma: Take a PM ref at remove()
  dmaengine: qcom: bam_dma: Do not touch remote BAM in remove()

 drivers/dma/qcom/bam_dma.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

