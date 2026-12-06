Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525337;
	b=k68adLICuUbcBnsk9UUBl/TYqxcIdeMN/A11a8egEyalvMhHJthUPOwnVUSA04a027XW
	 Iy78v+u8uC9GLz2r5TIzLmhJulMmHlVGq7x4q02rNj04N9ojBqse17n5DUsLKCGfyrrxQ
	 xe4Sc2GWPtIdJTKYEETmWnDcjaeeHNo4jDdfnoYSKwkPIjpLqS5DjA/pcZ+xcJHGN/UJH
	 1TFzV4tRcUfHqwJE5Z01TjTVTd6RDpX3nKPknXsUiqSKHG4SdZdIOyy1W/slZsC5/PuHn
	 bVvLJOUqczbIXCBKLj5RPuew9Bmk55B/PgWn9W/RuV4GYltjmIkRnUErfqXkE9tCJow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AzRKsZicAVzVKHgry07Mr2HY0JzKVTiA3sjG4CENq10=;
	b=RWDdXSANvixwUS460v/sCGvdXBB49v7Tdu2RgOc7f6N2xbXnil2+sIGP+Wg0B56ZCk9R
	 CSXgFQgoM5UhT0ZFxMFqyguLSCinxiqRxRBNLrb4RRkDM4sJBtIFTE8j90lCETxhnYVOz
	 lBR0IoVzYs+Is1CAQo5/jadCPUTV9MjsBRa9I8gg2k3KxsdTOa7sbAxJGCuVkeZDTuvsk
	 /TCHRO2vBpaO4fOZYdtSHNsPvJy8GIcJ8VdN/AMqnapk8qUFfT/yt8nFp/D4QpySJWVDc
	 +7KIvvSaHtgiJ9xpVboPuff+4fuvJsLMqfPFR5XuVHeEb2hXWdZSN7VJ7NE+HfDE7Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6qKGA2D;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F62606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 02:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21F62606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6qKGA2D
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ccca948203aso1200534a12.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 18:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525336; x=1797130136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AzRKsZicAVzVKHgry07Mr2HY0JzKVTiA3sjG4CENq10=;
        b=K6qKGA2DMfQWbg7dLr0oSyTURVHh3ELhfNYueKGOmA7GD3B/7FSocFFISap380amcO
         DIXfb834MTG5RdTkSmynjnGnX6Uyf9/WaCjXQ6MWckkSctWuxqFm8J/QUmoBR3BakvpC
         bUDSQYvz+9TGAFj4qIIfwGuHl2vE4IW8X+C//gGTZGQZ0lykuJV93PdQx2S3UVIuPqe4
         Juuhcfy0eCz+26rJjYpJpIMMwKbp8ZbDDxFYf6AeeVHIg2Smn6AsfOhNrJY/ggnoPRcF
         SEBceHvlE+4LWA/PqsHP8JT3lIAzZPmcs8DtbS4iKJoEfbwCEAKrmqj1doq5LnsjWdLT
         0BCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525336; x=1797130136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AzRKsZicAVzVKHgry07Mr2HY0JzKVTiA3sjG4CENq10=;
        b=gEVMCMFjD91/8N10tBcOrecY5SBeG1cFZLx4LX2CeatHUtAFTTx+6am498uVUlnWSU
         iHmlNkzYEQvHmrE7Uy01mHQDERMX9MANgugGO92g882gaTS7/Bs2nko/tXYpGk+uLVX+
         T+eOb+P6UkvIXuGYyiQICLfxqV0IT2QFC1FqZpNi2XdURzZmYHye6B/PR5z1Nf1PXb03
         7IdRFy1Mh3uA8HsS6217kOHxz4jPdYNiXweD2EWXGYNMIbNxlgZa+S4SZMRgkqx5Hs2H
         4p+oj27ynEK3yi/nRMyFsEsH3oZhkr9eQOia3b2eR3v6VHbof5RaHGvA8VucrV7XoiRz
         44XA==
X-Forwarded-Encrypted: i=1; AL+hErE2S2tQACXz1He15NoaoeTh5t4a9i1a+Y0vu22Xh9RmdfPyASjxbZUoteUE4LvR6FsFRbKyWX1yE4973XzB@vger.kernel.org
X-Gm-Message-State: APuU4Z+nbVye1mTkfmHfZ5qHvxTeWyASQ2IEjUAGN62omcVAMp1Nxfwg
	6ILUjcsh1kLKLVBLRxKx9dMUN82ZWpn/4iSsnDlHQeKQlfloA9zYM0qD
