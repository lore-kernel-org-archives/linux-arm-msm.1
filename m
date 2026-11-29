Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957243;
	b=yM/StTLs6oahQMIUK6+kcwGYnzc9RLhQAwZaNCVStgcrx6VKqNVNVTN5o3c6n4spYAzo
	 C4jUXMGHJf0ewRumpwqE9edlzBZIEZDJawO7XDIw8Axc7ODPUj7Karkb9054nB8Kj/wxF
	 FJRe0GufMmbR7nB5+MxFCVmy8xKlPj2o0GYI4bjX3Nq4a7wPufVpWiaSQIlKBBEY8v05z
	 L0uazr3SBYZP6J0MUZ3Mhuxw/SK8m/NtfbTSJOhd1Bixen9W+kEsDbooGiMF2SHDgL1qZ
	 GA6WDpPBuJzvFpm1QE5Jp0L6XgbLx4mr9KZF4YX+7tLsznBy5mazevvEV73OfTMVYwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/I3gbhDNSEvY5ogEezEX/8IQFGND5YNp/2ByanVuv34=;
	b=l1nb+HjiGEHbcC7YmvMyVRZN/+3suv0rkbdw9KY1YZE7wp+mgakt/VppGlcUWpyfj17t
	 fULsYCHTvffxZJu85gzR2wgaOAF9ffq1GUGJzWwjPcVegwakWSx20pliAwpmHH4KLA6VX
	 bq09YQbsulbegMI46lxfoZmAnkdV4pSHILmmfVerJh28WnVG0GtuSGaTFzKUMPHoPxcxi
	 X8BJDPwg6/cKLbc2z9lraTnqQikwKAF29K2rvd5aSbydgxZKQsWhMi2GnG2Yn7Cvg6HeH
	 e7tN9ECIvhCfshr2n7B1Fh9+4WqhaviGlowZiMCeDok64xOSGwRfAzM+tPnLW8mUEig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSdeRyj2;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECAF606A33B
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 13:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ECAF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSdeRyj2
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so6713473f8f.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 05:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795957240; x=1796562040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/I3gbhDNSEvY5ogEezEX/8IQFGND5YNp/2ByanVuv34=;
        b=qSdeRyj2RkYf4A+6+t+8TsqWk9W7tZIYKHHm3LEoj2XzJDsTA13av+JO4JjPZAHlpt
         weBlt+xyEbOL6tATWBJgW6jZNVzDwhCNchsac/MswxNmTy85rqIxSgpA19my1yFuRhhx
         stevQ8oAsxZTzBohnTjjFlyikPapQYLisDwLTPC7DKZQUrgeXrydBrsQmdEF1slETk7K
         sR8rpsErAjPTHzuVqFFKJiFy1a/1I9XYzXps0ahd3hM4nSyzZpSnJjNodIXwTFuDC8cV
         9tbKGxiDSEz464FZ65+lNRF9BJ82V/BSmF70g9cVtfciKja55B+xTcgtaxV3qwUbxbW0
         Sa1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957240; x=1796562040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/I3gbhDNSEvY5ogEezEX/8IQFGND5YNp/2ByanVuv34=;
        b=zBk5JDtValUFSarFvIivkf8OEIyPdhtzdcQrVzJBK/2dS6BKX9gbmtGCAvZ6pIKD9S
         paHOG6S/HAAnuB8rzX2q0I3hWxQkn4VOHvhrfxsqfXPwmeZ1+0DlwSU4vnlWnCvKf1TT
         5s0aRc4LVnpgLAvHT+mKqwpT8BmfyYUZC8pc0wSICBkTxEkYTF+OpU7pKh+0MDbwE63C
         0FBePiOzhbix1IgSIrg4RQBkKkHCDs2yZ/0EXLFfHZk+AszELTboNZhgYmQ5Rg9gj3cs
         uJFuF71JYuE3KSrh9XNvBFlEbDcJpz/LYkKxK4xPTBgdGki0ivuczn6PE/qLtkzz/gzw
         ZFow==
X-Forwarded-Encrypted: i=1; AL+hErHUuIPArtoFZdoEUMhDIjK3MFGCLQHgAuffEuKT15CJhZHUHYLdg99LVlNs1oJQIAG/2QIXaHJZY2dZDFPM@vger.kernel.org
X-Gm-Message-State: APuU4Z8gkIkefgUpj4r7FChrBa+7Z2Vupva+pTOZaympq5ynDy2S5FPE
	Cdvbc5hTZDLVjXuRhilQtYDUTg5MOAA14FiYIFtYOY1JY/hvFnpW5+yG
X-Gm-Gg: AZFdTZc3obyqxj7B41huWZsCPYvYqsy6VEkPR5NvEomkQpGdtAt88wN/FL2QeQLWV10
	OWN0yxqbkRkEWaylKemo5Umq9Sx+Gp8rEw182wm5u23oR4xAdJnsCMm7NHjT5NUs5I6ktRrcfvx
	aNgCbsiVgXxTOe0uEFjK5TLNQmCQROmyOXvUUFMCxybLpm5O4ZwHtq5Cv21ivkw2ZrKWTeA+1A3
	MqUTegFNvTJ9gt25Fu+pyOyak4i0RQOIBhcWfkkobxhhpY8GdONKKXvp6TH6bI3/sxN8t1dYzz2
	+iEeZtNfwo+weSVwF/HfOE1TL1YUS+lG+YMKw5CWWqzWL3u6cWs+W7l0TWfalx86ppzpw3gBvBo
	feVnCEJps+oV01hKmJtt+WxFlHXlDYZ3JOrZNInzbQN5i1ZqKmAOcdo3P7xmuqHqbOemhvgCzOs
	0GDnDCrCH4D5ylq8hoUICFPj9xhWhNeVadvFltyycdh2btcyBrCP1hes6y1N4udzqIrt1DQ144M
	rlza1TxDKdCBP9VSQhsvWziyQtL8LmcZJmaCqxLThzdKPEHCQZjSyqKzwLLUyu3HXkC3NXOgE1D
	ZNwLQLXk3c+yRFrc2sxsAq+C+6o3S01z9I8mb95tkASOoQkGT/qWgqBgNXizWqqhjpTb7L/KFFg
	=
X-Received: by 2002:a05:6000:4211:b0:4a6:4862:28fc with SMTP id ffacd0b85a97d-4abaa9764b7mr58332667f8f.7.1795957240426;
        Sun, 29 Nov 2026 05:00:40 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm56442101f8f.6.2026.11.29.05.00.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:00:40 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Stephan Gerhold <stephan@gerhold.net>,
	Michael Srba <Michael.Srba@seznam.cz>,
	dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 4/5] drm/panel: s6e88a0-ams452ef01: move display off to disable callback
Date: Sun, 29 Nov 2026 16:00:25 +0300
Message-ID: <20261129130026.581466-5-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129130026.581466-1-vlwwwwww@gmail.com>
References: <20261129130026.581466-1-vlwwwwww@gmail.com>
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

