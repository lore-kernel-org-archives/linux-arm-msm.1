Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798310586;
	b=vnK4MuRg4JUg/Y75Up+09DvnE0hBPQYwQyQNE3YXOxrJMXUJHmNhDVxc/h2IRwU2TQkv
	 IJAHFOlwEOBZrZG4SSVFo+3HIqabW790lS7SiLyq/WOSOgN/LOruhfKGb1tgtzodXGfbh
	 K1BiLp/3NRs97/BDtjdX6aCCcTF5f6TeQQZ/TbjEXaCDZ+wot9usJQsQBjniP5ORbb0uH
	 O48CibALZTz96ElUVyECbXSG01O+6NjAU/Q8sf0AXqrRjkvdMeom+swRqptFrLZJ4RXoS
	 OOUFlWJBMSqrgI+nVpPJ3TIbAcu04s0rt5vw8eCrDYcWKuAUff4Mm4gmrGhkzdEMdgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310586;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CEja9Yo7WLPZnq57cHL+/o0OHUXjnbFehWC9A51EYD8=;
	b=lFXt5NWxs2gD2bxgbn4Ge0PvYUNcEn588/3wVP5TdhMZsHKUDcBUi/AoSiz+ArDyE8NZ
	 +1RB7TAnfaHHu3TaT9w8Lk1poNCwZYopKOGZEXyLNUXhuSYWnzCw+yUnFuOzb6FQ+Ye9g
	 4cp1JBJ7c4ChTnyDU3F3deEj/3DCemCQWc/k5ptQ55M1E6lzECJrc3UC50fysLLer/qJZ
	 ILMujVDq0X2hfKAcfdgQ8HTabe3lcy75+5/exg9UrE/qZnqrBDbGBL/eGflGK9DCg63Ci
	 dmUhWO3x7oabsL+Y8r/Ltf6EcEFWjVqSRX2153eza/h57bj3cJQCmEcRuy2Pki1skOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdCU6i9B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D959606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 18:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdCU6i9B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E43E91F000DA;
	Sat, 26 Dec 2026 18:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798310586;
	bh=CEja9Yo7WLPZnq57cHL+/o0OHUXjnbFehWC9A51EYD8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hdCU6i9B04gE0RKl36elN/BzdKWhJn0nz1yQ9+fDGhQuSqxVRPjRncIc6pNbSkqAX
	 36bcMjplv/n7UCckJfpKgkc/V8jqKVIQE/LDTrNxTZZEMQ39n/8oIWaAy63MoQmOa4
	 3DtvWGMM5xMry5WtWy9bRdWSWrPkzolTzhPFHfd9MnRPxZ1uchHzfCbLYAay+JYF0U
	 6L+cAufvn1akjX9zB4USAscSe6T9by6uo83JBZCiDpRd/8WdhCdpf//aF2tutzHyO6
	 VRcTjglCq5KIAMhc+3Qw0CUNiIT6oueRby5mPivJc4b8fQ1VOYrSzCFpwTNPcaNpOo
	 IIvD0m4KIXBIA==
Message-ID: <sashiko-outbox-289182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] soc: qcom: spm: Mask STS1 VLVL and propagate
 v1.1 voltage errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Kong" <0x200kb@gmail.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261227-lumia-07-qcom-spm-fixes-v2-2-777c60a4705f@gmail.com>
References: <20261227-lumia-07-qcom-spm-fixes-v2-0-777c60a4705f@gmail.com>
 <20261227-lumia-07-qcom-spm-fixes-v2-2-777c60a4705f@gmail.com>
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
Date: Sat, 26 Dec 2026 18:43:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soc: qcom: spm: unpolled unvalidated VCTL rollback in
  smp_set_vdd_v1_1()
--

commit 1ad2db97ee3775d26723e26b3414bec39efffe88
Author: Bin Kong <0x200kb@gmail.com>

soc: qcom: spm: Mask STS1 VLVL and propagate v1.1 voltage errors

This commit masks SPM_REG_STS1 with SPM_VCTL_VLVL when polling SAW2 v1.1
voltage changes, reverts the voltage registers on timeout, and propagates
voltage errors back through a new spm_set_voltage() helper.

> diff --git a/drivers/soc/qcom/spm.c b/drivers/soc/qcom/spm.c
> index 8247ccc33f1ac..14b55470a9081 100644
> --- a/drivers/soc/qcom/spm.c
> +++ b/drivers/soc/qcom/spm.c

[ ... ]

> @@ -362,9 +377,13 @@ static void smp_set_vdd_v1_1(void *data)
>  	spm_register_write(drv, SPM_REG_PMIC_DATA_1, data1);
> =20
>  	if (read_poll_timeout_atomic(spm_register_read,
> -				     sts, sts =3D=3D vlevel,
> +				     sts, (sts & SPM_VCTL_VLVL) =3D=3D vlevel,
>  				     1, 200, false,
>  				     drv, SPM_REG_STS1)) {
> +		spm_register_write(drv, SPM_REG_VCTL, orig_vctl);
> +		spm_register_write(drv, SPM_REG_PMIC_DATA_0, orig_data0);
> +		spm_register_write(drv, SPM_REG_PMIC_DATA_1, orig_data1);
> +		drv->voltage_error =3D -ETIMEDOUT;
>  		dev_err_ratelimited(drv->dev, "timeout setting the voltage (%x %x)!\n"=
, sts, vlevel);
>  		goto enable_avs;
>  	}

[Severity: Medium]
Is it safe to write orig_vctl back to SPM_REG_VCTL on timeout without
validating it or polling for completion?

Writing SPM_REG_VCTL actively triggers a PMIC voltage transition.  During
probe, spm_dev_probe() does not initialize SPM_REG_VCTL before
spm_register_regulator() calls spm_set_voltage().

On CPU0, orig_vctl may therefore hold an unprogrammed reset value such as
0x00 if boot firmware configured the PMIC directly, so writing it back on
timeout can command an invalid or minimum voltage and brown out the CPU.

Even when orig_vctl is valid, jumping straight to enable_avs re-enables
AVS while the rollback transition is still in flight.  Without polling
SPM_REG_STS1 for completion, the hardware rail is also unverified even
though spm_set_voltage() restores drv->volt_sel to the previous value.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lumia-07-q=
com-spm-fixes-v2-0-777c60a4705f@gmail.com?part=3D2
