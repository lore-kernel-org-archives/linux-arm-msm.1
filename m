Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437164;
	b=Aw/Ck8dmbPpXU6NQIR65ykPMqEqPOwWH8MnfJdX9xzsy8FYb/c9/paciRKR2AKnfntuP
	 jJ9Shw7kE/i5kM9/ODUHNfvuZ8+bZKs0fyXwSU2jWQqfQiOVQBQlbHPd4lMlonHU1nbVV
	 G3rEBf2iWJ4zxA7kIkpPSX107ZSqffl9PUloJl0rjExZDiJl9hvoJUdvYJL+G/ROI2SQU
	 SLV9gfdxQ34xTQS8Xaj2FMA/bIl/j9ixshF0pgAgU5dZa5nHyEg2mGMIs0/v53A/i840X
	 7zdQxP43FY8ncDHqXbn+Xnu2NsheJTnP8EYWcDb6CgayxyjfeDLPwFH5GsqT76AYU8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437164;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5ixrel1dPBu/Y0AI5q8Nc023ODzqTBXVaj8WT3wZeWo=;
	b=ODZ+uC7ELpxZ1vsWYJX0e7xHNARzMUED/hTpQu6xZYFAb/L6pHhEptBoR+dxtyjyC8Ok
	 02jVBG3UuQV4LPB6kk7tx/IAJMvDFoMn9Z2893MGm8qVPonWF7akc7GBlW6ZoN04XEe/Z
	 YoYTsCD19e1jExX6HgD9zW3SVS7XzmXKc2kTH6dQCt/qJiGKbK9HDrEUWkztvyz+jGQ1v
	 X91esRf9GOYIWcscIzx9uCa5R8buzueOZF5gK52cDrfKOQim1ymaMaP2+QIxEtBZE8STB
	 qbyVHe9iBbD4OzGg85/i50pNUokYaBuKgcLkiWhUIyTE4wEUmF/JAwdqblszthsTi4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsfJDDPK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54095606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsfJDDPK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5190B1F000D9;
	Mon, 28 Dec 2026 05:52:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798437163;
	bh=5ixrel1dPBu/Y0AI5q8Nc023ODzqTBXVaj8WT3wZeWo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nsfJDDPKRA+1KQ49pq4s8PQjcqFnYcR/cHbVX12HAnq1DM+siqQ7gfcQuiKcS/rI3
	 Eie8op0BM/gandPtNUa15Q9pGAhW9T37mRg3p0uOVwzteMADDone2A1xpL7uLnDdBK
	 Iy20S8gdaJOnaaiVWoI/FG1TnjMx/UnVihGDi6euUB7sYD+TiWuMQH2poP1cSYxKNo
	 AwidCik9ON1KPXBxxCK0ZS3NDL8dY/rcXtbnOLsKgj1HDEq5ohwkV/ghEpDi+/4gF0
	 yDO3iTJtIXU/B6ye55SDkPbRNS2/aDg5Su/ksmLJfY7yZrEB7X3JxL0Iik1ZgPWuXG
	 4O1Zx2ZzACsaw==
Message-ID: <sashiko-outbox-290014@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 10/26] accel/qda: Add FastRPC invocation contexts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-10-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-10-dedb074068b7@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 05:52:42 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] accel/qda: hardirq deadlock on ctx_xa due to non-IRQ-safe
  xarray locking
- [High] accel/qda: UAF on qdev->ctx_xa from uncounted qdev ref and
  early xa_destroy()
- [High] accel/qda: UAF on iommu_mgr and locks in qda_deinit_device()
  during remove
- [Low] accel/qda: data race publishing ctx in ctx_xa before
  initializing ctx->ctxid
--

commit 2fac3026c85d03dea7111380fb497ca1d4905058
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add FastRPC invocation contexts

This commit adds per-device FastRPC invocation context tracking using an
xarray keyed by an 8-bit context ID combined with a 48-bit sequence number,
along with allocation and kref-based release helpers.

[ ... ]

> diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
> index 21113deceaadb..6955b98e18b0e 100644
> --- a/drivers/accel/qda/qda_drv.c
> +++ b/drivers/accel/qda/qda_drv.c
> @@ -100,6 +100,9 @@ struct qda_dev *qda_alloc_device(struct device *dev)
> =20
>  	INIT_LIST_HEAD(&qdev->cb_devs);
>  	mutex_init(&qdev->import_lock);
> +	xa_init_flags(&qdev->ctx_xa, XA_FLAGS_ALLOC1);
> +	qdev->ctx_next =3D 1;
> +	atomic64_set(&qdev->ctx_seq, 0);
> =20
>  	return qdev;
>  }

[Severity: High]
Can qdev->ctx_xa deadlock against an incoming rpmsg interrupt?

qda_alloc_device() initializes qdev->ctx_xa without XA_FLAGS_LOCK_IRQ, and
qda_fastrpc_context_alloc() and qda_fastrpc_context_free() call
xa_alloc_cyclic() and xa_erase(), which take ctx_xa.xa_lock with IRQs
enabled.

On Qualcomm GLINK SMEM (qcom_glink_smem_intr()) and SMD
(qcom_smd_edge_intr()), the rpmsg callback runs in hardirq context.  Once
the response handler acquires ctx_xa.xa_lock as documented in struct
qda_fastrpc_invoke_ctx, an RX interrupt on the same CPU will spin forever:

qda_fastrpc_context_alloc()
  xa_alloc_cyclic(&qdev->ctx_xa, ...)
    xa_lock(&qdev->ctx_xa)
    <hardirq>
      qcom_glink_smem_intr()
        ...
          qda_rpmsg_cb()
            spin_lock_irqsave(&qdev->ctx_xa.xa_lock)  <-- spins forever

