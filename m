Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312550;
	b=t87hclFzUAEpIK9VGlkZRhFUEUzGgqqirztvav+Q8RznUPgqCA+KvIcuQ8sbddWorBXA
	 ZN24ObVwWSlYXMRJEt0gH3P92wtwKLBHV3UB/c5Mgk48lImvBefkOs/Wjl42sVMCR0ltv
	 IjqkDcgYNOzOEkjTwW7ct59L1NLKDDlD/VKY036UOVHZ2c7R19r4uc8MEKEji8+m5YBs+
	 FTjLBnx3ii2JD4Y+HHJQXtwuQptTOID+WJ13QvCpTnIzBxVMqaLte0XfkfS1uAD22suyl
	 c2Tja2fmWgwxyKeI/yQewsnindPSbyjEGeDLR0II+NnHxTKO2GkIGUcu1FUAvpo8vGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312550;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AKE2vB9qbR1PLvvPfhG2+qqR8K94vXsHE5kQaeu1abs=;
	b=vo+S9oTYWRl4rYBCFPGGdRtzC/TVTh9Bo0UBlRI6QcLS/JQtf2r6+g2WsXNXHNn5qVII
	 GnnxcGOcOTMLTjJnOn/WJ2BKCQtn9VnVQ8JPaspXmes1mK+3EZfUhlABTd96BjnxOzEUp
	 HEq6AwG6RfKrCOCGBbYHDYzD3MUa5V7/pQddkrzlmVTt3J5qTIZOlwVyd224IoQmqjmlL
	 dGSTmlp8JxY9LbOgp5NHH8TlaAUuEnwqZBOu2TBVr7hXWAHO9oPfBnWJP1bdK/aaK2jWP
	 m7jwH2n1R2rVAM65S18pG49HQS7t9td0TOBCbPatjpPLZXEw0CKRnN6gfO8RrfKD9Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKPlvpj8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54013606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 19:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKPlvpj8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E94111F000D9;
	Sat, 26 Dec 2026 19:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798312550;
	bh=AKE2vB9qbR1PLvvPfhG2+qqR8K94vXsHE5kQaeu1abs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DKPlvpj8F5nWQEY0gkCOnTsRktV9gwAqJfkUhplbUAtvOY18cL9/yBQoZU4QAiVM7
	 i6OXUBji1eGfcEIy6+t/f0LtvZsG6Jp7Hc9Z+zUqeQ4u2umcPp3lX6I9IVfev3gqme
	 sQqXYU79r6MCcQQIaSVUeMth3nG77QxhV2Mz6rJMlNgwq60N7P7rhQghXS9yYnVp3l
	 OHw1tC/W8dDCQmPUdrSzkziYJDi2oCg1onLOUYuELj3rBEFHU8fvVxk4o5WHxu7LNI
	 1lna4tQiwIsImJeyBcSeCDFiNoYpyW89ZA8abkJhJTfx3LZtNTl1Fg11bJMlSPL9m6
	 Wk3FFh1F+UelQ==
Message-ID: <sashiko-outbox-289195@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] soc: qcom: spm: Mask STS1 VLVL and propagate
 v1.1 voltage errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Kong" <0x200kb@gmail.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261227-lumia-07-qcom-spm-fixes-v3-2-7a8086458dbb@gmail.com>
References: <20261227-lumia-07-qcom-spm-fixes-v3-0-7a8086458dbb@gmail.com>
 <20261227-lumia-07-qcom-spm-fixes-v3-2-7a8086458dbb@gmail.com>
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
Date: Sat, 26 Dec 2026 19:15:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soc: qcom: spm: smp_set_vdd_v1_1() timeout desyncs PMIC_DATA
  from volt_sel
--

commit b10c249adc6c9fbd76b31288129ebb49ea2b0eb3
Author: Bin Kong <0x200kb@gmail.com>

soc: qcom: spm: Mask STS1 VLVL and propagate v1.1 voltage errors

This commit masks SPM_REG_STS1 with SPM_VCTL_VLVL when polling voltage
changes in smp_set_vdd_v1_1(), restores SPM_REG_PMIC_DATA_0/1 and syncs
drv->volt_sel from STS1 on timeout, and propagates voltage errors back to
callers via a shared spm_set_voltage() helper.

> diff --git a/drivers/soc/qcom/spm.c b/drivers/soc/qcom/spm.c
> index 8247ccc33f1ac..61f7d39eac88c 100644
> --- a/drivers/soc/qcom/spm.c
> +++ b/drivers/soc/qcom/spm.c

[ ... ]

> @@ -362,9 +384,17 @@ static void smp_set_vdd_v1_1(void *data)
>  	spm_register_write(drv, SPM_REG_PMIC_DATA_1, data1);
> =20
>  	if (read_poll_timeout_atomic(spm_register_read,
> -				     sts, sts =3D=3D vlevel,
> +				     sts, (sts & SPM_VCTL_VLVL) =3D=3D vlevel,
>  				     1, 200, false,
>  				     drv, SPM_REG_STS1)) {
> +		unsigned int cur_vlvl =3D sts & SPM_VCTL_VLVL;
> +
> +		spm_register_write(drv, SPM_REG_PMIC_DATA_0, orig_data0);
> +		spm_register_write(drv, SPM_REG_PMIC_DATA_1, orig_data1);
> +		if ((cur_vlvl & 0x80) &&
> +		    (cur_vlvl & 0x7f) <=3D drv->reg_data->range->max_sel)
> +			drv->volt_sel =3D cur_vlvl & 0x7f;
> +		drv->voltage_error =3D -ETIMEDOUT;
>  		dev_err_ratelimited(drv->dev, "timeout setting the voltage (%x %x)!\n"=
, sts, vlevel);
>  		goto enable_avs;
>  	}

[Severity: Medium]
Can syncing drv->volt_sel from STS1 while restoring SPM_REG_PMIC_DATA_0
and SPM_REG_PMIC_DATA_1 to orig_data0 and orig_data1 leave those hardware
registers out of sync with drv->volt_sel?

When an APQ8064 secondary CPU is brought online, kpssv1_release_secondary()
writes 0xA4 (selector 36, 1.15 V) to APCS_SAW2_VCTL while spm_dev_probe()
left PMIC_DATA_0 at 0x0084009C (selector 28, 1.05 V).  On a timeout there,
drv->volt_sel becomes 36 while PMIC_DATA_0/1 and AVS_CTL keep the old value.

Because spm_get_voltage_sel() returns drv->volt_sel, a later
_regulator_do_set_voltage() for selector 36 sees old_selector =3D=3D select=
or
and skips spm_set_voltage_sel().  The stale PMIC_DATA_0/1 and AVS_CTL
values stay in hardware, where SPC idle exit or AVS can undervolt the CPU.

Updating PMIC_DATA_0/1 (and AVS_CTL limits when AVS is enabled) to match
cur_vlvl when syncing drv->volt_sel would keep the registers and cached
selector consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lumia-07-q=
com-spm-fixes-v3-0-7a8086458dbb@gmail.com?part=3D2
