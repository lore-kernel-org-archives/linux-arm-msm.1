Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807229;
	b=MKj4NMFkVKIRQxIzg4S+6RKgBd/bDg5c/UZq3HUzjDjnPTUCiqXi6RQ1zNwHOAXhjxyX
	 tWfk7Z3vEUqG88e9hdOQC+8OPPUFChl9Pg7BeZgEzZIFcmXx+VZEIXQjBJ0rHPegTzc3p
	 /9+UaV1GR08jZ4lGxt3bRYY80IZEXpe5jTUyc04o8AgFlcCJkmLYjik9Gb8effgRvfbTy
	 qEFSLz3LfaIV0jRlTMWw77BOywfBlFwrmp/q+zX0vEdVJ6biK+Nq9j5FoHMQp2/H3zQVw
	 NZ+sGBPqMB+ODAPa3nL1XLZaNY1iSATuOcvYjpOPQp3xUom3aYrZ35fgwV8EvCCCsTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9At6aRAj/2ExvbzHHr0kU0LCz/mOVUqrc8UWIBqxCYo=;
	b=lWE++zYg/sqrqygyiE3QT+YE/8I7LAwKZtzQfkhseJwDkesTSLU+dNDua0Shpqgolkp2
	 U2uDPFt1omF3l+JVbMNsG4TYqLjXvSFbnOH2izxX5E4TaNBI3faOmnU3Z2aEP3Ml2sbYI
	 nHu0hLFsiK5/18CBG5KzWelutjBK1TaqnoYVombnNXGkM40D68L87e5LTNiFXS+/T0Mw9
	 wBAuvbeUMHM4zqf+veziP/yoOnxBn8OO32IU667syCTZWhqf+pmy6ovLrcFbkaNZ7lD9e
	 WFWEDbdUWCvg3zJ3sQ2r6r9cPxvffQqY60hr68QTauMQfXjfepIwd2qlBZbtqHRIwvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=silcn+Dd;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2005D606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 09:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2005D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=silcn+Dd
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb61185057so3966545e9.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 01:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796807227; x=1797412027; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9At6aRAj/2ExvbzHHr0kU0LCz/mOVUqrc8UWIBqxCYo=;
        b=silcn+DdyEgXPx2vDsm0QkxVsmvXMuNOWXQqn+rU/tLIztYLp3mRurzs7TFmtcuHzH
         KoviJ9VWHursp3XZA8XDsu2yqx1BWJNFL0bBL/w6jPsG6e6YzH+3lHWZlkD2w8eywuax
         JB16qdRMG/wfck0xagtPLAqHw8XVWbzZDd+wf6qjwAQw8QhpiamxiNtfiQS2X3tzT8Yp
         n10UwOq8DkYca9pkW+wKu8sg82wO+inCQBgSBJxuFMThiuyKe8UHTtK0qTfzlcDqceCf
         NOTpIpmbqMTs2Ze6Z88BjLgaIN1oW0bvWeBEreZtCO3JupxnWvjfiWBojZmpVyP/3g4n
         FDBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807227; x=1797412027;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9At6aRAj/2ExvbzHHr0kU0LCz/mOVUqrc8UWIBqxCYo=;
        b=T7re06gL3fnHV5oq37tFcgPXZ0WKATmY4jcSW4rkkVWJkKHSbtypZyjeYjbRzR71KW
         +aREJWWesCFksjT8gcp1U3baCYKUFrzMw1vH0gOIKAeZvRixfq2DbzKGXHNxgTXBGbCy
         NP9fgoepivUHiLwix/o/CFPB02+Lq+n3CS/Uphd54y7ZJKSJki+2iDVp1OcFPRNsQE/6
         tfh/HghFxJqL34MEtfTKTvkOLrXV9P8yt5UWR50D3Xm4/8QXQTXgojFg56b9Y7JBvexn
         J1xuWr+MR9uRnRLdezTaG0z34lBOX8iySh6RS8c8NuGM/peOjCUAJbHRgahqq4deXXxF
         BmsQ==
X-Gm-Message-State: APuU4Z8++/Zl5aJxqr3WTWTZPlg/1n+ELgqE8fssEvStTD1d/WUSrTCr
	WyKbtw9gu7Hol2yYEjT5RxwaIBinGFnKAt/VkeANdQMJ8vzYW+m8pj+mKM/bf0Gilrs=
X-Gm-Gg: AZFdTZcu72PtOF2HiO7XllvoSfgEmzDmo/DfYG7KXXPXSAOYcF9HIs/ngpRr9ur+wA4
	OwZpwk9by5W7gaOd8scUudu9nbcm9lJ8oP6SeD13mvQqJvLd0lr3OPhVbUT1k0JYOCMnJi42ir6
	09aJLFk4QGaiua5oTVzR5vkrEsUB8k3T96cvS1ocsc7ay5QmnhI4477N70/pGHEhs/11TH5Tor0
	GWzP2IjBx1354Nv3ZWVcTOXQnDuT2uTl6yWcZlYcSb3mXCNfuE/Xhq+m2m5A1U/d2ZLeS5dAD1g
	u00asw4NrKM/blrKgbwi20UR3tUoBrrrzUVGgtzrPP2aqxej+4bTPMy/XlWU16dVLA8ePkuqkS5
	Q+SsXORWnwiSY31YlM6EMJ8EaM1mZTZRZwBiibwAmyKJSmH3dLdNmScBYYD/n18P/56MeAU6dV2
	s2oFHcYPQ3nUu8EnNOSM2Thn8u6c7CORbd0mzbOcMLA8Hyx2+CkuFwUTVyPVYV3+FXJf8bctG6z
	nYMjnUjeLnBivXZMt/cFI9rPFYe37tIRK3VREtbO2WRfr7DVUi1OdtmgRRgv0dY0JLfY3Kl78hU
	sQC4/9SbLDAo6ktdvXx1/gBGjFBIyP0lWFFbQX2QJAXR+Zw5X3L802XYYtINWrvgVIq2SawwdLf
	Vm+xWY9w=
