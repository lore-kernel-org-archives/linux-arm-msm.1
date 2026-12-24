Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107150;
	b=b2AxM9rLeG8iXsVvACbBx8ykL0x8IMDNpoX6GSZKkUXHao4PlWr2OVIsSXYTa62S+9j0
	 4eptWzkgjwyTFWMBXonsupzFqvg9rHQM5JAP0U81KuvXrv/FLXTIkz305KYgUdnbIibV0
	 qp4EvLWvY4vlZNUC/xmjUS7x5oonnzWRTpkJ/0f9jTVLdk9qxHXVn+FMPvXmIdqp27ioS
	 XR0xU+gQ6xkKmpyMDo66BX/LdIXspNhcgdtb2Eb0Be+Hqk7UWVb1qnZT/5BUYGuBfHMI4
	 aMoEG9S/jh3HI4Ejj8tCAwu29J4PhvzU8EYBSQAAKylnDApT2x/gdd6Nvrwb+VtydtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107150;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ITgegXVxGIF8UoEB02jlQjkeMbnqVWc9obAMRmHQruE=;
	b=yGrQqnLTkYiWSe53b6gy6JG99obM/b/cuUsF34n97lmhBdVr3s3N0qLIsjjyiJ0znsPp
	 PAROOThBohtHyVtZcb64LwWeKSKB+ZhbytT0caOWeVi5ZA0XXsb8jGkSOIJB9Mk6SXF3U
	 Wc9/V/qwY/rcbC2LgNwuOK52WpfBU/PeuzO4iVvRDM15yDnpq6K8SYz/4olx+Z9HGrMIk
	 AIH2Ehp2GijWE5qSc+THsWA6xewSnUl0cK7NPjDOvdF+oAhCFnytlkD7HC2j/nmoO+IMr
	 A3d9pEfqQ/lEI2r2W6KP84tZWr093bKPTkBSXP2pHfQYQqw7FXmMbnHF1HPp0igAKqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWH1aKa3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06918606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 10:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWH1aKa3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80AE11F000D9;
	Thu, 24 Dec 2026 10:12:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798107149;
	bh=ITgegXVxGIF8UoEB02jlQjkeMbnqVWc9obAMRmHQruE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BWH1aKa3WmYzyaI038R5v+phhaPGBj+XI6Be2wVQQZKT0gyEgDwu34LiXz+eGaEg4
	 /rm+bAcf59S74cioe8HWAUm4rp3ekDTdwHjrw5r3QBbjW8iUR4uB7mcKjcxXbBD4e5
	 4E6QcZzeZDmIou6rxrARGMFFEmc/6xFrjtwIN6Kh7fIuOMfEDxX+QaeJV+B9jRyKzF
	 idgLBrwPZJkUAqFTI9GMYzHmMSCS2QK8Q/QFAZJoac8qemOecF9At9PetHz0TzVlkm
	 17RQuEM0nwIGTG8oijhI4ApWxfNOgD7kI3dd3CwnVn3z2Tc+RmctMp6RMT1O6d1uQ6
	 10pasaLMto7PQ==
Message-ID: <sashiko-outbox-287178@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] iommu/qcom: program the context banks on every attach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yijie Yang" <yijie.yang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261224-qcom-iommu-reattach-v1-1-1b0459c6c65d@oss.qualcomm.com>
References: <20261224-qcom-iommu-reattach-v1-1-1b0459c6c65d@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 10:12:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iommu/qcom: re-attach error frees live pgtbl_ops via
  out_clear_iommu
- [Medium] iommu/qcom: re-attach races with concurrent map/unmap and TLB
  ops
--

commit 4e67ed87582172d33f4a2caf05bd80e94295ef1a
Author: Yijie Yang <yijie.yang@oss.qualcomm.com>

iommu/qcom: program the context banks on every attach

