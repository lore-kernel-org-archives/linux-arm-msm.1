Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959241;
	b=k4mBWm9QiVuFXbiQHF9luXeH92DXAIJsz8TpS+BDS9oIXGEcMdPOhZkNGStH1ejWlamz
	 QRTsUE/Te/vpyXntsamG7PU0dtngpmzGra0MwOoiApVfhH88HNZFJ7HbmAX/WWaTt33Mh
	 PxrPVfR+IG+mSxYrEBQVzoBEU/V5QhevuDtz2X+h+Gk+rmnYvr/9X9R4jXU+bYHGEZJWJ
	 Ve1oxTGUWGWEsOFjYa3MZ6LsIWpE4HFKW/kvws0qOfJIXn7WY3ehwtBJu3VgUFzPj9Yqn
	 aRbwwl68K2GWLJodOWe+a4oSh4cZSUyHU6qCAItWmDd9GyOJLfmVbC6VgAhw2yYy8Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959241;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=SXoDVqS83EpVqO4QldVAjDVwnZ6qQhsNEGRpqEVLZYc=;
	b=k5JduUKcSJmXt0C1gmkaxg5c4sca4BjZ6TfHImy9DnPYXAc2AjVovW7d6Ni33jaSvqXq
	 /hg2sggBrjsSPAeEVFysVSEEmzCDyxIb1zO6FDHfhovG2hnmQnlx0uJv2nthvUVA5vsY3
	 iBV8MGhEb+P5G1sQ0jSH0q9ui0bG+thgla9/1Lomzinte3/anlpzQpeB8l9daSC3QCsAW
	 ZByHTai80CjDXnuEs7qeg3JC10vVaABzXP37HKXKQDi5oROjaS1TK18LM9mthee3nU2BN
	 OQ2vnarwv03oIsHtrbEYHBi8mU8ojtBMx+XEGa69zQ+QtAlp+vIw4JCQ/2vRLoJspwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=uuPvakFT;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10123606A33E
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 17:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10123606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=uuPvakFT
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261222170719euoutp01727861b43f69c4b540aa1e813e974959~zomb2QVq10405004050euoutp01j
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 17:07:19 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261222170719euoutp01727861b43f69c4b540aa1e813e974959~zomb2QVq10405004050euoutp01j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797959239;
	bh=SXoDVqS83EpVqO4QldVAjDVwnZ6qQhsNEGRpqEVLZYc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=uuPvakFT2TBjrgpOvplIz2iUp4mAgLld5UGI5Wm2PeqrqteLz7GOY0wIWGuxL5q7x
	 vc8eJqWzLYgQfeWKc7YVuYLrect4h9/QQIwrirGVquS4uV1jgIo+X/cofChMHD5uoO
	 ZC/ktIcV8IjWkkJ4ooK5t2l9QU6nwzeifpWXLQGI=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261222170718eucas1p1b3b37823f858481ffb271f09c553e27c~zombbfKzS1827618276eucas1p1g;
	Tue, 22 Dec 2026 17:07:18 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261222170718eusmtip262794a9f681cf06f08f82ab90a42256d~zomau5dnB2007720077eusmtip2U;
	Tue, 22 Dec 2026 17:07:18 +0000 (GMT)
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
Subject: [PATCH v1 2/4] ASoC: qcom: q6dsp: Re-probe clock consumers after
 registering the controller
Date: Tue, 22 Dec 2026 18:07:08 +0100
Message-ID: <d7863a4f62096fe5dc3e0ed63f680f4590193213.1797612032.git.m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261222170718eucas1p1b3b37823f858481ffb271f09c553e27c
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261222170718eucas1p1b3b37823f858481ffb271f09c553e27c
X-EPHeader: CA
X-CMS-RootMailID: 20261222170718eucas1p1b3b37823f858481ffb271f09c553e27c
References: <cover.1797612032.git.m.szyprowski@samsung.com>
	<CGME20261222170718eucas1p1b3b37823f858481ffb271f09c553e27c@eucas1p1.samsung.com>

The clock controller is a child of the APR service device, so it is
removed and registered again each time the audio DSP is restarted. The
device links to the removed device are deleted with it, hence nothing
probes the consumers of its clocks which the driver core unbound when it
went away.

Once the clock provider is registered, attach drivers to all platform
devices without a driver from a work item. Do not use
bus_rescan_devices(), as it stops at the first device which defers its
probe, and do not probe the consumers from the probe of their supplier.

Nothing changes when there are no unbound devices.

Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 51 ++++++++++++++++++++++-
 1 file changed, 50 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
index c3628f90fdb2..de203a655754 100644
--- a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
+++ b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
@@ -9,6 +9,7 @@
 #include <linux/platform_device.h>
 #include <linux/of.h>
 #include <linux/slab.h>
+#include <linux/workqueue.h>
 #include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
 #include "q6dsp-lpass-clocks.h"
 
@@ -31,6 +32,7 @@ struct q6dsp_cc {
 	struct device *dev;
 	struct q6dsp_clk *clks[Q6DSP_MAX_CLK_ID];
 	const struct q6dsp_clk_desc *desc;
+	struct work_struct rescan_work;
 };
 
 static int clk_q6dsp_prepare(struct clk_hw *hw)
@@ -126,6 +128,42 @@ static struct clk_hw *q6dsp_of_clk_hw_get(struct of_phandle_args *clkspec,
 	return ERR_PTR(-ENOENT);
 }
 
+static int q6dsp_attach_dev(struct device *dev, void *data)
+{
+	int ret;
+
+	/*
+	 * Unlike bus_rescan_devices() don't stop on the first device, which
+	 * defers its probe: the other ones may be able to probe.
+	 */
+	if (!dev->driver) {
+		ret = device_attach(dev);
+		if (ret < 0 && ret != -EPROBE_DEFER)
+			dev_dbg(dev, "re-probe failed: %d\n", ret);
+	}
+
+	return 0;
+}
+
+/*
+ * Consumers of these clocks (LPASS macros, LPI pinctrl) get unbound by the
+ * driver core when this device goes away together with the APR service, i.e.
+ * when the ADSP is stopped. Device links to the removed device are gone with
+ * it, so nothing would probe those consumers again once the new instance of
+ * the clock controller is registered. Do it here.
+ */
+static void q6dsp_rescan_consumers(struct work_struct *work)
+{
+	bus_for_each_dev(&platform_bus_type, NULL, NULL, q6dsp_attach_dev);
+}
+
+static void q6dsp_cancel_rescan(void *data)
+{
+	struct q6dsp_cc *cc = data;
+
+	cancel_work_sync(&cc->rescan_work);
+}
+
 int q6dsp_clock_dev_probe(struct platform_device *pdev)
 {
 	struct q6dsp_cc *cc;
@@ -180,6 +218,17 @@ int q6dsp_clock_dev_probe(struct platform_device *pdev)
 			return ret;
 	}
 
-	return devm_of_clk_add_hw_provider(dev, q6dsp_of_clk_hw_get, cc);
+	ret = devm_of_clk_add_hw_provider(dev, q6dsp_of_clk_hw_get, cc);
+	if (ret)
+		return ret;
+
+	INIT_WORK(&cc->rescan_work, q6dsp_rescan_consumers);
+	ret = devm_add_action_or_reset(dev, q6dsp_cancel_rescan, cc);
+	if (ret)
+		return ret;
+
+	schedule_work(&cc->rescan_work);
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(q6dsp_clock_dev_probe);
-- 
2.43.0

