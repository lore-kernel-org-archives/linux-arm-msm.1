Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797121275;
	b=2RNJE/QEypE6v8MSzvLnrR5mpMz1u9mjwAVjW73TjqKNJepcI21FNbgnuDMHFfGRTcNQ
	 cOlC6u0yPmwSgBO9LhITJb1cDr8XB2NBjiaTA+YJVxsCNnILQiRa2dW15yCJZ9yjLDkuX
	 /TImrftfUV4qlMgJb5iNq+BH9uo8uIdP3veS8fA9fkXs8ymDlRNC9vbb4k2qO6/FDPM2Y
	 hq5CnXz2fKQ6X6ZfQD6mET8WaEALjxIPrijl/FSAtP8aifHpGppz64BCyD+JsVRU634H+
	 uquQKYx0mW0i4YxigflU8oB5nXHvWPyAczWlP//JlO0f2WedaOh839aZMunzLlaIG4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Z3ywSfQvtO8K3cm9D1RM5pxEwPmG/c8YhcnhagH5NBg=;
	b=fLMomGCIWVSNcwktb1Vi1RSuHMWkMA/WrzXGKsZd+3wo6GBFao4M9qXrF9gnYW0Y8UJf
	 vrnj8aNVCbZYOMDBcVMaQyzBfdLRM3HbyQ5BaMgeT/kVFGKdiebIzBDuOBqTP0Fgf+Dn0
	 wcaUO+YbAfZvBHI6nxvbRJnQo7r1vwNYp91DbeYergJKOorR7n7RYBSak+xpppfuiqCny
	 amyt9+IOCNzilaGHvyeWcTxCXsmwlxXgZV5s+tom/upQ1IdbvhZnNB/k3AdyJ0/b84Bhq
	 TJTzFEI9cLmtB9D/t9IIczuRATdMGE6NO+s2VI7ne0vdxkrmFJAUn7MBFYQNoI5SMHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9F1606A325
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 00:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA9F1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc36889656so5053185e9.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 16:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797121268; x=1797726068; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z3ywSfQvtO8K3cm9D1RM5pxEwPmG/c8YhcnhagH5NBg=;
        b=SpNdVuZPxYLoUkkmCY5RvereNQVHurS2hK8l2zGZCCJRlYOKsuA7AHaKyymCMVxdit
         CK1MvMXZmLtldO2AH/YoTp2V/2imGiC5ywL5eNUGVpU5HHARj5hlRWUjkV1DqtfhxNey
         eyg9c6Ph2y6dOMHe/+6xnm82lp3qKdaGKQvchpr/QkEFYfxkO+YapcmStqLCIYQI2ACA
         HYyuvp5PjlWx72GBOz22CKU5B6LZUIAYNzGYN5daamRyZVlKeZBhK0YEgYkZcOlGiBsR
         QKtJcoXqh7XPuDoL8+2JJLGbaJEhUWqrmI6EA7b9xQy9K1hSGAAXl8b9B9l/TAn10h/0
         5fsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121268; x=1797726068;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z3ywSfQvtO8K3cm9D1RM5pxEwPmG/c8YhcnhagH5NBg=;
        b=CI0OYYcfu4kNY5q5hva+shAPd7XrZPoS08uXNPoDxScHLmXHgOZm28mCZkEBVIAJgX
         CzvIvIdRWqUKfS5skxaRJO6u7Ftfnlz3dhqqEQSgiRm7JfElAEUa7gfKf7vTkeFOk/Sz
         mh3ucyUpDDNdiqGRa3cCL1ww1Mg/3ZD5Z/5Ke8rVFTPxsGEmvuHkhW47t5AiOGAGcLhA
         UdEd2PfI2rkyjUWdCA/3GJoRo3WIlVKhkkHVBNGPi9N4xeM4uroCJYqQYaUkIOZequfd
         0jy1HNiMiP9kJIgAVrvwrrhomlDEQjStL19xBPvIbIVmhltBpK3PSQ0E3/u3dcGKrYvT
         72Jg==
