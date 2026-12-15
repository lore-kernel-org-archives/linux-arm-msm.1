Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337018;
	b=Ut8JI9I5TYV5hH6CDt/XSGcGJ4Gm4YW6IJ2D6wSX5e/dNQx6xcttml5X6tSmzAj80Ygx
	 mZ/sWN34VlCURsVkwF7HeXugZFf/bLACxHhZFUJ1NKYcHSu2X5NlaJBeuIwx1ELT/Wdfw
	 z30fGp/Oj2Z/e501RuBaqyb5rmB+NQqwk0ueYheFxMOy4Vjz/AUTaLyZLUAJSHFPN4Zog
	 PWsYKgo3egcfVEGrIKSHhE5zVWgvbhheB3AZnhqIkt+u47FfcFROwuVD1KnyBZFaaHERD
	 pmVk9jfgSQIsISkCaUlc6G4lDqb+PYkDnXa+fEIeg3owBrZsj4/2mG7ldOqDVAsSyAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2pyowJ+pM0/uVtXZahP9Ly4X2DUhuhuDhjYsQGTub04=;
	b=1HYsRHcvMWK60Qw1v3wyVM99aHreXNe60PrB+R6J0auHl1wLOARoyaEKVr7xdFsUAc0K
	 K+mkLHfYS8Ge/KIYtowld4nIbaqUw+t5fHGNWqlNZG4pIbyHWe0BcxzBXDyUhQj7/dlLh
	 j5e/pEYseUIw/12F79L/+bZPv7H7DK24F1gcqtF0byFQjQXfIYpG+a+MRftQbiXojoF3F
	 yU8ybR7ZwzOdW0dR7ZljNDLHUPrCqv3ZAF7XTXFKBVqRA7zNn+SRkh8vsrPq2VdYalOPa
	 3XX2elBTQ6DCDPrb+7fEJinmJpUcCuBG+L8rGQF3l7Suf/Gk+zmogr0/UMBockQh24w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MFil6jrh;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0370B606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0370B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MFil6jrh
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so312243b3a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797337016; x=1797941816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pyowJ+pM0/uVtXZahP9Ly4X2DUhuhuDhjYsQGTub04=;
        b=MFil6jrhSiomZof8bVqFSOSymbXwswY/XMmE1QDuOkW0cBZUpeRZje/r2E69SCnOLH
         guubFpxG0xtLsERXjEXLY2gFNpNmVmc6hc9kw9cza97IDqKU4UOgMspYEUN/LU/RoKef
         etY1bOQ5WI0LAAsfbwXi/O50klmH0euoFktBKrrp2RP1e+G+ZzrFUByuE+DHxTCBCXG/
         mVTxVVmBC0eEel9crWi9D0itNLGBpJciI9s7Bo3UhRlc3Ic57kSbgc6ZgoOvaylH9oEO
         TSV3M5kCMgWebqd1O+iiXXbOL3MfIjTQ1QsLqkYTmSnRAK1DelCkW8ux4NpIj83pCC3Y
         zMGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337016; x=1797941816;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pyowJ+pM0/uVtXZahP9Ly4X2DUhuhuDhjYsQGTub04=;
        b=W+uUNe7tHBMpZgAziWeTbLZC/g0f6uIn6K94u9lq6aaI9VON6pWIYgyxoNz0p9me0P
         utFxVawFW2W3lTlynG8jQ5WGqBTVvHfwWAxCvdYSUxxTg+1aKnwqmtkl/MKSY0/P9psg
         i/XIf9KXuqavm39McHG3vuRwX++89iTxBycutawpVzYiC8TUzrW40UJ/jfbopuvxDmvZ
         lCotEYM0bw2kNaMlb9mTLdX5HpESX/akbPU7l5IgSkPJTut20+4ftnxO6z4E1sp+HkQ+
         40WyR/KsC2wRzp3XHRZjn3sr3u0Uyaqms7RmkGmM/P+0Z5mKlJjM9plbpTbr0B4VgSMI
         oCfw==
