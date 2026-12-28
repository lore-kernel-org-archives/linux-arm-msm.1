Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438002;
	b=xbf81NG7Po5KcKbpw6+vaP3deh5gh3/GVRU+Rrl9okcURyxIuUXJidIH6sXKMkWRHNd/
	 ITH3Oq6V3+cde2ccolx9zo+Ro2e7tDa2Ce4+DUjBUoL4YanT4aNdhwpLU6cuAxRPDpf8i
	 DO4eQFcPQ3iNL0fiE+65IKjl5Dc8Gv+letwwMEBeSnb+DfohZkMERasQ/kzcy4Zy9y/p8
	 vkO7Kh59+sT9BnNAnaK91RvPcHPQ5YI50LpDAS+MMf/6ngQbx73aWpnlrShHTGChIlo8q
	 d6n7Cyi+CLV7WGe7ayMs1EFbwxJLYcibuWbaV/Qh2g9mvJXm4Jr8ZDgQLpfolhLX68g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438002;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0d1ks6aJowv6z3EvNJd371YT/aW4XjXQw0ZW97h6Rj4=;
	b=R9uc+a8bBKM8guXsEcnBRK7ypFt7vx3FvVW9RZ5Q3Mlrwn0WYpi9tUiOGV5vu1/HUL4u
	 YGKEfYvDMbH9Son2+cCzkWpZlLE5WVFBF0t/+1fTAstd96F4EdOy63ieVVk/twk7ByqLk
	 psJwMGa+eud10Jk5wl5uDCeocYAZsudeR7CT67/7/+cVPxUwHysq18nnn1QWG+1y2hm7Z
	 K2M+XyliVlCMUW4Gi5JMhnPKGNkCpUEimu0VLbIOFNYb3fjyJbxc/9qHvkiLPSbZCZjA2
	 3bUM+gTvK3CLZ1YWUbMZwmguYe8l1ZnqCf9dHeEQoj0S6ju0b92H4GfKwlqGAaI6Oxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ahra7kTn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B45E606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 06:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ahra7kTn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 934331F000DE;
	Mon, 28 Dec 2026 06:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798438001;
	bh=0d1ks6aJowv6z3EvNJd371YT/aW4XjXQw0ZW97h6Rj4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ahra7kTnCUeV7mGek6//FqtNTP6l2lT/vT/t/JlQRGwPNnscI65lzawgk5IX57n6n
	 NPCfTLBDu1wpEYINCaQ1KBcLOlAStSnp4rl+ccfpej+aA+Jg3gMAj5VDePWpT6V3bL
	 LT50Nl+lPT0tV4I2Bppw5qQeges/Frg3sM46xnO+uOsxkomcaRf0uqRGeHj8C/WThT
	 DCcag/TPZphYaYmqm8lnGtoMr5uhnRBnEtAnfpNyToK3qC4egXjx5L0VQjDKosUBCb
	 R1nsYlG9fyksz25MpFWcZmEkkQxVg9/cRKrZLrMmqZavvBoAXwCY/y4UsU0ieZv1lk
	 OomCfDoIYjUxA==
Message-ID: <sashiko-outbox-290041@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 24/26] accel/qda: Add legacy shim support for DSP
 capability query
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-24-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-24-dedb074068b7@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 06:06:41 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] accel/qda: use-after-free of qdev->iommu_mgr after
  qda_rpmsg_remove()
- [High] accel/qda: use-after-free of attr_lock, ctx_xa and iommu_mgr on
  unplug
- [High] accel/qda: use-after-free of qda_dev from ctx->put_work after
  remove
--

commit 8c233fd299dcd5e4f0f446418661bf93a6012d54
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add legacy shim support for DSP capability query

This commit wires FASTRPC_IOCTL_GET_DSP_INFO into the legacy FastRPC
compatibility shim by adding a get_dsp_info callback to qda_legacy_ops_table
that delegates to qda_get_dsp_capability().

