Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291369;
	b=3DCm+wgnp0l77v9E7zFadQiE96nFskwBtr2E2hKcLZK1kGbvis+xLA+R5MahUkl7A7qW
	 /dVrk1IEnTVWyWGAy7F1ylArTNb8E8XE4nTNjlA1TOxJ0otbsL4VqknVTenFqF0MlyVp1
	 v1Conb1Zg4PGP5C9tOzeFrjO/RnFyQ4guqiHxSMAKq/QlORcS0tP7N25rr17t9X1qGcIG
	 K2D0/EW1S4KrZcXLmkViiOgGLbetG1d6bRDS7QvGjH/cyWEugRFUO5qVv1OeMOqvV9kaJ
	 FZmaiXeOAOiyLmz/WVuoxqWIV2NP7rWrarL4wF/A9AvxJDFEKsfY63O33VVNk8IWd0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291369;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Yz4vFqZlE363uIQpeUCYOU7ULY8u8vuK7MnRV9Vdd8s=;
	b=LvUzM19x1MtTLMGTPxf+EoPKgUxNVvEg2IAQ/TtdjSfBi80gbkTexPvEy2XzjBtCEogf
	 cjlN/9jyequzQlxye7Tv52Q+XHtizOt/LTahiTrwFaCYYrPyUpq1l9kjOhi2ELeF3aQCT
	 Q7rknZUtNjlBBEU1Y4PXxm5ZhnrzwJwuaAmeGSJStTROfqYlxTMfAsixXNGxQm13ry7mI
	 0pvcVUXHStrBu+mwdF0bU2gd2ULLhyhOmEeU8lb3PjenKIAAuTJpj9j/7ckUP9aB3d7kF
	 YyEz1/6IZMxo+LQcRENNS3Ps9mNv/7Fw4zwGSQZBtIs7RSJWS5AfLgikV+W4oM+k6Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9SD9npU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12023606A326
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 13:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9SD9npU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9470C1F000DB;
	Sat, 26 Dec 2026 13:22:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798291368;
	bh=Yz4vFqZlE363uIQpeUCYOU7ULY8u8vuK7MnRV9Vdd8s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y9SD9npUfiGeZFaRKfAdBnztRKPCInUHhKOPB89XAKk95F5zAV8wNYho2XXifzazQ
	 X5p+QbI2VoKgWwC2edcoAfWPoekB3p2D4+Gjr7DXYsh2HdJViAEkA2PPSMxyQPzrf1
	 y0AJOdOcVqMJnHO+9PYCoEPsgHK2JgJ8TZE4uL5SMtcTpq8F7xNbp8xfsVUSUaNqzI
	 KjvWVxH4kN1fATHTsdnpVYf6TnXfgobYcRtLmAMWimYz0ZEUcJCHBmK5gvDcmREd54
	 c4lkpME4Xfrcy+MMTjmPqIrZb0WGM5x0ywnbXmjVvkCkxggcrmn9QJAc2QUrRTn9A1
	 Xi6xhCfAo7A2A==
Message-ID: <sashiko-outbox-288964@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] regulator: qcom-rpmh: read initial enable state
 during probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liviu Nicoara" <lnicoara@thinkoid.org>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226130901.26104-1-lnicoara@thinkoid.org>
References: <20261226130901.26104-1-lnicoara@thinkoid.org>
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
Date: Sat, 26 Dec 2026 13:22:48 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] regulator: qcom-rpmh: global late-cleanup breaks unconsumed
  bootloader rails
- [High] regulator: qcom-rpmh: voltage_pending never flushed on
  bootloader-enabled rails
- [Medium] regulator: qcom-rpmh: rpmh_regulator_vrm_set_voltage_sel()
  omits wait_for_ack
- [Medium] regulator: qcom-rpmh: unlocked race on vreg->enabled after
  registration
- [Low] regulator: qcom-rpmh: wasted rpmh_read() when state and mode are
  known
--

commit ccfd9190552abf7b5b333da064aec85390c1cd08
Author: Liviu Nicoara <lnicoara@thinkoid.org>

regulator: qcom-rpmh: read initial enable state during probe

