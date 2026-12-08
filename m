Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720568;
	b=Wiv/U+RJs9bpQzOyncytWNtcgxxyMhG7l12pqnXBoCnLZOyR/HrUwMkrsspGMPxFiJnP
	 T08om71JbDqljat5wXIcN8E7t8fqZmUNp6FIveWGrYky8J2dYcsFvKIRH8hL1xPZ1h49G
	 9tc2bsZ7TtpBt1MtEQOmI0+ZEH5L+Vv4BOvXoGPpW4naSb8hRjAmu8peCJkYp42MH28ud
	 QIc1DnQjZraEcnMGdbN9UCHrpm4U8Rs7rDgAVh+iV4LSgxMOtDfdCtf4nvWlTxVwwEN2h
	 mDC4VvNzMkPtrSfLTk0Gxb8KQBx1VaYQNEd/PAqS7pKYsUe0dvcnUl+OwpO5sktpulQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=e/6UqcMX5oJ90rcKfp7fn8ynVWU3q5GwrwEmlbqQdOc=;
	b=HIfMKOxTc7+ZtO53RIYOsXWW/FvulwcviSFt3+VsYuS+Dj/ht4thAiM/3btq9cKPoqRN
	 WtxG6ecbqeKWBmZSJGHkyRvNUhglVsMYRx6RTEcM12e/2LvyZA6JCC+d+UMUDVs9FSGIs
	 +xfAviZBlX79/EQ2RUpEXHAeSPCe0vYd8GSvqF5bM8Bsm5yI/Q5Wq12iSgs8+GREh5YK5
	 UOmW1WuKzeJPrRtYZqQUNWiSJgGPdyLbU0xgLkGuU5IZazsKOB/UyTxDFRMfF92Tbh841
	 rDn13pmYD+CMrsAtvv45kTgpzfWXLX3yT0ojD1lSv/QrIdlk2nwwsISiIVlzDJSuFsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hRO5mim9;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A00D606A334
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 09:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A00D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hRO5mim9
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38190551625so5790923eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 01:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720567; x=1797325367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e/6UqcMX5oJ90rcKfp7fn8ynVWU3q5GwrwEmlbqQdOc=;
        b=hRO5mim9DFdzfca9xIPqCgcJsediQaVUobB/WRGhS5YFHtBOws+d5xR7V/TtP5D0bk
         +Uzo4sdYfkoHy0ZxoqjPh4Fnh5pYL7mrdFzJlD7WJcI8oUlOpYjSEp5BtXjrkmYQvSS8
         rewzSU/ncLXl9gw3JH4B3laBblI3z1f6qJsyKmw2EJVPQdX/BqIEs8sQXsBMVQJHV2dZ
         6SjmrKHzj5R61+MondFM2dLODcfnrBL9MVU1Rox4LnmnR2OQxCHCUjhYmO5PHZzwnmkJ
         2Oyf59v9CAfvtHNhiWECkTW5SRGTnOuD3/uvo4iobe15aC3EdcZCw/4cHdieMAa99Fer
         CgqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720567; x=1797325367;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e/6UqcMX5oJ90rcKfp7fn8ynVWU3q5GwrwEmlbqQdOc=;
        b=vKsjLR+/kS8q2IcTuNLF0P/WqZ8vyYWdLZNkQvqWPKXK9oxVN4+7d9yBWkWw7cOLIk
         J5gQOdubT+1FapXzBiIFa4tV6/UmGAQL777+7CY8apR53hZL6ZJjyNplUhKOc0RKfobD
         /oyMKVc8ElpC/LFy7jYQeRgc5gn445ohEGTcfKVTVlZzM1njQIXG71ZleXBh5D9+xi9Q
         +snl75zxQ9tS2dmVmklp1fN8CiuUI4eBI2694A8r1J1AvcK4VupremVcPAGana1KmxFt
         Y4zQv50RgCB5x+beIbHSTCGg4N+4xmUE2rQnGjOangkoI6SwMQ0FMdlC8793di2abcm3
         uzPQ==