X-Gm-Gg: AZFdTZeJO/LlILTTiKZJgumJ7dZkmL32aEo3QGzsEFku74RCr2a8X3unfmX0KPpjO/l
	TjOVzCvbInzPWJ6DUrTam0N6Z47Yf2Hs9doDIPPcyLUM73MrCJhwUX3CF73NBRBKptvto4EBmIs
	s/BWwsCBXz3EPolp8VCdyRP9M/H78e1KJ4FH6GyhNue5JX86xACb63hYHNV9exZ/ZEYEDa43oo5
	bnSoRJib2lGfNfKAAcfDms9JU5h/GW0hEiLcw11o6kkyeF5VXH05MyMQirvuhTCcUypDYUbIG0e
	M1qftfze4u+4wkvwlH5Cj5EIK7bysPR5hXAk2t0d2RkSKfv5h+WdZx+3xH7kdOnCxzQ58w1u2AL
	xGxjskIQmdRi4rfAB5U5TCcm1/58RlINlACUflEvvE0YKf4RxqNuAO++bmMWk65tzhFNYILn3pl
	7jTJDs86aWsUdmIn1stZNoJLfhiPZkZQpSdHD+4ZlcJefIOFgH1OD/yXftZMfPS94w0LdxyOU+G
	j5/UDVsBt7MmCfdg/dZe2PORE3dy9dx1K/7+xIHJ0kGUBd3uo6NQauKx/ey/mYXoIvofF0MZSeE
	VDfzUURXKxVkW1lCrPo82vV32GjtL0+GwWGjxgOB0iiG/K9lcI7alJ5PHSLpoPHH0A+TTKagzX6
	Vhw==
X-Received: by 2002:a05:6a21:7018:b0:3de:b95:d50f with SMTP id adf61e73a8af0-41561939178mr6171889637.24.1796525336522;
        Sat, 05 Dec 2026 18:48:56 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce14ac081c7sm37523a12.29.2026.12.05.18.48.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:48:55 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rafael@kernel.org,
	Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] ASoC: codecs: wcd938x: deselect mux on probe failures
Date: Sun,  6 Dec 2026 10:48:33 +0800
Message-ID: <20261206024833.37825-3-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206024833.37825-1-zhiqizhangg@gmail.com>
References: <20261206024833.37825-1-zhiqizhangg@gmail.com>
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

wcd938x_populate_dt_data() selects the optional us/euro mux and records
mux_setup_done. If a later probe step fails, wcd938x_probe() returns
without deselecting the mux.

Route probe failures through a common mux cleanup helper once the private
data is available. Use the same helper for jack reconfiguration and driver
remove so mux_setup_done stays consistent in all deselect paths.

Fixes: eec611d26f84 ("ASoC: codecs: wcd938x: add mux control support for hp audio mux")
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 sound/soc/codecs/wcd938x.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/sound/soc/codecs/wcd938x.c b/sound/soc/codecs/wcd938x.c
index 1c4833584b..0ceec20d26 100644
--- a/sound/soc/codecs/wcd938x.c
+++ b/sound/soc/codecs/wcd938x.c
@@ -3167,6 +3167,14 @@ static const struct snd_soc_component_driver soc_codec_dev_wcd938x = {
 	.endianness = 1,
 };
 
+static void wcd938x_mux_deselect(struct wcd938x_priv *wcd938x)
+{
+	if (wcd938x->us_euro_mux && wcd938x->mux_setup_done) {
+		mux_control_deselect(wcd938x->us_euro_mux);
+		wcd938x->mux_setup_done = false;
+	}
+}
+
 static bool wcd938x_swap_gnd_mic(struct snd_soc_component *component)
 {
 	struct wcd938x_priv *wcd938x = snd_soc_component_get_drvdata(component);
@@ -3174,8 +3182,7 @@ static bool wcd938x_swap_gnd_mic(struct snd_soc_component *component)
 	int ret;
 
 	if (wcd938x->us_euro_mux) {
-		if (wcd938x->mux_setup_done)
-			mux_control_deselect(wcd938x->us_euro_mux);
+		wcd938x_mux_deselect(wcd938x);
 
 		ret = mux_control_try_select(wcd938x->us_euro_mux, !wcd938x->mux_state);
 		if (ret) {
@@ -3487,17 +3494,17 @@ static int wcd938x_probe(struct platform_device *pdev)
 
 	ret = wcd938x_populate_dt_data(wcd938x, dev);
 	if (ret)
-		return ret;
+		goto err_mux_deselect;
 
 	ret = wcd938x_add_slave_components(wcd938x, dev, &match);
 	if (ret)
-		return ret;
+		goto err_mux_deselect;
 
 	wcd938x_reset(wcd938x);
 
 	ret = component_master_add_with_match(dev, &wcd938x_comp_ops, match);
 	if (ret)
-		return ret;
+		goto err_mux_deselect;
 
 	pm_runtime_set_autosuspend_delay(dev, 1000);
 	pm_runtime_use_autosuspend(dev);
@@ -3507,6 +3514,10 @@ static int wcd938x_probe(struct platform_device *pdev)
 	pm_runtime_idle(dev);
 
 	return 0;
+
+err_mux_deselect:
+	wcd938x_mux_deselect(wcd938x);
+	return ret;
 }
 
 static void wcd938x_remove(struct platform_device *pdev)
@@ -3520,8 +3531,7 @@ static void wcd938x_remove(struct platform_device *pdev)
 	pm_runtime_set_suspended(dev);
 	pm_runtime_dont_use_autosuspend(dev);
 
-	if (wcd938x->us_euro_mux && wcd938x->mux_setup_done)
-		mux_control_deselect(wcd938x->us_euro_mux);
+	wcd938x_mux_deselect(wcd938x);
 }
 
 #if defined(CONFIG_OF)
-- 
2.54.0 (Apple Git-157)

