Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911917;
	b=CFIrfJdZMCT1+1L+APyj2k33o3GxVGBz+t2Lcce3xZQr+9FnxPc1ZjETxwrIyj4Ga5oc
	 wM+AlnvauF/XCkO6dkJjrDIUZk98RhUTUApXzfufDRuXdhmvwp4lahY3AIphizc1eAIRY
	 PB4LfFwsGpeN9zlGT+5z/BNhLIV2/grqIenG8fOKTbdeMnSR/1POvGgMYzGZY+5O9nFTq
	 hDnT9cv1T5z3KFgkf5FUs4JiqF1lkwpw73LRHoUW91Ft8Jh/c9e9zK6vZ4TRYknzg4WZF
	 Z8ajbt8fduPjyRYAefev08NnpheS2MIfCeohGyEflllvyRzKxi0wQQWK7M7S+TUUSQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M612Nl4lfju4vo/hLA7z4CkJST4vuSniUzavd9fH82s=;
	b=nxTAxkZrioCUdBE1M2G42Lm+6L23GS0crX9Km4cHzLdNwjLjwhpiBG+m01/c0VYkle2G
	 lTrOJRFyxbQR+7JoM/Zfr7a7we0qjbA9055hUd+bjJsJ/93lyV4PW9HEo3n0n5WlWq0ip
	 NSe/JoFpykDnNm/WUKC/qBDqNyeMIJJh58W0nDT7PIgYg1xX4tkCbhwpnM8/5At+JyGre
	 52pzUm+l+DRN1ETYz2+4ZuP1RoXWY72VxBikL5zMQcE84j2wD/TK9PhEPfoPxyyAjvu4v
	 VDg+39qz5IkvL0YjziW71riWT6DVAaWqho6zxkeYDDXCDZqr3j6alO0GhzUWGLSDLTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mgN4Cqel;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9041A606A31C
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 00:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9041A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mgN4Cqel
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb77a462c6so72941915e9.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 16:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911916; x=1796516716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M612Nl4lfju4vo/hLA7z4CkJST4vuSniUzavd9fH82s=;
        b=mgN4CqelNhl83ZzB3Ngw2p9Hq4acPq0frIxP0pKcsuLh/RI9MAAI3oHVpjpYGfD1Y3
         kPbJ5BgJbTF8o374Fzr4JDTiMXJ352r6UqckQ6uAYGm2NdvaLWzdPSQtSgP25gGJuhSE
         13dGEziwwA7NYQe3O5m2S6cEcZ1tXi5GuhXDnY9RKoHAaxyPXIL/H2w+av1kdZQqdn0i
         zkTMcznx4aC8SYG2JUROGDhuqb2Lz0pC8upFy+stmtlVmeY8AW3OjGBdQn0Hw/LETQ84
         BxYltkI27/tDNV1JgIHHD6MY9H6UZHlOgcdE9UUGuIfz7/qrFfFTLX+FFET8W2QZamk7
         NWTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911916; x=1796516716;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M612Nl4lfju4vo/hLA7z4CkJST4vuSniUzavd9fH82s=;
        b=qf4edlxVlOFhfP83pNEIoXGDmT2MbgokN/mkHzmiagAjTvR0FYJP2VrQKsVRwAVsrj
         l7cOQ9skaPAayalGMGigHn8wA6ldnsz4GvjcnvKyPZifoqX8AZM8wMcp7oxjckd88/WB
         RdcBkJFeqeWYbFlOCB8djxQMhNsuHQrHO5DSKV00FWWJWRjZ2IOFVMWyfG8K7gSqyILZ
         3lPFWXwoj0EfEv/ybsu+6Ci3SkEmEsTvyd9uscflhUgGEqKRBrPEiy7lxrZmijPbdPTx
         0EzWTmGFHDVkelyjj7VbhvVKNx7jIFCx8xePhfNL+TmXuWEO6z7NgVjk1YFxh5SBzICz
         DkgQ==
X-Forwarded-Encrypted: i=1; AL+hErEtJUje/22ChYhLmqnOhujwT6Rsnnmlt+XbkSLwmuR7UjE0c6rYxP1NCqGfTyNjJB8IX/bXCrutRnJR884q@vger.kernel.org
X-Gm-Message-State: APuU4Z+cvOw0FwRB8/gSF18wEOq+eWx/qflINjoQ1Neuh5NfBADDQ6cl
	//KKJudAv98WbxLeufLi4ZBhRYqog09mC9Z9hHKCtTDUZ47h/N6ochY/
