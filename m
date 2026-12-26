Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308979;
	b=2UcZ566suy3G2nYVA5pr+8NL8V1nXU0COpZbqOZmDKGYfHzuppKbz86J/AGdWhtO2kg5
	 tltStTA9v7wMbiB6ew/KaHa/J88EE4KcfX2N46P7r7uYeO+uZXI6MlytwN30UrU0WkvIW
	 SSlPFpzjy35OrTrn2bG8616fRGHgIYCVMdx9OuEozGUv5I5yNsHwb+lIcBP96VnhggLd1
	 YD9JEVTXiqDBURkLTxKiT6HzkvUrhyTDAUfY7ZoS5CXEn67/9PnkxgRki8234FYNI5VIL
	 2W0H8/tN1k9WI5VD1Hn3ei1VMm9kX0X3t/SMRMV0lKKMpk14vB7DRysg5jWCFQzU/Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308979;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+Z2eiY2fkTWz5226TIecbJPWJQLcuyuKvBMY7Y5dq/Y=;
	b=HpP8+AOtNBAgvy7MEFDiR1w9PANZMS6B+KxjHjohywkAgnAtAoUJwxyWByePRMGbuSQP
	 vhuPx03cv4LKOJXsMfw29e7fkuir+/if/a3qksCEzgMcd2yxWk9+/MG5qM3k22nTzwBIh
	 SBGWsmCc7eHPWMotLhv21w01k1Snb3mSlVQDPXzeLrLrCekcgLvv8dhJGbP7M86uMzuEQ
	 /7nlogX/rppmx5vS29ZCLqli0dh6XjJZkluWad4FXjR7xAGKb9hTHMewFSpgicVDtNa0L
	 Gz49Q3aR1K1DdkvgyqqdUw5xRf2ZU0MjGlJDkan1BYCP9GpBv9QnW4lvZGRt1vLKvrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmRefPWH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2370A606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 18:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmRefPWH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D57C91F000D9;
	Sat, 26 Dec 2026 18:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798308979;
	bh=+Z2eiY2fkTWz5226TIecbJPWJQLcuyuKvBMY7Y5dq/Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gmRefPWHg5i1yqomhVm93v0R80lTdL6/AYKA8KaQ541Ng5oAv2h0d9e07fPACdzan
	 SBcUKi+K6eBFWwfy4EPVzzPDJfUiPhOlmYc6VuFZ0BhCDWDqUP6fugVruy3rf/qIR3
	 ob+j3NaHBPZeCL3NuE1pMMBLvaKnMWgfSzU3Q/61ZzEdHjOUN1S1I9meTeSzuOadq+
	 tJUTKCdjZ//f6U+DDGUnB7Zc8Ushu+EEaWxHUP94zxRQ+ZqXroKVaef1VRb3BA2FeB
	 LwtOWHpIXZsVWUqx/gSCR0fards8zqdoIQBFR8dwuRct12mcHsjHDD+MMj8vO9daCV
	 saLOYX8qQZMjQ==
Message-ID: <sashiko-outbox-289151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/a2xx: Guard GPUMMU invalidation with runtime PM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Kong" <0x200kb@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261227-lumia-04-a2xx-gpummu-pm-v1-1-8e2fd45178f5@gmail.com>
References: <20261227-lumia-04-a2xx-gpummu-pm-v1-1-8e2fd45178f5@gmail.com>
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
Date: Sat, 26 Dec 2026 18:16:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] drm/msm/a2xx: pm_runtime_get_if_in_use() skips TLB flush
  during autosuspend
- [Low] drm/msm/a2xx: redundant mark_last_busy and deprecated
  put_autosuspend
--

commit 56d712b1348642db12b911d3c7fd8f31442faca2
Author: Bin Kong <0x200kb@gmail.com>

drm/msm/a2xx: Guard GPUMMU invalidation with runtime PM

This commit wraps REG_A2XX_MH_MMU_INVALIDATE writes in a2xx_gpummu_map() and
a2xx_gpummu_unmap() with a runtime PM check so the driver does not access
unclocked GPU registers before hw_init or while runtime suspended.

> diff --git a/drivers/gpu/drm/msm/adreno/a2xx_gpummu.c b/drivers/gpu/drm/m=
sm/adreno/a2xx_gpummu.c
> index e2225c5ba6478..185af74a76837 100644
> --- a/drivers/gpu/drm/msm/adreno/a2xx_gpummu.c
> +++ b/drivers/gpu/drm/msm/adreno/a2xx_gpummu.c

[ ... ]

> @@ -28,6 +29,23 @@ static void a2xx_gpummu_detach(struct msm_mmu *mmu)
>  {
>  }
> =20
> +static void a2xx_gpummu_invalidate(struct a2xx_gpummu *gpummu)
> +{
> +	struct device *dev =3D &gpummu->gpu->pdev->dev;
> +
> +	/*
> +	 * Avoid touching GPU AHB registers before hw_init or while runtime
> +	 * suspended; a2xx_hw_init() invalidates the entire MMU on resume.
> +	 */
> +	if (pm_runtime_get_if_in_use(dev) > 0) {
> +		gpu_write(gpummu->gpu, REG_A2XX_MH_MMU_INVALIDATE,
> +			  A2XX_MH_MMU_INVALIDATE_INVALIDATE_ALL |
> +			  A2XX_MH_MMU_INVALIDATE_INVALIDATE_TC);

[Severity: Critical]
Can pm_runtime_get_if_in_use() skip TLB invalidation while the GPU is still
active in its autosuspend delay window?

After retire_submit() drops usage_count to 0 via pm_runtime_put_autosuspend=
(),
the GPU stays RPM_ACTIVE for the 66 ms autosuspend delay configured in
adreno_gpu_init().  During that window, pm_runtime_get_if_in_use() returns 0
because usage_count is 0.

If a GEM buffer is freed during that window (msm_gem_free_object() ->
put_iova_spaces() -> a2xx_gpummu_unmap(), then put_pages()), the flush is
skipped.  If a new submit arrives before autosuspend fires, a2xx_hw_init()
never runs, leaving stale TLB entries to freed pages (GPU DMA use-after-fre=
e).

Should this use pm_runtime_get_if_active() instead, which still skips the
write when not RPM_ACTIVE while flushing the TLB during the autosuspend
window?

> +		pm_runtime_mark_last_busy(dev);
> +		pm_runtime_put_autosuspend(dev);
> +	}
> +}

[Severity: Low]
Can both calls be replaced with pm_runtime_put(dev)?

pm_runtime_put_autosuspend() already calls pm_runtime_mark_last_busy(dev)
internally and is marked deprecated for new code in include/linux/pm_runtim=
e.h
in favor of pm_runtime_put().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lumia-04-a=
2xx-gpummu-pm-v1-1-8e2fd45178f5@gmail.com?part=3D1
