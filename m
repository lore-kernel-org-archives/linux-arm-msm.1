Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293999;
	b=qEUwJnNu7MpRzRdtQFyfG5UUxaFSTCFUxg2jvWocuegN7dPUtS5xap091ViRv9RJuqlc
	 6oYnafJepvv0ETqxNQWbY8ZAQjxfiYjIgVFy+5EewgstTdLH2ZRA6V1RVfVE66kpvMdhO
	 Q/wWlTz4vfZgA/k4MLzuiVhABktjvF3GsaqS761oSCH3/Qf1/t25druTUEWyRHCZBdq2l
	 eQX91IN9q1thvuvzUN11htiNbAR4vOdCNuPFtuNZQsLgORcqRsQ5kiffp/IxvvTCtgTrl
	 5klYsMgYiuhFnM9WdC3Zeh8t2R9V99pRVxIguSZCj6oJV1drl+gat849B0LLBdCAsbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=QR3/BPkLJANVqOBcsrqRlLyJ2F6sI2auBXHAC2B6ScY=;
	b=jLBTZxpwvNtEeIfZAJ4kNLHJ3/4jdHeioi9qiy1QK6PWTzYRMbV+l/Z2g3FsjOWtZjC5
	 PePT2uTDU8VoZLSqKstI9IEmEMXPbY2pIM4U7zHTrYRdhJJe4d+zczJwHWqYxYLHTmhYC
	 PLD8V+HSrChidB8biv9qt81b+xSqx/1NgnpVA12jnrp1sWaVvIV/A1J7BjVwerCh1VM9d
	 fMeNNmSHG/PXCatIyt5jafldG0/3oP1NLoOKBETGEt0hRvKeAWLinMD/6a5jIzJPk/lPP
	 13jNXCp0jmgRG0kSgDeszRvkp3Il53U/rn/RJTbmCDiCPZrqzlKDJAkRYEHXzfcz22w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LMVtihS0;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D418606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 10:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D418606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LMVtihS0
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c84abcb549so3019938f8f.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 02:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293997; x=1796898797; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QR3/BPkLJANVqOBcsrqRlLyJ2F6sI2auBXHAC2B6ScY=;
        b=LMVtihS0bKefMiHgQRNlt201dtEopGfqqJhyj2aKyauNYKbybblt0nNEQiWK4Qwe/Z
         LQMWzqjCuefCBXTVQEZ9LGbTw4vtakIe9Qya6icM8+QXiwDFChB6eIOTbkbtlacAZqxe
         rn7OWbZZPeCaF5l4BhhTedjEh6vvD4MJUXGnEwmfm3dfeoJj1NTwaxHVcXt7i/to1P/E
         RnXRbHu0t5xnMyuMjjJbytODSEiutqMRrDjHOi+WcGIlTso3/niLMPHqIoswI+Q2uucP
         R0/NPBHhqFSWTzuKtle1Ndpqhd7XrkoOgYBmEP/aLc6wNVveR7ORPwSXy7Xio04Z5uKG
         R1Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293997; x=1796898797;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QR3/BPkLJANVqOBcsrqRlLyJ2F6sI2auBXHAC2B6ScY=;
        b=vDQAfHp7u9tKM5dpO5RBNdUDv1TBoucgtr27z6N4zLPS2FBNhxneDHUxuegU07btvD
         K3wuhJ9ZRxp7Wgc/UAI3DKxg/MUm382dkFy8r87H277QLSfKBu6IjN0TGyP3LYWIuG1N
         yedtSC/qM9gJ7HhS4BBYzYCma7sRjwD/Fhce62yu94O4a18oVMhEOAA8cKvTSvOAwkUf
         JkBGz/BNgY2sz3Z9g0hqh6LdDa0UZLadI89zcR1rjbl6XyiWVWA02rqIQdsa/YUuIZIs
         JhJax6Xse/UfGzLzPLSkPXzL9wGeMMKlZH9c6/ZUbc+wMSJry65wjRyEBQoV8+F3ZptZ
         exRQ==
