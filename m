Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445422;
	b=WQHN0jztLHcMXMWmAy2VGDpyayoX8wq6JNg0solfB5rr8V/sMGd/iDY9/9gZtyR2mALs
	 jkfFtGJLGXUJ+nTf2ubp6v2tkfC8gJHDLR9bxjDPBUQmK5/qr9++O1lzVdpmOF1o76tcp
	 ezHRCoSNHTuKMiwHFylwHe2zMfPRdH/d0ouSVHCJm7bF8Qnl7JGd5qfIcJPResEwYcKu6
	 GkDGco34Udjb6t5nX30zvusP0FyA1ZvxnM2D5XBhAdYOqHcqvCVXoNk/3rqtBdKpa8+GK
	 Re6wfKDgMXHbJM0qSe3p4zoW4s7nQqrMFXilqvnjc13uhDWr77TJuerSddZoFvgon8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=iptBMjtV0bqO63ACrUaVv8pw/j8GgrVmh2opoeHYqx0=;
	b=NVhVVphvR8hnqvOsop/vV9JlaRs1V033jGDlSNSmCIP6yrCYz/3SVtqm6BUNTZodx7JN
	 qhah3Eo5f4WWMkP3R0o6+gS4/j0D3YCSuVUu2DLw8he20pfrlY+zwAHRtjwWegPhwzWga
	 BXlvbBdkf7t1bTxV1qejr1i+/llu4e5C3gfGtajCv3cVfH/4JKaHrWdowinCSjySvHsR/
	 FIHUlzcHD4funJBgLKMsWYf4bu6QvRVKuuTdpWV5wdkSWN8g2mPmaAoH+T9rnMLt53IQy
	 GjKd9Upu+uYb5LuIg9N6z4E3GWVvl7xal+wRPJzqxotpqRa9QAaMYRJggqUIssjMF2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F6r44vqd;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A64A606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 18:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A64A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F6r44vqd
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1383723dfddso2443089c88.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797445421; x=1798050221; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iptBMjtV0bqO63ACrUaVv8pw/j8GgrVmh2opoeHYqx0=;
        b=F6r44vqdAHdbieM3nlj+CU1LAz5LhgwjF3tdjgu/6NNNqZPQA7EgtqaRHiw0xuPP3d
         VwQ/5c6iULzHIvjOxpqDbJ0ZyopT/BLywrNC8ko5NzE4FmcMbNQhaTf4kvBOY3gWMr1c
         t0Ev7zP/R0kvnsms2L9WjaCwmxonmkFepu9BJP95sH5ZSF1wsqsXB2bV/xRlsEmIW2O3
         43B2oytWluqKUI1+M73RL1cxfcGDew04LoHRc31tpJZdsIhEZJK7GRUVdjBqsazXqAgi
         TDIQMUnbxOEABpzv4hgz4A3FhyMgPmarkkIRQ/WVZ3cmqeBWckoCGTnCEbPQiXK2nS2K
         zOpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445421; x=1798050221;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iptBMjtV0bqO63ACrUaVv8pw/j8GgrVmh2opoeHYqx0=;
        b=IBCgNlCJ0Q7g+E3OOfi+OXygl4VIepAoRco6xoS1JIbS3SqRCgBAkcnD6aSMNGop0H
         JhIrYjhUPD0BJoNwcPSSXoj2gmnxE4cFkaYVd4FNc/xbkCt/7YHPbJRPBNEfCSn7ZJ/e
         SkhtT09ygZjAP046cUYl6uQUjycY400GrlCZxyq64ioYaPtXYn8qqlxBF+J0yQi0md6B
         UnDr9cedozx/XFA9GV/E3b8832h3QzgktJt9RwSC7cGNGhUKkXPtEmw9oyBZGtA911BM
         Iv611aXpWRu73Rrrg1AX4c8SCUkj6QGDvnFexC8mpeS/r3/IUfbHUR9F3BtIfEhCmDvr
         qIYg==
X-Forwarded-Encrypted: i=1; AL+hErGjtLHim9IjkiJr5fu/KwlHFqJ/T5jUOMBo5lpnS667JABvwj6IAxZHfD8snUX8t3HXNJ2ROwyivMtuARxV@vger.kernel.org
X-Gm-Message-State: AB4q+uGx8RTZc2W0pKA7mmmGPsZQ9U1wv0Anhp13tGcHlX2/+dhZyMPk
	kEC7WPj/mBf2zTRvk48mVnm0we/AV3SA89ZHpYAT48jMkrglmnjrKhtod+NNH6ZBFYV20+RpjWW
	j6gUe2hy6kQ==