X-Forwarded-Encrypted: i=1; AL+hErE7fRobS/jS3OaKvyKBMJAjmeIE8NVFJgSijWmZ0uD4saojXE2P8oD6aFfb2IWVay0PXK6KeGdG0A6uXHPt@vger.kernel.org
X-Gm-Message-State: AB4q+uEjb5bCs1sL8doo56FKi8nNfDhPpG2t3eZzn07I3W586ArOiu9K
	zm1+8N8hD1Syhkn6Iwv68QZ/Q5ZkdJ1FsBUetk6+w6/RTU45FIsOH32F9HpzfQAQFYI=
X-Gm-Gg: AZFdTZf1ZDWoosAXTrSDImVc16NOXxCE0Hk1JSoOnYxgGuSJGx0ZP228JqtPAY1vqi+
	wWV7hmex+FML+NJ6du+oV1l4r5ZmmZhg754/xTaogL2ODvEUlw93KPp3TzuPMfOxiG00UcAOO71
	WBwQlfN7ypTnRXiXtkKyAwOa0tM/nluokVlwNKOUCQAzJZzfRq04UEowysD3MXsVhSsKNa/ULFC
	kk8y/Ae01+jzlpijpsSJxX++yFLdHCOIFRaIJvvFaxLrXBcr5GQfAp2eiePREI6JraPnnfJJEZo
	scR/RI1n7Zcxn1JSEHoI+MUdd65qH0FltxzGoayifVUSulHmJ0FWcKWoQbXulkmiKPEfoi1OfPC
	PY0mObIuJWzj1spFrVzBlwQs76R8+ZMzVvFGn4kBjfMWX6o3l3EwNqYhO9w2oxn4huBlDNEvjPk
	XbOT5uurvSl0a9qT4raUWCZK5PM1hgoXOmaI06GsZ57htVEukR7mb3j0/EgvN+ustJNvNep4XU8
	mQzETMqE7sRXMHLIpuOMosZHjmS0LdupHba23iZGtfha4FZOwVf3lGsMXVBk8I210iV8ancgQbI
	cPA1lojcn1mb3Dg70V2glzEoKUNknEPNizPb+xIA4IwHFwbdBYyE+84saaQKF28dA3YWvZlt0ck
	4zQBuCd/1nQIKPYt9YmlxFD7fBa/G0j1nPe/hULW8ctd6jeuK
X-Received: by 2002:a17:90b:2b4d:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3b931c3bffamr1681702a91.52.1797337016190;
        Tue, 15 Dec 2026 04:16:56 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2b51sm1985218b3a.28.2026.12.15.04.16.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:16:55 -0800 (PST)
Message-ID: <e95f94b9-6048-4363-83e9-72971e482b07@kernel.dk>
Date: Tue, 15 Dec 2026 05:16:54 -0700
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
To: patchwork-bot+netdevbpf@kernel.org
Cc: mani@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org
References: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
 <179730121289.3801267.1460219734938079500.git-patchwork-notify@kernel.org>
Subject: Re: [PATCH net-next v2 0/2] net: qrtr: tun: honor IOCB_NOWAIT
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <179730121289.3801267.1460219734938079500.git-patchwork-notify@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 02:20:12 +0000, patchwork-bot+netdevbpf@kernel.org wrote:
> Hello:
>
> This series was applied to netdev/net-next.git (main)
> by Willem de Bruijn <willemb@google.com>:
>
> On Mon, 14 Dec 2026 17:00:27 -0700 you wrote:
> > Hi,
> > 
> > This makes the qrtr tun file usable for nonblocking IO that is asked
> > for per call, which is what io_uring and RWF_NOWAIT do, rather than
> > only with O_NONBLOCK set on the file.
> > 
> > Patch 1 is a fix for an existing problem, poll never reports the file
> > as writable even though a write never waits. Patch 2 honors IOCB_NOWAIT
> > for a read, and sets FMODE_NOWAIT.
> > 
> > [...]
>
> Here is the summary with links:
>   - [net-next,v2,1/2] net: qrtr: tun: report the file as writable in poll
>     (no matching commit)
>   - [net-next,v2,2/2] net: qrtr: tun: honor IOCB_NOWAIT
>     https://git.kernel.org/netdev/net-next/c/86fd18c9fcf0

Thanks! Willem, are you queuing 1/2 as well? Without POLLOUT, anyone
using poll to write will be stuck forever.

-- 
Jens Axboe

