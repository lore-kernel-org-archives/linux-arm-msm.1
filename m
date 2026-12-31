Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729583;
	b=J79x9Jo9eCvctFy/cI1K8zTS2Bq6awKDfhm12QYlLyactb+MwPj68Y1OH8NBX7Eh98eg
	 GgUohjoibkahLVLnrkG64IF4w395OTB86USFJ8fe17//wCJu81p/KZE3/xd6W4EdgOoI6
	 jp/Xw8QVp5mxvgbKjgJQ5hxifLfnRuv4GANFxQ0i5jWqTH8TrupIypa25Z7h2btEFgLJ7
	 7VdvvEvcPEPErImV+8bCf1jbbq8q1uj7ihmNTMD7klHaTwtFqz1hFDn6ICPNhYQQOHRvG
	 iNDjt3PLJO6gEO6luhzSZvPYVc7wsEiijD4BPGioavmPx7/HR1RGWxVG52nBmFgFedg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nTE5d6keCN9Y05O0YizQ/mHGZnuHO6zE+auFhIL8Xio=;
	b=ihgf71E2peBQCVwwL/L0E/5i+6Rwno/GrjA376pBj+gK+Tg886LT/ZhI37e8TdA1kB7V
	 nONuMuPKQo/D2wTcH8wbafrGiJ+vR9J3Q8CL4vyynlgioDe1AKwtQ4Xw/+VvXCcXkpa66
	 ZtrfAMsG5ZLv3BiL/0Nq2fqbYPZzxTmjEzYZfuhIShZdslXtGRw6OeKg3QcxrHSjks9Wl
	 6zX8G6Krglzyjdeb9umuDwbBJhGrczngIuwW4Wswkk31XlelJjUbdp3ybl3Jblt5JuSDp
	 a5YgTihE3MLc0a5j4At/hu274T3gZTihe1zG+lLYazhuEDc4lDDF1bTZpHjXNvCEHDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hO3Xwz9J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D541606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hO3Xwz9J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 246221F000D0;
	Thu, 31 Dec 2026 15:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798729582;
	bh=nTE5d6keCN9Y05O0YizQ/mHGZnuHO6zE+auFhIL8Xio=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hO3Xwz9JrXBTvcoKNaCQ74G4eXwhTJzJqf3z85PLj5rDWrAnlVM2CjRTFtJIljp1n
	 BYS7E2f/oFB8XAIrK2Oj/dNsH7VmK1NLkmnZn934U1mI3KmMC5QsAULx2Fb1YHfVh6
	 BcnU6iiElobGVxNNsYnCr43krs91+iFTj6YAnDbh/IamWJBbcyjPdbFBmgbqyJQwsP
	 bYPTHA48Bl4EHHKsK29akqUsoWzs8riFmMAw7gpiAeJ4kd1hNmCdTgBTd8jRpYdhDl
	 kcphPnmrm85vcTLWRokkLUf/aCgk7Rwe2qp1pNCG6ILUuiZ4xnAEjQaBJUXQCCLlBo
	 Dcv74fDTjYOCg==
Message-ID: <sashiko-outbox-294046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] accel/qaic: bound attach-slice entry processing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Liu" <15515732093@163.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <bd80e7737647444c9dec5bbfb4636b0f.v3.15515732093@163.com>
References: <bd80e7737647444c9dec5bbfb4636b0f.v3.15515732093@163.com>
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
Date: Thu, 31 Dec 2026 15:06:02 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Critical] accel/qaic: leak of slice_ent on early error paths in
  qaic_attach_slice_bo_ioctl()
- [High] accel/qaic: missing mandatory Signed-off-by trailer in commit
  message
- [High] accel/qaic: hardcoded 4096 slice limit breaks UAPI for large
  DBC queues
- [Medium] accel/qaic: redundant full SG table walk per slice in
  qaic_attach_slicing_bo()
- [Low] accel/qaic: missing Fixes trailer in commit message
- [Low] accel/qaic: commit message contradicts diff and embeds raw
  diffstat/changelog