> diff --git a/drivers/accel/qda/qda_fastrpc_shim.c b/drivers/accel/qda/qda=
_fastrpc_shim.c
> index 9c2fd9722fa97..23587fc9cc8af 100644
> --- a/drivers/accel/qda/qda_fastrpc_shim.c
> +++ b/drivers/accel/qda/qda_fastrpc_shim.c
> @@ -515,6 +515,31 @@ static long qda_shim_mem_unmap(struct qda_shim_file =
*sf, void __user *argp)
>  	return 0;
>  }
> =20
[ ... ]
> +static long qda_shim_get_dsp_info(struct qda_shim_file *sf, void __user =
*argp)
> +{
> +	struct fastrpc_ioctl_capability args;
> +	int err;
> +
> +	if (copy_from_user(&args, argp, sizeof(args)))
> +		return -EFAULT;
> +
> +	err =3D qda_legacy_ops_table.get_dsp_info(sf->session, args.attribute_i=
d, &args.capability);

[Severity: High]
Can FASTRPC_IOCTL_GET_DSP_INFO race with qda_rpmsg_remove() and access a
destroyed qdev->attr_lock and qdev->ctx_xa?

qda_shim_ioctl() only performs a point-in-time drm_dev_is_unplugged() check
without holding drm_dev_enter() across qda_shim_dispatch().  Inside
qda_get_dsp_capability(), the caller locks qdev->attr_lock and sleeps in
wait_for_completion_interruptible(&ctx->work) outside drm_dev_enter().

CPU0                                    CPU1
qda_shim_ioctl()
  drm_dev_is_unplugged() -> false
  qda_shim_get_dsp_info()
    qda_get_dsp_capability()
      mutex_lock(&qdev->attr_lock)
      qda_fastrpc_invoke(...)
        xa_alloc_cyclic(&qdev->ctx_xa)
        wait_for_completion_interruptible(&ctx->work)
                                        qda_rpmsg_remove()
                                          drm_dev_unplug(&qdev->drm_dev)
                                          qda_fastrpc_flush_pending(qdev)
                                            complete(&ctx->work)
                                          qda_deinit_device(qdev)
                                            xa_destroy(&qdev->ctx_xa)
                                            mutex_destroy(&qdev->attr_lock)
        qda_fastrpc_context_free()
          xa_erase(&qdev->ctx_xa, ...)  <-- use-after-free
      mutex_unlock(&qdev->attr_lock)    <-- unlock of destroyed mutex

Because qda_rpmsg_remove() calls qda_deinit_device() immediately after waki=
ng
waiters without waiting for in-flight ioctls to unwind, a DSP restart or
rpmsg unbind can destroy qdev->ctx_xa and the held qdev->attr_lock undernea=
th
the ioctl thread, causing memory corruption or a kernel oops.  Holding
drm_dev_enter() across qda_shim_dispatch() or deferring attr_lock and ctx_xa
teardown to DRM device release would prevent this.

[ ... ]

> diff --git a/drivers/accel/qda/qda_legacy_ops.c b/drivers/accel/qda/qda_l=
egacy_ops.c
> index 7865f16dfc500..f4b68e0954c98 100644
> --- a/drivers/accel/qda/qda_legacy_ops.c
> +++ b/drivers/accel/qda/qda_legacy_ops.c
> @@ -192,6 +192,11 @@ static int legacy_invoke(struct qda_session *session=
, u32 handle, u32 sc,
>  	return qda_fastrpc_invoke_legacy(session->qda_dev, session, handle, sc,=
 args);
>  }
> =20
> +static int legacy_get_dsp_info(struct qda_session *session, u32 attribut=
e_id, u32 *capability)
> +{
> +	return qda_get_dsp_capability(session->qda_dev, session, attribute_id, =
capability);
> +}

[Severity: High]
Does qda_get_dsp_capability() risk a use-after-free of qdev->iommu_mgr after
qda_rpmsg_remove()?

qda_alloc_device() allocates qdev with devm_drm_dev_alloc(), so qdev remains
alive while open /dev/fastrpc-* files hold a drm_dev_get() reference.
However, qda_init_device() allocates qdev->iommu_mgr with devm_kzalloc() on
the rpmsg device, and qda_rpmsg_remove() tears it down via
qda_memory_manager_exit() before devres_release_all() frees it.

CPU0                          CPU1
qda_rpmsg_remove()
  drm_dev_unplug(...)
  qda_deinit_device(qdev)
    qda_memory_manager_exit()
devres_release_all()
  kfree(qdev->iommu_mgr)
                              qda_shim_release()
                                qda_release_dsp_process()
                                  alloc_kernel_gem()
                                    qda_memory_manager_assign_device()
                                      mutex_lock(&mem_mgr->assignment_lock)
                                        <-- use-after-free

This hits deterministically when an active session closes after rpmsg unbin=
d,
and also when FASTRPC_IOCTL_GET_DSP_INFO races past drm_dev_is_unplugged()
into alloc_kernel_gem(), locking the destroyed assignment_lock inside freed
memory.  Tying qdev->iommu_mgr allocation and teardown to DRM device release
with drmm_kzalloc() and a DRM-managed release action would keep its lifetime
aligned with qdev.

[Severity: High]
Can ctx->put_work dereference a freed struct qda_dev after the file closes
and qda_rpmsg_remove() finishes?

legacy_session_destroy() drops the file's drm_dev_put() immediately on close
even if an invocation context still holds a session reference, and neither
qda_session nor qda_fastrpc_invoke_ctx pins drm_dev.  In addition,
qda_rpmsg_remove() never flushes ctx->put_work items queued on system_wq by
qda_rpmsg_cb().

CPU0                    CPU1                  kworker
qda_shim_get_dsp_info()
  qda_fastrpc_invoke()
                        qda_rpmsg_cb()
                          complete(&ctx->work)
                          schedule_work(&ctx->put_work)
  return to userspace
close(fd)
  legacy_session_destroy()
    drm_dev_put(...)
                        qda_rpmsg_remove()
                          drm_dev_unplug(...)
                        devres_release_all()
                          kfree(qdev)
                                              qda_fastrpc_context_put_wq()
                                                qda_fastrpc_context_free()
                                                  xa_erase(&ctx->qdev->...)
                                                    <-- use-after-free

When system_wq later runs qda_fastrpc_context_put_wq(),
qda_fastrpc_context_free() accesses ctx->qdev->ctx_xa and releases GEM
objects pointing to the freed drm_device (or executes unloaded module code =
if
qda is removed).  Holding a drm_dev_get() reference on the session or
invocation context and flushing pending ctx->put_work items during removal
would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D24
