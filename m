Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565665;
	b=YYlLgeJ5QaA/Fq6mHcAO5+tC0oS7gWryzYSiKGaRLuo9sfFL/ueohW6FUOdsf8oe6z/J
	 P69gXzuKjZ1VJ3I8vyU8RhUhaqTe/4IHy1jyEwCfLw2Tfrg+UZvlDHVmIY1jgEDfticC8
	 mtP1uxys5DjV836HcOi5yAQDwzjUMAyw0LtfHCTZGWIVM7mDSE30presxCRHCshMcm8gf
	 YFE0bzieGPQAqhU+LuCKLEZd7CIziCdrUMhj6OFyB2bFM7tahTJmPrNKjUcSikqHvX2bV
	 LszMam/Ast/4BOFi2gTNqj8g4fuO99Wb2N4G1d3n9DZEGPv8uJ3rnuCIDfSrEZvZw/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UiPfLfh/V7ACo3idBUkvBqpTY+fQI4LR9ksj45PN1l0=;
	b=D9vlKYWw/cGK4UNzRlAWEk0DrggPxeOQB2fdDs2R4xbVQDtmj0jjoWbXb22Bh6iAM1L+
	 vZuK1liIA7IgDRG7HLByY9Dp1DKqntv7wm/JibttvWRJMk4lFqJ4OUp3/cLN97C8CHq4M
	 +BCZ7UFfN7H+6lZXxgl3fgRDdjceu1/OWfh0r/jops0F92ZRCzfi3XLKS3jPucfG+FDjV
	 HV+Lcll5IOgkwPHQseyjA3jGSts7F+FATzgB100ecqXE6yTMJ+JcaVG2UlQeHZfO4OCs8
	 miMfOR+m7MT4JkwjTLsT//cIt14BLZEa3P9TQ5rcSc263pkXLUXH0dF0RmFvaEUwxUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mV99GlzM;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC464606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC464606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mV99GlzM
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so550781a12.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797565664; x=1798170464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UiPfLfh/V7ACo3idBUkvBqpTY+fQI4LR9ksj45PN1l0=;
        b=mV99GlzMW1C7lzvGWOp9NNj81CiW3Zy3zQly44A6UMmolkWsMcDaxjfB6n+W/OMaaP
         XUfo7hOOyDOBgHbeBlIyU6ysD92pChTeUR/ReJsL/N6r/8dS4uh5CZ9hV8nr4TsbgOQz
         l9bXVh0GCLRvGCHOjS1r2vRQ2CDi0LulGu3/x2+N8msS5S2o56XuoAF3XNYi1fiNZr8q
         /yFC2h3w2N9BSk2XvpW8XBZ+4xPsb5PNUg6yfPEAmNWVGn7GN7O14hBDeVVib/vVDb12
         ZiQjb/L02o4Baz/6a4yzblDro7xvbtIH44gPqHVPfVfYezzJfnC1ThMFzwocEyRgU6sf
         9bxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565664; x=1798170464;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UiPfLfh/V7ACo3idBUkvBqpTY+fQI4LR9ksj45PN1l0=;
        b=U9iV9TJKs8zIb1KlBWeOoW8DgvsYZKm/2pFSq5rvcunhj9/+l/S9wdcTi3dpTgk+bc
         37Sxl0xUPif8YKbt7TfXYCunb6PyzrxvvSmK+a0J8HTPjhol4ByE6+izAzizN3lctNAf
         Fo4ZR2+Vn3NI8zHNr2JmscyaXuNDM6u1VN5m1yS26tipHn2ZhytQjZ5zCQpcP65chwvV
         TZdI/uGpsHNByLqtlj/ZjBVY1L/hKxSW55VjWMC63x4e19LKJDxg1ybUKopPuVCO1aEh
         q1yFCPB6WJTUzMqTfH86rze8Qja3L4mzHBa4k+Yb73PdE9SsSbCnTQFd957LmTD/+gc2
         4HaA==
X-Forwarded-Encrypted: i=1; AL+hErF5akb0dQSP1f8SQJeGrSWdwBymdLse0PEXW120JLFt4R4J5UIWNX2mdRg9gYCa7/5teSgL9CKS/ADyGjcb@vger.kernel.org
X-Gm-Message-State: AB4q+uH+4SY40JPOvbmw6xE05GBMkgLLtYD1qFvQcwuFrQrm271MWTVe
	+lttP8n118F2Pg+Gq7Hg106oTP93eGEBPcm2AskFbkqmq9NHsiQLm/yO