X-Gm-Message-State: AB4q+uGrWEpdu+WL4dj3Dk2N5RJwBI9SLDcnEerXq5n10AiyZV0LQAAo
	DCBANW/4oO1sOF5NdJ8n+jWfKtfBCRUTr7cqvcUeigeaEdWjpOuYdbuE
X-Gm-Gg: AZFdTZeoSooGtWRkfCPu0l/KpYfgxON2xmEW0TUU4+WFvUDGrBV2P7LVjPQ0kd4y8K4
	++xwtT+1M5d/H6bTqkWfyMEP/UUOMo5Bs7HP4MnF9+36/lKeQ4hVQHfQd2LALwlI+Y85XsqwU5N
	X2d0gNXyBISKw7y2sK5waDSOyjdiPv4tkf/5d3uJUcXOxcT2I36H4+5zdG5QDxwTPFmAnboy5pl
	JdFNRJ5Zl/7GSucVyX6cmRPV+Kdzi/SiqcHUZQRQ46MlpASrjweDOSLikLrsON7bAd/pe43UTRO
	BVwzOQvHUQeVqEkR2qmURr79NTICBp/9b6FHrNr3/XVULSmIUd1jFvbi6plLElEeo/93G1UlA7X
	ijrbxrEjkfFZBFiRL+lw2y3gzkEyy3Y0IKh9XZvN6R3NiEkfMF/7qBDqmNulVbAzpK3nDq93HAY
	TlSaF81LGUZBGQJ6L+9T3O6BL5efhE1a2w+zDr0gOYYnctDnU6pzkZ/Ytvuk0H1Kb1cXzkf2NID
	LPBbNxxnf7jv8In/yg7lpkkwyXKn1nj1BujaEV7/HFUP1j4RQiAJqTJkzpzSQGIYMaDz2sGHv0B
	YX3rZlLVVghMi7opmTmgJTMtNT+Gg/QKq+O9GXTiEdWUvUVFh1PHJtxRZuPJ4A==
X-Received: by 2002:a05:7300:430b:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-387521e1bcemr18163437eec.30.1796720567204;
        Tue, 08 Dec 2026 01:02:47 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm46059854eec.16.2026.12.08.01.02.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:02:46 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: lee@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	quic_adharmap@quicinc.com,
	sameo@linux.intel.com,
	shanshanzhang711@gmail.com,
	baijiaju1990@gmail.com
Subject: [PATCH v2] mfd: qcom-pm8xxx: Use raw spinlock for SSBI regmap
Date: Tue,  8 Dec 2026 17:02:33 +0800
Message-ID: <20261208090233.214120-1-shanshanzhang711@gmail.com>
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

The PM8xxx PMIC interrupt controller is a regmap whose .reg_read and
.reg_write callbacks go through the Qualcomm SSBI bus.  The regmap is
created with .fast_io = true and without .use_raw_spinlock, so it is
protected by a spinlock_t; the SSBI bus serialises ssbi_read() and
ssbi_write() with another spinlock_t; and pm8xxx_config_irq() takes a
third spinlock_t, chip->pm_irq_lock.

On PREEMPT_RT all three spinlock_t instances are rtmutex-backed
sleeping locks, but they are taken from atomic context:

- handle_level_irq() calls the irq_chip ->irq_mask_ack callback with
  the raw desc->lock held, and from hardirq context.  This leads to
  pm8xxx_irq_mask_ack() -> pm8xxx_config_irq() -> pm_irq_lock, the
  regmap lock and ssbi->lock.
- request_irq() -> __setup_irq() -> __irq_set_trigger() invokes
  ->irq_set_type while holding the raw desc->lock with interrupts
  disabled.  This leads to pm8xxx_irq_set_type() ->
  pm8xxx_config_irq() and the same three locks.  __setup_irq() itself
  is not modified; it is the caller that makes ->irq_set_type atomic.
- ->irq_unmask is called with desc->lock held as well.

Taking a sleeping lock there triggers "BUG: Invalid wait context" /
"sleeping function called from invalid context" on PREEMPT_RT.

Convert pm_irq_lock and ssbi->lock to raw_spinlock_t and switch the
regmap to use_raw_spinlock, so the whole chain uses non-sleeping locks.
Register the PMIC IRQ handler with IRQF_NO_THREAD so that it runs in
hardirq context on PREEMPT_RT as well: it only reads the PMIC status
registers and calls generic_handle_domain_irq(), so it must not sleep
and must not be force-threaded.

