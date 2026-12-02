Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214048;
	b=z1HzaLPjTh/wovDvgJruX/XtG4WIiDm5ZBR95jTxW8Zw6osMnmJrM+yPb4D37F5ldNjJ
	 jVRQ2T1qwcUkGWJeN6HvS4wpCzkA6lQ4E3KGvVWD/+jXRv/aGmy3obbXjK/4TjIV6tEYD
	 MMzgbtL0mOHrh86wWF/Yr98yb7aiHSB32wTPY9C2bIEP6kHNwRl/I3BCE46IkbyL9OtHX
	 NdQQDPm5nujNoW9L2Bx1BpmXFE14dhnwFDKg1ZvfPj0Wc67+Zdsj1pYeFDQr0X/qAdp46
	 P0NBsPk2KWeDflTxyI0OeXbIKOFACJfLNPPiGC29Sr4aiJOSbLDAsk3o9KDJ44acW4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yhzBCvs+QJtP3O/S/fmGWQH/XvFwiU0L7ZplvqkrJ7A=;
	b=bnbnO/IOVkfeVZsPr8JE9faIRjgNZ4yBHkBUfIHh/g7pYhVHNTOySgLz2TgU9sROOYQI
	 HTMd7NUV+J5pva5xMq+d+5ZlHFk86Bc9dxJqHq99Nvkr++F532DkMScCnXwBBcPJAu2iC
	 wNnh/o9/EtdJAJCFb9lBjgr1AYr03di8HvxCXs1NjeDJBp8RE5Nwdo3dAwYDPniNxu5cv
	 EDrugpW4Enp+a2MuYQilzhWHsgDYJxAhx0OsWwVpDsgK7qJfODCGIxIegnJ4jtKXZnpr0
	 E4JVPqMmkKrVJ6QB1Dpzv1+o4Seq2IWnrEpEmsLZPVmTZGlPDYtM2SztVYKlSCZSNLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBXWP2nh;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7CA0606A330
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 12:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7CA0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBXWP2nh
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso1949487866b.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 04:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796214046; x=1796818846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yhzBCvs+QJtP3O/S/fmGWQH/XvFwiU0L7ZplvqkrJ7A=;
        b=mBXWP2nhOOkmcCAAknSd5t0aJqYyLbyDFMjAf/aEI780mRsQi8FSyl/2P0OoiCsZ6N
         4OpRkxhurqsVBU0mubx8yfgWti8UsDauNnLvkiyK2Zrx14OPzcuERrnJPPDfNoCT1Bi9
         ak4n/hJCdCx8umLkDBYuyhL6OfUCmDfw7M29cF8F0/LxRosFvlk74en44glGqRVCZdX4
         ssWJeth3n1K/AHkGlY68RWJALvTn+SYo00wlAIxVGA+4HhF3AlrBunpgEdI7HGtSvFuG
         Rewmo2O2BZvXNT0NGSxBUxyzGcDV1LUL6n7Fnreb52Ha3P7sPN1yZEkwYVi9PMWYTPVw
         bNGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214046; x=1796818846;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yhzBCvs+QJtP3O/S/fmGWQH/XvFwiU0L7ZplvqkrJ7A=;
        b=Dt/3eosrgQOasdtmiYo1Y1FqFVsCiYpAolMj1j7RZv6YID6zndhYJ6/f0vPw8L7dhE
         J4H3caJ7svtFyNHvJt3KiTPtGqsydkYUWEd8mRYVb6TVX4Agy7cwcCmb7P/p/2eExRYH
         vtu19Yi13YeVbZ8o/6KgAJRhFfHteaxYnrZ1JdWYBI7Ga+bT/1BPODLR0vas/dBnEcwI
         206JAYFdsDieW1P94oavMKH5IAftT5LdSecdLjRp5eKgwFovBikYQCNBZjCqgWL3q4KZ
         zxxvK7KIw48Vs20ZSsqHwn1vc/jcU/D8auIP17mXaLQO2LY30wtA+6GvmeSokyxVXqpT
         qTmw==
X-Forwarded-Encrypted: i=1; AL+hErGgkkWS6SUbI8e8C/SbS6qxjb3/VFGuRM9PCWDU/TbR8vrYh9CLtUN+JpdzZqhUNc5erkR3TVVEAX35mXlT@vger.kernel.org
X-Gm-Message-State: APuU4Z+I7LPAT3x+Bf3hw9jOvBfWHRgXfNErBnt1GjpT/AGKWB7Fn5/a
	2vqBodWDjDXSvcxaGoZO58kyuEjQrPvWft4Ikg9i8+teYO0GSQPoCoSKWx5Okg==
