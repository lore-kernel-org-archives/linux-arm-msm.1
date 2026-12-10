Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918236;
	b=jez6TdhFCp5u6meDQLdSFhWHi4B3XN4PvrKxf6y0EsSprgBXyVQn3sStSXjV6iPVvx10
	 nnYFcaCLRASVEaHc8FhgmiSrkchToVNX1hvbiFIVdddkbB+537m0dU7ey+HRJCifJHmnY
	 O/6a8Skt9tqISoOhuGLVujlGbGNRJ9bunfYxjC28/L46c0DkegAR6pflaCvgM5J/gUuA1
	 eFOPILLJs/n8DGQTxTp6YJ5Fym3KWcsFeZ23xFL+my0ZaodCXa+mqzQGGm/FEONL67GjU
	 jA6gmt5Xkj2Pp0cSgCD6MIvvITLFpXeh9s50h+APpWg6qxD8HWw5Gnf4Jl7ukmwnRQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JkPGnkKNbj8lwvTbzFvfCppkeCLTIUu3Jrjz0aX4O+4=;
	b=CJ1IUPFHJIWsM4DWQQL5H4zplExaLVCJWmWwIe+LoslNJPcl/q2WCz7rwClSVWd5B+fa
	 Ee6NofIxMjCZ64BJwwe9awqLVH/ypLHcGBV4+Mz28QLmMiQafHDbhLkxLhkMjlNCYoG9a
	 NW1QComOXULHskHq6PFnV606ryiQ1cM/LZo8UwIQWWhjPKT3ECwOFrq5X+2+2Hdu4cyHU
	 K8cGMbhlDBQp/tWMPVO1RzWG4DVneWde9RfVIR8I0vO6+LroMGjQhIkiL8tAs671LyXmL
	 +YeCHJXlEKt7DFeIspFJcMMC5clIaCyaCXDsNSuU8qJMNu6r2QgOrkC/Y7Jo3CO7jBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EEXapJDK;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BFA606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BFA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EEXapJDK
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so601982f8f.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796918234; x=1797523034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JkPGnkKNbj8lwvTbzFvfCppkeCLTIUu3Jrjz0aX4O+4=;
        b=EEXapJDKyUS+zltN1yE1NoCuOt+s+G2iJ8ZGDsxE+R2e0341R5qeSeo0kRGAtfkEtp
         zMHNXghA0hzvuzuqV6aEr9OWRxYKZFWqy0J1HoTRT64LejcMzGb3gLxMp2aMi48TqBW6
         EeBEOkkcpFbZkvJw7wbV+VFewgGnsrPMCKroiZ6oW3k9k2UGdb8Kgu1GpwtazAkdP74O
         UeJB4X+9S2DyQ1culpOesO8wK7ZXmpE5Ye07tzhDHWRL58atodBqG6e8AyUHhOl0Wz9w
         6DMpe71LOeLDBs+7n5CLkMLwPQkIlxKMnH32kov6bvxO8LSnLSP5P/hSMDQUbitDT1+/
         xnXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918234; x=1797523034;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JkPGnkKNbj8lwvTbzFvfCppkeCLTIUu3Jrjz0aX4O+4=;
        b=LyvloOIt56qudBZT5AJsLIaAlP0MFP2DNSbtvpyL73xKQfDRsgtQSBESG94kKPkFa6
         O+GIYInm9etf1pbNIuSCibNpha8Lxp6mSU7Gkclq5UykhO2LjRjdySxQpTiTyd/JByII
         4xw0YuZ4l5SOKTRHr9HWrsUlFZsHrkNTv/sQDzVoKBAFjlr0OosngacnbT5E4ncUmXNH
         5XHSjFXeusGLx8w6ylfoNvT0K973lonSdEfydp8BeeD5UCRnRh8vgB3HQEEC07sj46hz
         Fpf/uAejSqSQrKEsAun+aneWJ7y7a6RhkvZnABfbHdMhLx6uQIc1lIxu9126tQlPcKX1
         WruQ==
