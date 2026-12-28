Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475306;
	b=O16LV6BuRuP8vOQFwrWHbOBCymkg/pZ4sbuZQwIahAS+RoXfkBPm+NbX86RQTExxMP6v
	 eN7EFjHj1FbPnsn96NpucqIAOmC4Z6ykEJ2JC11oLIo5zY4eBBPeIt8/+KT1nomn7JWp5
	 7Os+2h0cBfbs8LIJZG6nJ+HnsfH5Slc7OBaKeAZAuWM8lxvJVQGr5ttCAKBFZTdNJSi9i
	 tF8pq72teoAHvGAOOJTvLc+6Kmbg50L2iyelnR7LEwgnEMI7iZ7kW35kj0FaM/ZWvx3Wo
	 Z6xkgDN4AtVpa6qNmay2bPRdBXm4QuM4IglvrtonrEWee/uVKsUDOudPNcew0kM2O+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475306;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0FkErGSFnrIdfcmnkxRkdtBsruWzJWSQ1ZtKL+His9E=;
	b=2nhAfmWPx8vuRRmO0WsEKURnEvBc8jX67J/HlUlZxWKNYjI4m84SgUxrIgOuI9szTYX4
	 +YFNSsn8AmLtt/ksM2U4NEDfS3uf+ClxJTFoYkUkYJtPbpqR61PObApTaCmYtZ4NTWWxQ
	 98w0WCIFPg1bUhYwZFbpyPy/PdrrggTQAO7l9rgbLfcntRP5rCRm2suhTUwdAwSFMdhvN
	 T/YLIjiPezdBj9+hDQLyoTM2rbBlerustzS9rfYq2/ShMs9CSVvuxgVRRKwRo9icnV01f
	 ZnlnT9QUqu8DCUgTKDDiIBKD8S+mmGYzILbmZvEKC4jxyY6iLl4DD7DnhoTFdrLLt4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UFgbo5o8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0251D606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 16:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UFgbo5o8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F62C1F000DA;
	Mon, 28 Dec 2026 16:28:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798475305;
	bh=0FkErGSFnrIdfcmnkxRkdtBsruWzJWSQ1ZtKL+His9E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UFgbo5o8G9urd9BJLC1QuSkDHgelhvrPjBQIseA6MxFdeWF+dLoVHeAlXdfklpxJ0
	 vydCf1x7j60qXs615APjy6V7ynTbFKOZJpMHsoSEv2TLVG80cCGWtCndkx7ToNIZ6t
	 gZVJO3Ry1Vdei2WfGFdKtnWHE1jaiGG6gf1ebAzCLOQ5lp+91uXA3axoAVKK84Vp2U
	 tepuQrv/jK3OUASisl8+9d5FSbbW8U0oKiNxasaaLcp/swtMLCWu8GYLhu4TmMtpCH
	 zfuP6lpSOzSQKSA3evHWXU4LN63yU1nHK80ov2kfCnWTkk7OBq82GUoJvuQqbU4KW5
	 6gUEoGjXWaxqQ==
Message-ID: <sashiko-outbox-290615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] power: supply: add the missing GAUGE_VOLTAGE
 sysfs attribute
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261228161731.6377-1-riverzhou2000@163.com>
References: <river-v2-05-power-cover-20261228@163.com>
 <20261228161731.6377-1-riverzhou2000@163.com>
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
Date: Mon, 28 Dec 2026 16:28:25 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] power: supply: GAUGE_VOLTAGE ABI reports mV instead of uV and
  duplicates props
- [Medium] power: supply: bq27xxx: unchecked read error exposed as
  gauge_voltage
- [Medium] power: supply: bq27xxx: zero-init CHGVOLT reg reads reg 0x00
  on other chips
- [Medium] power: supply: bq27xxx: unlocked cache.charge_voltage read
  races with update
- [Low] power: supply: missing ABI documentation for gauge_voltage sysfs
  attribute
