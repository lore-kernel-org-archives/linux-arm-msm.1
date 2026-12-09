Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821161;
	b=e5MZBfI2lhgiMIHAEQP1b1aTIMTGqcTErZqE9TjWYWB3OaLdkm1SWQq/Jfe3n4W5Ma++
	 DiWqvWJ454cvJH6RUMO+iOeAQWrAIc4CpEkcZClYWa/07ivmRTZfZoIWhFWqmDyG9w3go
	 AJhAmoBBc2PF+FPMtYrEkYBXA9UxILBkAiaKouuCoW6GQdKK8QUt3yMr+3BxfJFJ0Yz+W
	 rQJ17N1RUItBsXzWKy9t6pCpg0v84pxw7RtyiKUogr8ZNNALjBTFkExbak04UJrjsMdIZ
	 pd2+LJm73RG0U4Eb9p+zIb7uqkDfVlWVXDFdz6NMGqavUcuRp66XS+Z+MWGOWPty20g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=466VBMLufopA+NemMzVbujQs2Ak8DiG6oJkvjO3dTtI=;
	b=dH6Spxhb7Ti1gNH0/UJMMF5Ma4AaE+bWFOp36oB34fAdLP0ki1jcjU9mzv5dAmhsi9Am
	 UPXs3wnblQFKkZ0G+935LtNMmLQo5+NPXwYt8IVORp2kEDDEJwjuQBGKpf/v9HHEVTH4d
	 j4uKm0jMb2qmcWgGzB96XkUiyQucIzwnlBLQa0I3zNoX1u0DZAdgqDIil90iCfKBuopY3
	 oeSAtZ1VGnWQECK+cEDLBm1/7hC1+rgyuKpjACCX+XH5e3KZXKS7qzk9JPNcZ1H4CAPfH
	 mgiGBjEDKMY3dekuK57VgQ+86RLpMxI3eEcmvnpRnanEpGC5hm9rRuUFATCf8vfiKOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jBiheAt0;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D46606A33B
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 12:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D46606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jBiheAt0
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-492b5408dedso684360f8f.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 04:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796821160; x=1797425960; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=466VBMLufopA+NemMzVbujQs2Ak8DiG6oJkvjO3dTtI=;
        b=jBiheAt0m1xBNl/WdELfqfCC0aExb39da5ANWngQIAd/A5S7zREgFjewLAK9u08tQT
         w005rUHmm7TU8oivKAQApRWBSSmZyGAEfjv963k/QDvfFQvyPSa/1FEU62fgl8GNOnsv
         UEOlAUrgK6ENlHzG1qVmlNT66us56xxuYrziNGE9dsNvxcw1IN9P+8g+0nY8ZkH8/So8
         JUsg0FfxcmuaqpJQDHHnQqz+4y7YgPrpmDTAsuhe2mXUKcDTYQuYva/smqn3yvqmxfjo
         xOmVcqJncTl6vgl7M25q5qXrgCqTmATByOBndjtMwXzjuCm5pdTtnaRGKW3vhN5YcnVB
         elsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821160; x=1797425960;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=466VBMLufopA+NemMzVbujQs2Ak8DiG6oJkvjO3dTtI=;
        b=r1XQv+NX+7dIA5ZNPktZcDQ9VXnvTtp/eeLB9sLdOJlWMSg47+1N57OceoWigGvM4f
         osQekrcWhl6slycksUqnZyM+F2hfbelXR2sIP9UnblTR+nK/eQulDF9zvYk9DYUY+GQw
         8hGncMb8DRFMpAhC0QhOYNwMnW3tbvLGnZCnbOWpDn4BcR5OjK1Ig6XLJ6n0LOOQDv6O
         ca+KgdzFCFlx/9hHdP45D+EY/VCEW1ePMfAQUD6neQS/LDicIPcYHFsIDZYPwt+tukNz
         0v0nsW2FP9IxxU7WeXX+uMeAK/wEodLgU6KPMAPpeSil0k0tqcksgdypCLPuB5HtqlTj
         nuIA==
X-Gm-Message-State: APuU4Z82YGg6DMjyoXbgKOjswfPWdR/kCFk83bcZpz8aox5hsVDzpscg
	zFjwHdLMc/K4kQR2EHnCeh0K1co8CsC7VegvPE6vIDnffg2nc+57GMhJTwVxNimruQcvgftgqE9
	hWkJJOj4PkMbIFA==
X-Received: from wmbel23.prod.google.com ([2002:a05:600c:3e17:b0:4bb:5e69:8177])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:8b17:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bc0ed2ef02mr51435135e9.22.1796821159472;
 Wed, 09 Dec 2026 04:59:19 -0800 (PST)
Date: Wed,  9 Dec 2026 12:58:39 +0000
In-Reply-To: <20261209125839.203681-1-smostafa@google.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209125839.203681-1-smostafa@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209125839.203681-3-smostafa@google.com>
Subject: [PATCH RESEND v3 2/2] dmaengine: qcom: bam_dma: Do not touch remote
 BAM in remove()
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, Mostafa Saleh <smostafa@google.com>, 
	Frank Li <Frank.Li@nxp.com>
Content-Type: text/plain; charset="UTF-8"

Unbinding the crypto BAM through sysfs on X1P42100 resets the board.
bam_dma_remove() clears BAM_IRQ_SRCS_MSK_EE unconditionally. For a BAM
that is controlled or powered remotely the register may not be
accessible: the clock and power of the block belong to the remote side
or to the consumer of the BAM, which is why bam_init() already avoids
every register access for such a BAM when the DT provides num-channels
and qcom,num-ees.

The write is also unnecessary. On a remotely controlled BAM the driver
only ever sets per channel bits in the EE mask, in bam_chan_init_hw(),
and bam_free_chan() clears them again. Both run on behalf of a
consumer, which keeps the block clocked while they do.

Skip the write for both kinds of remotely managed BAM, using the same
condition as bam_init().

Fixes: 5172c9eb89d4 ("dmaengine: qcom: bam_dma: add controlled-remotely dt property")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/dma/qcom/bam_dma.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index a500e518e149..3056fa20d29d 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -1407,8 +1407,15 @@ static void bam_dma_remove(struct platform_device *pdev)
 	dma_async_device_unregister(&bdev->common);
 
 	pm_runtime_get_sync(&pdev->dev);
-	/* mask all interrupts for this execution environment */
-	writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
+
+	/*
+	 * Mask all interrupts for this execution environment. A remotely
+	 * controlled or powered BAM is left alone: it may be unclocked, and
+	 * the only bits this driver sets in its mask are the per channel
+	 * ones that bam_free_chan() cleared.
+	 */
+	if (!bdev->controlled_remotely && !bdev->powered_remotely)
+		writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
 
 	free_irq(bdev->irq, bdev);
 
-- 
2.56.1.987.g2ec0ab4260-goog

