Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592273;
	b=HV+1M99lJHMQPKMpSS1Br1Yg8BVv+TWGkSoAyhHzxgU/kZHOGTKwCtczuLU96LNSCsh5
	 fRj6fypsj5fI3hkimxd/74nNo0mVacwchwBSSzWEU3+NBP6NZW3r976v8qHssG2zbvg6v
	 VBbmswrMwFQMAizuoOJKuVVYv+MCpv8XZFyvXMcSYad3qXZt86MFxpgGvXy0dDMpx8Txp
	 R/GjewiTCgcN99bpoTAxUd+P9LA1nMqY6wqqDsv6FXpikGI4hPxWr5Sk4Q42ltktkuK5K
	 x//dYHLG73J5WVjrh7BlAxBs5usqzIx4gaVlGDG6VX/kXGYWZNLQ6SnyLzmLhaFjz9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ASn+wdvEBw0i1eAMi1ChHNkgNVWWsCYUVtP0DT1P7NQ=;
	b=b/H/ciywBAkjf4dnZ53uQxm1g2LP0PSSKgSA4xv8oPqHE3wqdZ4ShmUDhdR3hFB9hC3m
	 GQSV8+pm870KwbNT0nl6OS8lOu3ZO2MNuvaCNSToaGr6GvBmmeTWv5C3v5laiki6m7+ji
	 pI6IWFgxrmUvdM808bP0k5b8aYGnQXUslrl/VV8R7PIXMe2v0cH0vj5u+Ss9kgbYrwNhD
	 ESTNgXaWPp+rKujt03eoK35ZS/8zBB3Jpjdn3KS3XC+4bc+RF8AnHGG5I6gSBC9a+uSct
	 4bROz6MBu8Igue6pswSTNYzAhjiTsXkZdz0iKkUn2FVuy1xDEwv8Y57hGW2ctRF3HKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yG94XJkL;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6EF606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D6EF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yG94XJkL
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so11126465e9.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797592272; x=1798197072; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ASn+wdvEBw0i1eAMi1ChHNkgNVWWsCYUVtP0DT1P7NQ=;
        b=yG94XJkLPPnL9NjYqK4NLPxYrejlgq1LGXU5iQNvouk86hZ+u8judnZtpW6oDwNrTl
         Qdwr2S8dz0QU4GJ3SKE57jfseoA18PvQ6u9lwTIkQAbJ2BKpcoeo2J35mtCxgoBwEg8C
         nfuvh53q/m/AvV0iuvB6Jw2jdyRcTZhhdjL31otm58qU6nGQtw4pFUfIciTG4Ujy1vPc
         QvdwgQ9lUhXXft+AaA/ulkGkb2179mZH1UnIyj5/9FR9UDn2056kL4Kr/p7rOJ/jft6f
         0io0KbSCZ4VKFWxA+q3lwmvuKrDgxTcagbDqCZdE9lFA2do7OAbephNxL23slMEE+a0k
         pAvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592272; x=1798197072;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ASn+wdvEBw0i1eAMi1ChHNkgNVWWsCYUVtP0DT1P7NQ=;
        b=grO8c2Zpvm96taGTt4nzC9iaUxjDBDw3fB9FsKr9C+eiyQ6Yvn8l2HZUnbnzoZ2f88
         ww4b/dkiT1b7TC+6cYxJovzs2hRWjn2Wp+DLhbNd3i7uFkUzApdM8oPzD6BWqYju1yE9
         CkZUEzTlvAnFizHBxIrWbfzFyJW61oF38kY3ufw+uleERRq86uqMinjrbXcpBrnf2Le8
         U7+D3MjYO5QmduRtBjTExkHMtT8v6i3zCxoutnW1EWsZ2+bNx7QwG6t1oQxUGQXOIQxb
         Z1F7JzE/DrrY43ZOI9bq37+igLjnmp0/ZKa12WZZpMN938m7SUVW82yBxUyM0iD6cQl+
         o52Q==
X-Forwarded-Encrypted: i=1; AL+hErEz4O0IW1W79G2wvcrWCMElcIX0IRIbWAoSPRVIIjIQLsRy/L1TJfnFFlzsNAwZcbchdjaZBrg3T5rymaQW@vger.kernel.org
X-Gm-Message-State: AB4q+uFTjjgF5xiNgsxJDgtGNGOdBXEYdyoIN9WcDwbVr0MvBDPYwiWE
	GfEbjhDJ4HmxF+487EoOa+2MQuma6Q88ut6t9SPb9Z2/kmcWbZeHZ7LHZwV37BC1BWc=
