Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158181;
	b=aT5FyrJ/OinGBNh0SW5uu8z45wl51ukF4VCd+D+++OnApnLSwrz9M26UkLjeG7fssWSz
	 TvFPOUcA81irBvtWcaiSwAKvvmc0fZotO+64QZpuyfzxilCenthS57R3U/n7mgdv+r+DM
	 n2XKjaE6snz8nO56xf/8AduDoBSymAX8S8byhmV6MQzsTRxItAU8XIuhCoIm6ntgNZDMR
	 EJ86g7rLAKv5e17bOVVNUMDluNMCbyjJH5GCSWMSjdH6IPIJYBiZwlq4EW6BO0Mpk2TPG
	 7ZEGvJyJiwmcKGzjyKDKHFpu5Ew4VU1ovwHXtaJFeAKl5lYpfFfQPlLSTW+NM52i3iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158181;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sLPadqGeKgMyE4TptCzaY0aBqIx3gJ6EcmD3HQ8LkzA=;
	b=RHuVSISl1Je0fwyQaipLrmwGgavOuxj0rPVBWrqdbso6dysyMHvbU1Y9l/hfTPnyBSX2
	 dDLgLHzlpeKjDzZFd34jMFrdFx8K0QuvSznPfSAAWVFG8yPijkn1IIlOJVTwpldB2/3en
	 /obPfDQg36ElISatT06HoylO+uOf9aN09O62PQjaRKHrFUOB3qu08CHsdQFE/VITg+2QA
	 iPqdn3sSvDXWnD6Qi3reRlxrgZBEtb005HAH+YU7yGkZY897SAAJoX+HAdKyhgrt10W/3
	 1wZ8JdlV6ksUtj228lnkVJbFJdbbKLa28RKW0URjjn0wzs/PYsrzCgIXux/c93h6A/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEI8zYDw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFE1606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 00:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEI8zYDw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86C3E1F000D9;
	Fri, 25 Dec 2026 00:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798158181;
	bh=sLPadqGeKgMyE4TptCzaY0aBqIx3gJ6EcmD3HQ8LkzA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MEI8zYDwQfTLW5YMKfOyD9iZdTJ/QqLmnkAZBBS78AOefuYWbKen8Umwnc6+0CZ0m
	 YyijSwzWhDu0U1B15oyzO9PSyuLFuCaGow2PDmdWh8o6/Ij4VkXhKDMrkAHp41iGq5
	 D5JvaPJ1DO3VyuRCxubNLDCFwi2qqCXLmrTU2pc0DHz3gGhXlkKQdJrg51YWWORqa9
	 xbc3K/Kc1X/vaZwMm8AJiiTid8q+FzkATAtcPdOM4tEWJ7CH39IF2y5hSMVgQhyXn9
	 A+JsjlYrJF9Yv5qW0u2nDpAlknGLipxeusyAbRWkEIM/2cjTu/4vVNPBzZQYVoVn7r
	 a0zPAUDndShKw==
Message-ID: <sashiko-outbox-287782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] regulator: qcom_spmi: remember the voltage of the
 SAW leader
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261225-spmi-saw-speedup-v1-2-8941a399a12c@oss.qualcomm.com>
References: <20261225-spmi-saw-speedup-v1-0-8941a399a12c@oss.qualcomm.com>
 <20261225-spmi-saw-speedup-v1-2-8941a399a12c@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 00:23:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] regulator: stale cached saw_selector when SAW3 AVS adjusts
  PMIC voltage
- [Medium] regulator: missing suspend/resume invalidation of cached
  saw_selector
--

commit d17092e2288a1597228a05ea51d65df5bbccfc0f
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

regulator: qcom_spmi: remember the voltage of the SAW leader

This commit caches the last programmed selector for SAW leader regulators a=
nd
returns it from get_voltage_sel() instead of reading the PMIC over SPMI,
falling back to the PMIC read until the first change or after a failed writ=
e.

> diff --git a/drivers/regulator/qcom_spmi-regulator.c b/drivers/regulator/=
qcom_spmi-regulator.c
> index 7df44388750b2..ce0886890da08 100644
> --- a/drivers/regulator/qcom_spmi-regulator.c
> +++ b/drivers/regulator/qcom_spmi-regulator.c

[ ... ]

> @@ -1416,9 +1417,21 @@ spmi_regulator_saw_set_voltage(struct regulator_de=
v *rdev, unsigned selector)
>  	ret =3D spmi_saw_set_vdd(voltage_sel);
>  	local_irq_restore(flags);
> =20
> +	vreg->saw_selector =3D ret ? -1 : selector;
> +
>  	return ret;
>  }

[Severity: Medium]
Can vreg->saw_selector become stale when SAW3 AVS is enabled?

spmi_saw_set_vdd() preserves AVS when SAW3_AVS_CTL_EN_MASK is set and
re-enables it with a 4-step window below the programmed selector
([pmic_sts - 4, pmic_sts]).  Once AVS lowers the PMIC voltage within that
window, spmi_regulator_saw_get_voltage() still returns the cached ceiling.

On the next upward transition, regulator_limit_voltage_step() can exceed
regulator-max-step-microvolt by up to 4 steps (20 mV on PM8994 FTS2p5, where
MSM8996 boards configure 150000 uV), and spmi_regulator_set_voltage_time_se=
l()
underestimates the settling delay.

> +static int spmi_regulator_saw_get_voltage(struct regulator_dev *rdev)
> +{
> +	struct spmi_regulator *vreg =3D rdev_get_drvdata(rdev);
> +
> +	if (vreg->saw_selector < 0)
> +		return spmi_regulator_common_get_voltage(rdev);
> +
> +	return vreg->saw_selector;
> +}

[Severity: Medium]
Should vreg->saw_selector be invalidated on system resume?

qcom_spmi_regulator_driver has no dev_pm_ops resume callback to reset
vreg->saw_selector to -1.  If PSCI or SPM firmware changes VDD_APCC during
suspend, spmi_regulator_saw_get_voltage() keeps returning the pre-suspend
selector after resume.

When the requested post-resume selector matches the stale cache,
_regulator_do_set_voltage() skips ops->set_voltage_sel() and leaves the rail
at the firmware-set voltage.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-spmi-saw-s=
peedup-v1-0-8941a399a12c@oss.qualcomm.com?part=3D2
