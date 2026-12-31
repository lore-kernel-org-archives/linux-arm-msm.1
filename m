Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720648;
	b=nkqzPyKCew5P6GgfKuBoi3+XeIrEMJ8rQdOinhM43DLi2Z0TmF5fFy4MrL9VZEcE7JYb
	 wyI/hP3GgguFxkHyUC14eHKPw8V5fLYIirJ1sHk91xKKlkjVWZuLOhkfCOrglncDubI+9
	 VSMq/BF3N7gwZX1WOR4gMY5CT3R1H9IDaCWyUoseyLXjJ+E4djcysjM/W0QdOP36gkMo0
	 a30lLOakUbZOP4/lF78FKcDckaoXr7DqDf8Y+Ncx+OSOzwNOThVIh2CzD/I6MpIS/wz2s
	 hBxvqHFNNja9IKruIjvjN349tgyRJve5aiK3J2yeYI0RPPdmiLUOftlRCYjR5/O2wUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wdJM10WZSGx1wR1Pjwzp/RjDfbs9sHt0n9fTrvgEkpo=;
	b=VOpK2QQViXPKkg8/0/QYRmxfzRvrCLwzXBk5fznAioL95Ccxg00t7DdvP45UxkjyARmi
	 bjVNhlJog4QtDLM6A4TvFSMGXpv+j4s/6wih/B/3Gezc+UsC7BKDaHg5NAvphkYhnewl8
	 VvukJ+JqEBrZfbE83aZpeBLtwlhfsk1Ou7+B6H6+dL2ZCrvprFubF4d0F+t7Dkx7/U63c
	 3MVM/fNMQVtRYpnXeqZpETPkcLDNt+NkOy8A57RdsZSac4SFTGba5NU55qTarfmOEHZSE
	 B1a77sphjFhNt9GnUE6Beb8JqzPjQEN8RGJQSlYsAWRKct0SH/Mo9Ba4ggpqLPDtvTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vt0vBmAc;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68585606A6A5
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68585606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vt0vBmAc
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4efda21ee5aso6297363f8f.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798720647; x=1799325447; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wdJM10WZSGx1wR1Pjwzp/RjDfbs9sHt0n9fTrvgEkpo=;
        b=Vt0vBmAc+QFtyHhAXazbx8FEeNxc8gJ9UvhT7eTIpPNY+PXWWdvoqRjcfFlWJKCEGn
         Zvl4HIfJCT7RqCkVrIjM/pTMzDVfrT3efdl1oA2Ykffagu5lUQWlTDCBjgSMtaWCLqNZ
         5axRY9k2IelmSCZmoBIvJsAVTP8RV1z0j6lk9QV6NcUbtJseQG0jlgJnFSei7HyRb18i
         YlCCtT8EYz0+s7+S0DZJwpfCYVEAa4YapFa/yPDZj+hlgT4j8NmyoRiWm78SgkRyiOvW
         nqsLRK5XBasS6/KLtqPx6PJlhQpTY4rVj6Hf2lZ5lcm6rvsivxZ44hXdFOxZL7b9uW3j
         cffA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720647; x=1799325447;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wdJM10WZSGx1wR1Pjwzp/RjDfbs9sHt0n9fTrvgEkpo=;
        b=A5C+NXB3RwNX+fYO259CM+AyTzdSmAIn8XvxbtE0/UTqP1cwzlCGcAIEVdXzBKN6Fn
         Vdt+DrE/pzUc8MfujLI6pljlgfkmdXvfBgxlejqDOxznEK0+qmhmA/js1Isj/oUuQkXT
         mms5oJ63dK6ZulokQ4Tb7jr/Q8fes0xOcK2c3I8FXEeeIL0VPBTro/Pxjy5x7xDhHNgK
         6MEM5a06f/YbBoc8sWODENTuJA6U3QVhsXODcmt6jDoJ7MO2nMrcdjLgGLMmm1ok2YA9
         YUSl2125SZdFTyqD4F+uY1kmnFctcFSNp79qCs/WZFvN4DkeXAPxw6mDn4o5JuHC3/fi
         PqdA==