- [Low] accel/qaic: missing Fixes trailer for commit ff13be830333
--

commit 168659988e5e0b4b469fa4be528619b035f97eaa
Author: Hao Liu <15515732093@163.com>

> accel/qaic: bound attach-slice entry processing
>
>  drivers/accel/qaic/qaic_data.c |  155 ++++++++++++++++++++++++----------=
------
>  1 file changed, 92 insertions(+), 63 deletions(-)
>
> v3: Narrow the patch to attach-slice bounds after Sashiko review. Share
> SG range traversal between precheck and cloning, add overflow-safe range
> validation and capacity early-stop, and document the 4096-entry budget as
> an intentional per-ioctl processing limit rather than a hardware bound.
> The clone change is limited to using the shared locator and skipping
> zero-length SG entries while copying the selected range.
> v2 to v3: The SG locator skips zero-length SG entries consistently in
> precheck and cloning, with capacity early-stop at remaining DBC entries.

[Severity: High]
This commit is missing a Signed-off-by trailer.

[Severity: Low]
The commit message claims to document the 4096-entry budget as an
intentional per-ioctl processing limit, but the diff only adds
QAIC_MAX_ATTACH_SLICE_ENTRIES with no comment or documentation.

It also embeds a raw diffstat and v2/v3 changelog notes instead of a
commit body explaining the problem and fix, and does not mention that
args->hdr.count > 4096 is now rejected with -EINVAL or that
vmemdup_array_user() moved ahead of device-state and dbc_id checks.

[Severity: Low]
This fixes pre-existing attach-slice bounds, overflow, and zero-length SG
skipping bugs in clone_range_of_sgt_for_slice(), qaic_attach_slicing_bo(),
and qaic_attach_slice_bo_ioctl().  Should this include:

  Fixes: ff13be830333 ("accel/qaic: Add datapath")

> diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_dat=
a.c
> index 9ae0a822db3c0..f3aadefede4af 100644
> --- a/drivers/accel/qaic/qaic_data.c
> +++ b/drivers/accel/qaic/qaic_data.c

[ ... ]

