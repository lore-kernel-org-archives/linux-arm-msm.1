Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462990;
	b=jNDFolyLds3baP5sUW3ZH58cEpJJUV/x0mTLdut0NUYyXvMRMu1uDbb3XzcVrZ94xjYP
	 cHNC/A/JUBO3Zvp5KH2Tt1C5aW0NyOVS4JX16sPmNVG0NXAwsUmj70NRN9ZKHxRyR0uVx
	 5IIbc7B84upDIE/nd8UK396K73tPkoI7fTpTc+MMy08JvSpsuf/s9Wm59EZtAHDaUYBc3
	 SDY7920Ll8S7Wxss02xzfETllRYuIANcM+a6CR5joY+aAj6l6jn9En7F7d5DIxsb3+5Mm
	 X3K8K32pW/rLJz44eYBB0L6CsF0WPfccGpl45vo7+Iu9Lbkhdj4+EQRHgnBnKSKZbqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462990;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QJXcrKSTUr1QJ1xTR2Fd2M0D8YrRMEz7aWHDD7h8zK4=;
	b=MczZK1uFW3KWdi0A4JMUdEKYwcW1YTZal17IPewtzuq9UHKjlF5Q/YoGSkreYB3Vx0E6
	 YSUDq/LfyTRqI1UaDlsIc841PlE7Ne4z+XfBTsgLVS7phglioRPACL83QYgMQO+scWC9o
	 yMHTZYsMFUBMOYQXs8Q07D2M0Ox2AzGUK4TZsCShE/LXTS5czzDGsxmDtFaZqIb+qEWqa
	 S0ivq2npoI6xtlPOgosXgXmF448o/Ie5CX7ad8U6WuQUAbAg0R8NxXYP9SwcVd6i5wZHL
	 QtZ06cKcjmuTX3x0MQOVjA+3E3tICjQi6Mcn1d0D4BJEE9CEDPGAOdkB1/hBomD00CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRlek+eT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D33F606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRlek+eT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD3C91F000D9;
	Mon, 28 Dec 2026 13:03:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462990;
	bh=QJXcrKSTUr1QJ1xTR2Fd2M0D8YrRMEz7aWHDD7h8zK4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MRlek+eTQHFl6IFjSawH0KyqVsTKLFrPG3uTUDLEEpVJg4of+LQQ69AJhyNkZszNf
	 HcJn7j2ezz/p23GmDI3Qup2rH5CCrjk519bPiHpGL/vuvyQAC1JUtwC4WFt+Exfm4+
	 jozppEUHtYLQVbQbXThoOwvxChHSuGx4JBe04gZEHlwQD+wTlX7wxFWgRYVizU0UGw
	 THS1yMP+KB5xZXW2EEDPgJd0jn7yfBP5lpRYrj+pPKnHOCvpn/RM3MiXU0T+y6RB3v
	 F+DAQb4bOoluSVhtC5Qgn5Ek65z3sacQbbkTOjW/GB5T4vmygnGndDDnbZWk4u11+p
	 BgKQ9fFG22Q7w==
Message-ID: <sashiko-outbox-290414@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] power: supply: add the missing GAUGE_VOLTAGE sysfs
 attribute
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261228125256.4009-1-riverzhou2000@163.com>
References: <river-05-power-cover-20261228@163.com>
 <20261228125256.4009-1-riverzhou2000@163.com>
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
Date: Mon, 28 Dec 2026 13:03:09 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] power: supply: missing Signed-off-by trailer in commit message
- [Medium] power: supply: GAUGE_VOLTAGE ABI reports mV instead of uV and
  duplicates props
- [Medium] power: supply: bq27xxx: unchecked read error exposed as
  gauge_voltage
- [Medium] power: supply: bq27xxx: zero-init CHGVOLT reg reads reg 0x00
  on other chips
- [Low] power: supply: missing ABI documentation for gauge_voltage sysfs
  attribute
- [Low] power: supply: split sysfs attr commit breaks bisect at parent
  f0925b0c1e224
--

commit a12f59d726c06b7a34ca371c67acaa9260194178
Author: River Zhou <riverzhou2000@163.com>

> power: supply: add the missing GAUGE_VOLTAGE sysfs attribute

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required for
patches to be accepted into the kernel.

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
Should POWER_SUPPLY_PROP_GAUGE_VOLTAGE be exposed as new ABI in millivolts
instead of reusing an existing microvolt property?

include/linux/power_supply.h requires power_supply voltages in microvolts,
but bq27xxx_battery_get_property() returns di->cache.charge_voltage in raw
millivolts.

The gauge_voltage name also omits "charge" and duplicates existing
properties such as POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE_MAX, which
sbs-battery.c uses for its ChargingVoltage register scaled to uV.

[Severity: Low]
If gauge_voltage is kept as a new sysfs attribute, should it be documented
in Documentation/ABI/testing/sysfs-class-power in the same patch?

[Severity: Low]
Should this change be folded into commit "power: supply: bq27xxx: expose the
gauge charge voltage" to keep the series bisectable?

At that commit, power_supply_attrs[POWER_SUPPLY_PROP_GAUGE_VOLTAGE].prop_na=
me
is NULL, so power_supply_init_attrs() logs a warning at boot and
add_prop_uevent() formats POWER_SUPPLY_(null)=3D<val> in uevents on bq27z561
devices.

[Severity: Medium]
Can exposing gauge_voltage report a negative errno to userspace as a valid
voltage when reading BQ27XXX_REG_CHGVOLT fails?

bq27xxx_battery_update_unlocked() stores a failed bq27xxx_read() errno in
cache.charge_voltage, and bq27xxx_battery_get_property() returns 0 with
that value in val->intval instead of using bq27xxx_simple_value().
power_supply_format_property() then emits the negative errno as a voltage.

[Severity: Medium]
Does leaving BQ27XXX_REG_CHGVOLT uninitialized in the other bq27xxx register
tables cause unintended reads of register 0x00 on every poll?

INVALID_REG_ADDR is 0xff, so omitting [BQ27XXX_REG_CHGVOLT] from the 18
non-bq27z561 *_regs[] tables in commit "power: supply: bq27xxx: expose the
gauge charge voltage" leaves that entry as 0x00.

bq27xxx_battery_update_unlocked() then passes the !=3D INVALID_REG_ADDR che=
ck
and reads register 0x00 (BQ27XXX_REG_CTRL) on every poll, generating
spurious bus traffic and storing Control data in cache.charge_voltage.
Set [BQ27XXX_REG_CHGVOLT] =3D INVALID_REG_ADDR in the other tables.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/river-05-power-cove=
r-20261228@163.com?part=3D2
