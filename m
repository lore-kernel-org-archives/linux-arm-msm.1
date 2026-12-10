Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941809;
	b=Kl/+tDRIiaLN/QNMk90yBIPQy4isAbW8rRIQ7pJ/ZmEsDB+sLN1N9hQKPZtjzWRvaeHa
	 eYhHr6Uw3Qc26kfai8dJU5EKPemOmNq2G6ph2dzE05KriUgzMktKOhbB732DE9sV5pU0k
	 7m5fkkOGZWv0M0rnpqNqpd+ZqkBtQYefALXBBrGkaMBS8eMCPzgJgDVutAZSTjonF4Q9s
	 GwWgHhVwL1xXhYwagX9k4IFs6uWP7Llfo1BDLMgwGuMCaVQTD9amnt+1nMmaJmRQrwcqN
	 HSz1bGh1RL4zFHuXYNRK9Txw4gGDaLo2TJH8QRVDtM3OkiAlEzdu1YOz/Ql/zjL3k6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=F+3qB4hPNyaPWeWEY1Yffm7nXmYaUenFDBoN2oY1lJA=;
	b=ffqESGlma8ti3vfzFc3BSwfpXM3rQbdU/n9G7GG8Imn1otsR2ngMzkL5iBiJZOadi/xu
	 oJFjASQ4UFKSLTZIxNSoozKDMlryAiPSS8O/pe77R7wqzQbFCwPAf7HI3i0LM/cpRibnc
	 JMilNFIw3wRFEYJ4vohvYXepP9kmA/ds92ws893KwK4YgM7xQj8usilih+gI+1mAaoLLo
	 B8pam0Uou0KAu0R2AtK87LOoI4SwRXUA8T5Scf+uQGk3q0NWkCTIMohnK+A7uI3nalk6/
	 VHxcGCvzC2pmSS5Xk/t/L71EhUZD67Nifd1L0oRCBMOghxaWjSYkNu4fAqP6UA47IJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ceEZbMv0;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA2D3606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 22:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA2D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ceEZbMv0
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso3230945e9.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796941807; x=1797546607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F+3qB4hPNyaPWeWEY1Yffm7nXmYaUenFDBoN2oY1lJA=;
        b=ceEZbMv0/pnHS0tWqE9rryLC3gJqTZZdcR6UgHMESPFiDKMAM4cmDUfq5iV6ipuiWz
         2mJeBxuuPupczMboTh1H0KOYNOPu3I6CsdHJazuosf/0/HSIA9husaoSB2XM0TFUrlSV
         84JVgbFDzvmYqGLOybiIxhFFhL13gMHTI/2YSgXAsw8ea5pcd3lISFf/gMwS5LpNTZgm
         y1ZzK80LxsBg+pqUG2WsEESVxLty7lL/2yGf1/PqX+ygA0imeX40o9tJod9FFvqFEw2R
         gzryaorI0JOH+2FxhW7j7e0wm4/wutBABoBPUzQr1zo2bG0IbDpbqRSERz74xvXIGW8m
         i9Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941807; x=1797546607;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+3qB4hPNyaPWeWEY1Yffm7nXmYaUenFDBoN2oY1lJA=;
        b=ohgVM7vGmtBlAh/4+i2F2EwEjqIHGi62Z5q6FDPmicgxLT0Q/cmL3rhkyOZyqWqSkX
         ifdDRvVM0WQB9pFnmDd8LKKwrJx0tlEGWtNNt5Bm9NJJgD5ytH+KULP8smpvRU6vXpW8
         h13ppfiKb7CcuGFToprPYkJ7iO78m4eHIv9S8j2xfDsqD2Rh/8xo2TrT8u6aNFdQSr6f
         FE5xxLrdeOwSTcAcQZ9AdjZCsgB3ZWs+YZ8dSdyZnwq4TVvftFZm7gC57PIpYriFWL4F
         EWuPgXGnP5RwOlr6I+3VCV6YByIvPGC0B07t924wNCyX+drQhy3o02OhrqeM8xuLhQOk
         CJ5w==
