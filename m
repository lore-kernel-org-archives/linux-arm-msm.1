Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798413165;
	b=FPwBHmcLOGP7MwiabvfmcKExXB6O5HpU6upsTqi+qnP0B9PjpnBVFrkxvj/eUd7YByTg
	 JqlVFgenZKwl73avZJTxUeYDON9GtsCpQM6jsd8/5VKZ7fhqVFeUG7XsyDXs6Co+uXycL
	 lYfUSmQkXxpot7F2+KnJAAJbyhk6vSRqS2CsvoOlgWhek2H6uFRIFrSRbmoCiEdntkmKX
	 4Rmamy8UEBeHwSRfCj8sSNHKqOfICbMgJGuX/bnPsgNUsyYzOXPIXM85ZKOB/vC+5DNFR
	 x1VvgCjJYEsN+V5giuOkvAYUC7D0Gz+66SP8aE9w2H1cbJVJWTeCx3op6L7i3GR6+4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798413165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eETGzMXCO2LOvSduoHtLsKZMKIuhXRbYt87N7vkaTsg=;
	b=HpOcFAp7WDQFslnhE6E5Q3cwpycl3Fnng6DmWgOsVUyCpcn79exIcWGdxL1dzNBk2qHK
	 FbAbgXi8N/YnRDw4mfGGCGVnu7sF/ZPX5BQwIcAZ79f65q9V/6rE7GHxq0Lbt79DaMrJG
	 iEqBaKfDgcQ8rB+BiP+ehe0mlrhLRZjkxpvDJoIkAQ8egQuWu65ZLB/gAiFh7mIuFlICf
	 vB2i5ltqY/jhepfyPf/kazau1AOockQ/qAeb+L9I78HYqnP451PhnDiza2pwm7EO9q9/H
	 Q8/ZwaQR2qcXVDWywRMl5U02tFKoOhe+eJACvpSMYzRcQGjP3Q0jp0jpkqVfGhouUBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jn6giBiV;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47288606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 23:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47288606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jn6giBiV
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso33707085e9.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 15:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798413163; x=1799017963; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eETGzMXCO2LOvSduoHtLsKZMKIuhXRbYt87N7vkaTsg=;
        b=jn6giBiVa9ZsRXX1/to6Kkze62oLK6NtIbM8HunHbTSswQwyRfkTb8MvDT6VZyNRqp
         BP8Sw/Dn5we8HGe+AYBsh8qyVsBvvVsKnCIVNBoNdxKvZEEIvJefMpMNcsZ4p90190hq
         qWFNndI8qc5K6er+pR8RxIGRhN9Mb6yWjcc8elo/l7isewIPwcskraZqyzE7171L61O0
         hIpWjDfOnRL6U9aRxayuhSsL1peqq4IXECnqdPQRc/cRFFTQvuluyfl+zWkgV2kajm7T
         OeyxO9IWjkMxXUTwS66XRb9cBTpoKYIWmf+TKSYXXqNlEUPiPn/CE5QABxVimtkr+1qC
         EqxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798413163; x=1799017963;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eETGzMXCO2LOvSduoHtLsKZMKIuhXRbYt87N7vkaTsg=;
        b=AUpRIDPCsBVCqCpcNB+0voJ2af7CnlWALG+yrVtO2Ak7atxFMupachj2odKvAbZNwS
         kQAz/cB8vZpVl2FqS5AGNHSbuIVeUC0+80EoJJcC1JZ67Ttf2gAuLPUosZEpgdNCerRE
         F/hNDxxQWus+TJmIQrSMCRZLdI45RzZnXTN9n0xLndbnkjicRhyjB5etBIGFxuOGw5H4
         K3RqXdf1914kuN9jvRCF+8gCEIeUmFDgYnB6TPDyf4HTlM4/lNhiori7YQFnCDXBy73N
         7cjYenT+ajIONhpm4yfgyIuoHMP95jT5quegbfokyq/xRMglDE4MigXwbjImJucYm7O1
         0DuQ==
