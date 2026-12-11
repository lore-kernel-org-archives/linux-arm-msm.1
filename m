Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983615;
	b=k3KT0XXlk9KgmNg9JaN5mVXJ1yIBR/roC/gU0e/JHckUblKz10BITfqeHS/GUfxWI/Nn
	 1qJa+JNeRIsP+xJmb6rh9w0LAKPfjiefnJYlPZ/PnM9xRiEX35rsubI4bHJUauoXm8nuj
	 4MXrnjSNt8HwJQmQWgRSGjadOlBS216dhXFTpHoMEjt9HzK1wm7X0MY3appc97P60t0Qf
	 1bis6+8otbZGq/WS/REcF6hVr6BuQMwpusT3Iybsld+CBQRh8k90/WdRy5yFDKQzr7LmE
	 tVDUqRFzmr+KCAeFUs0Lz3b7/uymNW+8zNCam/NnyLohaRzhEYblp0BPU2jXsOO+yFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DjiI+oe7GhpppbePQniU0noj9VWjfNbBW8lQWXFVPSw=;
	b=wDR5Vo+xyY0yzCFgLMpVCP8v0oA1BNFM/osbvza+e9MieyeQ8HfTqSjZmP/GafDh442p
	 kH5jXV2Jqyn8xdchJMwRo4P1VAHFM1ywEs/kP5IfRIlau6Oft5ZhMHJO/s4vjI0pS5wnu
	 LbdlgWS2MHh+jpeMXWPpjWLrcRia4VoMGhqPl/AzTg/9DUIDabs//wAaGs4ODulLIXB6c
	 YD/IKN74PdEAz0g7rvb4TmfA0PUA/tE+juUPSJxnel1DN2MDNgvR9ZUmZ8YxqhxywWPD+
	 T3iqFNrpKRUIvS7VinWX+mNUvGS7OQtbnof7OjpnNR5IwjmsnxxCsUajKlh4UhuY5fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o+tgcZUQ;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B90606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B90606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o+tgcZUQ
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c52640e8b95so170180166b.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:06:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796983613; x=1797588413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DjiI+oe7GhpppbePQniU0noj9VWjfNbBW8lQWXFVPSw=;
        b=o+tgcZUQUtVYSMF9ru2zBfQvs/d0bhSzEwzg6E/nZTZNDWQNOLijbvmiTqQ/9RYbpt
         xAabI/u4YJplGT9jUBXImZoaMhyoxu05ULsTN2pXa8jhK9UtZ9A/Zl4ehhc93Vc8PGXx
         EKbEYsESDkTGsnBvCzy/MEHdXlF/CJwflbz7txoqf+6XwN2Zg2GDNz0nc9EnYI4yvY7J
         bu/72f297HHydkl741RDDbh6T7Wl7IVzMQgJE7CmbULQB889LSbzIMZRTDZ/Ac2NWH/8
         y5CO+Z8ed0q2S9hb+MNlLQOnDk6B9WF44991IsTuv/hz+Auhs7I/WOctJAtMr2QXfHEg
         pIUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983613; x=1797588413;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DjiI+oe7GhpppbePQniU0noj9VWjfNbBW8lQWXFVPSw=;
        b=uLCZeZjZrRyKN4tocJV8lDZpCen6uhbCTwTd9u/s0eXQPP5kuao2QgxxoIwiEXfV8h
         GGB1rta4ORsc6ybZNUxwL2QPbpqyZ4HG3/+TOtrF6/cBG5yciZ+MrsdCI0p5KTudXvdj
         qvmrDulDZ07JF7SXU7QTz9uHFKvcHvvIZGPt/anLXkQY7Bb4qkan0316pU1aWlmXkTW6
         QJS2gsHlsJOK9GsWzwqgeAJ0aw6JQtJ73/PXZJGIkSnyuwcByk6EShVujE5rxBE2RYGz
         7DmtF4l2HFLeQYpu41tGPWaNo9hvCASnQdJSIlJGWw5VBQDDMB9mQbUiRpZxYidbzmve
         odGA==
X-Gm-Message-State: AB4q+uEg4wZ1Sy+XL7w8pf2IVYA6vBiKoztWacAAm+CDuxi+u1MHC9EJ
	gPVoGq383c9w3tKlk548lafvmotIUSf66TKMtLU+pcGnLMkwR0l8maQYJRqgYYwVIg8=
