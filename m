Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821160;
	b=Kf7Kt8Urgdru+7DoueRE6QAE5STYJZgaqTk0kOMuCQYLpxQIbSt2kni19qFkM4vYh1Co
	 OLC9XsWreCdDp7spKVKl2fkbu/AlGL2/mac9UbeIJI0QpISwigOCkBMDeMkNiCb3UcUL9
	 5feLFiluDEVNM+uoNrLD0ExB/XoabOjG1QyU/HwuEyIZaS9n7ZmosXRDjXcCZ+ZS4hqIy
	 62cyPHWkABRo3V3dJLCH0nBwt8Cr72S6Z6kag8JiPbO9Qjak85egcyVqPB+0KrrvKp+Wn
	 EvAt86IEopETcXEufcrqadT3jDvcVrswdiyubB6b4AEYHsnw9ML9sOBJ0RdwNhfsBFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=kndwIWgr/cCgjqe+zxK+iuKrNlsXE3YuYuE4ZKdKTXY=;
	b=Ly8fIGnZfXSEpcifwjplmWNYZEkHW9WC01slToRi69taxKAXy71Qz7aFLhr6aIwHSlu6
	 2qCCEHDY3TBtVu7FHpPI5y3DZkbzBC+EBNblRwLZfY1HMwc1kkejcqQkhfrURnW/5Bac9
	 7nvqN+3qGDniD2jIPOpwZfmPUdRq7ahQjis51rtct1dqJeiPVMcxFtCrd7orVehJAC7aV
	 Q7qLnw+Ryetlp8MZ+Tiv/WJtnhFfg08oakYB+gUmbOvI1IoppmcJcLT5K0+COpudFr4Fm
	 iAydURp1b1OZCcK0/XeqZUEK9VIAIVfb7FijUzACTwE8xtXgIHfUAKwUwnZJk9G7kWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZDS3Y8n+;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B47B606A33C
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 12:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B47B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZDS3Y8n+
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a1f03f2e8aso7823415e9.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 04:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796821158; x=1797425958; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kndwIWgr/cCgjqe+zxK+iuKrNlsXE3YuYuE4ZKdKTXY=;
        b=ZDS3Y8n+/u5Mla+qrPmDJ5j7y/cWVT+vMK4oUZa2ty6EKIWw2mWK0Py78sXuOYu+p5
         noKt98vYM3l2vfWuV+BaRQiCLXUaAlESdOR3WKF3q/KpBMd6gYeAzJXgnvqBqXkMDmC2
         kxDV60NStEtYijUoaNPB2bu5yjZO/xDdrFl0zbK+JJNxdErc99OXmBShTZXfK+5EFScr
         2vwLtzosxF1+qrXx14Um3kuZDX2P269+sxyrYqTbZsILwAXPmLEXiC92cqy2bGhH+Gb7
         gXMAJjGa2DJLaureXUD9fI3AAw1Fbi8CkobggGa+FNVBbTB/12s5fJqz7+4Ey7Hy0upe
         wmJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821158; x=1797425958;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kndwIWgr/cCgjqe+zxK+iuKrNlsXE3YuYuE4ZKdKTXY=;
        b=Kcjs6EbRdPBo+bpkD4spRem7C2O9J4nqlA++ST1MmVtstwkN5+GFiS6jBYjIV90QFe
         uWTJpsAtU24tV6O2HZ/CwwL8fDIhHHitrjhtuRRIJx8fsHuOlFtZDXa4z7MbSmuOKmST
         iy+jB9P33EXXamI4drVla4BAuW75sjxtcrvDCkFLXFRK57qYE9CJDRFUAbjDdABrOj7u
         bAKb1XzE+e+2cPSojK7b9lUz31yfvx3ziwrxAfxOgCMTgLrYMZj++M8FwnpDWgEK21kX
         tfLV1HI5BWemIxEmxxwYecyiiGyNfTtOPyDhtGUokXfiC8trrcDx8xwY+3nPExh0q5K3
         Olxg==
X-Gm-Message-State: APuU4Z9x7NIBNDpGwvXa4kIu+xm5VM8fkpRU/og4Fer4MBAlk/Y+/yZl
	AlVKo1HbNflqxzk4XqQ+QHWfBK44PuHfMjail3j5FeuoPdop+rTF/fHrhCld5QH2HbJBgiyU4gn
	/6jLJW+7n2VEpeQ==
X-Received: from wmwb7-n1.prod.google.com ([2002:a05:600d:4447:10b0:4a1:d0e3:1e1c])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:46d0:b0:4bb:c9f8:adc with SMTP id 5b1f17b1804b1-4bc0ecc56efmr57880905e9.1.1796821158513;
 Wed, 09 Dec 2026 04:59:18 -0800 (PST)
Date: Wed,  9 Dec 2026 12:58:38 +0000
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
Message-ID: <20261209125839.203681-2-smostafa@google.com>
Subject: [PATCH RESEND v3 1/2] dmaengine: qcom: bam_dma: Take a PM ref at remove()
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, Mostafa Saleh <smostafa@google.com>, 
	Frank Li <Frank.Li@nxp.com>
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
2.56.1.987.g2ec0ab4260-goog

