Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293595;
	b=yGNTI5DLtM+SshrHGfRHYKULlpckLavDFkvEbrugXOWzTI5agXSLtdfUpUoaEthRtUKU
	 40YpVc4Sro22kYKSFu5E3WPRHk9/fT0xaCXypPSqUrU3kiUyGof/ntnpjc9CGBfPKgZAJ
	 2NxLTRHRrTzUteZ8TTxJDb5fJyg+r8VNW7GV22sCQHF29OiAoTnTamnHtR8i7C/dQrfW8
	 HDcRJ1u91ZQPygTMh9K4gQjaj+tqz11nVK4c4gG8ysWW3Nm2VDRkrMR5HaScmQsT977NY
	 ZzXYR94hz+XxyRxNHsgE2POvfKirfjQee4cpFXnpW2qb1Of6dFpaNYJkkDC8EwZ4N/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=jAFh9Bu9Rx+XF+x8ZkSSj5E15xnh/7voHWp5QC+a/pA=;
	b=dwsUmODhd20m0BvjCpZ19wkLyY4+hHBJnPwoBiBv+0WCpF6hys7y0bmbzm3HBnVyylpq
	 87i1HhYU4wSCap49gP2GO2jgjw1Jbmw84IjhR5TZSyIygsr5vE+EBo8MQTXn57VrM2nxX
	 dLAsCz1x3sZ9Kw4ufI8TQ9BBQiszBjZOydTr4t0YNdHGXJ2n0VVeMh5TNbdTjdRM70uVL
	 3ZgOi1fgwnT8mIS/9/FdWC6qSPdk8y5iUcDU4FFb5Su6IWGf6YJpiJn0CxA+qVj13h+Sx
	 sf4csZwro+f3TE3qYsvfzikIGUxSDJRWBhsKSXcC6TNG18cyVk4s22nbwiaX+BXZMVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Fw8ePDGJ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013FB606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 10:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 013FB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Fw8ePDGJ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so122524465e9.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 02:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293593; x=1796898393; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jAFh9Bu9Rx+XF+x8ZkSSj5E15xnh/7voHWp5QC+a/pA=;
        b=Fw8ePDGJoqYrfZlVKyRZNVvjhQ8qypIBcHPnvM5w+afUc34VV8nyCVyJ1f1AFfuEws
         SYpbFMxhOatpI6RwLUUllyzjhxYWuSbSBFGgdsWSn967FTqAyPLDJJTbOIbcuyodafqn
         dXlAyKSRr/oeKMcn5QOV9CRiKVhRKF5MWspU97C37G75S5rT1EJwy8yohlGbGCK28XLd
         to9Qcxj+MY6gFOfk+ofd1OdaaSUHKYWDrvlWbZf8bPc3akTJjaIjrwQi/sUdBwmpIPKj
         d4z6WFd1L++52g/1H7Ynnc4EMiKOOxX8tDKwuZ52eCLVYghXwOq7dGodidMTuSo/6mZ5
         pJEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293593; x=1796898393;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jAFh9Bu9Rx+XF+x8ZkSSj5E15xnh/7voHWp5QC+a/pA=;
        b=JxzD38yjvddpU+/oCeHAWTeqgP8aldNm03Fn5cV/Ue6nPjsX53pIut/QnKdsGp6ioD
         VmsSFFx/X5zO50NyORtNz44RTXM46yi1nlj7aQkSheCyYxPfK301qSmxz+BsHjaWLoiV
         ETT7DoMPbe4GFQ0rkPZZBe0PaHlMo2LI0M2qRttUcTsHG+VFpn8yS0ejjOVQFUaHHi/R
         Y4DXGU6quPXqVFytGah6tuYFffYKGCyVnvKKkSOQZ1PzyfSZOE+pL/R9E2rG2L2Bd7Np
         NBHPosimBY/FJLpU5Wg1f3OtTg33VWNzBGyMn6IGpiiM6JIvxXQSre818oRZyh2OfIG+
         u6oA==
