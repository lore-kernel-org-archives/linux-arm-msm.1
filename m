Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025039;
	b=GexmcZGLLa8oRlA+Rf5mItjk4ykQrz2rzMihslUnDeK7yCzMjKoY++zi4w+L9Gy61EVC
	 DBKyFlgRpuqd7a3W4yA3/lt0RE7CmjTgRlL7u1Xpf2mkEivXjK1cyCglgHQXeq79EXiqf
	 maR+UKHiMsY41SwPljefo1WrXOP8TEJfKl/xNvwzYwFGxYoYHouKou2WLCUUHM/b1aRQq
	 gDaRT+3UwJtGc2m9YNcURWomqtton8WO/JPKlz7+PsNQfGYBS2YQFuuC9b0tJkZzIZwtc
	 35YIq5Y0YK2LMJKZmR2yBbLW2eLzSRPHTk15zquhU60pYIsYIzatjZvf9W8upWWqikw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qwVjEJHDHuzaW8pHNI76FeTBSoxl5vqR56TwzOH6WgE=;
	b=w1Z3eI3nec4VxUPrEPDwBz61h9DYOl6luT2MHWYqQnBt0O3OPlUke0M67xd6MMA3Bw4/
	 5CdsP91CaG1TyxjmQSpDAQ4lZJRMD34QUSuyPToEzukptpz1+rOAfL+YRfW6uCSMp/5L8
	 eN2SNBWjvuW9hClRhwXK2ma1VpCrTP4Dipa7X36b3WDVVDtjKGK2q+mXDIfcmEaCT5twZ
	 pL63ozksYVPq/sQDvN4pgT9pmFYSLcfXR2EthIbPqWaGylihYP4kvivn0USSr9U4btp41
	 kygMn3DadevpNt8Zlh6ZJmjKvY725lBMZ7cOn6HhCYUDBao2hG/bxaL4opuQ3gBsTIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NfPugMZu;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62781606A33F
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62781606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NfPugMZu
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so13874175e9.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798025037; x=1798629837; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qwVjEJHDHuzaW8pHNI76FeTBSoxl5vqR56TwzOH6WgE=;
        b=NfPugMZujkD/dlSsJcDRz1awVsW2gTMSRvxF3boRcoYQPxp41nANC/ySCruhmi9+bM
         zPVh/loMPN5WWvXclmyHHZQEZzaQpSCxe/6CYGwv1d6XczE++ke80HCor9ARozwspL/P
         RzkA5lTkKoRoqKRbYaa3pluuvubHU283Ot0HOjh3NHuFXjPvUXk9MFLOK3xKAoyEALTr
         B5Zkw+L1SJYTUDh5YW/WmdoMBHIhbNPj2I0M816TU3P+IOdrsBedPqxH0yN7YFBmyx+1
         3uqnAC9R7reRF9XrVuOlaNpXOQNAb4iaWBOCBsQchvqi5lIkFW6y/5uLZVQ/XZFVxmxs
         xQEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798025037; x=1798629837;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qwVjEJHDHuzaW8pHNI76FeTBSoxl5vqR56TwzOH6WgE=;
        b=lZcOKjTKmvu4HVyOXRm1+QRHPPCOdQ/sry3QPvp9HihYVaFyHJcVsRJ3/pQuWgG+Ld
         ShdJLP6eLmE6xS8lw4p4jAUKi9y1eF/TJpSbkIAs451XyOvWmvclECkGNM0uLesSSwUS
         xNbaDbMxCk66MhYaeGkh31OGjQjUaHiJzy/eneWV2S3raEuG4YHo/uYLTEtM2Q926UnP
         1pRC5VKnJkoLGAX7j4TbHaNTdDOZo+kViXQT52RsbNEiPvUr3gU6a95K7CB64PokasxG
         rYla3kie8+Ijn1bSQtAbqm5UuOUIsuWPhv3buH/7AtJjkI84vLzzQKG5/9WXvMkYNq9+
         orbw==
