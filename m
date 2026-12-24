Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137514;
	b=ECfg2zA6q5tbQozeqamUsOdEGFS9Gvvjp88rSWUgHeU66jlAK/wmuvURce/O2O4YKWoC
	 4pDk561n9iJqdRdOYuOyIABKkS5Wh7khnN35p3JZ9ZWCNA/w01c6V0iqL/NC2EQqmhwgt
	 KMzzgnVubOy09pIAU11S8kLdWF/jPliumu4y0rtcORHFyZjmCtBrA918vY43ySjGWt4rc
	 Jfwcra0lI5I45l9iygBozghA0kxC+ly9aLScEqh0tFwI3vDCR6b1QX3+xQuuZthVteFGt
	 OmcZKkIsJtCYd3pHh3nvzmUy920FepYnPgoa2dfFd8kfOVW0u/ZShfaXr6OlW269eQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137514;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MU+6BKzSwjWsbl6ddLwOsrTcVhA34+8X95rL1PSrFwE=;
	b=yCEaufIHnD4K6lwn663txJ0LeRqXLY7YT2fnyZpNfJ3UUXw60Bb86DWTNXv9YSGsmlVt
	 V+BwEKybc9M45yR0AdWDfLbPLAVE1jWwM9wSVOFJby+s+/HlD/Jk48lqF79yNoRiHoaPJ
	 L80LEMzdu8hXKw2m7TPxK34eE4YVxif7yUA4N6yZWJsaNtisPo4JGqCqrBG12Km61DURK
	 hN8OZY27Y1LXj7U7umprvOGniQ0ECJzcRUl6Mj71Kx29ioISQa3fqQGXxHVQpelwmHBv4
	 g0poQhTTOtVqOtdK+ELt3OqJSJfB9A1fWqPf2nRln1mLbcyGGrLx/KFTXfwmNAPGyfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ahpgt1y4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1C7606A33C
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 18:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ahpgt1y4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1608D1F000D9;
	Thu, 24 Dec 2026 18:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798137514;
	bh=MU+6BKzSwjWsbl6ddLwOsrTcVhA34+8X95rL1PSrFwE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ahpgt1y48WyS6KC0PyC971f35bGDV2bRqijKyuJRDEjMLArRD9am0NVdXSIu/IBU4
	 cpx4FTR5mKp1kWF22cA2b2RpdO01kIN/9GkZ6HKDUT3KvZnKa69wGE8Cx2AmEhfJhH
	 /o/XVH/NzfntXwLEx4T7GywXbOYpwZj+pmRyEbkblsrSbTeIxz0yad5IG1Bon4EX0c
	 8G4OxeSbAMRg+qKjlyi/DNVDJmUDRRi47LBRx2zv/OSiZES1DrYsHowewo4BafGHlb
	 SpNp9wNlFkGUKw5EV5U918N24U7bMjrlt6wtvhPVDFPzYJYsHI2v85nMZRreaSqgu7
	 gpIt8qCvIQkuQ==
Message-ID: <sashiko-outbox-287592@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/4] drm/msm/dpu: always reserve the DSPPs wired to
 the mixers of a CRTC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Beat M. Liechti" <beat@softbase.tech>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224-dpu-no-resource-swap-v3-v5-1-986dfb46f037@softbase.tech>
References: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
 <20261224-dpu-no-resource-swap-v3-v5-1-986dfb46f037@softbase.tech>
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
Date: Thu, 24 Dec 2026 18:38:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/dpu: _dpu_rm_reserve_lms() exposes stale hw_dspp
  before patch 2
--

commit e26560c7c57bc6307a2d284b273586706c8edffa
Author: Beat M. Liechti <beat@softbase.tech>

drm/msm/dpu: always reserve the DSPPs wired to the mixers of a CRTC

This commit changes _dpu_rm_check_lm_and_get_connected_blks() and
_dpu_rm_reserve_lms() to reserve the DSPP hardwired to each assigned layer
mixer even when CTM and GAMMA_LUT are unused.

Link: https://lore.kernel.org/r/179812256487.2039800.15463528572196046351@o=
ss.qualcomm.com

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c b/drivers/gpu/drm/msm=
/disp/dpu1/dpu_rm.c
> index 7e77d88f89592..d905af876d0a7 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c

[ ... ]

> @@ -418,8 +416,8 @@ static int _dpu_rm_reserve_lms(struct dpu_rm *rm,
>  	for (i =3D 0; i < lm_count; i++) {
>  		global_state->mixer_to_crtc_id[lm_idx[i]] =3D crtc_id;
>  		global_state->pingpong_to_crtc_id[pp_idx[i]] =3D crtc_id;
> -		global_state->dspp_to_crtc_id[dspp_idx[i]] =3D
> -			topology->num_dspp ? crtc_id : 0;
> +		if (dspp_idx[i] >=3D 0)
> +			global_state->dspp_to_crtc_id[dspp_idx[i]] =3D crtc_id;
> =20
>  		trace_dpu_rm_reserve_lms(lm_idx[i] + LM_0, crtc_id,
>  					 pp_idx[i] + PINGPONG_0);

[Severity: Medium]
Can always reserving the mixer's DSPP here expose a stale mixers[i].hw_dspp
pointer before the next patch in the series is applied?

Previously, a CRTC without CTM or GAMMA_LUT left mixers[i].hw_dspp NULL.
With this change, assigning a DSPP-equipped mixer (such as LM_0 on sc7280)
populates it.

If a later modeset moves that CRTC to DSPP-less mixers,
dpu_crtc_duplicate_state() copies the old pointer, dpu_rm_release() frees
the DSPP for another CRTC, and dpu_crtc_assign_resources() leaves the stale
mixers[i].hw_dspp entry behind for i >=3D num_dspp.

Once a second CRTC reserves that DSPP, both CRTCs alias the same
dpu_hw_dspp.  Because lock_crtcs() serializes commits per CRTC, the first
CRTC's _dpu_crtc_setup_cp_blocks() can write PCC_DIS and GC_DIS into the
second CRTC's active DSPP and stage DSPP flush bits on the wrong CTL.

Commit "drm/msm/dpu: clear stale mixer state when reassigning CRTC resource=
s"
later in this series fixes this and does not depend on this patch.  Since
this commit carries Cc: stable@vger.kernel.org, should that patch be ordered
first to avoid breaking git bisect and standalone stable backports?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-dpu-no-res=
ource-swap-v3-v5-0-986dfb46f037@softbase.tech?part=3D1
