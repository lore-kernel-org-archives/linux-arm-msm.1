Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517034;
	b=h71hR22OrhlueahzV3Zn9DXX3szI/uozM5KgLEseVZv+V97UW537xFpojPXzrfHeXUQt
	 ijRLIayQrahuGOrrxkutJqxw6p7WrTfctdV0VUk34Te3IRu44Fx5vRbi/UhXy2MAiUPTv
	 tqhpd1HucpAhAiJIUGxDRMBn4YeCt294pZBtkH93U0a/r7uWTe1saM5las1gBHndlXMVj
	 bPdtahtztp/UFI1nDjk2NJaTZSIOGP+zgMQPgHjIycx382bVhFo/RpHG+YAo2hNSOGuSi
	 r4elsqejiUGy+2x9GR5Y1o2lOdIIp5PIWuZculRtlgHWCj7y4dTBeUtBmDwSVb2eOGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Reply-To:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UgLU5HDM2Iz027EJZ73LpTC/wV5wWOpKHM5o5lH61cA=;
	b=KZlmTt17+WTSNFc1Aletc5oKNHwMA1BVT/ToKk4Br099KkmubA8LONPhDUMgqdRuy/FB
	 l+rPF2E65k59s4BlLbBju0P5i5mqBPEFv/NZSaLWUwBglzv9D4orkThRODKJLZAcOmZ6z
	 oHInFV9qAG7EfggWjU1o7/qngkhodygEi235PwEvyweTEUNEIocRDZvru3ne42eTBOsCk
	 vax8H2B3hL2M/EMRat9Wk2e3nYy5J6wNExzMl9/ZopfPoUA14lwPRbFpNZvTKysX1qmz3
	 c7UnggO2wQZCVEyB7MXFTvQVwioyn3kr0paJ5GlQ6F5yC4/rcxdTLYcZCKiqYEZAv2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hikYrG+z;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC98606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hikYrG+z
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so523519f8f.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797517032; x=1798121832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:from:references:cc:to:subject:reply-to
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UgLU5HDM2Iz027EJZ73LpTC/wV5wWOpKHM5o5lH61cA=;
        b=hikYrG+zW4BBbsTj/kv6do+o4MOFzEKn5/4zoW8o/rUyjiMcCDFaXC6A/Avlh4MY8T
         Th66VXPg9uF/L1z8AsWEUOZDBYSwSE+cm7CJywLBgWcQT4Mt5rpm8PSVodtYHL/BPeVN
         PpDiQ9F5pzIPkidh8rzTvFi8ufcwBLTH4KuEzWTWQ/sffG1Z5K5VP3Kjzoc5j8kxwvwG
         /jmolbBICIrH4KynaznU15pHn3bj8Z2UDmASfZjOGJKyaNHHnuSKRxwgsYUjBf36+4G9
         wFn3jJOiEI2kV+rayXUC2I67MX3KFdB2HVdTyT0TCNMeXB0GVY7TBmOwzBNF3cvBHEmq
         ePeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517032; x=1798121832;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:from:references:cc:to:subject:reply-to
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UgLU5HDM2Iz027EJZ73LpTC/wV5wWOpKHM5o5lH61cA=;
        b=rjN2pzCbr9xa+5ncQBRilmdTnURS3gACfRUjbjqKIwSox8MqhwTGh+HhgqSGp5Hg5d
         3H/riwpDW6g9anTPL1HbxlQUWyRHouYVlJ5D4D/ycUbx+kt13VstTKpEGkELvQdUYk7L
         Qm6J4impYT4q3OIE1P1REi6frra7SQleHrSECUkr96ajtQgV3Yc3N5i9XepQiuWh5vZq
         RXiFNRnk/pc4cqN8RopBjiwPi5kWVyUy19cJ1aeuwo6OVSauze6Jkhepu6Ct04QUO+Kd
         dtOqMBBj/tL8hGCx86B8e/2LFQITnCFu5sOaPX31EYXQwAiJLWPyYNItlvJ+GWpYhMGd
         XUPw==
X-Gm-Message-State: AB4q+uFaQcInbjs5aeUvjSmAZt2rml2LkxF7awZIortLnqE2Mfsl/Kda
	XbuWckktU/kakuWn9an1Hn8kJIMd9ZgaHsR9wppGOCq7r5kVBn4FQWljcAl/JCHISu8=
