Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958418;
	b=5Za3j4HErfjqLhFXPAQg0jfuE0YAGOW+I8YdAF/88uyr0EmT9aCQwDxDRh8ZrSH1nPMt
	 JZ92c4Nb8KJuW/kRfthnRr6b6mvrGDKlOOerc2IBLUCHHuCBhLC5ZgVGaDH6PMGtGjR4S
	 LjT+TGqnMAYPlZJZfIQuA9jR5OirgGgb6zk7AsNEQRhakc2jA3pjqnLpReW4aARSQ4ac2
	 a3LNgRuA/JDG3Yv62FJJ4PVmeZ6LbvrexN4mBJG8FQ8TzAaAd9K0hNyWJv6DBm9sKqkDp
	 Iera2ju7PXdyEXe3rRW+lo80IASXmkAwHifI47Nl4z1QwVjdYuTyCyWw101fUFRyw0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958418;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6rABdRwsUAe2REZp2BRTYLauu52LG0SAWmvmHL6oMUE=;
	b=Wd4mDJdHk3q9e4f23fgbGqQ8YhhMVZANMTLIdpfIxfSdGsJLOw3p/3Pm7rCSAYgaBW/4
	 976IX8AcKdE3Tl+jDIiyno1C72Z8c7e2RcwG5OMFHvbyT16+VnFChFSlM6lLNdQaamzvz
	 4w1jpzXfV1OoyDePLLiZeu2tPlre7/dVfmpWt3NOgugYG4T3j+nnVShNY44ZqVrS0cSlA
	 EnD8mBpFr16HYX3BeNuBCB3bV4DVaom+G+GSOcI7YILj6Ye4HPkkMLe9moAJ/PRDruz0I
	 KRxF3Ino+iozZicAu9PuljZ91Ho4q5Q/tTkpqQNYfjQ5aGLmX1DrIZH4LavMOXCknzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ml96+IaU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D073606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ml96+IaU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6194B1F000D9;
	Tue, 22 Dec 2026 16:53:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958418;
	bh=6rABdRwsUAe2REZp2BRTYLauu52LG0SAWmvmHL6oMUE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ml96+IaUKmoatUOtQeJXsFlnyXyR+oXrsKJPDJ1Hsk/ceVLkNf2HcBZJBspIVMesP
	 B3+yxGy/4FiKZFBz4fQdZFfisPlxeiaMFhpLSl1tVVF2YObt26Q/3TObgtiLiRzQOi
	 EDhGM+xHKhCGq0DajFo2H5wC7voGenLVNAOysm+h4sU6co9KaEU2CDqzRYTtC/EZ0h
	 AEWKTl+qc7kpMCO3++O/IZrygvx6JTP8eMFzDqeUr6xGXyfdNzw5uNsh/dIX6omj5S
	 yW7hPH7U21VZe6BlcAqYvcCAri2Q8t0PqFp5CUW33yOvcPu3nwVprlkZEiAcU/3hKx
	 fcLZ4K38pxs7g==
Message-ID: <sashiko-outbox-284644@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC] tee: qcomtee: Allow shared memory above
 MAX_PAGE_ORDER
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrei-Lucian Bogza" <andreilucianbogza@gmail.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261222-fix-qcomtee-contig-v1-1-9714b986324d@gmail.com>
References: <20261222-fix-qcomtee-contig-v1-1-9714b986324d@gmail.com>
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
Date: Tue, 22 Dec 2026 16:53:38 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] tee: qcomtee: unbounded alloc_contig_pages() in
  qcomtee_shm_alloc_contig()
- [High] tee: qcomtee: missing KASAN page tag reset in
  qcomtee_shm_alloc_contig()
- [Medium] tee: qcomtee: missing size validation before get_order() in
  pool_op_alloc()
--

commit 4ec83ed7badc1caa1f6f60b6f9cca110595523e7
Author: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>

tee: qcomtee: Allow shared memory above MAX_PAGE_ORDER

This commit routes qcomtee shared memory allocations larger than
MAX_PAGE_ORDER to alloc_contig_pages() when CONFIG_CONTIG_ALLOC is enabled,
so that trusted application images larger than 4 MiB can be allocated in a
single physically contiguous buffer.

