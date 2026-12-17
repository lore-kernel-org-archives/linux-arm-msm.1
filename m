Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501624;
	b=ubNm1MqmhG6CuTiuT8P/lr0kkWXDCwRzP51HXGhNXXCpWayCM9j529W4cnGCFRWOX+Ka
	 fJpLITwC1nx1ueOEMFNQfAw8OcVotyeucwNFG/l4dB8SatS1TJftbrqKHJavA5krOcnSU
	 vSWVvrlte7Vj6HgWHdbnRxn7gfY0mrejCZWWkaKGWe0lYzPNg0r+ceDj1Cdbq5o5/w96Q
	 wXvQOspP3q8Q3w/sE1miXjluZA+l6sOdT3uvjTz6zOTSRZs/3D5tOQtxrGXi6fWTqv3qL
	 xhvEnn/jWvmKJx5t+wX4oUsWsTUv4RNIme1nTN3GY6XcEDr3tkCzA6e+OIRqEI112Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ladl3GmuEXRHlRGWC3zpZrYFaUrHQ9bLO85gCjLECcU=;
	b=cpEYYaLioM7JiSeO2vDTuITrp32/6omLNeZlQRuN8K6/g51pkc8t+gFV87VBexWnpViQ
	 MYtylxdRr/4taMVTg9nmOeMDSakditdkLuNxHAKrMO9JO9cXdpxSSaHDGsKAo4PBH8dOa
	 62EAWLBZeSgDZxgShuNrSmn+qJ/m1qS26v0V79fuq96JNI1bVWhk4KgrK6XupT6h9GLVb
	 5RwncRaLhgk2UaYBRFwPjDo7iJJ++OgS5ha1d7x2PfWdjNElxJ7fHKjiHYCdAOKxzVF8d
	 HTP+IpyYI4f/WoyqD0Z5hxDGSXQ91jLxRTOwMQ36cMzCMg10tSmKTcbngS+HMkT8Hrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z4xIUohM;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26BB606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E26BB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z4xIUohM
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4e8cea62795so261812f8f.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501622; x=1798106422; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ladl3GmuEXRHlRGWC3zpZrYFaUrHQ9bLO85gCjLECcU=;
        b=Z4xIUohMXHreDkAyPClAChb5hGe/zpjZsjY9Pw1igLl2T4L/jTUTLYQMQIuEIWUllG
         on0fGjaXo0TJJeODdAstmTOiwSyhaBbhJ07dJdhySMhMW4upa0tZKVEiRWLwuvLBGNeW
         7Tfju2WHFMmgVHcEhK+T4pZdYklhEABC52YMv2ax+DtQrefmdb+n3nyHVOWY/BaG/dst
         o4XkLlSMinNQCYk7RK/p2b6I9XzjMisMeLqlGv2UgLRtg2p26faTQAY3JH+x5zQp74VD
         1aZ2FSqfaFvvYS+0mvA9wA+4uFog2xUvBqlvabP8bnB2xX2USdywTSsIbZYWBO1sdAIq
         /Myw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501622; x=1798106422;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ladl3GmuEXRHlRGWC3zpZrYFaUrHQ9bLO85gCjLECcU=;
        b=Kt+wpEYrqJavYUFFtJA7U3LhhDWzHK/+eF6+9RHSoEZ+VUwTmGTsAVqVU6apEnH64V
         +FPyAiIwXq1DOlUNz/l7rBAP3IaOhm7fOvAaQnTJY0YBZRijOoE29xFoc/B73emSN69v
         QBzPthAAbkXowbqoyBSfKjkO8Uvr9M0iGZCtYRPh94j0Y+WlKN5bcVAw0s364Ij5HZtp
         YbNY0j+2XnwBgEoTDfK/eFdx8ajc1UVTRsO/lvlrXMEjEYxmxKncyokqcAdwRF7brO1d
         Bodc6Mj8o6FIl+ugMGxSmixwG7SLUEwWKG/LIr6FQJApIU0oeNY7J1IRjCqDeeeq3ZkC
         cjlQ==
