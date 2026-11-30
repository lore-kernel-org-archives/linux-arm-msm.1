Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047336;
	b=gABPYEbmAOGC2tpnk3e1i+DjKLww7m5DmeWNriZKlK0qQACQKUabEHknmN/qSN+699Lx
	 wPbMithVZ6fLFTD17gs9IOi7CmruEpXlqg8x3P50G+LkbERPAgsz99FWTSguZpM+de1VJ
	 UKhDvwvMsJ3qN0h7cOMduxOiabemdJMB/F4/Rxi9T4eikLyIMNa4JZBiVyN1LAPfUwxGa
	 ve+JqkA16a2PvlUfWSoq5XY/ib3qccJaKycHEObk8OuGxkjzKOaoECgYkQLr7XlU586q0
	 OG2JLEkQi2+12kAPYW55aD2Qu6AUEawX9kflYUOJU3N79m6GVsu7ACvDvpvdQpu82ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ThXlqGrS5LW063f3NyLU3yWgt/NRyb6VpxZA2lOnl8E=;
	b=lO7TGHbVTmtn8v00vfPvds1XcuO0veX+wRujUOoCrgF1nFyF/pgkNnpLP8oriRvK7CBV
	 beeAcKDqQdiybBGClGb5fT1i+5jPKKi/1Um4A7VC+mQ6sCKEcs2xRZz4/vnBg2nt4Kgzq
	 ve4NireQE8xxeZoRlozaDzzxWHz+mIqYeTIps5BCGjWzCFUTDulU9eNRF1lpBHqhzH5Fp
	 t3aCKMq7MMYndGOH4bShhwF35ld7svgTRCHP4+rycfCZWfBq321YOiugD13/VCg7OSuEV
	 JDFQ8EvBhmAhlSdA+lJKEcQnOKGoQT3WTiEbJwbRvRzQDtyAibdzFusJKab+6TABo+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="FRFw/ZoM";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F2B606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 14:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30F2B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FRFw/ZoM
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso105318295e9.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796047334; x=1796652134; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ThXlqGrS5LW063f3NyLU3yWgt/NRyb6VpxZA2lOnl8E=;
        b=FRFw/ZoMn4wj4kyI7lNV7H1tAIkSFW1UnloZNqqI8qD0I9qB1wgnXi447xXER+Iquh
         DfAixxTxdVLyHl++52bIIUFmrzUUxHSd45aWeR+2qf2INHoR3zoAwFUkEGEXtHxj6vwV
         KHsrfWRymYxa35yHeqds5UIUq3vYwN1tTBioBOJAak3qHqSoNavQ8OD/C3KMX6o/7slI
         IihF42xUN13rGONRzgrSB55+SBXVRqn5w7/6ngAZk4byPzqFr7G52Ad2Vz3vKnDSK7nq
         MkVLNbTP0nWKCMWEIM7luROLYzTrHLZiRzG9qYiKAZr/d1VuxiAv2Xc9cfMUyXwfcQ5O
         Y6tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047334; x=1796652134;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ThXlqGrS5LW063f3NyLU3yWgt/NRyb6VpxZA2lOnl8E=;
        b=X7QESwGzS02tuZV/0TUbAqOHnv1F+UAu9qQaPnsfDkiama6vKClKurOQ2vKS6j9P20
         0dOgp5biB839aUYB3Zz/PQglqQhnnhSOlITrz8iQPSfBj4MpK4VtOD2s/e+GygyEz5wD
         oldX6VoS1lcRBRazpPfzWB78AoLn26kcXl71FzE5m9xdEVkxlVjvteI9OgMAWH5Eq5Tw
         P4F0aotKTsK3NwiHIIM5WmMjxPKTIpFrBFWJikyavxAcnKHCv8IViz3po7+nvJT54sI9
         uEmu4oox72YO/zCbeEDAUm5GQ3GjDGqbnc7rA1WznPkcgz4Kw8UxkEoD3asPY8k0/aJY
         fVSw==
X-Gm-Message-State: APuU4Z+bPV47L6XXVbvD3YU4cOHfFq7XBXit2hweZifytgDjW4/ScXQ3
	Ul6AvaBKvxTb1cISOy4BtlqjMYiIHtAbYZ9rYZw7i8LjS1hUXtdAJo/LF97h5EHHHUo=
