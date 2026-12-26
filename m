Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286260;
	b=vPsTXeex/EK1y/3YX+KQqyHwDGDtzzGL7dthJ9r+RkTNIqFBJGgfWsPLKD4YLeYbHkE2
	 /4qYfkdO9Fe2DJ3p5za/V2lHV0XakSjYNP82w1XRdkha4jdBKOr3ThF5zEA2/XchHL5ss
	 /o0FDuqJKWO0uPxLmr9MnYOT5vptyEGCm3mEe4FJ/wsJuxbjid8/xWbkEbDwxn2gnfAf0
	 zfB7CNyuII5uRp9kxAhdw0kF01B5hEOmQWv6L7xSa+il2vUlbZLXGS5VNMBtUju7L/qcn
	 xWaX9uGZUK2DEf3ZtbyfjnJNWi9RP3clQci1vr+EPIKv9h+5AKPZ8vd9Ls6mZe3uosg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286260;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lV8uzOFCPZveIl/Ive9POEhofi6e/ZWXjkKV0JJdHeU=;
	b=cbEPjdrCTujxYF5tk1tk2R0PvCRRMy26h1vT/hR9sXD7GbjfmVEZi9BlOnsg9WpZNXs7
	 i3AFThrp4suOdD4OCqa3JlYmB9naHllMTQ6vSFJut3wyDHtge8naX3P/03r31T/bIoVH+
	 1SeYujRYNlfIJ1DV2HnEP4VJux6YUAcPSD5DcW0ZDVR2sRtLXETNe7WDZ5HXIk1BfLNfs
	 aS8iZYSMH11kWbJXuHIDbahFk7mh9/kZqDa4vvX/coafGd3YseprxRdBE1jFdB2ABJFjI
	 GkOMljl393znDdrKtiP3Asp0gej6exFMwGMkPHPJp4h6J5yLyMVXbmo3Ca04sAXfofw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QwK3d2zc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45023606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 11:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QwK3d2zc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C78B11F000D9;
	Sat, 26 Dec 2026 11:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798286259;
	bh=lV8uzOFCPZveIl/Ive9POEhofi6e/ZWXjkKV0JJdHeU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QwK3d2zco46eM6ov97P11dSJLOAv5d5ZlhhM2hvTz9T1zAIm82lp2AV8KqB95z6NR
	 WiGFIq29/P+H9U9wxaccEb5+G4rx+Rj8TB3qqtXg20yNK0M1C5soS2M50J+R546aDU
	 GmHMNJwwiLQbf4u3PXkya9aqnl8xv3nUBqNMvivhwpBb2WOTB2+F1G0EUNFz0rYZvH
	 BMd/oPBMf97CeIbyzX2FSX85569yTLFvD14Dvkgm7s1sRWdjZnMdjqXIuBR2xCDBZV
	 V6JiuPV7vWT4te+ciwU1UEcl0vXwHGW5ySu2XtSSUv/TnKCnYNhIb8w1Ab+hMjKuB0
	 hLrtpItWYPWtg==
Message-ID: <sashiko-outbox-288878@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] bus: mhi: host: Fix doorbell offset bounds checks
 in mhi_init_mmio()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-bus-mhi-host-bounds-v1-2-d08d61eb9237@gmail.com>
References: <20261226-bus-mhi-host-bounds-v1-0-d08d61eb9237@gmail.com>
 <20261226-bus-mhi-host-bounds-v1-2-d08d61eb9237@gmail.com>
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
Date: Sat, 26 Dec 2026 11:57:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bus: mhi: missing Fixes trailers for mhi_init_mmio()
  bounds-check fixes
--

commit b8f236641033622472681c66e4b954394676ccf9
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

> bus: mhi: host: Fix doorbell offset bounds checks in mhi_init_mmio()
>
> The CHDBOFF and ERDBOFF range checks in mhi_init_mmio() have several
> issues:
>
> 1. Both subtract the required table size from mhi_cntrl->reg_len without
>    checking that reg_len is large enough, causing unsigned underflow
>    (and bogus limit values in dev_err()) when reg_len is smaller than
>    the doorbell region.
> 2. CHDBOFF reserves only 8 * MHI_DEV_WAKE_DB bytes, missing the 8 bytes
>    written to mhi_cntrl->wake_db itself (at index MHI_DEV_WAKE_DB =3D 127)
>    by mhi_write_db(), which accesses offsets +0 and +4. A value such as
>    reg_len - 8 * 127 - 4 passes the check and writes past reg_len. It
>    also does not cover channel doorbells beyond index 127 if max_chan
>    exceeds MHI_DEV_WAKE_DB + 1.
> 3. Both checks use >=3D instead of >, rejecting a valid exact-fit offset
>    where val =3D=3D reg_len - db_size.
> 4. 8 * mhi_cntrl->total_ev_rings performs 32-bit unsigned multiplication
>    before widening to size_t.
> 5. Both doorbell setup loops increment the 32-bit u32 val directly by 8.
>    When reg_len exceeds 4 GiB and val is close to U32_MAX, val +=3D 8 wra=
ps
>    around instead of advancing past base + val.
>
> Compute db_size in u64 using 8ULL, cover max(max_chan,
> MHI_DEV_WAKE_DB + 1) slots for CHDBOFF, verify db_size <=3D reg_len
> before subtracting, allow the exact-fit boundary with >, and walk the
> channel and event ring doorbell registers with a void __iomem *db_addr
> cursor instead of mutating u32 val.
>
> All four in-tree MHI host drivers (pci_generic, ath11k, ath12k/wifi7,
> and qaic) use max_channels <=3D 128, so the stricter CHDBOFF size does
> not affect existing hardware configurations.
>
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

[Severity: Low]
This fixes the CHDBOFF/ERDBOFF range checks and the u32 val +=3D 8 doorbell
loop wraparound in mhi_init_mmio().  Should this include:

  Fixes: 6a0c637bfee6 ("bus: mhi: host: Range check CHDBOFF and ERDBOFF")
  Fixes: 6cd330ae76ff ("bus: mhi: core: Add support for ringing channel/eve=
nt ring doorbells")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-bus-mhi-ho=
st-bounds-v1-0-d08d61eb9237@gmail.com?part=3D2
