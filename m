Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424169;
	b=snjnhFAexIRZvRT7Y/JBmxa4G3W/8eDWJHUBgfJoENKXm3UInzsY4Ex6vr1mZxKaEGTT
	 SFbfZCqkNCAVmWgMHYNqkypJfcSc/hM1+aLbRI3kw+Si8fo1L2noHLg5rGJg7oo97VBsW
	 bkCzs0D7gWh693RSE4RspNH4Y6DLqALn8nTLfDmknTGz7slnZ0W7hOKAvRsqpzz0ljDW+
	 awQWrR7yv7j7kH1qsW2xdWUuLtJLSxcTzKnyGN4y6bU2OhLG77atG7uTSfebX2PK2DuVa
	 tQMQ0nzSO3UR/Tyhm3hb2l/Hbv49UQfVgdRcrqm2sgQk5s3flF1bcthpm4EpSEPwKlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=48GkOHqexmMHYRBFQDSPm111I1QJcIH96x2+dGq/G0c=;
	b=tzqssN26udE5VxeP086bujUfDBBwlc/D6BhlAUHYF9UGw28tWCYEm2MHusRKFF1erlHP
	 llm1kl//yzCZnBHIEqqW6nXc69TtOustX4RrT5ddx1nE6HFEWtz46VTeisFAw8gRSXwrR
	 dt5q4mSwTtAgsPMYg/6SsstuQ0VuTBIhtxcVXGBeJ9/j0EdGZnWAdgqOzToPMbf6fDnBR
	 x3R7NRT6FYFDKECJ9dUOsZAsapKXKDyUhyuvOyLY7F9jm1kSu/bBJ9sguWtINInbVVp0o
	 gYoOqUFPR/7lBiVIzI9xb98kHnfOas1IqEv9PMTi1tCfr6nCEw4KBwaXpHKSmJ4r6gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u+Oag4YA;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13DDD606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 22:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13DDD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u+Oag4YA
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so11789595e9.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 14:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796424167; x=1797028967; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=48GkOHqexmMHYRBFQDSPm111I1QJcIH96x2+dGq/G0c=;
        b=u+Oag4YAkcr18XF0BaFWeYTpY/3IWAq4DmjRvjuREEvCAoqiu3adyYmK0pDvgc80EX
         WMsYOWdC6Bk5F7fZ3FSaCt0VIOQUg5CkSLg82Rnnn1j2WlWnV67vaGlUHhh0uUEpYKwd
         lq0IcZ8eXtkQmz6mxHIrOP8J2lzXupv1NtfqoCMNdKdS9HvFtohJsCg33c7/Z7GP9/8l
         UPE7ZEXMcUK3zstKh0SD7BJN1r2kV+FRhmdOaCvOxwONqpioaSVXZEuo95n8htKPC9Ox
         rj1hZDS58Z3q+QRGrEiBIssRDB75k+4kxgGJD8HA+cwUzRyGulzbUoWPsPtc9osnVK2X
         nfSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424167; x=1797028967;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=48GkOHqexmMHYRBFQDSPm111I1QJcIH96x2+dGq/G0c=;
        b=a8mKXVy17MDgam0oclZFWOrB7cf9etkYFqWXQ4jz8AjVsJFxxfD3THKd0KP2UdpIF3
         z+D0K5OsuBxAHi6uw/D8dTJwHbzRJROkgcHo3YG9NAX6y7C+LDbzqfa6CdYRAMkU8ThB
         2C/PI0Mv8QY67URAkgWn0pFlZnhqpt4GbggVCQRd/N1K7QfbenbvpN6xJA/OQrPb8oCc
         umn6EdaMRD20D0YkdBeEbAmvXgB5Y4iSZEsKo+Yem8sFkRcCeMuVFUojmZOHHARvHmVO
         EpdhhUUQVkfcgle4C0YccAWK0MgzDFwt6IvtPKj1nZ6bEieait6RoYxhL2VbFjt4YI4r
         oEEw==
X-Forwarded-Encrypted: i=1; AL+hErEjIaf0CROxZea1dXtoXFRhwUb6QtycjF2iMj668Z8Nyv6wqeLy345dUXc303aFZgD6AGhWdmPHMAW/wXbd@vger.kernel.org
X-Gm-Message-State: APuU4Z88NXglCCC+LFrs6S1FYek5IHA9npjtFyngD/oFW3Epj6uvqg5M
	390ZuiP6Z2CMjyxOLQ4mjvAYZQImuzDCjxkjCzHDQSqKihOV5GzI1t7CqShHKdA2BTI=
