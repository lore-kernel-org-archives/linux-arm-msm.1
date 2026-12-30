Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620648;
	b=HPM4DYio/iRwQZaL3X7xCTFw8NHmH+PWhgGAkJSGw0oW+OsCTJjcKzhGSZfKohVBcbyi
	 idfClhCycRcycERLFfTYnePGW2WYJacVNsjqFov2Q8FCn7R1s7cLkxaz+9aM3YjMJIgPw
	 TS1PpaisN+o+xTBIsvoPvPbXJJb/ZIDARwcdfH7/J9RCPW1h4Zm10EdlfL0t+OEztLFsN
	 NxeQpHbhbSlEjFub+yCrfVPINUiysCB4+u07CJiFaHAtgEBTsyi5ugwXdnCXr15yujm20
	 HNdMNbxqCX016+rXECI424EvuaxHAqs0h0ONy1fOCHkrE2ZeHUam1uFmF+ZEDIH6h2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620648;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sU0gv7f5dnIWgMMdtNFLyBdb7Sx4HW2hjpNv+2ixYRg=;
	b=yB41kAbakfkJmXvAQtw1dmA5pI8DMKBepWbFBXKhanrYTnj4cOGN7+Ttf0ckzJpEVfST
	 YZEy0V1tnIdL5NJgcjri2b5HQ1v/eLyfpYIMNyURaCZVwPkhFoTihUfGFIkpDgnmUW+Sa
	 Kf84EY3BxUmpx5KFkMqv2z/A33j+8lSW7Zy2ONwpOPtRccyfr679hXXZ5+ogVCrzv/286
	 cbkmjl3wuo9HsT+wyXrk1cF0a5kR955NTN6c6TnKMqarS+BIHNV+LuxQDpQ+GtU2OoWBu
	 s1+eyByuMaXmHkqOscvaLTRW4thCTV0updrSMjyyFCY0PTWTGtzvwRXPjHJhhKYagWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTJy+oTx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC6E606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTJy+oTx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DAEE1F000D9;
	Wed, 30 Dec 2026 08:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620647;
	bh=sU0gv7f5dnIWgMMdtNFLyBdb7Sx4HW2hjpNv+2ixYRg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aTJy+oTxsA5UGBbk/WXxKEZ4JKTaOxAAWNibLFhjwaNEBrLht3gBINOJU2jJWKlGx
	 TF8NfgM6ZSenisU36SI43SKDEEotiQcT4pFULVgJkrvW2EMj9AWoZna+jWF2Awo2Yg
	 xjCk4gW3ofZDGtfR48CCBAPkKMpsPamBJDXY1gfBxTLAbMReFc+5HFWPNh/yZ0gJlO
	 9z7twZPjaaLO77grCtLm4c+ukrmTuauXXhUYTz9vm7kcYlecJE1eFR6MSv/pkuMrur
	 lIORNrGhiuZ1d/hBViWGk8iHAuEJm1jxrnu1eeRh2Gzk1FoW+DU44wrxoixQurEKgn
	 cdNiiKKSgDLiw==
Message-ID: <sashiko-outbox-292518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] drm/atomic-helper: hold modeset locks while
 resetting modes during resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <179861974124.18696.212078020173166813@163.com>
References: <179861973715.18696.8491065538009957949@163.com>
 <179861974124.18696.212078020173166813@163.com>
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
Date: Wed, 30 Dec 2026 08:50:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/atomic-helper: missing Fixes trailer for resume locking bug
  fix
- [Low] drm/atomic-helper: outdated locking order in
  drm_atomic_helper_resume() doc
--

commit 0fedf1f2b3f7d668b8a4ec3dadfde7524e5807b8
Author: River Zhou <riverzhou2000@163.com>

> drm/atomic-helper: hold modeset locks while resetting modes during resume
>
> drm_mode_config_reset() destroys and reallocates the CRTC/plane state.
>
> drm_atomic_helper_resume() calls it before acquiring the modeset locks, so
> a concurrent atomic commit can observe or use state that resume is
> replacing. Move the reset inside the DRM_MODESET_LOCK_ALL_BEGIN() block to
> serialize it with atomic commits.
> Signed-off-by: River Zhou <riverzhou2000@163.com>

[Severity: Low]
This fixes a concurrency bug in drm_atomic_helper_resume().  Should this
include:

  Fixes: 1494276000db ("drm/atomic-helper: Implement subsystem-level suspen=
d/resume")

> diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_at=
omic_helper.c
> index ccfe3840d5052..622b9bf6212af 100644
> --- a/drivers/gpu/drm/drm_atomic_helper.c
> +++ b/drivers/gpu/drm/drm_atomic_helper.c
> @@ -3920,10 +3920,9 @@ int drm_atomic_helper_resume(struct drm_device *de=
v,
>  	struct drm_modeset_acquire_ctx ctx;
>  	int err;
> =20
> -	drm_mode_config_reset(dev);
> -
>  	DRM_MODESET_LOCK_ALL_BEGIN(dev, ctx, 0, err);
> =20
> +	drm_mode_config_reset(dev);
>  	err =3D drm_atomic_helper_commit_duplicated_state(state, &ctx);
> =20
>  	DRM_MODESET_LOCK_ALL_END(dev, ctx, err);

[Severity: Low]
Should the kernel-doc comment above drm_atomic_helper_resume() be updated to
match the new locking order?  It still states that the helper calls
drm_mode_config_reset() and then grabs all modeset locks, whereas driver
reset callbacks now run with all modeset locks held.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179861973715.18696.=
8491065538009957949@163.com?part=3D2
