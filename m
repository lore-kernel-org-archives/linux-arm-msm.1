Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159823;
	b=LKCPoTKXOSN/Vj6Wt5WkgySFFupVEQteEpgqHAXbaueilKB4CtYD5O20n7BTp1JZY4Aa
	 3jzOtWh/WWA+pwAxzPcueqXQXidcoQFuzf39bNZuRtpiNZGbeR/6fR+rze8wWG/2+hwU6
	 gp9VZEK1psvq/Pzt8D3Xh5F625jS11PFFQvBLkRCcmgEKYBLSV21O9HOegkcP+8jSQFeB
	 Dlnnej/yjKMoLWyVbepuBrcwx/fp385FSoVOIyNOiK/bXcdxPd5EeVfDoupQVc8q9+cwe
	 BwtRjr8SxCN/GwhBBePrwqoEh4zFC3OZ9bhlnxo55qvuomNviNEaYYT1ozBcyM0KOBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xyCAupxF3j7ojMaMnDsDIa/nQtuwHf2gSefkmm/bJa8=;
	b=OizSXQkQNjuuDpebUYog2tyAkFl1HpDl3xYSooIdl7Grb/Jt9M346IRj9mwsQ7G/2vQn
	 cXeuKCTDWrO5ch+uxCw0lFOUEy9Z7ELmtd0ZxXC0Kq4RQxw1DL7wRsKfE8AiB3IBbhBZQ
	 G/VSOF+REmkaKil0vYD+hsvyH4iF8srZ623VtGwrZo+kN34X40VI4FRP6m3x3+trOMZgu
	 jDc9siCO5iADvwDylnBOYWXsrV0bRfihEvDceD3UrD8IMItJTay6szQ+EBxpRVxvkgZwj
	 mhym/FnmS4evxNo5iZGd9YwTfI43oFkExcpEMvxlWDYA1uKm4uExXlHkWY8pvQ4/N3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V7GFtdbf;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44499606A32C
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 11:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44499606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V7GFtdbf
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so4003145e9.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 03:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797159822; x=1797764622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xyCAupxF3j7ojMaMnDsDIa/nQtuwHf2gSefkmm/bJa8=;
        b=V7GFtdbfSoUxjumh8y6sDkYKBMuRxyKW339KHrEg/BJb2aqpR8N/FDDAzk4Z7OCAwt
         CvQRk2BtTVOSYmCLP32Y252ieWoSpQvWBcyE6C2bGKbI2Vanct7+UYar6qOwTevvj3NP
         mpLr/tNAd2ULcxTH25ru+9wtZVmp+Pu52HYDKVvYbU0z73m/r3GLnVsY8d5xpJT1EsWq
         agoabe1pUeQyk4BBigtbVo+mfOHkP0pyP+1OSby8HNzm1iNHj4OSAClX9m6yvHxYLvM7
         M5yK33Yt4qa7A74zotd8nYSQPPrcl9yAA3I27WkvXSRduaQRgpzOqPEj+X/2vtuV4ZgV
         IKaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159822; x=1797764622;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xyCAupxF3j7ojMaMnDsDIa/nQtuwHf2gSefkmm/bJa8=;
        b=sYYsKRTqZWcdx6pJsHRgDnwiAVhMaldo43KLmimKSklIhyqWV5jtRyym7fnmhQMogY
         0WhPRWQRMw2qeABAAYxKYdbXeuQWtcEQH1djIpEQBT/RRbjXDI1IAQxAwDStE4GOh18X
         MNEn5cGjtuU7i0hvf1DIusrZ5+MAxr1sshF9KBFloErAqyhtCMMB44vPxGHk+Go99MHv
         6NQdoIPLYoEKrkLXBv71AX5dMNoizNq9TW13i56pNM2qvgPUa4DxGb6+vIsUHCGAC3P8
         WuwwAHFgg8jRbB9Jc2TnIp+bAl7EEc1TjUrxAc+Lsm5cuInJdEIt2fe3ZSYBpXmk5Dgl
         XqWA==
X-Forwarded-Encrypted: i=1; AL+hErGGsoBkOLs+j0n7JVgXlWG54gYe9/xiarMvlOD1MauboYk4aNff0n93G7ZMbJzLonsPcnqOg4ZquWitGu2R@vger.kernel.org
X-Gm-Message-State: APuU4Z/qWNjYkwjYd+6hLol7e8EhtPoUm3Zrb/33uh01DvZH2KEtXFx+
	AbFzzmkyhcTRLbx1QdDHIqBxmlKDqkKnfrzAkIAKwiWRpl6XdVsBoAkKTDnt1x6CGnY=
X-Gm-Gg: AZFdTZdZRR8/cA1uIBxv07Ji/oEMByEoZATpzE4K65ru0ktBMn45Db7ty41AfYhpG1/
	NwQ+i7HaQOuCt/sKD4uh5Yk+O6y+r1cJcr0L6pmHQMivQNptaQwM5qyNVczyU1syPz2Y04MlzVt
	Kio0ooGT0ej75abHTnaUVokmA52zTLnBkJfo0viaQMe1LQxAIkCLBSsc1aYFkBJRY5ogQYnYNr3
	m9u2bwJn1FFWl/ZteilDOBUss1mLb2RwqEJrKgB8g7ux4bp6o0epzdSpawEyXoJncRX7GTbR462
	+RYoHyuHgeV/n75ULij7JeX2PkL8A8lD/I59idAhLAEkSUDNdX0jNu9qDnwLy6XY0OGwAKUg6hK
	M1JNWjaYodD9tzDFiZKMMB9Lb/ZP/VK5aqHg/eoezhKQPMgpTTschZsB2b0NSuDGCcoo5C2mgYA
	nj1oaC2xQSHTdIcJ7sLth+XcedEx4zrT+d5LSaLaFDcJ3SdN9hkYUnm3h9RKlxaS/ufQnt3T0Fx
	vTkhXnUFmTVKYmzyENvsiVFypRhFEu1C8mXlkuB55xmcnPfB9ZvNTJIFRpBVlkDk13y1sj5fGZQ
	liijAfjM+wLdE36Vo11XJuwJhphVbYONkr8UaOUMHAPGccaFL2W9GrrK+p4w/MM=
