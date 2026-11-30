Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047365;
	b=C7Id0t+v5OFDZ4g2PROCFGqH7NtpUwEaYwkHt3P2VB+ngB0mRrubpYpABZnL35zMqYYX
	 EnmTgyAt+yxe9IVPyL5M9bKsyX2kly1GFmknE+vvRc+6mSJWl/0B+4LNELYjeAR6/xWs1
	 7GrxMGQ4mA9WP9cpUkohL5dPSa1E88zyNebl/OjWNuFI4CgnKGxuO0kDBRw63tAPBVxRb
	 Gzx9MTE+XM+4IQUKLpAYaLaN4yb5Gwb0YPkK4jXggNWIx91OCKOlAXyZ/S+Y2APT0E/Bk
	 xCIyuiViyLGfDbwgUdL/4qnph3XfcLz8oa3aDExA1koXzKnSX/OMf1dYmrLUSrikREQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=L1PZOEBPb9BfxL8KeD8iIhEddFoLVoUX/SX3mpGAGqU=;
	b=Q0MEMNy/seop3327XJ4a8nkFnqUBrGeONgbEBGtySnQ4W3i+pR/8eUfsrTX/lJ4m++DO
	 l8cbg66Sn7k1e7qIHZBy6g2MRa6ZtVrDbybdxfpe5sinN1r2KoDg6ZbMF4wMECWUEJ3f2
	 QVe+bnwUAwfwMweSQiP7emIdreTiiAFHumVlJRLPvZL69zrjQm7g/LcZorekJR9DR8egL
	 +cwxkUFMfOtI07e+B0f/dmi62iCxwdocZRBQCDGwWW3soZYTOn+4KVMXqvLUIneuQ5cuK
	 P/N4x6b9pfayx4lxLbhJKAWsFVHz27Qg/vDVBArNHzT2Qw8jcRMV7V308qAWGdvCLHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zrSnwC92;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD22606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 14:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDD22606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zrSnwC92
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c148d4dbfbso8715035e87.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:02:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796047363; x=1796652163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L1PZOEBPb9BfxL8KeD8iIhEddFoLVoUX/SX3mpGAGqU=;
        b=zrSnwC92V5GfVTN3cvqX4o/6O8gJVD6z+OTomxFNIyjC+v8JqZQHKD3jHb6nX4bdTT
         /vO9cW/X90khnS1Y6Q9Ri7aS8gtrA5lnllbsIo6olHE60/3pIVL6WrTwJWDmV/xeL98j
         FoVZzyKWeGTcYuGHMF2YriniKTLyFjUxjkYznggl8lcZKm/+g1eqOGewkPlZ8tbnvvld
         /MpkY4PEIPeOKjk1Vxc6MXXEiNvrCcwIkUZisjsRFC7myj75U4uturrCgC822L7FgncF
         4mwPI0YVB1leY/QigdHLcZD4YTl4jB3hnrBjeZimGq7yIKzXCBx9VtY9p/0waW0EZ3Ez
         9fIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047363; x=1796652163;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L1PZOEBPb9BfxL8KeD8iIhEddFoLVoUX/SX3mpGAGqU=;
        b=xV9StxQtIn6TKN2G3ogeWyjAHDaeBRfMozd9bYIckm8ywfDodeZppDqYVdFLr/xjKh
         xpB9bnLhjRl81xyWEi9zbq/AbKIHsHRdPW5GDZ1AZhIaxz2+M+MLuI/F3DdJaeMVv97a
         XoRBuu8XIa44ACGNURUJ7orlYcTucfhsHXyY7ekGCA04k8mUJZR+jO1+6bTETZXXX0r3
         euQv79l/eAi/F4Jlr69i8lGX56rLmvgt5bbU8rGQLsLoLK6W46rBzWiWxn6BHnUJwmDF
         E9ed4sXgQeT5smKJQ9TMEkaMUi/7LQNZkDy4rQv/O6kL//V/tLmFn9GfTEHFwcORJ9m+
         fHig==
X-Gm-Message-State: APuU4Z8dXbPqhTQGla1Ko5yVBtkfzMHIrJ32To5QnE0yHmU1soCHwe1S
	LKRNH4vTqTpD/dvPS4q4sis2Ulsry9TAioWlgMtuHZlPJFTXa18NLf/0rxn7XYaITUI=
