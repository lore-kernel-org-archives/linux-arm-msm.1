Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822412;
	b=tB52zsZ6tJpVJrfgVXEyPqVsUJLqgHj6zQrV0SicjCvjSucJm8UnV210qdajY95sNTfJ
	 Ewm1rnvMUnm59Ty4nr7+RJZHsqsICYVlic7FaDbAEIV6ihy+Je1llTaQqhtTHt2ZnbPds
	 a4skTOVzka3DqJGFkTwAdYajqRujvRsW4tIpH6n0yI8drqYRKDP2LhtS5hbde6Yej3s1W
	 CbOu3hUOkqUjgqcsNKLFm6VCSdf01txMRZk8gYztLZ0Jkx00T+0Zwy/CxWVYKNfnn41P1
	 fq9e0i2XcqIvjMwsT1wQ/08c6dzNHkjJ4TNLzCLh32uCLNqcOd+QTjxnUrNE5nEsdSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bojEaUMfaWRQrrJtmuMlIE1HEH6AS94i7AkYxc27U2Y=;
	b=4d6XosvEBHBTegE3njNWa9RJqGaArDW+cH0g3aleYqXJe0+FvSA47Uwch+QIXpjjh89z
	 RDp9wM6DGGEv2klV0MyzMdJ96fia1ZhFQEB6y5m12EPbf5v5a4DOfaDLClmfT+L8p+RA6
	 S4WBoO3uK3+83H0/4kEIIgrmt2Dvm47sXb+jh6eLSuM2+fHbyvIE2atoqM98gmgWtwnkK
	 ikBoiQlvuw+vUlh/7gN6wIZ8mxILp9sjOITGQzb4632sOgbSeZuk9ZPl/IP6ai9eqeq4e
	 aa3c+pgjm4R0BDoc3fjiSrRGc/hOes3pLqbMC1DtkZ+0CoauzV8F/V40d7Uxcw+2BUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=TudO8tzC;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 306DA606A699
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 13:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 306DA606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=TudO8tzC
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-70bf1671c21so491627eaf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 05:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796822409; x=1797427209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bojEaUMfaWRQrrJtmuMlIE1HEH6AS94i7AkYxc27U2Y=;
        b=TudO8tzCA1bzZnINLuOoHgtjU3dAG8KLql8XSBTbhvH3M+dl0hcp2FE0l9bd6cKOVT
         5zlhJ8Xh72+8L3TTbSR2+51+74qFVXIbJnc27kOaw6dNSLuovz0uxNvG5iqn9JT07dJb
         1mRGab8jY7ALr2/EYFZtCG/6Vd6pYjnnBtcUJJCrFDUK/M+JogzWIG4nL4RLxxXK+ozb
         H36mrrU/lakM9hqiR2RN3PHcubOpzPWeBxcJ/XYIT6cZczUYgeiQwxjNikLqkdAzAupC
         cjz38mRtceQlD/DseTvne2Q9Nmlc2NnrOmBPgOrfHicZJh8HERczf1o3T85kfJtY/Y9S
         Otmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822409; x=1797427209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bojEaUMfaWRQrrJtmuMlIE1HEH6AS94i7AkYxc27U2Y=;
        b=Zl7wkJg7w1Bg8HnIygipoIlyqItFcU8SgGi11yrrePPLWOPkKNNOzim795aZbKujI2
         Fj+y3bo6sbroJvXphGOCfWS1qjUvQluilsteBbJadCvpIg0XYUSbLX58qiBTfD7IiiFr
         +CBhmjjxHoGb9Xwyk0G5aOfZaifggCTA4BkZwrtSSXbdIQedHavRMX8VOIkOWBoHBWbK
         Q7rWrrej104lN6EufoBgVD9WIiuJ36i4pv66Rzw/N2gC6ib7AiCrep1oDSz+H/gmrkLN
         Q1SiLX3M7x/5j/1NQ2T9IR0sVejXFvJQm5zoW1hsAJia7VcldqCWh5P6zSc3noaVeCuM
         TUrQ==
