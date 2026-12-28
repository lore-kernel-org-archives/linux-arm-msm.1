Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798488373;
	b=XRupymG/j2z2l3nWlN52NEHy/iMrmI+UVkvsT7ofCqEbG1YPuhpsljel8/IHvXVVI9f1
	 ZixtNcVSNgwp9UeWL5+1mixMquK3iozOn/fvm2wjJMzj7rHeziCNbWaZnLOFS4lBJDAqa
	 DgEoE24A7saypFCwud/OvtQ/IhDCFZjNvlrhz5DkSb+pooj2Q1Mw4unKjmVZrUVP1vo61
	 YqzDnVF6MVT8p/CK77OZUR5I2l73qIB3jVmjus8WMIznrkxw0Guslliw2fPEsdjisSjwC
	 ibXw937C/pLxZ2WBuXPCuDDKQRdYvvxCPPLCfhA1/AXruDprFosWS0yqeWlvlUWTY2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sksZqM3NxbebZg3k6zufDFDHYWGEs6YjQGSBmZ/sHiA=;
	b=lFxqlHwAfvFdXTiya62tZ1OgfV/nyUJU+CBWdSo2DScRIwzb53i5OIf2TdkP+6qp0Tt1
	 12Wg6nJNOUuwhT8uZ9aFB1VtifBtw0OTXYBMreQ1m+W5I1p2ppl1k8RFNy2w2OqrsbRDl
	 4KVw+IhyYTWyJL/k7Qs3U8H2uqh+eG+tHvsI5veUjqCerFifAznBwd0TVlOo2PX4KXpy1
	 T6s8WbFxjcqpmAwted+RwYV4jrYcbIPhk6ewq6syVyfdQBw+OBQ3fvPdOm6Hg4GAiMMYO
	 zaTCtKbR2fbLmTajDtq+Z/ujn+HIQjitmURXPgY3Km2ZrOBzMRDasv+PcRtAY4HjkJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRKrZpG5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2279E606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 20:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRKrZpG5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B4711F000D9;
	Mon, 28 Dec 2026 20:06:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798488372;
	bh=sksZqM3NxbebZg3k6zufDFDHYWGEs6YjQGSBmZ/sHiA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CRKrZpG5NVr4Va1fL3pcNlM1IudfZ2zPkKD/lLfkEstCo4upJ9ZLQBG3GEtcUoCAu
	 EDqvS4t5wADvtNoMVXyh9K4NuJA6as53zb4HFVCIP6X1/zQyzZan543MA0VaOajblG
	 ydf2IFncQdTVG12Z9t45xbqnTIbV2BaFM/oFVwErQaocftpDn69hSqU9dLUbUvC63f
	 HBMqcd6kUVObLw5wW7Yjlf26jwDZZdiU7/eGwlLRGnbtEOX7Q9uD9sfeFkbaDCOZR9
	 tCIfAYYqzrHNfYmvs+kwJvevkYY39Nx7d8FOKiZnxpNq4nalsaCTlb2Ee7dzO8j3Fk
	 ELIFAhbBzBoFA==
Message-ID: <sashiko-outbox-290837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] iommu/qcom: Group devices that share context
 banks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261228-qcom-iommu-dma-for-ipa2-v2-2-863c61cce9a3@mainlining.org>
References: <20261228-qcom-iommu-dma-for-ipa2-v2-0-863c61cce9a3@mainlining.org>
 <20261228-qcom-iommu-dma-for-ipa2-v2-2-863c61cce9a3@mainlining.org>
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
Date: Mon, 28 Dec 2026 20:06:12 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] iommu/qcom: duplicate addr declaration in
  qcom_iommu_tlb_inv_range_nosync()
- [High] iommu/qcom: qcom_iommu_release_device() not wired into
  qcom_iommu_ops
- [High] iommu/qcom: lockless ctxs[] and ctx->domain scans in
  qcom_iommu_tlb_*()
