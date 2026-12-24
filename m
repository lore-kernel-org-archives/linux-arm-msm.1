Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798151093;
	b=Cu8EgDZtqz/RPyyaXZ1QNOPXfT/hjoVnNCw/ZyMbOpn89NGB2KMGndAjZ8q3OLfRqq1a
	 dWxk+Uk3/OsyZphPHzSYIXfzwm6qHlmoU2BXeA7gAhZnPynRt+Rb3YnzO8RNbcKu2T4Lb
	 1M/uxy+YtHZAzFzpQkQHgB1+VNCaGKAQdQ2yi0j9vmYRJQeeTK1FvVDUuYKdzIQ4yYmr7
	 jNrelG7xT7lt/rncAXldoKhZCMEqPTXbtP0K9k10r/BJx4wmlk36mUlzuGcqksi3sGj4K
	 jntHJQATLRzJCYrncrw1YN789eTvjaDT0Di8Xj7DXav5dxQ5mbXxBNPfZZIBVGbYodQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798151093;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zn+qMUV7/2NMA6fPaE1jnGWA38Bs5gtQILn7Edzvzx8=;
	b=LIFdsPIPgw+LuFfb44LNp0B+VMYqovUfpnO+LT3fdXnqj+hCyjSvInVasFkvZw3foIZo
	 agcgh1oKSLFH6th8IR3THw57g53FOTw05e3FYE03vJvoWp4m9wR5FzQKIkEFHN4XELz76
	 Mwt3p7BaNFF9R0ielpjAyVwyp+sLgtLbHSVBUU8OQ+0WgbeL6DDlxOzsaAgrQYVkGQwls
	 /Lod4zvMvNeTIb0p+CLNreo9HzHXm0NtvSrgnB3qzUNO526PKVaJlJqsaXcsYasA8X7d7
	 90c1hFxC4rB5l/4pgJzkbXBN+BTZHYQ7a+bmUtZ/wpe08VAGP8yx6zOUXQfmwmFd28w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqkAmCXx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB0B606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 22:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqkAmCXx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D94401F000DA;
	Thu, 24 Dec 2026 22:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151093;
	bh=Zn+qMUV7/2NMA6fPaE1jnGWA38Bs5gtQILn7Edzvzx8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LqkAmCXxQOGRMhuEM9HWsC70ga2ZpfiLklHiGiNu3te6UWd0qy926GSNpjaFM/hIS
	 wGYp9Jx0bVjdWsXoPdimYDHnc69Zj8jRxzILQOlHHvHpHtKk4wvcPK8d7deIQD8m2J
	 TbeUjFaNoOBnmQA62uf1dXM2/m5X3sjre89M78I1HbrowLqcsSkYFzxBoKczXFZpfJ
	 1cpSctsUie8rI+ksMr8LNH9KYUgtLzNNtWCrjLwQiwn+qLrnrv7HhXm17Gl6U8yDai
	 Nh4YDcEGGGfnrjJSS8Z2kllePDIiUoRwS0zm9gBLTaEIz8/Wvl4ggj/+2+V5QqUXxs
	 9WZ4gzNVLMYdA==
Message-ID: <sashiko-outbox-287720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] misc: fastrpc: do not use the DMA API after the channel
 is removed
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UmFtw7NuIEplc8O6cyBNaXJhbmRh?= <ramonjesusmiranda@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224220647.289033-1-ramonjesusmiranda@gmail.com>
References: <20261224220647.289033-1-ramonjesusmiranda@gmail.com>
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
Date: Thu, 24 Dec 2026 22:24:52 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] misc: fastrpc: fastrpc_buf_free() permanently leaks coherent
  DMA/CMA buffers
- [High] misc: fastrpc: fastrpc_free_map() skips unmap but still calls
  dma_buf_detach()
- [Medium] misc: fastrpc: dma_sem contention and false sharing in
  fastrpc_channel_ctx
--

commit 71328333e432f485a93d415b5294c299ecbe10bd
Author: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

misc: fastrpc: do not use the DMA API after the channel is removed

