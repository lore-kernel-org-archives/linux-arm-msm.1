Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294047;
	b=pzM5yvAIF1rJ9k7BBwNMxd3kATulCWqvL2mvCa9A54LSXJTaLJ2YsOqP9yXXS5qc7tSe
	 bX24NBhc8ZmNpV9cu02EYzE9FOqxiOdis9cYBREleSiHMx7yKzUM+3VbiLxe7u082GEUC
	 9OvL35f3jJWbgv1sDDDqtBH2VzPylV+jYSpExLCJz/kkJQzr5ExGDKI9nf+XxVN+O52ET
	 Dbm5oLXV1WaWm7RV6OOiHhiugt0pluSUheGNDTCPosxLgiHFn9BTIc4xxXSl3NAlNHcuG
	 uwKGO+Ur9lgGobjPrV3VB+V8EfOXjKlHcqSCAFyLTPVEqEuSqZGjLz+BxhYJGBbtLvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=GxDH7MXX+KRLNIwOG0JZuNH0wT1jsHCOnJzUAad9+mE=;
	b=SEJl4Iweo0yOkxQHTjehtNIhcpxdyDl8IJy/IZx3+PjTKVMSbnVesdPBohvD0jySoAgZ
	 BV1OjvPr1yaK/KXuOXLNYxo+rNSsk0+Ptxo8W6fT0/Z/eczCsX+Zlq8Ysrf9vsKz5eb/1
	 owcxP+s0BlwLjc1q4mVEy3zEQWWA1qwpf89RHCrnmI98XaaH7BfgUlNiIZj2MfKiM1aJP
	 TR2FvkKqUy47xYJw++TDd1REETUv4SulLjsIFp6sPuF0wC5Fo6y3h9IOOU1Lhjs8Hnysc
	 dSTrAbfL48Qeq6VCqwLEH83VXCDL5qtK1g1pB49mbs7V44PcfbbolGmQ6sLoJflTqMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mscEZbnw;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C2A606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 10:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C2A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mscEZbnw
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so84085815e9.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 02:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796294046; x=1796898846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GxDH7MXX+KRLNIwOG0JZuNH0wT1jsHCOnJzUAad9+mE=;
        b=mscEZbnwvUcAqm2bjgjlkNY2oEHNElAlrZDRntpUZH6G9eyzihdBtjEiBezH0h49D+
         9AZFkio7jocevnkur5hoGkjh2q3PWf5LwyDZMmTfd81nS8rYY56/yRa2V3xSCtHleEkJ
         thfQ4sAeLwlOwo7bdVGWcKeMECqUGLChEwXAbLJrqutkXqMvLGCH3wBgYjVrj9F7mhZ7
         36m1tx64QGVzloy6c0TDDQ8bfKiOzGmTrX6lD4vtl8EMCpkxxnQYt4kauuyazLJ0YuLg
         bgcZnpsAGWfXDyVUewVAXFi4mLc+VozMS1FoPhf+pEoeFtPJ1HKDcwyjCTtf8RI0wuth
         y9Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294046; x=1796898846;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GxDH7MXX+KRLNIwOG0JZuNH0wT1jsHCOnJzUAad9+mE=;
        b=Zrs4IMO+tTVv2c2xr3nu533Hn+TRE3zym9G11HxwuCcusJG8gKbU7nULe69qYNJ9fa
         KJo5Uyt8xuJcOmNQ+FL+1meCDgwVo8Q/ZO6caPTt1L3WStLjItSvBxJi7Gw6EUHgmef+
         xUVy25SJ5M+b9+/s8fj2K+H6tyumnwqHDXHxi3JE7kwlZHa+w0mhaNPjYEtgZThTcd/J
         txgU4KLa6UEj1xMksuPZMV0WVqpIaXLPseDyndJIeLg6q3U6ep3nqR/LYhX+K/0CGUk+
         lYTJP7ogWtSNizt2f/pw0M8e0NRel21sHhUHRhmJjqoYykEh6AdwzmkL/d4gBi0xdHMc
         2mOg==
X-Forwarded-Encrypted: i=1; AL+hErHgT/UVsHNTy2t/rm9PRyWCl0a1+grvOWRxr8jASE6BCXyZ2Gm7Yl9Gp1vxxjsBwyxGsE4ERVZEJFPlufHk@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ad0Lrp4JaLiAMXcV1XWd0WIE81YpmTwqoVKc/wWUayT0zvGO6
	L2I7HxCQMtxJOAGbg/j4mhCC998nZdvYeSXFv6F9OBC/THv+f6/TTwlrVsX5/o6Dzd8=
