Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158193;
	b=FkOpGQXsVQUlVJs+3GuHEXO4fuFvRaLlJr0EiNimxX3SCtxqAwL2flfLeX8hIumAi0C0
	 fJe8e46QuvfP80eyTv5800oB+Vao+xG63Ovm5NcYQNPvwwW/dDrjjFptoZbSMp5+vIaF0
	 jIUhv6r66tYXksxVRLq0yFwFAhfA1JFTIUf50dlvreJbFKJuOWAmi57j9ROYzHACj1E9Y
	 R2Up7S9x4764f/j8yAolRW3utDEF6yMEUsfG1eegLVOugyZAbj+04US4Yy4TJwtSV4JPy
	 Yxm7NB0c3KLq2tJc6FXnuvWw7omMwXM4HHf3Hu+tx8Zmo+o3l/nxDVHMOI+O9C3sFAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158193;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HMMlX9gwHBiwSAUrXZ3QKcq6IVBSCNxBYExX3K3qKfc=;
	b=c1bLp0IpvpQ+u49ymNi2W7CgqAlEDjRpGILlrEm21HAKYwrwFr0bv7uNLETTMcA+g0hi
	 KPQfLiFveMAZml4268bJyGT2vVbkMA2e4bwmj9+Cp+EptFf01Hzvit0zFVgIuSjmTgPA4
	 czt8lNAaCwSS3fCPz3fFe0haGFqH6PxjbaCTKS1ZANgPjR9w5F49auCwFARScP4ObMA/q
	 sDumg+0MBy/p6p1vwzkbhP7jDpuin9ndSsiF8WE00VeHDq9hiT1IV3hGuHFJTi6/zy82o
	 auVRM3GJnQzyhgFixxQzVG5WT3Hnwj7kH9FbpLpZefTfnGNtNtMxmugrqHKPobktFrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWcl6tZV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA0C606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 00:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWcl6tZV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C954A1F000D9;
	Fri, 25 Dec 2026 00:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798158192;
	bh=HMMlX9gwHBiwSAUrXZ3QKcq6IVBSCNxBYExX3K3qKfc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mWcl6tZVSqEyFGk+wOn/hBpnD/KprGE6FBmWANW7k657K4NBOiZoM+XXk2nw5uR/3
	 LmOJfB+TbOoAiTyu6M2N3M9V8BhJB9Ik0rRGtZlD7yumkIcER1gnksMIg1z2GPJbo6
	 NQZiOeQQ27QzIi0eF9BE04Zqe1XD0GTsZ8Kg+9JYqSpzYqeHhVbm9eJIAY7fyfxoVI
	 dwJn6RE5m7yIOeA8aaImn30CG3dGZGFvqVjbrgIc9p2cefDcULi6oV0qaJBdULVBS5
	 IzfesoGw9OtGz7T3NlM3FqaDk4DNK9AdN3iov2eZWm4I/FzYtxJQIVQN69HjvYOza2
	 iV+o02fy3ENGg==
Message-ID: <sashiko-outbox-287783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] regulator: qcom_spmi: program the SAW from the
 calling CPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261225-spmi-saw-speedup-v1-1-8941a399a12c@oss.qualcomm.com>
References: <20261225-spmi-saw-speedup-v1-0-8941a399a12c@oss.qualcomm.com>
 <20261225-spmi-saw-speedup-v1-1-8941a399a12c@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 00:23:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] regulator: qcom_spmi: strict 100 us poll timeout in
  spmi_saw_set_vdd()
- [Medium] regulator: qcom_spmi: spmi_saw_set_vdd() clobbers AVS limits
  on timeout
--

commit 10da83fb4f1def4ed8368ac89f640b1ab7e07f53
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

regulator: qcom_spmi: program the SAW from the calling CPU

This patch runs spmi_saw_set_vdd() directly on the calling CPU with
interrupts disabled instead of via smp_call_function_single() on CPU0,
and switches the SAW3_PMIC_STS poll to regmap_read_poll_timeout_atomic()
with error propagation back to the regulator core.

> diff --git a/drivers/regulator/qcom_spmi-regulator.c b/drivers/regulator/=
qcom_spmi-regulator.c
> index 1bc40f3f24154..7df44388750b2 100644
> --- a/drivers/regulator/qcom_spmi-regulator.c
> +++ b/drivers/regulator/qcom_spmi-regulator.c

[ ... ]

> @@ -1372,16 +1371,10 @@ static void spmi_saw_set_vdd(void *data)
>  	regmap_write(saw_regmap, SAW3_VCTL, vctl);
>  	regmap_write(saw_regmap, SAW3_SPM_PMIC_DATA_3, data3);
> =20
> -	timeout =3D jiffies + usecs_to_jiffies(100);
> -	do {
> -		regmap_read(saw_regmap, SAW3_PMIC_STS, &pmic_sts);
> -		pmic_sts &=3D SAW3_VCTL_DATA_MASK;
> -		if (pmic_sts =3D=3D (u32)voltage_sel)
> -			break;
> -
> -		cpu_relax();
> -
> -	} while (time_before(jiffies, timeout));
> +	ret =3D regmap_read_poll_timeout_atomic(saw_regmap, SAW3_PMIC_STS, pmic=
_sts,
> +					      (pmic_sts & SAW3_VCTL_DATA_MASK) =3D=3D
> +					      voltage_sel, 0, 100);
> +	pmic_sts &=3D SAW3_VCTL_DATA_MASK;

[Severity: Medium]
Is the 100 us timeout in regmap_read_poll_timeout_atomic() too tight?

Previously usecs_to_jiffies(100) rounded up to at least one jiffy and
timeouts were ignored, while the commit message reports the SAW path
already takes about 105 us on db820c.

Under SPMI bus contention, a strict 100 us deadline can spuriously return
-ETIMEDOUT after SAW3_VCTL has already been written, causing the regulator
core to abort the change and skip the settling delay (or immediately
revert to old_sel when regulator-max-step-microvolt is set).

Consider raising the timeout; smp_set_vdd_v1_1() in drivers/soc/qcom/spm.c
uses 200 us.

>  	/* After successful voltage change, switch the AVS back on */
>  	if (avs_enabled) {
> @@ -1392,12 +1385,15 @@ static void spmi_saw_set_vdd(void *data)
>  		avs_ctl |=3D SAW3_AVS_CTL_TGGL_MASK;
>  		regmap_write(saw_regmap, SAW3_AVS_CTL, avs_ctl);
>  	}
> +
> +	return ret;
>  }

[Severity: Medium]
Does the avs_enabled block overwrite the AVS voltage limits in SAW3_AVS_CTL
when regmap_read_poll_timeout_atomic() fails with -ETIMEDOUT?

ret is not checked before clearing SAW3_AVS_CTL_CLEAR_MASK and programming
the new min/max limits from pmic_sts, so a timeout clobbers the prior valid
AVS window with an unconverged reading (and underflows pmic_sts - 4 if
(pmic_sts & 0x3f) < 4).

When ret is non-zero, skipping the limit update and only setting
SAW3_AVS_CTL_TGGL_MASK preserves the previous limits, as smp_set_vdd_v1_1()
in drivers/soc/qcom/spm.c does.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-spmi-saw-s=
peedup-v1-0-8941a399a12c@oss.qualcomm.com?part=3D1
