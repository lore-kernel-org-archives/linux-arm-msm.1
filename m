Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475332;
	b=EbueA/b6rQFgZKWaBEDJova6cpwQRGr/4c2v5Ui1wxdAG3IvA7q/Z46fogLO12wXWb/5
	 N6/T3RBpigymx4LYSzq8X8BgHf1z035ewobtDQu6hGFKTvaGin9e1TsJbGDcepyctserQ
	 dBnVuV864Ujq1ufPw++fqo/6w6zjSXxM6l7YOpTJ/VJxwFuRkHBXdMi7F0icmIEz4fGhs
	 sqYfFKbCOlZKKvBOuR7AuYVzNIiaDeUVPUPQEH/LFNUr5dZBebYVUpGxd/rPB0ZW0bxFf
	 vKsJeM+t3pUT0rMKDCCXEpAIgSPZnOA3CrW8QXWQ6+wAaZ8EJv+diDrjO65Dgu3Qs4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475332;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6jMd771diIiAaIzLgjZh4sjPJGdL+pyh2Bva95BTFz4=;
	b=3tMjebM00weV3cDEsFl2Ef7xc9LRM5d4nbE1uP3t3Yf35QVD/J+kba/VeQW1QXDx78/K
	 rWhtqIFKFFiAyB3M7V7w14KEZ3jQoZYsF8ClkauqZy4UnobSAW5b6NR3w2Th9VahFJU/1
	 PzbQ81padP+fS9y8a54bVQu7A41Y91qruXx7/+PBscjDcEhwnWIaeNxKY4mSuyhxuaCQj
	 Y0ty63Xz7N8sv4bXoVVRT9g0gwTjSni9V4Mjcrx+Tn9LzUUqkmxpxWjfePe+GKGJ77IrR
	 I2QdkPRCALnlWryYqIiXs8utF8yzS00L4tfRT0o/o1aISvFchM6aSisMu1lH631UGxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKISAZeg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2DF606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 16:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKISAZeg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 692051F000DB;
	Mon, 28 Dec 2026 16:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798475332;
	bh=6jMd771diIiAaIzLgjZh4sjPJGdL+pyh2Bva95BTFz4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hKISAZeg/YKFD+uUu4rDEi5aV09z1Xzz5U2LhtPTnxOrPx1M5oyTB0S1TGw82b5I0
	 pYOfX+jJb2N3TK6y7MyaHwTM0IMYtzzQSO8XVISccDFSNjuWMpdY1A1RnihxIacvRj
	 xWvoIt8uzsw52JwU2cM8JR//u0EfHklA5FZ6txDkT+evHZa6QmZoh6USIllT1TlTUb
	 KMADhpUz9OpINLqAwqw6cvNQ59FARmMaTVNatXoK7kZNMp/oH4vyEp+SYlIgbUFa+g
	 Qe/I27qKvnW/5w4NKtL7v4AJ+8/qhdjsJvEDg+XfbS5s+YKM2ANLr2UlyX315abosu
	 dZfeXU9TBmxKg==
Message-ID: <sashiko-outbox-290617@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] power: supply: bq27xxx: expose the gauge charge
 voltage
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261228161700.6363-1-riverzhou2000@163.com>
References: <river-v2-05-power-cover-20261228@163.com>
 <20261228161700.6363-1-riverzhou2000@163.com>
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
Date: Mon, 28 Dec 2026 16:28:52 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] power: supply: bq27xxx: omitted REG_CHGVOLT reads reg 0x00 on
  other chips
- [Medium] power: supply: bq27xxx: bq27xxx_battery_get_property()
  ignores read errors
- [Medium] power: supply: bq27xxx: unlocked cache.charge_voltage read
  races update
- [Medium] power: supply: bq27xxx: GAUGE_VOLTAGE breaks microvolt unit
  and UAPI rules
- [Medium] power: supply: bq27xxx: bq27xxx_battery_get_property() drops
  read errors
- [Medium] power: supply: missing GAUGE_VOLTAGE attr in
  power_supply_attrs[] in patch 1
- [Low] power: supply: bq27xxx: eager REG_CHGVOLT polling adds bus/lock
  overhead
--

