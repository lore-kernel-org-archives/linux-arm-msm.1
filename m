Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957240;
	b=lxOosELp+JzProHG0CfAW9XDuyhnBdQlfP2Ures1sDd4RmULHlhIeZu6RFHTG0vx6UIR
	 9Snq5krO7sCxEYMVrGrJeSMmC7zAy/nhdOXt52gctTbXM7ZiM8AYWJHuh4s4rQsha/WI4
	 v2Yp9WckHNw9Sls1LCFLVUFon043ByCnOeBurfQGvzxXvQUjkjRqGDmGPHpHq9hKb/xQ3
	 mTiAQsM9p8zAJOAccjYi1SYylMCTxztMCGrpgaHJHxTGNwNqd62506mwDtjGte61NgG6F
	 EdjdYTo50dPF5RsoAkIPXDB7SD437PiAGvojDVofqlaA7dh5WS4Ej0B6r+nq142fY6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QjmI6zkE2j6NZoQuJ8UorM+LHfYGCs9vC5zNyRQtru0=;
	b=Y0q2pX972Y2yMVs7BKaovyDhJ9Qh+nVBkUB+3a8VADuSvBZM3w0XAXPfhR3guDedA5EZ
	 MtFDUqjdpH9CUe+BUWWosALC5YG8sCRDvMdkhiQIY1aXN9a1cHC9/fsumuRQuqZ8FFUuF
	 dlGsfRDuBNRZmyNCYSX/t7HG+hOfwgXQyDRjZGlI4bkB3FtYdNpXktV5r3Lbi5OleR3EI
	 jhOxnkpHMjDYozbuDMgnIaPrKXLmqPuGT4fJyBiBy1VKAh7AOEwx81aRualC054KHthIj
	 MVacfJ8l0ZLboLcE+F0Vg4ebZuXXUqM54gRrT++xoQtHqys7ShsK5Y3PtnpWR3IlwmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qMrCFO+9;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE80606A33B
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 13:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CE80606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qMrCFO+9
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e3b22e971so4923026f8f.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 05:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795957239; x=1796562039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QjmI6zkE2j6NZoQuJ8UorM+LHfYGCs9vC5zNyRQtru0=;
        b=qMrCFO+9p4YLz+/1hGaPI08ttIAp6deoCFxCWSfHrA0dfU+Xbrhr3e6D+ZGcRr32Ub
         Zb7FsQcqDHJmJdtL2P0vAM0XufcXQTg8iO+E6+c37JX87GeqSckLZHE6OoV7T6cchIcr
         T31Q92xJMb/RladjJNbumKGhE7Wct6ZvXW95Cxp52CObVqroNJ4GkEdCYdt/yHoNQjpW
         66pBNkUOn/VJ+iV9a8Fol9kcVjkpgaCXX/+0XFcW16Hn3j+JCMA5PwAPPhJNpGW7OY6l
         3nWSYkAlJUnFAZUObHtDKWgaXwxWnH9eiCjJUmssTQdvhIxBoa8yeox4vY+dsdDnXhZs
         N+kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957239; x=1796562039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QjmI6zkE2j6NZoQuJ8UorM+LHfYGCs9vC5zNyRQtru0=;
        b=N35am6IZxFviJRLFqziKCxbmu7Qu3qKxfL02v6OTHv0bUihTSQxtFCByI1HbUpJZaZ
         MG6rdrbRpoQLo3WeMh6+J5Wyp+Tdd87AnTkFJFTDTSvCgVdgRiByT4+i7N4yzhXKsMGO
         LLuFwyPoEg6369aXCsL+NDnjCemyNp6Zgxhvft4ix4DCB9kIqgTGJQMSzgylmBGPPNyc
         qYPOk+LB4n3YVPyyPD0JuoU7kOSzpEs7yISfE0Ie7aWrh+BD4mgfB/El5Rs59a40MG4k
         PAq5lIm4jxTOv84utuCVV7OC4GX3LW9ScXJmsDE1s2qrpemMVa+yNT0LIUOaUPTYTYSK
         2fGw==
