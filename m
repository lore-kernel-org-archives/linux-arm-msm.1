Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797702936;
	b=02w8QkOKhqGJeJWTPCrckzGT/ivAGOx5uKsKPyohjHAKOAFKF6vkWMV4aFGgZ5SfAkRs
	 ftj9GNBiQp1MyEVDH3j+HwzBLdMboJAkohcM4j/NpoasN8NET5F804ButSY8NKRTkocHg
	 w1NCNe2AFYmvNv8/M59k+z0Q77hwzXDTUcYtRKNcQUgaDCchXC8B+1avGSlgg8SruehsP
	 9gHC1gUumFe/XPGUYV0fVq+9RJLZml+ykHnhhj/2GY7BbcA9XORRfe++6mYBSTQMCg1PR
	 HBQ973RDbYDrSv4ZDrbRNTcegy0BXYKTKpV7YtZqyqRX6XsOO6Zl4NEFHJNtKbVU4PQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702936;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tRmsVwZvyA4gEWcPuLtz6Q6Vc0Mo4qhmciMS8PSBqxA=;
	b=pDAvhfm2ylOgpLgb37ofoYRvpBk+cbVxo2OQEHUoybg0oYiGbdJSMVGQw4SVudLONlek
	 UFBoxXdP7MXvdUKQDtjhnGejtwLG8KilHELC+vLr9PSntoA8F/i2PfhK0D5twWaN99Ve+
	 rBav1RZjPxtmWzzEFuFjQH5XuYwdxm5VF4mm1Sqa4sj5ZRFhwexN9g3ZgSJWuBXsbeNi9
	 rKn5o2xqRMAKV2WtHiTbgMV6cOLnNWvwCoPRSjzQ1ZQfe6yG2S3ncTFUsTurkqhEucWmr
	 aH6EdhqWanbpvps3LPyuvW62bqnkcbFs2og1RGHQ7BJjwINMi8C+AtYWavUd4S7BF1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvCKeTkO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7621D606A32F
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 17:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvCKeTkO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797702936;
	b=DXRFJcBgmONVEfKmNYs+AYs4PS7PJy0J5cD1exlSxobzi0cRb9NOCVIpH2WP+gP0h/JH
	 eb6Vniv2+hvasDaflsjjnUS0PUwbY8VufXjYfrLgJQQ3simELsgB/1mNEdpmubwWDaL0u
	 0BBPQ+h2YfJlZHm/oMQJSAAH9vHVxjbLzFUpfWxax2dkyPBiPGkqbywCvw0GEUu0gvbQq
	 pEHp/eAcHNgTpfo51505XQRAY15iCelZj5IRTodLkQ8siF4AlOHR9ZH+lUCrQYeeB/+5m
	 qFKVwD3XDtpjWpPIM/MtTMqxQsQxa6a3FxTGHR9aCsw+YvpC46+0540dd3kM9chEQVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797702936;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tRmsVwZvyA4gEWcPuLtz6Q6Vc0Mo4qhmciMS8PSBqxA=;
	b=FOIlo11xHjY7Az65Eh7OIIiOaapyvXXAK4fC/CK8HMUhAlrAXKX/j1JjGrQKbS+ZjNT8
	 anEzdLPPG25+44RFO71a6nS2akAnEQA6cBfGqnoLlIh6Ua38LuatPjRnYm7LJS5Y7uyXh
	 lh1e/BuzEIkxXMDkA9ZOVeC41h0zdGj03kxkGuOZss6eXkb4CUTXIM9c4ybutrNGU69bi
	 XUxSUP128HCgYeq6JipAbrxu0rE5xrwFdt6Oz8XPNd35ISooGXxHXoRog4mNFzIyNMXnz
	 MJaEzMjECJPs64ktEIi70ridLVxPdNr2W8pkWS211Y0rY9O9LPHSxyvvKk/QqDKk7XA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CAF961F000D9;
	Sat, 19 Dec 2026 17:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797702936;
	bh=tRmsVwZvyA4gEWcPuLtz6Q6Vc0Mo4qhmciMS8PSBqxA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dvCKeTkOmImTeHGd6rVCyC/eV6T4mXfxqYa9IbXoB/fuSxnrVWwD6XvGlfSwEH8Bl
	 tgXEg22thE1GKFvLJbtZI+Ev4XRb3CvKh6MpEs87r4KkmBn6V6BFt1yDoaELtXA3FJ
	 FVHHErJRlIMQdr6qW4lPCN5VVw2hDalMaFpZPRoUbV0PL07s66nFI1ET2MHt5rmE6+
	 TJqenK8y13OUrbu48adOSrVjUKzjf/nkQCY2QMYdl+snBsgIPwJkxN+8foPdtlSzGY
	 0jF58pwAW6arhtzFU81iymmJ/cka6bwAQWI3qCIerBX9vW6073uTQNXGOyfp+SihQq
	 1tmQRIthgyEIw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C32655988;
	Sat, 19 Dec 2026 17:55:35 +0000 (UTC)