In addition, __xas_nomem() checks xa_lock_type() to unlock and relock around
blocking GFP_KERNEL allocations, so ctx_xa needs XA_FLAGS_ALLOC1 |
XA_FLAGS_LOCK_IRQ together with xa_alloc_cyclic_irq() and IRQ-saving erase
locking.

> @@ -122,6 +125,7 @@ int qda_init_device(struct qda_dev *qdev, int num_cbs)
>  void qda_deinit_device(struct qda_dev *qdev)
>  {
>  	qda_memory_manager_exit(qdev->iommu_mgr);
> +	xa_destroy(&qdev->ctx_xa);
>  	mutex_destroy(&qdev->import_lock);
>  }

[Severity: High]
Can qda_deinit_device() free mem_mgr->devices and destroy locks while an
ioctl is still using them?

qda_rpmsg_remove() calls drm_dev_unplug(&qdev->drm_dev) before
qda_deinit_device(), but drm_dev_unplug() only waits for active
drm_dev_enter() / drm_dev_exit() sections.  Neither drm_ioctl() nor QDA's
GEM and PRIME handlers such as qda_prime_fd_to_handle() call
drm_dev_enter():

CPU0                              CPU1
qda_prime_fd_to_handle()
  (no drm_dev_enter())
                                  qda_rpmsg_remove()
                                    drm_dev_unplug(&qdev->drm_dev)
                                    qda_deinit_device(qdev)
                                      kfree(mem_mgr->devices)
                                      mutex_destroy(&qdev->import_lock)
  qda_memory_manager_assign_device()
    mem_mgr->devices[i]  <-- use-after-free

A thread that passes drm_dev_is_unplugged() just before drm_dev_unplug()
during DSP restart or unbind can hit a use-after-free or NULL pointer
dereference on mem_mgr->devices, or lock destroyed assignment_lock and
import_lock mutexes.

[ ... ]

> diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fast=
rpc.c
> new file mode 100644
> index 0000000000000..5b1bf6a226fac
> --- /dev/null
> +++ b/drivers/accel/qda/qda_fastrpc.c

[ ... ]

> +void qda_fastrpc_context_free(struct kref *ref)
> +{
> +	struct qda_fastrpc_invoke_ctx *ctx =3D
> +		container_of(ref, struct qda_fastrpc_invoke_ctx, refcount);
> +
> +	xa_erase(&ctx->qdev->ctx_xa, FIELD_GET(QDA_FASTRPC_CTXID_MASK, ctx->ctx=
id));
> +	kfree(ctx);
> +}

[Severity: High]
Can qda_fastrpc_context_free() hit a use-after-free on ctx->qdev->ctx_xa if
an invocation outlives the device?

qda_fastrpc_context_alloc() stores a raw ctx->qdev pointer without taking a
drm_dev_get(&qdev->drm_dev) reference.  Because an invocation context stays
alive after an interrupted caller closes its file until the response handler
drops its reference, device removal or DSP restart can free qdev before
qda_fastrpc_context_free() runs:

CPU0                              CPU1
qda_rpmsg_remove()
  drm_dev_unplug(&qdev->drm_dev)
  qda_deinit_device(qdev)
    xa_destroy(&qdev->ctx_xa)
  devres releases qdev
                                  qda_fastrpc_context_free()
                                    xa_erase(&ctx->qdev->ctx_xa, ...)
                                      <-- use-after-free

Separately, qda_deinit_device() destroys ctx_xa during qda_rpmsg_remove(),
before rpmsg_destroy_ept() runs and while in-flight ioctls without
drm_dev_enter() can still allocate or free contexts.

Taking drm_dev_get(&qdev->drm_dev) in qda_fastrpc_context_alloc(), dropping
it after xa_erase(), and moving xa_destroy(&qdev->ctx_xa) to a drmm release
action would keep qdev and ctx_xa alive until the last context is freed.

[ ... ]

> +	ret =3D xa_alloc_cyclic(&qdev->ctx_xa, &id, ctx, XA_LIMIT(1, QDA_FASTRP=
C_CTXID_MAX),
> +			      &qdev->ctx_next, GFP_KERNEL);
> +	if (ret < 0) {
> +		kfree(ctx);
> +		return ERR_PTR(ret);
> +	}
> +
> +	ctx->ctxid =3D FIELD_PREP(QDA_FASTRPC_CTXID_MASK, id) |
> +		     FIELD_PREP(QDA_FASTRPC_CTXID_SEQ_MASK,
> +				(u64)atomic64_inc_return(&qdev->ctx_seq));

[Severity: Low]
Is there a data race on ctx->ctxid when publishing ctx into qdev->ctx_xa?

xa_alloc_cyclic() inserts ctx into qdev->ctx_xa and drops ctx_xa.xa_lock
while ctx->ctxid is still zero, and ctx->ctxid is then written without
holding the lock:

CPU0                              CPU1
qda_fastrpc_context_alloc()
  xa_alloc_cyclic(&qdev->ctx_xa, ...)
  /* xa_lock released; ctxid =3D=3D 0 */
                                  response handler
                                    xa_lock(&qdev->ctx_xa)
                                    ctx =3D xa_load(&qdev->ctx_xa, id)
  ctx->ctxid =3D ...                  read ctx->ctxid  <-- data race

A concurrent response handler looking up a reused slot ID under
ctx_xa.xa_lock can read ctx->ctxid concurrently with the unlocked 64-bit
store, causing a KCSAN data race and potential store tearing on 32-bit
architectures.

Reserving the slot with NULL and storing ctx after initializing ctx->ctxid
(or setting ctx->ctxid before releasing ctx_xa.xa_lock) would prevent
readers from seeing an uninitialized ctx->ctxid.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D10
