Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293616;
	b=oDx+dxoP2BB50rxnI/2awfytGFVaK4GQbc0LZtvlPY8XNXj5M0+G9ukykTz2+oG08YpJ
	 sIjUgWlvFEHxOM4NdSe3IqbjbfpQdaLL05vn6nRbN91+8gc4OzCW2SXNmZ4x9iZh5xT0R
	 wnuh2R3o+IjntMxEo5PZmTOaFMwikinDJxwKTH47n4cp+bjivZRgyUnZk5UvkgihJI3dP
	 JgQrOvU5lpl6xttP50dq2PrkkuqA2kKdqZ4C8YytsZRN9luR9cLXMKT0GvFCWG31Mdy7j
	 IpKRwwCEykLchkKDLMUDOs//DfmFLv6emDolKlcNC6rmy82M8PacLYrOgta6yl/ZYVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+rmcjiDtHte7pyH2CouypInVoxPk2bIRe13spShavPg=;
	b=ilVbq/tdlBbYAxz9cr7bWbKHbX/xqq1zL7RHi/1KvKnCdWJLaPa6N1Cd7RcUnFM1k+27
	 Fs+1D1WuUpcvTX7HFQGSoYqJ8vKT5qjLdcauAXL9ZgwpoM+SqLI21igZ8byUu4XZ6jjwj
	 WJtjE3zCY0yWuljitWSuM45tYVEb/RBA9GuVHtrT+keacTdb1eGQVgSY8tGUZKSOX81BT
	 cT3vzyoESxoYXCN7wS5bAShw3VP90JpAeCB2ix2g7bYmhCAKLwnVOPnYtOrkti+VnthJq
	 lpw4oLa5P1A+bVWyUBsWXomRf/jPLQ486ZJrY/vDRhHrd/z3NOXNgDzJ8jpU1YC709A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E8KrBZEs;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C068606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 10:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C068606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E8KrBZEs
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-498f5fa5103so8489288f8f.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 02:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293614; x=1796898414; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rmcjiDtHte7pyH2CouypInVoxPk2bIRe13spShavPg=;
        b=E8KrBZEs3jUcj46WATR/x8w1gAdckEnHjtm7e8uQ+LoyQnPLac+eY01qn7sFgzJFTd
         xEFL22WcL5E3MPy9bguqM9Aq0gLFNxVk/8QJ62hnxqQOGu2mEY4wccPNAuDFFo5g+/rx
         itPRPWGuzcwwiEcGzoGPhvJCrk4ErWY0r3qoL1kD6o5MdejIvLZM3AQ/vwmubeD4eFD+
         I2Cq1TRCg6nEQBA4AVCXHvKCTzb58VMkGl41Gsn+EIsOxZ3GvREUxN3rMvZVsZstOzld
         UVB7AUDRPQb4GllqiMWSXboKkMEp0jckeRSf2i4fZRH/fmMmbis58sap3zz0KNNzYuCe
         R63A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293614; x=1796898414;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rmcjiDtHte7pyH2CouypInVoxPk2bIRe13spShavPg=;
        b=YPUjDkoSdsRQ3IiVSP10hgXWqT2eBfLnwMTLuS9svaKbwboRHlO7zJ1wG0vJryA9gL
         hNIpFny5SA5e4t6slKDQE09Uy8a+91KvP8Wf1m/fCqVgAJFiEw5zm1Z6Nu+YjOOae+Qk
         VlT8VXQXpG5yMLVEE59FRevyteQ0PxvoMz6LNY/q4gNOjj5SuZenhDIbUQxcvsfZaqba
         wN9u7gzIU+1dg+ZzGxnDr/8n3cV8x0+dVLn16lKNqmzD6dFBX4HGqf7RI5TcNfXK06NQ
         YTpv8iKvgNOGrllxeaAJaX28PeFI0kk458f7MmdQPJpAsBCfBkhaO25izn3IlLNkCxZy
         8l2Q==
X-Forwarded-Encrypted: i=1; AL+hErHYtLjOCZqHvnQ/CkaZ/tsQC3pN7vdOrvflaYySe7DJZpxjxcitDN+I6ITWrxMAlR4C4h0V/yo5IIGA4eBT@vger.kernel.org
X-Gm-Message-State: APuU4Z9xUTdB+bza6kyZoEPAarDzCleOKSOz9YpO1lLZK5wMvj/PkheT
	gMI+P78a5LW5J3G49oHVyk40tCM6kcPWirtxNIykSRpJMMbcmS4XtGpR/OrIZCiqomI=