X-Gm-Gg: AZFdTZfthbma2VZIxqBoS7vxpPRkTkKISpqeWffNPQICmXeP5JFBEIaD/7Pjmuy8D7E
	uRBx4Y3+kVPFvRp1VfPlRHVHcSAeJTF7medRxtpQ8PhdGEdRet/dC0BobqFLNHXPart1IU/DdQP
	n7Lwcc19aQIhjf1s8MB4qrYFy8f67aMs6gobrUpqrdPRolUHQYEEThAnIxTRthTSeTA/Wydo9B1
	ubnd/rz8z0mJsIdzIYbo/c7ujFshq+cKPPWmBus7I6bp/Ig0PDQGJXWKBbt4xhanRJx6JQKVD8E
	xycih8BebnR8aderoMTM43rj3Xh0B5apOZYwPkLqV72DvhuAj/DWh5ziVRB9alA/kLX6JYqxarI
	HFbzMNe8xVPWK/0KYvmbzpanJ3SO6ZFV7oe76720Fiq5ckxiYOE5a4NvBZrA8yX7n1qp2vB7aq2
	Qn8x5UhdsQSAFTF1xtmb7rXaQmpUAkOh2Xc5AoW0mXUqNHAMFCR23R2bfMs45+RjwhuWLW0J0Ol
	MHU3IvdkDEeMtmxLUEg/Mfyo3SfooOfavqN0sQcrb5n789BTnTJbXkh1u9mW0sT2slTPuJtUryL
	465Y15VwJ6FX+qZf+sIGL5iLdaDVkqVPBEXn0/zH+B3rCaqFB3TFylVoy0Ge8YKQBXmys2JS/N9
	92dR0AD3e
X-Received: by 2002:a05:600c:4e0d:b0:4ab:e27d:e241 with SMTP id 5b1f17b1804b1-4bb88922c6amr778931035e9.15.1796294045663;
        Thu, 03 Dec 2026 02:34:05 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055020sm125726725e9.4.2026.12.03.02.34.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:34:05 -0800 (PST)
Message-ID: <7c12c08c-da1f-4467-957c-24389d093966@linaro.org>
Date: Thu, 3 Dec 2026 11:34:03 +0100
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
Subject: Re: [PATCH v2 06/10] drm/panel: novatek-nt36672e: Verify the number
 of D-PHY data lanes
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
 <20261126134508.320700-7-vz@kernel.org>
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
In-Reply-To: <20261126134508.320700-7-vz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 14:45, Vladimir Zapolskiy wrote:
> The NT36672E panel in the MIPI D-PHY mode is connected over 4 data lanes,
> a mismatching device tree description results in a panel, which won't work.
> 
> Get the PHY type of the DSI link from the PHY of the DSI host, and get
> the number of data lanes from the DSI host endpoint to check the match.
> 
> Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>
> ---
>   .../gpu/drm/panel/panel-novatek-nt36672e.c    | 37 +++++++++++++++++++
>   1 file changed, 37 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> index 4836751b7d5d..cc3f4d251f55 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> @@ -5,14 +5,18 @@
>   #include <linux/gpio/consumer.h>
>   #include <linux/module.h>
>   #include <linux/of.h>
> +#include <linux/of_graph.h>
>   #include <linux/regulator/consumer.h>
>   
>   #include <drm/drm_mipi_dsi.h>
>   #include <drm/drm_modes.h>
> +#include <drm/drm_of.h>
>   #include <drm/drm_panel.h>
>   
>   #include <video/mipi_display.h>
>   
> +#include <dt-bindings/phy/phy.h>
> +
>   static const struct regulator_bulk_data nt36672e_supplies[] = {
>   	{ .supply = "vddi", .init_load_uA = 62000 },
>   };
> @@ -536,6 +540,30 @@ static const struct drm_panel_funcs nt36672e_drm_funcs = {
>   	.get_modes = nt36672e_panel_get_modes,
>   };
>   
> +/*
> + * Get the PHY type of the DSI link from the PHY of the DSI host, MIPI D-PHY
> + * is the default, if the PHY type is not specified.
> + */
> +static u32 nt36672e_get_dsi_phy_type(struct device *dev)
> +{
> +	struct device_node *host, *phy;
> +	u32 phy_type = PHY_TYPE_DPHY;
> +
> +	host = of_graph_get_remote_node(dev->of_node, 0, 0);
> +	if (!host)
> +		return phy_type;
> +
> +	phy = of_parse_phandle(host, "phys", 0);
> +	of_node_put(host);
> +	if (!phy)
> +		return phy_type;
> +
> +	of_property_read_u32(phy, "phy-type", &phy_type);
> +	of_node_put(phy);
> +
> +	return phy_type;
> +}
> +
>   static int nt36672e_panel_probe(struct mipi_dsi_device *dsi)
>   {
>   	struct device *dev = &dsi->dev;
> @@ -598,6 +626,15 @@ static int nt36672e_panel_probe(struct mipi_dsi_device *dsi)
>   	dsi->format = ctx->desc->format;
>   	dsi->mode_flags = ctx->desc->mode_flags;
>   
> +	/* A MIPI D-PHY link to the panel shall have exactly 4 data lanes */
> +	if (nt36672e_get_dsi_phy_type(dev) == PHY_TYPE_DPHY) {
> +		ret = drm_of_get_data_lanes_count_remote(dev->of_node, 0, -1, 1, 4);
> +		if (ret > 0 && ret != 4)
> +			return dev_err_probe(dev, -EINVAL,
> +					     "%d D-PHY data lanes described, 4 required\n",
> +					     ret);
> +	}
> +
>   	ret = drm_panel_of_backlight(&ctx->panel);
>   	if (ret)
>   		return dev_err_probe(dev, ret, "Failed to get backlight\n");

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
