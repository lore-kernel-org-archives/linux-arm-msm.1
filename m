Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230051;
	b=hdrS2ILrzFi48zy3DYks9ze24PJJ+O9V8FiIoGivxjFiMOUiwiX6QWPvHzIrrrWgLXdh
	 ziBxlwaa5gv7iJ8VqfEtDDRb/s9yeqiOWSy46xVavwAkU7cyvc0Sfqv9K6J0KKdA8igf+
	 0lSHMhTonATVIF78/zln2UiHfi1OGiULkjk3j+ouR9eHwQCzYjBPFFgmt43spS0Bzm4Yt
	 fBDGP24xh2ZUhjnUQVWUbSuUe6odzguDow8NtptbCuP7iLrrjxBcyIIqqYKBtt9wSbbo1
	 5UpescV+QrUfErU34kWbN5CEq4AuP69e5C8utgKHc0+kN7zICQsump0RdC5sALyu6mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230051;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=mpNi9/BzhBtnbzcKW5E8sWEKjgG7pz00JhmuaYMJBnY=;
	b=FlFICpTZkDu9LJahtNRHoktorylL3fTn1YR7iqBeCQMvmGJH761VwoRL8eL2KnKZoiHJ
	 OpQNSFGOz8pnfG9pa+jtLfa3JGzIPp0FCDa8Lkeh99naU0HaULwuPeG8DHJ8R2289f/o8
	 knY66KP3nuFF8YysOaR+JXDvnqVq4geMyKCLOffEal7lZ1tLrUVLX+EIxPtPn9/FXjDVQ
	 f6ZfIMgNB2boW3UqcoV1vLuDMgL3fd29vKzb1GSb1VBQjlzU/+LnMKtZMrkomG8OnVrX0
	 4cf4D5VOMdFhrjq9zQUPD2WP603nCkAhdV9FmYqYTrqf1WszgmzefWONXT3sziNAQIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=uA62VcB7;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACEBC606A335
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 16:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACEBC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=uA62VcB7
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261202164728euoutp02bcb880a212d16d4a8b9a36eb98a5c61e~tfbZxkpj11884918849euoutp02U
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 16:47:28 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261202164728euoutp02bcb880a212d16d4a8b9a36eb98a5c61e~tfbZxkpj11884918849euoutp02U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796230048;
	bh=mpNi9/BzhBtnbzcKW5E8sWEKjgG7pz00JhmuaYMJBnY=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=uA62VcB77PBHiKM2PDg45oq8idEi4SYAb+CQEbgQyGjAIX6YZPx4C+FFUF6FMVjLX
	 3gF5x4cB6vDKjsz5ebKLNx4OGjViSRb478e9md7AQbpCXsdizHc4R8tzoO3TIyIF9/
	 N0ZwOaF5hviMtKJgJNf2EbFn8Hg3pQ3XnNdkmu+Y=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202164728eucas1p215d92994d3fe9c45b973bad4581014e3~tfbZY8z2b3228332283eucas1p24;
	Wed,  2 Dec 2026 16:47:28 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202164726eusmtip2b2f13d1a0d2fdf62c64029b672f82ffa~tfbXcN3ZC2308323083eusmtip2t;
	Wed,  2 Dec 2026 16:47:26 +0000 (GMT)
