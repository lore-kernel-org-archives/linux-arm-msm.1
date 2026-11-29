Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911922;
	b=ezGBUw+BS3Bn5kMARbRo/+U9Fqxa3GfII+c7XmAsTAv/x5nL+rrOKCJVcXtMlC9yyfgQ
	 /MFxMWa9Tvjq7RQdP7LibcZ4gbFH6fWgh5fTxdTouivI1scwMxwTXBVRYvchA6aMs/gz8
	 79lH2mHqY7aD1hWASUD069F1uLhu5tRHq+89be9QR75O48pSLRSHsKtMqUFnM45huZVbf
	 1faYJv83YIQ9VQ4pUldqDtnZylDXvM2jyfZgMzk5QO/f5K/vLrTqfPd7jQDlWbIr6aXrG
	 8OwHEKcStqZRRR1z30yz+p0TF/kqbNWgUeZZBNrOC1Nis0ABN9vLvLlRJzpG0saw4Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/I3gbhDNSEvY5ogEezEX/8IQFGND5YNp/2ByanVuv34=;
	b=vJnrany+RZVvj9APE6wL9DL45b3m265Hq2ibtsw1r5AUjMtJc+huWIutuW8W3AfF7rXs
	 er6Nn5mtyg8huBbH5OUpZe/8r0Odn+i/VwPmzrdxSIjFSDxW3zCF886R5sgqu7gZyiLI+
	 qqqn0xnn/9AXlLe/5l9adyRkyhUJ9nG+U4QhIzLZIkvp/qBcFl/mbODCR8uZCpNVxJPeQ
	 QEFE23VZg/b/FNy0xiY0Ti0gTAOhHL+tcxkzzhBNRmgkrT0xrWHJ39OY+yBNnG5kQVO6a
	 gLce2QHDmthqhFZRf8mxUf5yFIOIgiSMlcR8pTogyPPNz6QTbUn34D4fhNcm5MX4YcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f1O/rDKl";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CE7606A330
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 00:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72CE7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f1O/rDKl
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-49412eb1474so6101606f8f.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 16:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911921; x=1796516721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/I3gbhDNSEvY5ogEezEX/8IQFGND5YNp/2ByanVuv34=;
        b=f1O/rDKl3YgCkUimvtb8KD61uySl9OFypMdWzxOuI7e8EWvegx8qPqJeot7aUSGXkz
         NO8uR1AjNKmOMWnih33f3tp9pHIGX66sUX0hFVvFSXUX4B+/moPicLPAHjc8V0Pd41y4
         o2PVl8Gygyog3OlVgJwa9Pp64pK+T3GTBhfaeg6GM2ZRZfyilOUZzWVHTCOuMTvThauL
         nVAM6biMVwgS4zPitsL6Aoqs7YE7hQ7jB4DflvFqZ3KquZcxuIf21GLKUilRGsJb0xD9
         lZ7XOwV3DPkBwn9cGAVC5T60okwmVpWI2ENPvNVWFo2zgwKqe0WfcS3PAQTSMtKUv2/p
         owxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911921; x=1796516721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/I3gbhDNSEvY5ogEezEX/8IQFGND5YNp/2ByanVuv34=;
        b=y3fUeRid25nATNOKDKwuPzD8evHxQWpS7cOt1XerwmZTDXxUDpte8KDa5iLEZwG08M
         inAVyHyuZDCquRiDkW0LEQh5lVZPwkHG6v+qy/p+1d9KpTwLjFnDbXKkvKg5tk6Wj1lh
         xMbD70RKOn/zZ2UbzXNrEAFW2B+aGYqsGGpHqpOwHKf3iH9Nj6UQhTCDz8P7wyvTd7at
         oLNIx4zfO8nssfPR4q8jfzKvtxWdksclYy4Xt2XU4KEOYED8yXNOC0Nz7xZCX9Yumu5H
         yi9E/K5u6mM0ytEPDkDSZ7YiXinm0tQkg3t3rL9aURdW1XtU+78Ri7WtLYHcxYZhkvyK
         vyBw==
X-Forwarded-Encrypted: i=1; AL+hErEowDAXpZZZA7zvMLK8PPTfRUhopYnHmhNHmhIh8WFdEto/W86bKv84fijXXZEZYzinGkjnT5lZaq11zc0l@vger.kernel.org
X-Gm-Message-State: APuU4Z9Utqf5MjD697aprV0/uvXjJIPzMviiVcyTjQxQEFhjjYNVX6JO
	zqa9f3oEAgVp0CpCRHjnaD7mixl+KeFKMifXWFQpcJeiZPnpa4QecGskObobDTRXHUU00g==
