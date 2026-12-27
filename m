Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373493;
	b=C3+wWWGhg6v7QhVqqObebf4oBkp7+JC9VORK0gZyHiEPXXfjcIl+hJFkSBmU9O037mWq
	 iIzfiuSOD6kY9e3BPkyok87F/Xxs//AUWtzrXZRo/cgjwvuRXcqSkOY2eXv6+06GuoeUl
	 W2M77RvVzSg3JFzSaQPDq/v+pNv1KQkUKnwciSQ826cUIepwf2BC16XCt5nNIpzHFfejk
	 PSlx2HH6j0DJM0XOZem9Z8JCbD0JlcFdQuX4KLNdk4UK3I2pEzZhQXrYSNFgKpk9LsLin
	 fMyD33r0nP5YvxqsB6tib7/4MjkAScKh0P64jzKYeHONEIUXlhiAZxaTlj8e0YUIXEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=VAY4h5GitnP22wUyPPGCc4aI8LTwvlZqMGb/F2e9Bbk=;
	b=LLD7PWhUIhXRm+bxUsbCw0KMYWtSgTEYnZmiNE9RiJUzky0a2SNeUkx5vY3c2PJKUEfK
	 XXOIq54iDalGgjww+Xvecp8yKQJWoy7+HY8hDKij9heEZz79+DlixZIkW50+LAmLqR2vk
	 SlsKJ333NCA7hEHYiixr0SzZyKc3GC5D7ItEqnOCdCZPz8pAkg+LtrHwyhyrArwsCEcwf
	 lfmkoFI+Dfmwrfym+p3ICAdIysOuS2FxqSDKIZA9PiauWbY0z9waQT/iOOcIRgZJ82iu7
	 QsxESXyKwZyGruaPDgXugNgllqSOKHqPU8CStDuzU86Xe/WR/oz7INPmc2sQGO/YA2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bTDmDtHW;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C3E606A323
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 12:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C3E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bTDmDtHW
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff4679153so3818842f8f.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 04:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798373491; x=1798978291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VAY4h5GitnP22wUyPPGCc4aI8LTwvlZqMGb/F2e9Bbk=;
        b=bTDmDtHW0FMHJRyR6rsig0rPDxqQklUooqcqJ7QynVTHTv2LHkw7Fg2LDSrsumSMZI
         cSqBuH2RsuWpAXoGTOyjZuEQqQ6RY48+es6yO9uE7rt1f0vZOXJXJRFgpcuTD+zUqj3w
         WMhM7p5o4l4OtTMqQ5q50yx9qXtpZJRkhpn9rB0hjA8ZpgKYKF7JL9xhmzouUmVcc3yn
         7VQmFmkzIYF0wdkbSsdq7QfjDQwKWNZjqaUpfv2pnNeaPjb/rSz8qSM5Wgxn07nCW/gA
         2isqLgOQnsatK1RWUbVE4TeGb/TiHdQjrB3wbAA9B4KBmcopUHE4SjS3nWKU8b+NqR4r
         evrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798373491; x=1798978291;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VAY4h5GitnP22wUyPPGCc4aI8LTwvlZqMGb/F2e9Bbk=;
        b=XTTwQ3BC/gyc4dfJ2k9Lc7oswtLV6ZuHXkwb9PufFOnhJ+DlgT/kpOCzzpDwJUSerD
         j04nptMYdi7cBZ/2Or1ugMXXbT3ZS+VNBo75RkliTvDOeJyWpmOYrBA3EgohxewSHfoe
         hVu2D+PHbhq31L5ohJAN4sKl1Oc+KnyWFq1QU4G0OgKcu3YCuDWXql+PTRDMOKO1hE4r
         XU11jINIJ0G0+cbghrCb4bTFViM9W2S9InFed996q7GVzvupdyNwOrv2gBYHrp1zHYNP
         I9zcga+1JFF5ih8EvLIoMrcDgPUqM3WTSX3rZdwRb/a5QZv1vF85jLwJ7+PRCxXiETot
         W8pA==
