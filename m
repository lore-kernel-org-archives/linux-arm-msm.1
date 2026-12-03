Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328597;
	b=PpB/a5wYS3/mBSAKCni97E7tOe+l7Ulq/QN4WjUkfWyMW4McnQtsFciZg2qVTbF6n4ne
	 ELvzuxDgoEwP1ra3wX3PMDfG2P6Td1n7sXirps8pSoEqd4QqGkzaqj+uxMLOkFtUDgWmS
	 KAY5wQn7AWEatUwwusH13+Vl4pInNpkdhDJtYpVCCLRpi8VTGzYNFQbLjap5Mxf14Jfjo
	 pyxHXAZiGICBUjn7XTJ4gZ8sgd+9icU1uNKrCyOwU3aQ8aom7kvftphaYMpJfMUDEwTWw
	 lB90Cx4TA/eUnff/wVGf/L2hH4Cl3G4RTxF4JHpk+1lCWGsTaEOMV4P/2YhxzRW/2dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pKNRUcVdjv4tNuSPmxml1tKWdPys7wyE9z0BaCVGrJ0=;
	b=VxZtKscouZwpA8n9+mChfSL0ssaIHYvmXdiwGOtm8ms05noh2it1xPYOuhgZz2laBAAB
	 Fan1ocVBClAhF2jdJkDqOlTICRAqXgWTVy3UV2fGrazwupkfl5vqSfm8K9+4SgFVFJb3q
	 x9RoIAklMbKaF5Eo8lCNPfqPiCKSSuBBAgdA+OxaMavzwxIzLr3C9ZhP4SwFfIlZIDwbm
	 bByLoqek1/3zykt5lghMgGSWswO9ozRHTRQWYjJN4l4nmN4tEDgIrvxto9F/zE2CGVlnL
	 jN0Ht4kF1O2ZpvQw63ooVpGLs3RMQGwoujbKuWueY5BMnIXu81OpDAn+NkAGJPewcyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=eFkW1rMS;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9049D606A6AA
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 20:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9049D606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=eFkW1rMS
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86156cf8a7eso1045897a34.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796328595; x=1796933395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pKNRUcVdjv4tNuSPmxml1tKWdPys7wyE9z0BaCVGrJ0=;
        b=eFkW1rMSL5bpbJXm0d6Bzuf0G/BRD1uuyMmgYvhGGg6Qy0MnHlL894RMp9QAYfkX7K
         pIP3H0MWdK3AeU4sN5M8Fob/+gawMUiLgVN18IzZHPJpsAqMz+ACnXhpdqfNTJvLk7z3
         uDKDUqlLgY3WapgcWnoqUOnavup+XpWG1A9McfK+z653itGTJaUSW/WRuH9sQf5dLpEq
         QSp9f0AXM3Oz/RrO0PxvGobEVWavWRJbE2HkryY8XGLDWXOtRB/V7Z++Tos1sBou2Oew
         bi6p7qBddvF3U/8l+smNOLAMkbzgXlEfTNn+iMKeRCBaQe4hFWQ68yZ5T3eLAAgEg0oO
         Gvcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328595; x=1796933395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pKNRUcVdjv4tNuSPmxml1tKWdPys7wyE9z0BaCVGrJ0=;
        b=pyLeGEjr6P1fPfvmOJW42Nj9lnW0mPiih36O2c18OGUb2SmAOKl6rMNFmAOMf4itsA
         iwK7tObB1DPO4fZFG9hgGou5xJWJCgGI4OH/ZuB2ZqD/+1Rd3w1kk5zqD0BquaQsAXyn
         Cwm+wy/DffcYUG1fU3Um5qhQcc1fqFOy0nW40kOck5amvYdpU9dmZstUYefIvUIWJEgq
         EEExL5oKZOg7TpMVzibE2BjQpuL6VEUepqXVmHdxZCniYYbzwUoRegsdwmDI0trRsmTB
         yhetYNbULa7JF6i9k2w4DrTh6/ecctZtHZa7g4fn1FLVmnoSRtXBpX9thRjJ5Vh3QWx+
         cEdQ==
