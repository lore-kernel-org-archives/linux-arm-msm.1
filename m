Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294018;
	b=enhi9KHiKntJDS5u5CEiRGRTDh7J/aa6LStpXZq/ajHIi1eqRIsdsEHqlaZDmRmRibl+
	 OMxn1zMdgXgKFrrXNWp9lQGAlitXG589SB26Oyb88oMzq7sWqYunt5qmkbH3GPmue/blo
	 Gx/MMXiMBEJeKPUhzl1huBzgYc1kioo0qcvpDLz+YW2xwlBHzy5TSmEIEDdtv4B270fiE
	 Bi41otrK8Jh3zgelyvguS6s91M8LCF41RmHXsEGoqNhCdimCKwy/WUAMHXevcnKXagmYl
	 FHY51dMvHQnYRztuV1Kack3HPi89duWzknl0AnF4lnZW1B3gRkQpGZufzy2uKGARQ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=gVtcGVh2k/IE3vo3/445s3T+3X7eWJ+Pp/L/nOKqgnA=;
	b=KUI6X/XYdWH9Y284nE4LVr8JLN3e8CmODz23aZBEygniAICurN54O7qw9z6hAb68jS5N
	 AXAcex9xEONstY8c6Ve6NE6Sq8TobmB51Qcn3JjdODBs4i3N8YCf9lY69zVoHbGuSRlhu
	 KPv9kiA24O/1Mka50RWpfxlQZ7ImPffHLjtNzwVo+PXVQ7w0zdPO6rUgywDRUkK7LP5hm
	 bD09DxTa8Edxiq9AdooJ+0xlh2MrCdg11Fv23MW3vYtPuLCpqOyUMujmqW6gt2OS21+0i
	 3A2ZJA9N21yo4OE3iCq31eeQOnTddyM42qW5CU2eyIVC2iMACNHHtPdg/SE+I7Qc0qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KN73YjvB;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDFC606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 10:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DDFC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KN73YjvB
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so92824415e9.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 02:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796294017; x=1796898817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gVtcGVh2k/IE3vo3/445s3T+3X7eWJ+Pp/L/nOKqgnA=;
        b=KN73YjvBaMDEDzly1/8pI+AYvcLchCaZAmCbUqp4Z4vkLzElSlPaUMKhTavS0DKEdV
         w7vZZpIGyPSvcyYJRZ03mAgvWfnOL/2b4sAz44ZJc6M04hC2ZeejNxxFzkArBMXaVQ/T
         7zjulPqKE2dDuxDPs5nNz1pfSVkmsvehRcKQBEF72w35RfjDr/pM4JNBYqpK6cMV5jNG
         VSZB2bjmz9A6MNmAAoeclXAyElSg7rvWbNP5SuQ5cISwByfpWHT6WRaHyX2iVZWeTEH9
         PTKiiJTowLxFvusQNiKHjz+mf313T36MJ+dqVgY/TNbW4Vpbv3l2DRUeSWUOB+ggnldK
         MCKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294017; x=1796898817;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gVtcGVh2k/IE3vo3/445s3T+3X7eWJ+Pp/L/nOKqgnA=;
        b=Nu/IidFBJ3L6yM0YJvTNT+SzexKHinYS1XqYzesxYqImCyKEHvtDhQF3KIvvocIoit
         4N8ElGFthHmwi0N1MRskpOubRaHCW8BLu9Xe9XlnNTlg2rX7oxDFymRbBPvckHzyoX4O
         6TDoFqArDTujH4GYcZRHQX+Rr7gzL25t4cVg5h10+/iPh1WKfYVGnfwWaQ6LpY9NKjWx
         3ZdE5Q/WaYG+8BEK+jndMmZsjjcbyaIPKmfi+8Cuh57/+a3QMgxfsyYBndWWfsi98GMR
         TpBHLKoZ3JCBjhw+EncH9cXKsT/oOEgtF3jK4REiosNiicZJM26BvgRiU82uMnX2DOx4
         SMiw==
X-Forwarded-Encrypted: i=1; AL+hErEr4Lj43tDWAa9qf/AO28es8fq06SzQ44pzMjV7Ouaur7IZ9eD0aoumD2bev2pF6oLrIaMbgfyKBrvBJst5@vger.kernel.org
X-Gm-Message-State: APuU4Z+RNtlg05KlgUJoCfZ0WeXapX4Q5otpPgnwkxsSTZ1bVjzduPkb
	8fqlGGO3GrljSypls+ij1c4anT6eGBIm5MtzRQ/nPr31RqbWHAtUYYYLwtCSWlO63GM=
