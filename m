Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437254;
	b=5i4e2kVzDG5Z8vm7Q5EQ/wKrxQwYiNa0DNlOD/0huBU+/zFMHuGTfTpFgIAa6Rj4DDhl
	 PiXA7E7rS+iLP7U3b5xnTbo58ez+WKO7bVjOs2eNlV+D6GnzcQTVYrD5vzS3u70eGPIze
	 tbJjlUy2DAhL8hgsl+4bkE6Yf1O3YIKZWL8IcvNHQM53RJOQiV7v911Vok3q0uN9WgXdJ
	 lRLChi50n7JG0wWlGiHFInaSUZ4CXBWVfvXYdi8CE8Z8R0dgcNW5BaEwna7qIh7M3uz6d
	 24jwJjlUYHTwSSjRY/7kQ4XgBjZqzznnwUc1fxOq6W1u05+chlo5qGSYqzLsGMfTnaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437254;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eoW56TfQKSln2vJ3Y98JWhsH+9SSNJ5uIzTJcmb+G2o=;
	b=QyoYY/4cOisOPPPCWgiW3keB2Xl26MwW7cvxwS81y+a+xAbJC9uKomC9QjGbBiM917N/
	 6FLxGxWHaFGD2VIMSJ9rLjHMI/GRs/cBWGIOivd9l2ftgcpbJuEtYJQ3T9At8tP/TySYF
	 7eezj67pfg97jlDyZNxxnxcQ8u+I5y9gYN2WkfE6RCOcNTopgi4o4cNRl09mUwudYnRT8
	 863G5gC2vf82bW6iFfR5ESmSvt5gNXzXfHfEYBveFiC39/Dj6fCANqdRdCd1FqAJKRCti
	 vn/8LZ+0c9ch9t5BK77CcBa3XUfuWAVuHMj6A9ccOFNJmRyyjuGhpPEiXGdqrK7uGwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ho+a1Zmh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2146F606A682
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ho+a1Zmh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ED851F000D9;
	Mon, 28 Dec 2026 05:54:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798437253;
	bh=eoW56TfQKSln2vJ3Y98JWhsH+9SSNJ5uIzTJcmb+G2o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ho+a1Zmhej4y5uVKiFBVpOrjH+EgeuK5gZaDym2YmK0detCpTU3gW0lYyZpIqUqBr
	 irP3hRaoVoj9g+RpilWAU/zb+W0EMdEcIN70yXHB5uLiWizmyadP/U/lvSQxtZ/or0
	 CTT7WSREKxLkCKYLyNMR/Mjtlb9CE0q9EPhoSz1qC5JpIlX0c/f0+uHOocRxGUaZwu
	 9pDflOvxWDpNEtJ8ypUwhizYJDxi0xOOPfgDCyLeQB6oGD6ysMxHL1UdvZY9ZmCOxe
	 OqPPkGNqczmKaEktwexZIAVFgNQbMLacfh2ll1GVu1rsRdPeY/cottBEZ6eYaz9Wmw
	 CFOkmTrP/dF/A==
Message-ID: <sashiko-outbox-290018@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 09/26] accel/qda: Add legacy FastRPC shim skeleton
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-9-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-9-dedb074068b7@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 05:54:13 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Critical] accel/qda: qda_cb_unpopulate() clears dma_iommu while
  DMA-BUFs remain active
- [High] accel/qda: qda_shim_ioctl() lacks drm_dev_enter() against
  iommu_mgr teardown
- [High] accel/qda: missing drm_dev_enter() in ioctl and PRIME paths
  races with remove
- [Medium] accel/qda: qda_create_cb_device() leaves coherent_dma_mask at
  32 bits
- [Medium] accel/qda: qda_gem_mmap_obj() zeroes vm_pgoff breaking
  non-zero DMA-BUF mmap
- [Low] accel/qda: qda_shim_alloc_dma_buf() bypasses
  dma_buf_fd_install()
- [Low] accel/qda: qda_gem_object_funcs omits vmap for exported FastRPC
  DMA-BUFs
--

commit ed34a5b22cf66803bcafc323948cec1b1e71e74b
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add legacy FastRPC shim skeleton

This patch adds a separate auxiliary driver module that exposes
/dev/fastrpc-<dsp> misc devices on top of the QDA driver and implements
FASTRPC_IOCTL_ALLOC_DMA_BUFF.

> diff --git a/drivers/accel/qda/qda_fastrpc_shim.c b/drivers/accel/qda/qda=
_fastrpc_shim.c
> new file mode 100644
> index 0000000000000..61ced41107d8e
> --- /dev/null
> +++ b/drivers/accel/qda/qda_fastrpc_shim.c

[ ... ]

> +static long qda_shim_alloc_dma_buf(struct qda_shim_file *sf, void __user=
 *argp)
