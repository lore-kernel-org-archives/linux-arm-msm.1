Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021608;
	b=c5lU4rV6ftzzRdQrpWb5x7Q8nEqwH8X1URzeMcHl8+IiSCdyj0Nz/j7xumx2h+AWU0U0
	 dHv1FP94GhSQyoV3ID2m4tjpzWamoCr4Syn6IfTTME48eNX3Fpj2AwnIt2pF6ntZNuaPp
	 1WInhXw9ER69fXVNv6lW7z0yER66ImS/MP5GkSL/58F/E/rgerWooG+sOuFxqTB2DLH0p
	 YiMnOZ6BIKC//R6NXis5NMwz/gvFkgsRohCleFp5MXH73EyR/plbQ8GG0kyeanqNAUbes
	 13Asvb0HSa6Ak+8114Vxxbw9DHXSiVJpQ0Vm26ypkh5Rs0qNTbJ8x8aA/EtSrr4x5Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021608;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TAwGbdO4Extm40fEZn381N/BiGLga2ZLl4wgkdWo9I8=;
	b=mddUzaYOjez1vlmulXRX0sj26FlkKt2nYyVn4cCrN3fnyCzcPpfm/T3+gY0iGJ7FOZI3
	 LQKloOAJBHJ7LjLHhk8MN8Tp+EkPZX1Gz+i9RAd1CewR24IzKUkGCzgjoUJfouz1p4G5q
	 Wpl+sccFMY6ryTZU0BdbrB6ajPNEO5okA2/t3v9OD/xZqU+moH9PaFzCSOEzsNTJ7xcab
	 KOi+WvpPSOavQEYIn+Ol4BJUwhojMyB8Z/ZjRhMDxz7dgflXwYRvufX6xFOPQzk6Qf/T+
	 WF6yte44scH7e1jnjaE3IbhSGqP45g4yCLac2aPX6DNj/h0oDc+XKNNpFXhGNHwxZow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RP9ZMb94;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59464606A333
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 10:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RP9ZMb94
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 161471F000D9;
	Wed, 23 Dec 2026 10:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021608;
	bh=TAwGbdO4Extm40fEZn381N/BiGLga2ZLl4wgkdWo9I8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RP9ZMb94DPA8hejBEl/DK+lF/yceWXN5ZBstrGdlRMT93jgC58EjT5uFpBALrABXJ
	 MkCTiKT4pn8Xc57EglAul6JiaTgLr6WzIdPBUJzQ9idQwQKnLUsFp8Ma+zM6NZRozz
	 OCtAEYD8TyjqLdkwSB+//wYSxHmv1h6t0M8I5saMpmk51Win+8QwiDCvcW8JnMynL+
	 A1CJS0PAj1xEhcWiM2JSxGz4Bc6RUjNgpgpFcSkDxmX3f/+uP9eFYGeBDsEAhQjl22
	 pUxL7C8DUfkaorja3y/byKNQEi384nqGbg3dXd/h9dKOYa9A3S1D6a6J7TTtJBOhgJ
	 oSikzYI08mIpQ==
Message-ID: <sashiko-outbox-285919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/bridge: anx7625: Fix register access in
 low-power mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arpit Saini" <arpit.saini@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261223-latest_tag-v2-1-e95c93d5c976@oss.qualcomm.com>
References: <20261223-latest_tag-v2-1-e95c93d5c976@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 10:26:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/bridge: anx7625: INTERFACE_CHANGE_INT_MASK never cleared
  in low_power_mode
- [Low] drm/bridge: anx7625: commit message contradicts low_power_mode
  diff logic
--

commit 63c7c715ce9a967f58d0a445bd97219c477601c4
Author: Arpit Saini <arpit.saini@oss.qualcomm.com>

drm/bridge: anx7625: Fix register access in low-power mode

This patch moves the INTERFACE_CHANGE_INT_MASK write in anx7625_i2c_probe()
inside the !low_power_mode block so it is not executed while the chip is
powered down during probe.

> The INTERFACE_CHANGE_INT_MASK register was accessed outside the
> Type-C initialization path added for minimal Type-C support.
>
> On platforms without Type-C support, this causes the driver to access
> the RX-P0 I2C client while the ANX7625 is in its low-power configuration.

[Severity: Low]
Does this description match what low_power_mode actually depends on?

In anx7625_init_gpio(), low_power_mode is set whenever both enable-gpios
and reset-gpios are present, independent of Type-C support.  This patch
guards the write with !low_power_mode rather than moving it into
anx7625_typec_register().

Platforms with Type-C and both GPIOs hit the same unpowered access, while
platforms without Type-C and without those GPIOs are not in low-power
mode.

> diff --git a/drivers/gpu/drm/bridge/analogix/anx7625.c b/drivers/gpu/drm/=
bridge/analogix/anx7625.c
> index c3af88e14f8b2..00f2132c7c473 100644
> --- a/drivers/gpu/drm/bridge/analogix/anx7625.c
> +++ b/drivers/gpu/drm/bridge/analogix/anx7625.c
> @@ -2930,11 +2930,11 @@ static int anx7625_i2c_probe(struct i2c_client *c=
lient)
> =20
>  		pm_runtime_get_sync(dev);
>  		_anx7625_hpd_polling(platform, 5000 * 100);
> -	}
> =20
> -	if (platform->pdata.intp_irq)
> -		anx7625_reg_write(platform, platform->i2c.rx_p0_client,
> -				  INTERFACE_CHANGE_INT_MASK, 0);
> +		if (platform->pdata.intp_irq)
> +			anx7625_reg_write(platform, platform->i2c.rx_p0_client,
> +					  INTERFACE_CHANGE_INT_MASK, 0);
> +	}

[Severity: Medium]
Does this leave INTERFACE_CHANGE_INT_MASK permanently masked on platforms
that use both low_power_mode and intp_irq?

This is the only write to INTERFACE_CHANGE_INT_MASK in the driver.  On
boards with enable-gpios, reset-gpios, and interrupts-extended (e.g.
qcom/lemans-ride-common.dtsi), the chip powers on later via
anx7625_runtime_pm_resume() -> anx7625_ocm_loading_check().

That resume path repeats anx7625_disable_pd_protocol() and
anx7625_configure_hpd(), but never clears INTERFACE_CHANGE_INT_MASK,
leaving interface-change interrupts (Type-C and HPD changes) disabled.

Clearing INTERFACE_CHANGE_INT_MASK in anx7625_ocm_loading_check() when
ctx->pdata.intp_irq is set would avoid unpowered probe accesses while
unmasking interrupts on every OCM boot and resume in both modes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-latest_tag=
-v2-1-e95c93d5c976@oss.qualcomm.com?part=3D1