X-Gm-Gg: AZFdTZeiXdj6t5QtvfudTYpmQjSXoNGUxRjCGCWsHabysINdpDErSQxgxkFjVmzl2d7
	MWxU6nAy4tbdCcw4PNXKQZ4v7XiPjnz4eWFGY0mj2EhNQwZMrt7vHCO7ZoSJltvdpGESAMJSXZM
	QSMMuEq5W+aPxI8Cj/WZ4T6dq0iEt/DBG42syOwhrcf99r3xXeaMIh+rHhQmYTYKBNy5lutSiGo
	k4DlwuoWl5c58R7t8hetwfkmgX+0lVO/KUe0MpetIn+bMZIoy4OsHbXRPwReochBNirafIGDaqe
	/Xlvam8bqldJRV0lGzm13Y2vDXoVJrs+lFFKTrGEyGgXdBBsQWlnAswyac5nBU2Fx41a5hWEi93
	mdOdzHWuCceyOm8fFvMcVJNSK08diGJnbXENfnDb5lyBQCP61KwRp8yjFeLWJUxL0ieauiHGafg
	/A44Dn8reWmmmOWTDQuOA6UN3A8fVhBTNNzKzfwEEkYnTjDLJHmOOuuu5kA8fI1EqLcMS2si26m
	oUzSpQA8eH774kVRdEW2RsAH8Unlk7+jBM/BZJxYExUn9MULyilT5XEhxCu2fpQj8ngVT5uiN1i
	ecqSMUMu1mXwYYHuAKaejUJOwaK3tF7Uxc+1Yf/i
X-Received: by 2002:a05:600c:a0c:b0:4a5:1cf1:b7bd with SMTP id 5b1f17b1804b1-4bbeb8c97camr67023875e9.16.1796424167408;
        Fri, 04 Dec 2026 14:42:47 -0800 (PST)
Received: from [192.168.0.167] ([51.37.247.239])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm180852025e9.15.2026.12.04.14.42.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 14:42:46 -0800 (PST)
Message-ID: <ab5b9790-26f7-4cb5-a278-5f54657e36b9@linaro.org>
Date: Fri, 4 Dec 2026 22:42:44 +0000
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
Subject: Re: [PATCH v6 1/3] clk: qcom: gcc-msm8953: fix csi_phytimer_clk_src
 100MHz parent
To: Hikmah Gumelar <hikmahgumelar@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
 Tuan Kiet Huynh <huynhtuankiet33@gmail.com>, linux-arm-msm@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
 <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 04/12/2026 13:49, Hikmah Gumelar wrote:
> The 100 MHz entry in ftbl_csi_phytimer_clk_src selects P_GPLL0_DIV2
> with a divider of 4, leaving gcc_camss_csi0phytimer_clk stuck off on
> MSM8953 platforms.
> 
> Switch the 100 MHz parent to P_GPLL0 with a divider of 8 (800 MHz / 8 =
> 100 MHz), matching the downstream MSM8953 GCC clock table and verified
> on MSM8953 hardware with CAMSS CSIPHY enabled.
> 
> Fixes: 9bb6cfc3c77e ("clk: qcom: Add Global Clock Controller driver for MSM8953")
> Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
> ---
>   drivers/clk/qcom/gcc-msm8953.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/qcom/gcc-msm8953.c b/drivers/clk/qcom/gcc-msm8953.c
> index 8fe1d3e421440c42e50fdee1ccfc8cc91794707e..8aec5600e8375752a7882f15fb978bad5309da28 100644
> --- a/drivers/clk/qcom/gcc-msm8953.c
> +++ b/drivers/clk/qcom/gcc-msm8953.c
> @@ -964,7 +964,7 @@ static struct clk_rcg2 csi2p_clk_src = {
>   };
>   
>   static const struct freq_tbl ftbl_csi_phytimer_clk_src[] = {
> -	F(100000000, P_GPLL0_DIV2, 4, 0, 0),
> +	F(100000000, P_GPLL0, 8, 0, 0),
>   	F(200000000, P_GPLL0, 4, 0, 0),
>   	F(266670000, P_GPLL0, 3, 0, 0),
>   	{ }
> 
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
