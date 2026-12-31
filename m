Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749112;
	b=dS3luN98ZsraRKISYcoohWjsp56QwT1kIcDhY7L+5hXmJn5vnMCZUVjAt3RJ2JIeaAWe
	 CQWQikoCnIrk1GV6dsZFEQIsgL4YsOcZbg9HS035lIAL9qLjVCiCDYnKNDcIMywaA34AV
	 zEkxdEAMBucuXlru7jBNcZ8BsbBw2r1cTkZOSnBp7rtRehvMm2XbgZ74zTpuAXVzJrhTi
	 aUk/NXqwGvx5efqeJ8DArn7VwkW3CfSBk0zkywiYPd9H/apAgkkaTd98wZP7B2nfoBFH9
	 i6YNTI7KtQPJiy6PsFW8UEd+i/oyfP+DVUT1XrI/Lbt9Xh+ySh7Uwd0G6cMdPH9nN+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749112;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DUCB+Sk9MmdOL7GKy0oDnJ11Uu+JhpOYgt1A6JlrKvE=;
	b=o+zWZp/OoaaU898W29yNwOUYCI1LQ4UswM4nNz+GwzRV/JB/lnF2rr/C6ImOyT9nNFWh
	 0D03CIJOgVObE8v197g6KGVGT0P2tUAWN6w0+fB561fjY7+hZuWwMxCOH3yFRpDFIp6zS
	 4m2PWO4mC7r64g1EeyCGIJ1NWiol9e2fLsnwwdOWO6PC7XyeUikp9LuX8wycq6Q8QEUCs
	 8yn/khCbEkoLIikCxNjZAXqs5buvVWsu7wVxJ8/KW3XT/IDweQW0QIXsk8Ih/WCQitOnE
	 xjt+zeC3xwzJQLlaXvjaTLGMrTFwKy4oWr0Ac319cqaQeyamMOqPNGzJvAIWYcSg3wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4qcUrlX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F0D606A686
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 20:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4qcUrlX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E84541F000C4;
	Thu, 31 Dec 2026 20:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798749112;
	bh=DUCB+Sk9MmdOL7GKy0oDnJ11Uu+JhpOYgt1A6JlrKvE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R4qcUrlXa2BdQonytr0p1rdS3ZI/JPCATGX43pKwHvBB3IaHsGmO7EbdNouMkLIsa
	 F48G9fmcrg4m8QZsB56SLxp3F47ZnXCXyD3nABpQfJzprULctohIXAZ7G3Y4T/Ke7A
	 Q85CDflXFVgNprvSBoxhqaLjJv8h/da1hNldWO0Z/fRhLr24S7TUzKjqby6WLSz+mB
	 3tWyARo7sWUKrgFA8Y9NuVJSMneEXOptPXj0vdbd4CfvouI2PXuxg9doN/nXutpT4n
	 vq/lBn1oy2OYb618erZDBJsKBKz1BZxg98tehRioOGkF7IXezHTJYC4iG7dV+sSbl2
	 iTRfgjhIACv8w==
Message-ID: <sashiko-outbox-294243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] accel/qaic: bound attach-slice entry processing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Liu" <15515732093@163.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <d1f717f4337f41808bcfb22e82d99d05.v4.15515732093@163.com>
References: <d1f717f4337f41808bcfb22e82d99d05.v4.15515732093@163.com>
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
Date: Thu, 31 Dec 2026 20:31:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] accel/qaic: unlocked dbc->nelem read and copy before ownership
  check
- [Medium] accel/qaic: -EINVAL instead of -ENOSPC for slice count
  exceeding nelem
--

commit 3f68d3c55fbd3cebbaf5ee1ea39620c245269e2c
Author: Hao Liu <15515732093@163.com>

accel/qaic: bound attach-slice entry processing

This commit rejects attach-slice ioctl requests whose count exceeds
dbc->nelem before copying the slice entries with vmemdup_array_user(),
prechecks each slice's SG range against remaining DBC capacity before
cloning, and frees the copied entries after releasing the SRCU read locks.

> diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_dat=
a.c
> index 9ae0a822db3c0..cc1b5e91ecc5b 100644
> --- a/drivers/accel/qaic/qaic_data.c
> +++ b/drivers/accel/qaic/qaic_data.c

[ ... ]

> @@ -1037,18 +1073,23 @@ int qaic_attach_slice_bo_ioctl(struct drm_device =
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
> +	}
> +
> +	if (args->hdr.count > qdev->dbc[args->hdr.dbc_id].nelem) {
> +		ret =3D -EINVAL;
> +		goto put_bo;
> +	}

[Severity: Medium]
Should this return -ENOSPC instead of -EINVAL?

Previously, a request on an owned DBC with count > dbc->nelem failed with
-ENOSPC in qaic_attach_slicing_bo(), and exceeding dbc->nelem through
multi-segment SG expansion still returns -ENOSPC.  Returning -ENOSPC here
(after checking DBC ownership) preserves the existing UAPI behavior.

> +
> +	slice_ent =3D vmemdup_array_user(u64_to_user_ptr(args->data), args->hdr=
.count,
> +				       sizeof(*slice_ent));
> +	if (IS_ERR(slice_ent)) {
> +		ret =3D PTR_ERR(slice_ent);
> +		slice_ent =3D NULL;
> +		goto put_bo;
>  	}

[Severity: High]
Can reading dbc->nelem and calling vmemdup_array_user() before acquiring
dbc->ch_lock race with DBC lifecycle changes and bypass ownership checks?

dbc->nelem is read outside dbc->ch_lock, while release_dbc() synchronizes
only on dbc->ch_lock before zeroing dbc->nelem and save_dbc_buf() writes
it during activation.  Because count > dbc->nelem is not re-checked after
taking dbc->ch_lock, a concurrent teardown and reactivation can slip by:

CPU0                              CPU1
qaic_attach_slice_bo_ioctl()
  read dbc->nelem (large)
                                  release_dbc()
                                    wakeup_dbc()  /* sync ch_lock */
                                    dbc->nelem =3D 0
                                    dbc->usr =3D NULL
                                  save_dbc_buf()
                                    dbc->nelem =3D small
                                    enable_dbc(..., usr)
  srcu_read_lock(&dbc->ch_lock)
  dbc->usr =3D=3D usr  /* passes */   <-- count > nelem not re-checked

Because dbc->usr !=3D usr is checked only later, any unprivileged user with
access to the accel device can probe another user's DBC with a bogus
args->data pointer and distinguish -EINVAL (count > nelem) from -EFAULT
(count <=3D nelem) to detect active DBCs and binary-search their nelem.

Switching to vmemdup_array_user() also lets a non-owner targeting an
active DBC trigger unaccounted vmalloc allocations and stall
copy_from_user() while holding usr->qddev_lock and qdev->dev_lock SRCU
read locks before being rejected by the ownership check.

Taking dbc->ch_lock and checking dbc->usr =3D=3D usr and
dbc->id !=3D qdev->ssr_dbc before reading dbc->nelem and copying slice_ent
(or re-checking count > dbc->nelem under dbc->ch_lock) would address
these issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/d1f717f4337f41808bc=
fb22e82d99d05.v4.15515732093@163.com?part=3D1
