Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980331;
	b=WN9W/fOAUsW1YXSBBs2dehz7GogJQbsGqjclJ5H0+TApZANvfW6QUeL7TAk76heBAFLx
	 JvokGlbI3mepmwMFRa6lfXUKcblM76zMebJ930OL0Fudp3sYs69LRpJB3R5ln5w3C29Ux
	 2LiSLavpwq1//nVCSidtKXQJa/9U1RIojyCyV3hYQKVYkKTB9/rKHFIhVhCNu+HiBua3S
	 /gH32jTsgVu6WwtuqUn6Aq6+Dn7iF+P3gXpx34SJpci5x76Q0QBrat0rXEElOOr90g+OG
	 4ytOqUQQpYZvpZ7giDTIwkJgr7XruYfcNJnn+WzMsrYg+B9msuXKPlJ7cBzwkwMFziQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=s0b5yAjKA8FURbX4CricGZau0Ci1Ym8TWlgisIycH/0=;
	b=zSxpn3h6Up3ZwKfZfBt+kZVFogXAlqjMN0iVqukZptX7jV5/1pHit0p+kRGymwbWXgBo
	 /xyQpyNRPwF4vkqZAuRQ8BhAPcRJ490OJTMEFpGw/G2Y3cbvWqFe/K6/ke/tNuN4Mq47R
	 iO61KRCTgnFbTG2HMXhKNocG7gH8nr3VbWmb5dovYyO+jiy410vUQQ+Y4n5cTAAaoY1gH
	 ZcNkEWzX5bSK7yG4UiXJSitSzcmIa15RGKiQqNXE++rt/1FtpzIkEXTUGXAL0up+T2RnA
	 hwbUKJ8siEmx/5CfUYpcpSN9BniwRejMhU0ZVWwhCpbmC5J7QuFxtLaqM3tnyAHOVRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mJ2lPLte;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE54F606A336
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 22:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE54F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mJ2lPLte
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso10152335e9.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 14:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797980329; x=1798585129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0b5yAjKA8FURbX4CricGZau0Ci1Ym8TWlgisIycH/0=;
        b=mJ2lPLte0z/exjbX7nwZXvTOcAHRjOGshRxvI2Vbnxm5rc2Es29guxS6xxDY4D0NnV
         l8d/5km25lKvFAzLgaXwp8OUXT/LJ2OqJoPLgP6l858ZsyOgy2yjnokmRDDaahvxPvMz
         mAurD4wTPTgXhcGttz6uH3CcnNnHIrdGOipmq9mG68OgqcIXO36PciL1SubTjTWJM1rH
         Pq6RxP7IlBLZi95pxvHQ73AzjG1rxqihw6kQ7ktcav/SuJk/8jmDD+rfxAK2F4yrfOk9
         3qmqH3Klpbqt01ZVI9apQtZdI2CqsS7mrDli7v/wcuJ031yF9qYpOMu/AAkHwCd0q9+N
         rvOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980329; x=1798585129;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s0b5yAjKA8FURbX4CricGZau0Ci1Ym8TWlgisIycH/0=;
        b=EGbwRMf9MrMpMx+iVw1CX9PLZ4iihHM2PyyVLfmMVMpuRasAzykF/PMDC+cY8j7krF
         Z2aptm81Wf3Zj4h4Vdw+t3hIR2ObgrxnkmfXON6JAaI4iaejZ10Q317lGzJfoJVjCxVg
         DQke2WJBjjQvObZMnsZ2ytTwwkHDQCirvKD72WMGWpHV825dHP1P+ROo6+C0q7kj7V7O
         rk3hyEcwcWoYz63vhjPsRcmfVRb/IO4ho2I3g3F0DV6n5AwsII7lwE+rpN3mn1e4aFCG
         sYaGij5BPDxkq1Ub8OOtdSgSKgFCw0nlg59z+vqo2/8baVHh2NDjERg/bmzKVeDqljQI
         mx8A==
