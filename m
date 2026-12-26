Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290517;
	b=5b3Xz7JWEfZfk2XDjkclyEQEXH+5GTP8aOm3JEZ7KiNqxWJA5edf91Cg3xBAixBgVNYt
	 V0DvfHN5gEDU72bF5xRKk6ajuNw5Xbg7vplQ6cr8OeT2g/WtmJavg3mvRAPl0ix5Ow7Ny
	 iR/GWscnhuz0dQQM8krsgG0q98gflHpCQDEJm5u4gxJ8+J6jWgr1kNU+A720/SFf4gA19
	 uYbsES4sBfugpYuTT0fPB2G5ioRXT9wnQdRIGph4+nJmvbIvg7xu4RO4o4loVxiKvdxc3
	 6Z+9ik/4krU6HZkaTF5x7s+XYg0Lz4j/fhovdgm9M+59UCm/pLskH22aknVdEJCUJWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SglgWk4RQaRERRJ9Svn7g/RO7CRFaKM92KpDdVGOE80=;
	b=EMGUr4X1HU5jJ6O+x35E9PDCj4VxbWFnrDwDg+G7Srm22y0t4UD3d4IiUd6QH0cqfF90
	 yvn0QGgxMIe0Sx5XZDwVIZfDtMcQSO/6E4Os+/scr+A7k5DCRvosUaSH3U+Mb088RGO1C
	 HXQKhk1o2OAdwwZsbJNVeInPsA2YtuRsAjjDle2PdoXGcBse55QWlxOoW8iZZ7Ob7M315
	 M/uc7+SOGf5+UZcWchkCYt87TdfbRk1j0jpF82riFI82oLmvUOJs1phuxx9LgENrAPaal
	 CVJZQc8amRxn2bd4qgTNIMubIWrRz1rJ8Iu7IiXGx4N4w6J5X6klrGY6ZVbu5IB5Lyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S7jLEfJT;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445EB606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 13:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 445EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S7jLEfJT
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55ece5e9717so52650231cf.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 05:08:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798290515; x=1798895315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SglgWk4RQaRERRJ9Svn7g/RO7CRFaKM92KpDdVGOE80=;
        b=S7jLEfJTaLZW79zwSGRSYtMYQ/UpRcf1hoppU6ySjzQ7R5UKYMQzZrnq30XWZZsZ6D
         I/ydWPJJoEV7r2s0tDQG6LeFXkCYxdmuNHBC0ZoRBAftlJzSqx1wGItPYG2JByy6+9FI
         p2gMtmqCINFD+Y/wJukJC649IEsvbFvQ3Oi5hhckEdkcc9JNqC6Vmmg4rzQdlfiU7OKr
         5nY2ktwTk3Jd4uF/+kPbtkyWaBF1LtbfZ2g0fggp/iWnQ35MkiGXCAuRR4UaG2dIYTZJ
         /YuD7IStfmYKdtUxHgLiXdiwoxB7fWF3ZKqVNNTUQg5qk3ZyEmIBJIe28B7A+Xje4Lzw
         RARQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290515; x=1798895315;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SglgWk4RQaRERRJ9Svn7g/RO7CRFaKM92KpDdVGOE80=;
        b=d+e5QzZEvwhchSNISjoaQlHWR2TU7NMx2IU3k6lNCCeJz2Uh0GghySu/TN6GTpWY0A
         00D4zNRPp8M3INwiDXWNf3dftTHEZAWQ3IEqbaunVMwmU2QRsbVJkj04X9R8V58k8sHL
         IdYZfDCkCz0Kze2SxgHJzV7K8sBHV9pXRenqaeQUYwXkmGBohrp9Y8SuY/i50N7Y8ahm
         djV0Le6ya8y5BZYttqFlGi/15cpc3hXIC9y2tURg2LcBCnv2Kjy1Z7LwGxvSX80vkakY
         3VYkMZF1kJ1DypkU4u2qFuClX/W82o6Se1MAeMbwEohu4Gg63RJQNgKws7GYyAmUI2bS
         JNfQ==
X-Forwarded-Encrypted: i=1; AL+hErHrmpAHcmkxuI9aQinrfnZlSxOgKtaEgVO9AU6ENStX8f+hqXm/yt0jy4R8JBT+yl87RuEJTtbTxDrFwqmo@vger.kernel.org
X-Gm-Message-State: AB4q+uFP53fSWR7w95YrImUCnAmvJ//nD+TgKzRq3fV70Xs5INRNGwPZ
	k+qCR86vehX1rTiawPhZxmM6PXaMB+zVTRjYDPQvsI/9FAl5p9VxK012FpV4LfAxyFk=
