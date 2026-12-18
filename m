Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593584;
	b=QLUYI1YVKy5VlMYrMDC9YxGaaLFwlVRWm0t+8KogndkDfQru5z/+zsoGLKtsm4a+arCB
	 3LVDlw9d4TyWdIwbVWzFjySbFQmGi+vuOD/ndPkk8DUT68UT6+7xie8oPqP15b7w9kJ66
	 fj5vhOp0qU8Gd/wQLZVcaJ/7F+4RA/KKxUueU6IdJ6OHJT8ZYee4aaJhR96QH+YS/xlUi
	 GuwvVcAh0DNyxL531cdSIgewfxrLJCkmLW2XqVbjeDDVNy6iIGN2Cr1qZLEgQeTxpoQSc
	 ziyNARH7L/tPqdmGbmXS5U1REYeSy/6UvUvcWmMPjaSeNaanqFLZ8LduV6uybUz+Aug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0N85l5NOTrehTH9kfxDwYvSdQKcWlgE42RmZKaP7pb4=;
	b=AAx8NBRrSqso7B0uPjCSGw8071Pp3cHDglDg6aVbTIVyQeYCDV2wpB6GtRKiFu+J+h6+
	 /GfwukCXEkv8nl2t2N+5urEtIWOxeVhFkDjuAUkoRZ42dxVoib3j1qhHCkZrUGPTR6ybZ
	 etGmRWpS+JIbFcsJ4ANjrZbem4ZSBDgDY6X5cAHRYtePTbM030tMlOcgSRQO7aZIP+0np
	 cj3790rAw2GgFfhHBqGm/gxT9Sv4ZfQfxGWHXIGYqfMcZwQw6OPVSyI3NlqzA6cEEcnMu
	 pt4eebUAKSgFApC2emejiuazw039+rjHGJaRuTmoN5xGQ3cXzBUP45yyDZuaRjxrexQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X562lsvN;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3061606A680
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3061606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X562lsvN
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so351485f8f.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797593582; x=1798198382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0N85l5NOTrehTH9kfxDwYvSdQKcWlgE42RmZKaP7pb4=;
        b=X562lsvNuA9b/5C8UJOwZRKDLPRLZ05tXyQSOPbr4+kx9Lk2teyi6+8WnJrmzKTeEP
         CeA5zzR+tN765MgxoQfLd6PAi3rKZddbGVBUE4ZeGd0HjKOwuNAvLOzi/7EPQ7avnyIG
         4DDoYPw/ECjgjoU4pk46mAOHbyezKUxltvsP8v22sCxK6hYNJkcSVEsn6Zi8+vZLXWal
         nxQ5mKd2Z8SOVHpCjVHa8hJUp8x/13ygSjZf/MV3++oZLxDTTB8NLx0lA+1Etp0OH2sN
         qsUANfleOLkf3aoDUNqiqPLz8OT9ltRSmLGMQwy8ZetXeeZND5Ho4WXFeGl9LtKeL2Wh
         lbSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593582; x=1798198382;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0N85l5NOTrehTH9kfxDwYvSdQKcWlgE42RmZKaP7pb4=;
        b=Bel1DRnf+NX6T7BzEiuyUNq0goaDvjj+Ee8Y1s1dmnKxFADRK6d7uiNIqtKGlPuVD+
         S7t3afqeZ0uzZIgbwmbN/3QSBYsfKzN8SgudQcdjS2Ts8ZZNMQOQ2kNNtmbw6/fn3rLx
         hBU0q9wY91ffCCgaIQjkxrW3LgzOn+vy0onksc7Oza/UVzcRATOckx9JUDs1Yrb4huYb
         VIGS777rNgsTQQND9tq2758UgcFGMTMy6fX9hP3U4ZBeNPvE1BMSB36irN1i1OABQ7f+
         8IvMQC2w1CAZZZsrKQClOYnzLfcrh2+Cwh6ADe/w2WON4J79ker8CmLsKbkDOm3sTIFO
         bYxQ==
