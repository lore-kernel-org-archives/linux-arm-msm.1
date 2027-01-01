Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832167;
	b=WiGqDWWaJD4TrjtUtPII4Ln2wssWOiOZMqMHklprIh9mNmHdN8NgymA/lhOwn2jb/Kdu
	 IBzSsSqVmi4LarEtSpbfyoKo8S0vj3+R6FB4aGZeyjPYefDpXt/rBxpuiPgoAd7/ac/+8
	 R7VW7LE99BflfPbvJAxG/hyca3GLB3a1cHF5Ey/M29h0FRm+ni5LPxwd1R97uazVoJbHK
	 5Wz3LEhgc2u5TzGBS+5YCelPJEeC8aunWi3y0KP2j1GvLUVqrE3BRM2T2vqrIlL82e6He
	 fXlGPTHEai7ht3Cb9/nNeb149wHkkZjo+ThgAQOrUiih+XnKB+64BRZcftce7aXVGFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832167;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k69BXlhn8is1nGGsI4yiQELt+KPCtwV8sdSh3pl11/E=;
	b=wyiraVydIwnHc4dIkMNo3OEBxocgv30TTebp6C1xIlgyvxpkwvm8s3BvNd4dy3t0/99q
	 zwbIeWea1RMFCnSBYOpvYXg+9r54UleDSfBqOzGEm6GkOvj8rDJRPmDMtJ3plqtctPgPN
	 3MzEnE/SKFmYGdmkbVHpMVBF4cFf0p9IWMBZRYOkjoatOBkk+ID7WAb4lNTu331UBXhkK
	 splgUrmjd/Z8W79Q4obU7Jv4GLmgpjgWjUnVyQSWg0w3vs8z2gAKFFMEGqO7zh0NkoR5W
	 B83+V4SPoDjtZBs1qXkWmk1qpryCio58e4a1zFIAnCZTAzynRpj+TLL/b/shDxKSQYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XvmDskqx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D799606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 19:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XvmDskqx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B74F1F000CA;
	Fri,  1 Jan 2027 19:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798832167;
	bh=k69BXlhn8is1nGGsI4yiQELt+KPCtwV8sdSh3pl11/E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XvmDskqxAKZ7253d1Wl97H/MqGwoU0Q0tHlMCZOpgpBcvpaho4o0hrKacyC9rfCUE
	 Bnb5RK90cT/M8KXQfsRz+nsIMPiYwtooibld21zWhqj1vtcAgD9RoCq8YcLTJEqDUM
	 RAljfeCeFIMmPXYTZr+KkUBgYmKpweRvu0aP9dVyhfFO2glDyShw+XkYMb8muoZZvT
	 VfxUtbYYfUlQ8kVz7i4dKfZJ9CLwrI+zlIyIQRD7wZ+e0TkQ/499IB9voKWz3Kg3If
	 Zf9QCInBKBXNc0qqcIU+P5uL/XGlIC8M4iT1WFqlPA0O+iLyDbP5iHfrlzVQd2GgUA
	 jy2w6hrM42B0g==
Message-ID: <sashiko-outbox-294978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] media: venus: core: reserve full CP IOVA region on
 HFI 3xx
Reply-To: sashiko-reviews@lists.linux.dev
To: "Edward Jessen" <edwardjessen@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20270101-venus-hfi3xx-v1-1-9d1590128219@gmail.com>
References: <20270101-venus-hfi3xx-v1-0-9d1590128219@gmail.com>
 <20270101-venus-hfi3xx-v1-1-9d1590128219@gmail.com>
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
Date: Fri, 01 Jan 2027 19:36:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: venus: IS_V3() guard in venus_probe() omits HFI 4xx
  cp_size IOVA range
- [Low] media: venus: missing Fixes trailer for commit 953439251b59
--

commit 13732b219e49e227138ffae6c55d138d904f2b62
Author: Edward Jessen <edwardjessen@gmail.com>

> media: venus: core: reserve full CP IOVA region on HFI 3xx
>
> On HFI 3xx platforms (e.g. SDM630/SDM660), core->res->cp_size can exceed
> VENUS_NP_RESERVE_IOVA_SIZE, leaving part of the protected region eligible
> for non-pixel IOVA allocations.
>
> Reserve max(core->res->cp_size, VENUS_NP_RESERVE_IOVA_SIZE) on IS_V3()
> so non-pixel buffers stay outside the protected IOVA range.
>
> Tested on Motorola Moto X4 (sdm630-motorola-payton, Venus 4.4 /
> VIDEO.VE.4.4-00060).
>
> Signed-off-by: Edward Jessen <edwardjessen@gmail.com>

[Severity: Low]
This fixes the hardcoded IOVA reservation size introduced in 953439251b59
("media: venus: Fix iova allocation from restrict region").  Should this
include:

  Fixes: 953439251b59 ("media: venus: Fix iova allocation from restrict reg=
ion")

> diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/pla=
tform/qcom/venus/core.c
> index ad10d9746d1da..f7716ad6eac1b 100644
> --- a/drivers/media/platform/qcom/venus/core.c
> +++ b/drivers/media/platform/qcom/venus/core.c
> @@ -473,6 +473,9 @@ static int venus_probe(struct platform_device *pdev)
>  	}
> =20
>  	ret =3D venus_reserve_iova_region(dev, &core->iova_state, VENUS_NP_RESE=
RVE_IOVA_START,
> +					IS_V3(core) ?
> +					max_t(unsigned long, core->res->cp_size,
> +					      VENUS_NP_RESERVE_IOVA_SIZE) :
>  					VENUS_NP_RESERVE_IOVA_SIZE);
>  	if (ret)
>  		goto err_core_put;

[Severity: Medium]
Should the IS_V3(core) guard be dropped so HFI 4xx platforms also reserve
their full core->res->cp_size range?

In venus_boot(), qcom_scm_mem_protect_video_var() protects cp_size
whenever core->use_tz and res->cp_size are set, for all HFI versions.
On HFI 4xx, sdm845_res_v2, sc7180_res, and qcm2290_res set cp_size to
0x70800000, exceeding VENUS_NP_RESERVE_IOVA_SIZE (0x25800000) by 1200 MiB.

Leaving that gap unreserved lets non-secure DMA allocations (for example,
V4L2 buffers from /dev/video* sessions once the upper IOVA space fills or
fragments) land in the TrustZone-protected range, causing unhandled SMMU
faults and spontaneous reboots.

Every other resource table has cp_size set to 0 or
VENUS_NP_RESERVE_IOVA_SIZE, so dropping IS_V3(core) covers those HFI 4xx
platforms without changing the rest.  If non-TZ boards should skip the
cp_size reservation, this would need to run after venus_firmware_init().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-venus-hfi3=
xx-v1-0-9d1590128219@gmail.com?part=3D1