This commit adds a rwsem (dma_sem) and a dma_dead flag to
fastrpc_channel_ctx to gate DMA API calls on session and rpmsg devices,
marking the channel dead before those devices are removed.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index 283521a70ecfa..dca90e442de98 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -336,6 +337,13 @@ struct fastrpc_channel_ctx {
>  	u32 dsp_attributes[FASTRPC_MAX_DSP_ATTRIBUTES];
>  	struct fastrpc_device *secure_fdevice;
>  	struct fastrpc_device *fdevice;
> +	/*
> +	 * Read side: DMA API calls on the session devices and on the rpmsg
> +	 * device. Write side: fastrpc_dma_kill(), which sets dma_dead before
> +	 * those devices go away.
> +	 */
> +	struct rw_semaphore dma_sem;
> +	bool dma_dead;
>  	bool secure;
>  	bool unsigned_support;
>  	bool poll_mode_supported;

[Severity: Medium]
Does taking a channel-wide rw_semaphore on dma_sem introduce unnecessary
cacheline contention on every FastRPC invocation?

Every fastrpc_internal_invoke() acquires and releases dma_sem in
__fastrpc_buf_alloc() and again in fastrpc_buf_free(), even though the write
side fastrpc_dma_kill() only runs once during teardown.

In struct fastrpc_channel_ctx, dma_sem also shares a 64-byte cacheline with
the read-mostly flags and atomic_t ctx_seq, which fastrpc_context_alloc()
increments on every invoke.  This causes cacheline bouncing across CPUs and
sessions sharing a DSP channel.

A per-CPU read-side primitive such as percpu_rw_semaphore or SRCU would
avoid shared-cacheline bouncing on the invoke path.

[ ... ]

> @@ -417,8 +466,11 @@ static void fastrpc_free_map(struct kref *ref)
>  				return;
>  			}
>  		}
> -		dma_buf_unmap_sgt_unlocked(map->attach, map->table,
> -					   DMA_BIDIRECTIONAL);
> +		if (fastrpc_dma_get(map->fl->cctx)) {
> +			dma_buf_unmap_sgt_unlocked(map->attach, map->table,
> +						   DMA_BIDIRECTIONAL);
> +			fastrpc_dma_put(map->fl->cctx);
> +		}
>  		dma_buf_detach(map->buf, map->attach);
>  		dma_buf_put(map->buf);
>  	}

[Severity: High]
Can skipping dma_buf_unmap_sgt_unlocked() leak exporter pins and sg_tables,
while the following dma_buf_detach() triggers a use-after-free on sess->dev?

When an imported dma-buf is freed after fastrpc_dma_kill(), bypassing
dma_buf_unmap_sgt_unlocked() skips ops->unmap_dma_buf() and ops->unpin().
For static attachments to exporters such as DRM GEM, this leaves the backing
memory permanently pinned and leaks the exporter's sg_table.

The dma_buf_detach() call immediately afterward still passes the freed
session device (map->attach->dev) to dmabuf->ops->detach() and
trace_dma_buf_detach() (which calls dev_name()), causing a use-after-free.

[ ... ]

> @@ -486,8 +538,15 @@ static void fastrpc_buf_free(struct fastrpc_buf *buf)
>  	if (!buf)
>  		return;
> =20
> -	dma_free_coherent(buf->dev, buf->size, buf->virt,
> -			  fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr));
> +	if (fastrpc_dma_get(buf->fl->cctx)) {
> +		dma_free_coherent(buf->dev, buf->size, buf->virt,
> +				  fastrpc_ipa_to_dma_addr(buf->fl->cctx,
> +							  buf->dma_addr));
> +		fastrpc_dma_put(buf->fl->cctx);
> +	} else {
> +		pr_warn_ratelimited("fastrpc: channel removed, leaking a %llu byte buf=
fer\n",
> +				    buf->size);
> +	}
>  	kfree(buf);
>  }

[Severity: High]
Does skipping dma_free_coherent() here cause an unbounded leak of coherent
DMA/CMA memory across suspend/resume or DSP restart cycles?

Whenever a daemon such as cdsprpcd holds /dev/fastrpc-* open across
fastrpc_rpmsg_remove(), every buffer freed afterward loses its backing pages
permanently, eventually exhausting finite CMA or reserved DMA pools.

Although the commit message notes that userspace may still have buffers
mapped, fastrpc_fops has no .mmap callback.  Kernel-only buffers such as
fl->init_mem (at least 2 MiB per user PD) and fl->mmaps cannot be mmapped by
userspace, yet fastrpc_user_free() leaks them along with exported dma-bufs.

Releasing kernel-only buffers before destroying the CB devices and
decoupling exported dma-buf backing storage from those transient devices
would allow the pages to be freed instead of leaked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224220647.2890=
33-1-ramonjesusmiranda@gmail.com?part=3D1
