Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565767;
	b=PwHS3anmPOAw4kfetT8Kr3kSX9b7DfpekFrLIZwNHCcXPl7FlWBNb8uBnPFnhchXnJ2s
	 oNsG6EQfaL8gl1H76KUKyFLmFsfX4AiOUYWfjBS+I8b9bi+XIm0olqpLbG4Cl+wiAH989
	 bsVAOsFNTHB5b6nH2H20IDGqDmqRFFJZjBhxwjsWV8WkoMy6+/dO2A71ROvG7cOgGBT9Q
	 UrMPrrybQzKW1AVVz2cvkjjHZk5tlvvldx5SzEFypxK6+GepE0vIKX4/unWks9UP3nnEH
	 /bcpg39uryAGkJEqsdSd4z0mSPOcG+Vdszeq7BoA/ySn9q9T2vFosH7/bhO5jB7P5Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IzRrhCV+dliAvIfEyLMucr+B7Ju6aPjML8dPC30oAHo=;
	b=MMH7nCQRW1T/rFQqAH7G6QCUnXc23E0GN5gRty9sZA6FbOBfDfFwyjkPVHjrc6DCet8H
	 qKp2ihSQTA7o9bMRZWk+ia60g3i4NOhJIhD2eY8dX8fDFrpHz0KFjaCHXp2zlF6TL/typ
	 lolrtacR5lJmzuut+lvjUw3I0JuYJY2RyuFWLeoDANUGmpBLBUxlff91LF2HRo71FOyFD
	 Qzq0GIv4QYIQBNbR/1zu7IsaBl3Rbi1I6c294k3AllWF9P6wPNXhP3Bs2I6xDzYMtbM1r
	 jBTuix+vs2xZxNeLMkdDVqw5nAz2ukdiXqRT3U4Dr77jH2lsjqUW+GwIDkeToHYXB3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DuzrmLS7;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB711606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB711606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DuzrmLS7
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b931543721so934525a91.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797565766; x=1798170566; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IzRrhCV+dliAvIfEyLMucr+B7Ju6aPjML8dPC30oAHo=;
        b=DuzrmLS7C3BoJjvIvDE0zHKdCZ42oEIqnsUVnlPbzVeiFQvE3MUYIiBicGfqAsw4yI
         jBkxaIX/rjnFlF9sqteaJocWELG6XqE671vCXP9qgafu8Ht47fvAoeMSJ4DOPU4lcnrX
         dm6WSEjnfp6uErJ1A/ySGY0ftj6utRSVk2TX+vU61hCgjqDDRbS8I8fbzySm0Cxs0OZy
         goP2MkzjDikxnyd4IIxWN/fPiGgX416ooKRXH7wvKKKvHoL832ANVWkYuVs+KyxMC7gm
         PxNvefPW4l+3EFEpRd2WIdWBAk1A1Wb8zl38dTpObqH75BXq/sYAqQSrGRvaYbdl52mZ
         LZiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565766; x=1798170566;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IzRrhCV+dliAvIfEyLMucr+B7Ju6aPjML8dPC30oAHo=;
        b=NcmMwSlVpFwquzF9JCpJ8UTOdOZxIpppCIb2JFHfgcIgSys7vpOH9GFcWwKLdgCNKE
         0e2s7ilaIiykzOkv/sbX64AqWnoZ534rZIPIzhs5oA2hsIGSCYWCs2yZEb4RF1iAF1wA
         rObzHguE5S6I9KyHD3FOc4bf7LB+cS09awT+HAXffMCNAjLPwA7vCPOMYlntg5f5SIaL
         iKoDMm5RtJ7oFk/6O3iDPj7JcY7uo/2edJ+IYG7hYzKc8PZriA1FCzO3vt1/yCYfRCNK
         +WVVh6WWUUXApA4N7bLfzXLsL1VLkqHWjFOkHmsUkftI3XBraM75ned1MNySgQXWA2Em
         y1dw==
X-Forwarded-Encrypted: i=1; AL+hErG1X+5mGYQhOwhy0jOCeeVcEnRloqqCHOIkrs6za+jiLsWdsuZP7yFbN5j75MvlONBtmRU66RCwx6pru6eZ@vger.kernel.org
X-Gm-Message-State: AB4q+uF/BE2M0d1gcmkuAfOlsCh3xTcEkkL+F550Zc2an+3jRCe8S1Vh
	vZ/zcGm08JzRF91NxDETuzo59MMmAd1hSKkAW4vc9YD1tb2UmCw4TwPa