- [Medium] iommu/qcom: qcom_iommu_release_device() leaves ctx->domain
  and SCTLR active
- [Medium] iommu/qcom: O(max_asid) scan per page under IRQ-off lock in
  tlb_*()
--

commit 6477428fca79bf3d7d45e456dc67c43316494f4a
Author: Nickolay Goppen <setotau@mainlining.org>

iommu/qcom: Group devices that share context banks

This commit adds per-context-bank group tracking in qcom_iommu_device_group=
()
so devices sharing an ASID are placed into the same IOMMU group and domain,
and updates domain initialization and TLB invalidation to handle multiple
devices per domain.

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index 7ecbf659c6260..63ac6e2a6bb12 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c

[ ... ]

> @@ -115,13 +123,19 @@ iommu_readq(struct qcom_iommu_ctx *ctx, unsigned re=
g)
>  static void qcom_iommu_tlb_sync(void *cookie)
>  {
>  	struct qcom_iommu_domain *qcom_domain =3D cookie;
> -	struct iommu_fwspec *fwspec =3D qcom_domain->fwspec;
> -	unsigned i;
> +	struct qcom_iommu_dev *qcom_iommu =3D qcom_domain->iommu;
> +	unsigned int i;
> =20
> -	for (i =3D 0; i < fwspec->num_ids; i++) {
> -		struct qcom_iommu_ctx *ctx =3D to_ctx(qcom_domain, fwspec->ids[i]);
> +	if (!qcom_iommu)
> +		return;
> +
> +	for (i =3D 0; i <=3D qcom_iommu->max_asid; i++) {
> +		struct qcom_iommu_ctx *ctx =3D to_ctx(qcom_domain, i);
>  		unsigned int val, ret;
> =20
> +		if (!ctx || ctx->domain !=3D &qcom_domain->domain)
> +			continue;

[Severity: High]
Can lockless scans of qcom_iommu->ctxs[] and ctx->domain in
qcom_iommu_tlb_sync(), qcom_iommu_tlb_inv_context(), and
qcom_iommu_tlb_inv_range_nosync() race with writers that only hold
group_mutex?

qcom_iommu_unmap() calls ops->unmap_pages() under spin_lock_irqsave() on
pgtbl_lock, so the TLB helpers cannot take group_mutex.  Because
qcom_iommu_init_domain() enables translation in ARM_SMMU_CB_SCTLR before
storing ctx->domain without pgtbl_lock or barriers, a concurrent unmap can
miss invalidating the newly attached context bank:

CPU0                              CPU1
qcom_iommu_init_domain()          qcom_iommu_unmap()
  lock(&group_mutex)                spin_lock_irqsave(&pgtbl_lock)
  iommu_writel(ctx, SCTLR, reg)     ops->unmap_pages()
                                      clear PTE
                                      qcom_iommu_tlb_inv_range_nosync()
                                        ctx->domain !=3D domain  <-- skipped
                                    spin_unlock_irqrestore(&pgtbl_lock)
  ctx->domain =3D domain              free physical page

The device can then continue DMA through a stale TLB entry to a freed page.
The same lack of synchronization allows TLB MMIO to race with
qcom_iommu_identity_attach() disabling the context bank, or to dereference
a ctx freed by qcom_iommu_ctx_remove().

[ ... ]

> @@ -149,17 +170,24 @@ static void qcom_iommu_tlb_inv_range_nosync(unsigne=
d long iova, size_t size,
>  					    size_t granule, bool leaf, void *cookie)
>  {
>  	struct qcom_iommu_domain *qcom_domain =3D cookie;
> -	struct iommu_fwspec *fwspec =3D qcom_domain->fwspec;
> -	unsigned i, reg;
> +	struct qcom_iommu_dev *qcom_iommu =3D qcom_domain->iommu;
> +	unsigned int i, reg;
> +
> +	if (!qcom_iommu)
> +		return;
> =20
>  	reg =3D leaf ? ARM_SMMU_CB_S1_TLBIVAL : ARM_SMMU_CB_S1_TLBIVA;
> =20
> -	for (i =3D 0; i < fwspec->num_ids; i++) {
> -		struct qcom_iommu_ctx *ctx =3D to_ctx(qcom_domain, fwspec->ids[i]);
> +	for (i =3D 0; i <=3D qcom_iommu->max_asid; i++) {
> +		struct qcom_iommu_ctx *ctx =3D to_ctx(qcom_domain, i);
> +		unsigned long addr =3D iova;
>  		size_t s =3D size;
>  		unsigned long addr;

[Severity: High]
Is addr declared twice in the same loop block here?  Leaving the existing
unsigned long addr; declaration in place causes a compilation error.

> +
> +		if (!ctx || ctx->domain !=3D &qcom_domain->domain)
> +			continue;

[Severity: Medium]
Can scanning 0..qcom_iommu->max_asid on every page unmap regress unmap
latency?

On non-queued unmaps, qcom_iommu_unmap() holds pgtbl_lock with IRQs
disabled while __arm_lpae_unmap() invokes qcom_iommu_tlb_inv_range_nosync()
once per 4KB page.  On SoCs with sparse high ASIDs (such as msm8953, where
max_asid is at least 24), this turns an O(attached_ctxs) loop into an
O(max_asid) scan of mostly NULL slots and unrelated sibling contexts on
every page.  Tracking attached context banks in a per-domain list or bitmask
would keep TLB invalidation O(attached_ctxs).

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
> +	guard(mutex)(&qcom_iommu->group_mutex);
> +	for (i =3D 0; i < fwspec->num_ids; i++) {
> +		struct qcom_iommu_ctx *ctx =3D qcom_iommu->ctxs[fwspec->ids[i]];
> +
> +		if (!ctx || ctx->group !=3D group)
> +			continue;
> +		if (WARN_ON(ctx->group_users =3D=3D 0))
> +			continue;
> +		if (--ctx->group_users =3D=3D 0)
> +			ctx->group =3D NULL;
> +	}
> +}

[Severity: Medium]
Does clearing ctx->group here without disabling ARM_SMMU_CB_SCTLR or
clearing ctx->domain break later probes of devices using this context bank?

If device D1 claims ASIDs {1, 2} and device D2 claims ASID {1}, both share
one group and domain.  Releasing D1 while D2 remains in the group leaves
group->devices non-empty, and qcom_iommu_ops has no .release_domain, so
neither qcom_iommu_identity_attach() nor qcom_iommu_domain_free() runs.
ctx[2] then gets ctx->group =3D NULL while ctx->domain still points to the
surviving group's domain and translation stays enabled; when another device
claiming ASID 2 later probes into a new group, qcom_iommu_init_domain()
rejects it with -EINVAL.

> +
>  static const struct iommu_ops qcom_iommu_ops =3D {
>  	.identity_domain =3D &qcom_iommu_identity_domain,
>  	.capable	=3D qcom_iommu_capable,
>  	.domain_alloc_paging =3D qcom_iommu_domain_alloc_paging,
>  	.probe_device	=3D qcom_iommu_probe_device,
>  	.def_domain_type =3D qcom_iommu_def_domain_type,
> -	.device_group	=3D generic_device_group,
> +	.device_group	=3D qcom_iommu_device_group,
>  	.of_xlate	=3D qcom_iommu_of_xlate,

[Severity: High]
Should .release_device =3D qcom_iommu_release_device be wired into
qcom_iommu_ops?

Without it, qcom_iommu_release_device() triggers an unused-function warning
and iommu_deinit_device() never calls it.  When the last device using a
context bank is released (or fails probing after device_group()), the
iommu_group is freed while ctx->group still points to it, so the next probe
claiming that ASID hits a use-after-free in iommu_group_ref_get().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qcom-iommu=
-dma-for-ipa2-v2-0-863c61cce9a3@mainlining.org?part=3D2