X-Forwarded-Encrypted: i=1; AL+hErEUOxVXCkeNH8YNi2iTL3yrUybBueP53JtclTtUZLij8gG6Q9+fTfP/eMgD60yr4xIziABX0KZtcTYPmi+o@vger.kernel.org
X-Gm-Message-State: AB4q+uGWbgB+P57fnlcHm0q568OyC+x6fagdQ/q9IGHy3SLtKPVnI+vk
	kyGUeT/54b7JgWT1sVdRDeRuPHtOM4RdemTP5WcaZiEAaSlDf1/rmfg6CEh0KnsEpDU=
X-Gm-Gg: AZFdTZfLfxXcRnwlleC5Cw7vO4WkMquziCZs29nG2Zq3gwe23WsToy+LVKxB2Jfhqjh
	rJ+ujOOwMAJDwoKejpH59T0KyaPsJHDl38szMR8Gh8phn3n+g3uoFJ6sz7Y3q/Rz9dCVrSRnEt2
	23nMARu52uPpBe34AqnE6tvTebwMyBEWsysHE78GpwJr8zgTUUeT2G3cnbbH3JehpsOfpdtYVck
	z0BWueCO47gd8aJAczN0mWsa2KN5SuPq0A+VcHgu6vsMO4TEOF64wV9beVtiHm4elqoBEBMCrBz
	PsnyRsp2Yr+RyF8KwZw6Cdve5FRt+NzYhQ7uegrc+ZBn2evQxa9DPbogUkrg13aaQAAeZnip/tD
	ihDD6IkdGgbpmOZDTtRWz0U5EwFpAmEd/8+TVl142AUXapwdvJEpfzBwPh7q7cnS9yAqfY0HFEU
	YEAZaLGA/YHPsdvYaoFA/1TMucnuqKayXwWXAhnPp7FxFFKl07te+gpSzd5CC+vIU+/v3oFu+We
	CCbopHwMAgdCZMVARzGOG/f9XOQtc+mRsfK3kp67TQ0b+zcqhwU/fxYD2RjxWhOYGIZiG7Bs94h
	xpaDA6S5KyvERdMrBvR2qkxucFh0UT9VMW3doZHxi28KUFHzUz4oyKzcUyZYDKA=
X-Received: by 2002:a05:6000:41d1:b0:4ef:df7b:223e with SMTP id ffacd0b85a97d-4f00e1d6275mr27632024f8f.48.1798373490522;
        Sun, 27 Dec 2026 04:11:30 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm28312562f8f.35.2026.12.27.04.11.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 04:11:30 -0800 (PST)
Message-ID: <b26ec966-be95-40dd-97ef-32f0705d23b4@linaro.org>
Date: Sun, 27 Dec 2026 12:11:28 +0000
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
Subject: Re: [PATCH v8 08/23] media: qcom: camss: csid: Scale the clocks with
 the CSI-2 link rate
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>, Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-8-a07210023c55@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-8-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 02/12/2026 09:59, Wenmeng Liu wrote:
> From: Loic Poulain <loic.poulain@oss.qualcomm.com>
> 
> Only the gen1 "csiN" clocks are scaled with the link rate of the sensor,
> the CSID core and CSIPHY receive clocks of all the other SoCs are set to
> the first rate of the resource table. A SoC can therefore only be
> described for one sensor bandwidth: the lowest rate first breaks fast
> sensors, the highest one burns power with the slow ones.

Its not clear if this paragraph describes what does happen or what 
should happen, or its clear enough but you have to read it a number of 
times to get what its saying.

> Compute the minimum rate from the link frequency for all generations.

If this is the proposed solution then say "The solution is X"

> The CSIPHY passes each D-PHY lane to the CSID over an 8 bit wide
> interface clocked by the receive clock, so that clock has to run at the
> per lane bit rate divided by 8, which is link_freq / 4. The core clock
> must not be slower,

slower than what ? the receive clock ? Again not a very elucidating 
statement.

  hence the same minimum for it and the cap of the
