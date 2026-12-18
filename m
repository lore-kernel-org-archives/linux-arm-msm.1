Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592411;
	b=o5HAqwowReeDtDU6KpOJ9dKL7AabH3nEpLNG/WgfbzeLoMwwS7Lb0486vJPAzvxsl4OW
	 JIJhUUb3uBO6kknWQz0E+/hNBgHwzKFOOXiB7HStOk+0fgFGiPM3qYXssLTxhxHVjd0cL
	 exqovFKFa5OwDYV4bt4sR/HHDmRCxCEuBitjNN9v8HruXC96Efr9sTugLizTV19PxyrNt
	 uO0HHvEXw8iX3iF0J26I/hAVdc0va9Fghm37KwVlCbzugVe1dQKm0cEMsU7+qGYhbQGGp
	 IxjWFYDkMHMhWK5VcmfqQBrm1dnhVzt3ljM8EJUdLWt4OQNJTrpTyQ8QbsrsGsP/KpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qcZuc8P0vO9G8bdX54uC63Vhg5hNv9OZ8rslleRqqI4=;
	b=Vcx9QakBjY9CFRP7qyn7WYJeSWU9MrCdIy6h6sO4GafhWXvsCVNBRnkNjfNINDmeLna2
	 d3upbegeedqREW2/HSFIbS0P4dDjo4ujhItgpz9M3y2FPQybIYDpV42QUP6rH7w8N+J9T
	 Jn+EYxQk4aS56WMWqT6cXIK+99STF1PO26o1BXijY30XXypdOlBbhbZta6NoUU6oTc/Sh
	 NR76M0+1Y5Ekzwfnshd/iYp0s6nKSlHc0ehAQaQqxkbruFv/M2le19ksKSLunQM4GzOEL
	 yNRvHtYuN0s9wbbCq2hK1MQg9rMOtJHv+dfhRGQkPKx5GYq/WjwyxmX70Qw769pbWrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zP7Gg0Iq;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C22B606A683
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C22B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zP7Gg0Iq
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso4574245e9.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:13:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797592409; x=1798197209; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qcZuc8P0vO9G8bdX54uC63Vhg5hNv9OZ8rslleRqqI4=;
        b=zP7Gg0Iqs4AWWsXvIRL3+0/sPbEvn8IMp2vs4N2cxpKejUlZdoQlqYXHuef224PwqW
         WM3t1kpd8We+TOH6dChStELXG0E67znnSJuokLjnhF42ESm5pc8d9+Sjk848ZOlJvcQ+
         S2MuwURqh+3HQBpIPvgLRAm7kso+YNorxsbyq+90Is96KG1543YUDf+MJk4UHI2RtaWz
         NU3akykDPf7DiR74CexzPUM0Eiqc+tPKwR43rEynO17iNamJyhSCENgeOX4KpUI6OKKd
         BctGPfXFcSYpT4lCEebqBoJE+wfv4FjftJiIM0dyGctX/vBI5OR+M0tabyNv4UXD/JAx
         RsIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592409; x=1798197209;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qcZuc8P0vO9G8bdX54uC63Vhg5hNv9OZ8rslleRqqI4=;
        b=rVtWfV7egqRTNceC+vH5H0CVhzGmkVXu+iQz8lYpzasBi9OxZvGzVZXzn43Q4tRy/l
         OV1DyTvtud7sWfOk7TPRfN5uxaLG8lgP/MdwtVjKRCOiFteapD4/8sOpG84vy00xaLVK
         cTOiWEKmMJ+G51klXjvYPao819Vw1ZhbBNZWsmdxFNEZqUiSeHfOJFqWiRqiaX9EDpB2
         vHqXdiyWIVIt0ZKEk17Z+Ntg1uDX+cvUnHQAjBz+0UwOiWQ7yHd3xx/+MGhNWsS7URkN
         YCwMlwfGaI+iqvGMXWgzxCIA8WcN0jBSSyJYX1xJ4vsRNYw8DZhfvyHh6OCOGiqz5CvN
         qB1A==
X-Forwarded-Encrypted: i=1; AL+hErHRZLOzLN1JDQzFHjy1pxLFNjWv0bcZ7RlhojHp+OkqBqQbBKJHTCcMUp9ey5TBKov0pn+ZmCSfUdiGMdZJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHkrVdkeZpSi6PAbxoS5YwW9DgPLaVqPHk55CsZIKxk7LP+NEa8
	u/F/GH4wPqlrGIt3IMaCBXeRYGB0kC8b+j2qUwiSvSzye3ra1dZyKTWa3x760BDkMrI=
X-Gm-Gg: AZFdTZcsmAkLOpWpScQyxC+QlObT8/j7bc3HZFZ0oixXW4wLrOfQr+8saprYQLzRoDg
	2U6mM8eOYPgOhYetUjFfKNhmwi4iJk8mxJuDNByybT0YqYyNAxDFEVVStpYy0VelhcxQt38IMnt
	fKsxjAfFin/VmhZLpCvhtb7T/a2gaI8x+vT1iuC8U23rGQeJfeZxxn6PFyJ62ucD0g/DiP9K6Gb
	uoaDOtJphDh2DbjwgpPfeJw7kJtoKp4MrZJejwCeOXo+epQ+z+wmRntOoqhBXszIMEyIYO2cMv0
	NxWqtTMk8vWVu8cMX98M0sr6AE71d+nSeFhQ7u8uZLPXn5vfDVy+I92nxUmNpulBRn98bfGTfg4
	7MfjuBZ4fkkCYFseZBr2WJHNFnn5n4tIlFdXfGzz/EtzwCXYRjVg351Az/wHMj5GIUQk9pzfPAX
	lMfXMjamQnoyiwdIhaeij9z4mm+ld2Rw6btRyEeVIEle65Y+/KpzX37eSeRH2LzVxLaYeNbRCgc
	0ZtH+zdODptGJzVkWb2sW0uNaWmjf2hwlKBMOImIkkcoXCp70/HiPnrIRaYWuZCRC6APIkW+Xik
	SNvMxtynge8AfkwIFWLIeePR2x6Pdif2gjuUFOOVGv7/RwvXmT4yLgagFCkezA==
X-Received: by 2002:a05:600c:4c17:b0:4bd:8d60:42e0 with SMTP id 5b1f17b1804b1-4bd9900e904mr86327365e9.11.1797592409268;
        Fri, 18 Dec 2026 03:13:29 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm14210228f8f.3.2026.12.18.03.13.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:13:28 -0800 (PST)
Message-ID: <b2e9692e-2849-448f-b977-edb6b26e772e@linaro.org>
Date: Fri, 18 Dec 2026 11:13:27 +0000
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
Subject: Re: [PATCH 2/2] media: qcom: camss: vfe-17x: Fix out-of-bounds line
 lookup in wm_done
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
 <20261218-vfe-fix-v1-2-fc08a3869f4c@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261218-vfe-fix-v1-2-fc08a3869f4c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 09:14, Wenmeng Liu wrote:
> vfe_isr_wm_done() has the same bug as vfe_buf_done(): it reads
> wm_output_map[wm] into "line" before taking vfe->output_lock, while
> vfe_put_output() clears that field to VFE_LINE_NONE under the lock on
> stream-off. A wm_done IRQ racing a stream-off can therefore see -1 and
> index vfe->line[-1].
> 
> Move the lookup below the existing VFE_LINE_NONE check, under the lock.
> 
> Fixes: 7319cdf189bb ("media: camss: Add support for VFE hardware version Titan 170")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