- [Low] power: supply: commit message misstates GAUGE_VOLTAGE origin and
  EINVAL effect
- [Low] power: supply: split sysfs attr commit breaks bisect at parent
  c55ca1b889fa1
--

commit fafb1f1d5fcca69baf00473d5405d153835b3480
Author: River Zhou <riverzhou2000@163.com>

power: supply: add the missing GAUGE_VOLTAGE sysfs attribute

This commit adds POWER_SUPPLY_ATTR(GAUGE_VOLTAGE) to power_supply_attrs[]
in drivers/power/supply/power_supply_sysfs.c so that
POWER_SUPPLY_PROP_GAUGE_VOLTAGE is exposed via sysfs and uevents.

> The power_supply core has a GAUGE_VOLTAGE property but the sysfs
> attribute table lacked the matching entry, so reading it returned
> EINVAL. Add the attribute.

[Severity: Low]
Is this commit message accurate about the origin of GAUGE_VOLTAGE and the
effect of omitting it from power_supply_attrs[]?

POWER_SUPPLY_PROP_GAUGE_VOLTAGE was not a pre-existing core property; it
was added by the preceding commit "power: supply: bq27xxx: expose the
gauge charge voltage".  Omitting the entry from power_supply_attrs[] also
does not cause reads to return EINVAL: power_supply_attr_is_visible()
returns 0 when prop_name is NULL so the sysfs file is not created at all
(ENOENT), while in-kernel power_supply_get_property() does not consult
power_supply_attrs[].