X-Received: by 2002:a05:600c:3e8c:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bc34d8421cmr71360315e9.34.1797159821590;
        Sun, 13 Dec 2026 03:03:41 -0800 (PST)
Received: from [192.168.0.167] ([109.76.11.222])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm198000085e9.15.2026.12.13.03.03.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 03:03:41 -0800 (PST)
Message-ID: <9cc62b68-e3ad-4997-8e60-a166e1529c68@linaro.org>
Date: Sun, 13 Dec 2026 11:03:40 +0000
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: qcom: camss: Revert to using sg buffers when IOMMU
 is available
To: Loic Poulain <loic.poulain@oss.qualcomm.com>, bod@kernel.org,
 Hans de Goede <johannes.goede@oss.qualcomm.com>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Allan Siriani <allan@fatecpompeia.edu.br>, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, David Heidelberg <david@ixit.cz>,
 Frank Li <Frank.Li@kernel.org>
References: <20261213-contig-buf-fix-v1-1-e9897aa25bad@kernel.org>
 <CAFEp6-27aHtC7JGcx7tp3tOGCuYTTs6DwCRxiQgrRS=gKcfEMA@mail.gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <CAFEp6-27aHtC7JGcx7tp3tOGCuYTTs6DwCRxiQgrRS=gKcfEMA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 13/12/2026 08:56, Loic Poulain wrote:
> HI Bryan,
> 
> Adding a few more people from the libcamera/framework teams, as I
> think their input and guidance would be valuable.
> 
> On Sun, Dec 13, 2026 at 2:35 AM <bod@kernel.org> wrote:
>>
>> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>>
>> A previous commit moved all of CAMSS buffers to use contiguous buffers.
>> This was done because on systems without IOMMU we need to guarantee that
>> addresses supplied to the upstream writing bus-master are physically
>> contiguous.
>>
>> The problem is contiguous buffers derived from vb2_dma_contig will also be
>> uncached. This causes a massive performance collapse on some older
>> platforms which wasn't immediately apparent on newer systems.
>>
>> Revert to the previous method where IOMMU is available. We want to retain
>> the fix for non-IOMMU systems as the over-run is definitely a bug, but for
>> systems with an IOMMU which is literally every system since aarch64 we want
>> to keep the existing cached buffers since the IOMMU handles physically
>> discontiguous buffers.
> 
> That's not quite accurate. vb2_dma_contig_memops does not imply
> physically contiguous memory, it implies DMA-contiguous memory,
> physically contiguous without an IOMMU, IOVA-contiguous with one.

For a system with no IOMMU it is obviously physically contiguous, anyway.

> 
> vb2_dma_sg_memops, on the other hand, gives *no* contiguity guarantee
> at all, it is up to the device to handle the individual segments.
> Our hardware can't, which is also why this patch only programs
> sg_dma_address(sgt->sgl) and hopes the rest follows.

But we are disjuncting on has_iommu i.e. going back to the previous 
behaviour.

IOMMUless systems are the corner case before 2015. When we have an IOMMU 
none of this churn is required.

> 
> For MMAP buffers iommu_dma_map_sg() happens to produce a
> single IOVA range, but nothing enforces it, and for imported DMABUF
> there is no contiguity check at all... So a write engine may write in
> unassigned memory past the first segment, which I agree is not fatal
> for the host in IOMMU case (still a bug from sw perspective).
> 
> So there is a subject here,  rather than switching allocators, we should
> keep dma-contig as expected by our hardware, and allow caching.
> 
> My understanding is that we should set q->allow_cache_hints = 1.
> This lets userspace request non-coherent (cached) memory at
> buf create time with V4L2_MEMORY_FLAG_NON_COHERENT, and
> then let it handle the cache maintenance operations.

The LLM suggested this to me as it likely did to you but the answer 
"churn userspace to deal with a bug we introduced in upstream" is wrong.

OK reading on a bit I see you don't suggest blocking on that.

>  From a userspace perspective this makes sense, it's up to e.g.
> libcamera to know when cache maintenance is needed. For instance,
> if the CPU never touches the frame (passed straight to an offline
> engine or to the display), there is no point invalidating or
> cleaning the cache.

Right but landing the change in -next as is requires churning libcamera 
to unbreak things that work for users right now today.

> So I think the proper fix is not entirely Qualcomm specific, the driver
> should enable allow_cache_hints

allow_cache_hints is a separate new activity not for -next. I'll post 
that patch, I simply didn't do that _now_ because we are close to 
release and the priority is to unbreak userspace.

> That said, given we lived with the previous approach (incorrect
> use of the SG list, but nicely cached buffers) for a long time, I
> don't want to block this fix. It would be good though to mention
> this limitation in the commit message, and to add an inline comment
> saying we rely on the SG table being a single DMA segment, or/and
> even enforce a single segment test from the code?
I'll add another patch on top to check sgt contig like exynos_drm_gem.c 
and vb2_dc_get_contiguous_size() do, but this patch should go through.

I'll v2 this to add a comment about your concern.

---
bod
