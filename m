Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155880;
	b=HIN+P8V98yw+zPvgxUmrkZVKskuWyK1ehjrIFQFvxSLtCs+DXFJIPrvQZ5sQWrYsOqOv
	 XmCzza4SG0RLuf1nHyFZ2KbYFLi3xCLb44bKNozgjp/l3dKG+u7/kCRHK791N5/VETDlp
	 l7P/BkXXY2u9MvGrxbH6cVctDA2i3Ug78dOfepqAIHA2bYsoeH3mULm/4zFCIS94tc1B+
	 ElFgub6gF26/VRqO4z8aADs9Amb/cyS6BeCPdf+eprhz9F2aW5PJtROSRyuLoSr+c0fS4
	 Z+ZiD5z4FGN3JAGbQA7V73sAv0eo1/zrijqzxUVCV7LWqNLLMrI/Poj+SbgMpqBySDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155880;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D1Xg6fBxjnu71VmDUXy1LXOkEg8A7Une5oNfZ1mPWS4=;
	b=M7rkqevzG3rDzvfg+FD2524YiFUdpujL4s5masJEHZk3O/aV9L7CvI1dS8d9dX2cnjOS
	 nng+N++eALufLaAELqJpagiXRxpO2enA5HVf7btuabfLvCS4c9l9OK7vgh99pKjNC8QJ4
	 rAjSctkr94LZRSTgGtskACYkET6BMHXv0n0yHTYfem8OylVRvZg2yvqiIbTQoPwDSiJmn
	 6/8glaksRc10FXDRwZbVVD3zAfOE0FAuNz5RiI+bqlG7nnH65Al/JVs6XxZUNBPyhmTLn
	 gKnuKlWatyh9HtchQQMRgNUZENJcg4++qt5qH0YJJno5K3lp5e0aOyyzwMC4sXMoMiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CNr1/HCk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66C5606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNr1/HCk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D5251F000D9;
	Thu, 24 Dec 2026 23:44:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155880;
	bh=D1Xg6fBxjnu71VmDUXy1LXOkEg8A7Une5oNfZ1mPWS4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CNr1/HCkaGYhRJ+gr3Mk7ZiqEqN37bkjz0hcMjlbh+UsGC5nhUpXUQEBSPgdV95nN
	 nQPxqErC2eswdRcKMMDfdojDC6ZF76j+dEaal9gPS2tKJHFs2riPoGBgvcQOmcU0rs
	 0W6tt60nz6jfWVZzh224qf32Tcl9q99kFPCOTB1rk5mw1gbxyRryLDYWjXwkZawLYg
	 7zpvNimQCWBGluNGWEtMAt67pVgg9FSY/3AxrqYXcNWxxZnKnI5NGp9ZnG3Q7PPliE
	 yGAFpwB5BSB3siHwkPLWA03AAX5fAmcfHiIwuy+rILv5yNV6HSqu2a2oUOI4uTrtNp
	 CZ2cYNPAuAB3w==
Message-ID: <sashiko-outbox-287757@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/6] iommu/msm: use the IOMMU device for page table
 allocation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225-fix-qcom-smmu-v3-3-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
 <20261225-fix-qcom-smmu-v3-3-66f5809aaf3d@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 23:44:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iommu/msm: unlocked iommu dereference and TOCTOU in
  msm_iommu_attach_dev()
--

commit 72c57b2bebb6e2a2c5ac950173b2e7cafc21b08e
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/msm: use the IOMMU device for page table allocation

This patch looks up the msm_iommu_dev for the attaching client device and
passes its struct device to io-pgtable for page table allocation instead of
the client device, dropping priv->dev.

> diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
> index 70355384616de..ece7b2d4913e5 100644
> --- a/drivers/iommu/msm_iommu.c
> +++ b/drivers/iommu/msm_iommu.c

[ ... ]

> @@ -407,8 +407,15 @@ static int msm_iommu_attach_dev(struct iommu_domain =
*domain, struct device *dev,
>  	struct msm_priv *priv =3D to_msm_priv(domain);
>  	struct msm_iommu_ctx_dev *master;
> =20
> -	priv->dev =3D dev;
> -	msm_iommu_domain_config(priv);
> +	spin_lock_irqsave(&msm_iommu_lock, flags);
> +	iommu =3D find_iommu_for_dev(dev);
> +	spin_unlock_irqrestore(&msm_iommu_lock, flags);
> +	if (!iommu)
> +		return -ENODEV;
> +
> +	ret =3D msm_iommu_domain_config(priv, iommu);
> +	if (ret)
> +		return ret;
> =20
>  	spin_lock_irqsave(&msm_iommu_lock, flags);
>  	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {

[Severity: Medium]
Can this cause a use-after-free of iommu when msm_iommu_lock is dropped
before msm_iommu_domain_config()?

msm_iommu_probe() allocates struct msm_iommu_dev with devm_kzalloc_obj(),
and msm_iommu_driver has no suppress_bind_attrs or remove callback.
Unbinding the platform device via sysfs frees iommu while
msm_iommu_attach_dev() still holds an unpinned pointer:

CPU0                                CPU1
msm_iommu_attach_dev()
  spin_lock_irqsave(&msm_iommu_lock)
  iommu =3D find_iommu_for_dev(dev)
  spin_unlock_irqrestore(&msm_iommu_lock)
                                    device_release_driver() (sysfs unbind)
                                      devres_release_all()
                                        kfree(iommu)
  msm_iommu_domain_config(priv, iommu)
    .iommu_dev =3D iommu->dev         <-- use-after-free

msm_iommu_domain_config() also stores iommu->dev in priv->cfg.iommu_dev
without taking a device reference.

In addition, if iommu is removed from qcom_iommu_devices between dropping
and re-acquiring msm_iommu_lock, the attach loop matches no masters and
msm_iommu_attach_dev() returns 0 with priv->list_attached empty, leading
to a type-confused list_first_entry() in msm_iommu_iova_to_phys().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-fix-qcom-s=
mmu-v3-0-66f5809aaf3d@oss.qualcomm.com?part=3D3