X-Forwarded-Encrypted: i=1; AL+hErEs7fHZtT3jn28uJjYOqZF6IrEV+5Vfwh4YyoYlfB2CKAfVVknfhlBZiZAnnjXSZoE7bGLe8W97XettM4R6@vger.kernel.org
X-Gm-Message-State: APuU4Z9oYXqcm+exsUwqU3rWwbs1EDchD4NXydLuO1IpcVSOdDWlUJoh
	uwwkuhzaoPcIa2yQL08k7vD3bMELZcSXaVXSDImOztS/y2luqm+9urPe8hXYoNqDMik=
X-Gm-Gg: AZFdTZeHIA7aLyfY6Fo8BZVieyVlvpDJ+kBviEadOtS7lud5pL1dxM9ZTU7F8h5/INB
	g53kES8r5ifH6ubRWynFU8q3j9Bk59Ao+MIvwTXpxfSSjtfB4+9xeD4jvKn9vsR3SHM2wBSxICh
	XNPhJc7lIm/l1thGa6xNgi6gJJ+hByLrpLxoD5jtt+q9rlPyk656gUEWh/0UWtqn/8fKuNgSou7
	dF1kB9WL4xEMArrzNGumg3fMhMN4CfTKvH2Qbt3AQANz0cqVYtuDTOAvAERFi8089upIIpDu1Em
	8lZn7wcSkGtA70you6NMIHq/YVtN6foAcOKzFGfEJ3fsXUWUCDT7ZhRdaPJhQrubzIzZtPHXQK1
	kcqvP1VzLkbE7l9lU7mw3W4eCvJS3Rs547SdwZnUa90MtzQ74pRscNg7iuqUQolsc2j24Nzva+W
	/PDT040xy0SzrgcoC2Z0vQoOAHKK3SqvTTNwnXxy4+rSRJeKoXP0iO3JhjkjuYi82AeUbQg4Kr6
	yJ2xLZzlXuHwPqqF9LZSwThVXE/Qbzgknbevlbk/1NfWIROA4a6JBStkFEvltRr4tLHQVgESQbC
	fgyPf0XGn6e1sBPrX5ZoeJCFmUOXEh6Q+AZ/cbFt
X-Received: by 2002:a05:600c:3ba4:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bc27a4ef4bmr13476825e9.32.1796941807313;
        Thu, 10 Dec 2026 14:30:07 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b118dasm5663695e9.2.2026.12.10.14.30.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:30:06 -0800 (PST)
Message-ID: <426be33d-c6b4-4293-99fa-7958c3ae2fba@linaro.org>
Date: Thu, 10 Dec 2026 22:30:06 +0000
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
Subject: Re: [PATCH v4 10/14] media: qcom: camss: csid: Let a consumer hook
 into the frame start
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-10-c271022b4b0d@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-camss-hw-ts-v4-10-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:53, Loic Poulain wrote:
> The CSID publishes what it knows about a frame start and leaves a
> consumer to read it whenever it next needs it. That is too late. By the
> time the VFE handles a buffer done, the published state may already
> describe a later frame, so neither the timestamp nor the sequence number
> can be attributed to the buffer the VFE is completing. With two frames
> in flight,
> 
>    SOF_0 BUF_DONE_0 SOF_1 SOF_2 BUF_DONE_1 BUF_DONE_2
> 
> BUF_DONE_1 reads back what SOF_2 published, and the two buffers end up
> carrying the same timestamp and the same sequence number.
> 
> Add an optional callback, invoked from the CSID interrupt handler once
> the SOF state describes the frame that just started, so a consumer can
> act while that frame is still the one being captured. Nobody registers
> one yet.
> 
> Signed-off-by: Loic Poulain<loic.poulain@oss.qualcomm.com>

Not so sure about this one myself, feels like putting the cart before 
the horse wrt stats/params and syncing but.. hmm, will get back to this.

---
bod