X-Forwarded-Encrypted: i=1; AL+hErF0mMvdnwqE+doSXR6JwxbVBBo8cn3oB3701BfCE2PXL5sJMXmUYJMGdd11S+yMkceTEpyDIeEyehpaUtvU@vger.kernel.org
X-Gm-Message-State: AB4q+uHS0f9N7/bWloT5NB6X5zhcIokOGOx9auQIrBpfSJZYuyOAwWvl
	UhGfs7Thv/LZ9kyOZCcGGeIfY9QKOOAxeHfRrquAmUv6mqCEqprqxt+Dq5TW0GT2TCnydiTMmJI
	RvE8fQnU=
X-Gm-Gg: AZFdTZdCNimxUU0BPQBgFlKqUlsD91sK83DkgHWrzNdpCIPG/MqsB8One5hvGUIGjUs
	Y0+SF82f2iTzBF2Bc/ujacXPel6JAsHKxRKbtI+aBFGMjHcLlCUMGllQVVaoiZJfeVcuJOIkZd6
	6kfb5jBaTOpjydRqiornCqg6SVSEkg1F8pkma9Fr40WnMqp+wwRx4pxgQgUDAd9R9LcOgPyegwY
	L+GezzoRhpuXZe2UabX71CuIlZzhRxcf225R/VGlN/CUhPlZa2gaYX+Qr0oNso8u0aekR9/hc/a
	7SSOEwjSdDX4yYnXNOmQtbOHV7eXGBl46as2x7be93wr+0Fe+JONtUlhk60T092xpWZmrKCtfZl
	4Ev/Swo4wbqu2vskPzacYGSUgaWzl77p52ezpcUPh4cOWYLd6LiWXLc4fIG5F++vxaSejbQNi0S
	lGTXXBZ9kJLJgfHt126hbUXGUAr0x65ulm42J1lweLJRto09p1VZkDLhnxhIr4lNJ33SsrxsMPH
	DPznJe/6Tt0PqFEM+j87UF/piLwDmtPqO5Qlpy8aPn5p4yOnaPPFRmmq5zEoGc2X/z/sbZdhQtm
	t7FWGLp8Uei1zHmluZ58o5ncq6/i5n9/5Nf0ZeOr9mpkVGLLjD6xR0eTkPQ+lw==
X-Received: by 2002:a05:600c:4f4c:b0:4bf:341a:a8 with SMTP id 5b1f17b1804b1-4bf341a0169mr39480935e9.28.1798413162673;
        Sun, 27 Dec 2026 15:12:42 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm649658245e9.3.2026.12.27.15.12.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:12:42 -0800 (PST)
Message-ID: <be84f837-5275-46d7-8ebd-263652d52411@linaro.org>
Date: Sun, 27 Dec 2026 23:12:41 +0000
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
Subject: Re: [PATCH v4 4/4] usb: typec: qcom-pmic-typec: support wakeup on
 attach and detach
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com>
 <20261217064441.54496-5-vladislav.poplavskiy2004@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261217064441.54496-5-vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 06:44, Vladislav Poplavskiy wrote:
> +	bool				wake_armed;
>   	int				irq;
>   	struct pmic_typec_port		*pmic_typec_port;
>   };
> @@ -178,6 +179,8 @@ struct pmic_typec_port {
>   	struct mutex			vbus_lock;		/* VBUS state serialization */
>   
>   	int				cc;
> +	bool				suspended;
> +	bool				cc_pending;
>   	bool				debouncing_cc;

Highly suspicious adding of three new flags. It feels like representing 
a lot of complex state inside the driver.

Are we not reacting to events correctly, does TCPM not handle events 
correctly - a plethora of new flags indicates one of those is true.

debouncing_cc itself I think with some work we could drop - since we 
have a better view of the hardware state-machine regs. In other words, I 
think we need to go the opposite direction to adding flags.

---
bod
