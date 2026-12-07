Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626497;
	b=bm5ED/KeXFPJ9P9Yku7rjf/EGGtXfJH/MdhwEiaZlIIjHjaHFnPEaVNM4eGJ/I5gjBHL
	 DyK0Nxnv9H268+PNCEb++q6dBrPWw0QZ23go7+ssDqEOYbgD0y8NRi+MmuxNnwhQu9dil
	 j2Xh2kmbWmNxm6MaF5XssiyGcXsiQ48AycwQbO/tvakD0h8JadR+FKbjWZTtPkpz2E8jC
	 CjxmqqXZXiBnEcCj95pQIUBBIrGFFPe497rppgW87haheRrjN1i9sXfoICZ8q7nee/xou
	 Co3WKJoMkcAMIhRTJ9hLzOFRXRyShU6gdmxQ86rXNV/4xDyxKJCpUenbB39lavxPgbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BCU+X/Aq4QTtZczn4HGIDEM/6WvBghJk1a+10U7+ilM=;
	b=xno8/UF13+y5DYBczBCGaTlU+XrjvSfVRr8FBMYOfhqey56BYtMrAZQ7T6R2A9vO85ud
	 DDZn34aS0yBLNIT25b2jOPGNgKZIj4DHMWoVfDIkdV/fymxJd+hQS4CRhpJBwWcEnDBGk
	 1K3RtsRyETnDrqD/i4vBhX0IjCjXpB7d3Uc8aR2rwkH7G+gLF7xijAEqUQ05jQIx3XaU2
	 j/en0Ii4fB7xCpo5z6smEw20CeWHukShjT/71+6w0o4fnKRkPMYYudpqrvcP/ExnvcuJa
	 0Q2fplKT/rBcUTQLj7Eb4zgpNPT16tdfqTgTzynKh8t2gzl1PVRjUHSOVYKztuW5gXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nrmbESID;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9048606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 06:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9048606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nrmbESID
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e2e3488d2cso52630b3a.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 22:54:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626496; x=1797231296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BCU+X/Aq4QTtZczn4HGIDEM/6WvBghJk1a+10U7+ilM=;
        b=nrmbESIDkC2Nw9AmjWLzcaBcC6tCzgvL8t78Rh7eOP5Y7E5iRl2Z/noCEZXddyPiXU
         xz4ezLLDPucg1rBASzK1pRUXa0EcQ1sSioLome8E4i9eGUtsgNg+A58UkhM2g8T1mXap
         GYZr+EcBlziKNOO7LWTKt0hRZhFebXJQS+x45apKBpkU3+VZNEgIEO8UMYmebabZ/UWb
         e9sR0GP/0KtP9WgAuvwTPhAn3sZLWn3DKuJIbnOfhDWty+33U/5nB+4PnY8OyR3CzKdZ
         Eb4YwWdMuYS7fJyR7nUvS5xWIaT4bz2wSLSTh50X93tmHttCD3S/r9B8sJhP472UA3QA
         QvCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626496; x=1797231296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BCU+X/Aq4QTtZczn4HGIDEM/6WvBghJk1a+10U7+ilM=;
        b=rjUH8cMTKiT4p4U+OtvIR/zQFpDQccepvA6gkdj0nCX+vgjJFefgX4geGep4/tOUAe
         +f5wAKA/KACatpWRDlQUeMfWehAAfVD2ze1+2KYdwuXQviC04HxDnGOZpOt4kbiVCTLI
         05Yh5gUKuJr985ONeI3ki3QBPIAKWaL6m8zD6L70lRe2+4ju2+Wdx8t+6OplfrdLN4tD
         pbTfLCfPx5kVjIL9NIvRLILvqwLv+UfB+riucvbuXC4TuVYDFKjgfNHIR8yVN8BZmjJg
         kjnwKjWqxWwuPZNM1zGhw0Q+uRiKNeI7auLR42reAgBoXWOgXliiGVtQEebChSbKNBQv
         orCA==
X-Gm-Message-State: APuU4Z9H+SHc8NMcMwC3bUF723/c27gCLWEATvp6ylRRyQCXe/IraEuw
	sfcxNuDb7Pk0ujc/xUcFC8Um3BexDX8KqJdurlPAsLoVewWh0qB0v1xp
