Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346237;
	b=qU4UW5f5Z7D2EkL57JhGIRmUOdtvQwVaeEB0TNi1/AOLtkqTXswTNRgHkLVDV0Zl4YgQ
	 qRM1jHyLWMF4FXXNfnrXeKGmIIF5K7gPTrwlKZMi5V6hqalq5sq3w8mb0/4egbzbdqeSa
	 4txXkxCNSDQ4tVXLcwW19c9da3M8URsU/LHSUV8YdlWLh/z9IcO+Tsck8gf+/zVZkyVYM
	 L5GjqaJUaf2zcjRDbKWB7rix5/y7tRwObBQ/qvDH376aHQLv/U5QDvW4nHWr0toDm+J0F
	 qW8ShdLRPScFMvSteiJ97oNu5k5aCeWkvBM/v4yB7n7q+MU9JsuXTCgg/FSmzIffeiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346237;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eEvE1KFtyuxrZnOrCqe6cMuxMy8f7ppIX3O3foxcXn0=;
	b=UxsUVG630XWJBJOlZdDMtor6ZmY8lYIDkhr5isQ8Gfx+4XMQElNCV4PT9JabcdRETXpz
	 OdRDypsGpXZJs+xkOpVva5f5bCHTfE8AqlO/zqOaMR3Kieie9Z0mpFvQ2lzEEb2zZQPw2
	 D9RAiDvNAc8/3/ewYozQawSsWNqeVoZOleD5I5+vhUKEXkIeYL4s1w+sD21tVf34rFHcc
	 dF54DqUTmGaN6kMuF0+rk82jq5xJvFctoE97YsJODxswDYI/J/VygLqFiGp/mfCH67NBd
	 Sh7fz7DqdXOsPnpMBuX6w6l7osI0DZZwKvzJ93/daEnMUQDDuE+GhPb45G7omUYYuUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AafeHFrw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC24606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 04:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AafeHFrw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 909FC1F000DA;
	Sun, 27 Dec 2026 04:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798346236;
	bh=eEvE1KFtyuxrZnOrCqe6cMuxMy8f7ppIX3O3foxcXn0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AafeHFrwjZ27xOFT4gLodKhN2HTVFkEyX7gHhnBcLSuqiAMlKSSv5/jjSllSyZb/m
	 RVawTMu2CF5roOZTtz9FJ3v23zUNGTNmdW5/QzDU6UgbauYHKsUy7SHm63L7kHkTQb
	 btHEE298HLOExWYORQp2TOVhlqX4VJxNMl2+auyKZh5t0NPF6hVbHNscjQtWf5SHCw
	 LtrOkIbbPDnEqaMF6xspj43wfuuJ5asUp5gu6PfEsVQOhD3ZFxU5cY+sOMMa3G+Ds7
	 IzoN6ULT6ZHuYGSd1geXN5N/hgELnG3Q0loG/yC5/0pn2MILzrbYZ+G1gN0aoRiPto
	 C6vHr3o1r0/Gg==
Message-ID: <sashiko-outbox-289403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] misc: fastrpc: Sync mapped buffers around
 invocations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261227-fix-fastrpc-v2-1-b30126789f57@oss.qualcomm.com>
References: <20261227-fix-fastrpc-v2-1-b30126789f57@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 04:37:16 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] misc: fastrpc: unpaired dma_buf_end_cpu_access() in
  fastrpc_sync_maps()
- [High] misc: fastrpc: ERESTARTSYS in fastrpc_put_args() hangs or
  double-cleans ctx
- [High] misc: fastrpc: ERESTARTSYS in fastrpc_get_args() causes
  double-put UAF
- [High] misc: fastrpc: UAF on sess->dev and ctx->retval race in
  fastrpc_sync_maps()
- [Medium] misc: fastrpc: whole-buffer invalidation discards shared
  dma-buf cache lines
- [Medium] misc: fastrpc: redundant O(K) full-buffer syncs in
  fastrpc_sync_maps()
- [Medium] misc: fastrpc: unnecessary dma-buf sync on coherent context
  banks
- [Medium] misc: fastrpc: double cache sync on transient dma-bufs around
  invoke
--

commit 8eb31fa02c72fcc22d14b0efaef54adee14ea152
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

misc: fastrpc: Sync mapped buffers around invocations