X-Gm-Gg: AZFdTZdUqReR+KM+M0jIsMcSjGv4+IfvJlZF3HmMcUVqiv97mIAJISCwuFi/cCeiSA+
	CIuW94oJrMBV5JmDx8ma/PcXQAPdnhoFbhMfA5bbFnU9LtqPMsZHNXHoy+czc9VrU7z7YUgmebj
	cA9J50v7MsDA9URO5vmFcNqqq3vbVPzcJZdMwptfrQbKBdFH7S91fSt6FuinvZcRv8OD8uar0SR
	Kfg7DZeom+Tq2XvIDJPZb/O2VWaYDsccdGuRAlQ/M8wFDS45aWMkn+yMqrQj11bszKn5j441pAy
	h3IywyHj8F4Pnq7LzJ4mZSsSJfNph28J5VMHju4ptcLfJP7D2F4O97FTqc8aHZ5GOaRDsj5bbon
	6DpE2ybd0TC8BOSXWQ6FjEONS9+3kfjfOYPv8rTZvDX/mgm0DZeMzzi94radxD3bxmp1v2rPMxm
	K1xV8hjvanjI77F1E880PEN2DdqpQZWKcxNGS9zo8x+lnjNUvWt7KD9q694WJLIvnj+PtwpRY8l
	GobMWHrywlZ3IbUkQhDWWkOE4QrZeuiRyPEcKZAfr0Tfa+fighUeCLCqP9HxHseNJP26W6d2UOS
	R7YLCf9Sdq1LJxR4p2s/upTchbX9PH0UZhLkug==
X-Received: by 2002:a17:906:b854:b0:c49:cf3a:a324 with SMTP id a640c23a62f3a-c513a9b1c52mr2296966666b.22.1796214045979;
        Wed, 02 Dec 2026 04:20:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae6872asm1309086566b.13.2026.12.02.04.20.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:20:45 -0800 (PST)
Message-ID: <b1b4c1c8-92fc-43b1-b5e8-0815d47401dd@gmail.com>
Date: Wed, 2 Dec 2026 13:20:43 +0100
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
Subject: Re: [BUG] arm64: qcom: sm8250: frequent hard CPU lockups due to
 reusable adsp-rpc-remote-heap assigned via qcom_scm_assign_mem()
To: yixian <joatbaize@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: andersson@kernel.org, konradybcio@kernel.org, srini@kernel.org
References: <CALzs_Z=fsHWk9tKi9ZzfG4xUhpqjNoqP1vaJr6Tqp7dDmnJMNw@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konradybcio@gmail.com>
In-Reply-To: <CALzs_Z=fsHWk9tKi9ZzfG4xUhpqjNoqP1vaJr6Tqp7dDmnJMNw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/2/26 12:56 PM, yixian wrote:
> Hi,
> 
> We are seeing very frequent and reliably reproducible hard CPU lockups on
> SM8250 (Huawei MatePad 11, DBY-W09) running mainline Linux 7.3.4 whenever
> memory usage rises and allocations fall back into Zone DMA.
> 
> Symptom:
> One or more CPU cores wedge completely with preempt_count == 0 and stop
> responding to GICv3 pseudo-NMI, followed by RCU stalls and downstream
> DPU / RPMh / mmc0 timeouts.
> 
> Root Cause:
> 1. arch/arm64/boot/dts/qcom/sm8250.dtsi defines adsp_rpc_remote_heap_mem
>    (0x0ff800000..0x0ffffffff, 8 MiB) with "reusable;", so Linux places it
>    into Zone DMA's MIGRATE_CMA free page pool.
> 2. In drivers/misc/fastrpc.c, fastrpc_init_reserved_mem() obtains this
>    region via of_reserved_mem_region_to_resource() during ADSP probe and
>    immediately calls qcom_scm_assign_mem() to revoke HLOS CPU access and
>    assign it exclusively to the ADSP, without allocating those pages out
>    of CMA.
> 3. Under memory pressure, the page allocator hands out pages from this
>    8 MiB CMA pool. As soon as a CPU executes clear_page() on one of those
>    TrustZone/QHEE-protected pages, the core hangs on the bus.
> 
> Evidence:
> Instrumenting get_page_from_freelist() right before prep_new_page() with
> a per-CPU last_alloc_pfn record showed that across multiple independent
> lockups on different cores, the frozen CPU's last allocated physical page
> consistently landed inside 0x0ff800000..0x0ffffffff:
>   - CPU2: phys=0x0ffc6d000
>   - CPU6: phys=0x0ffc33000
>   - CPU3: phys=0x0ffe52000
> 
> Workaround / Fix Verified:
> Overriding adsp_rpc_remote_heap_mem in board DTS to remove "reusable" and
> add "no-map;" completely eliminates the lockups while keeping qcom,fastrpc
> and ADSP audio fully functional:
> 
>   &adsp_rpc_remote_heap_mem {
>       /delete-property/ reusable;
>       no-map;

This is a valid fix and it's already present in linux-next/master

Konrad