X-Gm-Message-State: AB4q+uGnN5N2wW7Qf8myeD2Sw4jsoqxWyh/3kb4iiWcF5B3k6RnDIYQN
	TK5C28dK9fewmL+6ywl1aIIflUqcFBb3GZbZw98M/ialsGLKMz4fUpxuDttOAiSH4QPz6CFP1NP
	HQF2vQidVyZ0++g==
X-Received: from wrxk12.prod.google.com ([2002:a05:6000:4c:b0:4f1:67cf:6573])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4549:b0:4f1:4d43:28fa with SMTP id ffacd0b85a97d-4f14d432a7fmr21491131f8f.16.1798720646235;
 Thu, 31 Dec 2026 04:37:26 -0800 (PST)
Date: Thu, 31 Dec 2026 12:37:14 +0000
In-Reply-To: <20261231123714.2399307-1-smostafa@google.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261231123714.2399307-1-smostafa@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231123714.2399307-4-smostafa@google.com>
Subject: [PATCH v4 3/3] dmaengine: qcom: bam_dma: Handle a failed resume in remove()
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, tyler.baker@oss.qualcomm.com, 
	Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"

If pm_runtime_get_sync() fails in bam_dma_remove(), bam_clk is still
disabled when remove() writes BAM_IRQ_SRCS_MSK_EE and resets the busy
channels, which can reset the board, and clk_disable_unprepare() warns
about a clock that is already disabled. This has not been observed.

Skip the register accesses in that case and only unprepare the clock.
The channels cannot be reset then, so leak their descriptors and FIFOs.
Free the interrupt and kill the tasklets before the resume, so that
they cannot resume the device after the result is known.

Fixes: 7d2545599f5b ("dmaengine: qcom-bam-dma: Add pm_runtime support")
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/dma/qcom/bam_dma.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index ed2261b5520a..fb4befaf896f 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -1401,12 +1401,24 @@ static int bam_dma_probe(struct platform_device *pdev)
 static void bam_dma_remove(struct platform_device *pdev)
 {
 	struct bam_device *bdev = platform_get_drvdata(pdev);
+	int ret;
 	u32 i;
 
 	of_dma_controller_free(pdev->dev.of_node);
 	dma_async_device_unregister(&bdev->common);
 
-	pm_runtime_get_sync(&pdev->dev);
+	free_irq(bdev->irq, bdev);
+	tasklet_kill(&bdev->task);
+	for (i = 0; i < bdev->num_channels; i++)
+		tasklet_kill(&bdev->channels[i].vc.task);
+
+	/*
+	 * If the resume failed the channels cannot be reset. Leak their
+	 * descriptors and FIFOs, the BAM may still use the FIFOs.
+	 */
+	ret = pm_runtime_get_sync(&pdev->dev);
+	if (ret < 0)
+		goto out_disable_pm;
 
 	/*
 	 * Mask all interrupts for this execution environment. A remotely
@@ -1417,11 +1429,8 @@ static void bam_dma_remove(struct platform_device *pdev)
 	if (!bdev->controlled_remotely && !bdev->powered_remotely)
 		writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
 
-	free_irq(bdev->irq, bdev);
-
 	for (i = 0; i < bdev->num_channels; i++) {
 		bam_dma_terminate_all(&bdev->channels[i].vc.chan);
-		tasklet_kill(&bdev->channels[i].vc.task);
 
 		if (!bdev->channels[i].fifo_virt)
 			continue;
@@ -1431,11 +1440,12 @@ static void bam_dma_remove(struct platform_device *pdev)
 			    bdev->channels[i].fifo_phys);
 	}
 
-	tasklet_kill(&bdev->task);
-
+out_disable_pm:
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_put_noidle(&pdev->dev);
-	clk_disable_unprepare(bdev->bamclk);
+	if (ret >= 0)
+		clk_disable(bdev->bamclk);
+	clk_unprepare(bdev->bamclk);
 }
 
 static int __maybe_unused bam_dma_runtime_suspend(struct device *dev)
-- 
2.98.0.rc2.307.g244b56dba8-goog