X-Forwarded-Encrypted: i=1; AL+hErFvgStR4/Ovzb5TvGbV1btVBsdBSpOYH1esQcwI1MkFbFad9bnHmaM6HlwwCSCD3mek2EJQTmyIQ5exjHFx@vger.kernel.org
X-Gm-Message-State: APuU4Z8Hyi+sXZN4ROqQinEjTRNrAoste8aJUlZLfWliVEAHasAkSHlL
	ho5ka9Vuf/FtOLzpQ6s9gLvo+sZLGK4JWjnjeShLXDFhoTWspv9fNYfDxZMC5WGXkAfC80Itaik
	o/dH04FTJnw==
X-Gm-Gg: AZFdTZdLvBCpGzSVm8RI2uCl2A7a9rHP0wuc2+QKed0kTMhsMUGDByhwcxYyELEU/Eu
	xhdsktsW/iXy8/OntHnEt3aZIQCzjn+pwsurey041txwyPaovsfGz86lzYOEtS9VR0YLGNvxojk
	pu/aacW2HZvzoPbm8APTmVUgXEGzUhSZloN2fc0d+FcFWnTUK0rZInxfO9YckSN1TbtkpmzFlwI
	riVbHz2enfCNPSRpmvDQLRvsL8PXYoEHbhbRpXf0aUa5ePab75iG5RSWNLahmBExI0TJfTqGyWK
	LWaLqRMF3B8zhnNDE8eI0f44DXEoF7He/8puQHaCJvN/0Ag7AlT7oxhCb5RQVRZ4VQGlXCQ+kPy
	A3NdyWcbKttlyiM4UQQLMC+U2m6bG4l7MVXoDSOW4YK12IHoBAzzckcrTEgPWnKSeO/LtWpL0QH
	kRscGQb3i/WAgLEFE9SugWvPN0nUzrHNSoVHaJGsJjCTvKoMJBGN1NI8Ube6F2b2xEzy0YfDUL0
	bnXPw8TFOTtOew9lyHAzv32ypxUHXj11pneakd2wFxe9h4TLEpTgFMP131Cmex7QnXrnDLmetcC
	r3yvfJQPy+MOaWvSjBb1Rd8L7lt0rtX3jzP7
X-Received: by 2002:a05:6820:c90:b0:71b:8260:ec2e with SMTP id 006d021491bc7-71bdf4e528emr2503534eaf.7.1796328595543;
        Thu, 03 Dec 2026 12:09:55 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bd3008160dsm42590227fac.16.2026.12.03.12.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 12:09:55 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/4] reset: toshiba: introduce a TC9564 reset driver
Date: Thu,  3 Dec 2026 14:09:45 -0600
Message-ID: <20261203200948.1595470-3-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203200948.1595470-1-elder@riscstar.com>
References: <20261203200948.1595470-1-elder@riscstar.com>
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

Define a new auxiliary device driver that manages resets implemented
by the Toshiba TC9564 SoC.  The TC9564 clock driver will create the
reset device, which will bind to this driver.

The reset controller uses two registers to control a set of 13 resets
that can be asserted or deasserted.  Only a subset of the resets can
currently be managed.

The MMIO region containing the two control registers is mapped by
the clock controller driver, and passed via the auxiliary device's
platform data.

Some common definitions are added to <linux/soc/qcom/tc9563.h> to
specify the interface between the clock and reset drivers.

Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v5: - Code related to the I2C and PCIE resets (including code that
      warned if they were used) has been removed.
    - The Kconfig now selects AUXILIARY_BUS
    - Philipp's Reviewed-by tag has been added.

 MAINTAINERS                     |   1 +
 drivers/reset/Kconfig           |   8 ++
 drivers/reset/Makefile          |   1 +
 drivers/reset/reset-tc9564.c    | 165 ++++++++++++++++++++++++++++++++
 include/linux/soc/qcom/tc9563.h |   9 ++
 5 files changed, 184 insertions(+)
 create mode 100644 drivers/reset/reset-tc9564.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 5d9fc5c5fbcd8..936d60a27dd3c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28812,6 +28812,7 @@ M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
 M:	Alex Elder <elder@kernel.org>
 M:	Daniel Thompson <danielt@kernel.org>
 S:	Maintained
