Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620121;
	b=PK6U/Gc/J1sWH6BAWakqKVyu2ct5kBoSNc9Ty+civ2z0ObtviNscNSZFjAiEy//tCWg7
	 N+d7xdNLDSZK77JgaE2ybhLZQYMh/VCtd9bZ4vZgpMlKfbs2myvJ5OdOSCyZ5y83Ewtxh
	 PgUYKBuGQrqpcF1mw57ReL02f/j/dyxWUQ4f3/2IMk305jAO2fGO7m3gUsG3p98B2Zgq7
	 zNx8p/3KiK/kw/tHibhc9aTWEAdRCVZpoYY10GHNkyCk3PclJCkizpsG559yRto9Iq9tC
	 teKDV3rIM1DMGEw//FJCCjBUJoZyYjSm9fFHKpfYjWwIG/WmP5U9tqcd3rIxVGo1ROg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620121;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A0IFcV631h0MDT+iK6L1TF8ZbaHwIydTFB0oBs/vIL8=;
	b=xI9ZTYFQtTtSua3vvMgXA6QghleKVj6JcEJvwZ5U0Dp+2d7FpougmoicnZCpPy2/6i6L
	 XjOFBveALDwFHM8qYbKC8pC2OlWhPaVmp3eY4/qYSocUfKj+kxYoOwsgx8XBEUChuQ11e
	 kQfZEEWgCpmoqvfp9bMDh0HOAT9KCD96vI81i4FpqyyyX/AZPGJWeIkCvtQZDiyxIq94E
	 k1l3zZm3cjwQ0tTBNpjv7wMKxsm0drf6cFbGJiPi568pgXgcj70GZZUslSWLP5uRvB6+U
	 OOAxnhND3UnyjXjl4a1aeAhiLJpUZMgIhlTQFQBlYwp8YM3k1cglmv1bz6pAkFqLCHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kfc7qj64;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A196F606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kfc7qj64
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40BE11F000D9;
	Wed, 30 Dec 2026 08:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620121;
	bh=A0IFcV631h0MDT+iK6L1TF8ZbaHwIydTFB0oBs/vIL8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kfc7qj64AKhks5TK4kYQIRTKhQ1HKjTkBw+c6NzWdG2/QxrzPnR3B3gLO5yt1mQvZ
	 dmQsQUFGqWVwJncriMklUB/tX+RO+vpOF/WhKiMDMyTSGUBjOnQnksXTfr/+3wrSkL
	 lT2RoStHHmRc4LGaacpJcwS6MkdTnsvQnMvmThnum/fK2FjSCC5P5cmtuTp6nU/6tA
	 V32A8q26Poae40j5IuMV1VSB4TE4n5YNU+VIOxdsAanZqtX0iktM5+fDSYG/FdV5sG
	 MsP+IkWHCpgb/sccjiAqg5BRKgMFUgf5H4Q/5NhRUZ8Dn2onMRk8Vz4HHzOyw+ljkU
	 AAznz+LL+SZ8Q==
Message-ID: <sashiko-outbox-292504@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/1] power: supply: bq27xxx: expose bq27z561 charge
 voltage
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <179861961629.18852.2325486588847250428@163.com>
References: <179861961588.18852.14684760817341920244@163.com>
 <179861961629.18852.2325486588847250428@163.com>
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
Date: Wed, 30 Dec 2026 08:42:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] power: supply: bq27xxx: bq27z561 reg/prop aliases silently
  affect bq27z746
--

commit 46ca5f1495956d09309fd9d20bcd46d9f91b10bc
Author: River Zhou <riverzhou2000@163.com>

power: supply: bq27xxx: expose bq27z561 charge voltage

This commit adds BQ27XXX_REG_CHGVOLT at address 0x30 for bq27z561 and
exposes it through POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE_MAX.

> diff --git a/drivers/power/supply/bq27xxx_battery.c b/drivers/power/suppl=
y/bq27xxx_battery.c
> index 5cc00501492d9..c799a800d109d 100644
> --- a/drivers/power/supply/bq27xxx_battery.c
> +++ b/drivers/power/supply/bq27xxx_battery.c

[ ... ]

> @@ -506,6 +522,7 @@ static u8
>  		[BQ27XXX_REG_SOC] =3D 0x2c,
>  		[BQ27XXX_REG_DCAP] =3D 0x3c,
>  		[BQ27XXX_REG_AP] =3D 0x22,
> +		[BQ27XXX_REG_CHGVOLT] =3D 0x30,
>  		BQ27XXX_DM_REG_ROWS,
>  	},
>  #define bq27z746_regs bq27z561_regs

[ ... ]

> @@ -843,6 +863,7 @@ static enum power_supply_property bq27z561_props[] =
=3D {
>  	POWER_SUPPLY_PROP_POWER_AVG,
>  	POWER_SUPPLY_PROP_HEALTH,
>  	POWER_SUPPLY_PROP_MANUFACTURER,
> +	POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE_MAX,
>  };
> =20
>  #define bq27z746_props bq27z561_props

[Severity: Medium]
Should bq27z746 also inherit register 0x30 and
POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE_MAX?

Because bq27z746_regs and bq27z746_props are aliased to bq27z561_regs and
bq27z561_props, this change also enables register 0x30 reads on bq27z746,
despite the commit message stating the register is marked INVALID_REG_ADDR
in all other register maps.

Commit abe09806ef8b ("power: supply: bq27xxx: add support for bq27z746")
notes that the bq27z746 standard register map is a subset of bq27z561, so
reading 0x30 on bq27z746 may return invalid data or I2C errors if it is
absent, and overrides any DT constant-charge-voltage-max-microvolt value.

If bq27z746 does not support register 0x30, split bq27z746_regs and
bq27z746_props from bq27z561; otherwise note bq27z746 in the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179861961588.18852.=
14684760817341920244@163.com?part=3D1