X-Gm-Gg: AZFdTZdIi5py0ksUfLSZBTpygS9bsUud2TzW3xDZwRerSqzbTdYR0G7RoCCPIFEWtAa
	LV+83VlSGV1lxFlR1wcPel0IeQ9m5eM+0++twiHjVqIO1g2tqxz7YLm8CaLANuySpvmlCghmu7N
	FItuRZ+8E6SicBoxMKn+iwZx3UJqPIa/XroHeuIRzH4D2i9+CUrzAecRw48BPUATkUx/AEFRAjb
	TVp4K5zEHthedeVhZFEzN6fFTWYKMuGsZHhYbhignpmwJG5sNb5DVw2TGoNu6P0hKolCNCv8a/k
	G9U1gKR+UOW2ckM+70CyvoBwz/G0FDg660QwKMM+XrMVc0XRoYTmDFSvjzZmSksHD/RvMiXBdGz
	BqslpTy4PFHdoJ9B49GRjscaUNTp+77/vwLyqeCh/gBAzoiupEgPsyGt30Yz3wj1KJM5d9/Qekc
	Tf62DbW+sYMFlFyC0zOCCYp0Upv4a/lMQEnNSJaZYYFRW5rjtKuSzOS0fY4enQD/1A0xjAYPJ67
	eM5XwpbIDWuD7YktumYakl5I9l1y8eodn/KWsQNUXbzOt0U9CerkVqhwtqysr7xgGEhTHbUA43C
	J3qNQUc86jaJ/1397WMRhAU46kdHUbOZDqG0L2DX/iryo3IHjxNFTD9O3fHJgHkEuHz9TgwhUoK
	k7vvxkNVEZepbsz/8Y7YfTpq6n4bl
X-Received: by 2002:a05:600c:4e02:b0:4a4:4d57:8462 with SMTP id 5b1f17b1804b1-4bb88812b1cmr837173915e9.24.1796294016655;
        Thu, 03 Dec 2026 02:33:36 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm66309905e9.3.2026.12.03.02.33.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:33:36 -0800 (PST)
Message-ID: <c9de620d-128e-4b42-8d79-905d8840cd02@linaro.org>
Date: Thu, 3 Dec 2026 11:33:33 +0100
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
Subject: Re: [PATCH v2 05/10] drm/panel: novatek-nt36672e: Support the bias
 enable GPIO
To: Vladimir Zapolskiy <vz@kernel.org>, Jessica Zhang
 <jesszhan0024@gmail.com>, Ritesh Kumar <quic_riteshk@quicinc.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, Conor Dooley <conor+dt@kernel.org>,
 devicetree@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org
References: <20261126134508.320700-1-vz@kernel.org>
 <20261126134508.320700-6-vz@kernel.org>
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
In-Reply-To: <20261126134508.320700-6-vz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 14:45, Vladimir Zapolskiy wrote:
> Some NT36672E panel modules generate their positive and negative bias
> supplies on the module, and expose only a bias enable signal instead of
> the AVDD and AVEE supply inputs, add support of such bias enable GPIO.
> 
> Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>
> ---
>   drivers/gpu/drm/panel/panel-novatek-nt36672e.c | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> index de070637c208..4836751b7d5d 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> @@ -37,6 +37,7 @@ struct nt36672e_panel {
>   	struct drm_panel panel;
>   	struct mipi_dsi_device *dsi;
>   	struct gpio_desc *reset_gpio;
> +	struct gpio_desc *enable_gpio;
>   	struct regulator_bulk_data *supplies;
>   	struct regulator_bulk_data *bias_supplies;
>   	const struct panel_desc *desc;
> @@ -377,6 +378,8 @@ static int nt36672e_power_on(struct nt36672e_panel *ctx)
>   		}
>   	}
>   
> +	gpiod_set_value_cansleep(ctx->enable_gpio, 1);
> +
>   	/*
>   	 * Reset sequence of nt36672e panel requires the panel to be out of reset
>   	 * for 10ms, followed by being held in reset for 10ms and then out again.
> @@ -397,6 +400,7 @@ static int nt36672e_power_off(struct nt36672e_panel *ctx)
>   	int ret = 0;
>   
>   	gpiod_set_value(ctx->reset_gpio, 1);
> +	gpiod_set_value_cansleep(ctx->enable_gpio, 0);
>   
>   	if (ctx->bias_supplies) {
>   		ret = regulator_bulk_disable(ARRAY_SIZE(nt36672e_bias_supplies),
> @@ -577,6 +581,16 @@ static int nt36672e_panel_probe(struct mipi_dsi_device *dsi)
>   	if (IS_ERR(ctx->reset_gpio))
>   		return dev_err_probe(dev, PTR_ERR(ctx->reset_gpio), "Failed to get reset-gpios\n");
>   
> +	ctx->enable_gpio = devm_gpiod_get_optional(dev, "enable", GPIOD_OUT_LOW);
> +	if (IS_ERR(ctx->enable_gpio))
> +		return dev_err_probe(dev, PTR_ERR(ctx->enable_gpio),
> +				     "Failed to get enable-gpios\n");
> +
> +	/* The bias is either supplied to or generated on the panel module */
> +	if (ctx->enable_gpio && ctx->bias_supplies)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "enable-gpios and bias supplies are mutually exclusive\n");
> +
>   	ctx->dsi = dsi;
>   	mipi_dsi_set_drvdata(dsi, ctx);
>   

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