X-Gm-Gg: AZFdTZcId7zJ8Vle68bnHjb+wiWKZtlhkr08HJBzsqthdGkxxL+dBqBQlhpi7gqZYGC
	Q+lijeXHDBpU8op3BkplFMMOInKksTNtQ/Cn6lWtn+tqB0KGbQWk0YQh4067kJFtDgH9LfgxRFX
	IVH3rtVdnjynUUbaJVpo0mfOY2CcWJdq+N7bPtZn5Ym0BrXGle5XyEaQqBG/tas2fEa63de1BMC
	QDm2n8HnerkmiwjdszqyJcVHGc0b8X3o6XHA1lDicZn55PU+9ijo0Nhj+/iBb+quEubFGdQyb1r
	KzrgtJ+ZHPGxwWUvl07HcjYnKjuAvNfqc8IdZVk65jQ/cmX6Hn6Texp1QmPLiXiZM3KJwnrpfze
	4esOiVCXp9uqNxKhUAzIfz6bg1p8brbBY3MNJx4P0gKo7SFiwF47vPyX0237cXtuWAxYGc79fut
	uTV+od8TIEG1vZYdBmDIREr1q4JeMrX1AlV2VwNiF0E/gIFH0SFjkQOUW/USdKZmtolcXBNAIxd
	7Ij9ygH/6kmKdOxNtORlg/5L5r1blVWEPzuyAa22lMFpI80ucxP2jAikjNrPaJLffuDPTiq23fe
	kO0yx+JuYYYS+CK+pl4GSI0E7QNXabqFBOBEH65h4lKT6T3ZcD9dr0k1m3g+UuAUzs0XCx9oT9U
	=
X-Received: by 2002:a05:600c:4504:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bb887fc396mr589799025e9.3.1795911915875;
        Sat, 28 Nov 2026 16:25:15 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm31325618f8f.54.2026.11.28.16.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:25:14 -0800 (PST)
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
Subject: [PATCH 0/3] drm/panel: s6e88a0-ams452ef01: prepare_prev_first, disable, and backlight support
Date: Sun, 29 Nov 2026 03:25:09 +0300
Message-ID: <20261129002512.993570-1-vlwwwwww@gmail.com>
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

This series brings up proper power sequencing, glitch-free blanking, and
AMOLED backlight control ("smart dimming") for the Samsung AMS452EF01
panel with S6E88A0 controller (used on Samsung Galaxy A3 2015 / MSM8916):

- Patch 1 sets prepare_prev_first = true so the DSI host is powered on
  before prepare() sends DCS init commands and reads MTP calibration.
- Patch 2 moves MIPI_DCS_SET_DISPLAY_OFF + 35 ms delay into a .disable
  callback so the panel blanks while the video stream is still active,
  avoiding ~160 ms of noise/stripes on screen blank.
- Patch 3 adds full 62-level smart-dimming backlight support (MTP
  calibration read on first prepare, revA/revC gamma generation, AOR and
  ELVSS tables, HS DCS updates) and adds `depends on
  BACKLIGHT_CLASS_DEVICE` in Kconfig.

Note: on MSM8916, smooth video-mode backlight updates also benefit from
the independent drm/msm/dsi patch skipping dsi_wait4video_eng_busy()
when BLOCK_DMA_WITHIN_FRAME is set:
https://lore.kernel.org/linux-arm-msm/20261129000502.983904-1-vlwwwwww@gmail.com/
(no compile-time or API dependency between the two series).

Tested on Samsung Galaxy A3 (SM-A300F, rev C panel).

Vladimir Bely (3):
  drm/panel: s6e88a0-ams452ef01: set prepare_prev_first
  drm/panel: s6e88a0-ams452ef01: move display off to disable callback
  drm/panel: s6e88a0-ams452ef01: add backlight support

 drivers/gpu/drm/panel/Kconfig                 |   1 +
 .../panel/panel-samsung-s6e88a0-ams452ef01.c  | 830 +++++++++++++++++-
 2 files changed, 829 insertions(+), 2 deletions(-)


base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
-- 
2.43.0