X-Forwarded-Encrypted: i=1; AL+hErFMsekhT8cwyNTH25gdIKR3zGbfx81YDGcwedjh5mTbUGQSgvG2YwftDOAvVyKSbGZtxqu34N+xvLl49Vor@vger.kernel.org
X-Gm-Message-State: AB4q+uH1sHyDjT39H/ySnMPIYF75keqPY2nPtnoFJ7oMxgWi9sGfCp7f
	e0a7JNBF5BfHklGP78BqeOe1+5nVBpBykdfsKQAgMILLqOZiMPa6eKciJogutYk20JY=
X-Gm-Gg: AZFdTZdcwC1Z9KGRhfgM+guw/YD4v3nwudteuU/K9xc8S5qLVZFo2EnriF4GrXErTND
	yX11WMg7phDkRzLOPwcTToRNM8whXzWKrlWz8dNheST1n54R+cj0v01fHvYbFej6r8ozSI7Wxxh
	0PdGj4bMmRn+cjO10T+4zktP4zMwxCTRPObYCKKzdH5FYaCI7sT5oAx6kVNcYdTlPWpN9dzIH4R
	QVcPlZwsUYN90NqM8xRbskZPfbiEYoL0AVUu6zKb3Poyz698OZmcEEfipp5/UNf+6TB7ENMi6zG
	mQinXWMsqeekkFXYd7C96eMrgPy0MAM+/8DuQp/mmw6D4SX5egd6g03YaopXu4znR9g2lNDd3bM
	1UW9BR+53Gaxh0DCMaaEHrfi5+EYwTkpF43sjsduHeY/akFrU6ZsLOfYKmG90t48wMCkXtGnBWf
	qZs4HpGdR/9zTXwsRulsE83nAh3/WGRhPF9JHzQSYpNEuXwllY4rBX6eL4nLxuvHqMmI+C+Zr1G
	H9iuCbw/pJWjISiQahoL/xrorx4cNmLFkczTXpnsD25D3ycIO+/ZpQUBF0nYj0gFDLdhWofDtKv
	y6Wx565Cu8/3s5HtutzvRwjFsGPp8+cUnc85hCozie9cWw8d/35fEc6JNUPqaB4=
X-Received: by 2002:a05:6000:2389:b0:4b7:760c:71ac with SMTP id ffacd0b85a97d-4e55ad9a073mr3845400f8f.24.1797121267770;
        Sat, 12 Dec 2026 16:21:07 -0800 (PST)
Received: from [192.168.0.167] ([93.107.73.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm572026f8f.27.2026.12.12.16.21.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 16:21:07 -0800 (PST)
Message-ID: <466d2ddc-2526-49ba-acc4-d60ba37f6062@linaro.org>
Date: Sun, 13 Dec 2026 00:21:03 +0000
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
Subject: Re: [PATCH] media: qcom: camss: Use contiguous DMA buffers
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: David Heidelberg <david@ixit.cz>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, Allan Siriani <allan@fatecpompeia.edu.br>,
 phone-devel <phone-devel@vger.kernel.org>
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
 <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
 <202f1240-87e7-4f6d-b594-172248c2eebf@linaro.org>
 <20261213010653.78eb7817@foz.lan>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261213010653.78eb7817@foz.lan>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 13/12/2026 00:06, Mauro Carvalho Chehab wrote:
> Hi Bryan,
> 
> On Sat, 12 Dec 2026 23:02:19 +0000
> Bryan O'Donoghue <bryan.odonoghue@linaro.org> wrote:
> 
>> On 12/12/2026 16:41, David Heidelberg wrote:
>>> I'm afraid this commit made a slideshow from imx519 and imx363
> 
>>> (downstream code, thou still, not shiny ccs driver yet 🙂 ).
> There's something broken you your e-mailer.
> 
> See, the above line was actually:
> 
> 	> > (downstream code, thou still, not shiny ccs driver yet :) ).
> 
> But you ended replacing :) by something that causes Patchwork to reject
> your message:
I clicked "Terminate" on a prompt when composing a reply wasn't 
intentional to send an email yet.

I wonder if this response is mangled ? I assume not.

---
bod
