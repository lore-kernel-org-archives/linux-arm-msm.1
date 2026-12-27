Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338819;
	b=Vs7VjgLiuzlhR0fauOG1WZaLcFx1veU2tca2alnxndhCoNkbEb/tU90DjpPyvwZFNQaK
	 KGSDZO7g7RuzWtl0kZupHX1qFPEtJOtRgwdbl+JnHqCYz4m4Ag5wFdgPPhfNuU28YgEX3
	 SFG9YArBfaN1HuHF7Tr2BeI/7JAFNdcByHSspP5uCiobcQd4ZHSwG9+Y51B1WPG6JaFxz
	 nmPkWcftQrT2MnMb3C8Zq3gaFH8TfOQNSWM9W9a/LszERv0b0tAJrzH5laMbYa/i0skCd
	 cV5MUxtE3bd05wCg+h68SDfg6Wsxm0fS/05zFwcULLclJ3frBfUL0p92+b7btzGblSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338819;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MXnyCp9jvhBoO+R/EfG0Cye55nPNH93N2AfaV9xhxAM=;
	b=LSNOTC0tMNqc193uGbLo7+45M7ricxXOG0tRxnT8fQVs1KOc3qhIex4Zf6vndAveq72H
	 0QkDEB+DRPHmcxOa5PrqFnFeai3rWnXlljpm977bYtvfAkaSiEpo1r2EL+NRqizICyLLL
	 bLUOQl6c+im8KNMD4DLAmK49cxbtS4BwurL3vMVddDKPbhN/Onw3KYICUdtiG4osM39FS
	 Rx92nCq5eZ90lDsBWb0uTPZU60m7aPJFZTs/hHKlXoTN3nWD+GLG2sxaXBpQZFm0A0QvD
	 pdAYTEbUpnM5r5WuUUJOczP49aMGPhE/wx6jHF/fatAwXkNVaQ2Fth3j82dWRnKIL2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bz8ezZSL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A39606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 02:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bz8ezZSL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C7B01F000D9;
	Sun, 27 Dec 2026 02:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798338819;
	bh=MXnyCp9jvhBoO+R/EfG0Cye55nPNH93N2AfaV9xhxAM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bz8ezZSLv3Oh6ywlvyrwhvm2qcBK00pcwDLnI4ZZk00OEaDZnQVuw1om2fZ7liDBp
	 1Z5Rzk0dRX3gWUsYLXaya19FHnH95hn/GDeEoD+1JizcrNOhlHDr1OV27hhq3WTZnS
	 O82fP0qPKob4EBtWqBbh6J7QBlN2pI8aJUgFeDI0IA416rzP1VlnOHme6knzghzi3A
	 M2wIIvMZwx2WYRPZzyMf1lRiyhOG7e10Nv9aG622JzrCN6o9vv7/qXPksARNSvGg91
	 1Q8u+vdmX4ICHBSAq3CTAeNvyESju5PsUBiEhzxFwq3fU85KpStodfbY0SPGa/2YKW
	 tD/5QpOcswktA==
Message-ID: <sashiko-outbox-289334@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/msm/gem: Don't unmap shared buffers from a
 shared GPU VM on close
Reply-To: sashiko-reviews@lists.linux.dev
To: "Olivier Pinard" <olivierpinard92@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <4b5c104d-0ed1-41cf-9915-63a80c2a2b0f@gmail.com>
References: <cf4cb481-f091-4696-b265-9fe3c63f799b@gmail.com>
 <4b5c104d-0ed1-41cf-9915-63a80c2a2b0f@gmail.com>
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
Date: Sun, 27 Dec 2026 02:33:38 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] drm/msm: fence wait under locks in msm_gem_share_put()
  deadlocks GPU
- [Medium] drm/msm: msm_gem_share_put() leaks shared VMA and BO if
  locking fails
- [Medium] drm/msm: get_shared_vm() in msm_gem_share_put() adds VM lock
  contention
- [Medium] drm/msm: msm_gem_prime_export() leaks share_ref on dmabuf
  export failure