X-Forwarded-Encrypted: i=1; AL+hErHBuZRFk5iBwORKv0eCSX72wmzpAq9XQgtAidQ9xGDRa3+EUe/C0mHgkhR94/iJpeEDU0KqTRCR6kdUnRSO@vger.kernel.org
X-Gm-Message-State: APuU4Z80GMOA/Dvw60h/6+lJN+XxUqkcTe3zE/LuUSH2ZnuEbuf2kou9
	M5MZ958d1BOaD5OSBmSU5AhKBrk19rAyem5qyDFyNK/UYzW2kHZKFKy29jrmwxEPIGA=
X-Gm-Gg: AZFdTZet7k02gDB/LTtS8GkvsQgc2qkdivgijANwvMBP4Sn88tp0eYw+qqkkIl743Vg
	h3+IdKCqR3aMxXON9oZy1bJ5uYp+evzHb8xHHyyP4myrlHIKy2+U1zX5CtM1Gf3n1FY/psVU129
	7EF/lmO5v0zo/tZ7VM7ZJkWnw1OmEr5sSDMiaMEjwvgAXW/EQk5DWwRrmQGcc4o2rNd7XRByHKf
	MEu0Ej26GMTicxjNPhWBH3suDQpN3OTIOzXq05dqbPGgoG2rEWnUgWrzKz7TquQ0VvhfN1+bgAa
	oHZkV/vI2PQ5mxuXctCNoB4uNdO61SONSzFxtEBgqobqfTYVVh3AHif7iBC29H8iFL0nTMFeAOe
	nxYb1REBJsNcVYzt/leDK0mlJT0hTI30L9UUL+vtKzVc30yqYCvaimgw/6xqEfnAJ5azJG+IEG1
	AmrzeC6P2q3j1kT5Igd9ZtNRjY0eO3uIIrMAbLrsUqmETqpcFT5Wx9OYCd7f0ByEkBUCM5e+seP
	CoetrCN2M6jE36x7fRrTCz9zaKqJvvvH4llG6HtEyKdHpzTHMtu0yPARB3eQb0uU8G1md+7N66Y
	Nn41N18k4ScD3OfrKwjPguBHq3sf472tBUQrqv15bRNLc/o5o92hBv4kfTC84lZ21jybsk5QnFb
	t4trrDb5s2/CVa4PzuGPqus8nD3tn
X-Received: by 2002:a05:600c:a11:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bb888120famr864914565e9.16.1796293593354;
        Thu, 03 Dec 2026 02:26:33 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm69923598f8f.45.2026.12.03.02.26.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:26:32 -0800 (PST)
Message-ID: <d1b966ae-3439-4fbb-bd27-c3af0d6af89a@linaro.org>
Date: Thu, 3 Dec 2026 11:26:31 +0100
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
Subject: Re: [PATCH 3/5] drm/panel: s6e88a0-ams452ef01: set prepare_prev_first
To: Vladimir Bely <vlwwwwww@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Stephan Gerhold <stephan@gerhold.net>, Michael Srba
 <Michael.Srba@seznam.cz>, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261129130026.581466-1-vlwwwwww@gmail.com>
 <20261129130026.581466-4-vlwwwwww@gmail.com>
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
In-Reply-To: <20261129130026.581466-4-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/29/26 14:00, Vladimir Bely wrote:
> From: Stephan Gerhold <stephan@gerhold.net>
> 
> This is needed to be able to send DSI commands when DRM_PANEL_BRIDGE is
> used, because otherwise the DSI host is powered up after the panel
> pre_enable() hook is called.
> 
> Signed-off-by: Stephan Gerhold <stephan@gerhold.net>
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---
>   drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
> index 2178e03e4..a4063a5af 100644
> --- a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
> +++ b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
> @@ -195,6 +195,7 @@ static int s6e88a0_ams452ef01_probe(struct mipi_dsi_device *dsi)
>   	dsi->lanes = 2;
>   	dsi->format = MIPI_DSI_FMT_RGB888;
>   	dsi->mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST;
> +	ctx->panel.prepare_prev_first = true;
>   
>   	ret = devm_drm_panel_add(dev, &ctx->panel);
>   	if (ret)

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