This commit updates qcom_iommu_init_domain() so that re-attaching a device
to an already initialized domain jumps to program_ctx to reprogram the
context banks instead of returning early.

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index 7ecbf659c6260..8e93e98241503 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> @@ -227,8 +227,19 @@ static int qcom_iommu_init_domain(struct iommu_domai=
n *domain,
>  	u32 reg;
> =20
>  	mutex_lock(&qcom_domain->init_mutex);
> -	if (qcom_domain->iommu)
> -		goto out_unlock;
> +	if (qcom_domain->iommu) {
> +		if (qcom_domain->iommu !=3D qcom_iommu ||
> +		    qcom_domain->fwspec !=3D fwspec)
> +			goto out_unlock;
> +
> +		/*
> +		 * The context banks may have been switched to another domain
> +		 * since this one was set up: program them again.
> +		 */
> +		pgtbl_ops =3D qcom_domain->pgtbl_ops;
> +		pgtbl_cfg =3D io_pgtable_ops_to_pgtable(pgtbl_ops)->cfg;
> +		goto program_ctx;
> +	}
> =20
>  	pgtbl_cfg =3D (struct io_pgtable_cfg) {
>  		.pgsize_bitmap	=3D domain->pgsize_bitmap,

[Severity: Medium]
Can an error in the program_ctx loop free the domain's live page tables on
re-attach?

If a qcom-iommu-ctx device is rebound via sysfs, its new ctx has secure_init
set to false.  If qcom_scm_restore_sec_cfg() then fails on re-attach,
out_clear_iommu frees the live pgtbl_ops and clears qcom_domain->iommu while
leaving qcom_domain->pgtbl_ops dangling:

drivers/iommu/arm/arm-smmu/qcom_iommu.c:qcom_iommu_init_domain() {
    ...
out_clear_iommu:
	free_io_pgtable_ops(pgtbl_ops);
	qcom_domain->iommu =3D NULL;
    ...
}

Subsequent qcom_iommu_unmap() calls then pass the !ops guard and hit a NULL
pointer dereference on qcom_domain->iommu->dev, while qcom_iommu_map() hits
a use-after-free on pgtbl_ops.  Factoring context bank programming into a
separate helper avoids freeing live page tables on re-attach errors.

> @@ -251,6 +262,7 @@ static int qcom_iommu_init_domain(struct iommu_domain=
 *domain,
>  	domain->geometry.aperture_end =3D (1ULL << pgtbl_cfg.ias) - 1;
>  	domain->geometry.force_aperture =3D true;
> =20
> +program_ctx:
>  	for (i =3D 0; i < fwspec->num_ids; i++) {
>  		struct qcom_iommu_ctx *ctx =3D to_ctx(qcom_domain, fwspec->ids[i]);
> =20

[Severity: Medium]
What serializes reprogramming the context banks here against concurrent
unmap or TLB maintenance on the same domain?

Because qcom_domain->pgtbl_ops is already published on re-attach, an
asynchronous unmap or TLB flush can access the same ctx registers without
holding init_mutex:

CPU0                              CPU1
qcom_iommu_init_domain()
  mutex_lock(&init_mutex)
  iommu_writel(ctx, SCTLR, 0)     qcom_iommu_unmap()
  iommu_writeq(ctx, TTBR0, ...)     spin_lock_irqsave(&pgtbl_lock)
                                    ops->unmap_pages(...)
                                      qcom_iommu_tlb_inv_range_nosync()
                                        iommu_writel(ctx, reg, addr)
                                        <-- concurrent ctx MMIO
  iommu_writel(ctx, SCTLR, reg)

In addition, falling through to qcom_domain->pgtbl_ops =3D pgtbl_ops perfor=
ms
a redundant plain store concurrent with unlocked plain loads of
qcom_domain->pgtbl_ops in qcom_iommu_map() and qcom_iommu_unmap(), creating
a data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qcom-iommu=
-reattach-v1-1-1b0459c6c65d@oss.qualcomm.com?part=3D1
