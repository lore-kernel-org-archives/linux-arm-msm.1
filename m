Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984567;
	b=2gncs15Klpr7Z36fz0lDnhZ4N8SUdDLlJfndKvbP91kJJ6/3KtThB7VZsAZ6s/pN3kmx
	 MapculQQqVv01vKKDmPcDg4BmUonw0L2FkpoLpGBtsPNe5WVsXoBXnn+mEiGGlK5ddsWV
	 mC+3SPwYzb2T+pcUtU3XdfvmeOzK9eP9gQLlvzcjFmfexgZ3srA8O8ozlh4Q6J+G9dq4+
	 uEPVMWjhm5JpC3dLL76dRTmaLKdLhDHGsNQ1MGojaXqnvmIK3YQfXvUXVVsbkRVhKm4bI
	 Y71f8MMt3IzT/K4AB4VqoDzg9LcpuPKoOwoOJODqZIkz7wlL24nOAnKnqFGCSVBpDgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984567;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nfBaa+zoQk0c6kRrBAXGep1cDuGxUiLPaE4uAmdKXlc=;
	b=cLonidftYeu8xjCVoEa7pSU5lYhjVvkU97kFzL2BgvIUM6bvpTgU1zQF/Y7ciby56PMS
	 37EIGdh8pq1hV1aGgzAdeY2Lu0uJ91QtzkCzHGdwZPSIwYGbCFWm63Rj6WDzYhOMnJOHq
	 N+5dExNdTT9fypgaDuq4nGCvajGSmM0VyOYgMxxPbnJgjsMPJDVv/U+oaUwX0P3yMZdcE
	 sfw64VSOUoCUBEs7ZTal5l3S/Of3h3QgnuoookZT+nmjkR8n8HhpS4dNricMR5jA5SObp
	 PJCsm6ICFhVPjuhujU48j6wWh8usy5oEUtQBi1WYONCQgWl9GpIth9OA7D4yAPYmt5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2IJNKRf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A144606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2IJNKRf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086681F000D9;
	Wed, 23 Dec 2026 00:09:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797984567;
	bh=nfBaa+zoQk0c6kRrBAXGep1cDuGxUiLPaE4uAmdKXlc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=k2IJNKRfjPgp6oG831Vc4Bh7oi/Z9yBKNYFbjN98CPIiZlNvhmCIAXObHSs1vNTPA
	 LDRrJDP/M26yQC7GBcBh+qZ9wlEpLl+DYw2pVKqXR2AdJ+n3UQveQ7g9g/1a+XY+St
	 RUY48/OIKKPubio/8flutiTIio/KX6R86aBZBaVDwIgGbnnznyuKVCqYBCkRq065Qg
	 uNagzM6f0SHsH8QiKAZUzPCdvDF6dh5w2k/lgXd7QlnTgYIfsMlH/ZlZmUvuWLLdn2
	 qhYl3sIi35KXmcIhEb6ufXTt4iSLCCSFYls/oz37NGzlsKIrei/uYN9o6nkdHCQOCq
	 C2n/ZXS3OUG4A==
Message-ID: <sashiko-outbox-285164@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] misc: fastrpc: release unused remote heap on
 shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jialin Yang" <zeshimengxin71453@gmail.com>, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222-fastrpc-reusable-cma-v4-2-061ab02e6c56@gmail.com>
References: <20261222-fastrpc-reusable-cma-v4-0-061ab02e6c56@gmail.com>
 <20261222-fastrpc-reusable-cma-v4-2-061ab02e6c56@gmail.com>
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
Date: Wed, 23 Dec 2026 00:09:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] misc: fastrpc: CMA alignment failure in
  fastrpc_init_reserved_mem() when CONFIG_CMA_ALIGNMENT exceeds DT
  alignment
--

commit 4608a4a77b75ecf3b59e8094d37284720b5e7ddd
Author: Jialin Yang <zeshimengxin71453@gmail.com>

misc: fastrpc: release unused remote heap on shutdown

This commit adds a driver shutdown callback to release the unused Audio
PD reserved-memory region back to the HLOS and free its coherent CMA
allocation on reboot or power-off, guarded by a monotonic
remote_heap_sent flag.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index fa63c68cc3e58..3858cd7dea393 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -2926,13 +2932,13 @@ static int fastrpc_rpmsg_probe(struct rpmsg_devic=
e *rpdev)
>  	spin_unlock_irqrestore(&data->lock, flags);
> =20
>  	of_platform_depopulate(rdev);
> -	fastrpc_release_reserved_mem(data, rdev);
> +	fastrpc_release_reserved_mem(data, rdev, false);
>  	rdev->dma_mask =3D NULL;
>  	fastrpc_channel_ctx_put(data);
>  	return err;
> =20
>  err_free_data:
> -	fastrpc_release_reserved_mem(data, rdev);
> +	fastrpc_release_reserved_mem(data, rdev, false);
>  	rdev->dma_mask =3D NULL;
>  	dev_set_drvdata(&rpdev->dev, NULL);
>  	kfree(data);

[Severity: Low]
Can the full-region dma_alloc_coherent() in fastrpc_init_reserved_mem()
(from commit "misc: fastrpc: allocate reusable CMA heap before SCM
assign") fail with -ENOMEM when CONFIG_CMA_ALIGNMENT exceeds the DT
reserved-memory alignment?

In arch/arm64/boot/dts/qcom/sdm630.dtsi, adsp_mem is a reusable 8 MiB
pool with 4 MiB alignment, so memblock can place it on a 4 MiB boundary
that is not 8 MiB aligned.  dma_alloc_coherent() reaches
cma_alloc_aligned(), which aligns to min(get_order(size),
CONFIG_CMA_ALIGNMENT); with CONFIG_CMA_ALIGNMENT set to 11 or 12, an
8 MiB request requires 8 MiB alignment and cma_range_alloc() returns
NULL.

__dma_direct_alloc_pages() then falls back to alloc_pages_exact_nid(),
which either fails or returns memory outside res.start, tripping the
dma_addr !=3D res.start check and failing ADSP fastrpc_rpmsg_probe() with
-ENOMEM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-fastrpc-re=
usable-cma-v4-0-061ab02e6c56@gmail.com?part=3D2