X-Gm-Gg: AZFdTZf4r+T+ND8kmVg0dE4lmJMa/Pj5E1cIAv0fYGWK8sfpRKXGza7wiqwSYCdd30G
	q/d0Y43JISyCJKMjlGATwJvR6ghERMvrJy2F5qKY7AoaKgz4P3/ndTFZgkAfeP3vZCgMEnldPnE
	JlbW6MDHjQg5PreS+xCNZugP8cTsVypNKNFtktm4H9a1I4utO6JmzTkBGI8qWx4ibxlK0j7tSLZ
	i8K25z27654AM5AC0P9uPM8NfakSQI0halRd5cnB3uuqltd5hvyo1U2qGuEUlvycW8m6FTZ3tYq
	Lf3RZ7+kAydye+DTGMk4pT5H6IrtGUbKVnjvB8xqCTJs8Fgb9R6JzzJDx7aPLNjIMkJYDFcr0Qc
	efC06zH9Eqc0Vb8abQf+ojbl2eLc8uB3hQIX4KzRsxkKpEfG/W31ewbBY0Uf+86NGsRKBISqsdw
	R5bcNo+/X2H750920nAeipl4TZ1dlt4VgzVjOfZvQHNd4UzjD28oNZ2+qmN9bbvEaMBOLn2g7RS
	Z/LAz0OiGHe3/Hd/WeO6y5FNLzPr7Hi/m8SmXPygyOv/51mcUGBfeembkPagB8KIyOevg+wBdgh
	FpkdJySZCH6WNlzMBYgITkJEOOgc1Jm3Mc/6yL/h9vSYU6kvgE27Ca7ZlsUA41LCXQvUapiWlOz
	J1buQRuac
X-Received: by 2002:a05:6512:8051:b0:5c1:4839:7748 with SMTP id 2adb3069b0e04-5c1bc814256mr8970283e87.47.1796047351913;
        Mon, 30 Nov 2026 06:02:31 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:948b:c4c5:28da:e887? ([2a01:e0a:106d:1080:948b:c4c5:28da:e887])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b1ed8b6a05sm41221318f8f.43.2026.11.30.06.02.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 06:02:31 -0800 (PST)
Message-ID: <c142cf78-9fd0-4d77-a598-18bdc106e8eb@linaro.org>
Date: Mon, 30 Nov 2026 15:02:30 +0100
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
Subject: Re: [PATCH v2 4/4] usb: typec: qcom-pmic-typec: detach the port on
 probe
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Guenter Roeck <linux@roeck-us.net>,
 Casey Connolly <casey.connolly@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
References: <20261125-topic-tcpm-qcom-fixes-v2-0-6fede9a69f6f@linaro.org>
 <20261125-topic-tcpm-qcom-fixes-v2-4-6fede9a69f6f@linaro.org>
 <036dc7f1-51e6-44b9-996a-f458a1279723@linaro.org>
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
In-Reply-To: <036dc7f1-51e6-44b9-996a-f458a1279723@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/30/26 13:57, Bryan O'Donoghue wrote:
> On 25/11/2026 11:04, Neil Armstrong wrote:
>> The Type-C block may have been left attached by the bootloader, force a
>> detach longer than tPDDebounce so the partner and TCPM start from a known
>> state.
>>
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
>> ---
>>   drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 11 +++++++++++
>>   1 file changed, 11 insertions(+)
>>
>> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>> index f125ac722e8b..a33903fedfb7 100644
>> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>> @@ -803,6 +803,17 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
>>       tcpm->port_stop = qcom_pmic_typec_port_stop;
>>       tcpm->port_disable = qcom_pmic_typec_port_disable;
>> +    /*
>> +     * The Type-C block may have been left attached by the bootloader,
>> +     * force a detach longer than tPDDebounce so the partner and TCPM
>> +     * start from a known state.
>> +     */
>> +    regmap_write(pmic_typec_port->regmap,
>> +             pmic_typec_port->base + TYPEC_MODE_CFG_REG,
>> +             TYPEC_DISABLE_CMD);
>> +
>> +    msleep(200);
>> +
>>       return 0;
>>   }
>>
> 
> +Fixes:
> 
> Then
> 
> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

Ack,

Thanks,
Neil