From: Demeter Barna via B4 Relay <devnull+me.fromdisposition.org@kernel.org>
Date: Sat, 19 Dec 2026 17:55:32 +0000
Subject: [PATCH] drm/panel: visionox-vtdr6130: Keep the panel in reset from
 probe
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-vtdr6130-reset-at-probe-v1-1-38c064119a93@fromdisposition.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMPQ7CMAxA4atUnrEUO6L8XAUxJKkBM7SVHSqkq
 ncnwPgN763gYioO524Fk0Vdp7GBdh2URxrvgjo0AwfuiemESx2spxjQxKViqjjblAUzl0M6hhh
 pz9Dq2eSm79/5cv3bX/kppX53sG0fwaJrkHsAAAA=
X-Change-ID: 20261219-vtdr6130-reset-at-probe-b2c7a8033152
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Roman Linev <admin@mswin.me>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Demeter Barna <me@fromdisposition.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797702934; l=2303;
 i=me@fromdisposition.org; s=20261012; h=from:subject:message-id;
 bh=x+1PP6so4KNOEMhAbnQJUBPOyevOCEgum2qh0/ge708=;
 b=aIzDqtPi3V2wS4yRaRCFaGD7E3R4YG2s20DESMhHNhg9QAqYQL0SLXl6dzkfpWH5jmfz1S3gg
 0YEuhewWB+2APugCDHlvgK8SD5jAmqnqnuMnbt+VCNQt8w+DYK1q231
X-Developer-Key: i=me@fromdisposition.org; a=ed25519;
 pk=S0QFlGq1BQEaAtPPdAH8YKEOXMeRuSkTgctXuvtU+1Y=
X-Endpoint-Received: by B4 Relay for me@fromdisposition.org/20261012 with
 auth_id=1163
X-Original-From: Demeter Barna <me@fromdisposition.org>
Reply-To: me@fromdisposition.org
Content-Transfer-Encoding: 7bit

From: Demeter Barna <me@fromdisposition.org>

The driver requests the reset GPIO deasserted, so a panel that the
bootloader left on keeps running until the first prepare. Prepare then
resets the running panel and starts sending the init sequence about
10 ms later. After a reset while awake the panel ignores commands for
about 100 ms, so Set Tear On and Exit Sleep Mode get lost. The panel
stays asleep, sends no TE, and the screen stays black until it is
turned off and on again.

Request the reset GPIO asserted instead, as most panel drivers do. The
panel then stays in reset from probe until the first prepare, which
took 175-305 ms in testing, so it is ready when the init sequence
comes. Later resets come after unprepare(), which puts the panel to
sleep first, so they are not affected.

The same fix was made for the Sony ACX565AKM panel in commit
7c4bada12d32 ("drm/panel: sony-acx565akm: Fix race condition in probe").

Fixes: 2349183d32d8 ("drm/panel: add visionox vtdr6130 DSI panel driver")
Signed-off-by: Demeter Barna <me@fromdisposition.org>
---
Tested on the Razer Edge 5G: without this change the screen stays black
until it is turned off and on again, with it the picture comes up at
once. Other boards with this panel were not tested.

It became visible after commit da435413e636 ("clk: qcom:

dispcc-sm8250: Don't park mdp_clk_src at registration") in linux-next.
---
 drivers/gpu/drm/panel/panel-visionox-vtdr6130.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panel/panel-visionox-vtdr6130.c b/drivers/gpu/drm/panel/panel-visionox-vtdr6130.c
index d0db128cd..5732ab564 100644
--- a/drivers/gpu/drm/panel/panel-visionox-vtdr6130.c
+++ b/drivers/gpu/drm/panel/panel-visionox-vtdr6130.c
@@ -429,7 +429,7 @@ static int visionox_vtdr6130_probe(struct mipi_dsi_device *dsi)
 	if (ret < 0)
 		return ret;
 
-	ctx->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
+	ctx->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
 	if (IS_ERR(ctx->reset_gpio))
 		return dev_err_probe(dev, PTR_ERR(ctx->reset_gpio),
 				     "Failed to get reset-gpios\n");

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261219-vtdr6130-reset-at-probe-b2c7a8033152

Best regards,
--  
Demeter Barna <me@fromdisposition.org>