X-Received: by 2002:a05:600c:8b56:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bc0ed447dfmr38947085e9.30.1796807227288;
        Wed, 09 Dec 2026 01:07:07 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:a842:35a4:afda:d9d1? ([2a01:e0a:106d:1080:a842:35a4:afda:d9d1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc12491199sm16051935e9.11.2026.12.09.01.07.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:07:06 -0800 (PST)
Message-ID: <55461012-fd61-454c-9546-a5e3492b5059@linaro.org>
Date: Wed, 9 Dec 2026 10:07:05 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH] clk: qcom: gcc-sm8550: Do not turn off USB GDSCs during
 gdsc_disable()
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
 Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
References: <20261208-upstream-sm8550-usb-gdsc-v1-1-2c458c26e366@gmail.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261208-upstream-sm8550-usb-gdsc-v1-1-2c458c26e366@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 18:41, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> With PWRSTS_OFF_ON, the USB controller and USB3 PHY power domains are
> switched off during system suspend when USB wakeup is not enabled. The
> controller comes back with its flops retained (RETAIN_FF_ENABLE) but its
> memories cleared: on resume in host mode it issues a DMA write to an
> unmapped address (arm-smmu context fault on the USB controller's stream
> ID), xHCI reports a Host System Error, and every device behind the root
> port is lost until the cable is plugged in again.
> 
> Keep both domains in retention, as commit 8b75c2973997 ("clk: qcom:
> gcc-sm8650: Do not turn off USB GDSCs during gdsc_disable()") did for
> SM8650 and as SC8280XP and X1E80100 already do.
> 
> Tested on the Xiaomi 13 Ultra (SM8550; v7.4-rc5 with out-of-tree board
> support, gcc-sm8550.c is unchanged in linux-next) with a USB hub behind
> a USB-C DisplayPort monitor: without this change the hub and its devices
> are gone after a 15 s s2idle suspend; with it they stay enumerated.
> 
> Fixes: 955f2ea3b9e9 ("clk: qcom: Add GCC driver for SM8550")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---
> Same change as the SM8650 one referenced in the commit message. Neil
> suggested switching SM8550 as well in the SM8450 thread:
> https://lore.kernel.org/r/c3c3826b-ed90-42b1-998c-7b482b0cb051@linaro.org
> 
> Bjorn asked in that thread for a documented reason why retention is
> needed:
> https://lore.kernel.org/r/ufhknluapvb24r7p6sykxmj34gtjp6s4mejitj7d67uf6hobdq@4braukg5loxr
> What I see on SM8550 is the host mode case discussed there: USB wakeup
> is not enabled, so the domain collapses at system suspend while devices
> are attached. On resume the controller DMA-writes to an unmapped address
> (SMMU context fault on its stream ID), xHCI reports a Host System Error
> and every device is lost. With retention they stay enumerated. I have
> not measured the power cost of retention against off. Limiting retention
> to host mode from dwc3-qcom, as suggested there, would also cover this
> case; until then this matches SM8650, SC8280XP and X1E80100.
> 
> Only tested on SM8550 (Xiaomi 13 Ultra); SM8450 also still uses
> PWRSTS_OFF_ON for these domains but I have no hardware to test it.
> ---
>   drivers/clk/qcom/gcc-sm8550.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/clk/qcom/gcc-sm8550.c b/drivers/clk/qcom/gcc-sm8550.c
> index 80a44ff7d211..ec903f1d13a9 100644
> --- a/drivers/clk/qcom/gcc-sm8550.c
> +++ b/drivers/clk/qcom/gcc-sm8550.c
> @@ -3063,7 +3063,7 @@ static struct gdsc usb30_prim_gdsc = {
>   	.pd = {
>   		.name = "usb30_prim_gdsc",
>   	},
> -	.pwrsts = PWRSTS_OFF_ON,
> +	.pwrsts = PWRSTS_RET_ON,
>   	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
>   };
>   
> @@ -3072,7 +3072,7 @@ static struct gdsc usb3_phy_gdsc = {
>   	.pd = {
>   		.name = "usb3_phy_gdsc",
>   	},
> -	.pwrsts = PWRSTS_OFF_ON,
> +	.pwrsts = PWRSTS_RET_ON,
>   	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
>   };
>   
> 
> ---
> base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
> change-id: 20261208-upstream-sm8550-usb-gdsc-be5a4e32ab89
> 
> Best regards,
> --
> Zhongyuan Zhang <zhongyuan026@gmail.com>

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