commit c55ca1b889fa1d56b9ed898709b1976589d3fe3a
Author: River Zhou <riverzhou2000@163.com>

power: supply: bq27xxx: expose the gauge charge voltage

This commit adds BQ27XXX_REG_CHGVOLT (0x30) to the bq27z561 register map,
caches its value in bq27xxx_battery_update_unlocked(), and exposes it as a
new POWER_SUPPLY_PROP_GAUGE_VOLTAGE property.

> diff --git a/drivers/power/supply/bq27xxx_battery.c b/drivers/power/suppl=
y/bq27xxx_battery.c
> index 45f0e39b8c2dd..f71b6d7928da7 100644
> --- a/drivers/power/supply/bq27xxx_battery.c
> +++ b/drivers/power/supply/bq27xxx_battery.c

[ ... ]

> @@ -499,6 +500,7 @@ static u8
>  		[BQ27XXX_REG_SOC] =3D 0x2c,
>  		[BQ27XXX_REG_DCAP] =3D 0x3c,
>  		[BQ27XXX_REG_AP] =3D 0x22,
> +		[BQ27XXX_REG_CHGVOLT] =3D 0x30,
>  		BQ27XXX_DM_REG_ROWS,
>  	},
>  	bq28z610_regs[BQ27XXX_REG_MAX] =3D {

[Severity: Medium]
Does leaving BQ27XXX_REG_CHGVOLT uninitialized in the other 18 register maps
cause unintended reads of register 0x00 on every other bq27xxx chip?

INVALID_REG_ADDR is 0xff, so static zero-initialization leaves
di->regs[BQ27XXX_REG_CHGVOLT] set to 0x00 in all non-bq27z561 tables.  The
check against INVALID_REG_ADDR in bq27xxx_battery_update_unlocked() then
passes and issues a 16-bit read of register 0x00 on every update.  On
bq27521 register 0x00 is unmapped, on 1-wire HDQ gauges it runs multiple
slow transfers across unrelated 8-bit registers 0x00 and 0x01, and on other
I2C gauges it reads Control() concurrently with bq27xxx_battery_settings().

Unsupported register tables should initialize [BQ27XXX_REG_CHGVOLT] to
INVALID_REG_ADDR.

[ ... ]

> @@ -1923,6 +1926,8 @@ static void bq27xxx_battery_update_unlocked(struct =
bq27xxx_device_info *di)
>  		cache.flags =3D -ENODEV; /* bq27000 hdq read error */
>  	if (cache.flags >=3D 0) {
>  		cache.capacity =3D bq27xxx_battery_read_soc(di);
> +		if (di->regs[BQ27XXX_REG_CHGVOLT] !=3D INVALID_REG_ADDR)
> +			cache.charge_voltage =3D bq27xxx_read(di, BQ27XXX_REG_CHGVOLT, false);
> =20
>  		/*
>  		 * On gauges with signed current reporting the current must be

[Severity: Low]
Why is BQ27XXX_REG_CHGVOLT polled on every update instead of being read on
demand?

cache.charge_voltage is not checked in the power_supply_changed() condition
in bq27xxx_battery_update_unlocked().  Reading it here adds an extra I2C
transfer (and potential -EBUSY retry sleeps in bq27xxx_battery_i2c_read())
under di->lock on every poll, IRQ, and 5-second refresh even when nobody
queries the property.

Reading BQ27XXX_REG_CHGVOLT on demand in bq27xxx_battery_get_property(),
matching bq27xxx_battery_voltage(), avoids the extra bus traffic and caching
overhead.

[ ... ]

> @@ -2209,6 +2214,9 @@ static int bq27xxx_battery_get_property(struct powe=
r_supply *psy,
>  	case POWER_SUPPLY_PROP_MANUFACTURER:
>  		val->strval =3D BQ27XXX_MANUFACTURER;
>  		break;
> +	case POWER_SUPPLY_PROP_GAUGE_VOLTAGE:
> +		val->intval =3D di->cache.charge_voltage;
> +		break;
>  	default:
>  		return -EINVAL;
>  	}

[Severity: Medium]
Can POWER_SUPPLY_PROP_GAUGE_VOLTAGE return 0 with a negative errno in
val->intval when reading BQ27XXX_REG_CHGVOLT fails?

If BQ27XXX_REG_FLAGS succeeds in bq27xxx_battery_update_unlocked() and the
subsequent bq27xxx_read() of BQ27XXX_REG_CHGVOLT fails on I2C, the negative
error code is stored in di->cache.charge_voltage.  Unlike
POWER_SUPPLY_PROP_CAPACITY, which checks for errors via
bq27xxx_simple_value(), this case copies di->cache.charge_voltage directly
and returns 0, reporting a bogus negative voltage to sysfs and charger
policy consumers.

[Severity: Medium]
Does reading di->cache.charge_voltage outside di->lock introduce a data race
with bq27xxx_battery_update_unlocked()?

Adding charge_voltage grows struct bq27xxx_reg_cache to 12 bytes, so the
struct assignment di->cache =3D cache is non-atomic even on 64-bit systems.
Because bq27xxx_battery_get_property() unlocks di->lock before checking
di->cache.flags and reading di->cache.charge_voltage, a concurrent update
from bq27xxx_battery_irq_handler_thread() can interleave:

CPU0                              CPU1
bq27xxx_battery_get_property()
  mutex_lock(&di->lock)
  mutex_unlock(&di->lock)
  di->cache.flags >=3D 0
                                  bq27xxx_battery_irq_handler_thread()
                                    bq27xxx_battery_update_unlocked()
                                      cache.flags =3D -EIO
                                      cache.charge_voltage =3D 0
                                      di->cache =3D cache
  val->intval =3D di->cache.charge_voltage  <-- returns 0 on error

The reader then succeeds with a bogus 0 voltage instead of propagating the
error.  Snapshotting di->cache under di->lock, or reading
BQ27XXX_REG_CHGVOLT on demand, avoids the race.

[ ... ]

> diff --git a/include/linux/power_supply.h b/include/linux/power_supply.h
> index 7a5e4c3242a01..6644bcd2627cf 100644
> --- a/include/linux/power_supply.h
> +++ b/include/linux/power_supply.h
> @@ -178,6 +178,7 @@ enum power_supply_property {
>  	POWER_SUPPLY_PROP_MANUFACTURE_DAY,
>  	POWER_SUPPLY_PROP_INTERNAL_RESISTANCE,
>  	POWER_SUPPLY_PROP_STATE_OF_HEALTH,
> +	POWER_SUPPLY_PROP_GAUGE_VOLTAGE, /* bq27xxx: gauge Charge Voltage (mV) =
*/
>  	/* Properties of type `const char *' */
>  	POWER_SUPPLY_PROP_MODEL_NAME,
>  	POWER_SUPPLY_PROP_MANUFACTURER,

[Severity: Medium]
Should POWER_SUPPLY_PROP_GAUGE_VOLTAGE be replaced with an existing standard
microvolt property instead of adding a chip-specific millivolt property?

The power_supply class requires all voltages in microvolts (as documented in
include/linux/power_supply.h and Documentation/power/power_supply_class.rst=
),
and other voltage getters such as bq27xxx_battery_voltage() scale raw
millivolt registers by 1000.  Exposing raw millivolts here creates a 1000x
unit mismatch with the subsystem ABI, and adds an undocumented global
property when existing drivers already use standard properties such as
POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE_MAX (in sbs-battery.c) or
POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE for gauge charge voltage.

[Severity: Medium]
Does adding POWER_SUPPLY_PROP_GAUGE_VOLTAGE without updating
power_supply_attrs[] break bisectability?

In drivers/power/supply/power_supply_sysfs.c, the new slot in
power_supply_attrs[] is left zero-initialized with prop_name =3D=3D NULL.  =
With
only this patch applied, power_supply_init_attrs() logs a pr_warn at boot on
every CONFIG_POWER_SUPPLY kernel, the sysfs attribute is hidden, and
add_prop_uevent() emits malformed POWER_SUPPLY_(null)=3D<value> uevent lines
for bq27z561 devices.

This omission is fixed later in the series by commit "power: supply: add the
missing GAUGE_VOLTAGE sysfs attribute", which should be squashed into this
patch so intermediate commits do not regress boot logs and uevents.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/river-v2-05-power-c=
over-20261228@163.com?part=3D1