> receive clock at the core rate. The clocks are matched by suffix and
> voted for with clk_set_rate_range(), as the CSIDs of the recent SoCs
> share them.
> 
> Up to 1.8 Gbps/lane the selected rates are unchanged on every supported
> SoC.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

>   drivers/media/platform/qcom/camss/camss-csid.c | 212 ++++++++++++++++++++-----
>   1 file changed, 170 insertions(+), 42 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
> index e8ecac3505b7789f84ecc233ebe62457b6690ff1..15bde95bea0788a307d2769a1ee780314a6b7b10 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid.c
> +++ b/drivers/media/platform/qcom/camss/camss-csid.c
> @@ -16,6 +16,7 @@
>   #include <linux/platform_device.h>
>   #include <linux/pm_runtime.h>
>   #include <linux/regulator/consumer.h>
> +#include <linux/string.h>
>   #include <media/media-entity.h>
>   #include <media/mipi-csi2.h>
>   #include <media/v4l2-device.h>
> @@ -532,72 +533,197 @@ const struct csid_format_info *csid_get_fmt_entry(const struct csid_format_info
>   	return &formats[0];
>   }
>   
> +/* Match the core clock of the CSID */
> +static bool csid_match_core_clock_name(struct camss_clock *clock)
> +{
> +	/* "csid", "vfe0_csid", "vfe_lite_csid", ... */
> +	if (strends(clock->name, "csid"))
> +		return true;
> +
> +	/* Named after the CSI port on the SoCs with a gen1 CSID */
> +	return !strcmp(clock->name, "csi0") || !strcmp(clock->name, "csi1") ||
> +	       !strcmp(clock->name, "csi2") || !strcmp(clock->name, "csi3");
> +}

> +/* Match the clock of the CSIPHY to CSID interface */
> +static bool csid_match_phy_rx_clock_name(struct camss_clock *clock)
> +{
> +	/* "csiphy_rx", "csid_csiphy_rx", "vfe0_cphy_rx", ... */
> +	return strends(clock->name, "phy_rx");
> +}

Instead of hard-coding this into runtime, we could "just" populate 
elements in the resource structure and compare against that.

This is the neater swe solution so lets do that.

> +/* Match a clock whose rate depends on the CSI-2 link rate */
> +static bool csid_match_scaled_clock_name(struct camss_clock *clock)
> +{
> +	return csid_match_core_clock_name(clock) ||
> +	       csid_match_phy_rx_clock_name(clock);
> +}
> +
>   /*
> - * csid_set_clock_rates - Calculate and set clock rates on CSID module
> - * @csiphy: CSID device
> + * csid_get_min_clock_rate - Get the rate the CSI-2 link requires
> + * @csid: CSID device
> + *
> + * The CSIPHY deserialises every D-PHY data lane into bytes and passes them to
> + * the CSID over an interface which is, as per the CSID HPG, 8 bits wide per
> + * lane and clocked by the CSIPHY receive clock. That clock has to run at the

"The CSIPHY receive clock" ?

> + * per lane bit rate divided by 8 at the very least. The link frequency is the
> + * DDR clock of the link, i.e. half the per lane bit rate, which makes the
> + * minimum rate link_freq / 4.

Maybe just give the equation as the sentence

> + *
> + * Qualcomm recommends clocking the CSID core at least as fast as the CSIPHY
> + * receive clock feeding it, so the same minimum applies to the core clock.
> + *
> + * C-PHY maps 16 bits onto 7 symbols and needs a different ratio, but CAMSS
> + * does not support it so far.
> + *
> + * Return the minimum rate in Hz, clock margin included, or 0 if the link
> + * frequency of the sensor is not known
>    */
> -static int csid_set_clock_rates(struct csid_device *csid)
> +static u64 csid_get_min_clock_rate(struct csid_device *csid)
>   {
> -	struct device *dev = csid->camss->dev;
>   	const struct csid_format_info *fmt;
>   	s64 link_freq;
> -	int i, j;
> -	int ret;
> +	u64 min_rate;
>   
>   	fmt = csid_get_fmt_entry(csid->res->formats->formats, csid->res->formats->nformats,
> -				 csid->fmt[MSM_CSIPHY_PAD_SINK].code);
> +				 csid->fmt[MSM_CSID_PAD_SINK].code);
>   	link_freq = camss_get_link_freq(&csid->subdev.entity, fmt->bpp,
>   					csid->phy.lane_cnt);
>   	if (link_freq < 0)
> -		link_freq = 0;
> +		return 0;
> +
> +	min_rate = link_freq / 4;
> +	camss_add_clock_margin(&min_rate);
> +
> +	return min_rate;
> +}
> +
> +/* Get the lowest level of a clock above min_rate, or -EINVAL if there is none */
> +static int csid_find_clock_level(struct camss_clock *clock, u64 min_rate)
> +{
> +	int i;
> +
> +	/* Play safe with the highest level if the link rate is not known */
> +	if (!min_rate)
> +		return clock->nfreqs - 1;
> +
> +	for (i = 0; i < clock->nfreqs; i++)
> +		if (clock->freq[i] > min_rate)
> +			return i;
> +
> +	return -EINVAL;
> +}
> +
> +/* Lower a level down to max_rate, but never below what min_rate needs */
> +static int csid_cap_clock_level(struct camss_clock *clock, int level,
> +				u64 min_rate, u64 max_rate)
> +{
> +	while (level > 0 && clock->freq[level] > max_rate &&
> +	       clock->freq[level - 1] > min_rate)
> +		level--;
> +
> +	return level;
> +}