> @@ -972,22 +999,37 @@ static int qaic_attach_slicing_bo(struct qaic_devic=
e *qdev, struct qaic_bo *bo,
>  				  struct qaic_attach_slice_hdr *hdr,
>  				  struct qaic_attach_slice_entry *slice_ent)
>  {
> +	struct qaic_sg_range range;
>  	int ret, i;
> =20
>  	for (i =3D 0; i < hdr->count; i++) {
> -		ret =3D qaic_map_one_slice(qdev, bo, &slice_ent[i]);
> -		if (ret) {
> -			qaic_free_slices_bo(bo);
> -			return ret;
> +		if (bo->total_slice_nents > bo->dbc->nelem) {
> +			ret =3D -ENOSPC;
> +			goto free_slices;
>  		}
> +
> +		ret =3D qaic_walk_sg_range(bo->sgt, slice_ent[i].size,
> +					 slice_ent[i].offset,
> +					 bo->dbc->nelem - bo->total_slice_nents,
> +					 &range);
> +		if (ret)
> +			goto free_slices;
> +
> +		ret =3D qaic_map_one_slice(qdev, bo, &slice_ent[i]);
> +		if (ret)
> +			goto free_slices;
>  	}

[Severity: Medium]
Does this walk bo->sgt twice for every slice?

qaic_attach_slicing_bo() calls qaic_walk_sg_range(), discards range, and
then calls qaic_map_one_slice() -> clone_range_of_sgt_for_slice(), which
walks bo->sgt again from entry 0.  On large fragmented BOs this doubles
the scatterlist scan while holding bo->lock and three SRCU read locks.

Passing the computed range (or the remaining nents limit) directly into
qaic_map_one_slice() and clone_range_of_sgt_for_slice() would avoid the
second walk and make the post-loop capacity check unnecessary.

[ ... ]

> @@ -998,18 +1040,11 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *=
dev, void *data, struct drm_fi
>  	struct dma_bridge_chan	*dbc;
>  	struct drm_gem_object *obj;
>  	struct qaic_device *qdev;
> -	unsigned long arg_size;
>  	struct qaic_user *usr;
> -	u8 __user *user_data;
>  	struct qaic_bo *bo;
>  	int ret;
> =20
> -	if (args->hdr.count =3D=3D 0)
> -		return -EINVAL;
> -
> -	if (check_mul_overflow((unsigned long)args->hdr.count,
> -			       (unsigned long)sizeof(*slice_ent),
> -			       &arg_size))
> +	if (args->hdr.count =3D=3D 0 || args->hdr.count > QAIC_MAX_ATTACH_SLICE=
_ENTRIES)
>  		return -EINVAL;

[Severity: High]
Does the hardcoded 4096 cap in QAIC_MAX_ATTACH_SLICE_ENTRIES break
userspace on DBCs with larger queues?

In drivers/accel/qaic/qaic_control.c:encode_activate(), dbc->nelem comes
from in_trans->queue_size with no 4096 limit.  Since each slice consumes
at least one SG entry, dbc->nelem is the real upper bound and previously
valid workloads with more than 4096 slices would now fail with -EINVAL.

Hoisting vmemdup_array_user() ahead of the device-state, dbc_id, and
dbc->usr checks also allocates and copies user data on invalid or offline
calls, changing error precedence.  Bounding args->hdr.count against
dbc->nelem after those checks avoids both regressions.

> @@ -1018,6 +1053,11 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *=
dev, void *data, struct drm_fi
>  	if (args->data =3D=3D 0)
>  		return -EINVAL;
> =20
> +	slice_ent =3D vmemdup_array_user(u64_to_user_ptr(args->data), args->hdr=
.count,
> +				       sizeof(*slice_ent));
> +	if (IS_ERR(slice_ent))
> +		return PTR_ERR(slice_ent);
> +
>  	usr =3D file_priv->driver_priv;
>  	usr_rcu_id =3D srcu_read_lock(&usr->qddev_lock);
>  	if (!usr->qddev) {
> @@ -1037,18 +1077,10 @@ int qaic_attach_slice_bo_ioctl(struct drm_device =
*dev, void *data, struct drm_fi
>  		goto unlock_dev_srcu;
>  	}
> =20
> -	user_data =3D u64_to_user_ptr(args->data);
> -
> -	slice_ent =3D memdup_user(user_data, arg_size);
> -	if (IS_ERR(slice_ent)) {
> -		ret =3D PTR_ERR(slice_ent);
> -		goto unlock_dev_srcu;
> -	}
> -
>  	obj =3D drm_gem_object_lookup(file_priv, args->hdr.handle);
>  	if (!obj) {
>  		ret =3D -ENOENT;
> -		goto free_slice_ent;
> +		goto unlock_dev_srcu;
>  	}

[ ... ]

> @@ -1107,7 +1136,7 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *d=
ev, void *data, struct drm_fi
>  put_bo:
>  	drm_gem_object_put(obj);
>  free_slice_ent:
> -	kfree(slice_ent);
> +	kvfree(slice_ent);
>  unlock_dev_srcu:
>  	srcu_read_unlock(&qdev->dev_lock, qdev_rcu_id);
>  unlock_usr_srcu:

[Severity: Critical]
Does this leak slice_ent on the early error paths?

Because free_slice_ent remains above unlock_dev_srcu and unlock_usr_srcu,
jumping to either label on !usr->qddev, qdev->dev_state !=3D QAIC_ONLINE,
invalid args->hdr.dbc_id, or a missing GEM handle skips kvfree(slice_ent).

DRM_IOCTL_QAIC_ATTACH_SLICE_BO has flags 0, so an unprivileged user can
pass an invalid dbc_id or handle in a loop to leak up to 288 KiB per call
and exhaust kernel memory.  Moving free_slice_ent after unlock_usr_srcu
and jumping the success path to unlock_dev_srcu fixes all four paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/bd80e7737647444c9de=
c5bbfb4636b0f.v3.15515732093@163.com?part=3D1