X-Gm-Gg: AZFdTZfvaU4hD0jdXLb594HBXDSXWmVXbXDZhHOZ10dZNr/8VsI9O3ipkwcZhdk8lqP
	7GO01Urn6B1jI2dCQqaH7mIq5q4RQuKZHyHcqUmi3XAw2rkVyC0in/b/WH5NvzuNg80gpsNoDCj
	KcoOEUVaUci5/M0/S7mYG9I+BF3uXV6yLhL5lCjuxAT07kDYGw4z9OePz4tfJVyO9q6wBNwTU2m
	tkrj3TbdjouaQrJpQkVlG34MhBuZA6MGWnEfC8i0qn86ukF8rfEE4d20RImVb8oYCCQM+kBLPmF
	nSxAvVFBBKjsB8qaVI9JI9RY8Cr0UbF2tH30IaA8gqAlyPnLsMlXnemH1EaXfVR+CUVwe89Ccgh
	Zo4Vfs3YhOlW4LM7Gue15p7/XdJNUn+A9RYkrl7399uVwAm8BZyKUt9l+2UAu38LEaCOuK5ZltV
	MsaD0gO1NnALxi0eKS6iJ51vnBvsS6dmqWjI9QT0cu9QyfQJOddrGvGurCK/kGSF5IyKj/ZQCjz
	6vBFk9tBx7RMwkbHyZNhQDQKsXCmIcigLFC/8sh3WOwPDlJILC+XrOlfReEfhHCay7qKcVPVsQX
	gvTryruuh6GKA74oaQQNKu7S+tokOUdpy5iXgk0BxGofm/rPniJkulney2oSQebXVKFl1OFJUjz
	VP76WYgTaX+XjHXC4iH7obYIDtbiJYw==
X-Received: by 2002:a05:600c:3b83:b0:4b7:6b96:e431 with SMTP id 5b1f17b1804b1-4bb88822242mr770078515e9.28.1796047332712;
        Mon, 30 Nov 2026 06:02:12 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:948b:c4c5:28da:e887? ([2a01:e0a:106d:1080:948b:c4c5:28da:e887])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm974873225e9.3.2026.11.30.06.02.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 06:02:12 -0800 (PST)
Message-ID: <33024059-b814-4dfc-a78c-30f3311ee007@linaro.org>
Date: Mon, 30 Nov 2026 15:02:11 +0100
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
Subject: Re: [PATCH v2 3/4] usb: typec: qcom-pmic-typec: switch to SNK_ONLY
 before DISABLE when disabling port
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Guenter Roeck <linux@roeck-us.net>,
 Casey Connolly <casey.connolly@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
References: <20261125-topic-tcpm-qcom-fixes-v2-0-6fede9a69f6f@linaro.org>
 <20261125-topic-tcpm-qcom-fixes-v2-3-6fede9a69f6f@linaro.org>
 <a2cc4fe3-ae83-4f77-8f28-e38a4ec66417@linaro.org>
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
In-Reply-To: <a2cc4fe3-ae83-4f77-8f28-e38a4ec66417@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/30/26 13:57, Bryan O'Donoghue wrote:
> On 25/11/2026 11:04, Neil Armstrong wrote:
>> Disabling it straight from DRP mode can trigger an over-voltage fault on
>> the VBUS boost, so switch it first to sink only mode for 2ms, then present
>> neither Rp nor Rd, so a connected partner detects a detach in a safe way.
>>
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
>> ---
>>   drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 10 ++++++++++
>>   1 file changed, 10 insertions(+)
>>
>> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>> index 710acdb9689b..f125ac722e8b 100644
>> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>> @@ -705,6 +705,16 @@ static void qcom_pmic_typec_port_disable(struct pmic_typec *tcpm)
>>   {
>>       struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
>> +    /*
>> +     * Disabling the Type-C block straight from DRP mode can trigger
>> +     * a VBUS boost over-voltage fault, so go through sink only mode first.
>> +     */
>> +    regmap_write(pmic_typec_port->regmap,
>> +             pmic_typec_port->base + TYPEC_MODE_CFG_REG,
>> +             EN_SNK_ONLY);
>> +
>> +    usleep_range(2000, 3000);
>> +
>>       /* Present neither Rp nor Rd, so a connected partner detects a detach */
>>       regmap_write(pmic_typec_port->regmap,
>>                pmic_typec_port->base + TYPEC_MODE_CFG_REG,
>>
> 
> Needs a Fixes:
> 
> Then add
> 
> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

In fact it enhances the previous patch, so I'll squash it.

Thanks,
Neil