X-Forwarded-Encrypted: i=1; AL+hErEVmtGU2rWKFT6/Ck8zp60jHkouSgHU2Sh/SLZOcM5mVX2j3SrG6dfqTojSNxIO/P1e1fzEnxo2d1WUkzzp@vger.kernel.org
X-Gm-Message-State: APuU4Z945Lq8dO+BmZiLaDccLr0zxeKMwGzn1RXOrn8WUYpu/Irwcvux
	gD18fNEsol0zdFXpqS3fVvydT8VojDDkIi4tvgRYwrEjYGejZzBan7c7LefeDVFW8aeKaypLwmU
	W8zoLbVhLng==
X-Gm-Gg: AZFdTZcI6FiqOwAQj92VuW1utN0izU37AjoRIH688x7n0oifjRvIcbwuZx1O8Cf81y1
	2JkijJTGfKK3LFM/XQh5EVYJMHzeDZtMIvwRMTp5u2f2uHKQ181Ttf2rRzcHX5F81MXT0DeoMhp
	vBEtda7S4Ar3AXDkN1NWRkdAhsm91+0pOZu5FWzufx1qZ0TIb19/w+0OCfu9JXhSdYfKcFx4rpv
	UVjMXqnZfShe+NKiypWJ0BOjuJXz7ZRQhwCqYi2+/cIXgzSv+brfN9yqY7kcJFjCHMswDXkQlr/
	DMpmYXzYMwAqK2tqFpm6Y7wT3xSsxB/1iUl7PgSJqLU8YCzueiyal8bRMQquYZGCc1dUICs/O2V
	GZJugoGDvtHoANhOPJICSUFGsyRAnUPriJPWnPLv+24ElpCIyNsb9qPbyDHIDi7zwLYOedur0uA
	YKJSFAj16v/jKQEgVzXwufBfl1gyRPuJmkexAbznf7jm3fRsityuup7s9jOitCgg32MtveNInJi
	yXgNHVfGFUvRH1kP2K1DEAJXxOSPcIxstssHYVzoAWYpo5JIueKdm/3WDiR86a8VCEe0qJ/Km24
	6igGrRW/IT71frej6E1BrJJ+L3FgD1lggtiAig8g9C00j2wXomVQHeKzda5FJXuJ7VJyAl6x6JT
	QwMmOMOA=
X-Received: by 2002:a05:6000:2c13:b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4abaac57beamr83755742f8f.2.1796293997344;
        Thu, 03 Dec 2026 02:33:17 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm59604478f8f.54.2026.12.03.02.33.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:33:17 -0800 (PST)