X-Forwarded-Encrypted: i=1; AL+hErG6PjwyV1a5Z9IjTe3JjzYxjimQ/GwzWeXsfVgdXyc1TLV2s00WKllNLYQAT5PY1lJCk9xiocgMS8WVihET@vger.kernel.org
X-Gm-Message-State: AB4q+uE+o4b77ekgmbhpejXJcvZJtoVyaRh0gXCyMzwhrkUleUH83zRD
	YdsdCQLM3ZvNjZQrSwkRXCFm5yD2I7rZo5uBSNoupuGhXijSCUBeMMiM2kO+VCE2wYVFkpD4Pzu
	+iWYSs7c=
X-Gm-Gg: AZFdTZcYk6vCaH9x5x0ySxvj3gUI1DERmiFGhDIxjI9+yO30Qy9o+vKLeXqJ0/LPz/j
	/xj76mJznLOt+fZrgLVpRRph9a16ocGc3q373z85SYQlkafOffBiZRXCg49tP4LT+0knTQqgI/x
	kf5wjKcIn0RviT4aCpJesxF1FItU6D1bjHZ6zcDq8wBRfilDN9ihYd7TZorFsULdMLbRU5gvrao
	yINSTW6wTGyG9sQuCgWvqtVKn5MTNGQlw5AlmH1IKJ9iFccu7lV0qfnkDvU49xJ5lVgtMR8A6VP
	eoSXHB+oOCnqnBBYa9TgRuYn3N1eNXqa2Bbd4ki8V7HVIkn6iM542usj6I910+nC9jczwv1j7jd
	aFV/BCL7IgK5IwQLfp5Zi4mc3I3DlSlcwN3TPk/f9mX/tW8pI3nuGExVjldWeQS21f26eOpFLRk
	eEXH2+VJvLIdqmPNoLosyl+waAQwCd6aubRORVwh6+64F3pkFkQYpzO3hPQX9CAUE+3aW7tSOji
	f92c1X6n12uC3r+ZcRNBucmlwjmjquA5Vfab/uFCHPcQanb3wcFx0kHb4xm8+JxvC0Vr3j9mRrF
	2ffMHsBfBLmJDVLYxGjwvPLWHlbItSvPV/BXz2eOH3Vr5VeGwenEklOu7FFEAqMh
X-Received: by 2002:a05:600c:638f:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bdcf8e76fbmr93841265e9.32.1798025036710;
        Wed, 23 Dec 2026 03:23:56 -0800 (PST)
Received: from [192.168.0.163] ([51.37.213.121])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm242807135e9.5.2026.12.23.03.23.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 03:23:56 -0800 (PST)
Message-ID: <0be5af49-92ec-4baa-afd0-d152a11fbca5@linaro.org>
Date: Wed, 23 Dec 2026 11:23:55 +0000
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
Subject: Re: [PATCH v2 3/4] media: venus: add MSM8937 resources
To: devopenm@proton.me, Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>
References: <20261223-b4-msm8937-venus-v2-0-f29e4eb6e7ec@proton.me>
 <uN3aHCaVpd4EODS4PGJCDwhVYEJw-L3KSkPEv5nB7htLrO1znH2sjPSx8L5URboCP5tgZHy2zYWvIhuJlpJL7g==@protonmail.internalid>
 <20261223-b4-msm8937-venus-v2-3-f29e4eb6e7ec@proton.me>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261223-b4-msm8937-venus-v2-3-f29e4eb6e7ec@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 23/12/2026 11:13, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim<devopenm@proton.me>
> 
> Add MSM8937 frequency table matching ftbl_vcodec0_clk_src_msm8937 with
> worst-case encoding loads derived as floor(freq / 2316) from downstream
> qcom,profile-enc (cycles-per-mb = 2316), downstream bandwidth tables for
> encode and decode sorted descending with 10-bit columns zeroed (10-bit
> is unsupported on MSM8937), and msm8937_res using HFI_VERSION_3XX, the
> cx OPP power domain, and qcom/venus-3.0/venus.mbn, then register
> qcom,msm8937-venus in venus_dt_match[].
> 
> Signed-off-by: Devon Openheim<devopenm@proton.me>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
