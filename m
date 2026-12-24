Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083097;
	b=gI0AdY7u5bSGWllixu2hbH1y+8I75aEaIWLxMRcyavQtTcntcv8vHcNtEzNFRQc3rI1J
	 cxBT0Ibz2AEVEATS38R4ZBrWW+oWxEeLZMSxb/FLYOxnAZ8AJZfSRoYNsKGnJvTulqA5i
	 xiMyRdZKBQOH04Nl5x+vry1uLFzUJ09eVr0dD49cOhfhiOQCp6S13pyyPPcAn39BNeRCm
	 fB7j4pYlyO53dRTkkU0U+PyUPGyA1YcJad4dRR8Ez4Z9aDiE94WXtffo1+6BFKSS/FXDo
	 nR0f/GcKHbqZTgXdv2RylVJR0uiiBC9gg5h1MjXmhw/d8HwA2G2N5FAbSt1K+vs5oEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bBfHI4a/mw0Wr3lWD5MBK+JUmbb70tmDpN6ng93u/2A=;
	b=xzfm6uvUKUWfi+unip9112hCVo/aSf+dGWbthYMpE2xboG8+FEa02DkjXTJQ0IknZq3L
	 tOFaWz6KtIds/jYwXv1nqCGfO/x5XQ01PqPVBWLAIy7eD+WTyEL526ndT61DcJ1xHPm1n
	 28y8jz2cCMuFN1kL3PWTemzHNXsT4JPE7JoNmGJK457fHGr0bJy782zKhCVzNpMMboelP
	 CAspGk7dJS1Lluy6BFWznx1PNpkhjc216eMPLNc1YbVCtmG4EOb9uodjGcQotmEpy7uWo
	 Dsa3n6GVRobmKQOAEWIPUeREdl+2UlhNoUSBi3eqR0glIGQIr/nrqx9l45GtRtgXn1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dDy32/Vu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C29606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDy32/Vu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E03F1F000D9;
	Thu, 24 Dec 2026 03:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083097;
	bh=bBfHI4a/mw0Wr3lWD5MBK+JUmbb70tmDpN6ng93u/2A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dDy32/VuYySJtGxOGZ/x2eaZvGcgKR98EIbkTOYtL01tLTonmpLJY7JL2D6PxuJbU
	 0SEpgKcaq6MSsssvuLi32Y6b1DnyGB+/y+QvrQfldR9bVitSm2gJtNY3DqAWwjtRtY
	 1zT2QcYYgPLDN6SUaW7OHe5OZIulG/D7Q5GuTuYb/FosScIzo4IIGCp4bNWTTuRz4K
	 DDX42Ogwz9lOgVSichqWOj6rAyQ2c3OR0jJ0b45jota1/g2/KqtGuCfiYKzlCBBmiO
	 99DWMDZNP/pDtAlSSKZUjd/hlLCplFaSpmnCxiOpGfG+x2qdiozdoDYT9VqLThNOMY
	 sTNPfnFeJQ+sw==
Message-ID: <sashiko-outbox-286807@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] power: supply: qcom_smbx: Make the float voltage
 adjustable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261224-b4-smbx-ccv-v2-1-a0b0dff50bd2@enser.io>
References: <20261224-b4-smbx-ccv-v2-1-a0b0dff50bd2@enser.io>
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
Date: Thu, 24 Dec 2026 03:31:36 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] power: supply: qcom_smbx: lowering float voltage latches
  BAT_OV until reboot
- [Medium] power: supply: qcom_smbx: smb_probe() exposes psy before DT
  float voltage init
- [Medium] power: supply: qcom_smbx: missing float voltage restore
  ratchets max down
- [Low] power: supply: qcom_smbx: smb_get_float_voltage() lacks max
  voltage clamp
--

commit 7d85c513ccfece110441b51f137dbd95cee76b86
Author: Erik Peterson <emcp@enser.io>

power: supply: qcom_smbx: Make the float voltage adjustable

This commit exposes CONSTANT_CHARGE_VOLTAGE as a writable power supply
property and CONSTANT_CHARGE_VOLTAGE_MAX as a read-only property in the
qcom_smbx charger driver, clamping userspace writes between the minimum
hardware setting and the maximum voltage configured at probe.

> diff --git a/drivers/power/supply/qcom_smbx.c b/drivers/power/supply/qcom=
_smbx.c
> index a4f5ffd3cd6e5..cf661d3be9090 100644
> --- a/drivers/power/supply/qcom_smbx.c
> +++ b/drivers/power/supply/qcom_smbx.c

[ ... ]

> @@ -639,6 +643,32 @@ static int smb_get_prop_health(struct smb_chip *chip=
, int *val)
>  	return 0;
>  }
> =20
> +static int smb_get_float_voltage(struct smb_chip *chip, int *val)
> +{
> +	unsigned int sel;
> +	int rc;
> +
> +	rc =3D regmap_read(chip->regmap, chip->base + FLOAT_VOLTAGE_CFG, &sel);
> +	if (rc < 0)
> +		return rc;
> +
> +	*val =3D SMB2_FLOAT_VOLTAGE_MIN_UV +
> +	       (sel & FLOAT_VOLTAGE_SETTING_MASK) * SMB2_FLOAT_VOLTAGE_STEP_UV;
> +
> +	return 0;
> +}

