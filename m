Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155760;
	b=0IKKzteKYp2e+FH819FHkx30rkqsPiY+bV5NztCWiFx3DVIhS7GhAjmiTIu9TrYATAy9
	 TsghxQPp1a2Y4HzfhxzwBecgUbXZRzZonxZo/gYYT/2Z3uBOXWNPYXe3XciPRuloAPZzU
	 5COaQDbgpl7bwu+oRRZ6J8vESPiFoKSSnbmEvv1M0Fp72QcLlIR90xRxI0qsV6RNHXgX7
	 LPFnKIqo46lPHO9KN9EI5W3HBecPHBtAkvtqxD+8C+8s3qeo3ka4JE4bUAzXpxBCXTY1s
	 nm2GZV0FKi6CNctw6KcjfFQ4Tb50xfG9O23XGPI9Mu6DGcKoiGRgh3vgvqdBc01OA7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155760;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zpZJVwMS2SmCrDJVUrNIbak19Oox9mOR1o9oD0HVxLo=;
	b=hTiQmcQAsOKm21YoC+Xp68Z5aJgAeqAQAKC1BhxEMnGSlZt+TajnjyKiEk4ZMVjUK0vF
	 RkQoVuLhTM7Ftkf1lvPaQSJueafKm/Pguti0JvfEV/qBVT7Oe/tr8mMI+vPxGLjc7oBUD
	 09khxW9LeK4unir9KlMilfXCWboCJI+D9+fl+NO2SoBDrvufGNcwq2E9XSDkK5rvVyzkM
	 4Ate0EFsf733KklIAH+/iTVrBz4mjpO5r4ETl+NCtuPf4E3LPW35y8Ny2+t/Gh9MldMdr
	 45o49B4iLBO+lZyY4qMBKi9m6ajqpmOLyZZw7m+s+zu46rrwTrxG+X5PztVUlcjum6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPt73T4O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060F8606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPt73T4O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5444F1F000D9;
	Thu, 24 Dec 2026 23:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155759;
	bh=zpZJVwMS2SmCrDJVUrNIbak19Oox9mOR1o9oD0HVxLo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KPt73T4OpFDfW9u3VUgeOlnyt+ObFgoxD9P67Dr7Hs4j8lIE95RNNI0+L4WmdP/V2
	 x8AI5LG4KdbTfkLuAmeCWrAuvTe8pK1rFTbfzx48s1J5sa0ogKj3IAbDGdo83UkUUe
	 EClC7ke8ftxkLQTCNiyz0QY1dL4tBAwY5qUrH+QW70c2aNrNv0hSDY8/3TRIBpW+iU
	 nbzBu1KwDfMq5k0y1eZaH8Pzc5aNvt75oQPzNWu5ZkhBZuchjzfaapQY91/YQL6Jn+
	 MnZt//cdKuf6VuDj0RgqeQa57cnhAn4kum0opmYpE8s8Km7gTu6q7kVw+8wQZYnFMj
	 nRv/aRsafJqDQ==
Message-ID: <sashiko-outbox-287755@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] iommu/msm: unwind the attach path when
 programming a context fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225-fix-qcom-smmu-v3-5-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
 <20261225-fix-qcom-smmu-v3-5-66f5809aaf3d@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 23:42:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iommu/msm: msm_iommu_attach_dev() fails to unwind earlier
  attached IOMMUs
--

commit 53c350487d09d5bfd6e48b40b856a6192e100c0f
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/msm: unwind the attach path when programming a context fails

This commit disables clocks on the error paths in msm_iommu_attach_dev(),
stores the allocated context bank number in master->num only after
checking for errors, and propagates the allocator's error code.

> diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
> index 31eae65abdbf0..dce9aa5475a65 100644
> --- a/drivers/iommu/msm_iommu.c
> +++ b/drivers/iommu/msm_iommu.c
> @@ -422,6 +422,8 @@ static int msm_iommu_attach_dev(struct iommu_domain *=
domain, struct device *dev,
> =20
>  	spin_lock_irqsave(&msm_iommu_lock, flags);
>  	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
> +		int num;
> +
>  		master =3D find_master_for_dev(iommu, dev);
>  		if (!master)
>  			continue;
> @@ -433,15 +435,15 @@ static int msm_iommu_attach_dev(struct iommu_domain=
 *domain, struct device *dev,
>  		if (master->num) {
>  			dev_err(dev, "domain already attached");
>  			ret =3D -EEXIST;
> -			goto fail;
> +			goto fail_disable;
>  		}
> =20
> -		master->num =3D msm_iommu_alloc_ctx(iommu->context_map,
> -						  0, iommu->ncb);
> -		if (IS_ERR_VALUE(master->num)) {
> -			ret =3D -ENODEV;
> -			goto fail;
> +		num =3D msm_iommu_alloc_ctx(iommu->context_map, 0, iommu->ncb);
> +		if (num < 0) {
> +			ret =3D num;
> +			goto fail_disable;
>  		}
> +		master->num =3D num;
> =20
>  		config_mids(iommu, master);
>  		__program_context(iommu->base, master->num, priv);
> @@ -449,6 +451,12 @@ static int msm_iommu_attach_dev(struct iommu_domain =
*domain, struct device *dev,
>  		list_add(&iommu->dom_node, &priv->list_attached);
>  	}
> =20
> +	spin_unlock_irqrestore(&msm_iommu_lock, flags);
> +
> +	return 0;
> +
> +fail_disable:
> +	__disable_clocks(iommu);
>  fail:
>  	spin_unlock_irqrestore(&msm_iommu_lock, flags);

[Severity: Medium]
Should fail_disable and fail also roll back IOMMUs attached in earlier
iterations of the qcom_iommu_devices loop?

Devices such as mdp and gpu on APQ8064 span multiple IOMMUs.  If a second
or later IOMMU fails (for example, msm_iommu_alloc_ctx() returns -ENOSPC),
earlier IOMMUs stay linked on priv->list_attached with their context_map
bit set, master->num populated, and hardware context banks enabled.

Because __iommu_group_set_domain_internal() does not detach a device after
attach_dev() fails, callers like msm_iommu_new() immediately call
iommu_domain_free(), which frees priv and its page tables while the
earlier IOMMU's context bank is still active and its dom_node is dangling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-fix-qcom-s=
mmu-v3-0-66f5809aaf3d@oss.qualcomm.com?part=3D5
