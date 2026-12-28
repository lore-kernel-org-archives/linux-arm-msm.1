Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475975;
	b=xyF8+bvUXMaYbg3zKsKP5Crzhl/qrbXrsop7+FMgbVp13W8nz0Zu6ovTLj2c/4E40olE
	 cyOLHgFeemBzRWnsYeYS1KBPb2FnWCqmr13rQRhZrcT/91kZUSVNwvVoMY1P6TGtvVmwZ
	 SAGMVbJfjEtCF+XOOGzk9PAJiej1IQJndQCfEN8h2s9m0nbNRSb456TwizD8M8qZecdQ7
	 j3r/MveoB/5igXPxmFiS1LfVbd1VrvZD+rYhYPQoj/X79811HmN2/rxYC0x5W3wSkSjWM
	 M9ZPJORo+LXIvajX+wQkhgsbDftonPw8lRSkgnzmUWR+o+9Argqz4wH3NPFImuRiA4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475975;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=psw8f24ekmhyzXcdg68pJhGONM383ypynDUF45+AvQw=;
	b=1IJ57xWEzQwQJu5I+HLqLBgSeEptI61V95Vs4YkE7+rQsZUwCZ1BNPpfYBjUj8Ni/s6O
	 Kbpgs1AG4tepULyqFSzXyENuMV121BdXkvNNnVmvUGy7hsa44TepujulQrTaC4mzreWPo
	 obE/BapjDXy/L/jtirU+GX0/s969yOc61uQH3CtwxdzNwgr3AIFCD+fLFpwq0BA3EMo5Q
	 N/rpTP5Ap0ob/I2nTh0ZbxcdYbhMyt68L43MVVgKE735935ApauQXB3eCWpwDmEkRW0Sr
	 BYoah1F58EjxQTGmBJMuemN+n4NiNTAiPLeFTts7d/FHmT/2diQevHv6g9z6oJ6gyCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rjnxwr85;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8941D606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 16:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rjnxwr85
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0048B1F000D9;
	Mon, 28 Dec 2026 16:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798475975;
	bh=psw8f24ekmhyzXcdg68pJhGONM383ypynDUF45+AvQw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rjnxwr85HH+CBL+m5CvQUPP5RcL4VbmmZLjIDVbRhMBNa2j9rMWgYRdeD1GwMuwwT
	 Uw8+9IWqYnDyjOQ5S0qC/WI533h1nVqxPC03paOXbWqgxe2drDCkzvIgWozo8yED4G
	 fvocSlnDtBTVF6qtzjp4HThLfZZcZg+fOcjO8CeXcLDAOxa5RY5O6YmsbzqAfKViwU
	 MZq+q0t/l4MhkPdtj5URJ8rdSdUrtDw3YCeSt/es1vrhfHMjNGPUdEIddLrzm7wuOG
	 42XFoEuS2nCI1YZNrCMkie5HRkcUo/zjGGIdcxqUuC9cqYABQjU09wrEl+lElQq1xQ
	 +dCRNLdnvezOQ==
Message-ID: <sashiko-outbox-290620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] wifi: ath11k: use kvmalloc() for the TX
 completion status
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261228162728.6696-1-riverzhou2000@163.com>
References: <river-v2-10-wireless-cover-20261228@163.com>
 <20261228162728.6696-1-riverzhou2000@163.com>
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
Date: Mon, 28 Dec 2026 16:39:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] wifi: ath11k: commit message omits ath11k_dp_alloc() error-path
  leak fix
- [Low] wifi: ath11k: missing Fixes trailer for ath11k_dp_alloc() fix
--

commit 53d7a9a1978a078e495295a84daab54b2e947957
Author: River Zhou <riverzhou2000@163.com>

> wifi: ath11k: use kvmalloc() for the TX completion status
>
> Signed-off-by: River Zhou <riverzhou2000@163.com>

[Severity: Low]
This fixes both the 1 MiB kmalloc() allocation failure under memory
fragmentation and the partial-failure leak in ath11k_dp_alloc() introduced
by commit d0998eb84ed3 ("ath11k: optimise ath11k_dp_tx_completion_handler").
Should this include:

  Fixes: d0998eb84ed3 ("ath11k: optimise ath11k_dp_tx_completion_handler")

> diff --git a/drivers/net/wireless/ath/ath11k/dp.c b/drivers/net/wireless/=
ath/ath11k/dp.c
> index be65d73b904b6..45602ec2dce63 100644
> --- a/drivers/net/wireless/ath/ath11k/dp.c
> +++ b/drivers/net/wireless/ath/ath11k/dp.c

[ ... ]

> @@ -1093,10 +1093,10 @@ int ath11k_dp_alloc(struct ath11k_base *ab)
>
>  		dp->tx_ring[i].tx_status_head =3D 0;
>  		dp->tx_ring[i].tx_status_tail =3D DP_TX_COMP_RING_SIZE - 1;
> -		dp->tx_ring[i].tx_status =3D kmalloc(size, GFP_KERNEL);
> +		dp->tx_ring[i].tx_status =3D kvmalloc(size, GFP_KERNEL);
>  		if (!dp->tx_ring[i].tx_status) {
>  			ret =3D -ENOMEM;
> -			goto fail_cmn_srng_cleanup;
> +			goto fail_tx_status;
>  		}
>  	}
>
> @@ -1107,7 +1107,14 @@ int ath11k_dp_alloc(struct ath11k_base *ab)
>
>  	return 0;
>
> -fail_cmn_srng_cleanup:
> +fail_tx_status:
> +	while (i >=3D 0) {
> +		idr_destroy(&dp->tx_ring[i].txbuf_idr);
> +		kvfree(dp->tx_ring[i].tx_status);
> +		dp->tx_ring[i].tx_status =3D NULL;
> +		i--;
> +	}
> +
>  	ath11k_dp_srng_common_cleanup(ab);
>
>  fail_link_desc_cleanup:

[Severity: Low]
Should the commit message also describe this fail_tx_status unwind path, or
should it be a separate commit?  Beyond switching to kvmalloc(), this fixes
a pre-existing leak of earlier dp->tx_ring[].tx_status buffers and missing
idr_destroy() cleanup when allocation fails mid-loop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/river-v2-10-wireles=
s-cover-20261228@163.com?part=3D2