X-Forwarded-Encrypted: i=1; AL+hErFvy1oxVV9C/vjCO0Kx4pz1udICpbsgy/UmI9/v67HjnmjXoBJQlkmYW/ZnTKIciLIGmg8jNIGktFMyW0GM@vger.kernel.org
X-Gm-Message-State: AB4q+uF8ZeZR5T3Y8HEVo3BT69m8ElHRWZVskttuYsDCLwpXaIkTrD2f
	mVqx/LnjvcMjek/mELqisgurmHvxa47FoixZfGUl+697YXD69HDSAJs58W3JiMiQ7Yo=
X-Gm-Gg: AZFdTZdQcnQ4gLF6d3GCta4jZnNjosUPOgDjf8Vn0I759DCxMRvRvqkDmAc3OhOuxKd
	ru9vaIc6IKfYQLhhSjSHxhnObyP9aNFLbQxlfuJ7KdgQmcP0o+bpjGcoevRI3dPlXtNdRlHuLKV
	KHdhwMFpEpO1DO/Q/C/p1Q6YJo5kPgSDYWOe8Sobslp3VeMX5iJysO1Fp00z+jX6UcU8OuPtqun
	x5ShucbOblJ+rTFfRNbkXhqr2UKAStdIPAo/1xIIKfVYVOunidOHSz15PvUod24HFVDNUBKwecR
	X+zwqK7DlAcl+s/SC3yVfW1gOlIi/kLuhUw3USDACLBsTJ9vUcdX6MNwv5fAhuqBbXiFIkObjnm
	q2pgBF6v1hHfK+jkNxllOYXss5SEzfipQdh3lFRJ+Fu/QUqDz0RSufFMxHILBEA/fH5hrXe25i8
	xppoi62o6zvMylYolw5Yc/94hGtFH+rvPp/ESs+Is4re6oIIc770tZQCIS/0c5sgmBpYEM+fC2n
	W/fBTOUV4hdKqtiGCVq7mfGVZxWFhvEWf15cdiAiXhNqWlzxMLOODtf7pahgdO+/ogjs3bGfd/X
	YIlzRKaROABEhOHSp3zZBxpJ5TY6DRKqQZ8JcLfXyeZbg2ZFfmR+MrSLiuplJsLUrMnRPgWDS8U
	qAiOAw+WB7pZZp3bpU9XSfbOC1z9u
X-Received: by 2002:a05:600c:1d20:b0:4bd:c375:cc13 with SMTP id 5b1f17b1804b1-4bdcf8b8af8mr63404565e9.27.1797980329096;
        Tue, 22 Dec 2026 14:58:49 -0800 (PST)
Received: from ?IPV6:2a01:e0e:1002:96a3:604:184d:309d:5b88? ([2a01:e0e:1002:96a3:604:184d:309d:5b88])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc8598d1fsm89543295e9.4.2026.12.22.14.58.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 14:58:48 -0800 (PST)
Message-ID: <0ddf3136-afc7-4b13-b021-ebf0b1e0f51e@linaro.org>
Date: Tue, 22 Dec 2026 23:58:46 +0100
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
Subject: Re: [PATCH] ASoC: dt-bindings: qcom,lpass-cpu: allow up to 4 iommu
 entries
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>,
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261218-topic-sm8650-lpass-bindings-iommu-fix-v1-1-06f9585b979f@linaro.org>
 <20261222-devout-mamba-from-lemuria-0d9da6@quoll>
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
In-Reply-To: <20261222-devout-mamba-from-lemuria-0d9da6@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/26 11:54, Krzysztof Kozlowski wrote:
> On Fri, Dec 18, 2026 at 11:06:24AM +0100, Neil Armstrong wrote:
>> The SM8650 LPASS HDMI DMA uses a separate IOMMU SID, allow
>> up to 4 entries to allow the HDMI SID to be declared.
>>
>> Fixes: 72a680046576 ("ASoC: dt-bindings: qcom,lpass-cpu: document the SM8650 LPASS")
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
>> ---
>>   Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
>> index f431173a0e88..eee805b96f12 100644
>> --- a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
>> +++ b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
>> @@ -57,7 +57,7 @@ properties:
>>   
>>     iommus:
>>       minItems: 2
>> -    maxItems: 3
>> +    maxItems: 4
> 
> You should rather list the items as the order of entries matter.

The items are currently not listed for any socs, and AFAIK the order doesn't matter.

Neil

> 
> 
> Best regards,
> Krzysztof

