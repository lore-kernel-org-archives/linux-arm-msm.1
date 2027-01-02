Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798860703;
	b=vKgMOJi+Y/XfKhDGdF3Qcf9csfhf5s3urWFbekvNf6icKBPo+OvX7KIPIPzmAOY68a/v
	 wUVCkg99yXMA8tin3x4ZvA8JYvYLSMCclLw8D1VZem4bnM1M4nhbTAF0yLpukaKzPZ6LV
	 Qi/HQ6jzRZfrSxd8LzKmIAvAviEelaryRBeJEsXMA4T1czdEZBaJjBoFx6zLTpd4xoSLK
	 GO6wo2xtl0ZYPMHRJpJ7xMJrxEnwb2DiOGFBZXgivRvJy8DejmLBsVMEOujZ1NoXV5RXF
	 Iqf/LXliHAh3ftxwgG2J5f6DKdEOW40b2djBINd38xxcNRdkQEczRCXoX8ljRYsRQ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798860703;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eW3Sv4QDNxKbfoLzsyZ246J+68RaQZRVDwbRIazxJ0k=;
	b=HcYTftA175PPXelMc7aqNkVIU75b0j2xco8jZ/yDHD4m3rSRC9UGjpywYZIhEaCehFQP
	 uZopuQ9ef+rOEw3UHanEbLkpVNIkkkLUkWTcqQkR4SmHxVTaMIAR/pSjxkeTwH+NIMvW1
	 Qrq2nKcf1J0LxMVIKSLQmRVAspcIbbdp3Cp2CFHHl9f8AJ7Swv9BgvBG3334i39jvSDZe
	 aZf9E4AxrqnwjvkfblsO7LqS52OUzsW18zK/nY/K/CHg0yUO5KbafWcd3rBwQXww57yoj
	 Pa//vTkqfOMb8s3ey1SjPDK6YtONaVTPjNM+OUnEB6yvOWno965fVY1tsXzAAnfTEOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WL1DtZhJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D6D606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 03:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WL1DtZhJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D28DE1F000C4;
	Sat,  2 Jan 2027 03:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798860703;
	bh=eW3Sv4QDNxKbfoLzsyZ246J+68RaQZRVDwbRIazxJ0k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WL1DtZhJZBeNcRpJeI3y/T8NbehwOaz8DR4+3qluCW1Key3JGcBohUJ5GV8GYJxct
	 5MZ0ZdjsYRmowoRpDyxzJcnA+0QeA4jZ4El6GDftGq0eiOQuK88l3v6BLkuJi+S6YC
	 SV49HOZTnAeKbmXNuVhCpwCWjxT/HFfPRIfWDPzXE/IpA+z5JXjTgQZ5cU4BZWv6a5
	 T3FgWihC2824HzPBJQ8P6n4Xeboeb7F6Z3j1ZtE2TzmnZ0CMgQk2wRuHRcgesCehif
	 JiLlwzneucc3TufaXK+gUde/NTwdqGnIVR3PuI6y6eUvT3QUMuwa2/VIhE5VxTkSzQ
	 wpE3zIFhrVzVg==
Message-ID: <sashiko-outbox-295154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] media: venus: core: reserve full CP IOVA region
Reply-To: sashiko-reviews@lists.linux.dev
To: "Edward Jessen" <edwardjessen@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20270101-venus-hfi3xx-v2-1-1e6b1c03d339@gmail.com>
References: <20270101-venus-hfi3xx-v2-0-1e6b1c03d339@gmail.com>
 <20270101-venus-hfi3xx-v2-1-1e6b1c03d339@gmail.com>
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
Date: Sat, 02 Jan 2027 03:31:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: venus: unconditionally reserve cp_size IOVA on non-TZ
  SC7180 boards
--

commit 9dc78c5d2e8bc44f710ee482ea1ac3adc8d5bacf
Author: Edward Jessen <edwardjessen@gmail.com>

media: venus: core: reserve full CP IOVA region

This commit changes venus_probe() to reserve max_t(unsigned long,
core->res->cp_size, VENUS_NP_RESERVE_IOVA_SIZE) instead of
VENUS_NP_RESERVE_IOVA_SIZE so that the full TrustZone-protected CP range
is excluded from DMA IOVA allocations.

> diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/pla=
tform/qcom/venus/core.c
> index ad10d9746d1da..e398fef96ab2b 100644
> --- a/drivers/media/platform/qcom/venus/core.c
> +++ b/drivers/media/platform/qcom/venus/core.c
> @@ -473,7 +473,8 @@ static int venus_probe(struct platform_device *pdev)
>  	}
> =20
>  	ret =3D venus_reserve_iova_region(dev, &core->iova_state, VENUS_NP_RESE=
RVE_IOVA_START,
> -					VENUS_NP_RESERVE_IOVA_SIZE);
> +					max_t(unsigned long, core->res->cp_size,
> +					      VENUS_NP_RESERVE_IOVA_SIZE));
>  	if (ret)
>  		goto err_core_put;

[Severity: Medium]
Does reserving core->res->cp_size unconditionally shrink usable DMA IOVA
space on non-TZ SC7180 boards?

venus_boot() only protects res->cp_size via TrustZone when core->use_tz
is true, which venus_firmware_init() sets only if the venus DT node has
no video-firmware child.  Non-TZ SC7180 boards such as sc7180-trogdor
define a video-firmware child node, so core->use_tz stays false.

Because sc7180_res sets cp_size to 0x70800000 (1800 MiB) of a 3584 MiB
DMA window, this discards 1200 MiB (40%) of usable IOVA space compared
to VENUS_NP_RESERVE_IOVA_SIZE (600 MiB), hitting ENOMEM and
alloc_iova_fast() rcache flushes earlier under multi-instance workloads.

Could this check for the video-firmware child node, or reserve the extra
cp_size range only when core->use_tz is true?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-venus-hfi3=
xx-v2-0-1e6b1c03d339@gmail.com?part=3D1
