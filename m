Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309192;
	b=kdugZ1GSCHd3ItsyHdlG31GzgNhJbjFXVYT6Xj2WnWr1NRiCXXTjnuP1rtHx7dtfwxm/
	 9sWz7jhQjtOqyXJi/476oECKKLpVZ74Ym2x/eqTAM6vYk4vOSzHS2FUf2JxZ7QosvyXxM
	 mWusKVVh5iSh1sp0JL8vZyh/ASkSziAWnlMrFdLPn0CtGZY97AV9p1wM7iZO1Bw+eWbPt
	 PIrXxDsc18olg71KH3Y/YPlT22TmIIcT7+ic7X2NZbWX3932gsblfhhXlWr8jnD0kQAPb
	 44TkZuj/RUiUKrntTuzhfwumew0jFoSgfW4bBdtGklkhoM8h4mNTef+UqKllNmepmDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309192;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9+3gC/s1+tZiRko8aaKnDm9dusI478WCkLVo+xRTSbM=;
	b=0mFxJ7nWIHKODOB1o4jiTCXe9TbldECRIk8acg4Z9Pl+jhqtsY42ZcX4NnwVIRJUUyes
	 IO8iEFEc4inX9TRxUCnom8R0dh5uhnCmVndQ/ZWrCrXm9wKks55b68yvtb5EXZNx83tfP
	 K6qM6qeKaZq0osqvnv4vta5dK7xb3oyLZV8ZeC1pASj++/GvwWWSjkFseLYZYOHL/6JuA
	 HU9qezOTqZMuamhlCozUEbAibKcO+v/z5YEhHSQOjBZVnkPjRSXrEZP72JjrlfcNgVluC
	 CHn92/mW+jK0dIzRrFggTNkX3xaezQPDvxAtnimfwJ2p5lnBp+KB9TN0P6+yF151bcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beGCSa1S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 558DD606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 18:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beGCSa1S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C97301F000D9;
	Sat, 26 Dec 2026 18:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798309191;
	bh=9+3gC/s1+tZiRko8aaKnDm9dusI478WCkLVo+xRTSbM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=beGCSa1SzVTtJO9RarCiI9uPB8tDwXQMpIs9wpydPg6RCr+uO9RgBBdvohABTz00V
	 6uitMJLoQPCXApc8thX82w0/UPxYuEkv5ZjYjuHEsILAusyjpzInvp3xXRA32yp37H
	 GDdLO/LXtDHhtabBuvF1pPn7jv75XYlzz1zsqlSyjLMZkvS70NNa453l7czLNe6Oew
	 m4VlnfjZG53hz+qKsZ2qBaZn4s64pGqXjGKKgU38KCD1rCbbmqpID+di30DxMTy9wH
	 qvzrSG0+zkqk48IQ8mPqC9ffr3uRkZ6anUuZw7AkPn6LXeUlK9dP4hS9nkIMAno0QV
	 +eJZubFQCGdjQ==
Message-ID: <sashiko-outbox-289155@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/mdp4: Enable MDP4 clocks in
 mdp4_irq_postinstall()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Kong" <0x200kb@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261227-lumia-12-mdp4-irq-postinstall-v1-1-934daf634b34@gmail.com>
References: <20261227-lumia-12-mdp4-irq-postinstall-v1-1-934daf634b34@gmail.com>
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
Date: Sat, 26 Dec 2026 18:19:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/mdp4: Fixes trailer cites wrong commit aa80a4a5190e
--

commit a3dff8193a504d5b2b8a5f2243b3f8aae7023819
Author: Bin Kong <0x200kb@gmail.com>

> drm/msm/mdp4: Enable MDP4 clocks in mdp4_irq_postinstall()
>
> mdp4_irq_preinstall() and mdp4_irq_uninstall() bracket their MDP4
> interrupt register writes with mdp4_enable() and mdp4_disable(), and
> mdp5_irq_postinstall() similarly wraps mdp_irq_register() with runtime
> PM. However, mdp4_irq_postinstall() calls mdp_irq_register() without
> enabling MDP4 clocks, causing mdp4_set_irqmask() to write
> REG_MDP4_INTR_CLEAR and REG_MDP4_INTR_ENABLE while MDP4 clocks are off
> during msm_irq_install().
>
> Bracket mdp_irq_register() with mdp4_enable() and mdp4_disable() in
> mdp4_irq_postinstall().
>
> Tested on Nokia Lumia 1020 (MSM8960 MDP4).
>
> Fixes: aa80a4a5190e ("drm/msm: kexec fixes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Kong <0x200kb@gmail.com>

[Severity: Low]
Should the Fixes tag point to c8afe684c95c ("drm/msm: basic KMS driver for
snapdragon") instead of aa80a4a5190e ("drm/msm: kexec fixes")?

Commit aa80a4a5190e ("drm/msm: kexec fixes") only added mdp4_enable() and
mdp4_disable() around mdp4_irq_preinstall() and mdp4_irq_uninstall(), leavi=
ng
mdp4_irq_postinstall() untouched.  The unclocked register write in
mdp4_irq_postinstall() has been there since the driver was introduced, so t=
he
trailer should be:

  Fixes: c8afe684c95c ("drm/msm: basic KMS driver for snapdragon")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lumia-12-m=
dp4-irq-postinstall-v1-1-934daf634b34@gmail.com?part=3D1