X-Gm-Gg: AZFdTZdc7xxBeQAXFCdPUKWAYHrhWHFd4mDzsb9VRSll9mpXEmAGS60eYycSVYMmSkC
	+VQ/egiMXoJbHvOUvHzk5zI/YxfJ5VpSLURCbqptHXBuKbw+xLwh1P+XJ7CRFe4m/w69bLbdrAp
	k0RD7dRxJ0MdXVyzm2GfT/MFd2eDpzK03Gz3pK8RGK3suFvnyP/yi35A5NqvvPX30hbFo5HbxDy
	6gPy+0YHLvZHoEnIPFvPbjPlj2g2gC4LvPYxbvmn8cm39zuc4fWhkB9Gb0xTN3ZoyG3YREiF/C5
	vKMHJ53uJqTx995Xb/NIWCmN5KIGrVfeHzA520yktyiuWSvyaOQ/jEa7GLDnKovZin8Lq82KBt3
	rPYh945osynXr7g6s9T007G141h8/GqcxtvM1EsK571FCKcgexeUoQH6Bhgv5LLSNydaPeJjbnu
	j4+61Mvs6I+6V4woiKR2b76ekuPjvRzK5NVTQzlMa8RI0rZ2tHxv/Zps6fjr2jYjXeXM58nkSFD
	9PAoP5OByWD4CDwvdawkiWY2mDWejD1uZnZIlvnOoUh11Ecd1kno5L60kjyV+qnQOAxS1eq90rI
	vkY4LhLjdvhzQI+8Od5oH+yY0Cjxru888OGUo7pRH6mmSeUPogjqxwJLtjjywGhya2kF89q/tZp
	RyDs0RGzX/m3jX+8roRGN+V5mZ8vmdg==
X-Received: by 2002:a05:6000:2008:b0:4a4:c39a:1d51 with SMTP id ffacd0b85a97d-4ec1f2a1224mr3858583f8f.44.1797517032092;
        Thu, 17 Dec 2026 06:17:12 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:24b4:eeac:3e65:5a63? ([2a01:e0a:106d:1080:24b4:eeac:3e65:5a63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0ebf1df6sm4529065f8f.56.2026.12.17.06.17.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:17:11 -0800 (PST)
Message-ID: <d7057f62-4648-4fa1-bca7-84bcb133e835@linaro.org>
Date: Thu, 17 Dec 2026 15:17:10 +0100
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
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH] nvmem: qcom-spmi-sdam: register the size of the register
 space
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Srinivas Kandagatla <srini@kernel.org>, Sanman Pradhan
 <psanman@juniper.net>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org
References: <20261213-qcom-sdam-v1-1-9ccdd9237454@oss.qualcomm.com>
From: Neil Armstrong <neil.armstrong@linaro.org>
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
In-Reply-To: <20261213-qcom-sdam-v1-1-9ccdd9237454@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/13/26 19:57, Dmitry Baryshkov wrote:
> The LEDs of RB3 Gen 2 don't probe anymore:
> 
>    qcom-spmi-lpg c440000.spmi:pmic@2:pwm: probe with driver qcom-spmi-lpg failed with error -34
> 
> The driver registers the size of the data area, but uses register offsets:
> the data starts at 0x40, and the PBS trigger registers are at 0xe5 and 0xe6.
> Since the NVMEM core checks accesses against the registered size, it rejects
> the trigger registers and the last 0x40 bytes of the data area, unless they
> happen to be below that size.
> 
> Register the size of the whole register space. sdam_is_valid() already
> restricts accesses to the data area and the trigger registers.
> 
> Fixes: ae35ac13e1a5 ("nvmem: core: reject reads and writes beyond the device size")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/nvmem/qcom-spmi-sdam.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/nvmem/qcom-spmi-sdam.c b/drivers/nvmem/qcom-spmi-sdam.c
> index 1199ce2474eb..1b89e944ca86 100644
> --- a/drivers/nvmem/qcom-spmi-sdam.c
> +++ b/drivers/nvmem/qcom-spmi-sdam.c
> @@ -160,7 +160,7 @@ static int sdam_probe(struct platform_device *pdev)
>   	sdam->sdam_config.owner = THIS_MODULE;
>   	sdam->sdam_config.add_legacy_fixed_of_cells = true;
>   	sdam->sdam_config.stride = 1;
> -	sdam->sdam_config.size = sdam->size;
> +	sdam->sdam_config.size = sdam_regmap_config.max_register + 1;
>   	sdam->sdam_config.word_size = 1;
>   	sdam->sdam_config.reg_read = sdam_read;
>   	sdam->sdam_config.reg_write = sdam_write;
> 
> ---
> base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
> change-id: 20261213-qcom-sdam-b5c3387f3473
> 
> Best regards,
> --
> With best wishes
> Dmitry

Tested-by: Neil Armstrong <neil.armstrong@linaro.org> # on SM8650 Deckard