This commit adds fastrpc_sync_maps() to call dma_buf_end_cpu_access() on
mapped argument buffers before sending a FastRPC invocation and
dma_buf_begin_cpu_access() on mapped output buffers after the DSP replies.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index ea0adc8f8d750..42a3f731fa245 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c
> @@ -1157,6 +1157,32 @@ static struct fastrpc_phy_page *fastrpc_phy_page_s=
tart(struct fastrpc_invoke_buf
>  	return (struct fastrpc_phy_page *)(&buf[len]);
>  }
> =20
> +static int fastrpc_sync_maps(struct fastrpc_invoke_ctx *ctx, bool for_de=
vice)
> +{
> +	int inbufs =3D REMOTE_SCALARS_INBUFS(ctx->sc);
> +	int i, err;

[Severity: Medium]
Should fastrpc_sync_maps() skip syncing when the compute context bank is
already cache-coherent?

On dma-coherent SoCs such as sm8550, dma_dev_need_sync(ctx->fl->sctx->dev)
is false, yet this still acquires the exporter's buffer->lock on every
invocation, flushes any unrelated non-coherent attachments or vmaps on
shared buffers, and runs __dma_buf_begin_cpu_access() ->
dma_resv_wait_timeout() on every output buffer.  Checking
dma_dev_need_sync(ctx->fl->sctx->dev) first would avoid that overhead on
coherent platforms.

> +	for (i =3D 0; i < ctx->nbufs; i++) {
> +		struct fastrpc_map *map =3D ctx->maps[i];
> +
> +		if (!map || (map->attr & FASTRPC_ATTR_SECUREMAP) ||
> +		    !ctx->args[i].length)
> +			continue;

[Severity: Medium]
Can this loop sync the same dma-buf repeatedly when multiple arguments
slice one shared buffer?

When multiple arguments in one invocation reference the same fd,
fastrpc_create_maps() places the same struct fastrpc_map in multiple
ctx->maps[] slots (up to 510 per ioctl), so each slice repeats full-buffer
cache maintenance, exporter mutex locking, and dma_resv waits.
Deduplicating unique map->buf pointers across the loop, upgrading to
DMA_BIDIRECTIONAL when an output argument also references the buffer,
would avoid the redundant syncs.

> +		if (for_device)
> +			err =3D dma_buf_end_cpu_access(map->buf, i < inbufs ?
> +						     DMA_TO_DEVICE : DMA_BIDIRECTIONAL);
> +		else if (i >=3D inbufs)
> +			err =3D dma_buf_begin_cpu_access(map->buf, DMA_FROM_DEVICE);
> +		else
> +			continue;
> +		if (err)
> +			return err;
> +	}

[Severity: High]
Is it safe to call dma_buf_end_cpu_access() here without a matching prior
dma_buf_begin_cpu_access()?

The dma-buf API requires dma_buf_end_cpu_access() to terminate CPU access
started with dma_buf_begin_cpu_access(), but input buffers never call
begin_cpu_access() at all and output buffers call end_cpu_access() first.
On udmabuf, end_cpu_udmabuf() returns -EINVAL when ubuf->sg was never
allocated by begin_cpu_udmabuf(), regressing udmabuf-backed invocations;
on stateful exporters like omapdrm, omap_gem_dmabuf_end_cpu_access()
unconditionally calls omap_gem_put_pages() and underflows the pin count.

Mid-loop errors in fastrpc_sync_maps(ctx, true) or later failures in
fastrpc_invoke_send() also leave earlier end_cpu_access() calls
unbalanced.  On the completion path (for_device =3D=3D false), returning on
the first error skips syncing the remaining mapped output buffers.

[Severity: Medium]
Can whole-buffer DMA_FROM_DEVICE invalidation here discard dirty CPU cache
lines in other slices of a shared dma-buf?

FastRPC allows arguments to address sub-ranges of a larger shared dma-buf,
with fastrpc_get_args() computing the offset from vma->vm_start.  On
non-coherent arm64, dma_buf_begin_cpu_access(map->buf, DMA_FROM_DEVICE)
invalidates the entire scatterlist via dcache_inval_poc_nosync() without
writeback, so if another thread is writing CPU data into a disjoint slice
of the same cached dma-buf while an invocation completes, those dirty
cache lines are silently lost.

[ ... ]

> @@ -1293,6 +1319,8 @@ static int fastrpc_get_args(u32 kernel, struct fast=
rpc_invoke_ctx *ctx)
>  		rpra[i].dma.offset =3D (u64) ctx->args[i].ptr;
>  	}
> =20
> +	err =3D fastrpc_sync_maps(ctx, true);
> +
>  bail:

