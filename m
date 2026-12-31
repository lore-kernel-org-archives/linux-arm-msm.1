Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720646;
	b=avoeXRTYa76iajCozYUJ4w2jbTiUm00+YHbFzraT/CcfoxrV8RUUX+WcoT7X0HnQNijJ
	 FgzLxOP6JBW683VVgAZqt6WvCq1qHZtDBV4V3mKDIgZz3ElUxn7QYjzvSKhPLBEAMF5as
	 GJORJ/z/bvsxuNE15YvXS4i4GQFwo8xF+/yDnOP13Z/aSkJV3SMQVl56DQzgb+mCi3LIA
	 XGCXS5uj0YSbo+TecDgviVkesX68V6LXlS45F9Lv05o9X2aQEwJDMdiB1VT2rbMWZhEIs
	 ONNgy1P/l4jouLBmXxWu8L9JOX1+Q0s8giE2MvECSrTRYKsxzFAq8sUZ4LR6hqzxdBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6IiQtdDxtT/Y3BQPdGXnF/fsmoegpLLtl7VW4OPrNws=;
	b=MRhVQSyx4VNkwECBPZHb+nvhp/mG8z1kz85pJtnPF7we+wlSevWeeX97SjZmJT4D6n1E
	 N1zEsvotif2n0l/S/5ubIEN6Wo74Bw2b+fvNi1I+h/RuH0L9MA0HzVUTYqwi9drHX3qQC
	 Pvn59KyMQUVXzSxgh/lpjHvZwvYnoqwH0e02gyf34zaSV7wSrDay4CV1O5GBACHYi2prD
	 2DhhjtGEaFZeDtuCbcfLxRRydc7XHSktixp7eY53mFwLPjs5cH40cxMRz/KecfJ939Urf
	 y5aaCeVy/bydMz+6zjRmXIZpAH9MH+VcDQCvID66uIwCQQvpmlcFRfwurbTy6bL/FYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n8RkbCNM;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38425606A689
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38425606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n8RkbCNM
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4efa931300eso6645209f8f.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798720645; x=1799325445; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6IiQtdDxtT/Y3BQPdGXnF/fsmoegpLLtl7VW4OPrNws=;
        b=n8RkbCNMNX9ad/szMGXjfFsmrPDIy5wxeBaYS4bJX686uTTY7XBPGIKPOzFdzDNIe/
         Y0ocVSs59o5IjXXt44JA/B7nG0smjUaUwbvp4L4Foz+QrRALkjkNV2dZxg1djpBhqffM
         gZ1vVrZLsHkGuiqRtYfuK/uiKF9CU2LsgEVdWf0Y4tS0I52KZDduDxEzDA8RArEBb+zg
         C7hwPD/mr7Y0Of/8Rg56swIz48WWybyJkvNq3uHYf1r49Sghn23MbT00tNKFuHzoEBEr
         ulWELQbLnkXFj7PMjvWBzC/+s1ce2DpQTtkCZiH5r+gqhw0DjvGry2Hxr/ZxDReoF1vB
         X4TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720645; x=1799325445;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6IiQtdDxtT/Y3BQPdGXnF/fsmoegpLLtl7VW4OPrNws=;
        b=TJxeOKBjCZEiwgpdio5AjHS3vNyrzVdHctt4bgxX6e6gT7T+UEK22dHOL7elLOQVfl
         eb3svbQ45JwVx6/fSkgq1Lr0xF3KKmNe8bVL8B4m9xLmSLNeWS9kyL4zRFHZ8nmaGJDV
         zWWTwMKGYKbmUbeTIecwfEuGm1erS74oeQFntwc5IEXmtEFRL5u4R3LteMIna3svV2op
         FOio8UHB7K4aba/iPp7ULU8X+DQajjR8DG43PFoF35XYpdqe4eOp7Ky7tlW39jFCi6eo
         hJZBGuzSryY4pRpcVEsMHRN7AjwynRIEuUgbIYUwU/RNz+YIeh8qXD/ebOatm8jvjkIT
         ewGA==
X-Gm-Message-State: AB4q+uFR0+/5nsIikjhHbUBxamU2jbXZtR6Pd0+F6mgLN236MSvob2Fy
	3pUFY7tfh+7AhtTUTZz37klfr3sZQjn8PVeTfIsZn2Dw1OkwsWh5QIuToRJbVJRE1odWLljbZ8m
	IjBKh+QuQQB/tug==
X-Received: from wmsl6.prod.google.com ([2002:a05:600c:1d06:b0:4bd:c0c0:2cd0])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:8b74:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bdcf8958e3mr424777485e9.5.1798720644449;
 Thu, 31 Dec 2026 04:37:24 -0800 (PST)
Date: Thu, 31 Dec 2026 12:37:12 +0000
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
Message-ID: <20261231123714.2399307-2-smostafa@google.com>
Subject: [PATCH v4 1/3] dmaengine: qcom: bam_dma: Take a PM ref at remove()
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, tyler.baker@oss.qualcomm.com, 
	Mostafa Saleh <smostafa@google.com>, Frank Li <Frank.Li@nxp.com>
Content-Type: text/plain; charset="UTF-8"

bam_dma_remove() calls pm_runtime_dont_use_autosuspend() and
pm_runtime_force_suspend(), which on a BAM with its own clock disables
bam_clk, and only then writes BAM_IRQ_SRCS_MSK_EE and terminates the
channels, touching registers of a block whose clock has just been
removed, causing the board to reset.

Sashiko(Locally) also reports, it then calls clk_disable_unprepare()
on a clock that runtime suspend already disabled, which can trigger
"already disabled" warning in clk_core_disable().

Hold a runtime PM reference across the register accesses and the
channel teardown. Once the hardware is quiet, disable runtime PM with
the device still active and drop the clock exactly once, balancing the
clk_prepare_enable() in probe.

Fixes: 7d2545599f5b ("dmaengine: qcom-bam-dma: Add pm_runtime support")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Nord Ride Embedded
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/dma/qcom/bam_dma.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index e62e411dc8f8..a500e518e149 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -1403,12 +1403,10 @@ static void bam_dma_remove(struct platform_device *pdev)
 	struct bam_device *bdev = platform_get_drvdata(pdev);
 	u32 i;
 
-	pm_runtime_dont_use_autosuspend(&pdev->dev);
-	pm_runtime_force_suspend(&pdev->dev);
-
 	of_dma_controller_free(pdev->dev.of_node);
 	dma_async_device_unregister(&bdev->common);
 
+	pm_runtime_get_sync(&pdev->dev);
 	/* mask all interrupts for this execution environment */
 	writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
 
@@ -1428,6 +1426,8 @@ static void bam_dma_remove(struct platform_device *pdev)
 
 	tasklet_kill(&bdev->task);
 
+	pm_runtime_disable(&pdev->dev);
+	pm_runtime_put_noidle(&pdev->dev);
 	clk_disable_unprepare(bdev->bamclk);
 }
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