> +{
> +	struct fastrpc_alloc_dma_buf args;
> +	struct dma_buf *dmabuf;
> +	int fd;
> +
> +	if (copy_from_user(&args, argp, sizeof(args)))
> +		return -EFAULT;
> +
> +	/* args.flags is not used, as in drivers/misc/fastrpc.c */
> +	dmabuf =3D qda_legacy_ops_table.alloc_dmabuf(sf->session, args.size);

[Severity: Critical]
Can an exported DMA-BUF outlive qda_rpmsg_remove() and use a stale IOVA
as a physical address?

When qda_rpmsg_remove() runs while a DMA-BUF fd from
FASTRPC_IOCTL_ALLOC_DMA_BUFF is still open, qda_cb_unpopulate() calls
of_platform_device_destroy() on the context-bank device.  Holding
get_device() does not stop device_del() from firing
BUS_NOTIFY_REMOVED_DEVICE, so iommu_deinit_device() tears down the
default IOMMU domain and calls dev_clear_dma_iommu().

Once dev->dma_iommu is cleared, later DMA API calls on that device fall
back to dma-direct while gem_obj->dma_addr still holds an IOMMU IOVA.
An mmap() on the open fd then reaches dma_direct_mmap() and maps
arbitrary physical pages read/write into userspace, and closing the fd
reaches dma_direct_free(), freeing unrelated struct page ranges and
leaking the real backing pages.

[Severity: Medium]
Does qda_create_cb_device() leave dev->coherent_dma_mask at 32 bits?

qda_create_cb_device() calls dma_set_mask() rather than
dma_set_mask_and_coherent().  Platform devices have separate dma_mask
and coherent_dma_mask fields initialized to 32 bits, and qda_dma_alloc()
uses dma_alloc_coherent(), which bounds IOVA allocation by
dev->coherent_dma_mask.  On Kaanapali CDSP (dma_addr_bits_cdsp =3D 34),
the 34-bit mask never takes effect and coherent allocations fail with
-ENOMEM once 4 GB of IOVA space is used.

[Severity: Medium]
Does qda_gem_mmap_obj() break mmap() with a non-zero page offset on the
returned DMA-BUF fd?

drm_gem_prime_mmap() adds drm_vma_node_start(&obj->vma_node) onto the
caller's page offset before invoking qda_gem_mmap_obj(), which
unconditionally resets vma->vm_pgoff =3D 0 instead of subtracting
drm_vma_node_start().  Mapping a multi-page DMA-BUF at a non-zero
offset therefore silently maps from page 0, breaking compatibility with
drivers/misc/fastrpc.c.

[Severity: Low]
Should qda_gem_object_funcs implement .vmap for compatibility with
drivers/misc/fastrpc.c?

fastrpc_dma_buf_ops provides .vmap, while qda_gem_object_funcs omits it
even though qda_gem_obj->virt already holds the coherent kernel mapping.
Kernel importers calling dma_buf_vmap() on a shim-allocated DMA-BUF
will fail with -EOPNOTSUPP.

[ ... ]

> +	/* Publish the fd only once nothing can fail */
> +	fd_install(fd, dmabuf->file);

[Severity: Low]
Can this use dma_buf_fd_install(dmabuf, fd) instead of calling
fd_install(fd, dmabuf->file) directly?

Using the helper avoids reaching into dmabuf->file and emits the
trace_dma_buf_fd tracepoint, matching drivers/misc/fastrpc.c.

[ ... ]

> +/*
> + * Mirrors drm_ioctl()'s unplug check. Not drm_dev_enter(): holding the =
SRCU
> + * read side across a wait for the DSP's reply would stall drm_dev_unplu=
g()
> + * in qda_rpmsg_remove() for as long as the DSP takes to answer.
> + */
> +static long qda_shim_ioctl(struct file *file, unsigned int cmd, unsigned=
 long arg)
> +{
> +	struct qda_shim_file *sf =3D file->private_data;
> +
> +	if (drm_dev_is_unplugged(&sf->session->qda_dev->drm_dev))
> +		return -ENODEV;
> +
> +	return qda_shim_dispatch(sf, cmd, (void __user *)arg);
> +}

[Severity: High]
Can qda_shim_ioctl() race with qda_rpmsg_remove() and use
qdev->iommu_mgr after it is freed?

drm_dev_is_unplugged() drops the SRCU read lock before returning, so
drm_dev_unplug() does not wait for an in-flight
FASTRPC_IOCTL_ALLOC_DMA_BUFF call:

CPU0                                CPU1
qda_shim_ioctl()
  drm_dev_is_unplugged() -> false
                                    qda_rpmsg_remove()
                                      drm_dev_unplug()
                                      qda_cb_unpopulate()
                                      qda_deinit_device()
                                        qda_memory_manager_exit()
                                          kfree(mem_mgr->devices)
                                          mutex_destroy(&assignment_lock)
                                      devres frees qdev->iommu_mgr
  qda_shim_alloc_dma_buf()
    ...
      qda_memory_manager_assign_device()
        mutex_lock(&assignment_lock)  <-- use-after-free

Even if blocking DSP waits cannot hold drm_dev_enter(), local operations
that touch teardown-scoped state such as qdev->iommu_mgr need
drm_dev_enter()/drm_dev_exit() (or drmm-managed lifetimes).

[Severity: High]
Do the native DRM paths that mirror this pattern also race with
qda_rpmsg_remove()?

drm_ioctl() only calls drm_dev_is_unplugged() and does not hold
drm_dev_enter() across driver callbacks.  qda_ioctl_gem_create(),
qda_prime_fd_to_handle(), and qda_prime_import_dmabuf() access
qdev->iommu_mgr and lock qdev->import_lock without
drm_dev_enter()/drm_dev_exit():

CPU0                                CPU1
drm_ioctl()
  drm_dev_is_unplugged() -> false
                                    qda_rpmsg_remove()
                                      drm_dev_unplug()
                                      qda_deinit_device()
                                        qda_memory_manager_exit()
                                        mutex_destroy(&qdev->import_lock)
                                      devres frees qdev->iommu_mgr
  qda_prime_fd_to_handle()
    qda_memory_manager_assign_device()
    guard(mutex)(&qdev->import_lock)  <-- use-after-free

This causes a use-after-free of qdev->iommu_mgr and mem_mgr->devices
and locking of destroyed mutexes during DSP restart or driver unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D9