- [Medium] drm/msm: unbounded wait in msm_gem_dmabuf_release() stalls
  delayed_fput
--

commit fce7643370b519335aa539ffa1a31e3d4b43e77d
Author: Olivier Pinard <olivierpinard92@gmail.com>

drm/msm/gem: Don't unmap shared buffers from a shared GPU VM on close

This commit marks gpu->vm as shared, skips tearing down its VMAs in
msm_gem_close(), and adds a separate share_ref counter to unmap the
shared GPU VMA when the last userspace handle and dma-buf are released.

> diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
> index 6ee0e7d146157..eb41eecc36ad3 100644
> --- a/drivers/gpu/drm/msm/msm_gem.c
> +++ b/drivers/gpu/drm/msm/msm_gem.c

[ ... ]

> @@ -117,6 +121,74 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
>  #endif
>  }
> =20
> +/* Returns a reference to the shared GPU VM if obj has a VMA in it */
> +static struct drm_gpuvm *get_shared_vm(struct drm_gem_object *obj)
> +{
> +	struct drm_gpuvm *vm =3D NULL;
> +	struct drm_gpuvm_bo *vm_bo;
> +
> +	msm_gem_lock(obj);
> +	drm_gem_for_each_gpuvm_bo (vm_bo, obj) {
> +		if (to_msm_vm(vm_bo->vm)->shared) {
> +			vm =3D drm_gpuvm_get(vm_bo->vm);
> +			break;
> +		}
> +	}
> +	msm_gem_unlock(obj);
> +
> +	return vm;
> +}

[ ... ]

> +void msm_gem_share_put(struct drm_gem_object *obj)
> +{
> +	struct msm_gem_object *msm_obj =3D to_msm_bo(obj);
> +	struct drm_gpuvm *vm;
> +	struct drm_exec exec;
> +
> +	msm_gem_vma_put(obj);
> +
> +	if (atomic_dec_return(&msm_obj->share_ref))
> +		return;
> +
> +	vm =3D get_shared_vm(obj);
> +	if (!vm)
> +		return;

[Severity: Medium]
Can calling get_shared_vm() unconditionally on every share_ref drop to
zero add VM-wide lock contention on per-process VM and VM_BIND workloads?

On a6xx and newer GPUs (and on display-only systems without a GPU),
get_shared_vm() now acquires msm_gem_lock(obj) and walks obj->gpuva.list
on every last-handle close and dma-buf release even though no shared GPU
VM mapping exists.  For MSM_BO_NO_SHARE buffers, obj->resv aliases
drm_gpuvm_resv_obj(ctx->vm)->resv, so closing a handle contends on the
entire context's VM reservation lock against concurrent submissions and
VM_BIND jobs.

> +	/* Do most of the waiting without blocking other users of the VM */
> +	dma_resv_wait_timeout(obj->resv, DMA_RESV_USAGE_BOOKKEEP, false,
> +			      MAX_SCHEDULE_TIMEOUT);
> +
> +	if (msm_gem_lock_vm_and_obj(&exec, obj, vm))
> +		goto out_unlock;

[Severity: Medium]
Does skipping put_iova_spaces() when msm_gem_lock_vm_and_obj() fails
permanently leak the shared VMA and GEM object?

drm_exec_init() and drm_exec_lock_obj() allocate with GFP_KERNEL and can
return -ENOMEM under memory pressure.  At this point share_ref has
already dropped to zero, so msm_gem_share_put() will not run again and
the remaining drm_gpuvm_bo keeps a reference cycle on obj and gpu->vm.
Locking drm_gpuvm_resv(vm) and obj->resv directly with a stack-allocated
ww_acquire_ctx would avoid fallible allocations during teardown.

> +	/* The object may have been opened again before we got the locks */
> +	if (atomic_read(&msm_obj->share_ref))
> +		goto out_unlock;
> +
> +	/* Catch a submit that was still in progress when we waited */
> +	dma_resv_wait_timeout(obj->resv, DMA_RESV_USAGE_BOOKKEEP, false,
> +			      MAX_SCHEDULE_TIMEOUT);
> +
> +	put_iova_spaces(obj, vm, true, "share_put");
> +
> +out_unlock:
> +	drm_exec_fini(&exec);     /* drop locks */
> +	drm_gpuvm_put(vm);
> +}