X-Received: from dlbqd24.prod.google.com ([2002:a05:7023:b18:b0:1b0:4179:ee84])
 (user=mrungta job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:281:10b0:1b5:8f84:57c1
 with SMTP id a92af1059eb24-1b8ed824bb8mr2741242c88.21.1797445420358; Wed, 16
 Dec 2026 10:23:40 -0800 (PST)
Date: Wed, 16 Dec 2026 18:23:34 +0000
In-Reply-To: <20261216182337.2106581-1-mrungta@google.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216182337.2106581-1-mrungta@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216182337.2106581-3-mrungta@google.com>
Subject: [PATCH v5 2/5] genirq: Allow global interrupts in request_nmi()
From: Mayank Rungta <mrungta@google.com>
To: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>, 
	Mayank Rungta <mrungta@google.com>
Content-Type: text/plain; charset="UTF-8"

request_nmi() currently requires IRQF_PERCPU and forces
IRQF_NOBALANCING. For global system-wide interrupts (such as watchdog
pretimeout SPIs), forcing IRQF_PERCPU prevents CPU hotplug teardown from
migrating the interrupt off an offline CPU.

Drop the mandatory IRQF_PERCPU check and stop forcing IRQF_NOBALANCING
in request_nmi() (existing per-CPU callers already pass both flags
explicitly). Because NMI handlers leave desc->tot_count zero, check
data_race(irq_is_nmi(desc)) in irq_seq_show() so /proc/interrupts
continues to emit per-CPU counts for non-IRQF_PERCPU NMIs.

Reviewed-by: Douglas Anderson <dianders@chromium.org>
Signed-off-by: Mayank Rungta <mrungta@google.com>
---
 kernel/irq/manage.c | 9 +++------
 kernel/irq/proc.c   | 6 ++++--
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/kernel/irq/manage.c b/kernel/irq/manage.c
index ec3ecb0e48c..365cf3bd257 100644
--- a/kernel/irq/manage.c
+++ b/kernel/irq/manage.c
@@ -2280,8 +2280,8 @@ EXPORT_SYMBOL_GPL(request_any_context_irq);
  * An interrupt line delivering NMIs cannot be shared and IRQ handling
  * cannot be threaded.
  *
- * Interrupt lines requested for NMI delivering must produce per cpu
- * interrupts and have auto enabling setting disabled.
+ * Interrupt lines requested for NMI delivering must have auto enabling
+ * setting disabled.
  *
  * @dev_id must be globally unique. Normally the address of the device data
  * structure is used as the cookie. Since the handler receives this value
@@ -2304,9 +2304,6 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
 	if (irqflags & (IRQF_SHARED | IRQF_COND_SUSPEND | IRQF_IRQPOLL))
 		return -EINVAL;
 
-	if (!(irqflags & IRQF_PERCPU))
-		return -EINVAL;
-
 	if (!handler)
 		return -EINVAL;
 
@@ -2324,7 +2321,7 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
 		return -ENOMEM;
 
 	action->handler = handler;
-	action->flags = irqflags | IRQF_NO_THREAD | IRQF_NOBALANCING;
+	action->flags = irqflags | IRQF_NO_THREAD;
 	action->name = name;
 	action->dev_id = dev_id;
 
diff --git a/kernel/irq/proc.c b/kernel/irq/proc.c
index 0c0df16de58..19b344db1ea 100644
--- a/kernel/irq/proc.c
+++ b/kernel/irq/proc.c
@@ -559,10 +559,12 @@ static int irq_seq_show(struct seq_file *p, void *v)
 	seq_putc(p, ':');
 
 	/*
-	 * Always output per CPU interrupts. Output device interrupts only when
-	 * desc::tot_count is not zero.
+	 * Always output per CPU and NMI interrupts, as NMI handlers only
+	 * update per-CPU kstat counters and leave desc::tot_count zero.
+	 * Output other device interrupts only when desc::tot_count is not zero.
 	 */
 	if (irq_settings_is_per_cpu(desc) || irq_settings_is_per_cpu_devid(desc) ||
+	    data_race(irq_is_nmi(desc)) ||
 	    data_race(desc->tot_count))
 		irq_proc_emit_counts(p, &desc->kstat_irqs->cnt);
 	else
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