X-Gm-Gg: AZFdTZeoWJiNE1yJmbm1dMVDjmJaSOj/KXmdbGksBdUk8SkDLkcB9VSDeqei1K/ZasE
	ANY2o+DN17kJrSxH+LiJ/6YuPuEGbUpExC+vzLQIi6UY8tJejqcypkb4I9sxT5LSVq+NGAVcxh9
	5RczUHiRWTkvQSWB2G6lESGtVD0EmlkiK9J/Um3oU+x/6NpFm3azPEdQ6VAI2ueN9um20NuUVYX
	arbfTXsULiQrZIhGiix8T22d8ic1YRO3mqdZDWEYXZtTZ0I86oViwsmJxo0OsIP1Pxs8MkGXi4Z
	2TbROorRQ6JiOuOZs0jHYAEt65fUXxgwiztDIObFdKAQWJ7KfTFiL1EVcFrPgejlgDYzymB3qUs
	Etpb1riDUx2x48jaotJORwtf+mrJpiaQnR3H4+oMKYpuGyi/0/i0GVpGIP7oq6eq+QjyOw9LPV1
	xevsppf79Rd5NU1rD+HwBn4v4Y9RM7M9oGdv2AWtYX1yxPi9NY4H1zNo62J1iyS2XqyQ2iiEYL0
	jf57zUYLt4fqF21PBzDoPymfdTInCdZArMqG4c8DLB5rDiAihoxM7YWevSQhJ/UaSBm2Qg6EuFu
	EixLY3MX8FzBW2Tp/EWlPnoOUMG+YrRaYKA48wxjgv00cXuvP/ggj+kdHQ4pLsn7ewX9f93z1O0
	Z2ogB2nQ=
X-Received: by 2002:a05:6000:4501:b0:4cb:7c18:892f with SMTP id ffacd0b85a97d-4cb7c188eecmr8002908f8f.15.1796293614458;
        Thu, 03 Dec 2026 02:26:54 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d60sm83820694f8f.3.2026.12.03.02.26.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:26:54 -0800 (PST)
Message-ID: <16a3cff1-d0e7-4d41-8131-6a389262c955@linaro.org>
Date: Thu, 3 Dec 2026 11:26:50 +0100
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
Subject: Re: [PATCH 4/5] drm/panel: s6e88a0-ams452ef01: move display off to
 disable callback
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
 <20261129130026.581466-5-vlwwwwww@gmail.com>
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
In-Reply-To: <20261129130026.581466-5-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/29/26 14:00, Vladimir Bely wrote:
> Currently the driver has no .disable callback and only sends
> MIPI_DCS_SET_DISPLAY_OFF in unprepare(), after the DSI host has already
> stopped the video stream. Because this is a video-mode AMOLED panel
> without internal frame memory, leaving display-on active after video
> stops produces ~160 ms of visible noise/stripes on every screen blank.
> 
> Add a .disable callback that sends display-off and waits 35 ms while
> the video stream is still active, keeping sleep-in in unprepare().
> Tested on Samsung Galaxy A3 (SM-A300F).
> 
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---
>   .../drm/panel/panel-samsung-s6e88a0-ams452ef01.c | 16 ++++++++++++++--
>   1 file changed, 14 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
> index a4063a5af..43502a3ea 100644
> --- a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
> +++ b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
> @@ -82,8 +82,6 @@ static void s6e88a0_ams452ef01_off(struct s6e88a0_ams452ef01 *ctx)
>   
>   	dsi->mode_flags &= ~MIPI_DSI_MODE_LPM;
>   
> -	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
> -	mipi_dsi_msleep(&dsi_ctx, 35);
>   	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
>   	mipi_dsi_msleep(&dsi_ctx, 120);
>   }
> @@ -110,6 +108,19 @@ static int s6e88a0_ams452ef01_prepare(struct drm_panel *panel)
>   	return 0;
>   }
>   
> +/* Blank the panel while the video stream still runs, it shows noise without */
> +static int s6e88a0_ams452ef01_disable(struct drm_panel *panel)
> +{
> +	struct s6e88a0_ams452ef01 *ctx = to_s6e88a0_ams452ef01(panel);
> +	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
> +
> +	ctx->dsi->mode_flags &= ~MIPI_DSI_MODE_LPM;
> +	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
> +	mipi_dsi_msleep(&dsi_ctx, 35);
> +
> +	return dsi_ctx.accum_err;
> +}
> +
>   static int s6e88a0_ams452ef01_unprepare(struct drm_panel *panel)
>   {
>   	struct s6e88a0_ams452ef01 *ctx = to_s6e88a0_ams452ef01(panel);
> @@ -156,6 +167,7 @@ static int s6e88a0_ams452ef01_get_modes(struct drm_panel *panel,
>   }
>   
>   static const struct drm_panel_funcs s6e88a0_ams452ef01_panel_funcs = {
> +	.disable = s6e88a0_ams452ef01_disable,
>   	.unprepare = s6e88a0_ams452ef01_unprepare,
>   	.prepare = s6e88a0_ams452ef01_prepare,
>   	.get_modes = s6e88a0_ams452ef01_get_modes,

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
