Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383161;
	b=RoTasQGzzJ/51IiievymZTxDe89o6n1PgbSCYtFTsCXwVvlM9q1IGXwEIWeKYi3QiHBa
	 uvPU7n5XszgjsAB+w8susLGwbXmKd4uIq2bSM6sVCkn9WTEYPVh6iFeV/8XG6yXbCXtBE
	 donF52xj40z66x61YUMRj9nndpyQ2iLlkIBdOCLUV9T5hud4i1Oq4WmrB1VmqQahTDXYt
	 L5G1QvLmPK9Th6WL+ebi9AHcXTL3BNiWDan0ONeyGSoyoX4opvPOlRJ1cR3DPeiYZQPJR
	 NN1GRrJyS/9GgyaG51TVgONZrRpFsyccUZyaNs09OmPfwI3SbxUoSHkf4FxSxQ7Jo9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383161;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kkvUGk0X6MsULZXMkbmASamE6yggwdfordHueTTTupM=;
	b=WZyOFCmaXubkY2TVBAj5jHI9T0l6TUnk4q+LRZoCKEkbDH3qpq2w0z2hc8GLEt7ZlT7V
	 j0NIkhHbfNsPXwgVc4iGx2QUUm084M0DRKxdcKkQOcXbRQC33HsHBgB0EvW4Qwu4un2sy
	 +bd8tnRAdTwh2fyqxQ94hm4rjJnEwoXnJCdkql9vQaxP3EEUYKvmldMdLAv6Qpz4MnyA+
	 rk3eOApBvtd3vk2b7XTp5JmvLhJhByjqDHb64YxQP/LxTv0xTUcCBLwsPTv1nt2y7fynF
	 YFaRd76RekOyX4gSxibUWff+9iw55ZQEYCd6llyMe1eLtgl1QIOffeYMzjKIjPb4txQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H5XWCV/s";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE50606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 14:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5XWCV/s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A5AD1F000D9;
	Sun, 27 Dec 2026 14:52:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798383161;
	bh=kkvUGk0X6MsULZXMkbmASamE6yggwdfordHueTTTupM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H5XWCV/s24l8qg/gk40HWdmdiYmc/n6u2duj/z3uXJvlvFv2fPJbRahENr/Z5Ea+x
	 isOWxaE8aqY3QuMz9s9/X99YJYe/u7fzHi6xxQ1f5FnKaoGUIn/+wJZ7NyGfVX+7ax
	 zcLIQZBExWS7IiHHg2GSRvjKwqEekuaZU8Cs2bXxWHMlts+/uhwUvEWCs/4H0dYJzN
	 WeTAWrQhC90ZVKmFSM6gb0JK3ZVWRDhQSJFfGx4atpQUDusRiYQxExHGc782Tr0thB
	 SsKUou7OR1dUW2beH6Btrg70OH/Ks/6tuChQBYm6iaf2Mn3athCwzn5o83xEz8ViiW
	 uZdfOcEf9HetQ==
Message-ID: <sashiko-outbox-289607@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] arch: export arch_dma_prep_coherent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261227-qcom-iommu-dma-for-ipa2-v1-1-43b3a124f7bd@mainlining.org>
References: <20261227-qcom-iommu-dma-for-ipa2-v1-0-43b3a124f7bd@mainlining.org>
 <20261227-qcom-iommu-dma-for-ipa2-v1-1-43b3a124f7bd@mainlining.org>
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
Date: Sun, 27 Dec 2026 14:52:40 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dma-mapping: exporting internal arch_dma_prep_coherent()
  violates DMA API
- [Medium] arch: missing EXPORT_SYMBOL_GPL(arch_dma_prep_coherent) on
  m68k, sh, xtensa
- [Low] arch: missing linux/export.h include in files exporting
  arch_dma_prep_coherent
--

commit edacc766ca3cb27a277cfcf6f39822a1a92dcb7f
Author: Nickolay Goppen <setotau@mainlining.org>

arch: export arch_dma_prep_coherent

This commit adds EXPORT_SYMBOL_GPL(arch_dma_prep_coherent) to eight
architecture DMA implementations under arch/*/mm/.

> ipa.ko calls arch_dma_prep_coherent() for non-coherent DMA pages,
> but the symbol was not exported, so modpost fails for modular
> drivers, so add an export for this symbol.

[Severity: Medium]
Should arch_dma_prep_coherent() be exported to loadable modules at all?

Neither drivers/net/ipa/ nor any other in-tree module calls
arch_dma_prep_coherent(); all current callers are built-in DMA core or
architecture code.  The function is declared in include/linux/dma-map-ops.h,
which is internal to DMA mapping implementations and not meant for drivers
that should use the public DMA API instead.

Exposing it to drivers is also unsafe across architectures: it compiles to a
silent no-op on non-coherent architectures that do not select
CONFIG_ARCH_HAS_DMA_PREP_COHERENT (such as 32-bit ARM), zeroes the buffer
with memset() on C-SKY, and only cleans without invalidating on arm64.

> diff --git a/arch/arc/mm/dma.c b/arch/arc/mm/dma.c
> index 9b9adb02b4c5a..c728b5b886439 100644
> --- a/arch/arc/mm/dma.c
> +++ b/arch/arc/mm/dma.c
> @@ -29,6 +29,7 @@ void arch_dma_prep_coherent(struct page *page, size_t s=
ize)
>  	 */
>  	dma_cache_wback_inv(page_to_phys(page), size);
>  }
> +EXPORT_SYMBOL_GPL(arch_dma_prep_coherent);
> =20
>  /*
>   * Cache operations depending on function and direction argument, inspir=
ed by

[Severity: Low]
None of the eight modified files directly include linux/export.h, relying on
transitive headers and triggering W=3D2 scripts/misc-check warnings across =
all
of them (seven newly introduced, plus an existing one in
arch/riscv/mm/dma-noncoherent.c).

[ ... ]

> diff --git a/arch/riscv/mm/dma-noncoherent.c b/arch/riscv/mm/dma-noncoher=
ent.c
> index a1ec2d71d1c92..d5d658e51611b 100644
> --- a/arch/riscv/mm/dma-noncoherent.c
> +++ b/arch/riscv/mm/dma-noncoherent.c
> @@ -127,6 +127,7 @@ void arch_dma_prep_coherent(struct page *page, size_t=
 size)
> =20
>  	ALT_CMO_OP(FLUSH, flush_addr, size, riscv_cbom_block_size);
>  }
> +EXPORT_SYMBOL_GPL(arch_dma_prep_coherent);
> =20
>  void arch_setup_dma_ops(struct device *dev, bool coherent)
>  {

[Severity: Medium]
If arch_dma_prep_coherent() is exported, won't modular builds still fail
modpost on m68k, sh, and xtensa?

Those three architectures also select CONFIG_ARCH_HAS_DMA_PREP_COHERENT and
define arch_dma_prep_coherent() under arch/*/kernel/
(arch/m68k/kernel/dma.c, arch/sh/kernel/dma-coherent.c, and
arch/xtensa/kernel/pci-dma.c).

Because those files are omitted, a modular caller such as ipa.ko built under
COMPILE_TEST on any of those architectures will fail with an undefined
symbol error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-qcom-iommu=
-dma-for-ipa2-v1-0-43b3a124f7bd@mainlining.org?part=3D1
