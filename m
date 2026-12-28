Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463076;
	b=IBhsZoDnGUaVnqpnmbq6yvhIpl7rLTpuHr6ueRnfrJDokIEiKcX4jR7GEcM7+y6lAgKm
	 PnKtz4Q4OaVON7RWEKx5Ev30Cf3j1/NlqlKTrm2aR01BY4Rv28yoTQYOG+6c8ainqzJ2Q
	 9l0kzoGoicwzk8/ztuoaO8nQ3T6pC8oU3DoGXZ5WN45nPjPTAu/e1Tom6A61hGlYhndN1
	 J+IKb1EqrOjljLdbLcDfKXBwqkkUOiyqkCq18EX/rk1i/sGhXVNpWQv0Kk5FPMbkk9saA
	 VlT7td2FfCSbY0pIPEFA1KeAqPX+D2xLClX9ZuiXSFD8l58EFw1hJc5mpMHj8wqHWlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463076;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q97+CN3m0pc+U6DU7aknuYI3QPBzEcuCHrAvIOywCho=;
	b=d/OPIuizFAR4N4SlKuiQ9hWGti4lY4p2oJEwq8bJvQcHjxY0gd7ELWD/ZJocV+wRajGe
	 af9B9ANyWGYFEvTrUP29mQly2i6GAgCKwanEoYIoQ/qxVrGQHyc7Wmcuv09ny/8HZ3FIU
	 sAPv/CSdWvX/6XiSAzdM8k1LjmI7O0yKyhrIT4g8BiuXs4LO0VXDSkrPavQArZiysUY2k
	 YYZY5wDkBTJpEM3eBf84GdVL4nGFhVwQrBLsWcEw48r1HZSaG2ehoLDM2TPvjq2xHwveJ
	 TV0xUrl5BEC3n9MN8AG0hbA2cPseKuCi24qalaHE9ZMwvIpb3QJvNRekMF/BdNwJKaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6zxokJK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1EC606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6zxokJK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60C601F000D9;
	Mon, 28 Dec 2026 13:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798463076;
	bh=Q97+CN3m0pc+U6DU7aknuYI3QPBzEcuCHrAvIOywCho=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E6zxokJKDH0x2gWnuucHoX26QRInl7WtuzMgpBfRk+aKk7UYtwe8pbfzJkQmBJjLJ
	 IwRY6APppAhnmOsSahpzOOhmsTuJ2bYBqF0rgBMuJ3gUm1Fg4UQ9hODIKlWoEy7wE+
	 W/XxUQUI+M6IG05SY+HIeon/QKqPABXoFx/8w+n9c+vb2LyiprzcBBQRulvgkW4M6H
	 kVRUBTtJpqHGD6wlvr1e/YxAJOjILrVDSEMZg7V/XWrad7kmXnunbjYhrE56g53b9j
	 3fx0eihVWOJkpDhPQyf1LnFq35Tr0cnWp7Fnkiqzh1izzb6ODobA12skiHqmC2Wian
	 oU6NFvzhtwXjA==
Message-ID: <sashiko-outbox-290417@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] power: supply: bq27xxx: expose the gauge charge
 voltage
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261228125225.3995-1-riverzhou2000@163.com>
References: <river-05-power-cover-20261228@163.com>
 <20261228125225.3995-1-riverzhou2000@163.com>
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
Date: Mon, 28 Dec 2026 13:04:35 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] power: supply: bq27xxx: missing Signed-off-by trailer in commit
  message
- [Medium] power: supply: bq27xxx: omitted REG_CHGVOLT reads 0x00 on
  other chips
- [Medium] power: supply: bq27xxx: bq27xxx_battery_get_property()
  ignores read errors
- [Medium] power: supply: bq27xxx: unlocked read of cache.charge_voltage
  races update
- [Medium] power: supply: bq27xxx: GAUGE_VOLTAGE breaks microvolt unit
  and UAPI rules
- [Medium] power: supply: bq27xxx: bq27xxx_battery_get_property()
  ignores I2C errors
- [Low] power: supply: bq27xxx: eager REG_CHGVOLT polling adds bus/lock
  overhead
--

