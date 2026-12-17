Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549923;
	b=XPVDjuvHwwMPV/PAhNJkSIuNNyOZX9GM80d2loHbbdnQDUgTEy606vqAbSKfsPi3jGGY
	 UC6YDIxVdOxqiolGqIFhcZseAkt/qz/I6wiy4CnPElAnL2HFXUaLtLMXGD/waUe0ZeGMW
	 Kbecwnj7w3rCZk/4EZPajgXAMOYQ1RzK7W77OkLqFzMmB+Rva26AjwtBWkWNDUJunZkXP
	 gNdOjqud0gJ+KSZ53N94BGCYe2MSHfyGdSL7+jgWrPMuseh/5xkTiEjUyP8smgJYedouJ
	 ntH/aDeW11UK6+w9iktKp+2LdiJW5cvy3V/UxYq+4q5Zvw6dShiro/vVOr8Xz4gXc1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qpxWNzwx6dn3OlWaAqhBA8sj0TC2FgJUVxmSLU1qzeY=;
	b=NmHikgwh4b67dtQJwViWI9iUBIvSMeEpMLJthi5zdwZWvy1MYx7qPiq8azhrv6MucYdj
	 2Stu2mZmUQFjnwbOhA1SdVxx17qmZpACWle1l/CKUpNlyDgLLXwD3SLmORgOoUduwfH37
	 U9OgguQNJnxV7ZhHZRI/EyF04B8bZ4KDJ/RllX8GRzB3mw0mfwGHTgBxi8P+mzvgzAQJ+
	 YNMc6y7DaYPFG/FDkldKuQtSlQRKWcgR3m6bcAspcLRPwnPS2eswzeATDtaQ01Zyf7Q5j
	 ab5VnUXHeZQDw7SX7yzCRUz2UvDdLdhqWlRgTuTj0nv1h3nXrRS3GsOHQSZucyGAMWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ao2P0XOx;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91B1606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 23:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A91B1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ao2P0XOx
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so9861575e9.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 15:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797549921; x=1798154721; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qpxWNzwx6dn3OlWaAqhBA8sj0TC2FgJUVxmSLU1qzeY=;
        b=Ao2P0XOxwa7NAgxJ3iqapW589ImNK+CobM01CozkbSBURwrbU7jCpaeN1iJWqQH4j1
         +L1AyM1hkLLa0bSrrnBQtk9OKzvKvwyBgP86d3K2kCQvoTociBfa1P5ABQAMVH/ucMwB
         OoKY6nJO2Lbf1mk3s9qAwDiYXuWJM7jNFwn3Oj53NHhAD/MvVQwi1Ld57/CDkaYpOCZY
         HK40Bl8cuOQVEUmgU8a7hPnKXsb90d+F4FN5fdd3YmC96ewrTMCwooDVh6QjPetqAZer
         HcKHaaKoQF1lXnt21IVPeBHM/6IfLosHkUnwowdcVAzzX9G6KyPH9NMkmGzRwElaotK0
         oPJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549921; x=1798154721;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qpxWNzwx6dn3OlWaAqhBA8sj0TC2FgJUVxmSLU1qzeY=;
        b=WnNAKtplPUvflj+cGfT0Ts4TqlH/O13Ud366CwrSp8I5uXQuEgb/9j9uB5xvLOSiGe
         g9Ky3OAxH4DB9UJgWaR83cOvsUSJxfppskv4VMrtqDwpS/1m2hWbEbYLQnCqADRUKwH/
         2aJQdSI2n2gdvYtpH+orApJbfCRbzs+uv2bB5dQHjgbAOhjWpl9WdfGQ5Gtdao04RFxk
         i/n/lSL926ju/BOqAPTLsahP1DTJpgmKZ7xwB4OgibIVIcud5Okwcibgf3biVpIfGcg8
         ASwc0z4ufDx4dO1sdj8x2XV5F+3GV84NqYEdfMnKjHRfFtWKXxUiugIqHLh1/sA3lD8i
         70IQ==