Message-ID: <26a76b1a-18df-4321-9b51-f09db3bd5624@samsung.com>
Date: Wed, 2 Dec 2026 17:47:25 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 1/4] media: venus: use dma_iova_size() to check the
 reserved IOVA size
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Bryan O'Donoghue <bod@kernel.org>, Vikash Garodia
	<vikash.garodia@oss.qualcomm.com>, iommu@lists.linux.dev,
	linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org, Robin Murphy
	<robin.murphy@arm.com>, Joerg Roedel <joro@8bytes.org>, Will Deacon
	<will@kernel.org>, Leon Romanovsky <leon@kernel.org>, Sibi Sankar
	<sibi.sankar@oss.qualcomm.com>, Honglei Huang <honghuan@amd.com>,
	prakash.gupta@oss.qualcomm.com, Alex Williamson <alex@shazbot.org>, Dikshita
	Agarwal <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar
	<abhinav.kumar@linux.dev>, Mauro Carvalho Chehab <mchehab@kernel.org>, Hans
	Verkuil <hverkuil+cisco@kernel.org>, stable@vger.kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261202153839.GD868208@nvidia.com>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261202164728eucas1p215d92994d3fe9c45b973bad4581014e3
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202153849eucas1p1b7e0b36314bf67a03c66d92e1e6cc495
X-EPHeader: CA
X-CMS-RootMailID: 20261202153849eucas1p1b7e0b36314bf67a03c66d92e1e6cc495
References: <20261127115849.2780625-2-m.szyprowski@samsung.com>
	<nohVXMHveO5nQuD8sOn0QoENkIUC-GQzMCh8HTX6v2eezbtW6OM5gX5JwJ7_MSwfWj3bC4Zmfz1CrxTDKJeFGg==@protonmail.internalid>
	<20261127142912.GK114472@nvidia.com>
	<dcc8689e-41bc-4a18-87fc-2fa76e11eab1@kernel.org>
	<20261127172626.GQ114472@nvidia.com>
	<jk8KC4TbYLfUJ3WnOhkB8TdJYegz6BL9hXHNDJ-BDxox8Z7CgeESIHpc_5o0pQXOtc1k7LyPXk0xM2kNM9YcrA==@protonmail.internalid>
	<0b76ccad-877d-41b9-a7a6-02266a7bfd56@oss.qualcomm.com>
	<21a54a2a-9df8-49c7-a7a2-e0cadd075270@kernel.org>
	<20261130195457.GW114472@nvidia.com>
	<e656d896-e59f-4f49-a7a7-91e702d77e88@samsung.com>
	<CGME20261202153849eucas1p1b7e0b36314bf67a03c66d92e1e6cc495@eucas1p1.samsung.com>
	<20261202153839.GD868208@nvidia.com>

On 02.12.2026 16:38, Jason Gunthorpe wrote:
> On Wed, Dec 02, 2026 at 04:16:18PM +0100, Marek Szyprowski wrote:
>
>>>>         /*
>>>>          * We're using some static addresses that are not accessible by VDE
>>>>          * to trap invalid memory accesses.
>>>>          */
>>>>         shift = iova_shift(&vde->iova);
>>>>         iova = reserve_iova(&vde->iova, 0x60000000 >> shift,
>>>>                             0x70000000 >> shift);
>>> Is this HW or software that is motivating this carve out? I was never
>>> clear on that..
>> If I got it right, the addresses below 600M have special meaning for the hw,
>> so it is the driver role to avoid putting generic buffers there. IMHO it is
>> not strictly a HW limitation and I'm not sure if the early mentioned
>> device-tree based approach is the right way of solving this.
> Is it a special meaning the driver setup and programmed in or a
> special meaning hard wired into the HW

Such limits are rather wired into the HW...

> And what is the special meaning anyhow?
Commit 953439251b59 ("media: venus: Fix iova allocation from restrict region")
gives very cryptic explanation:

 +-----------------------------------------------------------+
 | non-pixel stream addressable range (600 MB - 3.5 GB)      |
 | 0x25800000 - 0xe0000000                                   |
 +-----------------------------------------------------------+
 | pixel stream addressable range (0 - 3.5 GB)               |
 | 0x00000000 - 0xe0000000                                   |
 +-----------------------------------------------------------+

Whatever the 'non-pixel stream' means. BTW, this also shows that the upper 0.5GB
of IOVA space is also not supported by this device. What if the buffer lands
there?

IMHO allowing the drivers to mark some IOVA space as reserved (for whatever reasons)
would let us cleanly support such weird cases (it would also cover my case of legacy
Exynos drivers, which have very limited IOVA address space; it must not start
at 0, so it was not possible to limit it via dma_mask).

> Answering those questions will be important if asking Robin to add a
> reserved allocation to dma-iommu.c
>
> Who builds HW that should work with Linux and gives special meaning to
> IOVA anyhow :( :(
Its not that uncommon in multimedia integrated peripherals world, I already saw
it a few times in other IPs.

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

