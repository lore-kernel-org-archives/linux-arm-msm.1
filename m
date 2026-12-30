Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798606496;
	b=AIY48x8HsEfst99HA6TbS9Yf9iPM/9nANts89dYjjLulkQ4EjdrdaJSLXFgm0w6l1fja
	 9/GlD2BlcR+t31MgbOQGBCYCURquzmisXwlmRT0wa1dstO4bFs3KxaEbPTDAPoyBjkeMy
	 fpj8W2moWkyrYbQelACzhYGzPs7q3Qx7l3AN2Wk9z6JhqpvE4dkYvA9nu6of12/4Pmqge
	 3GM6p+0oUnHkq1ng9u6rL2SlW0ppHInSULzs8GiflgQKe0Xub4c2bJIxTHbU0KHhYr1Y9
	 fIvPI++nkJ082ScHSzDRrRr4g64A4sw3y5bi68Xtk/KoHEhAyIsFhR7fWfyspzFH0eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798606496;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IujhIbS3Xe8Cm2OoqfktQuyMB4J001nETnRPxc5CqQQ=;
	b=e/zZPU+7G/evgtLLtD3EJEQVsxT6JIPZVxBqWohq0xNSAxjXWxIzlgznZB942Y7/G63a
	 PVHi4HiYa5YBxntpaVmFetWB30NZWLkL0QVEOR0jQW5nn8FQy7wN9K8rZvPGY9DMZH1D1
	 qFuKANemHbH8sdzMKb/TE1LiwbWGQAnY8xCUqnsrJ33YJ1K9lPQFjEJdkLwMp49+1QuOp
	 HOydBSvfZakFGSGkOmQ79myKsY5bxOslhWomwJFUICFiWPO5UVuxAbQSc7/HlIaH2r8rH
	 rIKrD2e8d4JamfvIOht9thQ+jzBYDJOrJmn2Yx7KR9fpPnmzmxGzwQ6Anw7hh9eHWDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGYjpdja;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858F5606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 04:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGYjpdja
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D30E21F000D9;
	Wed, 30 Dec 2026 04:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798606496;
	bh=IujhIbS3Xe8Cm2OoqfktQuyMB4J001nETnRPxc5CqQQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VGYjpdjavtM4dliXMswdmit6oCC5P9S37wjsnL7CfIFrVms4bnsJfSG/+v90zZ6nV
	 FLPWXxYX3VYhbI/5fuuf5jcoGbMRDFU8lCnxKN3MdKptIXymOPHloPlxozfBW0U+dx
	 rOLKEeNCJkZjRGrFHTFDWqieCxfP53z5vP/yCV2LBFm2yxFz0hJuXUjQnZFYL/3lqy
	 gQs/bsmYSYsnHwtdyKzZurJ9+bPqqAHwOzPA03f9YblL7/PHDy/4ImWqLVRHtheyr5
	 NSCAg5BtwDIwld4H/cqFVPMYKOMz+UX0/OucT4kDmDQ4hzXexEGfFcb8D221st5t6c
	 yud52rrbe6JKw==
Message-ID: <sashiko-outbox-292304@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] accel/qaic: Read usr->qddev inside the SRCU section
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ginger Li" <ginger.jzllee@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261230044045.444714-1-ginger.jzllee@gmail.com>
References: <20261230044045.444714-1-ginger.jzllee@gmail.com>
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
Date: Wed, 30 Dec 2026 04:54:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] accel/qaic: unmarked concurrent access to usr->qddev in
  qaic_postclose()
- [Low] accel/qaic: commit message misstates race failure mode and SRCU
  guarantee
--

commit 92bf04305049b2208b41395bb32a21321c25ab14
Author: Ginger Li <ginger.jzllee@gmail.com>

accel/qaic: Read usr->qddev inside the SRCU section

This commit moves the read of usr->qddev in qaic_postclose() inside the
usr->qddev_lock SRCU read-side critical section.

>   srcu_read_lock(&usr->qddev_lock)
>   qdev =3D qddev->qdev
>   <null pointer dereference>
>
> Enter the SRCU read section first so that the reads of usr->qddev are
> consistent throughout the srcu read section.

[Severity: Low]
Is this description of the failure mode and SRCU guarantee accurate?

In qaic_postclose(), qddev is a local copy guarded by if (qddev) and
qddev->qdev is never cleared to NULL, so CPU1 cannot cause a NULL pointer
dereference here.  Instead, synchronize_srcu() returns early and devres
can free qdev, causing a use-after-free on qdev->dev_lock and dev_state.

Also, qaic_postclose() reads usr->qddev only once, and srcu_read_lock()
does not prevent qaic_destroy_drm_device() from clearing it concurrently.
Moving the read inside the SRCU section instead ensures synchronize_srcu()
waits for qaic_postclose() whenever it observes a non-NULL usr->qddev.

> diff --git a/drivers/accel/qaic/qaic_drv.c b/drivers/accel/qaic/qaic_drv.c
> index 6d185151a0a69..9d91bd6d8f84c 100644
> --- a/drivers/accel/qaic/qaic_drv.c
> +++ b/drivers/accel/qaic/qaic_drv.c
> @@ -210,8 +210,8 @@ static void qaic_postclose(struct drm_device *dev, st=
ruct drm_file *file)
>  	int usr_rcu_id;
>  	int i;
> =20
> -	qddev =3D usr->qddev;
>  	usr_rcu_id =3D srcu_read_lock(&usr->qddev_lock);
> +	qddev =3D usr->qddev;
>  	if (qddev) {
>  		qdev =3D qddev->qdev;
>  		qdev_rcu_id =3D srcu_read_lock(&qdev->dev_lock);

[Severity: Medium]
Does this unmarked load of usr->qddev leave a data race and allow a
compiler reload between the NULL check and qddev->qdev?

qaic_destroy_drm_device() clears usr->qddev under qddev->users_mutex
before calling synchronize_srcu(&usr->qddev_lock), while qaic_postclose()
does not hold qddev->users_mutex:

CPU0                              CPU1
qaic_postclose()                  qaic_destroy_drm_device()
  srcu_read_lock(&usr->qddev_lock)
  qddev =3D usr->qddev
  if (qddev)                        mutex_lock(&qddev->users_mutex)
                                    usr->qddev =3D NULL
                                    mutex_unlock(&qddev->users_mutex)
    qdev =3D usr->qddev->qdev  <-- compiler reload, NULL pointer dereference

Because both accesses are plain unmarked C accesses, KCSAN flags a data
race.  Moving the load after srcu_read_lock() also removes the call that
previously stopped the compiler from reloading usr->qddev across
if (qddev).

Using READ_ONCE()/WRITE_ONCE() or __rcu with
srcu_dereference()/rcu_assign_pointer() would prevent both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230044045.4447=
14-1-ginger.jzllee@gmail.com?part=3D1
