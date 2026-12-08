Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715303;
	b=yQA2es6XBEg4yX98kTL+lBZ7vB7swiIFRQ5Mlrug5nVnRf/chxrMVlW0XiJXuxCNNePB
	 n3NbKy6uO2CCgHwAh9eiD09AR3GHBo+GT/37SazQ+zSP+Bth+zh9ZeMG73eYu3vCZBLil
	 uqi4XxrB0itkCDKkPWTPccrVvhntvRMYXSFS6zKFgQZIFIDtlfEHotfB1bep6vYdbZOuJ
	 Ay04WNP1xgFmuf3E8PQxSzQWRYbIlYZ3CC6HAQVSTCFzbzSVe7YC4pO7YJxVOaOqknAb8
	 kjJ5yFpXZH2Z3gfJc6Lq0IAnxzzxzKtv9FfUmUNbjNVL0/bUVGaOR5kYrR+cgJ46aXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=oiXt16l/zZ13p9UV+DIQdiS7Kdp79SCze1ggV9buo0c=;
	b=XTlvpi7etkwzxnhyQIpnS7zTnszLehzNyMInKRVTQ5InBeUzdom4usfIVUj9vPfh+HiB
	 u/2yjLH4uA8Aj/OMPxT8GC7xBHLjOwb1NBPFJKJCQ1Ysl1f7Yd3iJeZpQP/6Rd1iCzwxe
	 so1b/Y4IpZrur9aHScWaPqk+sMs1W3xRJTojHFiDLmhzlqQIMFkjgPGIZ4/1ljyxZbIZX
	 EiZz0bKvQznBg6Tirs7uE7wMonIxK4LzOF+P5+2ldnJp+FRn8Hc5N5x7rjwsJU2GiZPfr
	 iCBc89hUrzZ4v4mKjcLcrzJU1oPsiqVuh1VJuX9LbUqlpU7LzId+5rZgf6fulBC1c/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ue44TyAU;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36BE7606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 07:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36BE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ue44TyAU
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so32854685e9.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 23:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796715300; x=1797320100; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oiXt16l/zZ13p9UV+DIQdiS7Kdp79SCze1ggV9buo0c=;
        b=Ue44TyAUxchik66WYfiES2hUfC4n08PDFlhM+YQ6eg/5Mdib7MikX9sN5ZT9YN0tfJ
         hQY4juDroCfOSQUrOOk+xHedodfIb80HytOQGq6ynLdWx5eVFxgxNGwp96QZ49uPf9DM
         xnr4z0gDyPm0EVxz9pyNHzhbmbjH6Hmcj7ObG7oZxVaalaLOHh2XLNII3cZ6NCG0MtpZ
         HrC5jnrdOdyj8jXnjZcitt3/tS4iyZgNwVsc0vYWovU5xEyrv5jGjcrrNW7w6VILToQV
         Wu0Msa7oU9sI1O9y5XK7IXVMVRMeDkgvXRZHQJOxppqWbmb9p4K0PHrtDZ45isKO27so
         zFPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715300; x=1797320100;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oiXt16l/zZ13p9UV+DIQdiS7Kdp79SCze1ggV9buo0c=;
        b=QNVYnW4JRY8L3mxIQZ0ZB7ZWVsG0r6vcbqag/EhxkXM4SVvpj1DKoYaymAWoTs0eLm
         deiEtqy1c3flIcv/nkIVB//P57lLIWCk4br/tnGr58raSRAI7tZA3dNs9lIpmHkMEmr5
         Mu3pxVpABHJsGBjn1dSfqofFNzCZwacOJjc7oDPjPjoKZvhnL6ONaINdnJG5KnZ6/HkI
         eyWLbr4tisCwkhPQujPVMnqyaD7r20xpeM3fL9Jfxwvbn62jjt4Pj9GTxCyVrz2pB7+j
         MMmLMOgGa/SMSz8aIXPZ+dcLMBiWBbTZM7/wcxkcnD/BLfCQVGAkjnbdCBNs0ttZle4G
         gnfQ==
X-Forwarded-Encrypted: i=1; AL+hErGRNMkcu/6gkendH+tuTJ3pwSn3fpsWI6DB0aGQXQdrclqzbpjMCEW+o5kMzF+HLX49Y3mRvsdR8bo5SXVb@vger.kernel.org
X-Gm-Message-State: APuU4Z+dhAxkTUjLk5zQ+JoLDXmj5TYLDEY9DB5xfJHfqK7WbIWEMAly
	Vo1R5r6UIcbb9PzZVLM+Yceq78jzRXiJ2J1SdCdDeaV/4C0qWUDpdBHPZ2wkpgn9GeB8WqbW6DG
	PhmzL
