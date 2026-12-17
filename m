Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473494;
	b=5sALBOEQ+7tctughIy1pePgXVjUKC4WDvshxAmfmmgQ5p4hJZZWkqySeGyam0N2BYuL4
	 zYPprm8b0+m6NluKUdKV8uGRTJBrFLTd8PGinXai6jtEbhFnrN3ChCo6aDC7xWqgjI7Fa
	 /KqxpvokuKCBgp/l0BFa7D2rrjllsnIlUJEhukXerwapQIs47AmD63yzK4BXo8Cc6NKzi
	 bW3xDAq4bSSW2mVkio3SJ2AqY+V/a8tMf702Ym+5VZQrrW8a9xzJQyF1GsKY33QBizWuK
	 jz9owpY9lCJ7DWxGxg+AfD4WmJCLxuJLkSTWb9UGjrrk+o7GVtgXTHg0o/R6OHrLL7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=SD9+/1NEO49ajLJUeGHAqDFsSQ93BBytbS9gdWyvtzA=;
	b=eYFtuKrsqNAxIDMikwWfjbTOO0d1ZK3c1F/5Mv2jwijF/M3Kkr9kmow7W4hGpAa+L6Be
	 KHBD2LK86NawzecbVhGNqI1LHe9KstjvdNyG6xtw5zZu5XsxrSDZIRkHfM7htOktQ0aSY
	 GuPx0RH8HGNkI5DFAH4sEl1Mny83QsUqIwxsUKPzmV6Z247HsynFrEzG7fsQaPo34y+7Y
	 Gil7oyDwKf3c8xdeELBeDcaheAE/gN7GMrJWclC1liesu1LeWQP3a3vF24NmhQrBGAVRG
	 s6pOaqE0Vf8VzLmK0JLq+6pR7tkq14+e/XF86tPKhbr0qxofby2wAPM5INtGQvUTSgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KToNh8ij;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F018606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F018606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KToNh8ij
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3874cf7625cso292400eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 18:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797473492; x=1798078292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SD9+/1NEO49ajLJUeGHAqDFsSQ93BBytbS9gdWyvtzA=;
        b=KToNh8ijMcnbB0POoHNW0YweuBlAzMbhEfOnb6S5MU1yvONN4PZHoOM1bnSyABnY7g
         ijOncEzE9r4RyP66FmAg060I30wQhKac0wXJcBZ5/ZxGgsweGkZ/GmUnoQ/oqmtJKM0i
         zlEhsTXnMK3cTSFG6sxcvm2T4SzbPCccB1JKEYRqLQPlsUZHaeEGKmNJ6+lvu1iKZRee
         0jrc50AR03DpXNzcJd995tp1PzpqZVPggRXMfmV5MxTdpcsXw31DMq4nEL+mNoEbPdaD
         ySrsiXfBJHW+0OpVzViuvuXkLeeOCGd1qNo0ZxuCTS2EaNcq8wBevVFtHLwG3zrotyGj
         PkFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473492; x=1798078292;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SD9+/1NEO49ajLJUeGHAqDFsSQ93BBytbS9gdWyvtzA=;
        b=TfiKyZ/69jEF5IGYFt5qbAlULcfROBrDCCYgCtbcU+4BkfRUQMD1qwfbPgv3My9jEQ
         nhQbB5EVDwLTpfSTgLKyx1QuRHgq8mD0qIUpvOWipt3GF8BC/zmvqxee6wLRQEvOZ1xI
         amq+EWz9aT8bnTtv8l5wUcddNHWRN/muSwDNzKHbCDkfwdXBJvExIbl5C90x9tHD5N9Q
         oFiXT3f/7KKLof9a2m86aNbbb9qXh2F5zevKaZU/+MhZwiyzdkWRD750B5WZ0cUFi1Ms
         nAqJmU7yxVZ1mYC2VyXfhkmy9zmApSamyA28nQckx1I6Fnjxj4SYxHljImnu5JTNIPnK
         Q6VQ==
X-Gm-Message-State: AB4q+uFCfdLEkHmBhnhvIr3+oQSbQzoqqer0DPH8h3Sz6X0jvNCbSXpS
	60fWN+QyQERe/Ew5RIhi8VNRQ59UeDfaiC2HUY4RvOx1QHqs+4FaKK84VwIY7oN9ycveuddoiKZ
	GJa2w/+0=
