Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796463421;
	b=BTYV7EUw+ftmTkrx6ESxz4WG473msAY68ZHfitPXxRpKe73X0d/SN9kem9in0RmMsVTn
	 uz0pleg/FRJG4hMHmZWec6fczR2/1JBFOvQAU+//3s6XGLza9SegOxE8MYBR9tdzCT+cx
	 3v6PxWQnxFDQww0YN8ejgdN9UZjbZCIk/8AV2f8pMUsHIORrZuFik4rIdt+SIj8LbygWA
	 ft36yYOE/LI8ITdxxhUCcJfMxdn1/r/Y7zBxWl8iKd2kGOmrT8lD0Apq44r7fne08pp6C
	 INp+CKxtdf26iP8nlMf2Yb+z+p/YnXH+dQiOnTWPnbcKAVjYg1ou74O0pih6F/HDCJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796463421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+dlCkAq7duKnn+oUE+PgLMuwrFGnFhQXEpIKGoQzibw=;
	b=TjV9X1EqzE2SOEPe8q8QjNjl+cSd7sIEHV5vyHhddNooQKVgHeIKvXSyKly4qaRfeloA
	 pu2YcYIphBIX4zCsH9lod3Qf60VHjqAj3duxZvFatF0Djn4PdSM5Y3KHtBzVfnhRxxZl/
	 4lHUe+Nkj8yNBQs1W1N12gtmElFo7TPwW31sm0hOGjnx2Pe3gq+aeepIMi0mWQfc69Kca
	 aJDLivPDFYdFhG5aClTrGQPZS48Otc5FeDCiMMow9umrxEAmf8C6Rnbg9kK0dfj9hWq/A
	 dLTNIV0IuBOKLOBTb22Uso1hI3rYUnBbzxoHkZcufUkuUG8MPW30ZiOEk3Y9boKNQqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sJPhkxi3;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4607D606A32F
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 09:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4607D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sJPhkxi3
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a9be758734so1390736f8f.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 01:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796463420; x=1797068220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+dlCkAq7duKnn+oUE+PgLMuwrFGnFhQXEpIKGoQzibw=;
        b=sJPhkxi3o8xYGJnvd+janfDIFAtL42MgTwxOzGy9LrZJtbUY0G8v3LZiZei5YkKW2f
         /c7rvQgI6rGWYVGQTAGHN5cflleHY5EGDoEGN74KW80GaKBH+sUR9MKseyqSbkJTiv3a
         nis0JlvNSBinUhk94dU3zGEy4BFd2hyI4RmjAFDJ/5oUHrzCfCYZU5uNejlDMBnHUGPA
         8AgFiUc3bZ0f1TqeXnOr6GsabouVLpbKYehGk/V4EAWKTxs9lgfL6u6h5BS8QIi3qmL8
         ULJEHN4+qtyUcf3nNlWpxxWrfpJO8ZPJvwVMe16D7QoQ6CkqGXJ2cqo7IRqXhmRakJBg
         1nmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796463420; x=1797068220;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+dlCkAq7duKnn+oUE+PgLMuwrFGnFhQXEpIKGoQzibw=;
        b=Rl3uHmC7DRrBgVqSu4HcQlxLk5aqGZQsFMvSEFLaYpaha0tdUuzMJIvvfy6wygJfFv
         dVSLR2zeautuNy7z6XsXGDGYxpFRgchRQwVEo8Sa6T+yHmpawbeyw7/68P/lrJ/GYhrK
         UnYmqQIWm998evjJAfHDZIS4sGn/WkqExv+N9YR9qL4FHcw4OSbXPXDfD+xu1Ch7FcCB
         RHc9ABG38xWcBmG8Y28VESfUy+SxgGP3MK2QQ86gizXTbWlT5iJx7UbObMWgon7DRlcb
         tCcd7pPbp9q9g9UoCX6xePjbb7o4SMr9sfBcgL6124IRLYLLeC8g3InaIEZCuKwLqrvi
         zErA==