pm8xxx_read_block_irq() uses raw_spin_lock_irqsave() to keep the
locking discipline of pm_irq_lock uniform.  The lock is shared with
pm8xxx_config_irq() and pm8xxx_irq_get_irqchip_state(), which are also
called from process context; taking it with interrupts disabled
prevents the hardirq flow handler from preempting a lock holder on the
same CPU.

The critical sections only perform MMIO accesses and short udelay()
polling, which is valid with interrupts disabled under a raw spinlock.

Fixes: c013f0a56c56 ("mfd: Add pm8xxx irq support")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

---
Changes in v2:
- Capitalize the subject line (Sashiko AI review).
- Register the PMIC IRQ handler with IRQF_NO_THREAD so it runs in
  hardirq context on PREEMPT_RT as well (Sebastian Andrzej Siewior).
- Clarify the __setup_irq() call chain in the commit message
  (Sebastian Andrzej Siewior).

Link: https://lore.kernel.org/all/20261207065439.18991-1-shanshanzhang711@gmail.com/
---
 drivers/mfd/qcom-pm8xxx.c | 21 ++++++++++++---------
 drivers/mfd/ssbi.c        | 12 ++++++------
 2 files changed, 18 insertions(+), 15 deletions(-)

diff --git a/drivers/mfd/qcom-pm8xxx.c b/drivers/mfd/qcom-pm8xxx.c
index 0c3634f46cf3..2be2e65cbd43 100644
--- a/drivers/mfd/qcom-pm8xxx.c
+++ b/drivers/mfd/qcom-pm8xxx.c
@@ -70,7 +70,7 @@ struct pm_irq_data {
 
 struct pm_irq_chip {
 	struct regmap		*regmap;
-	spinlock_t		pm_irq_lock;
+	raw_spinlock_t		pm_irq_lock;
 	struct irq_domain	*irqdomain;
 	unsigned int		num_blocks;
 	unsigned int		num_masters;
@@ -83,8 +83,9 @@ static int pm8xxx_read_block_irq(struct pm_irq_chip *chip, unsigned int bp,
 				 unsigned int *ip)
 {
 	int	rc;
+	unsigned long flags;
 
-	spin_lock(&chip->pm_irq_lock);
+	raw_spin_lock_irqsave(&chip->pm_irq_lock, flags);
 	rc = regmap_write(chip->regmap, SSBI_REG_ADDR_IRQ_BLK_SEL, bp);
 	if (rc) {
 		pr_err("Failed Selecting Block %d rc=%d\n", bp, rc);
@@ -95,7 +96,7 @@ static int pm8xxx_read_block_irq(struct pm_irq_chip *chip, unsigned int bp,
 	if (rc)
 		pr_err("Failed Reading Status rc=%d\n", rc);
 bail:
-	spin_unlock(&chip->pm_irq_lock);
+	raw_spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
 	return rc;
 }
 
@@ -105,7 +106,7 @@ pm8xxx_config_irq(struct pm_irq_chip *chip, unsigned int bp, unsigned int cp)
 	int	rc;
 	unsigned long flags;
 
-	spin_lock_irqsave(&chip->pm_irq_lock, flags);
+	raw_spin_lock_irqsave(&chip->pm_irq_lock, flags);
 	rc = regmap_write(chip->regmap, SSBI_REG_ADDR_IRQ_BLK_SEL, bp);
 	if (rc) {
 		pr_err("Failed Selecting Block %d rc=%d\n", bp, rc);
@@ -117,7 +118,7 @@ pm8xxx_config_irq(struct pm_irq_chip *chip, unsigned int bp, unsigned int cp)
 	if (rc)
 		pr_err("Failed Configuring IRQ rc=%d\n", rc);
 bail:
-	spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
+	raw_spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
 	return rc;
 }
 
@@ -333,7 +334,7 @@ static int pm8xxx_irq_get_irqchip_state(struct irq_data *d,
 	block = pmirq / 8;
 	irq_bit = pmirq % 8;
 
-	spin_lock_irqsave(&chip->pm_irq_lock, flags);
+	raw_spin_lock_irqsave(&chip->pm_irq_lock, flags);
 	rc = regmap_write(chip->regmap, SSBI_REG_ADDR_IRQ_BLK_SEL, block);
 	if (rc) {
 		pr_err("Failed Selecting Block %d rc=%d\n", block, rc);
@@ -348,7 +349,7 @@ static int pm8xxx_irq_get_irqchip_state(struct irq_data *d,
 
 	*state = !!(bits & BIT(irq_bit));
 bail:
-	spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
+	raw_spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
 
 	return rc;
 }
@@ -482,6 +483,7 @@ static const struct regmap_config ssbi_regmap_config = {
 	.val_bits = 8,
 	.max_register = 0x3ff,
 	.fast_io = true,
+	.use_raw_spinlock = true,
 	.reg_read = ssbi_reg_read,
 	.reg_write = ssbi_reg_write
 };
@@ -555,14 +557,15 @@ static int pm8xxx_probe(struct platform_device *pdev)
 	chip->num_blocks = DIV_ROUND_UP(data->num_irqs, 8);
 	chip->num_masters = DIV_ROUND_UP(chip->num_blocks, 8);
 	chip->pm_irq_data = data;
-	spin_lock_init(&chip->pm_irq_lock);
+	raw_spin_lock_init(&chip->pm_irq_lock);
 
 	chip->irqdomain = irq_domain_create_linear(dev_fwnode(&pdev->dev), data->num_irqs,
 						   &pm8xxx_irq_domain_ops, chip);
 	if (!chip->irqdomain)
 		return -ENODEV;
 
-	rc = devm_request_irq(&pdev->dev, irq, data->irq_handler, 0, dev_name(&pdev->dev), chip);
+	rc = devm_request_irq(&pdev->dev, irq, data->irq_handler, IRQF_NO_THREAD,
+			      dev_name(&pdev->dev), chip);
 	if (rc)
 		return rc;
 
diff --git a/drivers/mfd/ssbi.c b/drivers/mfd/ssbi.c
index 551a18fcaa85..313251b2693e 100644
--- a/drivers/mfd/ssbi.c
+++ b/drivers/mfd/ssbi.c
@@ -65,7 +65,7 @@ enum ssbi_controller_type {
 
 struct ssbi {
 	void __iomem		*base;
-	spinlock_t		lock;
+	raw_spinlock_t		lock;
 	enum ssbi_controller_type controller_type;
 	int (*read)(struct ssbi *, u16 addr, u8 *buf, int len);
 	int (*write)(struct ssbi *, u16 addr, const u8 *buf, int len);
@@ -236,9 +236,9 @@ int ssbi_read(struct device *dev, u16 addr, u8 *buf, int len)
 	unsigned long flags;
 	int ret;
 
-	spin_lock_irqsave(&ssbi->lock, flags);
+	raw_spin_lock_irqsave(&ssbi->lock, flags);
 	ret = ssbi->read(ssbi, addr, buf, len);
-	spin_unlock_irqrestore(&ssbi->lock, flags);
+	raw_spin_unlock_irqrestore(&ssbi->lock, flags);
 
 	return ret;
 }
@@ -250,9 +250,9 @@ int ssbi_write(struct device *dev, u16 addr, const u8 *buf, int len)
 	unsigned long flags;
 	int ret;
 
-	spin_lock_irqsave(&ssbi->lock, flags);
+	raw_spin_lock_irqsave(&ssbi->lock, flags);
 	ret = ssbi->write(ssbi, addr, buf, len);
-	spin_unlock_irqrestore(&ssbi->lock, flags);
+	raw_spin_unlock_irqrestore(&ssbi->lock, flags);
 
 	return ret;
 }
@@ -299,7 +299,7 @@ static int ssbi_probe(struct platform_device *pdev)
 		ssbi->write = ssbi_write_bytes;
 	}
 
-	spin_lock_init(&ssbi->lock);
+	raw_spin_lock_init(&ssbi->lock);
 
 	return devm_of_platform_populate(&pdev->dev);
 }
-- 
2.43.0