[Severity: Low]
Should smb_get_float_voltage() cap the decoded voltage at
SMB2_FLOAT_VOLTAGE_MAX_UV?

FLOAT_VOLTAGE_SETTING_MASK is 8 bits (0x00..0xff), so selectors above 0xbf
decode up to 5400000 uV, exceeding SMB2_FLOAT_VOLTAGE_MAX_UV (4920000 uV).
If boot firmware leaves a selector above 0xbf and DT omits battery float
voltage properties, smb_probe() stores that out-of-range value in
chip->float_voltage_max_uv and smb_set_float_voltage() will allow writing
reserved selectors back to FLOAT_VOLTAGE_CFG.

> +
> +static int smb_set_float_voltage(struct smb_chip *chip, int val)
> +{
> +	unsigned int sel;
> +
> +	val =3D clamp(val, SMB2_FLOAT_VOLTAGE_MIN_UV, chip->float_voltage_max_u=
v);
> +	sel =3D (val - SMB2_FLOAT_VOLTAGE_MIN_UV) / SMB2_FLOAT_VOLTAGE_STEP_UV;
> +
> +	return regmap_update_bits(chip->regmap, chip->base + FLOAT_VOLTAGE_CFG,
> +				  FLOAT_VOLTAGE_SETTING_MASK, sel);
> +}

[Severity: Medium]
Can lowering the float voltage below the current battery voltage break
charger reporting and overvoltage detection for the rest of the boot?

Once CHARGER_ERROR_STATUS_BAT_OV_BIT latches and stays set after the float
voltage is raised again, the impact goes beyond status and health as
described in the commit message.  smb_get_iio_chan() returns 0 whenever
smb_get_prop_status() is not POWER_SUPPLY_STATUS_CHARGING, so both
CURRENT_NOW and VOLTAGE_NOW permanently report 0 while charging.

In addition, smb_get_prop_health() checks CHARGER_ERROR_STATUS_BAT_OV_BIT
ahead of the BAT_TEMP_STATUS_* bits, masking genuine battery overheat and
cold faults.  Because the bat-ov IRQ is configured as IRQ_TYPE_EDGE_BOTH in
pmi8998.dtsi and pm660.dtsi, a permanently latched bit also suppresses
subsequent real overvoltage interrupts until reboot.

[ ... ]

> @@ -1011,6 +1049,10 @@ static int smb_probe(struct platform_device *pdev)
>  	if (!desc->name)
>  		return -ENOMEM;
> =20
> +	rc =3D smb_get_float_voltage(chip, &chip->float_voltage_max_uv);
> +	if (rc < 0)
> +		return dev_err_probe(chip->dev, rc, "Couldn't read vbat max\n");
> +
>  	chip->chg_psy =3D
>  		devm_power_supply_register(chip->dev, desc, &supply_config);
>  	if (IS_ERR(chip->chg_psy))

[Severity: Medium]
Can unbinding and rebinding the driver (or reloading the module) permanently
lower chip->float_voltage_max_uv when DT does not specify a battery float
voltage?

If userspace lowers constant_charge_voltage and the driver is later rebound
or reloaded, nothing restores FLOAT_VOLTAGE_CFG on removal.  On the next
probe, smb_get_float_voltage() reads the lowered register value as the new
chip->float_voltage_max_uv on the skip_float_voltage path, preventing
userspace from raising the float voltage back until reboot.

> @@ -1056,6 +1098,9 @@ static int smb_probe(struct platform_device *pdev)
>  	if (rc < 0)
>  		return dev_err_probe(chip->dev, rc, "Couldn't set vbat max\n");
> =20
> +	chip->float_voltage_max_uv =3D SMB2_FLOAT_VOLTAGE_MIN_UV +
> +				     float_voltage_sel * SMB2_FLOAT_VOLTAGE_STEP_UV;
> +
>  skip_float_voltage:
>  	rc =3D smb_init_irq(chip, &irq, "bat-ov", smb_handle_batt_overvoltage);
>  	if (rc < 0)

[Severity: Medium]
Can a userspace write arriving right after devm_power_supply_register() race
with smb_probe() and leave FLOAT_VOLTAGE_CFG programmed above the DT battery
limit?

__power_supply_register() runs device_add() and marks the supply initialized
before returning, so smb_set_float_voltage() and smb_get_property() can run
while smb_probe() is still parsing DT battery info and programming
FLOAT_VOLTAGE_CFG.  If boot firmware left a higher voltage than DT allows:

CPU0                                 CPU1
smb_probe()
  smb_get_float_voltage()
    -> float_voltage_max_uv =3D fw_uv
  devm_power_supply_register()
  ...
                                     smb_set_float_voltage(high_uv)
                                       clamp(..., float_voltage_max_uv)
  regmap_update_bits(..., dt_sel)
                                       regmap_update_bits(..., fw_sel)
                                         <-- exceeds DT battery limit
  float_voltage_max_uv =3D dt_uv

A valid lower userspace write arriving before smb_probe() writes
FLOAT_VOLTAGE_CFG is also silently overwritten, and the unsynchronized store
to chip->float_voltage_max_uv races with reads in smb_set_float_voltage()
and smb_get_property().  Moving battery-info parsing and float-voltage setup
into power_supply_desc.init would complete them before device_add() exposes
the supply.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-smbx-cc=
v-v2-1-a0b0dff50bd2@enser.io?part=3D1