X-Forwarded-Encrypted: i=1; AL+hErGBFtWIDJiC4CL9UxOBHsSKxcur0dMZOOFvGXIPm3brDf3BxW5jOSYn/9gDELXTa2R+6xwEKAEM9mosUdBm@vger.kernel.org
X-Gm-Message-State: AB4q+uFPfvzAn4R39mC5dH0WK1jQ2MenCCPW0QlIlA5a/dpiOe5ia8p5
	f94La/wJeOeEJrjfwvYC4s2lPAN7mtLEN4OjPFZWCzHMPa0s5cKKuBSfcvGHpmU3uhY=
X-Gm-Gg: AZFdTZd7pRbalFlLCgxrvpLATH5c4edEaJBaPxAKa9ZPGFZd2JdEoWRMAn/FOHCw+qu
	DzbCEF+RMwxVV2UpKCOtp3L32YxxTNbuGV7fCl2ty6V3WS9wFW4gS9BnhXHvbdGzZpFgJT0Km7e
	2VAhKulcuapum9h1IsJ/HCZI4ul+vhfzFio/a/kDHB5pyO84o+72IYpXRWrYYQarCTnXGWxatko
	cwYiIz1iP3CErE6KYYs63+FgfwQTxCWGSj7ESiTMlDLy01NQRlm/HiuYB3UC/Oj5elK6qqPe2A+
	xF9v98fSk+wNfh08yeyAjalMmElpbTpLi8M4+cjyQFHqLn4DdMhRN5/P6VJmeOmsrrrcRL2F0bR
	X/J6l+U36okD1nN1edfOkamspD+FfK29/ZbpNolyhG16PDD6DIcqyIg1dFVwsZSfxnOnEkl1zcQ
	czkVS7pV7r6cvYnceQyafdGizJr9yq5MVXryaklN9lcQH7n15SCHvUvTrDTM7Rb5mKBYWO7DStj
	pfRL+IA28IQJilNONH4h9YTxUBsw9KDyacuyD2h59kXL4+OeF6XRx8rTxGzhcO7I5UcEce31efU
	KT2eekBuwM2oQI4K3EYqyqFLex31sIAa6c/N417cXFOsZ0LfMYzT3aVuBgSou2NjKndIsBefCaE
	ZJv+o7A+xv4zAcDg=
X-Received: by 2002:a05:6000:29d5:b0:4eb:4194:3f4d with SMTP id ffacd0b85a97d-4ec1dc6d2a3mr1610730f8f.15.1797501620325;
        Thu, 17 Dec 2026 02:00:20 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm12214624f8f.53.2026.12.17.02.00.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:00:19 -0800 (PST)
Message-ID: <80b36cd1-3388-47f8-af20-bb7db594b675@linaro.org>
Date: Thu, 17 Dec 2026 11:00:17 +0100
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
Subject: Re: [PATCH v5 2/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org>
 <20261214-topic-sm8650-el2-clks-v5-2-02f2fde714b7@linaro.org>
 <p7uly5cyijuc4qv7hebai2mfkntjzxfpaaexwuf73nv7safpwf@o5d2zuelxetu>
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
In-Reply-To: <p7uly5cyijuc4qv7hebai2mfkntjzxfpaaexwuf73nv7safpwf@o5d2zuelxetu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 12/15/26 13:01, Abel Vesa wrote:
> On 26-12-14 18:44:58, Neil Armstrong wrote:
>> Without the ADSP firmware, the LPASS clocks (MI2S bit clocks, codec
>> macro MCLKs, LPM memory clocks...) must be controlled by Linux.
>>
>> Add drivers for the SM8650 LPASS HM, core, audio and AON clock
>> controllers, the HM, audio and AON controllers. With the audio
>> and AON keeping their iface clock enabled while in use.
>>
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> 
> I'm a bit worried about what Sashiko is saying about the CCF
> prepare_lock related ABBA deadlock.

Thanks for the review, I've been analyzing this issues which is
not specific to this driver but all driver using the same pm scheme
and it's not an easy one... I'll try to work on a fix.

> 
> The patch itself looks good to me otherwise, so:
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

