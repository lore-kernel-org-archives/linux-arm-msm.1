Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320927;
	b=omEB3aE4T7zauYolYKS9K707NeJGFQWZWbtKBA8gCbRuF0Lssz73YHBbAZvkzdr0ijsE
	 gVSsVuREg4n0im3hD3WED+LSHVVWH967N13qI+0uF4l71Vlb/t170cxFHejFEJ5AMngRS
	 EWTHVVC1AgE3uUUbu3mcm6CybcJgDFmHcc/V0EXQdSMhxPigh6npEBZorWDXUBNu3ri8V
	 qxqFK9JoJls+asGmuMzLspJ5gZ1e4FbKVTCdUOPhQdO+YktX51Is4ZDXQR7zD2phz6xIC
	 vANYkdPGEMRpG+YYvvPBu6XOOWlbJI2UJ43JfgYkzlbGjG1cbPMNo5Dc0D7kKR/q2pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=UeWB0Nlvq52FJL7E1jj9HJ+e0wHsWPbW5Sp+p6yBy4w=;
	b=k4POQ8ZhkmxYBZe+AuO+PCJGfvS9igHNogqmSqf9JiS1RmuBFvr+1FplaHrkhhGQkoAg
	 6CCSZYO8ByTVzzfGMm3lT2uCe3wC7fMwHZWVLntjovPu6vRUoDbfak53UPch/CKklWrMS
	 UU3KzWNUhgxCXHUyq88NwWw09B7uH+ZCwe3KPYmNoE6B4+ixbUB4kQgxH6IL/B31QAZHT
	 K4K3lDLX3+SfTaEw8+vDiyownmDJy2V4GogL1NnMpP5ztt7JfZ+qVSzKSSSQmi5qsqQqV
	 X9BjRLLYJ4duZkk+cmUxKzqEkuc30Y8NULKhkXhz9/5hiIo8G6N+xvfF4ZKgRHSlJ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 422E0606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 422E0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-490d59c3edaso277290f8f.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797320920; x=1797925720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UeWB0Nlvq52FJL7E1jj9HJ+e0wHsWPbW5Sp+p6yBy4w=;
        b=A/70PS3IrSQ5kwX6IUfrJmWPUBIYu7UdBL5svKzNV1qVRunZF8IQhdY5Xx5CQjZlnc
         Dy09TMuz5iFiFQdzjfkKLKNaiKkSUvRaj27S3/kaKaYLR5xwDySMLKcBKFmHGptM/xc2
         XRyVqri0e16sq70/f3efd3roL+BAd8b9nxEn9MmjEBv50md764lNSCW/9GkcaJuoJs6u
         +b5peTFFhoTVf7gtdZlijtVpXh51rNP6oXND3ZrS/2coa1Iv0KRnS2uuMhS/bLZRTZ5B
         tnTOEyfXJpmmoXNk8voCZ9iXgxLeAO5xLbXthvTj1yMDPM7TaEk5hpeykV3ENgWmawBs
         JB6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320920; x=1797925720;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UeWB0Nlvq52FJL7E1jj9HJ+e0wHsWPbW5Sp+p6yBy4w=;
        b=l3SDe9A30nlybHXL1f4V8yrWgJKu612gW8T1xGNnbuK/trfnukGTCsLdRMEdQVzXmN
         aDzLdiFUWuwXSSV/xtHJ+kWm4WQxx9z4erfzDM/5Fh+JTN6U0xaFANEpnKCMtyjFxJG+
         jgFNsSu2yR3szbptShsNNuLAODljuVYvw/4f6rwB+oFn/67eT85OIs+OdhpLSCeFhjkw
         dXeARp5keL7c/4Eah8EzVMoHab6IM9cykXreHR1lV+dY49DxgddSBN2wDv0BlM1S9/nt
         vzbS/n3GD66zlmJnkLN6i9oVQmjH8nHgef98bWGbTpl6DU8MOfh7MwnDqr1mBQYS3P0e
         Oozw==
X-Forwarded-Encrypted: i=1; AL+hErFSE2ss2XD7MmixzOYsrxI7HIbmSK18QeT0dDREs6nb02jyxaGM/bx3P3WJ8taO0epO21Fu1b6OQH+69+MB@vger.kernel.org
X-Gm-Message-State: AB4q+uHTF+NQ4OQvXWRlykqmP1n4M7d+HSaxXRiVlgF1vWqblTSOCNkf
	b0x5W4CnkTypTX8wvYWd6UvD0Jp/vFjJiwrUZNGJUYDn48LBvXMIlLfRpIs2bymehPc=