X-Gm-Gg: AZFdTZdMlRJ5wpirFlfm5ioyiZYNZvkUYvlLdszC2Hea85EYHWeAsz6nj73IKNHSPc5
	xU+BhW6Ply2HQgRvHmG5O97pRt71u+hS7ba/CHj1z6IMNkY5OnNIMfVAdDXSTBQiG4Jt8QtMnfV
	So7Zun8MiJ5EFK63T9oi2CB7cEDpMP5DXtYHIYw0oFKhGr1XRO8yBJtiC1tFVzoVGq3dC53RYE3
	PcbxvzUWjUpOrDafT07b3AfQUVwzIGbdux+VYakX764SpceEc8+Kbcp3/+GbZQceOc4KXyByV99
	OyN06z0z5cYedROpFAdmGU4N9J/nrcvqb00ANK4Yhx4hYGYNnbmRQMQ8MoGJS39nT3RT11QfOzN
	XW9x23sTwKopsDRRTCdgAn+w7BKrzcfbRqBtf0lAaHuGjE5gKceisXCnPCbVJS+NHw1HyUZV3l6
	+mNBTgRxGUnsin2ySL2yZpHmNVnhkO69epLQtn59Q9U16wrUKrVssCr61J8rKTSt8BC9/aW1456
	qSgsUg1JIEYHZsep+w/ES2Po60T0MyC9IvcFtWTRKppAA6HfWNUGKRVo8PvBq7XkWIIEIPvoHPd
	b3TZdXDVf7UG22I0yf1C4NARuKLU+Ql6af2Nn7zhJvPMw4iV
X-Received: by 2002:ac8:5fd1:0:b0:560:1f8e:947 with SMTP id d75a77b69052e-5608f4606bemr206491841cf.18.1798290515299;
        Sat, 26 Dec 2026 05:08:35 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm183436771cf.7.2026.12.26.05.08.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:08:35 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: typec: mux: ps883x: gate xo_clk in reset and system suspend
Date: Sat, 26 Dec 2026 08:08:27 -0500
Message-ID: <20261226130827.25702-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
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

ps883x_retimer_probe() prepares and enables retimer->xo_clk once and
never disables it until remove(), even after ps883x_reset() powers down
all six regulators when the port is idle or across system suspend. On
Snapdragon X1E80100 platforms this keeps RPMH_RF_CLK3 (rfclka3) and
RPMH_RF_CLK4 (rfclka4) voted active in the RPMh sleep set during
suspend.

In addition, ps883x_retimer_remove() and the post-reset error paths in
ps883x_retimer_probe() call ps883x_disable_vregs() unconditionally even
when retimer->in_reset is already true, triggering unbalanced regulator
disable warnings on unbind.

Track the xo_clk state under retimer->lock, disable xo_clk in
ps883x_reset() and re-enable it in ps883x_configure() when leaving
reset, reuse ps883x_reset() in remove() and probe() teardown, and add
simple system sleep PM callbacks to disable xo_clk across suspend when
a port is connected.

Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
Tested on Dell XPS 13 9345 (X1E-80-100) on v7.4-rc5 (rebased onto
next/master after 1f9d65e06cab and 640d4a56958f): rfclka3 (0x45004)
and rfclka4 (0x45104) now boot at 0/0 when idle and flush s:0x0 w:0x0
across both s2idle and deep suspend, and unbind no longer warns on
unbalanced regulator disables. Combined with fixing tcsr syscon
bi_tcxo pinning, fw_devlink sync_state completion, and disabling USB
host wakeups, lid-closed deep-suspend drain dropped from 1.24 W to
0.78 W (-0.46 W combined delta; per-patch share was not isolated
separately).

base-commit: 742bc5bf1c12 (next/master)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -14,6 +14,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of.h>
+#include <linux/pm.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
 #include <linux/usb/pd.h>
@@ -80,6 +81,7 @@
 
 	enum typec_orientation orientation;
 	bool in_reset;
+	bool clk_enabled;
 	bool disable_usb4;
 };
 
@@ -164,12 +166,40 @@
 	regulator_disable(retimer->vdd33_supply);
 }
 