> diff --git a/drivers/tee/qcomtee/shm.c b/drivers/tee/qcomtee/shm.c
> index b67909ef3f467..e0ba6e084da63 100644
> --- a/drivers/tee/qcomtee/shm.c
> +++ b/drivers/tee/qcomtee/shm.c
> @@ -114,15 +114,72 @@ static int qcomtee_shm_unregister(struct tee_contex=
t *ctx, struct tee_shm *shm)
>  	return 0;
>  }
> =20
> +/*
> + * QTEE takes a memory object as one physically contiguous range. A buff=
er
> + * above MAX_PAGE_ORDER, e.g. a trusted application image passed to an a=
pp
> + * loader, cannot come from the page allocator, so take it from the
> + * contiguous memory allocator.
> + */
> +#ifdef CONFIG_CONTIG_ALLOC
> +static int qcomtee_shm_alloc_contig(struct tee_shm *shm, size_t size)
> +{
> +	unsigned long nr_pages =3D PFN_UP(size);
> +	struct page *page;
> +	int ret;
> +
> +	page =3D alloc_contig_pages(nr_pages, GFP_KERNEL | __GFP_NOWARN,
> +				  numa_node_id(), NULL);
> +	if (!page)
> +		return -ENOMEM;

[Severity: High]
Can a non-privileged TEE client use this to pin unbounded, unaccounted RAM
and trigger system-wide compaction storms?

qcomtee_desc does not set TEE_DESC_PRIVILEGED, and tee_ioctl_shm_alloc()
forwards userspace data.size with no capability check or size cap.  Since
__alloc_contig_verify_gfp_mask() rejects __GFP_ACCOUNT, one ioctl can pin
gigabytes of non-reclaimable RAM outside memcg limits.

In alloc_contig_frozen_pages_noprof(), scanning holds zone->lock with IRQs
disabled, and each candidate window runs lru_cache_disable() (broadcasting
synchronize_rcu_expedited() IPIs) and MIGRATE_SYNC compaction.  It also
ignores -EINTR after SIGKILL, continuing across all remaining zones.

General ZONE_NORMAL also lacks isolation from unmovable pages, and
ALIGN(..., nr_pages) assumes a power-of-two size, making runtime
allocations like a 15 MiB TA prone to -ENOMEM under fragmentation.  A
bounded CMA region or dma-heap would avoid both issues.

Note also that the comment above calls alloc_contig_pages() the contiguous
memory allocator (CMA), whereas CONFIG_CONTIG_ALLOC allocates from general
zones rather than a reserved CMA area.

> +
> +	shm->kaddr =3D page_address(page);
> +	shm->paddr =3D page_to_phys(page);
> +	shm->size =3D nr_pages * PAGE_SIZE;
> +	memset(shm->kaddr, 0, shm->size);

[Severity: High]
Will memset(shm->kaddr, 0, shm->size) trigger a KASAN or arm64 MTE tag check
fault when crossing past the first buddy block?

Because get_order(size) > MAX_PAGE_ORDER spans multiple buddy blocks,
split_free_frozen_pages() runs post_alloc_hook() on each block separately.
Under CONFIG_KASAN_HW_TAGS or CONFIG_KASAN_SW_TAGS, each block gets a
different random tag, while page_address(page) only embeds the first.

As soon as memset() or a later tee_shm_get_va() access reaches the second
block, the pointer tag mismatches the page tag and faults.  Resetting the
per-page tags with page_kasan_tag_reset(page + i) across all nr_pages before
calling page_address(page), as cma_alloc() does, avoids the mismatch.

[ ... ]

>  static int pool_op_alloc(struct tee_shm_pool *pool, struct tee_shm *shm,
>  			 size_t size, size_t align)
>  {
> +	if (get_order(size) > MAX_PAGE_ORDER)
> +		return qcomtee_shm_alloc_contig(shm, size);
> +
>  	return tee_dyn_shm_alloc_helper(shm, size, align, qcomtee_shm_register);
>  }

[Severity: Medium]
Does checking get_order(size) before validating size change the UAPI error
code for size =3D=3D 0 and wrapping sizes from -EINVAL to -ENOMEM?

Previously, tee_dyn_shm_alloc_helper() rejected !nr_pages with -EINVAL.
Now get_order(0) underflows above MAX_PAGE_ORDER and routes size =3D=3D 0 (=
and
sizes above SIZE_MAX - PAGE_SIZE + 1) to qcomtee_shm_alloc_contig(), where
PFN_UP(size) is 0 and alloc_contig_pages(0, ...) returns -ENOMEM.

Validating that PFN_UP(size) is non-zero and returning -EINVAL before
calling get_order(size) would preserve the existing UAPI contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-fix-qcomte=
e-contig-v1-1-9714b986324d@gmail.com?part=3D1