This commit records the hardware enable state read during probe into
vreg->enabled, runs rpmh_regulator_determine_initial_mode() even when a
mode was already configured, and tracks deferred probe-time voltage votes
in vreg->voltage_pending.

> diff --git a/drivers/regulator/qcom-rpmh-regulator.c b/drivers/regulator/=
qcom-rpmh-regulator.c
> index 77a46fc707870..50dd73a9fb6a2 100644
> --- a/drivers/regulator/qcom-rpmh-regulator.c
> +++ b/drivers/regulator/qcom-rpmh-regulator.c

[ ... ]

> @@ -235,8 +238,10 @@ static int _rpmh_regulator_vrm_set_voltage_sel(struc=
t regulator_dev *rdev,
>  							selector), 1000);
> =20
>  	ret =3D rpmh_regulator_send_request(vreg, &cmd, wait_for_ack);
> -	if (!ret)
> +	if (!ret) {
>  		vreg->voltage_selector =3D selector;
> +		vreg->voltage_pending =3D false;
> +	}
> =20
>  	return ret;
>  }
> @@ -252,6 +257,7 @@ static int rpmh_regulator_vrm_set_voltage_sel(struct =
regulator_dev *rdev,
>  		 * enabled or disabled.
>  		 */
>  		vreg->voltage_selector =3D selector;
> +		vreg->voltage_pending =3D true;
>  		return 0;
>  	}

[Severity: Medium]
Can rpmh_regulator_vrm_set_voltage_sel() omit wait_for_ack on an actual
hardware voltage increase now that vreg->enabled is no longer -EINVAL
after probe?

After the cached path, rpmh_regulator_vrm_set_voltage_sel() calls
_rpmh_regulator_vrm_set_voltage_sel(rdev, selector,
selector > vreg->voltage_selector).  When vreg->voltage_pending is true,
vreg->voltage_selector holds an unwritten cached value rather than the
hardware state, so any selector <=3D vreg->voltage_selector that is still
higher than hardware sends rpmh_write_async() and clears
vreg->voltage_pending.  On an enabled rail regulator_set_voltage() then
returns before the PMIC finishes ramping, and on a disabled rail the next
enable skips the synchronous flush.

Separately, selector is unsigned int while vreg->voltage_selector is int
initialized to -ENOTRECOVERABLE, so selector > vreg->voltage_selector
promotes -ENOTRECOVERABLE to unsigned and evaluates to false on the first
set_voltage_sel() of a rail whose hardware voltage read 0 during probe.

Passing vreg->voltage_pending || vreg->voltage_selector < 0 ||
selector > vreg->voltage_selector for wait_for_ack would cover both cases.

