Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621869;
	b=oYbGlnEpUPA8fg2qe/popzNxf7E3vf4lCGSLAh2yM9cCVhrJtctaRnjIIsTyduM2OSmm
	 loa+uZOZCmxDFXFbfsBKCD+g8bppv9ChW8As8LAIcnFDdHEE7F1ZRbpOdEMeKd8R063ch
	 /eiwlX1OAeWMAetkZyp5UKUem0UgWdPSp4vDmwXEaMH06sj+IFUEfeDmBltGd0Tgk1qWv
	 CTv8e7O/UK89CR+YV3yJkzKtlD4HAhfQDjbEDT907VDIqaaDMWfyVdQqSwx0V1xOiJUqL
	 ZpcQPvTfpEM8o9zSr9PkydqzhbgnfZwfruvnPhdWwYSfcxNpXf9kC5/gFNSfm/fAT7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621869;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nKg+2zM4O4lFby0y3NRiUKxSz5qAaBjhoE2v3+4/pEA=;
	b=nGG2zy2Vwq91tFSawg6gtlehXrNRpsXm3sZa1EtPkrDWNmmSNlQkNUCrEcDw6yohCOy8
	 oZyg7fwOgGuZjR3QVWGBK4YKbHVP5j2C5ipx5aAWA/Qpy6UneGFx1RtsiZNp2K131f/0u
	 hgDW9yrcyaAx3ANXPFngjcvBNYN638LjUqavohnBztYux1zgiW1ZxJH2tkKwnryIKu+gG
	 ZyrbVFL1issgbrJQoF/gxnK/YBKQzVxfY/oFB4Kem6HmqgkGfHief7bfZ1DJnK/05ebud
	 mWdtLgfmPF5bzscVdAeoWzf9ef8WPdmP5c9LuHMW6C93JE5cSCtjOwxZ/LWRxzjneNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOmN2cUY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7169C606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOmN2cUY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E54A91F000DC;
	Wed, 30 Dec 2026 09:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621869;
	bh=nKg+2zM4O4lFby0y3NRiUKxSz5qAaBjhoE2v3+4/pEA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lOmN2cUYjNA+KCHAvl9gbL8V3v7KEc7mxcJz4vFjjOh8UDM1FxTyB5Ie5Qf0SKZ53
	 FCW+L8fsvjDYCR1j/4FU/RL0d3tHUkNIhr8agO06ydBPm4VwrmsYQcRro0jXdDBnen
	 1V0dOqcVZh7igdUhekOap6HuFQfAVL8j4hJBxRUPiXLUR/na7iyFOSa01slPSnew4H
	 3bSeADAn1M85zrsWIpO+O7BTjxgQEcxSDN9xrKJkDTzDcVOEojBVeB9E3Pqy2FQfsa
	 SdBtzywl0IlLlyHkwvej52AA6Cj1+EAbjCyVLT4KVZiUxgDwcEfm12zrDGMjdnDPc1
	 GQ0xpewnvVcLw==
Message-ID: <sashiko-outbox-292556@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 3/3] media: i2c: y700-camera: add hblank/vblank
 controls and selection rectangles
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <179862131654.2440.15131548572482726715@163.com>
References: <179862131087.2440.5250241404471846995@163.com>
 <179862131654.2440.15131548572482726715@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 09:11:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: y700_remove() calls y700_power_off() unbalanced when
  CONFIG_PM=3Dn
--

commit 2e4a8bb424efd210bf1474fff6e6e11ff347f548
Author: River Zhou <riverzhou2000@163.com>

media: i2c: y700-camera: add hblank/vblank controls and selection rectangles

This commit adds read-only horizontal and vertical blanking controls and
implements the get_selection pad callback for the Y700 camera sensors.

> diff --git a/drivers/media/i2c/y700-camera.c b/drivers/media/i2c/y700-cam=
era.c
> index 869f3a42d5e19..dfc1148bbdac7 100644
> --- a/drivers/media/i2c/y700-camera.c
> +++ b/drivers/media/i2c/y700-camera.c

[ ... ]

[Severity: Medium]
Can y700_remove() call y700_power_off() on an already powered-off sensor
when CONFIG_PM is disabled?

VIDEO_Y700_CAMERA does not depend on PM, and commit "media: i2c: add Y700
S5K4H7 and OV13B10 sensor driver" powers the sensor off in y700_probe()
right after y700_identify():

drivers/media/i2c/y700-camera.c:y700_remove() {
	...
	pm_runtime_disable(s->dev);
	if (!pm_runtime_status_suspended(s->dev)) {
		y700_power_off(s->dev);
		pm_runtime_set_suspended(s->dev);
	}
	...
}

With CONFIG_PM disabled, pm_runtime_status_suspended() always returns false
and runtime PM helpers are no-ops.  Unbinding the driver then calls
y700_power_off() with clock and regulator enable counts at zero, triggering
warnings in clk_core_disable() and _regulator_disable().

Leaving the sensor powered on at the end of y700_probe() with
pm_runtime_set_active(), pm_runtime_enable(), and pm_runtime_idle(), or
adding a Kconfig dependency on PM, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179862131087.2440.5=
250241404471846995@163.com?part=3D3