+F:	drivers/reset/reset-tc9564.c
 F:	include/dt-bindings/reset/toshiba,tc9564.h
 
 TOSHIBA WMI HOTKEYS DRIVER
diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index 673bca1e594e0..f8ef663ac5b79 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -369,6 +369,14 @@ config RESET_SUNXI
 	help
 	  This enables the reset driver for Allwinner SoCs.
 
+config RESET_TC9564
+	tristate "Toshiba TC9564 reset controller driver"
+	select AUXILIARY_BUS
+	help
+	  This enables support for the reset controller embedded in the
+	  Toshiba TC9564 SoC.  The device is created by the TC9564 clock
+	  controller driver as an auxiliary device.
+
 config RESET_TENSTORRENT_ATLANTIS
 	tristate "Tenstorrent atlantis reset driver"
 	depends on ARCH_TENSTORRENT || COMPILE_TEST
diff --git a/drivers/reset/Makefile b/drivers/reset/Makefile
index 2fe527a7be8e1..2144095c14b3d 100644
--- a/drivers/reset/Makefile
+++ b/drivers/reset/Makefile
@@ -47,6 +47,7 @@ obj-$(CONFIG_RESET_SKY1_AUDSS) += reset-sky1-audss.o
 obj-$(CONFIG_RESET_SOCFPGA) += reset-socfpga.o
 obj-$(CONFIG_RESET_SUNPLUS) += reset-sunplus.o
 obj-$(CONFIG_RESET_SUNXI) += reset-sunxi.o
+obj-$(CONFIG_RESET_TC9564) += reset-tc9564.o
 obj-$(CONFIG_RESET_TENSTORRENT_ATLANTIS) += reset-tenstorrent-atlantis.o
 obj-$(CONFIG_RESET_TH1520) += reset-th1520.o
 obj-$(CONFIG_RESET_TI_SCI) += reset-ti-sci.o