[Severity: High]
What happens if dma_buf_end_cpu_access() returns -ERESTARTSYS here?

Exporters are allowed to return -ERESTARTSYS from end_cpu_access() (for
example i915_gem_end_cpu_access() waits interruptibly).  Because
fastrpc_internal_invoke() jumps to bail: on error from fastrpc_get_args(),
-ERESTARTSYS parks the unsent ctx on fl->interrupted before
fastrpc_invoke_send() has taken the worker reference on ctx->refcount.

When the fd is closed, fastrpc_device_release() assumes every parked ctx
holds two references: it queues &ctx->put_work and calls
fastrpc_context_put(ctx), dropping the sole refcount to zero and freeing
ctx while &ctx->put_work is still queued (use-after-free and double put).
On syscall restart, wait: blocks forever for a request that was never
sent.

[Severity: Medium]
Does this sync transient dma-bufs twice on non-coherent platforms?

For a dma-buf fd not pre-mapped in fl->maps, fastrpc_create_maps() ->
fastrpc_map_attach() calls dma_buf_map_sgt_unlocked() without
DMA_ATTR_SKIP_CPU_SYNC, which already syncs the full buffer for the device
in iommu_dma_map_sg().  Calling fastrpc_sync_maps(ctx, true) immediately
afterwards cleans the full buffer a second time, and on exit
fastrpc_sync_maps(ctx, false) followed by fastrpc_free_map() ->
dma_buf_unmap_sgt_unlocked() invalidates the full buffer twice.

[ ... ]

> @@ -1312,6 +1340,12 @@ static int fastrpc_put_args(struct fastrpc_invoke_=
ctx *ctx,
> =20
>  	inbufs =3D REMOTE_SCALARS_INBUFS(ctx->sc);
> =20
> +	if (ctx->retval !=3D -EPIPE) {
> +		ret =3D fastrpc_sync_maps(ctx, false);
> +		if (ret)
> +			goto cleanup_fdlist;
> +	}

[Severity: High]
Can -ERESTARTSYS from dma_buf_begin_cpu_access() park an already-completed
ctx on fl->interrupted?

dma_buf_begin_cpu_access() unconditionally calls
__dma_buf_begin_cpu_access() -> dma_resv_wait_timeout(..., true, ...),
which returns -ERESTARTSYS if a signal arrives while waiting on an
unsignaled write fence.  fastrpc_put_args() then jumps to cleanup_fdlist:
(releasing fdlist[] maps while skipping remaining output syncs and inline
copy_to_user()) and returns -ERESTARTSYS, so fastrpc_internal_invoke()
parks ctx on fl->interrupted.

On syscall restart, fastrpc_internal_invoke() jumps back to wait:.  In
normal rpmsg mode, the single-shot complete(&ctx->work) was already
consumed so the thread hangs forever; in poll mode, fastrpc_put_args()
runs a second time over ctx->fdlist[], which can match a newly created
FASTRPC_MAP_DMA_HANDLE map reusing the same fd and drop its reference
(use-after-free).

[Severity: High]
Can fastrpc_sync_maps() dereference a freed sess->dev if
fastrpc_rpmsg_remove() runs concurrently?

fastrpc_cb_init() stores sess->dev without taking a device reference, and
dma_buf_attach() does not call get_device(dev) either.  Here ctx->retval
is read without a lock (racing with fastrpc_notify_users() and with
fastrpc_rpmsg_callback() in poll mode) and does not stop
fastrpc_rpmsg_remove() from destroying sess->dev while fastrpc_sync_maps()
is in flight:

CPU0                                 CPU1
fastrpc_put_args()
  if (ctx->retval !=3D -EPIPE)
                                     fastrpc_rpmsg_remove()
                                       fastrpc_notify_users()
                                         ctx->retval =3D -EPIPE
                                       fastrpc_cb_devices_destroy()
                                         of_platform_device_destroy()
  fastrpc_sync_maps(ctx, false)
    dma_buf_begin_cpu_access()
      ...
        dma_sync_sgtable_for_cpu(a->dev, ...)  <-- use-after-free

fastrpc_get_args() has the same use-after-free window against
fastrpc_rpmsg_remove() when calling fastrpc_sync_maps(ctx, true).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-fix-fastrp=
c-v2-1-b30126789f57@oss.qualcomm.com?part=3D1