X-Forwarded-Encrypted: i=1; AL+hErFeXw+7EkfGvDudyAOjtQdjE9W1fUFFtfeeR2/GgVrfNX/lrLn23Jh6mK6Jx1SOfNLc8S6innQVSpE8DWYq@vger.kernel.org
X-Gm-Message-State: APuU4Z8CnSRXX8J57IULdFyyajIWyE0BdvUx+/dP1/OxvhwCEmuppjNd
	8BIM6nx8Ptlktx/lmtVtRrmdqr8TX22lejt0D/9X+LkOpbMni0b9r58JNPy07OA0g4w=
X-Gm-Gg: AZFdTZdP06uSsDNgkT2yhpzAMcDxQEXPHKSWAASHVtt6PLCFtY1Ok9qksKUKUkyi9Tw
	JmdvXps0C2F0qSCcWV9GQl7JEvUPIlUk2zlwPYBbAC2YZscWk59wCRXDfhKyH+ULQvVgi2XAlrp
	ue9up5qBRNoa5zyotpwaRJsxYDgttaoeBLdVPAVHvEEaCoPfqzobKwZLvKlJ5k/XCZfFQk8X2L9
	w9OeaKXFAInk6e/YnOdvnQxBIolQUOVPRC9nMMGkr842a2e2ACXf5Xe3BF+C0KMfsp8u2DlryAq
	WJ8G1vg5RT2Y/upU9KEXKRoHFia63po6D9xWZTBh+L1zUlzn6AF5F6LVrL7Ifwci+IxnWprgnZY
	maengGDywD5NInbqtvw48ZtXguDsgERY+p8/yYuDSxllyFGXnwANQKbjq1Lw0TboprNpuj1hAkv
	tIXzCdJMER3oH0b+GTqHH4VYsDway0xLp7/qu5pJHaE+Et54CoUyyjWoA9562JMTcWyvlc5rdEA
	QYBN1bOlnr4wQVofdN28fN4KLx6orRjZFpr8nLyhwt/iDgAecCsx6kZd8Ra3NBlV0S0DT3yjPRz
	ZcrwgZkdsne4XfGHdf0mIBfqJwta1iY+HV7J
X-Received: by 2002:a05:6820:2226:b0:6c9:80d8:a1ea with SMTP id 006d021491bc7-71c29b8b98fmr2161851eaf.39.1796822409009;
        Wed, 09 Dec 2026 05:20:09 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac90275sm2246345eaf.8.2026.12.09.05.20.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:20:08 -0800 (PST)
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
Subject: [PATCH v6 2/4] reset: toshiba: introduce a TC9564 reset driver
Date: Wed,  9 Dec 2026 07:19:59 -0600
Message-ID: <20261209132001.1163105-3-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209132001.1163105-1-elder@riscstar.com>
References: <20261209132001.1163105-1-elder@riscstar.com>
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
v6: - The function that updates reset registers now reads back the value
      it writes, to ensure the write has arrived at its destination before
      the function returns.
    - A name is no longer provided in the driver structure, to avoid
      duplication in the name that's eventually assigned.

 MAINTAINERS                     |   1 +
 drivers/reset/Kconfig           |   8 ++
 drivers/reset/Makefile          |   1 +
 drivers/reset/reset-tc9564.c    | 165 ++++++++++++++++++++++++++++++++
 include/linux/soc/qcom/tc9563.h |   9 ++
 5 files changed, 184 insertions(+)
 create mode 100644 drivers/reset/reset-tc9564.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 7fbe970eb8bff..23f9afcb5fe7c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28897,6 +28897,7 @@ M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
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
index 0000000000000..3a2b7770a2e2b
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
+	(void)readl(reg);	/* Ensure the write has reached its target */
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