diff --git a/drivers/reset/reset-tc9564.c b/drivers/reset/reset-tc9564.c
new file mode 100644
index 0000000000000..218be6dbbb2a3
--- /dev/null
+++ b/drivers/reset/reset-tc9564.c
@@ -0,0 +1,165 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+/*
+ * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/bits.h>
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/reset-controller.h>
+#include <linux/slab.h>
+#include <linux/soc/qcom/tc9563.h>
+
+#include <dt-bindings/reset/toshiba,tc9564.h>
+
+/*
+ * Two registers implement the bits that control whether our resets are
+ * asserted.  These offsets are relative to the mapped memory passed
+ * as platform data from the TC9564 clock driver.
+ */
+#define RESET0_OFFSET	0x4
+#define RESET1_OFFSET	0xc
+
+struct tc9564_reset {
+	void __iomem *regs;	/* Mapped registers base address */
+	spinlock_t lock;	/* Protects register updates */
+	struct reset_controller_dev rcdev;
+};
+
+struct reset_init {
+	u16 offset;		/* Control register offset (0x4 or 0xc) */
+	u16 bit;		/* Bit in the control register (0-31) */
+};
+
+static const struct reset_init reset_init[] = {
+	[TC9564_RST_MAC0_MAC] = {
+		.offset = RESET0_OFFSET,
+		.bit = 7,
+	},
+	[TC9564_RST_MSIGEN] = {
+		.offset = RESET0_OFFSET,
+		.bit = 18,
+	},
+	[TC9564_RST_MAC0_PMA] = {
+		.offset = RESET0_OFFSET,
+		.bit = 30,
+	},
+	[TC9564_RST_MAC0_XPCS] = {
+		.offset = RESET0_OFFSET,
+		.bit = 31,
+	},
+	[TC9564_RST_MAC1_MAC] = {
+		.offset = RESET1_OFFSET,
+		.bit = 7,
+	},
+	[TC9564_RST_MAC1_PMA] = {
+		.offset = RESET1_OFFSET,
+		.bit = 30,
+	},
+	[TC9564_RST_MAC1_XPCS] = {
+		.offset = RESET1_OFFSET,
+		.bit = 31,
+	},
+};
+#define RESET_COUNT	ARRAY_SIZE(reset_init)
+
+static int reset_update(struct reset_controller_dev *rcdev,
+			unsigned long id, bool assert)
+{
+	struct tc9564_reset *reset = dev_get_drvdata(rcdev->dev);
+	const struct reset_init *init = &reset_init[id];
+	void __iomem *reg = reset->regs + init->offset;
+	u32 mask = BIT(init->bit);
+	u32 val;
+
+	guard(spinlock_irqsave)(&reset->lock);
+
+	val = readl(reg);
+	if (assert)
+		val |= mask;
+	else
+		val &= ~mask;
+	writel(val, reg);
+
+	return 0;
+}
+
+static int reset_assert(struct reset_controller_dev *rcdev, unsigned long id)
+{
+	return reset_update(rcdev, id, true);
+}
+
+static int reset_deassert(struct reset_controller_dev *rcdev, unsigned long id)
+{
+	return reset_update(rcdev, id, false);
+}
+
+static int reset_status(struct reset_controller_dev *rcdev, unsigned long id)
+{
+	struct tc9564_reset *reset = dev_get_drvdata(rcdev->dev);
+	const struct reset_init *init = &reset_init[id];
+	void __iomem *reg = reset->regs + init->offset;
+
+	return readl(reg) & BIT(init->bit) ? 1 : 0;
+}
+
+static const struct reset_control_ops reset_control_ops = {
+	.assert = reset_assert,
+	.deassert = reset_deassert,
+	.status = reset_status,
+};
+
+static int tc9564_reset_probe(struct auxiliary_device *adev,
+			      const struct auxiliary_device_id *id)
+{
+	struct reset_controller_dev *rcdev;
+	struct tc9564_aux_data *aux_data;
+	struct device *dev = &adev->dev;
+	struct tc9564_reset *reset;
+	int ret;
+
+	aux_data = dev_get_platdata(dev);
+	if (!aux_data)
+		return dev_err_probe(dev, -EINVAL, "no register pointer\n");
+
+	reset = devm_kzalloc_obj(dev, *reset);
+	if (!reset)
+		return -ENOMEM;
+
+	reset->regs = aux_data->regs;
+	spin_lock_init(&reset->lock);
+
+	/* This needs to be set before registering */
+	dev_set_drvdata(dev, reset);
+
+	rcdev = &reset->rcdev;
+	rcdev->ops = &reset_control_ops;
+	rcdev->owner = THIS_MODULE;
+	rcdev->dev = dev;
+	rcdev->of_node = dev_of_node(dev);
+	rcdev->nr_resets = RESET_COUNT;
+
+	ret = devm_reset_controller_register(dev, rcdev);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to register reset controller\n");
+	return 0;
+}
+
+static const struct auxiliary_device_id tc9564_reset_ids[] = {
+	{ TC9564_CLK_MODNAME "." TC9564_RESET_DEV_NAME },
+	{ }
+};
+MODULE_DEVICE_TABLE(auxiliary, tc9564_reset_ids);
+
+static struct auxiliary_driver tc9564_reset_driver = {
+	.name = KBUILD_MODNAME,
+	.probe = tc9564_reset_probe,
+	.id_table = tc9564_reset_ids,
+};
+module_auxiliary_driver(tc9564_reset_driver);
+
+MODULE_DESCRIPTION("Toshiba TC9564 Reset Driver");
+MODULE_LICENSE("GPL");
diff --git a/include/linux/soc/qcom/tc9563.h b/include/linux/soc/qcom/tc9563.h
index 086f37a40d801..f778ce9ae2e7c 100644
--- a/include/linux/soc/qcom/tc9563.h
+++ b/include/linux/soc/qcom/tc9563.h
@@ -16,4 +16,13 @@
 #define TC9563_GPIO_CONFIG		TC9563_GPIO_EN0_OFFSET
 #define TC9563_RESET_GPIO		TC9563_GPIO_OUT0_OFFSET
 
+/* Name of the clock driver and the reset auxiliary device it creates */
+#define TC9564_CLK_MODNAME	"clk_tc9564"
+#define TC9564_RESET_DEV_NAME	"tc9564-reset"
+
+/* Platform data passed to the TC9564 reset auxiliary driver */
+struct tc9564_aux_data {
+	void __iomem *regs;
+};
+
 #endif /* __QCOM_TC9563_H */
-- 
2.53.0

