Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972323;
	b=EECnj2b+CVvM731zNQaDoFQfjaT6FwWGLn85GgwIjJ955H06mC9creV0Wi8l4yiFyJTX
	 JS+lbi/zo8psSIlQXsHRMeOHL3U7hHgy+HCAWS8nktCsiDeJxKfh5/pc7P5BARMtuSglX
	 9Uk/y6IE9Ntp1ZNYC9cBMF6uBki/gDVapustDVJGghPivnkiREfTF90eCLA0sdeFVYx/k
	 Ae+7bI+ppzpnkuiMW0v2kmJSFueeBMk0p7rggHm30Lh8rd7B9N4Iv9iYwK8+luZFvjfdy
	 OOyDuZKnC9gqFhP2g9b+4NrvK64BYNva+xSX9ys/D3qYLJprnIhX/rXnzl5zMKZibMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=URY4Fd5uAwoWq/+fam/E4qYNXkxqAtOktQZU0a9oZF8=;
	b=mCfCpHJjCS+deCLvHGws5x3Y9U9ZaiGGNX64kqPcNz4Orogq6fGtc4dt66/O0na/sXl2
	 DVoJQ8ZFrd2pCrvRqXFDRb6Yn/ZLdEw3HEYBgVNP4xnJ21qtMilZzDgI04fIXckFKFlh0
	 4EOXYkRNRmDYrw3nev4wVqnUVsVFasdUgBvL4SfHT8r3gY6I4/T+3sroVTJ4SvhVHMXoR
	 B1kqppy9zKXI0W5nDaJFen2Hpp2MQgooW9vi8+RpVgr+H4NBT14h3UMlhxkTZMuH+I9hI
	 os+qlV/zmVsNa3TkV5MfZ7YqroxWG7eQGi98QU0CKxS3E4jglbDRn0RzS5NX9goGeSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOYNCuEw;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A20AC606A33A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 20:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A20AC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOYNCuEw
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8156d20cso1395875e9.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972321; x=1798577121; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=URY4Fd5uAwoWq/+fam/E4qYNXkxqAtOktQZU0a9oZF8=;
        b=KOYNCuEwQH20/RiHIW+FmkA70XpyoDd9Awh72NI+x7nvaRn4Adu1I00R1qJl3n5QY1
         gKob/fNu/OKFC165m8I+URrNJJSBHSqsJYGSA0wKjQ/4hCf2m8RV/5EREeLFQwOZnCn6
         KLo7LoltpzwqOz91eW5ZSMmQ91oCaWdYh+S1lAOoS70euGB14rtVvRUlI8DWNtunIUK0
         OWTR7TKPUj3+HzaaGG4nG9h84f5nrKfMRwvbz4dvryOreigSokJspF11McZ7gMEby++K
         uxW+x/IEHvhJpkxgQck9ilURZQAUUgfDW0UQScELJoUWRu52ILfP7zxTDEleuNcJQrYz
         mp9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972321; x=1798577121;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=URY4Fd5uAwoWq/+fam/E4qYNXkxqAtOktQZU0a9oZF8=;
        b=BggbeD2B+KTgm7YNhtD1C5r9wFWygf84lAqyd2cxcDoULeTck3McChazmVnxLCwjyK
         odGGg8yPF/NgsX7M6R70jX45s9UweHmpcdPTNzzjkjX9gUHeUK2kRFfBlT9lBVySpwB+
         Okar8tw281TFzXaFYYMwJlUHt3OZSIJo/8aL1BtZ3Fruj9B41Fmr3WwBCFj0GySK4r4o
         FPnU57ZMTqoDuSKXYDt2JmFyBLNfdl1Rm0/VgGmsWRim4z1XqaeJbSbHEE/KtUUvkLqR
         owHTiP165XecwkWCMon7QLIUgKKW3CmTthqzptpEs53T/1oTm+qEMKY2+fMhiWo4bM69
         X/Xg==