X-Gm-Gg: AZFdTZeSt5JTsS9i1Vli0SFgtkNzBYS/cgDpEVGNCF57EHY/AJ8g2t0eWkYO93zsJIQ
	Ock+6jsfaxJp5TBxzL3OrNlJeIp57kObuksMuD9N/ELf2ZsksDSjqTn3ILx26xZu/AQhYPyTsGn
	BetmbsKqclQipJhqj80+Gxj3xSDUNRj1Qcp2p7JgMNFv8BS7PmpqZN6g5anHRFJFjyQyVQ1LkQJ
	alhJptjTy0i+/nJqtE8H63bqw1cVTP5GUuJwE7jFYEMcKlBpO6mIHqNZVjldrG/lChNq8+EoAzc
	GR2br6+gDkhIihBqRDx1+W8BTXOpZQPXZG/0ZP16MNvspCxlGNk+LuqYHfshKiqmlQtOP9i3W1r
	qxwl4ONFitS6ldpYB46e2Grf+QVkQTuUAx4LHFu22Et2m6ZmmBhOgMsQZxeSz2T9lFXOfxL3jkB
	jr1/cLRJieL1GibI2FaGfexC5trL19/4RWvVcb5v2rzoYXEibI77tm1g4u9sRFqZ0F08I7n2Cql
	5e3dzBnfWty+1yGz1BduExFSZM3IDVJrbwQKFOA4hwNPY9dV+oQpd4jbf5z+nKHkvFTkiXTOVyV
	DffbRE7LKmVTDCL/Tpgp6HlIKkCnjYji1h2Lp4mjRTIpO28EWC6I5BuUDKYqVP2IBwOolJARWKE
	mkvbm5Zu4kytuQaDq5wPhGPoDtA8u
X-Received: by 2002:a17:906:9f8d:b0:c51:24a7:deb7 with SMTP id a640c23a62f3a-c55d0cd2f34mr155783366b.3.1796983612567;
        Fri, 11 Dec 2026 02:06:52 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1642:30f4:8fc:e2d2? ([2a01:e0a:106d:1080:1642:30f4:8fc:e2d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e7bsm4541670f8f.10.2026.12.11.02.06.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:06:52 -0800 (PST)
Message-ID: <c140dfbb-7cc3-43ea-aa87-c79ed824aa18@linaro.org>
Date: Fri, 11 Dec 2026 11:06:48 +0100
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
Subject: Re: [PATCH 1/3] arm64: dts: qcom: pm8550b: add USB VBUS regulator and
 Type-C nodes
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
 <20261125-topic-sm8650-deckard-tcpm-v1-1-4af33e89ea9e@linaro.org>
 <dd9a14ab-3811-4fc3-966c-710eddaf9cec@oss.qualcomm.com>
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
In-Reply-To: <dd9a14ab-3811-4fc3-966c-710eddaf9cec@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:58, Konrad Dybcio wrote:
> On 11/25/26 12:54 PM, Neil Armstrong wrote:
>> Describe the PM8550B OTG VBUS boost and the Type-C port controller with
>> its PD PHY, both disabled by default.
>>
>> They are only usable when the PMIC Type-C block is not already driven by
>> the ADSP firmware through pmic-glink, typically when Linux runs at EL2.
>>
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
>> ---
>>   arch/arm64/boot/dts/qcom/pm8550b.dtsi | 47 +++++++++++++++++++++++++++++++++++
>>   1 file changed, 47 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/pm8550b.dtsi b/arch/arm64/boot/dts/qcom/pm8550b.dtsi
>> index 74d23b8970f4..feb2395e920a 100644
>> --- a/arch/arm64/boot/dts/qcom/pm8550b.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/pm8550b.dtsi
>> @@ -45,6 +45,53 @@ pm8550b_temp_alarm: temp-alarm@a00 {
>>   			#thermal-sensor-cells = <0>;
>>   		};
>>   
>> +		pm8550b_vbus: usb-vbus-regulator@2700 {
>> +			compatible = "qcom,pm8550b-vbus-reg";
>> +			reg = <0x2700>;
>> +			regulator-min-microamp = <1000000>;
>> +			regulator-max-microamp = <3000000>;
>> +			status = "disabled";
> 
> I think
> 
> /* Owned by ADSP firmware */
> status = "reserved";
> 
> fits both better

You're right, I'll switch to that.

Thanks,
Neil

> 
> Konrad

