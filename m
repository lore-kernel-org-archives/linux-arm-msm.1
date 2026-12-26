Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309223;
	b=gaqJCp+jTFN/vexb1ToiZcdcRVMrD1qnH4dAa9I/m7Nsn2BmQe3acsq4V2jZMpenB+YK
	 I9L/7cz5RIeMvgrUg5JHXYxfK1KtKzdaKvPnyyDhZBtemmCMJcuOhlt6xC0MQojyWpnbk
	 GMxs2VYehI6rjLRZQshR8DVnJWIRWyV5nDGt39siSm5k/+F3Y0KF6+wmowZM6VDM47Jhl
	 lZtS8cmJxdvfaCnI5v8P4V1n0TPuPvvgFqigi5u0W1PU+mTPgdlGppRsiE4r6Rj0I+DQP
	 81I6GyPbEXtrYRN3+X4MaOAD6EKYrszunxhDEnR2WlG13RgYSLSK0J6yZCEReAGDBIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GHV0AnphD1FFLW89UZv1zhoAUuKxrMtcJJpb0US3igw=;
	b=oNzxcB2kzXMEDd2hihkvW7V4NNLmWzR2KKZNvJnRcsiFTXCdTp3qViXM7SYbo5c4j7YC
	 Vxtbe/QloHP0ezuyS+uwaKhHOmOl04BIGSmyPwCnT9A+ATVLL2tg7BigAvbruVzvklYg8
	 0hulKQ0XFCh1IJHm6FB8GFzVt1B0loqoDa2zGpBVmzh731yLKdDBvHp3dzkozaYXS/L/i
	 jurAY2S8ADT8ZnCOJF95K+bWzxqfjOMtq+HZjS+v3MJI6lx5D+DwOXV1TAYlb5om/kgFj
	 zmQANPZTc6M834Jf+lUTK2zWQyNlACnMVkbbIKXGslRs+7cR2TF03bEaSkmL6Fb5W+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctngsfYF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1542606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 18:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctngsfYF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7505E1F000D9;
	Sat, 26 Dec 2026 18:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798309222;
	bh=GHV0AnphD1FFLW89UZv1zhoAUuKxrMtcJJpb0US3igw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ctngsfYFe2VdClmIhrxTlzxtevXSNMmOXCp7qADVx1Skg3I2tyiX5docuY//3DlF9
	 jsA0SWMFK3S8mTegu9NcSphFDeWw60Dym5lIXi7tF7/ISsZun8SBSL+SkzR7jssq3g
	 BqlWZp0YzIsTZJKIqZ+KK1OjsJqDASCQ+Jbnkd7/FKkTh+Q3+tIMpOIDmP8qkDrPON
	 Q57w3ItTj6fvMX62o+AmjbNSkymY3mjBohmQAadQbVy+6UH9XbZfZ0oBdWNcsTfJXr
	 BRFsMEgW3A4cPBCt2/nhbTMlCl/skSP3Bd9brAT8xcRjiJ+w07szYEAekWNbPHQhIR
	 WmP0dX2N5Zq6A==
Message-ID: <sashiko-outbox-289157@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] soc: qcom: spm: Mask STS1 VLVL and propagate v1.1
 voltage errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Kong" <0x200kb@gmail.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261227-lumia-07-qcom-spm-fixes-v1-2-1c5895d62f9c@gmail.com>
References: <20261227-lumia-07-qcom-spm-fixes-v1-0-1c5895d62f9c@gmail.com>
 <20261227-lumia-07-qcom-spm-fixes-v1-2-1c5895d62f9c@gmail.com>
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
Date: Sat, 26 Dec 2026 18:20:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] soc: qcom: spm: spm_register_regulator() fails probe on
  offline target CPU
- [Medium] soc: qcom: spm: spm_set_voltage() desyncs volt_sel from SAW
  regs on timeout
--

commit d963b1dbd698112608b01f2b6a00a6e6a90e3c3a
Author: Bin Kong <0x200kb@gmail.com>

soc: qcom: spm: Mask STS1 VLVL and propagate v1.1 voltage errors