X-Gm-Message-State: AB4q+uHeNP+1Fkq6XkDOHgb0y0t0uvAAvURze72i4nktDDYFE+M1MnNX
	bUslGtlVf51MJuuGh8/h7mlKfZkzONntvjVI74RPROOqvCh55Z2IYLbSiuvSqA==
X-Gm-Gg: AZFdTZcuAQ1KmFhOYNIlCM16khz35xDtgrj3z8a5juH6LIRTglWrPnmwDEUGed7Dj02
	vDzsGcla8yFKoL9tTUPpxfoxczD24khb9Uxq+a5Z9Kr5yCOjWoqfE9sl/KD0d7Xnfd6P8ob4sKu
	stRYSfVFAqlV8sjhNVdFNyo90NQF0inRkLFnEIloUiWMVr+64e8L72ZGma2odaS0Vj7GGQrVhq5
	vR7tYpED1RZoj7zIqFvcvKd4O0MIN738dmeXs+PYG5AQaBK92+23qpoFQCyppr5uMpCi4gko9B8
	0x8WfcfuaWQjQPrq3pDAYPLfjbGBRoI4uXuFuAozE77ZzzAoWdRjCoX/su2gsk8Bkhio+SHj41k
	TTMONfjMkl6PCXr1udNkUN2oxrH7p162r2q9zXTWFfrHqBoJrgLpbxXJYKdhdS+H/wMxdcpMV4P
	FN+9yidvFH+3STDvclxzo8/PZHgG9j8k40/f/1GuwUZcUy6nNlO35jwsjZ6B+HtEFFWSFHwGzqn
	RrGAZNg2xN+bHXtybWWVETCPKwmzwcvHHydEVSVmoXi6G+LZjDpiLsjnQyVHt0vW2izbPSIGL0v
	Npfy37RF1xNo0KF6/NjJeaNOONQE56kjZllNg1YqXokASdFMdsDjBt9olUSccO0DwHSyj0cf472
	R9bMzSpKfxMPyZqefDr1sF9cNUkC4oTVgHHnd0/QBmyDb7EmmjxJd72cF
X-Received: by 2002:a05:6000:22c1:b0:4e9:bad8:ace2 with SMTP id ffacd0b85a97d-4effe6c2643mr6224135f8f.4.1797972320766;
        Tue, 22 Dec 2026 12:45:20 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm21325068f8f.58.2026.12.22.12.45.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 12:45:20 -0800 (PST)
Message-ID: <b15eed8f-b386-44d0-814d-7b0083da7b18@gmail.com>
Date: Tue, 22 Dec 2026 22:45:19 +0200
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
Subject: Re: [PATCH RFC] tee: qcomtee: Allow shared memory above
 MAX_PAGE_ORDER
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org
References: <20261222-fix-qcomtee-contig-v1-1-9714b986324d@gmail.com>
 <sashiko-outbox-284644@kernel.org>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <sashiko-outbox-284644@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> Can a non-privileged TEE client use this to pin unbounded, unaccounted RAM
> and trigger system-wide compaction storms?

The existing path is not accounted either and can be called repeatedly,
but the per-call size and the cost of alloc_contig_pages() are new with
this patch, so the point stands. This is the first question of the RFC:
whether alloc_contig_pages() is acceptable here at all, or whether the
buffer should come from a reserved region. I will wait for the
maintainers on that. If the approach stays, I will add a size limit.

The comment is wrong to call it the contiguous memory allocator, fixed
locally.

> Will memset(shm->kaddr, 0, shm->size) trigger a KASAN or arm64 MTE tag check
> fault when crossing past the first buddy block?

I did not test with KASAN tags, but cma_alloc() resets the tags for the
same reason, so I will do the same with page_kasan_tag_reset() in the
next version.

> Does checking get_order(size) before validating size change the UAPI error
> code for size == 0 and wrapping sizes from -EINVAL to -ENOMEM?

Yes. On the phone a TEE_IOC_SHM_ALLOC of size 0 returns -ENOMEM with
this patch. With the check changed to

	if (PFN_UP(size) && get_order(size) > MAX_PAGE_ORDER)

it returns -EINVAL again, and 1 to 64 MiB still allocate. Will be in
the next version.