X-Gm-Message-State: APuU4Z9CZrwEb28TI/sl7pNael/rRturA0HTErQpgqYZHkueMMpHHSBG
	e5CBtdlmo8fY/xJOVZs9P6r4ZAzcGJ3jQlm4z6n6T6/ETbTlcMje6hmO+6Tmno3QnRA=
X-Gm-Gg: AZFdTZc58kUggd5hHd5dsb/OduB+dhF2wLL50ucoR+bHiIQNHv+ahc9+1jXr9kZ7JGG
	RgcgNHzqSfG83pdYnXzqOfkbD0OElBLhHhN9wEHpoAzQNQmyQOPU98xrVJe9F/cC53UcJ//25xo
	779ui/vz2L/Fmvy0A01qK8ZDksCIn4sj9kJzT+KxG8jb8cGDWSxUNGgoGg/bs7Q5ZR2Eb2FY9IB
	FHRM14hsSOaDlbvebxrhx9lguBP7MrF/a6z+l/DmhY783Jm+i+37/DDSg8ivuO/kZUqAOT605ol
	jnKZD1gvOYKAAFtN95skhHNN3dnEWJRmCerHh52mZKBLLvIFr6CofaYdfheE7WVMkvTnRo0eXuf
	Jjr0qRI5p35nbn7KQneumVLibRyYhrl4+R09q0bfGCMS+eyCyPGWFT06Gr+ORxhacvDrR8PEdL4
	EpW/X+nelDvTy7iPyA6PddZZwrcq6m1tDNbweUd3sDM9GQsCRpKTmgXp9fDmLU+pNy7ctbz4GRs
	d2w3SxPO1G0DF+eLETVkJgSw1i15nOkRB3horqpCYVYJbyKTGlarmmz287O1JhUt17YK6N75I6U
	l8cK8luDNRiEdVw88PAfGRcdeeMGi6plNx2gOgZ4DxYc3pWWrF0HUb4jseokvmsGyP+nhGorXnc
	Ap1gbTVwY
X-Received: by 2002:a05:600c:37ce:b0:4a8:9a2f:d27 with SMTP id 5b1f17b1804b1-4bbeb8e95f1mr88119175e9.25.1796463419458;
        Sat, 05 Dec 2026 01:36:59 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:3b8b:1116:906e:ab5a? ([2a01:e0a:106d:1080:3b8b:1116:906e:ab5a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00dafdfsm211368405e9.12.2026.12.05.01.36.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 01:36:59 -0800 (PST)
Message-ID: <23f52f0b-3d5c-4973-ac69-eb86aa460e25@linaro.org>
Date: Sat, 5 Dec 2026 10:36:57 +0100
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
Subject: Re: [PATCH 0/3] arm64: qcom: sm8650-valve-deckard: enable Type-C
 controller
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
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
In-Reply-To: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/26 12:54, Neil Armstrong wrote:
> Describe the PM8550B OTG VBUS boost and the Type-C port controller,
> set a regulator as always-on and enable the Type-C controller and
> PHY on the PM8550b for the Valve Deckard headset.
> 
> Depends on:
> - https://lore.kernel.org/all/20261125-topic-sm8x50-pm8550b-tcpm-v1-1-f54040ccbbaa@linaro.org/
> - https://lore.kernel.org/all/20261120-topic-sm8x50-pm8550b-usb-vbus-v1-0-bbda7b708359@linaro.org/

Both dependencies were merged for next.

Neil

> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
> Neil Armstrong (3):
>        arm64: dts: qcom: pm8550b: add USB VBUS regulator and Type-C nodes
>        arm64: dts: qcom: sm8650-valve-deckard: set BOB2 as always-on
>        arm64: dts: qcom: sm8650-valve-deckard: add Type-C connector
> 
>   arch/arm64/boot/dts/qcom/pm8550b.dtsi             | 47 ++++++++++++++++++++
>   arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 52 ++++++++++++++++++++++-
>   2 files changed, 98 insertions(+), 1 deletion(-)
> ---
> base-commit: 392248352ef971b473b50349ca834e5942bc404e
> change-id: 20261125-topic-sm8650-deckard-tcpm-434796951239
> 
> Best regards,
> --
> Neil Armstrong <neil.armstrong@linaro.org>