This commit masks SPM_REG_STS1 with SPM_VCTL_VLVL when polling voltage
updates in smp_set_vdd_v1_1(), propagates timeout errors through a shared
spm_set_voltage() helper that restores drv->volt_sel on error, and checks
the initial voltage setup result in spm_register_regulator().

> diff --git a/drivers/soc/qcom/spm.c b/drivers/soc/qcom/spm.c
> index 8247ccc33f1ac..77e8158c86b66 100644
> --- a/drivers/soc/qcom/spm.c
> +++ b/drivers/soc/qcom/spm.c

[ ... ]

> @@ -302,14 +303,27 @@ void spm_set_low_power_mode(struct spm_driver_data =
*drv,
>  	spm_register_write_sync(drv, SPM_REG_SPM_CTL, ctl_val);
>  }
> =20
> -static int spm_set_voltage_sel(struct regulator_dev *rdev, unsigned int =
selector)
> +static int spm_set_voltage(struct spm_driver_data *drv, unsigned int sel=
ector)
>  {
> -	struct spm_driver_data *drv =3D rdev_get_drvdata(rdev);
> +	unsigned int previous =3D drv->volt_sel;
> +	int ret;
> =20
>  	drv->volt_sel =3D selector;
> +	drv->voltage_error =3D 0;
> =20
>  	/* Always do the SAW register writes on the corresponding CPU */
> -	return smp_call_function_single(drv->reg_cpu, drv->reg_data->set_vdd, d=
rv, true);
> +	ret =3D smp_call_function_single(drv->reg_cpu, drv->reg_data->set_vdd,
> +				       drv, true);
> +	ret =3D ret ?: drv->voltage_error;
> +	if (ret)
> +		drv->volt_sel =3D previous;
> +
> +	return ret;
> +}

[Severity: Medium]
Does rolling back drv->volt_sel on -ETIMEDOUT leave the cached selector out
of sync with the SAW hardware registers?

smp_set_vdd_v1_1() writes the new selector to SPM_REG_VCTL,
SPM_REG_PMIC_DATA_0, and SPM_REG_PMIC_DATA_1 before polling SPM_REG_STS1,
and leaves them written on timeout.  Because spm_get_voltage_sel() returns
drv->volt_sel, _regulator_do_set_voltage() then skips restoring previous.

If a downward transition times out and takes effect late or on the next idle
exit via SPM_REG_PMIC_DATA_0, the CPU rail remains undervolted while the
regulator core believes the higher voltage is active.  Should the timeout
path either revert the SAW registers or sync drv->volt_sel from SPM_REG_STS=
1?

[ ... ]

> @@ -453,15 +469,16 @@ static int spm_register_regulator(struct device *de=
v, struct spm_driver_data *dr
>  	 */
>  	ret =3D linear_range_get_selector_high(drv->reg_data->range,
>  					     drv->reg_data->init_uV,
> -					     &drv->volt_sel,
> +					     &init_sel,
>  					     &found);
>  	if (ret) {
>  		dev_err(dev, "Initial uV value out of bounds\n");
>  		return ret;
>  	}
> =20
> -	/* Always do the SAW register writes on the corresponding CPU */
> -	smp_call_function_single(drv->reg_cpu, drv->reg_data->set_vdd, drv, tru=
e);
> +	ret =3D spm_set_voltage(drv, init_sel);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to initialize SAW voltage\n");

[Severity: Medium]
Can propagating the error from spm_set_voltage() break probe when the target
CPU is offline?

spm_get_cpu() matches across for_each_possible_cpu(), so when booting with
maxcpus=3D1, smp_call_function_single() returns -ENXIO.  Previously that re=
turn
value was ignored, letting spm_dev_probe() succeed.

Returning -ENXIO now unbinds the SAW2 device and clears drvdata after
SPM_CTL_EN was already set, causing spm_cpuidle_register() to fail with
-EINVAL and leaving both cpuidle and the regulator unavailable even if the
CPU is later brought online.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lumia-07-q=
com-spm-fixes-v1-0-1c5895d62f9c@gmail.com?part=3D2