X-Gm-Gg: AZFdTZfOAcG3c+ZDv+ZTVsFqih92kfgEbe1QxFDo769EMpIRKucwozvgawLi7EIXigz
	RjdC6fOWLZ5sSOVPkPaj4jlFlsfF5jqO9tB+xPzO2SRuZ/1AWOf8JGpv4V/WFyWKsU3imei1ffn
	/NkAaYCnx4Lb8+7XAvYlByTuGjAtF3prgkm3jOJlpZZKjGC137vOKDivtRK0uhl6HIkwZAqMLSU
	P4KCgwW79hhz+UwewdfkiZrvjzDnsrIBWHSzxvMFg7oOCcx396LMD5jOi2L5DF4ajFsK5DWpHR4
	Retl2YMrBDmYeeKQIsjsbZQuZSr6FD57/p5Jtq/rbI7sv3+NdjOnmhpD0LXPoEY4pxLlEskRk/F
	Hwq218Ud/+UVvNbJ77HhZA4XbMUgIzAVeAvidntxNi/pQleN2M7VL0/ks4I5wPtk9jEOIQt2yws
	hlYIgZCsCD63sAV4FGUP54pRMalFrBqr3GpDwdOZ5dpFNqYvtGAEZOiE4bfWDjgDnzbhHP1Y3at
	Gqgceh2NLoOyacCvSHQRu4T5HAfoFfRiWwNxmq0Dl6m72jkc315VTY0zWt3v7fteAyWMNgQR8ki
	MHjkOn4k2YzkzwXasbTaYykSy/Qnm/4d+7Y0WuSh5afNg0MKvIMSU0N/6oPwFHfv83CfY8GHb/W
	lAOUSzhexvM5pKl7wYjIGhc9wPG7YbvywXlwu9D0bl6DKPO5Agd0=
X-Received: by 2002:a05:6000:4618:b0:491:eb12:e151 with SMTP id ffacd0b85a97d-4e9023f6f1amr2940549f8f.4.1797320919559;
        Mon, 14 Dec 2026 23:48:39 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:5524:ea29:a745:e19e? ([2a01:e0a:106d:1080:5524:ea29:a745:e19e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f582bsm1781835f8f.28.2026.12.14.23.48.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:48:39 -0800 (PST)
Message-ID: <9ad9e666-c4e2-4909-b6df-c65f48895ee9@linaro.org>
Date: Tue, 15 Dec 2026 08:48:38 +0100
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
Subject: Re: [PATCH v5 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core &
 audio clock controllers
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org>
 <20261214-topic-sm8650-el2-clks-v5-1-02f2fde714b7@linaro.org>
 <20261215-accelerated-beautiful-nightingale-d1c59d@quoll>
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
In-Reply-To: <20261215-accelerated-beautiful-nightingale-d1c59d@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/15/26 05:54, Krzysztof Kozlowski wrote:
> On Mon, Dec 14, 2026 at 06:44:57PM +0100, Neil Armstrong wrote:
>> +  compatible:
>> +    enum:
>> +      - qcom,sm8650-lpassaoncc
>> +      - qcom,sm8650-lpassaudiocc
>> +      - qcom,sm8650-lpasscorecc
>> +      - qcom,sm8650-lpasshm
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  clocks:
>> +    minItems: 1
>> +    maxItems: 3
>> +
>> +  clock-names:
>> +    minItems: 1
>> +    items:
>> +      - const: bi_tcxo
>> +      - const: iface
>> +      - const: tx_mclk
>> +
>> +  power-domains:
>> +    maxItems: 1
>> +
>> +  required-opps:
>> +    maxItems: 1
>> +
>> +  '#clock-cells':
>> +    const: 1
>> +
>> +  '#power-domain-cells':
>> +    const: 1
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - clocks
>> +  - clock-names
>> +  - power-domains
>> +  - '#clock-cells'
> 
> Are you sure each device is a clock controller and needs clock-cells?
> Your commit msg suggests that but lack of headers for all devices
> suggests otherwise.


Exact lpasshw only exposes a GDSC, will fix that,

Neil

> 
> Best regards,
> Krzysztof

