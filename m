Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959243;
	b=w9052BHWBnHhXJ8mE6hMXjCVmcMsmuOKiGcFiQ/vaUpUmN4R0z3faTx6vse+9zEIjcY8
	 NUn3zWAnhLWeUr4W5Vhrq3wzUukAVepWzqLGLJoTsL5Td+rwr/TAfisLRCGtl081jiypH
	 LK047aIQHTdz7vPTzsdUQfH1WWCTQuBK3yalkHfsz9b/0vdRzqInEZZojONlNcSmFPJdW
	 MMWciYXHVd7pcvvwvdiEVZEfu2Y/7N5jpAkJ4HPAI1d1N62F6ggTIvahK01bBjcU+sSfZ
	 p1XCouHddXLn6ZNoq+F5nEmA0XQ3D2Lu5khebsg3Cl1WU16lK7NOL3wsPf5OTZf7OTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959243;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=hT6+P7ROZ2axk0cKjUmPbaxl1FFdq06yAgn3QYXpy1c=;
	b=gImWAalsyV+d1pmuu/EHLWPWGt1pz/11y5Xuz+k/xBXje4FF42zLU5VVIAn+xoRRtoUZ
	 bbGMG0vpeBLM708Q8t5A9YX4icFEtWFW/BzbkxWfl2yYCe1SJLdkFvknjYkK9k5tYvH0h
	 qDV5VlzmVBLXCD9Lt5K6OOiEGUfP0R1N2QVFFd62A5tyxWjoJk+qSzAR0V+jGh7uumCeX
	 1vakRDx20NAAkKdFN5JrbhvL3nkhFMsgqmhaWLYtq39sLLgItbNYUzw1o004O7z6Bvo1n
	 STHVD/TpRi6sVbppclzmtM5Wi6GXpyMsRw0COGpyncY3KB18bUlji7ruNgZBjlVag4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Z+w2sqUn;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FFF606A338
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 17:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87FFF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Z+w2sqUn
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261222170720euoutp02e433016e860dbac9d6178fde840d358d~zomdYbLXw3236032360euoutp02Y
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 17:07:20 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261222170720euoutp02e433016e860dbac9d6178fde840d358d~zomdYbLXw3236032360euoutp02Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797959241;
	bh=hT6+P7ROZ2axk0cKjUmPbaxl1FFdq06yAgn3QYXpy1c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Z+w2sqUnI7MUxy4jijuqEp7SE4i/hsvdxgrO0fnqgdaTM7hO3pWTWzJY6OKAar7t0
	 QYbwiHc8HrdBhZkJiM/1nljGg2M92PhN8oLkMWQCr+w3H7b9yPlxsnjPY4PTbA/p5E
	 hmMf1nJnHmrdwX1osi9CF5xH6wYBh2TgOEj9fe4g=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261222170720eucas1p183a6d80ed1ce4035e2cc8781125d3f05~zomc90BrA2005920059eucas1p1X;
	Tue, 22 Dec 2026 17:07:20 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261222170719eusmtip219a1f64ce1def6c16e095d1e37e4b63d~zomcSB_g00192301923eusmtip29;
	Tue, 22 Dec 2026 17:07:19 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-gpio@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Srinivas Kandagatla
	<srini@kernel.org>, Vinod Koul <vkoul@kernel.org>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, Liam Girdwood <lgirdwood@gmail.com>, Mark
	Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai
	<tiwai@suse.com>, Bartosz Golaszewski <brgl@kernel.org>, Bjorn Andersson
	<andersson@kernel.org>, Linus Walleij <linusw@kernel.org>
Subject: [PATCH v1 4/4] ASoC: codecs: lpass-macro: Link to the clock
 providers
Date: Tue, 22 Dec 2026 18:07:10 +0100
Message-ID: <fced5ac0d8bb68e894e4849865d684c2ed6fb84d.1797612032.git.m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797612032.git.m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261222170720eucas1p183a6d80ed1ce4035e2cc8781125d3f05
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261222170720eucas1p183a6d80ed1ce4035e2cc8781125d3f05
X-EPHeader: CA
X-CMS-RootMailID: 20261222170720eucas1p183a6d80ed1ce4035e2cc8781125d3f05
References: <cover.1797612032.git.m.szyprowski@samsung.com>
	<CGME20261222170720eucas1p183a6d80ed1ce4035e2cc8781125d3f05@eucas1p1.samsung.com>

The LPASS macros take their clocks from the q6afe clock controller on
QCM2290, which is a child of the APR service device and is removed and
registered again each time the audio DSP is restarted. fw_devlink cannot
track this, as the DT nodes between the remoteproc and the clock
controller are not devices, so it makes the macros consumers of the
remoteproc device, which stays bound. The macros then keep using the
clocks of the removed controller and runtime PM warns:

  clk_unregister: unregistering prepared clock: LPASS_CLK_ID_TX_CORE_MCLK
  WARNING: drivers/clk/clk.c:1269 at clk_core_disable+0x318/0x320
  LPASS_CLK_ID_TX_CORE_NPL_MCLK already disabled
  WARNING: drivers/clk/clk.c:4598 at clk_nodrv_disable_unprepare+0x4/0xc

Add a device link to every platform device providing a clock to the va,
rx and tx macros. The driver core then unbinds the macros and everything
depending on them before the clock controller goes away and probes them
again once the new one is registered.

Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 sound/soc/codecs/lpass-macro-common.c | 40 +++++++++++++++++++++++++++
 sound/soc/codecs/lpass-macro-common.h |  3 ++
 sound/soc/codecs/lpass-rx-macro.c     |  2 ++
 sound/soc/codecs/lpass-tx-macro.c     |  2 ++
 sound/soc/codecs/lpass-va-macro.c     |  2 ++
 5 files changed, 49 insertions(+)

