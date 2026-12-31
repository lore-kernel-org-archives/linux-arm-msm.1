Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720645;
	b=5Ygny9pvm8GRcjCsawn/PkfepQGKjeJK6NnLI/67qytLIhle841uwQPIh27yaZyG+Ky4
	 wahF0Ej5I2+2vuZQDjabGBjycyqFX/SN4YmThQc+RFRcCmZcWa0UUD6h+EAqRDeRZKnei
	 eQFLpglqdqmjzGJBqYg5cmbbsC6btSBvLpb/mcCwQeCXejhzV+kHtsAZOLHVp7AA8uKZf
	 I4iSBrlWvwLXgKxCKLDblqOwFOZKLE3gN8PLMCGSaL+eMCi6PwjkyNGyRB4SUCFPlja7N
	 MWJhB3cnsGFLLmuej4oePzRNf6Cg/mRsNXXXSI5V1d8DELXP2WTx6GRTQZJKf9gCasA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=9bEqhEG0ReLkNp4q4JV1/G5tE1wWuHxXz9h2vB+bPzE=;
	b=WsJlySQwWVWgUIshkhfvd5UG9cU2/yBwHfY5GsXJW4OKiNjTWhFqu8VTBy1+7Z2lh3OO
	 1ETpw7VgJqLRIGqkrskrmVCRZOwAsowNf/gWFr+qCoK6GuPCLFqZMvTrr8b9p+2h97pC/
	 5KE1AZKhscJZ4cOCZJyyEwBxU9PqVXjj9fsDGjWFK2AfBPjynE/BeLqslnS6wOmKHYrhp
	 PUmCbwl1X9sB7xGqAupfFwAUmbjP7oESFKnznwQOeh6+OHLgTG56bFQgBLOmmYFlBVXWE
	 L0ZttHzTGwhgGzY+jwsbRIwXOiuuP/W6sr456y+nNToaW0Gvi9ABYHy78ryAJBEhh3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Xqh6hx5Y;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E99B606A684
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E99B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Xqh6hx5Y
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4eff229ccb0so5507931f8f.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798720643; x=1799325443; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9bEqhEG0ReLkNp4q4JV1/G5tE1wWuHxXz9h2vB+bPzE=;
        b=Xqh6hx5YN3nUJXMk2S16mlzcWFJJ8DSZPA8I3VAKe7pGCgvfWSGXjPvgAQW4ejSdc5
         GuhIb2MSjHO5iyhvftjZaNhgQPcUFo4UlquuhdfyD6/hIS2hP/hOrgb5Dyi/L0xrG4Vd
         koQy9Aeu9dXgSLEbH8vQk2Qx51gEhocAEIITgzs2Q1blpWuLRwCDRszSGsc01X23uCvn
         4cpq8M8z0K+IQ1nQARomACDSXrZau85zYf6gX1Fs7ES5ipv5TkaHwtaUrAn9IPnL55nB
         EwDnisi4e2cRTmsehXmV4yQVJNrphQYfCQHxFaZvbTbxuvvVE6eWltlwYrriPJx5uRX7
         WM6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720643; x=1799325443;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9bEqhEG0ReLkNp4q4JV1/G5tE1wWuHxXz9h2vB+bPzE=;
        b=zbS07jQtsZXTsL/5stYwGgWLOyWCO3NNRLbUl7W4CA+5oys+OF4e4cSTDYLqcHwjX8
         woAlyUuppq2NL/tCx+IY7/9/g73W7R/J9xDxHtpsUx1a/EHkFrkd9FMKJzJu6FSz1UDU
         d/pUtYFhSnPSD7sbzKjSaE9O1sIZXLT3jLqNzqsUhkg+ls5jrtypiafcuaUbNrNX4Wqp
         IHQZmmFpus5TD28mwZnFttmhHCZhBfW1V3umQPkpOB5uOpRI/5vBeAmPj6U8YP3/X8iK
         TCV27AALlQJEDLNTB2sT6vw/D8UGalnG7jQT4Ew0e+GR82jrbzJCccmf4HjNGWE0JbqU
         GGxw==
X-Gm-Message-State: AB4q+uHoWE8admqU+AC9671Bejo859z5yd0QbYAHvLyUrB6MPn4beshD
	/InMpsNPYnU6Mpc2y3n270TSFoI8cicXS941O/1ZnWNxUITOC1ze9b/sZFTImmZUfNLBLdyi64v
	BBl0gnkKit6KBEA==
X-Received: from wrvi2.prod.google.com ([2002:a5d:5582:0:b0:4ec:ed4c:b619])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a5d:5f48:0:b0:4f1:6f40:9604 with SMTP id ffacd0b85a97d-4f16f4096edmr16722309f8f.8.1798720643244;
 Thu, 31 Dec 2026 04:37:23 -0800 (PST)
Date: Thu, 31 Dec 2026 12:37:11 +0000
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231123714.2399307-1-smostafa@google.com>
Subject: [PATCH v4 0/3] dmaengine: qcom: bam_dma: Fixes for unbind
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, tyler.baker@oss.qualcomm.com, 
	Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"

On Lenovo Mini-x Gen 10 (X1P42100 based) I am using VFIO-platform [1]
to assign the QCE/BAM to VMs.

During unbind:
echo 1dc4000.dma-controller > /sys/bus/platform/drivers/bam-dma-engine/unbind

I see a system reset quite often (SError), looking more into this,
that seems to be related to runtime PM, with those fixes I don't
see that anymore.

[1] https://lore.kernel.org/all/20261024161902.2093581-1-smostafa@google.com/

Changes in v4:
v3: https://lore.kernel.org/all/20261209125839.203681-1-smostafa@google.com/
- Handle error case of RPM reported by Sashiko on the last version in a
  new patch.
- Update the comment in patch 2 based on local Sashiko run.
- Collect Tyler Tb

Changes in v3:
v2: https://lore.kernel.org/all/20261023101536.3965344-1-smostafa@google.com/
- Rebase on 7.4-rc1
- Collect Bartosz Rb

Changes in v2:
v1: https://lore.kernel.org/all/20261020180804.140766-1-smostafa@google.com/
- Collect Frank Rb
- Drop call to pm_runtime_dont_use_autosuspend()

Mostafa Saleh (3):
  dmaengine: qcom: bam_dma: Take a PM ref at remove()
  dmaengine: qcom: bam_dma: Do not touch remote BAM in remove()
  dmaengine: qcom: bam_dma: Handle a failed resume in remove()

 drivers/dma/qcom/bam_dma.c | 37 +++++++++++++++++++++++++++----------
 1 file changed, 27 insertions(+), 10 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