commit f0925b0c1e22496eac254854ec515717d7146044
Author: River Zhou <riverzhou2000@163.com>

> power: supply: bq27xxx: expose the gauge charge voltage
>
> bq27z561 reports its charge voltage in register 0x30.  Add
> BQ27XXX_REG_CHGVOLT to the bq27z561 register map, cache the value and
> expose it as POWER_SUPPLY_PROP_GAUGE_VOLTAGE.
>
> The Y700 charger policy uses it to select the Lenovo EXFG
> battery-maintenance FV/recharge step.

[Severity: High]
This commit is missing a Signed-off-by trailer.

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
Will omitting BQ27XXX_REG_CHGVOLT from the other 18 register maps cause
spurious reads of register 0x00 on every other bq27xxx chip?

INVALID_REG_ADDR is 0xff, so uninitialized slots default to 0x00 instead
of INVALID_REG_ADDR.  In bq27xxx_battery_update_unlocked(), the check
against INVALID_REG_ADDR then passes for all non-bq27z561 chips and
issues a 16-bit read of address 0x00 on every update (for example,
reading an unmapped register on bq27521 or performing extra 1-wire HDQ
transfers on bq27000/bq27010).  The other register maps need
[BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR.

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
Does BQ27XXX_REG_CHGVOLT need to be polled in
bq27xxx_battery_update_unlocked()?

cache.charge_voltage is not checked in the power_supply_changed()
condition, so polling it here adds an extra I2C transaction (and
potential -EBUSY retry sleeps in bq27xxx_battery_i2c_read()) under
di->lock on every periodic poll, IRQ, and stale property refresh even
when the property is never queried.  Reading it on demand in
bq27xxx_battery_get_property(), like POWER_SUPPLY_PROP_VOLTAGE_NOW,
would avoid that overhead.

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
Can this return 0 with a negative errno in val->intval when reading
register 0x30 fails?

If BQ27XXX_REG_FLAGS succeeds in bq27xxx_battery_update_unlocked() but
the subsequent I2C read of BQ27XXX_REG_CHGVOLT fails (for example with
-EIO), the negative error code is stored in di->cache.charge_voltage and
returned here as a valid voltage to sysfs and charger policy callers.
Using bq27xxx_simple_value(di->cache.charge_voltage, val), as
POWER_SUPPLY_PROP_CAPACITY does, would propagate the error.

[Severity: Medium]
Is this unlocked read of di->cache.charge_voltage a data race with
bq27xxx_battery_update_unlocked()?

bq27xxx_battery_get_property() unlocks di->lock before checking
di->cache.flags and reading di->cache.charge_voltage, while a concurrent
update can overwrite di->cache under di->lock:

CPU0                              CPU1
bq27xxx_battery_get_property()
  mutex_lock(&di->lock)
  mutex_unlock(&di->lock)
  di->cache.flags < 0 // false
                                  bq27xxx_battery_irq_handler_thread()
                                    bq27xxx_battery_update()
                                      mutex_lock(&di->lock)
                                      bq27xxx_battery_update_unlocked()
                                        cache =3D {0, }
                                        cache.flags =3D -EIO
                                        di->cache =3D cache
                                      mutex_unlock(&di->lock)
  val->intval =3D
    di->cache.charge_voltage      <-- data race, returns 0

In this interleaving, CPU0 returns success with val->intval set to 0
instead of an error or valid voltage.  Snapshotting di->cache under
di->lock (or reading BQ27XXX_REG_CHGVOLT on demand) would avoid the
race.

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
Should this reuse an existing microvolt charge-voltage property instead
of adding a millivolt POWER_SUPPLY_PROP_GAUGE_VOLTAGE?

The power_supply class requires all voltage properties to be reported in
microvolts (as documented in include/linux/power_supply.h and
Documentation/power/power_supply_class.rst), whereas this returns raw
millivolts from register 0x30.  It also adds an undocumented,
chip-specific core property when standard charge-voltage properties
already exist (for instance, sbs-battery exposes its ChargingVoltage
register as POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE_MAX in microvolts,
and sc27xx_fuel_gauge uses POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/river-05-power-cove=
r-20261228@163.com?part=3D1
