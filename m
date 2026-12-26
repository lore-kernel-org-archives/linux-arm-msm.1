Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798310725;
	b=gQNwthGobRCmq/mowLCuUUesV4E9AMUX9felklGsqzDrrCvgoDtT4oozfVQow91YnHU3
	 c/152KxR8mFkFtPr/V0ODGjzNziQjBsEYpE1fk9bS9HvTf+XG8chbzmrHlNZGxYW0u1QR
	 /9vSyHQam8e3Zk/FggZ5G0ZKRaLYBPo7MsgxaSwih75sG1MhUU9vwnaVUBz1tyGvFZhSy
	 I8QJgKrEzcOr2Q+4vW13h6FQdjVpb1ISdIINvBRsCPaFlQAMIDctrd5eOHSrxy8UP1JcN
	 us22lVj73pSS33zw9/iDFpYv0MxSfCXUGMc8W3i7L7Djp8caSLc177i1QEQX5doqAQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RhOPirLHbV8qQVtcvnxP1aD/iJWu7nimJvtOE0rrCWE=;
	b=TiLLXQLdT5lX+fQ3ajY+Z6vqOtkNEzfvae+eDGstKbX82f6RzNWzO7MFvws4+NJpNN63
	 9tEH1y4TY3iGKNpx5MN4GMZckOH2VcqhwXznQlOFX2cNogCko7gmGhlB5Vcbea7ZfxMdx
	 TD7Go6WljVtEVIqVarpYyoDQ3DGf1eY8tfG9un72UGxRrz/1k/QHVwotHVWDLvqDI66wW
	 uIdS38VagSKbME3YXJ6PEJgSKMkDd54RChQ6sxyq1LzDXK4SjV8jkLm1jjONBCnCaoYqs
	 xxUMJ0o+NLByKdX47fBocAPrzKTXzNUsx6GH1mN8nnw5CqKNwQmxsfq/c/U52fsQ+gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+MFZ+A4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1412B606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 18:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+MFZ+A4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD7791F000DA;
	Sat, 26 Dec 2026 18:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798310724;
	bh=RhOPirLHbV8qQVtcvnxP1aD/iJWu7nimJvtOE0rrCWE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W+MFZ+A4obn7zVn4ktu25ZtHtwE8TwA/vOpSs+zzO+56jPyX08PXJXeoP5csTEWHm
	 +b/Rvol1MDcVNoIWIuyLc4CKr1yyYzMrd4tByJ7xBTWNoAA4L5Gq/QHJiy0TzKesRD
	 plnZ3fNNIWWEIVYR9LHRLO8EnSTN0+FPYmLAHCoKWQiS9O72zjY32S5/KYc/DzEZzT
	 tdd7mZOcALvqV34taKr0lXafhp9TSWEEmeJWzoRybDMdN4PFRSPvm155MKS57uLW6N
	 bhw6WQ2Hp+7oFqNnnkVu/sc7uc7pn5efsvSmCPD8ssn9aaXL8PQcnvN9gMGU7UubpT
	 8LLBxpaPhgbag==
Message-ID: <sashiko-outbox-289184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v2] drm/msm: Reset per-ring cur_ctx_seqno on
 msm_gpu_hw_init()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Kong" <0x200kb@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261227-lumia-10-msm-gpu-ctx-seqno-v2-1-433c36e47c6a@gmail.com>
References: <20261227-lumia-10-msm-gpu-ctx-seqno-v2-1-433c36e47c6a@gmail.com>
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
Date: Sat, 26 Dec 2026 18:45:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm: redundant cur_ctx_seqno resets remain in a6xx and a8xx
  hw_init()
--

commit e6a4c6a0bc8baeea6788614ceacbd46348e40c48
Author: Bin Kong <0x200kb@gmail.com>

drm/msm: Reset per-ring cur_ctx_seqno on msm_gpu_hw_init()

This commit resets cur_ctx_seqno to 0 for all rings in msm_gpu_hw_init()
after gpu->funcs->hw_init() succeeds so that every Adreno generation
restores context state after runtime suspend/resume or GPU recovery.

> diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.c
> index 1fa22d3d185ad..7a06902013e6b 100644
> --- a/drivers/gpu/drm/msm/msm_gpu.c
> +++ b/drivers/gpu/drm/msm/msm_gpu.c
> @@ -169,6 +169,10 @@ int msm_gpu_hw_init(struct msm_gpu *gpu)
>  	disable_irq(gpu->irq);
>  	ret =3D gpu->funcs->hw_init(gpu);
>  	if (!ret) {
> +		int i;
> +
> +		for (i =3D 0; i < gpu->nr_rings; i++)
> +			gpu->rb[i]->cur_ctx_seqno =3D 0;
>  		msm_perfcntr_resume(gpu);
>  		gpu->needs_hw_init =3D false;
>  	}

[Severity: Low]
Now that msm_gpu_hw_init() resets cur_ctx_seqno for every ring, should the
duplicate resets in a6xx_hw_init() and a8xx_hw_init() be removed?

msm_gpu_hw_init() is the sole caller of gpu->funcs->hw_init() and no
hw_init() callback reads cur_ctx_seqno, so the assignment in a6xx_hw_init()
and the reset loop in a8xx_hw_init() are now redundant.

If keeping the fix confined to msm_gpu.c is intentional to simplify stable
backports, those redundant resets could be removed in a follow-up patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lumia-10-m=
sm-gpu-ctx-seqno-v2-1-433c36e47c6a@gmail.com?part=3D1