X-Gm-Gg: AZFdTZfyvWKerckZV7orTZLnls1cF6csDFqCEGsoNEt/VzZuNwXq4LRzOK64PUxHvG4
	maUOQXTxA4CGqhV6zBoGpucDpKvigBR+kj+rE7mqrfNsKwIxyNvnbnqbiUK6iY00RNVjlNJK0HC
	tmHPtWysyBNjpc3zmbDG6Cw1vjbIxeg4FnK/+P7V3eHntHnuCZMTccy+SfdA0eICXCRpnDx3EOL
	W9TB8oHkRX96ZbI/xnbsH9G6V3lSDGD7vcdqZwOq07YSQ8d24GWR+jdMpGElzIWd6ymm8hrWJEr
	C9RfrTYPQ2eT7VEX/D3XK/tleFrEvjSN3zrzrGL7jm1i+0L9ELbYgw9AufUvWRz85W/A2vyP954
	loQZRr3hDHY8p7Hyi6YZUY1QQnXmRRtjW/oJxx2pTptjBIfMM1NNQAn+lOsvwC4CVRCpNCyunbI
	WmhKD5F1VPrrfBVoJnlslW/YcaZ+VDbYaylmRbhlnjPX+MSnKwRWzzrL1UZJ5nvTC0Q0i8GLcUU
	Hte5+XGwr1sq1pY01ixGmHosHRbD7SAcOugmTNTDPlJliYHtagH16t6siZNcvRgdumuQ5JLGPwA
	MRdPuRO8eYhoZlbMeQhEayAHycyy0Sf68PrEUXSVvXWO8Zk59f+IzFw3LZv2QKi/hSvgCZzSY3m
	iT7frxJrduYNRzGPJu7/1OC/WCRzDeA==
X-Received: by 2002:a17:90b:4a49:b0:3b5:c6b9:7de6 with SMTP id 98e67ed59e1d1-3b98f6bbf05mr777317a91.51.1797565765689;
        Thu, 17 Dec 2026 19:49:25 -0800 (PST)
Received: from ?IPV6:2405:201:d028:10ff:4562:5d08:cd88:4829? ([2405:201:d028:10ff:4562:5d08:cd88:4829])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc445sm19330236a91.14.2026.12.17.19.49.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 19:49:24 -0800 (PST)
Message-ID: <def78d80-be28-496c-85df-ec9c25c99b42@gmail.com>
Date: Fri, 18 Dec 2026 09:19:20 +0530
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
Subject: Re: [PATCH 2/4] remoteproc: qcom: Fix bounds check in
 qcom_pas_da_to_va()
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, andersson@kernel.org,
 mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
 quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-3-atul.akella@gmail.com>
 <4e5a3fbf-0056-4645-af2c-da32afb54aec@oss.qualcomm.com>
Content-Language: en-US
From: Atul Akella <atul.akella@gmail.com>
In-Reply-To: <4e5a3fbf-0056-4645-af2c-da32afb54aec@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09-12-2026 21:44, Konrad Dybcio wrote:
> On 11/6/26 7:43 PM, Atul Akella wrote:
>> offset is calculated as da - pas->mem_reloc and stored in a
>> 32 bit signed int, while da and pas->mem_reloc are both u64.
>> For a sufficiently small da, the 64bit difference is truncated
>> into the 32 bit int, bypassing the offset < 0 underflow check
>> with a small positive value. Additionally, offset + len >
>> pas->mem_size can itself overflow when offset and len are both
>> large, providing a second bypass.
>>
>> da and len come from firmware's ELF program headers via
>> rproc_da_to_va(), and the result is used by the ELF loader
>> to write firmware segments, so a malformed firmware image can
>> cause writes outside the carveout.
>>
>> Rewrite the bounds check entirely in u64 arithmetic. Reject
>> underflow before computing offset (da < pas->mem_reloc).
>> Replace the addition based overflow check with a
>> subtraction based one (len > pas->mem_size - offset) so no
>> intermediate sum can wrap.
>>
>> Fixes: b9e718e950c3 ("remoteproc: Introduce Qualcomm ADSP PIL")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Atul Akella <atul.akella@gmail.com>
>> ---
> 
> https://lore.kernel.org/linux-arm-msm/20260921-b4-q6v5_address_truncation_fixes_upstream-v1-1-f19b4b947bba@oss.qualcomm.com/
> 
> Konrad

Looks like I missed that. I'll withdraw this patch.
