Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941400;
	b=uVI7S7xjyoIuXJVFgHKti9xcqGH/4ecYDmGh/Igz72l/aNTXACDWZ5hvUwv4Jpb1Avnp
	 H5FhOvPOPzM5LsX5XrmHHfd8qftedJ772aQlzvpAW56vdGz5zJnvmTKlgAe1Unkqpnpt0
	 3OLFD57ktJLxByNzP2fJZCPCroEv9EOA//MwVuTQwFOLgSjtt6aRi2tFMA7BO+uGvNk4C
	 x3Dc1Qa+5yuCLq+AUFAIiu4fUU4Utl0zMwx0DEanVQJyZ6g4XxYHeFeMs/DX6DfbLSZB3
	 pleDaiGUGYEMmfHf+MtiZY47uE/tLZOooLgeivP1O/aotJpP7hiAM08cteAuT7utUPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=l1qAoauHQQiB1Wk0GPVbKyi8w0Fk4bcnBqB+XJzpUkw=;
	b=nsz+attWX44b7dip3dpQ8Co/1gCJZuD/F9DYlmWw5X1YlYJJfEol2cWlL36wfqq2yTlI
	 GLodUgGj/nk+WEWGRaV33YzJe1M++MrEan/N3rYfE+vfUf8zq3o1Yp7DagMEUh23QzSw+
	 kt6iOCeU4t9WGIo7DEalZd1WpgZc5HsEIhWU24MZBhGuNzIr1vqWN7kuAjxAWeJOXi8BK
	 MpjnQmfAhTEgWOCjdzhBYDpHN9RoFmIMDQIzwtHm2h0OvZelUgLTQtHlNYNVVgSzPuGPw
	 m9y1vFAVy5C3CaECT2SeeREp8w3Q+prUsTHm1stiTgJV1U6YVJXtrWTnkYL63ArI78A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vSJiJhUl;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA6A606A325
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 22:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA6A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vSJiJhUl
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2948c65dso720025e9.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796941397; x=1797546197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l1qAoauHQQiB1Wk0GPVbKyi8w0Fk4bcnBqB+XJzpUkw=;
        b=vSJiJhUlODeOGCQFPAO/xeHRj+nbOjdIc3GwptlfcG9gfB5b/+thSRF6G8mOPS0CcP
         zE/cc0oVgFIcC3kiukXBPu/8x/vP2cca/kPuMtSpCQ/10c8XMPVMU8GWywCPbLphBad2
         HWb+z6Bn7tXKBm/e3h/yVqg8Zyk4crn0VTRmaPeljdzvPFyT5yDnlJQf3kWl6AZ5OB3W
         L8V/2Z+jH4aa3f9ZcwlW68lySGgmX6dID/c3SLUYUEXkz8F67ihRyaO7L88QMAWXwT3k
         WXjXKylEtwvVedvn6gYX/wWLS2n/FYuCfRGHKeIWUIji2uVu3trXS1LYmagiTo45o5Bh
         cg5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941397; x=1797546197;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l1qAoauHQQiB1Wk0GPVbKyi8w0Fk4bcnBqB+XJzpUkw=;
        b=gxs751LRAjZG7g91jzJIRwEerRjOWvwc3voFMg6zS5ioElnUlnX5kauQmAIwje+QqJ
         wWyrp/ZUa6X2eOv17aasKGJ8gcj+fh9c5XVOCDtQ/UGS6TtZwzapoBoDYmh1uSBbKZl6
         CmU/c23cMOiwh38EzfdyHvKV9f9huokIac4pinSPGTrcBK0asaro+BS52JHmn92L+i4/
         fhb5jEle6Nm1i8qqHQAS8/SzhxgrYzhNWnymrQaTKHbioVpnYTQeTqUJNEtIf4zal3uM
         rWuoOwT+Un9btl7hJckew0ToEBYax2iqKyNDLTwuBXOoBfHrMVjgVAVmWiZMu0ctbPPq
         M8PQ==
X-Forwarded-Encrypted: i=1; AL+hErEut8Xu78znBecBv4F/FRMBxQGrxftF+bOzz0olh5NmAGKpgHwIXIsozv2PC3j4JBQanvQOG518/hbsFMpn@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZdOTNMOSbqOxK9f7WMD5gJ2JUArj1GLmTP6ry/KxznNb4us6J
	aOA5DdeVvJTdRnzVsgss5C4LIuxIPUU2Oik8+g7rTxTuk4wwKQJBZLezW+c7cl8kyEI=
X-Gm-Gg: AZFdTZdh1N1bMtbH6UgNykVyJlRHfxF33wjQxWbi7uZQ7hETyLYy2u2w7SbN4ey6Fbe
	x2q+GkPHTCr275PqEXHWZB3Vb66kR7xQ0LQ+2JBXqKYhO4MUrvbXgRNCi92KB34KYssL6wN9CZ+
	uFpyBMUAKhYVTPRQM4xb9gxok8yTOkSj8XKbkw5cNN0D7F4RtC0Q9A3GiJKPniPUNBepa+NMDDg
	Ar6VYrU7MDr2emhhtNyAPnty8mTsiTBvZv4QlE3ud7P8FaGXQpZ69uNJeFEJJmM35xIzeWJ2riR
	fGR6GpZ1muDzRbhkebKsbNY04dqKVc4nFQLHEZicWa4EaAAazm4S6QTFpH7YhIRqnF/ezYP9T+O
	yhpNG1gGhY7bed7pFuKPLBt5BkdvwS9oVSk56vtguZ4jCO3i5LDFOrhKKUit2fpDI72kbKSq+II
	/FukiJ0+GB7G/28onIf56EEPAXfYJOfwRWZWoqUIocfbitXecxe7QY0Wh9KxcsYkShDhLSEpBUj
	1JSYqF9HmBFd21r4j5AHybSzKahzI52WC9Lxv5rh47BgEBWQtt5+Le42yVSxYhWiowovCes5w9u
	bvjFpIec49q/DFtIqY7/8IKR45jg4sa8ptrj72Q8
X-Received: by 2002:a05:600c:3e0d:b0:4bc:2616:6f91 with SMTP id 5b1f17b1804b1-4bc27a34038mr14088455e9.25.1796941397594;
        Thu, 10 Dec 2026 14:23:17 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm588515e9.6.2026.12.10.14.23.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:23:15 -0800 (PST)
Message-ID: <0a838c76-80e4-4f90-a9a1-9b4eff5f5bd1@linaro.org>
Date: Thu, 10 Dec 2026 22:23:13 +0000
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
Subject: Re: [PATCH v4 03/14] media: qcom: camss: csid-340: Report the
 hardware SOF timestamp
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org,
 Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-3-c271022b4b0d@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-camss-hw-ts-v4-3-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:53, Loic Poulain wrote:
> The CSID latches the global timestamp counter at start-of-frame into a
> per-interface register pair. Implement the sof_ts operation to
> read it, so that the frame sync event carries the time the frame
> actually started rather than the time the interrupt handler ran.
> 
> Measured on QCM2290 that removes around 36 us of delay, with ~8 us of
> jitter, from the timestamp userspace sees on a 60 fps stream.
> 
> TIMESTAMP_EN is not at the same bit in the PIX and the RDI layouts of
> CSID_CFG0, so replace the single define with one for each.
> 
> Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