> diff --git a/drivers/power/supply/power_supply_sysfs.c b/drivers/power/su=
pply/power_supply_sysfs.c
> index f30a7b9ccd5e9..4599fb9991708 100644
> --- a/drivers/power/supply/power_supply_sysfs.c
> +++ b/drivers/power/supply/power_supply_sysfs.c
> @@ -227,6 +227,7 @@ static struct power_supply_attr power_supply_attrs[] =
__ro_after_init =3D {
>  	POWER_SUPPLY_ATTR(MANUFACTURE_DAY),
>  	POWER_SUPPLY_ATTR(INTERNAL_RESISTANCE),
>  	POWER_SUPPLY_ATTR(STATE_OF_HEALTH),
> +	POWER_SUPPLY_ATTR(GAUGE_VOLTAGE),
>  	/* Properties of type `const char *' */
>  	POWER_SUPPLY_ATTR(MODEL_NAME),
>  	POWER_SUPPLY_ATTR(MANUFACTURER),

[Severity: Medium]
Should POWER_SUPPLY_PROP_GAUGE_VOLTAGE be promoted into permanent userspace
sysfs and uevent ABI when it reports millivolts and duplicates existing
charge-voltage properties?

include/linux/power_supply.h requires all voltages in the power_supply
class to be reported in microvolts (uV), as bq27xxx_battery_voltage() does
with volt * 1000.  In bq27xxx_battery_get_property(),
POWER_SUPPLY_PROP_GAUGE_VOLTAGE returns the raw millivolt value from
bq27z561 register 0x30 without scaling, disagreeing with the class unit
contract by a factor of 1000.

The name gauge_voltage also omits "charge" and is easy to confuse with
voltage_now, while other fuel-gauge drivers already expose a gauge charge
voltage register through standard microvolt properties such as
POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE_MAX in sbs-battery.c.

[Severity: Low]
Should this also document /sys/class/power_supply/<supply_name>/gauge_volta=
ge
in Documentation/ABI/testing/sysfs-class-power?

Neither this commit nor commit "power: supply: bq27xxx: expose the gauge
charge voltage" adds an ABI entry specifying the new attribute's semantics,
access mode, and units.

[Severity: Low]
Does splitting POWER_SUPPLY_ATTR(GAUGE_VOLTAGE) into a separate commit
break bisectability at commit "power: supply: bq27xxx: expose the gauge
charge voltage"?

At that earlier commit, power_supply_attrs[POWER_SUPPLY_PROP_GAUGE_VOLTAGE]
has a NULL prop_name, so power_supply_init_attrs() logs a boot warning and
hides the sysfs attribute, and add_prop_uevent() formats
POWER_SUPPLY_(null)=3D<val> in uevents on bq27z561 devices.  If a new core
property is needed, adding the enum value, power_supply_attrs[] entry, and
ABI documentation together in one commit before any driver uses it avoids
the broken intermediate state.

[Severity: Medium]
Can exposing gauge_voltage here report a raw negative errno to userspace as
a valid voltage?

bq27xxx_battery_update_unlocked() stores the direct return value of
bq27xxx_read(di, BQ27XXX_REG_CHGVOLT, false) into cache.charge_voltage,
and bq27xxx_battery_get_property() assigns it without checking for errors:

drivers/power/supply/bq27xxx_battery.c:bq27xxx_battery_get_property() {
	...
	case POWER_SUPPLY_PROP_GAUGE_VOLTAGE:
		val->intval =3D di->cache.charge_voltage;
		break;
	...
}

If the BQ27XXX_REG_FLAGS read succeeds while the BQ27XXX_REG_CHGVOLT read
fails, bq27xxx_battery_get_property() returns 0 with a negative errno (such
as -5 or -110) in val->intval, and power_supply_format_property() prints it
verbatim as a valid reading.  Using bq27xxx_simple_value() would propagate
bus read errors properly.

[Severity: Medium]
Does omitting BQ27XXX_REG_CHGVOLT from the other bq27xxx register tables
cause spurious reads of register 0x00 on every other supported chip?

INVALID_REG_ADDR is 0xff, and commit "power: supply: bq27xxx: expose the
gauge charge voltage" only initializes [BQ27XXX_REG_CHGVOLT] =3D 0x30 in
bq27z561_regs[].  In the other 18 *_regs[] tables the slot defaults to
0x00 (BQ27XXX_REG_CTRL), so di->regs[BQ27XXX_REG_CHGVOLT] !=3D
INVALID_REG_ADDR is true in bq27xxx_battery_update_unlocked().

Every battery update on non-bq27z561 chips then issues a 16-bit bus read
of register 0x00 and stores unrelated control register data in
cache.charge_voltage; on bq27000/bq27010 HDQ gauges,
bq27xxx_battery_hdq_read() runs repeated 1-wire reads of registers 0x01
and 0x00 in a rollover loop.  Initializing [BQ27XXX_REG_CHGVOLT] =3D
INVALID_REG_ADDR in the other register tables would prevent this.

[Severity: Medium]
Can concurrent sysfs reads of gauge_voltage race with
bq27xxx_battery_update_unlocked() and return 0 mV on a bus error?

bq27xxx_battery_get_property() unlocks di->lock after the staleness check
and then reads di->cache.flags and di->cache.charge_voltage without
holding di->lock, racing with the plain struct assignment di->cache =3D cac=
he
in bq27xxx_battery_update_unlocked():

CPU0                                    CPU1
bq27xxx_battery_get_property()
  mutex_lock(&di->lock)
  mutex_unlock(&di->lock)
  di->cache.flags < 0  (false)
                                        bq27xxx_battery_update_unlocked()
                                          mutex_lock(&di->lock)
                                          cache =3D {0, }
                                          cache.flags =3D -EIO
                                          di->cache =3D cache
                                          mutex_unlock(&di->lock)
  val->intval =3D di->cache.charge_voltage
    <-- reads 0, returns 0 (success)

Because cache is zero-initialized and BQ27XXX_REG_CHGVOLT is skipped when
cache.flags < 0, this interleaving returns 0 (success) with a bogus 0
value instead of propagating the flags error, in addition to the data race
on di->cache.  Copying di->cache into a local snapshot while holding
di->lock would close both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/river-v2-05-power-c=
over-20261228@163.com?part=3D2