Message-ID: <10bf2e61-2486-4fcf-935c-d0143d0ac858@linaro.org>
Date: Thu, 3 Dec 2026 11:33:13 +0100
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
Subject: Re: [PATCH v2 04/10] drm/panel: novatek-nt36672e: Make the AVDD and
 AVEE supplies optional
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
 <20261126134508.320700-5-vz@kernel.org>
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
In-Reply-To: <20261126134508.320700-5-vz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 14:45, Vladimir Zapolskiy wrote:
> The positive and negative bias supplies of NT36672E panel may generate
> the bias on the module itself, and be not exposed by the panel modules.
> 
> Split the supplies into the required VDDI supply and the pair of AVDD
> and AVEE bias supplies, which are either both described or both absent,
> and get the bias supplies only if they are described.
> 
> Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>
> ---
>   .../gpu/drm/panel/panel-novatek-nt36672e.c    | 69 +++++++++++++------
>   1 file changed, 49 insertions(+), 20 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> index 364e0855280f..de070637c208 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> @@ -13,16 +13,13 @@
>   
>   #include <video/mipi_display.h>
>   
> -static const char * const regulator_names[] = {
> -	"vddi",
> -	"avdd",
> -	"avee",
> +static const struct regulator_bulk_data nt36672e_supplies[] = {
> +	{ .supply = "vddi", .init_load_uA = 62000 },
>   };
>   
> -static const unsigned long regulator_enable_loads[] = {
> -	62000,
> -	100000,
> -	100000,
> +static const struct regulator_bulk_data nt36672e_bias_supplies[] = {
> +	{ .supply = "avdd", .init_load_uA = 100000 },
> +	{ .supply = "avee", .init_load_uA = 100000 },
>   };
>   
>   struct panel_desc {
> @@ -40,7 +37,8 @@ struct nt36672e_panel {
>   	struct drm_panel panel;
>   	struct mipi_dsi_device *dsi;
>   	struct gpio_desc *reset_gpio;
> -	struct regulator_bulk_data supplies[3];
> +	struct regulator_bulk_data *supplies;
> +	struct regulator_bulk_data *bias_supplies;
>   	const struct panel_desc *desc;
>   };
>   
> @@ -362,12 +360,23 @@ static int nt36672e_power_on(struct nt36672e_panel *ctx)
>   	struct mipi_dsi_device *dsi = ctx->dsi;
>   	int ret;
>   
> -	ret = regulator_bulk_enable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
> +	ret = regulator_bulk_enable(ARRAY_SIZE(nt36672e_supplies), ctx->supplies);
>   	if (ret < 0) {
>   		dev_err(&dsi->dev, "regulator bulk enable failed: %d\n", ret);
>   		return ret;
>   	}
>   
> +	if (ctx->bias_supplies) {
> +		ret = regulator_bulk_enable(ARRAY_SIZE(nt36672e_bias_supplies),
> +					    ctx->bias_supplies);
> +		if (ret < 0) {
> +			dev_err(&dsi->dev, "bias regulator enable failed: %d\n", ret);
> +			regulator_bulk_disable(ARRAY_SIZE(nt36672e_supplies),
> +					       ctx->supplies);
> +			return ret;
> +		}
> +	}
> +
>   	/*
>   	 * Reset sequence of nt36672e panel requires the panel to be out of reset
>   	 * for 10ms, followed by being held in reset for 10ms and then out again.
> @@ -389,7 +398,14 @@ static int nt36672e_power_off(struct nt36672e_panel *ctx)
>   
>   	gpiod_set_value(ctx->reset_gpio, 1);
>   
> -	ret = regulator_bulk_disable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
> +	if (ctx->bias_supplies) {
> +		ret = regulator_bulk_disable(ARRAY_SIZE(nt36672e_bias_supplies),
> +					     ctx->bias_supplies);
> +		if (ret)
> +			dev_err(&dsi->dev, "bias regulator disable failed: %d\n", ret);
> +	}
> +
> +	ret = regulator_bulk_disable(ARRAY_SIZE(nt36672e_supplies), ctx->supplies);
>   	if (ret)
>   		dev_err(&dsi->dev, "regulator bulk disable failed: %d\n", ret);
>   
> @@ -520,7 +536,8 @@ static int nt36672e_panel_probe(struct mipi_dsi_device *dsi)
>   {
>   	struct device *dev = &dsi->dev;
>   	struct nt36672e_panel *ctx;
> -	int i, ret = 0;
> +	bool avdd, avee;
> +	int ret = 0;
>   
>   	ctx = devm_drm_panel_alloc(dev, struct nt36672e_panel, panel,
>   				   &nt36672e_drm_funcs,
> @@ -534,15 +551,27 @@ static int nt36672e_panel_probe(struct mipi_dsi_device *dsi)
>   		return -ENODEV;
>   	}
>   
> -	for (i = 0; i < ARRAY_SIZE(ctx->supplies); i++) {
> -		ctx->supplies[i].supply = regulator_names[i];
> -		ctx->supplies[i].init_load_uA = regulator_enable_loads[i];
> -	}
> -
> -	ret = devm_regulator_bulk_get(dev, ARRAY_SIZE(ctx->supplies),
> -			ctx->supplies);
> +	ret = devm_regulator_bulk_get_const(dev, ARRAY_SIZE(nt36672e_supplies),
> +					    nt36672e_supplies, &ctx->supplies);
>   	if (ret < 0)
> -		return ret;
> +		return dev_err_probe(dev, ret, "Failed to get regulators\n");
> +
> +	/* The bias supplies are either both described or generated on the module */
> +	avdd = of_property_present(dev->of_node, "avdd-supply");
> +	avee = of_property_present(dev->of_node, "avee-supply");
> +	if (avdd != avee)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "avdd and avee supplies must be described together\n");
> +
> +	if (avdd) {
> +		ret = devm_regulator_bulk_get_const(dev,
> +						    ARRAY_SIZE(nt36672e_bias_supplies),
> +						    nt36672e_bias_supplies,
> +						    &ctx->bias_supplies);
> +		if (ret < 0)
> +			return dev_err_probe(dev, ret,
> +					     "Failed to get bias regulators\n");
> +	}
>   
>   	ctx->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
>   	if (IS_ERR(ctx->reset_gpio))

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
