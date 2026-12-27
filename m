Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383350;
	b=F21e6uPHw+G298w+EoaMmxQVTDWe2Jv/Y73r3GaVJy98YaNwYAf6Ll6wAJcpejzz96Aw
	 0ZGkN4UAtHqqn1B6q3wF0fHV62R0RtpRq9ExchPUStaXeaVTClYtrIYo77Kks9VIKYz5i
	 fhgoyeO9ettItQN6aV3tbp18L5pe46JV6+TWxewmt86uUMPy+OQcNJ3u2VQ74qGiQbOPe
	 31l9GFdZU/ZJm2gv/kO8RMUDMmVZvaVKxDA7V6iwAAJjjNlIF0PV5UpXSTp4M8nBPqszA
	 yuRpJS601aGv+nY55lT/u4lOQ+qPTNODbDZb2DZuvTLjG1Wx+P+oeIhqf+4wJdAaRkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383350;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MMVIe6ucUdZoPUkeFwiqXfo+FzXsvj4S2TPx9xIXVMI=;
	b=2wfro5JfnVAGVfuHztK3XzV0g4E0BuLKM0sDrDJPT8HqPm5sHST5ZxN8h0HcNHAPTHqJ
	 0lX4ZG64Jn7fohCBWn8j/yuBKE8Wfa8d4Kgsprf6/QBAFBvhM4g48cJYqBAOYTPXqGSaM
	 /NPpbTye57GJiBRggkI0Wmliot9fW5tl+fho6xCE6tUtbgMVLpCyqeUCusfbW4yInhSf+
	 bSRSDHHMg3LMiJNG9CrDolp/G8ABnutoYHqjmElWbbEMP1SR8hta2gqEVT1jrSq/QdF7w
	 GeOhBtp4UdP1IJ2JaM9B5snWg/EQgcei0QVsRJuQOzK4XEsrIJYhDzL0VNMFZUF3WKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4iZcGnF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81308606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 14:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4iZcGnF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A7DC1F000D9;
	Sun, 27 Dec 2026 14:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798383350;
	bh=MMVIe6ucUdZoPUkeFwiqXfo+FzXsvj4S2TPx9xIXVMI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L4iZcGnFCGLa8MKwSYVVATpJOhEmHDAshHWB36Csm5XDhjgiL7L3j2mEd6ixaGs39
	 2jyhgkpkR80sG/euh6IMheXx+mOiKr+dAptHjgs+94HtAfyg0uKPZLuxzvoSpVlIuZ
	 /LOheeO6knHr1oHZTb9tJSZg8Qmel/5ae3roBQjP3Kh91BU4VtkzuKLMFMrfwwM0cT
	 2M+HrA9U1NSAZfKJRUpWP6jQwNseptyfCNqTq5wNwB/YKxddCYT6IUGTsWFSSoLhLw
	 SKL0vH61J8HqvN/I4qegAjWBy8i0B80JUgpvt2uR/1a0AJx6QEYIjlq0zYAwmCUK7j
	 3jQvGQkyLkhog==
Message-ID: <sashiko-outbox-289610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] iommu/arm-smmu: do not clobber group with ungrouped
 SID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261227-qcom-iommu-dma-for-ipa2-v1-2-43b3a124f7bd@mainlining.org>
References: <20261227-qcom-iommu-dma-for-ipa2-v1-0-43b3a124f7bd@mainlining.org>
 <20261227-qcom-iommu-dma-for-ipa2-v1-2-43b3a124f7bd@mainlining.org>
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
Date: Sun, 27 Dec 2026 14:55:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] iommu/arm-smmu: early return in arm_smmu_device_group() leaves
  SIDs ungrouped
--

commit 29cbc0759b62ef5788bab6070965b36893fe99f4
Author: Nickolay Goppen <setotau@mainlining.org>

iommu/arm-smmu: do not clobber group with ungrouped SID

This commit updates arm_smmu_device_group() to only assign group when
smmu->s2crs[idx].group is non-NULL, preventing an ungrouped stream ID
from overwriting a previously found group.

> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/ar=
m-smmu/arm-smmu.c
> index d233781dfa227..f96a6d12d58a3 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
> @@ -1544,7 +1544,14 @@ static struct iommu_group *arm_smmu_device_group(s=
truct device *dev)
>  			return ERR_PTR(-EINVAL);
>  		}
> =20
> -		group =3D smmu->s2crs[idx].group;
> +		/* Do not clobber a found group with NULL from an
> +		 * ungrouped stream ID: a device with one grouped and
> +		 * one ungrouped SID would otherwise lose its group
> +		 * and get a second one, reprogamming the shared
> +		 * context bank.
> +		 */
> +		if (smmu->s2crs[idx].group)
> +			group =3D smmu->s2crs[idx].group;
>  	}
> =20
>  	if (group) {

[Severity: High]
Does the early return in the if (group) block still leave ungrouped
stream IDs with smmu->s2crs[idx].group set to NULL?

When a device has a grouped stream ID (SID1 in G1) followed by an
ungrouped one (SID2), preserving group sends it into the early return
after the loop.  That skips the loop at the end of
arm_smmu_device_group() that records smmu->s2crs[idx].group =3D group.

A subsequent device probing with SID2 then sees NULL and allocates a
second group G2.  Attaching G2's domain via arm_smmu_master_install_s2crs()
overwrites the shared S2CR out from under G1 without any common lock
between G1 and G2, breaking DMA isolation and introducing a data race.

If that second device is later removed, arm_smmu_free_sme() leaves
smmu->s2crs[idx].group pointing to G2 because the first device still
holds a reference count on the S2CR, while __iommu_group_remove_device()
frees G2, causing a use-after-free on the next probe of SID2.

Taking the reference in the if (group) branch with iommu_group_ref_get()
and moving the new-group allocation into an else branch lets both paths
fall through to populate smmu->s2crs[idx].group for all of the device's
stream IDs before unlocking.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-qcom-iommu=
-dma-for-ipa2-v1-0-43b3a124f7bd@mainlining.org?part=3D2