diff --git a/sound/soc/codecs/lpass-macro-common.c b/sound/soc/codecs/lpass-macro-common.c
index 7f3c43763c97..476595ed30d3 100644
--- a/sound/soc/codecs/lpass-macro-common.c
+++ b/sound/soc/codecs/lpass-macro-common.c
@@ -2,10 +2,12 @@
 // Copyright (c) 2022, The Linux Foundation. All rights reserved.
 
 #include <linux/cleanup.h>
+#include <linux/device.h>
 #include <linux/export.h>
 #include <linux/module.h>
 #include <linux/init.h>
 #include <linux/of.h>
+#include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
@@ -85,5 +87,43 @@ enum lpass_codec_version lpass_macro_get_codec_version(void)
 }
 EXPORT_SYMBOL_GPL(lpass_macro_get_codec_version);
 
+/**
+ * lpass_macro_link_clk_providers() - make clock providers real suppliers
+ * @dev: LPASS macro device
+ *
+ * The clocks of the LPASS macros are provided by the q6afe clock controller,
+ * which lives below the APR service device and is destroyed every time the
+ * ADSP is stopped. fw_devlink cannot track that relation, because the DT
+ * nodes in between are not devices, so it links the macros to the remoteproc
+ * device instead, which never gets unbound. As a result the macros stay bound
+ * and keep using clocks, which were unregistered together with their provider.
+ *
+ * Add an explicit device link to every platform device providing a clock to
+ * @dev, so the driver core unbinds the macros (and everything depending on
+ * them) before the provider goes away and probes them again once it is back.
+ */
+void lpass_macro_link_clk_providers(struct device *dev)
+{
+	struct of_phandle_args args;
+	struct platform_device *provider;
+	int i;
+
+	for (i = 0; !of_parse_phandle_with_args(dev->of_node, "clocks",
+						"#clock-cells", i, &args); i++) {
+		provider = of_find_device_by_node(args.np);
+		of_node_put(args.np);
+		if (!provider)
+			continue;
+
+		if (&provider->dev != dev &&
+		    !device_link_add(dev, &provider->dev, DL_FLAG_AUTOPROBE_CONSUMER))
+			dev_dbg(dev, "failed to link to clock provider %s\n",
+				dev_name(&provider->dev));
+
+		put_device(&provider->dev);
+	}
+}
+EXPORT_SYMBOL_GPL(lpass_macro_link_clk_providers);
+
 MODULE_DESCRIPTION("Common macro driver");
 MODULE_LICENSE("GPL");
diff --git a/sound/soc/codecs/lpass-macro-common.h b/sound/soc/codecs/lpass-macro-common.h
index 93d9b0ad165b..7102d196d274 100644
--- a/sound/soc/codecs/lpass-macro-common.h
+++ b/sound/soc/codecs/lpass-macro-common.h
@@ -41,8 +41,11 @@ struct lpass_macro {
 	struct device *dcodec_pd;
 };
 
+struct device;
+
 struct lpass_macro *lpass_macro_pds_init(struct device *dev);
 void lpass_macro_pds_exit(struct lpass_macro *pds);
+void lpass_macro_link_clk_providers(struct device *dev);
 void lpass_macro_set_codec_version(enum lpass_codec_version version);
 enum lpass_codec_version lpass_macro_get_codec_version(void);
 
diff --git a/sound/soc/codecs/lpass-rx-macro.c b/sound/soc/codecs/lpass-rx-macro.c
index ded0cb1c2dfb..cf89affe41e9 100644
--- a/sound/soc/codecs/lpass-rx-macro.c
+++ b/sound/soc/codecs/lpass-rx-macro.c
@@ -3873,6 +3873,8 @@ static int rx_macro_probe(struct platform_device *pdev)
 	if (IS_ERR(rx->fsgen))
 		return dev_err_probe(dev, PTR_ERR(rx->fsgen), "unable to get fsgen clock\n");
 
+	lpass_macro_link_clk_providers(dev);
+
 	rx->pds = lpass_macro_pds_init(dev);
 	if (IS_ERR(rx->pds))
 		return PTR_ERR(rx->pds);
diff --git a/sound/soc/codecs/lpass-tx-macro.c b/sound/soc/codecs/lpass-tx-macro.c
index 313b783de995..29d3917ad10a 100644
--- a/sound/soc/codecs/lpass-tx-macro.c
+++ b/sound/soc/codecs/lpass-tx-macro.c
@@ -2878,6 +2878,8 @@ static int tx_macro_probe(struct platform_device *pdev)
 	if (IS_ERR(tx->fsgen))
 		return dev_err_probe(dev, PTR_ERR(tx->fsgen), "unable to get fsgen clock\n");
 
+	lpass_macro_link_clk_providers(dev);
+
 	tx->pds = lpass_macro_pds_init(dev);
 	if (IS_ERR(tx->pds))
 		return PTR_ERR(tx->pds);
diff --git a/sound/soc/codecs/lpass-va-macro.c b/sound/soc/codecs/lpass-va-macro.c
index ee279a21afe1..ee89c54c14cd 100644
--- a/sound/soc/codecs/lpass-va-macro.c
+++ b/sound/soc/codecs/lpass-va-macro.c
@@ -2064,6 +2064,8 @@ static int va_macro_probe(struct platform_device *pdev)
 	if (IS_ERR(va->mclk))
 		return dev_err_probe(dev, PTR_ERR(va->mclk), "unable to get mclk clock\n");
 
+	lpass_macro_link_clk_providers(dev);
+
 	va->pds = lpass_macro_pds_init(dev);
 	if (IS_ERR(va->pds))
 		return PTR_ERR(va->pds);
-- 
2.43.0