X-Gm-Gg: AZFdTZcCH8PenjBVB1nCxWRbRHrfCX40GBjiEBmYo3tNM1gNs4q5vtYzpDh5pJhOvLP
	b5Od3+D8MRr1PcTIXdLbBqU9l1ZLSVUZ3+DF4ql0DntFFlDh5mMAdzC5TFugswmv9kZgsnfyQ2x
	Yj6hlGkcka6pC9p6/QoaSYTBnNc/P8uTAhG+mrFPd858ospmG0ubhG0+6Fy5b6tPla0IH3B3JBC
	YPbriWJdZWDqZC9c+dW8QzfI7pa0q0cUqzpY/3OQwM9i6K6GoDOOcsvmiFPquM8xVC3bwYJ9tyu
	ROZsMnbk84w/tAMHJKdWkHT7NGGngaaLv2I+vWHhPJmdFdKJ/FX/acSIuKjNeWslNr/vU481198
	XniIFoyTBW6vABdjbjLS0H2IiwiiZZUpYitkOYMiBGGSZVmz0O2pLdijjPRhsHh5XWJBikmdKcK
	b0Fqce7ZR+CtGqush/csgXAvSBL9gqUUnl4nc3YOGCywpfcU/BqVLlDE7j64jWOKPok0jSQu7ct
	1UT7yOWoHqmcRkT2zIQVqAj/bG6yzEnc+3kTkrmTTor/R4zwqw1GnoVvlsMQQx3VUVLtARiugh2
	MTIX7SprfIF0Lz+1xAc+8Fu5SYxmi8CM8PGoR/ip4pKhQT2Pmy/3D5FBw0sKNqcr8juZwXwt1wE
	=
X-Received: by 2002:a05:6000:2386:b0:4b7:6dcb:e90c with SMTP id ffacd0b85a97d-4b76dcbead5mr32041560f8f.17.1795911920752;
        Sat, 28 Nov 2026 16:25:20 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm31325618f8f.54.2026.11.28.16.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:25:19 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Michael Srba <Michael.Srba@seznam.cz>,
	dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 2/3] drm/panel: s6e88a0-ams452ef01: move display off to disable callback
Date: Sun, 29 Nov 2026 03:25:11 +0300
Message-ID: <20261129002512.993570-3-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129002512.993570-1-vlwwwwww@gmail.com>
References: <20261129002512.993570-1-vlwwwwww@gmail.com>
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

Currently the driver has no .disable callback and only sends
MIPI_DCS_SET_DISPLAY_OFF in unprepare(), after the DSI host has already
stopped the video stream. Because this is a video-mode AMOLED panel
without internal frame memory, leaving display-on active after video
stops produces ~160 ms of visible noise/stripes on every screen blank.

Add a .disable callback that sends display-off and waits 35 ms while
the video stream is still active, keeping sleep-in in unprepare().
Tested on Samsung Galaxy A3 (SM-A300F).

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 .../drm/panel/panel-samsung-s6e88a0-ams452ef01.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
index a4063a5af..43502a3ea 100644
--- a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
+++ b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
@@ -82,8 +82,6 @@ static void s6e88a0_ams452ef01_off(struct s6e88a0_ams452ef01 *ctx)
 
 	dsi->mode_flags &= ~MIPI_DSI_MODE_LPM;
 
-	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
-	mipi_dsi_msleep(&dsi_ctx, 35);
 	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
 	mipi_dsi_msleep(&dsi_ctx, 120);
 }
@@ -110,6 +108,19 @@ static int s6e88a0_ams452ef01_prepare(struct drm_panel *panel)
 	return 0;
 }
 
+/* Blank the panel while the video stream still runs, it shows noise without */
+static int s6e88a0_ams452ef01_disable(struct drm_panel *panel)
+{
+	struct s6e88a0_ams452ef01 *ctx = to_s6e88a0_ams452ef01(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
+
+	ctx->dsi->mode_flags &= ~MIPI_DSI_MODE_LPM;
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, 35);
+
+	return dsi_ctx.accum_err;
+}
+
 static int s6e88a0_ams452ef01_unprepare(struct drm_panel *panel)
 {
 	struct s6e88a0_ams452ef01 *ctx = to_s6e88a0_ams452ef01(panel);
@@ -156,6 +167,7 @@ static int s6e88a0_ams452ef01_get_modes(struct drm_panel *panel,
 }
 
 static const struct drm_panel_funcs s6e88a0_ams452ef01_panel_funcs = {
+	.disable = s6e88a0_ams452ef01_disable,
 	.unprepare = s6e88a0_ams452ef01_unprepare,
 	.prepare = s6e88a0_ams452ef01_prepare,
 	.get_modes = s6e88a0_ams452ef01_get_modes,
-- 
2.43.0