X-Gm-Message-State: AB4q+uG8nEV8AM3tge40+ZGpXQ6f7nK+exLeQOO+SuFqJZEBsNscj+d3
	UhORId554jg9ea2mtP63dGYwUQFEEvWv2EiqIhq7PFu568ZudXUwBqmlQnjS0AcRN6M=
X-Gm-Gg: AZFdTZdL1pOR1MvvSKYE50FiYZDcJnOq3EydLc8WsURAY+zd9uHAYC3OK//5zhSIlTF
	bDXU9CjWnxxxrL2p2yFNr2DySc1LwpViwslcEFtBt9xEigaDCZdFSS/2Cesv3ePDmOhYCKNbTfh
	st/e9ZDsnBhO4sVq7RohixwYQkJ1uF/gYM8LAzosN52rKCAPcZwJsRRG+IQszzslnedZE+LNfD4
	MFFdvTm16WkXrgMEv0LEbGPaRVgY4jDxjWhIkC+NkTmegRzDPviS5OwiAnT1xKbnjt2+h4WxJrz
	6UNsvfOS2sHpkXHmeK9uQYJSCUTwA7B2OmhXWkuS+FKgqsHzZjYuhnbUxvuemZG5vqk15hEX9zS
	aGhbIO4QgfJe3koRxsxvFKidjToKes1usd6PmiCKVPASdjv33SBt5mNgWM7jSEI3kCwN9e8sD3e
	SY6XSnAfyVmXR5UHHxA8PkimkAYhpv2bC3jQGVKddG22oEgoD8rVawPtuIttrEsXjlEjejZKLNH
	MDq2j/wZKXd3lFKGY76LaQ/lhY3gTH1DH7qVtKXqEiKREtSi7xwT0bw0ChX0HWy7vK0U+o1R3Yn
	XmZllNM/DA/Q9XK3600G7OAvU0vHnia4F/Wptf+226uwVBbfhHfyhvnAu42YjI76KK7L6pdsJwZ
	focskUE+g
X-Received: by 2002:a05:6000:40c8:b0:498:1a65:50ce with SMTP id ffacd0b85a97d-4e0466ffd73mr11896460f8f.22.1796918234342;
        Thu, 10 Dec 2026 07:57:14 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:89c4:c895:3c9d:1268? ([2a01:e0a:106d:1080:89c4:c895:3c9d:1268])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671642sm13216490f8f.26.2026.12.10.07.57.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:57:13 -0800 (PST)
Message-ID: <992b2937-3f50-44aa-b2af-0948c0d091e1@linaro.org>
Date: Thu, 10 Dec 2026 16:57:12 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sm8650-valve-deckard: Add the
 MAX34417 nodes
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
 <20261210-topic-sm8650-deckard-iio-max34417-v1-1-602e53b62f57@linaro.org>
 <9b172276-d2a6-45a8-b187-95fc7ef2d6f5@oss.qualcomm.com>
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
In-Reply-To: <9b172276-d2a6-45a8-b187-95fc7ef2d6f5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 16:56, Konrad Dybcio wrote:
> On 12/10/26 3:56 PM, Neil Armstrong wrote:
>> Add the 3 MAX34417 Power Accumulator used to monitor the major
>> power lanes of the Deckard headset.
> 
> Are they present on all hw revisions? Usually vendors shed them
> in MP

Yes in all revisions

> 
> [...]
> 
>> +	sensor@10 {
>> +		compatible = "adi,max34417";
>> +		reg = <0x10>;
>> +
>> +		#address-cells = <1>;
>> +		#size-cells = <0>;
>> +
>> +		vdd-supply = <&vreg_l2b_3p0>;
>> +		vio-supply = <&vreg_l15b_1p8>;
> 
> nit: please put the cells propertes after the supplies
> 
> and please order the sensor nodes by i2c address (so above the
> eeprom) lgtm otherwise

Ack

Thanks,
Neil

> 
> Konrad