There's a little too much going on in this patch in one place. Please 
break it up into more digestable and logical chunks.

> +/*
> + * csid_set_clock_rates - Calculate and set clock rates on CSID module
> + * @csid: CSID device
> + */
> +static int csid_set_clock_rates(struct csid_device *csid)
> +{
> +	struct device *dev = csid->camss->dev;
> +	u64 min_rate = csid_get_min_clock_rate(csid);
> +	u64 core_rate = 0;
> +	int i, j;
> +	int ret;
> +
> +	/*
> +	 * Settle the rate of the core clock first, as the receive clock must
> +	 * not outrun it and the clocks are not listed in a fixed order.
> +	 */
>   
>   	for (i = 0; i < csid->nclocks; i++) {
>   		struct camss_clock *clock = &csid->clock[i];
>   
> -		if (!strcmp(clock->name, "csi0") ||
> -		    !strcmp(clock->name, "csi1") ||
> -		    !strcmp(clock->name, "csi2") ||
> -		    !strcmp(clock->name, "csi3")) {
> -			u64 min_rate = link_freq / 4;
> -			long rate;
> +		if (!clock->nfreqs || !csid_match_core_clock_name(clock))
> +			continue;
>   
> -			camss_add_clock_margin(&min_rate);
> +		j = csid_find_clock_level(clock, min_rate);
> +		if (j < 0) {
> +			dev_err(dev, "Link rate is too high for the %s clock\n",
> +				clock->name);
> +			return j;
> +		}
>   
> -			for (j = 0; j < clock->nfreqs; j++)
> -				if (min_rate < clock->freq[j])
> -					break;
> +		core_rate = max_t(u64, core_rate, clock->freq[j]);
> +	}
>   
> -			if (j == clock->nfreqs) {
> -				dev_err(dev,
> -					"Pixel clock is too high for CSID\n");
> -				return -EINVAL;
> -			}
> +	for (i = 0; i < csid->nclocks; i++) {
> +		struct camss_clock *clock = &csid->clock[i];
>   
> -			/* if sensor pixel clock is not available */
> -			/* set highest possible CSID clock rate */
> -			if (min_rate == 0)
> -				j = clock->nfreqs - 1;
> +		if (!clock->nfreqs)
> +			continue;
>   
> -			rate = clk_round_rate(clock->clk, clock->freq[j]);
> -			if (rate < 0) {
> -				dev_err(dev, "clk round rate failed: %ld\n",
> -					rate);
> -				return -EINVAL;
> -			}
> +		if (!csid_match_scaled_clock_name(clock)) {
> +			/* The remaining clocks run at their lowest level */
>   
> -			ret = clk_set_rate(clock->clk, rate);
> -			if (ret < 0) {
> -				dev_err(dev, "clk set rate failed: %d\n", ret);
> -				return ret;
> -			}
> -		} else if (clock->nfreqs) {
>   			clk_set_rate(clock->clk, clock->freq[0]);
> +			continue;
> +		}
> +
> +		j = csid_find_clock_level(clock, min_rate);
> +		if (j < 0) {
> +			dev_err(dev, "Link rate is too high for the %s clock\n",
> +				clock->name);
> +			return j;
> +		}
> +
> +		/*
> +		 * There is nothing to gain from running the receive clock
> +		 * faster than the core clock, as long as the link rate is
> +		 * still covered.
> +		 */

The annotation is an LLMism "still covered" provides no information here 
to me anyway.

> +		if (core_rate && csid_match_phy_rx_clock_name(clock))
> +			j = csid_cap_clock_level(clock, j, min_rate, core_rate);
> +
> +		/*
> +		 * Vote for the rate as a minimum, as the clock may be shared
> +		 * with another CSID which needs it to run faster.
> +		 */

> +		ret = clk_set_rate_range(clock->clk, clock->freq[j], ULONG_MAX);
> +		if (ret < 0) {
> +			dev_err(dev, "clk set rate range failed: %d\n", ret);
> +			return ret;
>   		}
>   	}
>   
>   	return 0;
>   }
>   
> +/*
> + * Drop the minimum rates the CSID votes for and take its clocks back to their
> + * lowest level, or to the lowest level the other users of a shared clock need.
> + */
> +static void csid_release_clock_rates(struct csid_device *csid)
> +{
> +	int i;
> +
> +	for (i = 0; i < csid->nclocks; i++) {
> +		struct camss_clock *clock = &csid->clock[i];
> +		long rate;
> +
> +		if (!clock->nfreqs || !csid_match_scaled_clock_name(clock))
> +			continue;
> +
> +		clk_drop_range(clock->clk);
> +
> +		/* Round first, so that the rate respects the other votes */
> +		rate = clk_round_rate(clock->clk, clock->freq[0]);
> +		if (rate > 0)
> +			clk_set_rate(clock->clk, rate);
> +	}
> +}

This is too much to expect to go in in one patch... its not grokable - 
break it up !

> +
>   /*
>    * csid_hw_version - CSID hardware version query
>    * @csid: CSID device
> @@ -705,11 +831,11 @@ static int csid_set_power(struct v4l2_subdev *sd, int on)
>   
>   		ret = csid_set_clock_rates(csid);
>   		if (ret < 0)
> -			goto err_regulators_disable;
> +			goto err_release_clock_rates;
>   
>   		ret = camss_enable_clocks(csid->nclocks, csid->clock, dev);
>   		if (ret < 0)
> -			goto err_regulators_disable;
> +			goto err_release_clock_rates;
>   
>   		csid->phy.need_vc_update = true;
>   
> @@ -723,6 +849,7 @@ static int csid_set_power(struct v4l2_subdev *sd, int on)
>   	} else {
>   		disable_irq(csid->irq);
>   		camss_disable_clocks(csid->nclocks, csid->clock);
> +		csid_release_clock_rates(csid);
>   		regulator_bulk_disable(csid->num_supplies,
>   				       csid->supplies);
>   		pm_runtime_put_sync(dev);
> @@ -734,7 +861,8 @@ static int csid_set_power(struct v4l2_subdev *sd, int on)
>   err_reset:
>   	disable_irq(csid->irq);
>   	camss_disable_clocks(csid->nclocks, csid->clock);
> -err_regulators_disable:
> +err_release_clock_rates:
> +	csid_release_clock_rates(csid);
>   	regulator_bulk_disable(csid->num_supplies, csid->supplies);
>   err_pm_put:
>   	pm_runtime_put_sync(dev);
> 

