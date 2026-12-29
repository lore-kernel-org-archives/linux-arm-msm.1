Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577415;
	b=jlQkgBtS5Vt3WpEINMLddMZrN3hO5IjGC2Kauv1VwSHwt236V/4DpRXJTRMUCI4NDqO3
	 UjFNlqHbib+WmMfOEyGZIYMh8CHmNvx31S+8mFdr5TNx99JgqE2tj/DscXgmpL12seC/h
	 2b24WpT897bJgofJQ1T1POGfUVAMYwbiwSHkvqZ4SsRZIXyws2IBhR+F2CwJNVxWuPwaV
	 c9XEUUdFwmPYI+QwOtjm4MUcOpf2Pc3cY91X+kqVLKX+JhCh1Q3eRXUMGgp2yTvdjhgHY
	 ogZ1Z/toicZ4XrgTgb4K+OmjLJV0LAbUhckotYB3APK0eQKA/sAzw+0mx09DbO5oMSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577415;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5+StQswRLt7la3WBJi7nLZVQudn+K5tk57u2GuEijuQ=;
	b=RmBunwE16az9VLlrHISyH+I23pI7/yzw2rgDtt1ocIEDimfPJNbA/xnACRDV5mdaKvvK
	 pB18IHVbd2/o8IfPqG8aHfjcSJASRL+TukgV6mWxDFYv14CASbIlL595AprstWgqeq+mc
	 UCh2eFwoeSVhaivMQlZNuMVEZNuZuvxI2jkBqodNDMyDLwsBTd7MmPn3r3jKdMViCSldz
	 lqC+1koUuOySUa/EnJDRQ1jZklMM7wep40Hlrf0Ci/DiSf5AbxZwyHsSmomQwRbUhqh52
	 Q0g+k+RYoZn3+Q7Alli2jciNb7ky8q90RmjfRDxEFK52FPfeyUFqaS6YLS6/RVHNkew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3zBw9v+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2FA606A335
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 20:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3zBw9v+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69F551F000DD;
	Tue, 29 Dec 2026 20:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798577415;
	bh=5+StQswRLt7la3WBJi7nLZVQudn+K5tk57u2GuEijuQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N3zBw9v+RlNaGvCzlUfFcRNDJAyQAPpK5lv0aTwxQ9lLTvakt8IUt2UDbYUdTEdLj
	 0ZncNZZ/B2JVOzhkhVLqNKZrgF4/99qpQrNwaYIlF0oGLnUVOcriX07mnWwVH/jM4d
	 1diEvKUvv6ocXJw1+34ex0Fh0tOonNOiSVXF4nXyV/y6Aa7RzZbDjvH+GwacKTaxLQ
	 R5JG1MtXk/dsxmjhKi4d+Fa9wZKNkqqssFFixfHQ0CW2csOZMNLRKa8Duf5v5BAcz3
	 HveBQhghp2mlYmGkMjp8OBfBaXvYl0RtEbTEWUiI/BJTNasXFBf2SclUCx3uaZoyqk
	 Vxiaeu3z9Uuzw==
Message-ID: <sashiko-outbox-292082@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] iommu/qcom: Group devices that share context
 banks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261229-qcom-iommu-dma-for-ipa2-v3-2-69a0a96a7818@mainlining.org>
References: <20261229-qcom-iommu-dma-for-ipa2-v3-0-69a0a96a7818@mainlining.org>
 <20261229-qcom-iommu-dma-for-ipa2-v3-2-69a0a96a7818@mainlining.org>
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
Date: Tue, 29 Dec 2026 20:50:14 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] iommu/qcom: 32-bit unsigned long truncation in ctx_mask helpers
- [High] iommu/qcom: page tables freed before SCTLR disabled in
  domain_free()
- [High] iommu/qcom: IRQ-unsafe spin_lock() on ctx_lock deadlocks TLB
  helpers