X-Gm-Gg: AZFdTZfmaECeJduy4mveFzjj+vhKdFLBJrSefM+Nzwer1/PYltmgmwRcYNTYhgJU/62
	hvFM51WfLvgtuuYGf0DCm44Jf50ruDr6mnhunwfJFSZFWzLwpLODKse7MyMELF/ifsPhGXlM1Jd
	F6UDjkwV0tH3QGA43B3KL1wftehUjcljgd0IntWD2XD+2dGExD8VSoq8944OnvKUVzUQN4TU3jk
	jqW9rgyAvvK4SdJ0IWm9eto1Hr2e0EgIZ6rNT7bWl5/KrGaQq1pHtO3H/+plIeu3GVFuQ5BPePS
	1MhlexOu7c3av5mmoN2nwXlSmWnu8ggz0zVXn2y76NFZEm+2H+hQq4PLtvYpaSpf+VnOyKKzoDW
	OUTRSYvsZu/TetW0IqcrVDSYoHPmiGJenABy4eW4cGDu5HoAqK6CYr3/3ZLhMDKlsjPJQyE0qhU
	YkoHqL5hju2XWwEGWaPAizeGOYbChP+mSYdviWZulnqgEwnz6EZYuiOKNcmqzbETuoKu6ksa/pP
	LoBaKxORXlwIsZzfd3i/ZIoRku+YH+SfTaRtZCODZ4/rL6vFUCCvGOL917BDqmx41p/gNOS6MXd
	NNJ+F/HaiwiKDn1js2J674VTtUUYXtL64U8pi69/Oaj4eAs3ZKXdLumnHEISTDA6hsrkri4LU12
	S7irte1YmZ1pgv7nqni5f0yseFlhj
X-Received: by 2002:a05:600c:c4a7:b0:4bc:8f7:5e4c with SMTP id 5b1f17b1804b1-4bc08f75f2bmr18192775e9.16.1796715300493;
        Mon, 07 Dec 2026 23:35:00 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:921e:cf14:d44a:cdf7? ([2a01:e0a:106d:1080:921e:cf14:d44a:cdf7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm40567875e9.1.2026.12.07.23.34.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:35:00 -0800 (PST)
Message-ID: <d3ac41f2-ff6d-4c37-9af7-72429a70182a@linaro.org>
Date: Tue, 8 Dec 2026 08:34:59 +0100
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
Subject: Re: [PATCH v2 00/10] drm/panel: novatek-nt36672e: Add SM8450 HDK
 display card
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
In-Reply-To: <20261126134508.320700-1-vz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 14:44, Vladimir Zapolskiy wrote:
> The series extends the NT36672E binding and driver to support the panel
> module, and adds a device tree overlay for the SM8450 HDK display card.
> 
> The display card for the Qualcomm SM8450 HDK board carries an LCD panel
> module based on the Novatek NT36672E display driver IC. Unlike the panel
> module, which is supported by the NT36672E panel driver on the QCM6490
> IDP board, the display card panel is connected over 3 MIPI C-PHY lanes,
> has a resolution of 1080x2400, and it runs at 144Hz with Display Stream
> Compression, therefore a new panel configuration sequence is needed.
> 
> The initialization sequence, the display timings and the DSC parameters
> of the display card panel are taken from the Qualcomm display device
> tree source for the panel:
> 
>    https://git.codelinaro.org/clo/la/platform/vendor/opensource/display-devicetree
>    tag DISPLAY.LA.6.0.r12-02500-WAIPIO.QSSI17.0
>    display/dsi-panel-nt36672e-fhd-plus-144hz-video-cphy.dtsi
> 
> The integrated touchscreen controller of the display card is not
> described, since there is no binding or driver support for it yet.
> 
> Changes from v1 to v2:
> - updated the dt example instead of adding reset-gpios documentation,
>    and the GPIO polarity is now corrected by added gpiolib-of quirk,
> - moved allOf to the end of the binding (Krzysztof),
> - reworded the C-PHY link description in the overlay commit (Konrad),
> - rebased on next-20261125, and collected the gained tags.
> 
> Link to v1:
> - https://lore.kernel.org/all/20261028095151.1682096-1-vz@kernel.org/
> 
> Vladimir Zapolskiy (10):
>    dt-bindings: display: panel: novatek,nt36672e: Describe the reset GPIO as active low
>    dt-bindings: display: panel: novatek,nt36672e: Add bias enable GPIO
>    drm/panel: novatek-nt36672e: Fix the reset GPIO polarity
>    drm/panel: novatek-nt36672e: Make the AVDD and AVEE supplies optional
>    drm/panel: novatek-nt36672e: Support the bias enable GPIO
>    drm/panel: novatek-nt36672e: Verify the number of D-PHY data lanes
>    drm/panel: novatek-nt36672e: Add support of the C-PHY panel module
>    arm64: dts: qcom: sm8450-hdk: Add display card overlay
>    arm64: dts: qcom: qcm6490-idp: Fix the panel reset GPIO polarity
>    arm64: dts: qcom: qcm6490-idp: Describe the panel bias enable GPIO
> 
>   .../display/panel/novatek,nt36672e.yaml       |  40 +-
>   arch/arm64/boot/dts/qcom/Makefile             |   4 +
>   arch/arm64/boot/dts/qcom/qcm6490-idp.dts      |  19 +-
>   .../dts/qcom/sm8450-hdk-display-card.dtso     | 144 +++++
>   drivers/gpio/gpiolib-of.c                     |   9 +
>   drivers/gpu/drm/panel/Kconfig                 |   8 +-
>   .../gpu/drm/panel/panel-novatek-nt36672e.c    | 604 +++++++++++++++++-
>   7 files changed, 772 insertions(+), 56 deletions(-)
>   create mode 100644 arch/arm64/boot/dts/qcom/sm8450-hdk-display-card.dtso
> 

I can pick patches 2,4,5,6,7 and leave patches 1&3 for the gpio tree and
the reste for Bjorn.

Neil