X-Gm-Gg: AZFdTZfD9PvRpt+9otcvzwm/k1zEylNURZLgpLkAIX1peigJeSCJH8YqEaPqhbpGvRl
	RDEzE6IcitKsFo4Xxgvi3+4w8S7D4cA6JDaHUVo2+Wq4Mbm1R6ntXe6R2wcv21RHw70ST/OXDyJ
	fjr9WNL5OdbTyoJPZRNYoiEHqjP+r1nI+Y2f2HK+ctjN9gd0c+m9boD1/Ex77BkmxAtNg/AvO1C
	g+lMBWKOV1qjKiQFl5gVOA2y2wS/WMGNoPfDjIOVbJwR6qUGPIRXpAFFoBhp8IABjrsP3bpmEu7
	a8z9oziqEihtG2AqCIbr1jdCuG8Sky2Q/gGy1kksZTzzgyWPqR4j9dXiqQMJhky2SYrydjdK8w/
	XuOS47X02NSw39Cmm3bWCtBlrHxRTWY54ee/8m+e65j1bwKGodWh15dS8M0s5YvjU7L+duRnR2E
	lp31EbboeI7fuyy9Ny0D0rvw/r3RpXR8GiVZONTwyQPGLzE1vM7YafNI6falscDt+EavdTWxo5B
	0HyF7gOL/UVacsBqdZP+LWhq4ni0MrQlTxJEdmhNq2HevwAM1161D0P+Vaoscz6gqMF5hN3lfLm
	fI4I6qNuZJpD6pcCVi31QAct0lu2KUmxVwkSp7O52mpkF9T/wRsDugUUSRtk00xdeiRX4a8Bsxa
	jpC5CCiXUz6ctRleLH/4VBaqYs5deEHkSDIELLKLnw6XqizIWv+9Ea2OeWk3wx8RA+k1/0jRS1O
	kLlFsDjcyYiq6LH6Q=
X-Received: by 2002:a05:7300:5408:b0:387:13e7:d0bf with SMTP id 5a478bee46e88-38a725b2c9fmr268902eec.12.1797473492164;
        Wed, 16 Dec 2026 18:11:32 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm9298358eec.18.2026.12.16.18.11.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 18:11:30 -0800 (PST)
Message-ID: <bb3c1b59-c0ff-4b05-920a-d523341805be@kernel.dk>
Date: Wed, 16 Dec 2026 19:11:29 -0700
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
Subject: Re: [PATCH net-next v2 0/2] net: qrtr: tun: honor IOCB_NOWAIT
To: Willem de Bruijn <willemb@google.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org
References: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
 <willemb.1fbaf954e4970@google.com>
 <8116c860-1309-482e-855b-1ef74dba4c88@kernel.dk>
 <willemb.305a5f8e2693e@google.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <willemb.305a5f8e2693e@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 7:09 PM, Willem de Bruijn wrote:
> Jens Axboe wrote:
>> On 12/16/26 4:08 PM, Willem de Bruijn wrote:
>>> Jens Axboe wrote:
>>>> Hi,
>>>>
>>>> This makes the qrtr tun file usable for nonblocking IO that is asked
>>>> for per call, which is what io_uring and RWF_NOWAIT do, rather than
>>>> only with O_NONBLOCK set on the file.
>>>>
>>>> Patch 1 is a fix for an existing problem, poll never reports the file
>>>> as writable even though a write never waits. Patch 2 honors IOCB_NOWAIT
>>>> for a read, and sets FMODE_NOWAIT.
>>>>
>>>> Signed-off-by: Jens Axboe <axboe@kernel.dk>
>>>> ---
>>>> Changes in v2:
>>>> - Add patch 1, report the file as writable in poll
>>>> - Note in the commit message that FMODE_NOWAIT covers writes as well,
>>>>   and why nothing is needed there (Sashiko)
>>>> - Link to v1: https://patch.msgid.link/20261207-nowait-qrtr-v1-1-47f9704c33a2@kernel.dk
>>>
>>> Patch 2 from v1 was already applied. Please resend patch 1 on its own.
>>
>> I'm confused, the reply to this very thread was:
>>
>> Here is the summary with links:
>>   - [net-next,v2,1/2] net: qrtr: tun: report the file as writable in poll
>>     (no matching commit)
>>   - [net-next,v2,2/2] net: qrtr: tun: honor IOCB_NOWAIT
>>     https://git.kernel.org/netdev/net-next/c/86fd18c9fcf0
>>
>> which I took to mean that patch 2/2 was applied from this thread, not
>> patch 1/2. Then I ask about patch 1/2, and you want it resent?!
> 
> Actually the patch that was applied has date Dec 7, so was from the
> first series. I committed that Dec 14 per CommitDate in git log.
> 
> This v2 has Dec 15 as date. Not sure how my apply of v1 and send
> of v2 can have raced, such that pw-bot can have sent the above
> response.
> 
> Good point that a resend is not needed. I applied patch 1/2 on its
> own now too.

Great, thanks!

-- 
Jens Axboe