X-Forwarded-Encrypted: i=1; AL+hErE2CTVpBFc2VdDNISDGWcKrFKG7lCdQXyPJFddOgtoWV9RU1kyWDHcFtbgudSvV++5fr7HwbosFIyvWWI6W@vger.kernel.org
X-Gm-Message-State: AB4q+uHkqcMP+yPh9lbaPZmo8XFMkW3aR4kcIgHAQdD3rnTYFvmRYvN0
	J3cOLXoEQsJNYEhs3YGUwVZuwYNbwUmwQHPH0cAXf1V9Ce7uBQYir5udK3OiE3JmpEU=
X-Gm-Gg: AZFdTZc7+/3RSGoH4NxcYSmkUyobmmIUdUe0UkVIt9QNWHr5yU7ob/9Odf5UchOQ0PV
	XJOnnbjXl0M/x7/V48xyeY4yTsq4PEDVILEawQrFYta3xZl4ZisA9UmAPYVhPWLX/JGdbEG4gck
	/39n6amz6Gi911nIZy+yWIj+m4fqTBiki2vS8ZRR7ExskWqwZLSeCvL+tGZt9+qcmOAyFa/iud6
	LDI0FcX3Qr9TgTdQQRkG1tuxdczhiq/gazWGzFnGKJuECzZG/uHKQOUo6lWoBN3vMN0fi7HK+LJ
	ocwuFLZL5tfkI31RRgnxaerUli8iRsKQBQXNXKYARSkgS6DlwYwoGAfhls8Q0l8Z3CvLwmNxM65
	mjKwZwR304uSJZKjuyEL1sT0YI2zJukzF5kn8/MJmO4KbYde0OVjUGYM0ZbbmLtq890qwSVSxcA
	Gik4aJayF/OZpVTUoW7yjo7qtBxjLx/RVUggfY7DOovI+04C0dDRx4P+8n6EjdRlGZWBvsIoDRx
	1WlT9tLN3Jcb9EOcta+tlI/xWL3K37I0tnGHiLjrwN89b+U5NsWTQ8obbSDudWekMFb/Qhti4/Q
	UuRLRq+tcu1DmjWSOnyPp7UTsYUhdkTIJAGgQD1FhHcOCi1Gjrn8RjRCH9empQ==
X-Received: by 2002:a05:600c:3f0b:b0:4bd:87f3:b2c9 with SMTP id 5b1f17b1804b1-4bd9e0f3097mr65421115e9.3.1797593582104;
        Fri, 18 Dec 2026 03:33:02 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb891csm261089145e9.3.2026.12.18.03.32.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:33:01 -0800 (PST)
Message-ID: <50a39b83-ba63-4037-accc-ffea6489af2f@linaro.org>
Date: Fri, 18 Dec 2026 11:32:53 +0000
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
Subject: Re: [PATCH v4 3/3] media: iris: Use firmware reported count for
 output buffers
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vedang Nagar <quic_vnagar@quicinc.com>, Hans Verkuil <hverkuil@kernel.org>,
 Stefan Schmidt <stefan.schmidt@linaro.org>,
 Hans Verkuil <hverkuil+cisco@kernel.org>,
 Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Shigeaki Asai <asai.6265@gmail.com>
References: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
 <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 09:57, Vishnu Reddy wrote:
> Once the firmware reports its minimum output buffer count, the driver
> caps it at 4 for VP9 and AV1. The firmware reported count can be
> greater than 4 after a seek. The driver then reports a lower minimum
> output buffer count than the firmware needs, the firmware reports
> insufficient output buffers and the seek fails.
> 
> Use the firmware reported minimum count without capping it.
> 
> Fixes: e1f5d32608ec ("media: iris: Add internal buffer calculation for HEVC and VP9 decoders")
> Cc: stable@vger.kernel.org
> Tested-by: Shigeaki Asai <asai.6265@gmail.com>
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