X-Gm-Gg: AZFdTZclhSMZW28R5UVagN8chqglkkII3Xi1n8+J9lHOXQ2D+G4enIWV+Z9FaPJYkkx
	Y1jcQh5ZxglajMbD7+obE1Hk3405YwSPSyouwrnrmSz9MBgnxTFzXnBHQZcE+SiBWTsfH04OsQ8
	z9gRsuGTPenZkjXqkjdMvQL0vMc8E5f3OAINTLAp59Wq6lab3qJXnMWy7RcS9il1Tq6pDz4sgLy
	/PhQXvZk2wMay4exRU/RQyuTObe9GnVFfXwQUynqtV4b1AZ2QYX1XSpRJtoKRPtY35XDjyw/PF9
	8Jqu/aB9oQqgLKdfv/xPgdUf7YIdqTa2j76L7goPFdaM3NLtAc0o3jKZbnmUOCmbu9u66a+lawn
	rwepRAGPzFqoNrA1Lw5bIys6Ph3bOXx1ZDs0DQRJjKWeUF6fLCqDzZ2o6vN8YbNBEngYXpoTB/t
	CVxf92PTM1LWpIQPYsJYEJZIeNAeWJ3umBdcPFsYNQ8Ubz7JRYYpleBx5g4XYRGtiEb8JcGSRSH
	MNfEy64Ubn4rCmbiV3PV4aV9RqSgoy59w2ExslYul13XUS5Xrw8P2QM3pbAl8JZz1bk7w6xSoMk
	v4G/GstwGcwYvhqGQIMYLHh7XGAbOIX2GtLYPULnKZSlbA9KaNpzBuW1TgErdA==
X-Received: by 2002:a05:600c:a46:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bd9e0ad8bbmr84073835e9.5.1797592271518;
        Fri, 18 Dec 2026 03:11:11 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb38a70583sm14897079f8f.15.2026.12.18.03.11.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:11:09 -0800 (PST)
Message-ID: <7459fb78-5e65-4316-bc62-2d327763190e@linaro.org>
Date: Fri, 18 Dec 2026 11:11:08 +0000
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
Subject: Re: [PATCH 1/2] media: qcom: camss: vfe: Fix out-of-bounds line
 lookup in buf_done
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil@kernel.org>, Depeng Shao <quic_depengs@quicinc.com>,
 Robert Foss <rfoss@kernel.org>,
 Andrey Konovalov <andrey.konovalov@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, stable@vger.kernel.org
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
 <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 09:14, Wenmeng Liu wrote:
> Hit the following crash during stream-off:
> 
> Call trace:
>   vfe_buf_done+0x238/0x270 [qcom_camss] (P)
>   camss_buf_done+0x48/0x60 [qcom_camss]
>   csid_isr+0x230/0x4e8 [qcom_camss]
>   __handle_irq_event_percpu+0x68/0x2a0
>   handle_irq_event+0x4c/0xc0
>   handle_fasteoi_irq+0xfc/0x1a8
>   handle_irq_desc+0x3c/0x68
>   generic_handle_domain_irq+0x24/0x40
>   gic_handle_irq+0x54/0x140
>   call_on_irq_stack+0x30/0x48
>   do_interrupt_handler+0x88/0x98
>   el1_interrupt+0x38/0x60
>   el1h_64_irq_handler+0x18/0x30
>   el1h_64_irq+0x70/0x78
>   cpuidle_enter_state+0x294/0x518 (P)
>   cpuidle_enter+0x3c/0x60
>   do_idle+0x158/0x2c0
>   cpu_startup_entry+0x3c/0x50
>   rest_init+0xf0/0x100
>   start_kernel+0x7c4/0x7d0
>   __primary_switched+0x88/0x98
> 
> vfe_buf_done() reads wm_output_map[wm] into "line" before taking
> vfe->output_lock, while vfe_put_output() clears wm_output_map[wm] to
> VFE_LINE_NONE under that lock on stream-off. The two aren't actually
> synchronized on this field, so a buf_done IRQ racing a stream-off can
> see -1 and index vfe->line[-1].
> 
> Move the lookup below the existing VFE_LINE_NONE check, under the lock.
> 
> Fixes: 10693fed125d ("media: qcom: camss: vfe: Move common code into vfe core")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
Good work.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