+static int ps883x_enable_clk(struct ps883x_retimer *retimer)
+{
+	int ret;
+
+	if (retimer->clk_enabled)
+		return 0;
+
+	ret = clk_prepare_enable(retimer->xo_clk);
+	if (ret) {
+		dev_err(&retimer->client->dev, "failed to enable XO: %d\n", ret);
+		return ret;
+	}
+
+	retimer->clk_enabled = true;
+
+	return 0;
+}
+
+static void ps883x_disable_clk(struct ps883x_retimer *retimer)
+{
+	if (!retimer->clk_enabled)
+		return;
+
+	clk_disable_unprepare(retimer->xo_clk);
+	retimer->clk_enabled = false;
+}
+
 static void ps883x_reset(struct ps883x_retimer *retimer)
 {
 	if (retimer->in_reset)
 		return;
 
 	gpiod_set_value(retimer->reset_gpio, 1);
+	ps883x_disable_clk(retimer);
 	ps883x_disable_vregs(retimer);
 	retimer->in_reset = true;
 }
@@ -202,6 +232,12 @@
 		if (ret)
 			return ret;
 
+		ret = ps883x_enable_clk(retimer);
+		if (ret) {
+			ps883x_disable_vregs(retimer);
+			return ret;
+		}
+
 		ps883x_release_reset(retimer);
 
 		retimer->in_reset = false;
@@ -493,11 +529,9 @@
 	if (ret)
 		goto err_mux_put;
 
-	ret = clk_prepare_enable(retimer->xo_clk);
-	if (ret) {
-		dev_err(dev, "failed to enable XO: %d\n", ret);
+	ret = ps883x_enable_clk(retimer);
+	if (ret)
 		goto err_vregs_disable;
-	}
 
 	/* skip resetting if already configured */
 	if (regmap_test_bits(retimer->regmap, REG_USB_PORT_CONN_STATUS_0,
@@ -515,7 +549,7 @@
 			dev_err(dev, "failed to read conn_status_0: %d\n", ret);
 			if (ret == -ENXIO)
 				ret = -EIO;
-			goto err_clk_disable;
+			goto err_reset;
 		}
 	}
 
@@ -530,7 +564,7 @@
 	if (IS_ERR(retimer->sw)) {
 		ret = PTR_ERR(retimer->sw);
 		dev_err(dev, "failed to register typec switch: %d\n", ret);
-		goto err_clk_disable;
+		goto err_reset;
 	}
 
 	rtmr_desc.drvdata = retimer;
@@ -549,8 +583,9 @@
 
 err_switch_unregister:
 	typec_switch_unregister(retimer->sw);
-err_clk_disable:
-	clk_disable_unprepare(retimer->xo_clk);
+err_reset:
+	ps883x_reset(retimer);
+	goto err_mux_put;
 err_vregs_disable:
 	gpiod_set_value(retimer->reset_gpio, 1);
 	ps883x_disable_vregs(retimer);
@@ -569,16 +604,37 @@
 	typec_retimer_unregister(retimer->retimer);
 	typec_switch_unregister(retimer->sw);
 
-	gpiod_set_value(retimer->reset_gpio, 1);
-
-	clk_disable_unprepare(retimer->xo_clk);
-
-	ps883x_disable_vregs(retimer);
+	ps883x_reset(retimer);
 
 	typec_mux_put(retimer->typec_mux);
 	typec_switch_put(retimer->typec_switch);
 }
 
+static int ps883x_suspend(struct device *dev)
+{
+	struct ps883x_retimer *retimer = dev_get_drvdata(dev);
+
+	guard(mutex)(&retimer->lock);
+
+	ps883x_disable_clk(retimer);
+
+	return 0;
+}
+
+static int ps883x_resume(struct device *dev)
+{
+	struct ps883x_retimer *retimer = dev_get_drvdata(dev);
+
+	guard(mutex)(&retimer->lock);
+
+	if (!retimer->in_reset)
+		return ps883x_enable_clk(retimer);
+
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(ps883x_pm_ops, ps883x_suspend, ps883x_resume);
+
 static const struct of_device_id ps883x_retimer_of_table[] = {
 	{ .compatible = "parade,ps8830" },
 	{ }
@@ -589,6 +645,7 @@
 	.driver = {
 		.name = "ps883x_retimer",
 		.of_match_table = ps883x_retimer_of_table,
+		.pm = pm_sleep_ptr(&ps883x_pm_ops),
 	},
 	.probe		= ps883x_retimer_probe,
 	.remove		= ps883x_retimer_remove,
-- 
2.56.1