> @@ -308,7 +314,8 @@ static int rpmh_regulator_set_enable_state(struct reg=
ulator_dev *rdev,
>  	};
>  	int ret;
> =20
> -	if (vreg->enabled =3D=3D -EINVAL &&
> +	if ((vreg->enabled =3D=3D -EINVAL ||
> +	     (enable && vreg->voltage_pending)) &&
>  	    vreg->voltage_selector !=3D -ENOTRECOVERABLE) {
>  		ret =3D _rpmh_regulator_vrm_set_voltage_sel(rdev,
>  						vreg->voltage_selector, true);

[Severity: High]
Will vreg->voltage_pending stay unflushed indefinitely on a
bootloader-enabled rail?

During devm_regulator_register() -> set_machine_constraints(), if DT
voltage constraints trigger rpmh_regulator_vrm_set_voltage_sel(),
vreg->enabled is still -EINVAL, so the voltage is cached with
vreg->voltage_pending =3D true.  For a rail without regulator-boot-on or
regulator-always-on that the bootloader left enabled,
rpmh_regulator_determine_initial_mode() then sets vreg->enabled =3D 1
without flushing the cached voltage.

When a consumer later calls regulator_enable(), _regulator_enable() sees
_regulator_is_enabled(rdev) =3D=3D 1 and skips _regulator_do_enable(), so t=
his
flush in rpmh_regulator_set_enable_state() never runs.  Subsequent
regulator_set_voltage() calls on fixed-voltage or coupled rails also skip
set_voltage_sel() because get_voltage_sel() already reports the cached
selector, leaving the live rail at the stale bootloader voltage.

> @@ -634,9 +641,16 @@ static int rpmh_regulator_determine_initial_mode(str=
uct rpmh_vreg *vreg)
>  	}
> =20
>  	sts =3D cmd.data & RPMH_REGULATOR_ENABLE_MASK;
> +	if (vreg->enabled =3D=3D -EINVAL)
> +		vreg->enabled =3D sts;

[Severity: High]
Does unconditionally recording the hardware enable state break existing
Qualcomm RPMh Device Trees and deployed DTBs?

Since 46fc033eba42 ("regulator: add QCOM RPMh regulator driver"),
rpmh_regulator_is_enabled() returned -EINVAL for unconsumed rails, so
regulator_late_cleanup() left bootloader-enabled rails untouched.
Returning 1 activates _regulator_do_disable() at t=3D30s globally.

Existing in-tree boards such as
arch/arm64/boot/dts/qcom/sm8550-samsung-q5q.dts and
arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts rely on
bootloader-enabled simple-framebuffer displays without Linux display
consumers or regulator-always-on on their display rails, so late cleanup
will shut down active displays on those boards unless required rails are
annotated first or gated behind an opt-in path.

[Severity: Medium]
Is there a data race on vreg->enabled between
rpmh_regulator_determine_initial_mode() and concurrent regulator
consumers?

rpmh_regulator_driver uses PROBE_PREFER_ASYNCHRONOUS, and
rpmh_regulator_probe() calls rpmh_regulator_determine_initial_mode() after
devm_regulator_register() has already published rdev via device_add().
The check-and-write of vreg->enabled runs without regulator_lock(rdev) or
any driver lock after sleeping in rpmh_read():

CPU0                                CPU1
rpmh_regulator_probe()
  devm_regulator_register()
    device_add()
  rpmh_regulator_determine_initial_mode()
    rpmh_read()  /* sts =3D 1 */
    if (vreg->enabled =3D=3D -EINVAL)
                                    rpmh_regulator_set_enable_state(..., 0)
                                      rpmh_regulator_send_request()
                                      vreg->enabled =3D 0
    vreg->enabled =3D 1  <-- stale overwrite

The next regulator_enable() then sees _regulator_is_enabled(rdev) =3D=3D 1 =
and
skips _regulator_do_enable(), leaving hardware off while the consumer
believes it is on.  A concurrent rpmh_regulator_vrm_set_voltage_sel()
during rpmh_read() can similarly cache voltage_pending =3D true right before
vreg->enabled =3D 1 strands it.

Reading the initial hardware state before devm_regulator_register()
publishes rdev, or synchronizing with a driver-internal lock, would avoid
the race.

[ ... ]

> @@ -2033,10 +2047,6 @@ static int rpmh_regulator_probe(struct platform_de=
vice *pdev)
>  		if (ret < 0)
>  			return ret;
> =20
> -		/* Keep a mode already applied by set_machine_constraints() */
> -		if (vreg->mode !=3D REGULATOR_MODE_INVALID)
> -			continue;
> -
>  		ret =3D rpmh_regulator_determine_initial_mode(vreg);
>  		if (ret < 0)
>  			dev_err(dev, "failed to read initial mode for %s\n",

[Severity: Low]
Could moving the REGULATOR_MODE_INVALID check after rpmh_read() trigger
unnecessary blocking TCS reads during probe?

For rails with both regulator-initial-mode and regulator-always-on (or
regulator-boot-on), such as vreg_l12b_1p2 in
arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts,
set_machine_constraints() already populates both vreg->enabled and
vreg->mode.  rpmh_regulator_determine_initial_mode() now still issues a
synchronous rpmh_read() and discards the result, stalling probe up to
RPMH_TIMEOUT_MS if a transaction times out.

Skipping rpmh_read() when vreg->enabled !=3D -EINVAL and returning early
when vreg->mode !=3D REGULATOR_MODE_INVALID (or for XOB rails) would avoid
the extra TCS transaction.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226130901.2610=
4-1-lnicoara@thinkoid.org?part=3D1