X-Gm-Gg: AZFdTZf449fG2NuPe1qbYdqUQ4nzie8haWUX/1QBsCieNPoebIQnj9+Bh56pr3kpHKr
	F1LNac5AJbsu4R9bRkOfj/lrPCwo18UBAAVyO2w9dR5na7EYD8BZr3sSjd5j4BgoFi4XUQhqrTp
	eXZzZGVSeoVerrmw7Fp+EZAQVltsP8W75As2MowzIzX9QsDpgFqfs7FXD45Kcpr99ZpLPUhCDfX
	A2XUodPsAIwtYCBSR4y0yhwwD3hnr5ALRTX6lnPbnL0F50mAYwmk6M7g1phUI1IdebPBeQj2EZX
	E/5qDUk+iuWi3IkbCEnkv2MEufGfYj+RhzhNkm8cBEW/4HceoSBsgZ7ywBDkzn1N7XfnJzXH4y9
	fXGL3ocKB6U4yklbWh2/T7xOiJ+1JJ9mZhApxEjD+SU879dN853MC+Aw+SmPPaIbhgLCYTox/aS
	KUFzsfzrCZl4s2sxxBj01ubvO18Z/4WJbCtJmlpeef1V3zbyZZWYUz1/FBgQx6RAkQrnubwjvR8
	PjbHIn9tdxW+WIfEh48wBoy70UbUAnb3RKPACX/Dsm9RgjeFF43TpDoeVnbA/14q2vVce7DBEbb
	yj/i6QI7vs6GvcNoeNmhtCes+gI74vP7iMLdWZEjrhTmslyiC7tPorud7/4RliWA9w5nmpSuhak
	+nqSg8wFa//Zh2ggY9i3FQrA3DxkeVg==
X-Received: by 2002:a05:6a21:e113:b0:414:1abc:6eb8 with SMTP id adf61e73a8af0-429e97a9c16mr4334241637.53.1797565663883;
        Thu, 17 Dec 2026 19:47:43 -0800 (PST)
Received: from ?IPV6:2405:201:d028:10ff:4562:5d08:cd88:4829? ([2405:201:d028:10ff:4562:5d08:cd88:4829])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm7719898a12.1.2026.12.17.19.47.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 19:47:43 -0800 (PST)
Message-ID: <fa611159-c848-4185-a729-47b57ef9eef9@gmail.com>
Date: Fri, 18 Dec 2026 09:17:38 +0530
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
Subject: Re: [PATCH 1/4] remoteproc: qcom: Fix bounds check in adsp_da_to_va()
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, andersson@kernel.org,
 mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
 quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-2-atul.akella@gmail.com>
 <b5def3bd-4028-4758-bce1-f619ff8fe922@oss.qualcomm.com>
Content-Language: en-US
From: Atul Akella <atul.akella@gmail.com>
In-Reply-To: <b5def3bd-4028-4758-bce1-f619ff8fe922@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09-12-2026 21:43, Konrad Dybcio wrote:
> On 11/6/26 7:43 PM, Atul Akella wrote:
>> offset is calculated as da - adsp->mem_reloc and stored in a
>> 32 bit signed int, while da and adsp->mem_reloc are both u64.
>> For a sufficiently small da, the 64bit difference is truncated
>> into the 32 bit int, bypassing the offset < 0 underflow check
>> with a small positive value. Additionally, offset + len >
>> adsp->mem_size can itself overflow when offset and len are both
>> large, providing a second bypass.
>>
>> da and len come from firmware's ELF program headers via
>> rproc_da_to_va(), and the result is used by the ELF loader
>> to write firmware segments, so a malformed firmware image can
>> cause writes outside the carveout.
>>
>> Rewrite the bounds check entirely in u64 arithmetic. Reject
>> underflow before computing offset (da < adsp->mem_reloc).
>> Replace the addition based overflow check with a
>> subtraction based one (len > adsp->mem_size - offset) so no
>> intermediate sum can wrap.
>>
>> Fixes: dc160e449122 ("remoteproc: qcom: Introduce Non-PAS ADSP PIL driver")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Atul Akella <atul.akella@gmail.com>
>> ---
> 
> https://lore.kernel.org/linux-arm-msm/20260921-b4-q6v5_address_truncation_fixes_upstream-v1-2-f19b4b947bba@oss.qualcomm.com/

Looks like I missed that. I'll withdraw this patch to avoid duplication.
