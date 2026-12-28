Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452774;
	b=VU+XqKXt5jVKh5iopvCHMNVUdMc9FpOGCfQxXHhDkZAZiArIZA8LDIYlR6CTOZSii+jV
	 7ykwR65cY//IICLb1a0WPMoKsqLD/yKzKfO6WElO+xwivO0nASZlakKtj8wU0Yuk4VifR
	 etkbUUolQo3/k/7+uj0B7XVZJ83OH7Ii/e5J2qd8vyPhx712XeeESEKsvibkfjCw4q/h+
	 L6um1HKYsLBDL7OW66FMtl9BhfHWHmTGCCa9TlDgPixNXbCI9R7h1GQ4DwRmhsMoObMAj
	 5fmj0qD8vQe52Y1rAlDTYoG7E3yys1psMvAn+HUhZhrw2dsrEiotaTIymdYv4zqGAJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452774;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H8qIfD1lYaNNf/E3a2GSyowV8nw8mCI8nhaanf1x1Qw=;
	b=Fd3EqwsnlLGOmXMX4JD430vIXU4l/DBqUIlJu+Js3xg/SmY0XxGOnsdVPfCJwYVtP/fg
	 0wODdbUyFQAcCEMfQSsU2RgXKqz+9TTrMmzV7ZagH7PjBb1RbJaZm6bGXo7sXGePNYykJ
	 FJHdnb6BEqUNRcckPcAwgF5pdKPVYA1zIrcQdLMDPqFqdB4OY616zCK5Igd8MsivTYn1d
	 trbbprZkP0eOpN+cKXX57a3EwRhaWoG4PAnlBeZ7a9rwSj2HxDw52sJbOH1TYzBJul5CM
	 lLt3wdIAHO0g4p0wjj5AmDsCXk4vTurHiaux/AkRJbiHD9QbiRn9+B2ILAEFzcaA5yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2lkgIbe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D58606A689
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 10:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2lkgIbe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69CB11F000DE;
	Mon, 28 Dec 2026 10:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798452774;
	bh=H8qIfD1lYaNNf/E3a2GSyowV8nw8mCI8nhaanf1x1Qw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A2lkgIbelqBr4EeWnhWnNpMIUZm9DDb7bX9sESCan9BT8k9UADamdwcxI4RtjqGhT
	 ooIH405yUXQgrUm9HQT23DZsCxmGGgVLFuslxUHfX8x+80RvuuFzsZYmlKU4gNDa3g
	 4Sylk1qhleagJuWPxDPZ/bXTCG3/espu5s1YprENUYJfNbMLmmIOrBB+lWOLmEDaUj
	 qaCCHchecv+N1pRXBbDRHCEKQkyw4TUYPoBMonI7tQvlr/DEWOho/AENZ4TUve9cxM
	 ZBPhw7/mG84qFy/PvYrtEDimFfCInWE5uH40v7SBW8nfGjUXNk2EW5Kx21FCzuIzqJ
	 tTzpwNjL8cK0A==
Message-ID: <sashiko-outbox-290208@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] iommu/qcom: program the context banks on every
 attach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yijie Yang" <yijie.yang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261228-qcom-iommu-reattach-v2-1-4bd39b1de94d@oss.qualcomm.com>
References: <20261228-qcom-iommu-reattach-v2-1-4bd39b1de94d@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 10:12:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] iommu/qcom: domain-wide TLB invalidation inside per-CB loop
- [Medium] iommu/qcom: missing write barrier before enabling
  ARM_SMMU_CB_SCTLR
- [Medium] iommu/qcom: DMA bypass window widened by TLB sync in
  qcom_iommu_init_domain()
--

commit b528fcadb1051c3411603d6b183fee4b8c6dca2a
Author: Yijie Yang <yijie.yang@oss.qualcomm.com>

iommu/qcom: program the context banks on every attach

This commit changes qcom_iommu_init_domain() to reprogram the context
banks, invalidate the TLB, and update ctx->domain on every attach to an
already initialized domain, while keeping page table allocation on the
first attach only.

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index 7ecbf659c6260..e194bca6c6576 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c

[ ... ]

> @@ -251,6 +259,7 @@ static int qcom_iommu_init_domain(struct iommu_domain=
 *domain,
>  	domain->geometry.aperture_end =3D (1ULL << pgtbl_cfg.ias) - 1;
>  	domain->geometry.force_aperture =3D true;
> =20
> +program_ctx:
>  	for (i =3D 0; i < fwspec->num_ids; i++) {
>  		struct qcom_iommu_ctx *ctx =3D to_ctx(qcom_domain, fwspec->ids[i]);

[ ... ]

> @@ -303,20 +312,27 @@ static int qcom_iommu_init_domain(struct iommu_doma=
in *domain,
>  		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
>  			reg |=3D ARM_SMMU_SCTLR_E;
> =20
> -		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
> +		/* The previous domain used the same ASIDs */
> +		qcom_iommu_tlb_inv_context(qcom_domain);

[Severity: High]
Can calling qcom_iommu_tlb_inv_context() inside the per-context-bank loop
access later context banks before their secure configuration is restored?

qcom_iommu_tlb_inv_context() loops over all fwspec->num_ids banks and
polls ARM_SMMU_CB_TLBSTATUS for up to 5 seconds each.  On a multi-bank
device such as the msm8916 GPU, iteration 0 accesses the second bank
before qcom_scm_restore_sec_cfg() runs, risking an abort or timeout.

This also bypasses the ctx->secured_ctx check on mixed devices, flushes
later banks while the previous domain is still enabled on them, and scales
as O(N^2) in invalidations and sync polls.  Invalidating and syncing only
the current ctx inside the loop would avoid these issues.

[Severity: Medium]
Does running qcom_iommu_tlb_inv_context() before re-enabling
ARM_SMMU_CB_SCTLR widen a DMA bypass window during domain replacement?

Earlier in the loop, clearing ARM_SMMU_CB_SCTLR drops ARM_SMMU_SCTLR_M and
puts the bank into 1:1 bypass mode.  Running the loop on re-attach while
waiting on qcom_iommu_tlb_sync() widens this window during live switches
like iommu_replace_group_handle(), letting DMA access arbitrary memory.

> =20
> +		/* A fault can be raised as soon as translation is on */
>  		ctx->domain =3D domain;
> +
> +		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);

[Severity: Medium]
Can qcom_iommu_fault() still observe a NULL or stale ctx->domain despite
reordering these lines?

iommu_writel() wraps writel_relaxed(), which has neither a compiler
barrier nor a hardware write barrier on ARM/ARM64.  The MMIO write
enabling ARM_SMMU_CB_SCTLR can become visible to the hardware before the
store to ctx->domain is visible to another CPU handling a fault:

CPU0                              CPU1
qcom_iommu_init_domain()
  /* reordered ahead of store */
  writel_relaxed(reg, CB_SCTLR)
                                  qcom_iommu_fault()
                                    readl_relaxed(CB_FSR)
                                    report_iommu_fault(ctx->domain, ...)
                                      domain->cookie_type <-- NULL deref
  ctx->domain =3D domain;

qcom_iommu_fault() reads ARM_SMMU_CB_FSR via readl_relaxed() and passes
ctx->domain without READ_ONCE() or a NULL check, so an immediate fault can
hit a NULL pointer dereference or use-after-free.  Using WRITE_ONCE() with
wmb() (or writel()) here and readl() with READ_ONCE() there orders this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qcom-iommu=
-reattach-v2-1-4bd39b1de94d@oss.qualcomm.com?part=3D1
