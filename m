Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591562;
	b=Xxd7rZnIEeEFNPECkWWkQYWIk58UbkWgR5o8evpv1Kj2dbzqVySyupRsqc7qBGzTT/vD
	 6IdxjoXJfL91GgJp1QOcAZNH9BFXevwYrBcyQ3ZeEPLTAIN23wItjlUPTDJzH9qxjFBrS
	 pe4GPiWn2KluSaJOybVQ5+UijRr7tI/BeUlN5Ic5xlFIL4JentTgEF1JF9rAPkBIl+McA
	 eWSJ2yCcCChsceIFwMfWShmJgLDwleVqx3Wp75BNCI8cmULn1cPnsdXb+3CwbaHE6Xf3k
	 Nr287BK+D9jDVgWZBOxLjd86EbPPYRsZlrLqzrX9myROLXBeDZ+eMItFmKN49d3Oe9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2c7O5Oc/BAiM14ga2+nauVrWoJf/eUmYA9oAwXaMnXA=;
	b=VDbVzcgRSUNW0atMYQdpDSZwWJnc0HgTBY2CncFYZrLysEiiMDebUg8SRZuiKLiHBKTq
	 2FkRjLr32q7XlTXvHPNRdScDmfO95SoKicTrkiYt1PBuaM7jIxxjmNz3M84rHfdyQMBUQ
	 DrGwVdXT85Mn/mDnDk4alwGKwjwuRLmsnw8iNZTL5PG/PoGO4mZTTZdLO7RXbL+HDAGck
	 E9a+kV3zAuWl8IRsXWmjr67fnq62TTH4mkSa81FGoV3EDtDRnUp8p4uMDTcDlYDmz31ep
	 B5RCbuuFhkEj12vzQlbHVf5efz3dkxaCcQCA0ppJ9m+RyOyy18Kwmbi6IHX8mRoG7yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jKgJ8yFI;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D06A3606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D06A3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jKgJ8yFI
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so16973225e9.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797591560; x=1798196360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2c7O5Oc/BAiM14ga2+nauVrWoJf/eUmYA9oAwXaMnXA=;
        b=jKgJ8yFIOWIE1pc3vWBRvvNAm6sPKf8qQRCGfymY6XwQYilh7hex5Jhd1Gt3ScXvt5
         ggA6imB3lIlwZ6YigULpFLAl1/RT2SIYzmsZN9yHQ6G7EoKh/S7Tb7hgCVhjG+UiIqdw
         JdHiA6eLitHIPLds/gOSQn63aZ2W4UT72u1iJSur6xUMoC60Nx4B4vF2F3Jk6KoDt62U
         ELdAKi/2XvJXZovaoc+tnVDolJuWYxOBmvXEkK9JYZCjCy4SSFc4bRS/oKo7e1Xt8i1O
         snBL24SyHAhCwucg/h3GLXMecv6XP/TiWVuDGKWk0wa13z3XZgnU21FQUqO/plm0FNa5
         eRgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591560; x=1798196360;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2c7O5Oc/BAiM14ga2+nauVrWoJf/eUmYA9oAwXaMnXA=;
        b=PyoIzpwx0P7JnWd6B+zqUVUmc8ssNVH4zO9DACs6RFIgnS1xQOTwPgEBJtX7mOFZIa
         ate0NNzuabmjvj67XtdWRKzTZSMdSWxcGjm7wMddsrv53Bbn4lPUlc+VyD8wYJZQAI3m
         6eT88jJDrMIp2UWKIJUlMpxVVOPV+H+mV8P3BJMx+aklk5eIR3AoJopOUpZAQ3dhiv8/
         Wx9e9n8gVKVuuDBbBwDlMODv/tPfleqkDX3C+zaJMK1khHX1EXHpwafdUry/9Y1EDdZ5
         RuPUApU46YlcGgF/cK+zntbwFMQ04A8AYzuE7FS4o7hn6p3BdRgBM0GjTMYr6SNNq5bW
         8OKA==
X-Forwarded-Encrypted: i=1; AL+hErG/47mldbRcGknchih/qyl+YhccG73OcaIq4OrYJLDPGoBnXsbwI24TlVNU74Vj3yEcaHP/ZD2a4+7OcZun@vger.kernel.org
X-Gm-Message-State: AB4q+uEBwok5eqs6BjaPxqok7jlNKrx3WSDkR6Yrj3hAeJoVnUTqpCDW
	+mP31jXxEo3qkWy18Ivcih29qvw2256TJu4H+YxCGMBjFG16lEIcqBzm0KPpyNj1uUg=