- [High] iommu/qcom: unchecked pm_runtime_get_sync() causes unclocked
  MMIO
- [High] iommu/qcom: IOMMU-wide ctx_lock contention and IRQ-disabled
  TLBSTATUS poll
- [Medium] iommu/qcom: unfreed ctx_mask on init error causes heap OOB on
  reuse
- [Medium] iommu/qcom: 32-bit truncation and OOB in open-coded ctx_mask
  bitmap
- [Low] iommu/qcom: stale ctx_mask bit left on previous domain during
  switch
- [Low] iommu/qcom: undisclosed suppress_bind_attrs sysfs change on ctx
  driver
- [Low] iommu/qcom: mix of manual mutex_lock and guard() in
  qcom_iommu_init_domain()
- [Low] iommu/qcom: lockless non-atomic writes to iommu and pgtbl_ops on
  attach
--

commit fe1f02be384fef329e60e84d13bbd6650c519faf
Author: Nickolay Goppen <setotau@mainlining.org>

iommu/qcom: Group devices that share context banks

This commit adds per-context-bank IOMMU group tracking so devices sharing an
ASID are placed in the same group and domain, and tracks attached contexts
per domain with a ctx_mask bitmap serialized by new group_mutex and ctx_lock
locks.

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index 7ecbf659c6260..895a0e5efc477 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c

[ ... ]

> @@ -70,7 +80,11 @@ struct qcom_iommu_domain {
>  	struct mutex		 init_mutex; /* Protects iommu pointer */
>  	struct iommu_domain	 domain;
>  	struct qcom_iommu_dev	*iommu;
> -	struct iommu_fwspec	*fwspec;
> +	struct io_pgtable_cfg	 pgtbl_cfg;
> +	/* Bitmap (by asid) of contexts attached to this domain,
> +	 * guarded by iommu->ctx_lock; allocated lazily.
> +	 */
> +	unsigned long		*ctx_mask;
>  };

[Severity: Medium]
Does ctx_mask need to be lazily allocated with open-coded 64-bit bitmask
helpers?  Because qcom_iommu->max_asid is a u8, embedding
DECLARE_BITMAP(ctx_mask, U8_MAX + 1) directly in struct qcom_iommu_domain
and using __set_bit(), __clear_bit(), and for_each_set_bit() from
linux/bitmap.h avoids both the 32-bit truncation and the init-error
out-of-bounds sizing bug, while removing the lazy allocation and duplicated
scan loops.

> @@ -80,12 +94,21 @@ static struct qcom_iommu_domain *to_qcom_iommu_domain=
(struct iommu_domain *dom)
> =20
>  static const struct iommu_ops qcom_iommu_ops;
> =20
> -static struct qcom_iommu_ctx * to_ctx(struct qcom_iommu_domain *d, unsig=
ned asid)
> +static unsigned int ctx_mask_words(unsigned int max_asid)
>  {
> -	struct qcom_iommu_dev *qcom_iommu =3D d->iommu;
> -	if (!qcom_iommu)
> -		return NULL;
> -	return qcom_iommu->ctxs[asid];
> +	return max_asid / 64 + 1;
> +}
> +
> +static void ctx_mask_set(struct qcom_iommu_domain *d, unsigned int asid)
> +{
> +	if (d->ctx_mask)
> +		d->ctx_mask[asid / 64] |=3D 1ULL << (asid % 64);
> +}
> +
> +static void ctx_mask_clear(struct qcom_iommu_domain *d, unsigned int asi=
d)
> +{
> +	if (d->ctx_mask)
> +		d->ctx_mask[asid / 64] &=3D ~(1ULL << (asid % 64));
>  }

[Severity: High]
Can ctx_mask_set() silently drop ASIDs on 32-bit ARM kernels?