X-Forwarded-Encrypted: i=1; AL+hErFVcXlY9FDYDpvOYwAY6UfYFVwBh5sSnCGFc29KfBgiLNJayH1gVIPNiXngkL5VlV2x7d4fYqhmrCPB8vEi@vger.kernel.org
X-Gm-Message-State: APuU4Z9h3BonmNJhA4DeGvaE5padKcmapoT+vHJ7XYNW4j1kH2Yx/+hb
	PI9KTZQgmoCsboweivH6QsUjQRuXOwA88lwBRtSa1mgr9ozK2pZoxI+c
X-Gm-Gg: AZFdTZcO2pvqIo6u8H2zFP9QxAC28dhAx90NemGaKVfzLzdmEWUj/Ib7WZfnchr8PTL
	+duS3Coug9d9jJoZY61doCUR2/8lejeVCxs1uxZaPVgBGEd19SqNnKUpkptjj9Mmtv/RqxFxw0l
	G408iAmJZ+3JRngKrixVvlJkY73GMP0q5X30EuG5kvwnBHQIh3i3MLWcHSHqegzaTbv7x6P3UNj
	8BKf+XbczYlDyhErq4G9h17Fj7xniEyV+0pLbaasOt05lqR9nCFm8jzkEwvW1OP1+pINRybndkp
	xNq1Bpy/S9/1ewA8SoPex+Lu+x1/T8alkfba2vySumQ4u0yhxnmtr+iFoUtkVGoAl57q7/hctnj
	Bmyql8PG/SdHUG1tBuM1bv9guSo9Q96xyBYPgVaJ8jc46TgEBJBCyCuXAtBZgTLLp2IsSOFDBN9
	GvgJ9niUuq2BaRD7rjvm7SJU0j1Z5DkFmsClJRHc6pRgrlLKwW50ggCWDvkhBpPq3b3tSddEYYQ
	IgRw1OKsDNRTTklrN8v6jmrtl/QTUF+3rRAjRCRICanNPY11XQ7UXMoYArpJ5EDv4op1n38kJQz
	KVRDH32cdiSKYx8bsYNDglKR/Q4lGi0oMAUz9BthNuWjIaSEeKYsfCoQGq9W4XruxCBJo+M1CUn
	baXJ6Yn7x/UiM+GEjboHk
X-Received: by 2002:a05:6000:4b1e:b0:48c:7143:610c with SMTP id ffacd0b85a97d-4abb2910b8fmr57195243f8f.36.1795957238844;
        Sun, 29 Nov 2026 05:00:38 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm56442101f8f.6.2026.11.29.05.00.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:00:38 -0800 (PST)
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
Subject: [PATCH 3/5] drm/panel: s6e88a0-ams452ef01: set prepare_prev_first
Date: Sun, 29 Nov 2026 16:00:24 +0300
Message-ID: <20261129130026.581466-4-vlwwwwww@gmail.com>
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

From: Stephan Gerhold <stephan@gerhold.net>

This is needed to be able to send DSI commands when DRM_PANEL_BRIDGE is
used, because otherwise the DSI host is powered up after the panel
pre_enable() hook is called.

Signed-off-by: Stephan Gerhold <stephan@gerhold.net>
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
index 2178e03e4..a4063a5af 100644
--- a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
+++ b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
@@ -195,6 +195,7 @@ static int s6e88a0_ams452ef01_probe(struct mipi_dsi_device *dsi)
 	dsi->lanes = 2;
 	dsi->format = MIPI_DSI_FMT_RGB888;
 	dsi->mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST;
+	ctx->panel.prepare_prev_first = true;
 
 	ret = devm_drm_panel_add(dev, &ctx->panel);
 	if (ret)
-- 
2.43.0