X-Gm-Gg: AZFdTZfZHM0UJaoLU4fBaVeofQ0nPuuS3kNpKKPq5uJqEft08VxEXNNaEi1W6Xn0nrw
	OIHz1g8iHMozJNiyQjIs4mhAobyfK2QMTvz/snNtKgh8UBxyX+tFAGLyZ/gt/moRDR9ZqtKS06K
	KTnChHoEIio5oM2N9RjZTcucpwkCF/Ke9Ymh9XYqIXE3z4DPvG6uBh5nYD78XEvP6nUprv2t+mL
	U9ThYEDs6aJrNtbJ6IuBiKqi0YZPsdkge2ASlQr5WhNjJEAINM2uxR25R9QDEuw5Sk0S1r62sDz
	cQVRC4aLq3fV7/87Q0w091WlpE1Dr44mr8MiitBvtTDUQeEwyPSYIKpbSCBwIPJUgUJnwRW5ErT
	sUh22npFt+0xVZKStbT5zM+ncXDH0GtCoq4vgtmqUxSEMLPstU5P+rCdpdsWabauSmDCQ2NazFs
	cGkNw0zOamVL/T9lW5vBRrw2eFYZmI2f8nsaUjTbM09Fwmd9kdbuQyXjdRlPfPG9TnJ9VRMROtI
	sEWYYF7DDmVP1+co+ZaUNzSwTFjMDgfleYG1vEDUKNU7+S+zvZUcec2sxFVQ7Zd05FH9kUIEimz
	16ejn+qhbO7bvCtxJYZzUi7TOyUbX66IxEGOmo2hjPDfiHpwMGRepi8UC2cphA==
X-Received: by 2002:a05:6a00:e0d:b0:8dc:b7d9:5f30 with SMTP id d2e1a72fcca58-8de2da15f0bmr8288957b3a.36.1796626496149;
        Sun, 06 Dec 2026 22:54:56 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e227c88afdsm801824b3a.32.2026.12.06.22.54.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:54:55 -0800 (PST)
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
	shanshanzhang711@gmail.com,
	baijiaju1990@gmail.com
Subject: [PATCH] mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap
Date: Mon,  7 Dec 2026 14:54:39 +0800
Message-ID: <20261207065439.18991-1-shanshanzhang711@gmail.com>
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
- __setup_irq() calls ->irq_set_type with the raw desc->lock held,
  which leads to pm8xxx_irq_set_type() -> pm8xxx_config_irq() and
  the same three locks.
- ->irq_unmask is called with desc->lock held as well.

Taking a sleeping lock there triggers "BUG: Invalid wait context" /
"sleeping function called from invalid context" on PREEMPT_RT.

Convert pm_irq_lock and ssbi->lock to raw_spinlock_t and switch the
regmap to use_raw_spinlock, so the whole chain uses non-sleeping locks.
pm8xxx_read_block_irq() also needs raw_spin_lock_irqsave(): on
PREEMPT_RT the PMIC IRQ handler is force-threaded, so this code runs
from the IRQ thread while the same lock is acquired from the hardirq
flow handler, and a plain raw_spin_lock() could deadlock against it.

The critical sections only perform MMIO accesses and short udelay()
polling, which is valid with interrupts disabled under a raw spinlock.

Fixes: c013f0a56c56 ("mfd: Add pm8xxx irq support")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mfd/qcom-pm8xxx.c | 18 ++++++++++--------
 drivers/mfd/ssbi.c        | 12 ++++++------
 2 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/drivers/mfd/qcom-pm8xxx.c b/drivers/mfd/qcom-pm8xxx.c
index 0c3634f46cf3..2b09f790dbb7 100644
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
@@ -555,7 +557,7 @@ static int pm8xxx_probe(struct platform_device *pdev)
 	chip->num_blocks = DIV_ROUND_UP(data->num_irqs, 8);
 	chip->num_masters = DIV_ROUND_UP(chip->num_blocks, 8);
 	chip->pm_irq_data = data;
-	spin_lock_init(&chip->pm_irq_lock);
+	raw_spin_lock_init(&chip->pm_irq_lock);
 
 	chip->irqdomain = irq_domain_create_linear(dev_fwnode(&pdev->dev), data->num_irqs,
 						   &pm8xxx_irq_domain_ops, chip);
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

