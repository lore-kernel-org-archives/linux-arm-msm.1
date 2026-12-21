Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841362;
	b=3f2t3lZApr1YdHJxc2+FEkmR64VKb32TZqHAVtrYhuTJ7vpQ8VAJujlTqlybcWgZZlZE
	 lu0v5zh4nkoYgUR5n4Rn7iZD3QDj9Jl6L1jfLvaTCAJ5m9Mkuk/K8Y3rNs18N7OMnWgAn
	 pFb83Ss2rrqlbgrhEc4sSJz4fp6rc0uWImKvF22iaTURr22/C00vFvUHn8hTIgtmScPJM
	 ddhfgGWSA2ELVdwNHuL5m/cigvA0DtomDBB6J/zPduKQTtvAuuUNMG2cojkicbh1vmsuJ
	 wHtzYB2vqF+oPBSk9xAPIkjXRm4pjOF0kuW/TYG17r+wcKoPUA9eD1ANM/VVEE6PA4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841362;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:Subject:
	 Cc:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=kvBSts03iJJ+hqWAHEk/CtnIk6X/buipqxECGWXn2c0=;
	b=Lw5oXJCcYdsZ840FKeplityb+CNHcwgliF3yc57djTNIF6Ujfkifn6UqbS2JJY/aNY+n
	 dNRfdHK4Yd+x3suQQ4EF2Ny9WJFe1+KxgrdnIHW5opv2HjaETdwKJXYqrYhdLcxSSC4aS
	 vJH5dKxNcXvY5upYprSuFaso78C9k5zELwsXTR49dxx16PoH/KlakQnn/IfJlS2KKsmgN
	 KIlETkaEJEI7m/GtCzmnELG/tUV0z21XGN3AWO8b8pNlq+SFCNoO4RQrgmH7ABscZ0XQ+
	 UTTmz3J0/x1wM4Lp+BQp+L50Q/4d6g0wVLFT9d2mluJtOu1+MzvRNTPjikUwju6FTSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jmNwUWY4;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B032A606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B032A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jmNwUWY4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 93264C10B70;
	Mon, 21 Dec 2026 08:22:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5889760360;
	Mon, 21 Dec 2026 08:22:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5CBE4103C10DB;
	Mon, 21 Dec 2026 09:22:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797841351; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=kvBSts03iJJ+hqWAHEk/CtnIk6X/buipqxECGWXn2c0=;
	b=jmNwUWY4lbkis/iYEXCsFlWHvI6vS5wiJ+tDqwGk87CqKaHoGmWKO81N65vITtNnki3HIo
	nQf59CsafpJnivaR1hM4DDcvOEljyeX+ry/QKKve7zgkK+H416qK+7HVhqBvdm5lto9htr
	+yCSDLxFi7I30YSLM8AoEXrxDgCvuSzH1RtZJcj/OiY202erxA1ejie7EbXN4rVJxAzdSc
	XmlFZQO9I+iTAr9lDMhSdWA16nA6R7vUt7Et5Bd/GSYVZ7Jxoui9AKVrlh4jDgQphOA2gL
	B3Rc/x4Zb2cNE2T7+0buxzj5oaEtgKYZqYdWuVwAJcWL0luhD2KniFLbNHWg1A==
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 09:22:21 +0100
Message-Id: <DNQ9KEH35J42.19ZQXBZFDX08X@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH] drm/bridge: lt9611: Don't override ADDR strap when
 strapped low
Cc: "Andrzej Hajda" <andrzej.hajda@intel.com>, "Neil Armstrong"
 <neil.armstrong@linaro.org>, "Robert Foss" <rfoss@kernel.org>, "Laurent
 Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman"
 <jonas@kwiboo.se>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Luca
 Ceresoli" <luca.ceresoli@bootlin.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "Sam Ravnborg"
 <sam@ravnborg.org>, "Srinivas Kandagatla" <srini@kernel.org>, "Vinod Koul"
 <vkoul@kernel.org>, "Bjorn Andersson" <andersson@kernel.org>, "Hongyang
 Zhao" <hongyang.zhao@thundersoft.com>
To: "Marek Szyprowski" <m.szyprowski@samsung.com>, "open list:DRM DRIVERS"
 <dri-devel@lists.freedesktop.org>, <linux-arm-msm@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <CGME20261030074534eucas1p152cccb0576c7a59dc713845077353904@eucas1p1.samsung.com> <20261030074518.516993-1-m.szyprowski@samsung.com>
In-Reply-To: <20261030074518.516993-1-m.szyprowski@samsung.com>
X-Last-TLS-Session-Version: TLSv1.3

On Fri Oct 30, 2026 at 8:45 AM CET, Marek Szyprowski wrote:
> lt9611_sleep_setup() writes 0x8023 =3D 0x01, which overrides the ADDR
> strap and moves the chip to I2C address 0x3b, and then configures the
> ADDR pin as an output (0x8157/0x8149). On boards where the pin is
> strapped low (address 0x39, e.g. Thundercomm RUBIK Pi 3) the chip
> becomes unreachable as soon as the bridge is disabled: all further
> register accesses NACK and on resume the bridge fails with "power on
> failed", leaving HDMI dead until reboot.
>
> Skip the address override and ADDR pin setup when the device sits at
> the low-strap address.
>
> While touching this driver, also fix the misleading error messages in
> atomic disable path.
>
> Fixes: 23278bf54afe ("drm/bridge: Introduce LT9611 DSI to HDMI bridge")
> Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