X-Gm-Gg: AZFdTZdjB7+Ndjk75GUuPeH4+acUUHxBYzguImoLk3lUoHGYUvK/C0qQb14yqyepTaS
	XC1AxPJwuBvZANOUOLj1FDZQNrBzyrfVY9x3xErvEkqpcRe/zqITqPxZXma+4RJZsSHvc5/KymB
	ih0NPeVljJCD7kqYy2oJZu+sAQV159uRjISeDLJaUig6WJPBr1l3aopeEv9zf4gPvuA8pJ7aUXz
	NG6/1zxCNCF7sFmsfK4I6MXMft8N+FGzIGQCWB6TgRWsUR1qiAhMhb9HAAKzpv/YCQSaYKKm8Z6
	LuDAWxo1lLadQ0H9exORXski/QWMBl96mbDZNNETrzhuYt4VGDIXF/39wKhCuyNHYaFXsuHUCoI
	35r4jkKADPQ7oLOncCw0zio3pdPIX7HtQiBH/qyThY1SvZYMyHEkINAq6thxVqsTlFH3Es9CPiP
	+y0/3S6QfkPdO+zE/sG4HXfyD2/NtJBRt23ywkl8J+wzcQ7ua69dWBmd4nMSOpvy4As8F1l41zA
	t7CqDvQ61LddUfd2EeiKPwhHJw0ibr3bBjG40m6pJdbCwlOr4/ipQLWeXfLDnZeqB1ov+o18brj
	9vnGGaYC1J1t3saA9YW4+0SYTwdcq92Ev1LUrcyJ1lCudqKD/r6qbkKiQgqWkQ==
X-Received: by 2002:a05:600d:82e5:b0:4bd:9759:e0d with SMTP id 5b1f17b1804b1-4bd9e0baff6mr85187195e9.16.1797591560165;
        Fri, 18 Dec 2026 02:59:20 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd95e5dfbesm163925505e9.8.2026.12.18.02.59.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:59:19 -0800 (PST)
Message-ID: <3cefe543-a9f6-4d4a-ba50-dd2ae1cd5c32@linaro.org>
Date: Fri, 18 Dec 2026 10:59:18 +0000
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
Subject: Re: [PATCH v2] usb: typec: qcom-pmic-typec: wait for CC debounce in
 get_cc()
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
 <b187b1d1-abc0-421a-a96e-4625deef782c@linaro.org>
 <179757083785.32226.793999971765487776@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <179757083785.32226.793999971765487776@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 05:13, Vladislav Poplavskiy wrote:
>> Does the unpatched driver show
>>
>> "unexpected snk status 00"
> 
> Yes. I unplugged the charger from the hub three times and saw the
> warning each time on my Xiaomi Pad 6. I used the 7.3.8 driver with
> only IRQ logging added.
> 
> I removed debouncing_cc and the delayed work as you suggested.
> With that change on top of v2 and my Hard Reset and wakeup series,
> the tablet powered the hub both times I unplugged the charger.

Don't you rely on the delayed work in that series ?

https://lore.kernel.org/linux-usb/20261217064441.54496-5-vladislav.poplavskiy2004@gmail.com/

> Thanks, the register dump helped narrow this down. I got the same
> readings on all three attempts with the stock driver.
> 
>    debouncing_cc=0 SNK_STATUS=00 SRC_STATUS=00 STATE_MACHINE_STATUS=01
>    SM_STATUS=19 MISC_STATUS=83 LEGACY_CABLE_STATUS=04
> 
> TYPEC_DEBOUNCE_DONE was clear each time, but get_cc() still read
> SNK_STATUS as zero and reported default Rp. On the failed attempt
> the last "Debounce cc complete" was 8.8 seconds earlier.
> 
> The first two times TCPM saw Rp in SNK_READY, then handled VBUS loss and
> resumed toggling. The third time it handled VBUS loss first and saw
> Rp in SNK_UNATTACHED. By the time Rd appeared 319 ms later, TCPM
> was stuck in SNK_DEBOUNCED waiting for VBUS.
> 
>> Do you have a protocol analyser ?
> 
> No, just the register dumps and the TCPM log.

=