[Severity: Critical]
Can waiting on obj->resv while holding obj->resv and
drm_gpuvm_resv_obj(vm) deadlock the GPU?

Because msm_fence_ops has no enable_signaling callback, a submit's fence
is signaled when retire_submits() on the single-threaded gpu->worker
kthread polls dma_fence_is_signaled() and calls msm_submit_retire(),
which locks obj->resv before advancing to the next submit.  With two
submits referencing obj, this can ABBA deadlock:

CPU0                              gpu->worker
----                              -----------
msm_gem_share_put()
  msm_gem_lock_vm_and_obj()
    lock(obj->resv)
                                  retire_submits()
                                    /* submit 1 signaled */
                                    msm_submit_retire(submit1)
                                      lock(obj->resv)  <-- blocks
  dma_resv_wait_timeout()
    /* waits for submit 2 */  <-- deadlocks

GPU hang recovery also locks obj->resv in crashstate_get_bos() before
signaling the hung fence, so a single hung submit deadlocks
recover_worker() as well.  Holding drm_gpuvm_resv_obj(gpu->vm) across
the wait also stalls every other context submitting to the shared VM.

Checking dma_resv_test_signaled(obj->resv, DMA_RESV_USAGE_BOOKKEEP)
under the locks and dropping them with drm_exec_fini(&exec) to loop back
to the unlocked wait would avoid sleeping while locked.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/msm_gem_prime.c b/drivers/gpu/drm/msm/ms=
m_gem_prime.c
> index e1e74e9b7e6a6..0df410d70d07a 100644
> --- a/drivers/gpu/drm/msm/msm_gem_prime.c
> +++ b/drivers/gpu/drm/msm/msm_gem_prime.c
> @@ -47,7 +47,7 @@ static void msm_gem_dmabuf_release(struct dma_buf *dma_=
buf)
>  {
>  	struct drm_gem_object *obj =3D dma_buf->priv;
> =20
> -	msm_gem_vma_put(obj);
> +	msm_gem_share_put(obj);
>  	drm_gem_dmabuf_release(dma_buf);
>  }

[Severity: Medium]
Is it safe to do an uninterruptible MAX_SCHEDULE_TIMEOUT fence wait from
dma_buf_ops.release?

When the final fput() on an exported dma-buf runs from a kernel thread or
an exiting task, __fput_deferred() queues it onto the single global
delayed_fput_work worker, which drains files serially.  Blocking
uninterruptibly inside msm_gem_share_put() stalls unrelated deferred file
closes across the system until all fences in obj->resv signal.

> @@ -91,7 +91,7 @@ struct dma_buf *msm_gem_prime_export(struct drm_gem_obj=
ect *obj, int flags)
>  	if (to_msm_bo(obj)->flags & MSM_BO_NO_SHARE)
>  		return ERR_PTR(-EPERM);
> =20
> -	msm_gem_vma_get(obj);
> +	msm_gem_share_get(obj);
> =20
>  	struct drm_device *dev =3D obj->dev;
>  	struct dma_buf_export_info exp_info =3D {

[Severity: Medium]
Does msm_gem_prime_export() leak share_ref if drm_gem_dmabuf_export()
fails?

When drm_gem_dmabuf_export() returns an error (such as -ENOMEM or
-ENFILE), msm_gem_dmabuf_release() is never invoked, leaving share_ref
permanently elevated.  Because msm_gem_close() now skips shared GPU VM
teardown, the shared VMA and GEM object will never be freed.  Calling
msm_gem_share_put(obj) on error, or taking the reference only after
export succeeds, would prevent the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/4b5c104d-0ed1-41cf-=
9915-63a80c2a2b0f@gmail.com?part=3D1