X-Forwarded-Encrypted: i=1; AL+hErFdmHjAfgsc8TbqM4YOqEMx+A2ebbgYS/jcT3/V70gTD6etYpHd5PWJAZbeKQgQh+f5+DZudqoUPgnDq/et@vger.kernel.org
X-Gm-Message-State: AB4q+uG0pqoq0DLOVuTKZ18q+/NX2/3bg9wM1bU7y+qkW0SxvWkowRfC
	YckroQKO7meyVLyp5PAEabmBLaFCPoHOz8t+9/+x7QhCvegnsdNbfG8vMBDJC3l8I9c=
X-Gm-Gg: AZFdTZd/LlZ99qY3gXMggeNvi2DphSigSrngQhY5YnRWB5+YJTGIxh3okiBXFMKtW8w
	DDpLlWIxQKs/NHQEBt3SPTECeQp3Z5rbLfDNHyq/SKgr8IHfjTpetXu9UHUNnYt05qUmoqELqm9
	CaH7H76pMM3dOmlQvQLQoOH8k7eCRkDAdrC6MyUIMazC3oDOCSwn8co5ZpsT0NCpWyvg0ym/esY
	qjxxFjwMZqtrKu40NqO9jz01hKPFouSkuveKNx3+VUmHKO+p14EEyWw+GfizyInwUQ/zDdTcWKy
	LTcDrhJcT+o2EHkDElCv52UqVA7U8smTWmlVA1pi2ng25euwWVvHMIzT7iBAK9RnuGcIGZX0wFm
	vSj9tD5IOZh8aqUMycGche8/MksIEtbEBI3+NaUmY8Vf2GM+gC7vpSQJ0Qbvl8SGk78dBt/oLEK
	cufyoVEcZPV5tGsCT+BVcrDYrqXDsXrkX2YZGW3xt+zFkWDCYQZAZAGaygc4/bLwjLIct5qnJU1
	yGjsFXOrvbP/zd5TXt4qzJf/oV+TBFJ23l4AGojKmvT4UJjBhbI85tReUsGK1sk+z9mmu6mwGxU
	XBC5ElfOKRO0SuHUBIHp6m1Js+vHW7CevHQcfSR1vLhdnm8IusrZn6/mmjQFFZGOWg==
X-Received: by 2002:a05:600c:470d:b0:4bc:2433:520c with SMTP id 5b1f17b1804b1-4bd9e0cc8b4mr58359525e9.25.1797549921011;
        Thu, 17 Dec 2026 15:25:21 -0800 (PST)
Received: from [192.168.0.167] ([109.76.163.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4648sm4187990f8f.48.2026.12.17.15.25.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 15:25:19 -0800 (PST)
Message-ID: <8f9ec7fd-2580-4237-9aea-b69ec0054751@linaro.org>
Date: Thu, 17 Dec 2026 23:25:19 +0000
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
 <ddc2c343-78f1-4728-a847-51a14ec2334a@linaro.org>
 <f6a287f5-a924-4051-bf74-275dc1ed97f7@linaro.org>
 <179753245627.66258.7390731142033341851@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <179753245627.66258.7390731142033341851@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 18:34, Vladislav Poplavskiy wrote:
>> In fact logically the debounce_cc flag and the workqueue should be
>> unnecessary.
> 
> I dropped both and kept the get_cc() checks from v2. With no charger
> connected, the Xiaomi Pad 6 powered the hub at boot and on two
> replugs, one in each orientation.
> 
> When I unplugged a charger from the tablet, CC_ATTACHED was still
> set. Both TYPEC_DEBOUNCE_DONE and TYPEC_ATTACH_DETACH_STATE were
> clear, so get_cc() reported both pins open and TCPM detached.
> I didn't hit the -EBUSY path.

I'm finding this response a bit hard to parse - it sounds to me like you 
are saying TYPEC_DEBOUNCE_DONE isn't reliable ?

> I also saw an intermittent data role mismatch when plugging the charger
> into the hub. I reproduced it twice in four attempts with the old timer
> in place.

OK right this sounds like a no.

---
bod