CONFIG_QCOM_IOMMU builds on 32-bit ARM (it selects ARM_DMA_USE_IOMMU), where
unsigned long is 32 bits wide.  ORing 1ULL << (asid % 64) into an unsigned
long discards bits 32..63, and the four scan loops using
w * 64 + __builtin_ctzll(mask) skip any context bank with (asid % 64) >=3D =
32.

Any affected context bank then misses all TLB invalidations and syncs on
unmap, leaving stale DMA translations active, and is skipped by
qcom_iommu_detach_domain_ctx() during qcom_iommu_domain_free().  Switching
to the standard kernel bitmap API fixes this.

> @@ -115,32 +138,59 @@ iommu_readq(struct qcom_iommu_ctx *ctx, unsigned re=
g)
>  static void qcom_iommu_tlb_sync(void *cookie)
>  {
>  	struct qcom_iommu_domain *qcom_domain =3D cookie;
> -	struct iommu_fwspec *fwspec =3D qcom_domain->fwspec;
> -	unsigned i;
> +	struct qcom_iommu_dev *qcom_iommu =3D qcom_domain->iommu;
> +	unsigned long flags;
> +	unsigned int w, asid;
> +	unsigned long mask;
> =20
> -	for (i =3D 0; i < fwspec->num_ids; i++) {
> -		struct qcom_iommu_ctx *ctx =3D to_ctx(qcom_domain, fwspec->ids[i]);
> -		unsigned int val, ret;
> +	if (!qcom_iommu || !qcom_domain->ctx_mask)
> +		return;
> =20
> -		iommu_writel(ctx, ARM_SMMU_CB_TLBSYNC, 0);
> +	spin_lock_irqsave(&qcom_iommu->ctx_lock, flags);
> +	for (w =3D 0; w < ctx_mask_words(qcom_iommu->max_asid); w++) {
> +		for (mask =3D qcom_domain->ctx_mask[w]; mask; mask &=3D mask - 1) {
> +			asid =3D w * 64 + __builtin_ctzll(mask);
> +			struct qcom_iommu_ctx *ctx =3D qcom_iommu->ctxs[asid];
> +			unsigned int val, ret;
> =20
> -		ret =3D readl_poll_timeout(ctx->base + ARM_SMMU_CB_TLBSTATUS, val,
> -					 (val & 0x1) =3D=3D 0, 0, 5000000);
> -		if (ret)
> -			dev_err(ctx->dev, "timeout waiting for TLB SYNC\n");
> +			if (!ctx || ctx->domain !=3D &qcom_domain->domain)
> +				continue;
> +
> +			iommu_writel(ctx, ARM_SMMU_CB_TLBSYNC, 0);
> +
> +			ret =3D readl_poll_timeout(ctx->base + ARM_SMMU_CB_TLBSTATUS, val,
> +					(val & 0x1) =3D=3D 0, 0, 5000000);
> +			if (ret)
> +				dev_err(ctx->dev, "timeout waiting for TLB SYNC\n");
> +		}
>  	}
> +	spin_unlock_irqrestore(&qcom_iommu->ctx_lock, flags);
>  }

[Severity: High]
Will taking an IOMMU-wide IRQ-disabling spinlock in the TLB helpers cause
severe contention and IRQ latency stalls across unrelated devices?

Because qcom_iommu_domain_alloc_paging() sets pgsize_bitmap to SZ_4K,
unmapping a buffer invokes qcom_iommu_tlb_inv_range_nosync() once per 4 KB
page, bouncing qcom_iommu->ctx_lock across all unrelated subsystems sharing
the IOMMU (such as camera, display, video, and IPA on msm8953 apps_iommu).
Worse, qcom_iommu_tlb_sync() now holds ctx_lock with local IRQs disabled
across the 5-second readl_poll_timeout() on ARM_SMMU_CB_TLBSTATUS for each
context bank, blocking both local interrupts and other CPUs on unrelated
domains.

Since context-bank membership only changes on cold attach, detach, release,
and remove paths, per-domain locking or RCU-protected context tracking would
avoid serializing hot-path TLB invalidations across the whole IOMMU and keep
TLBSTATUS polling out from under an IRQ-disabling spinlock.

[ ... ]

> @@ -226,49 +289,97 @@ static int qcom_iommu_init_domain(struct iommu_doma=
in *domain,
>  	int i, ret =3D 0;
>  	u32 reg;
> =20
> +	if (!fwspec)
> +		return -ENODEV;
> +
>  	mutex_lock(&qcom_domain->init_mutex);
> -	if (qcom_domain->iommu)
> +	guard(mutex)(&qcom_iommu->group_mutex);
> +	if (qcom_domain->iommu && qcom_domain->iommu !=3D qcom_iommu) {
> +		ret =3D -EINVAL;
>  		goto out_unlock;
> +	}

[Severity: Low]
Does mixing manual mutex_lock(&qcom_domain->init_mutex) with
guard(mutex)(&qcom_iommu->group_mutex) unlock the two mutexes out of LIFO
order?

Every exit path explicitly calls mutex_unlock(&qcom_domain->init_mutex)
while guard(mutex) keeps qcom_iommu->group_mutex held until return, and
mixing guard() with goto-based unwinding goes against the cleanup.h
conventions.  Using either guard(mutex) for both locks or explicit
mutex_lock()/mutex_unlock() in LIFO order would avoid this.

[ ... ]

> +	spin_lock(&qcom_iommu->ctx_lock);
> +	for (i =3D 0; i < fwspec->num_ids; i++) {
> +		struct qcom_iommu_ctx *ctx =3D qcom_iommu->ctxs[fwspec->ids[i]];

[Severity: High]
Can plain spin_lock(&qcom_iommu->ctx_lock) deadlock against softirq or
hardirq TLB invalidations on another domain sharing the same IOMMU?

qcom_iommu_tlb_sync(), qcom_iommu_tlb_inv_context(), and
qcom_iommu_tlb_inv_range_nosync() acquire ctx_lock with spin_lock_irqsave()
and are called from timer softirq context (fq_flush_timeout() ->
flush_iotlb_all()) and atomic DMA paths:

qcom_iommu_init_domain()
  spin_lock(&qcom_iommu->ctx_lock)
  <softirq>
    fq_flush_timeout()
      ...
        qcom_iommu_tlb_inv_context()
          spin_lock_irqsave(&qcom_iommu->ctx_lock, flags)  <-- spins forever

The same IRQ-unsafe spin_lock() is used in qcom_iommu_detach_domain_ctx(),
qcom_iommu_identity_attach(), qcom_iommu_release_device(), and
qcom_iommu_ctx_remove().  All five sites need spin_lock_irqsave() /
spin_unlock_irqrestore().

> +		if (ctx->domain =3D=3D domain)
> +			continue;
> =20
>  		/* Secured QSMMU-500/QSMMU-v2 contexts cannot be programmed */
>  		if (ctx->secured_ctx) {
>  			ctx->domain =3D domain;
> +			ctx_mask_set(qcom_domain, ctx->asid);
>  			continue;
>  		}
> =20
> +		/* Publish first: TLB helpers serialise on ctx_lock, and
> +		 * seeing this context before SCTLR is enabled is harmless.
> +		 */
> +		ctx->domain =3D domain;
> +		ctx_mask_set(qcom_domain, ctx->asid);
> +
>  		/* Disable context bank before programming */
>  		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);

[ ... ]

> @@ -307,16 +418,18 @@ static int qcom_iommu_init_domain(struct iommu_doma=
in *domain,
> =20
>  		ctx->domain =3D domain;
>  	}
> +	spin_unlock(&qcom_iommu->ctx_lock);

[Severity: Low]
When switching a context bank directly from an existing paging domain old to
domain, does this leave ctx->asid set in old's ctx_mask?

ctx->domain is overwritten without calling
ctx_mask_clear(to_qcom_iommu_domain(ctx->domain), ctx->asid), so every later
TLB invalidation and sync on old keeps iterating over the detached ASID.
Also, the second ctx->domain =3D domain at the end of the loop is redundant
with the assignment at the top under the same ctx_lock.

>  	/* Publish page table ops for map/unmap */
> +	qcom_domain->iommu =3D qcom_iommu;
>  	qcom_domain->pgtbl_ops =3D pgtbl_ops;

[Severity: Low]
Is this a data race when a second device attaches to an already-active
domain?

Because qcom_iommu_init_domain() no longer returns early when
qcom_domain->iommu is already set, attaching a second device to an active
shared group performs plain writes to qcom_domain->iommu and
qcom_domain->pgtbl_ops concurrently with lockless reads in qcom_iommu_map()
and qcom_iommu_unmap().  Assigning them only on first attach with
smp_store_release(&qcom_domain->pgtbl_ops, pgtbl_ops) (paired with
smp_load_acquire() in readers) also ensures iommu is visible before
pgtbl_ops on ARM/ARM64.

>  	mutex_unlock(&qcom_domain->init_mutex);
> =20
>  	return 0;
> -out_clear_iommu:
> -	free_io_pgtable_ops(pgtbl_ops);
> -	qcom_domain->iommu =3D NULL;
> +out_free_ops:
> +	if (!qcom_domain->iommu)
> +		free_io_pgtable_ops(pgtbl_ops);
>  out_unlock:
>  	mutex_unlock(&qcom_domain->init_mutex);
>  	return ret;

[Severity: Medium]
Can leaving qcom_domain->ctx_mask allocated on the out_free_ops error path
cause a slab out-of-bounds access if the domain is later attached to another
IOMMU?

If the first attach fails during context validation or
qcom_scm_restore_sec_cfg(), qcom_domain->iommu stays NULL while
qcom_domain->ctx_mask remains allocated for the first IOMMU's max_asid.
Attaching that still-unbound domain to a different qcom_iommu with a larger
max_asid skips reallocation because ctx_mask is non-NULL, causing
ctx_mask_set() and the TLB scan loops to access past the end of ctx_mask and
potentially index qcom_iommu->ctxs[] out of bounds.

Freeing and NULLing qcom_domain->ctx_mask under out_free_ops when
!qcom_domain->iommu avoids this.

[ ... ]

> @@ -354,10 +492,13 @@ static void qcom_iommu_domain_free(struct iommu_dom=
ain *domain)
>  		 * is on to avoid unclocked accesses in the TLB inv path:
>  		 */
>  		pm_runtime_get_sync(qcom_domain->iommu->dev);
> +		guard(mutex)(&qcom_domain->iommu->group_mutex);
>  		free_io_pgtable_ops(qcom_domain->pgtbl_ops);
> +		qcom_iommu_detach_domain_ctx(qcom_domain, domain);
>  		pm_runtime_put_sync(qcom_domain->iommu->dev);
>  	}

[Severity: High]
Does calling free_io_pgtable_ops() before qcom_iommu_detach_domain_ctx()
free the page tables while hardware walks are still enabled?

free_io_pgtable_ops() requires the driver to ensure the page table is no
longer accessible to the hardware walker before it frees the page-table
pages.  A context bank can still be attached here if device removal races
with a sibling device probing the same context bank:

CPU0                                   CPU1
__iommu_group_remove_device(dev1)
  mutex_lock(&group->mutex)
                                       qcom_iommu_device_group(dev2)
                                         ctx->group_users++ (1 -> 2)
                                         mutex_lock(&group->mutex) (blocks)
  iommu_deinit_device(dev1)
    qcom_iommu_release_device(dev1)
      --ctx->group_users (2 -> 1)
      (skips disabling SCTLR)
    iommu_domain_free(default_domain)
      qcom_iommu_domain_free()
        free_io_pgtable_ops()          <-- frees live page tables

Simply swapping the two calls is not enough either, because
qcom_iommu_detach_domain_ctx() clears ctx->domain, which would make the TLB
flush inside free_io_pgtable_ops() skip the context bank.  Teardown needs to
disable SCTLR, invalidate and sync the TLB, clear ctx->domain, and only then
call free_io_pgtable_ops().

[ ... ]

> +static void qcom_iommu_release_device(struct device *dev)
> +{
> +	struct qcom_iommu_dev *qcom_iommu =3D dev_iommu_priv_get(dev);
> +	struct iommu_fwspec *fwspec =3D dev_iommu_fwspec_get(dev);
> +	struct iommu_group *group =3D dev->iommu_group;
> +	unsigned int i;
> +
> +	if (!qcom_iommu || !fwspec || !group)
> +		return;
> +
> +	pm_runtime_get_sync(qcom_iommu->dev);
> +	guard(mutex)(&qcom_iommu->group_mutex);
> +	spin_lock(&qcom_iommu->ctx_lock);
> +	for (i =3D 0; i < fwspec->num_ids; i++) {
> +		struct qcom_iommu_ctx *ctx =3D qcom_iommu->ctxs[fwspec->ids[i]];
> +
> +		if (!ctx || ctx->group !=3D group)
> +			continue;
> +		if (WARN_ON(ctx->group_users =3D=3D 0))
> +			continue;
> +		if (--ctx->group_users =3D=3D 0) {
> +			ctx->group =3D NULL;
> +			if (ctx->domain) {
> +				if (!ctx->secured_ctx)
> +					iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
> +				ctx_mask_clear(to_qcom_iommu_domain(ctx->domain), ctx->asid);
> +				ctx->domain =3D NULL;
> +			}
> +		}
> +	}
> +	spin_unlock(&qcom_iommu->ctx_lock);
> +	pm_runtime_put_sync(qcom_iommu->dev);
> +}

[Severity: High]
Can ignoring the return value of pm_runtime_get_sync() here lead to an
unclocked MMIO write to ARM_SMMU_CB_SCTLR?

qcom_iommu_device_remove() calls pm_runtime_force_suspend() before
iommu_device_unregister():

drivers/iommu/arm/arm-smmu/qcom_iommu.c:qcom_iommu_device_remove() {
	pm_runtime_force_suspend(&pdev->dev);
	platform_set_drvdata(pdev, NULL);
	iommu_device_sysfs_remove(&qcom_iommu->iommu);
	iommu_device_unregister(&qcom_iommu->iommu);
}

When iommu_device_unregister() invokes qcom_iommu_release_device(), runtime
PM is already disabled and the IOMMU clocks are off, so
pm_runtime_get_sync() fails with -EACCES and the write to ARM_SMMU_CB_SCTLR
hits unclocked hardware.  The same unchecked pm_runtime_get_sync() is added
in qcom_iommu_ctx_remove().

iommu_device_unregister() should run before pm_runtime_force_suspend(), and
both qcom_iommu_release_device() and qcom_iommu_ctx_remove() should check
pm_runtime_resume_and_get() before touching hardware registers (while still
clearing software state on failure).

[ ... ]

> @@ -782,6 +1035,7 @@ static struct platform_driver qcom_iommu_ctx_driver =
=3D {
>  	.driver	=3D {
>  		.name		=3D "qcom-iommu-ctx",
>  		.of_match_table	=3D ctx_of_match,
> +		.suppress_bind_attrs	=3D true,
>  	},
>  	.probe	=3D qcom_iommu_ctx_probe,
>  	.remove =3D qcom_iommu_ctx_remove,

[Severity: Low]
This removes the bind and unbind sysfs attributes for qcom-iommu-ctx
devices, which is not mentioned in the commit message.  Should the commit
message document this sysfs change and its rationale?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-qcom-iommu=
-dma-for-ipa2-v3-0-69a0a96a7818@mainlining.org?part=3D2
