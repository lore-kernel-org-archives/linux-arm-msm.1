Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798867439;
	b=AabzvJxV/VmF7WoyaymV/INbAhHo+0gp4ofKDaziNE3dik7JMrDielprW03US1PDNt7l
	 tN8XF0H5sagStO8K8kalyIlyibApOOjzzUrwuQe4u6n6cvm94e2vChghIOIzsPRL8YNYj
	 GNK1dXIICYpll1eJ0am0j88gYrjsEV5NHB4MWbu0Be/LtvWn0+Jaa3OfdOH3IzcMXgdBi
	 1b3iWEQ2NnGxEmmTr2X6gqWaMWgpt92R9QEjZd06V2tzyjVh+NKgu8fb8k7J4DBA47OmS
	 DudGDVmB6RqXhN/1uEI2H/hCcGssZZH2AWyaMcMfis7PuKI3A82Wbr6i3nFFkCeYWtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798867439;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uBf+2570VMltlERvsTfTUcuDngT2MiV1vV98Zsf9yr0=;
	b=McBTZ7/EpI9YeraGB+MgXighZ1TtoHcIiGbhVanfiW9eIvZFrLbMb7Zxu3dn6UIn3nDN
	 hiAhOkchjWadWNjjob581klW/k5M8KePMqxkPFxEq1eVQ2jVhC/1xxEUpRKBERelxW/Gh
	 vOKOPuf8zs2J0cgH2lXdPzkdNBPnDwsn20E74q3Y52u+x5q3jwV/sBXSGO6y8dS9J+XYs
	 oIiku+H28j8R+JkXvt4jcuDVG38tKSDXY9HEI0f+V80wTC9gYy+jzQTMqeOXXHqTtB2Us
	 h38T3zOf1xH0moLOEYLssWVwfM65eBG7JDt4WK+gWn5VYboCM5H2xLXn3xqTRToELMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tf29Eg+R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83725606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 05:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tf29Eg+R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D81F1F000C4;
	Sat,  2 Jan 2027 05:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798867439;
	bh=uBf+2570VMltlERvsTfTUcuDngT2MiV1vV98Zsf9yr0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tf29Eg+RZkcGxCRHj/VWw8uivtHcrsEVeOx9v2hS9o/JnjiCIk6w5n2KOz1ACrN/w
	 2z4blNgJWUW+krlcZypxKpbwM8t9KGyToXqjU/0fVJdfgbEGULJwNQ+Dwi/hCSvhEB
	 62bG+h/4iTQZyhEMBEuALO+iHKMXHnyNqbZqfi5BgCPPxOMlKan3O8bKoNE4rwrFGT
	 lhiHmVvgU/1F+OVga6L5BV9OGsYLMOJrj2uJspRJMPDBQRo4vq6qPjRiL+arAUk3bB
	 eUfMBSP+Hsv9fMeDokd7h0OTqUATuuxMLAKSPqbHrdDAW2riZ1dwFhybZy7TBqnuXK
	 rIF3vDaf6KyNA==
Message-ID: <sashiko-outbox-295194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] media: venus: keep registeredbufs and re-init
 encoder session on STREAMON
Reply-To: sashiko-reviews@lists.linux.dev
To: "Edward Jessen" <edwardjessen@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20270101-venus-hfi3xx-v4-3-b5321827f598@gmail.com>
References: <20270101-venus-hfi3xx-v4-0-b5321827f598@gmail.com>
 <20270101-venus-hfi3xx-v4-3-b5321827f598@gmail.com>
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
Date: Sat, 02 Jan 2027 05:23:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: venus: venc_start_streaming() releases core without
  runtime PM held
--

commit 166fd78181c2c6890b507ee0fc1ac6ccff7dec26
Author: Edward Jessen <edwardjessen@gmail.com>

media: venus: keep registeredbufs and re-init encoder session on STREAMON

This commit preserves entries on inst->registeredbufs across buffer
unregistration and streamoff, re-initializes the encoder session in
venc_start_streaming(), and releases the acquired core on subsequent
venc_start_streaming() errors.

> diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/pla=
tform/qcom/venus/venc.c
> index 01e3e5ecee9d0..2262559c1d646 100644
> --- a/drivers/media/platform/qcom/venus/venc.c
> +++ b/drivers/media/platform/qcom/venus/venc.c
> @@ -1271,30 +1271,34 @@ static int venc_start_streaming(struct vb2_queue =
*q, unsigned int count)
>  	if (ret)
>  		goto error;
> =20
> +	ret =3D venc_init_session(inst);
> +	if (ret)
> +		goto put_power;
> +
>  	ret =3D venus_pm_acquire_core(inst);
>  	if (ret)
>  		goto put_power;
> =20
>  	ret =3D venc_pm_put(inst, true);
>  	if (ret)
> -		goto error;
> +		goto release_core;
> =20
>  	ret =3D venc_set_properties(inst);
>  	if (ret)
> -		goto error;
> +		goto release_core;
> =20
>  	ret =3D venc_verify_conf(inst);
>  	if (ret)
> -		goto error;
> +		goto release_core;
> =20
>  	ret =3D venus_helper_set_num_bufs(inst, inst->num_input_bufs,
>  					inst->num_output_bufs, 0);
>  	if (ret)
> -		goto error;
> +		goto release_core;
> =20
>  	ret =3D venus_helper_vb2_start_streaming(inst);
>  	if (ret)
> -		goto error;
> +		goto release_core;
> =20
>  	inst->enc_state =3D VENUS_ENC_STATE_ENCODING;
> =20
> @@ -1316,6 +1320,9 @@ static int venc_start_streaming(struct vb2_queue *q=
, unsigned int count)
> =20
>  	return 0;
> =20
> +release_core:
> +	venus_pm_release_core(inst);
> +	goto error;
>  put_power:
>  	venc_pm_put(inst, false);
>  error:

[Severity: Medium]
Can venus_pm_release_core() run here after core->dev_enc and core->dev have
runtime-suspended?

venc_pm_put(inst, true) drops the runtime PM reference with autosuspend
before the remaining setup calls.  Because those calls perform sleeping
allocations and synchronous HFI waits, core->dev_enc and parent core->dev
can runtime-suspend before an error jumps to release_core.

On Venus v4/v6 platforms without genpd hwmode support,
venus_pm_release_core() -> release_core() -> poweroff_coreid() ->
vcodec_control_v4() then accesses core->wrapper_base with core clocks off.

If poweroff_coreid() fails, release_core() returns early after decrementing
core0_usage_count or core1_usage_count while leaving inst->core_acquired
set, causing an unsigned underflow when venc_release_session() runs later.

Keeping runtime PM held until venc_start_streaming() finishes (or
re-acquiring it before venus_pm_release_core(), as venc_release_session()
does) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-venus-hfi3=
xx-v4-0-b5321827f598@gmail.com?part=3D3
