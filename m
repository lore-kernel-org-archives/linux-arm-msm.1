Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717406;
	b=gtRS+jXYkEKpSxHW2T8clJiwqbD8mhj8zR2//CZBcwB7e2Ss1Ljejfy2CXLQKtKwoVM8
	 wUayCU5rCWzmUJRcRJZqg+6Wpc718v0nkkwqkersIOHI21BK1FNV8ytBV0jMMcoL2eVmY
	 llStE+SlFDbxbkRuOevDraiANrXSsMydfBmHzgjYHyqNzUZnl7rwSIIIrDMWEp94oI1P/
	 LLWKheId9frZ0wt4qVbtcrfDthaf4XW8WAN+/zf0MdW8/O4O/B+yhRJumKVHI/ms1VizA
	 yj2Z1umZI5DeS4cLJ2UgYNk8gjqlK+Q7B5XcVyPR/s2sZDPNS/Dx3ZillhcepTGYSWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4U2G9E1fMFU521fa41NcpVhji2CdQ26zxFqVrSMG9sI=;
	b=14nAkbhmzzTxsX/5gTg9Q5jpl7tTxKxqNPxA9iGSpQs1KiiFp8G9OkgbF6Oj3OgonI+u
	 h28je6OY8kCJ8HwYWaFTPBT7uKzUNh/gmPnIgEzYOWwRK4xE68nCDps9RFRABd924GF1s
	 ac/KMQqkF2+cLl01JQUDssu2URXuW2bs7zmhybYJQmLZxDf+soDQGV9elyVSaTyEG2oRQ
	 8AKPN3hyhgbkNNDfAEoDUpduq4ubsYrp90W4UrSvbNjeW7y64JRKZn96cRmewrcIVsKqz
	 npqkoIxqYAko6xQEQ+Pyu65S7gka/Uegg0zqP3bYT3UvV8v3FlKXsqE9oYIP+bXkuRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SXjkmUxb;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9A9606A690
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 11:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F9A9606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SXjkmUxb
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so41561215e9.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 03:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798717405; x=1799322205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4U2G9E1fMFU521fa41NcpVhji2CdQ26zxFqVrSMG9sI=;
        b=SXjkmUxbM4LpYO911mUd6I5qYl0C/Xy0sfixaiy39hdYXH7mXzn0za731z+Qy+50dw
         1p/6B7Ew3YRVs9ENz5nC1R03drEwOlTQB+/kJqCpjB+NpYIu8ayk52KILGazMIo6We6s
         l3VH9yeZq9cW/FGYp4HJYRi0bojOelQX1AFdQ2xRhU8NOYk1HJdvGP8yZZHAQnkxzG4b
         xZGeEr12HnzPJFHffz+82cY352Wgz41EaOWGPtND8ZNrR/TiSI1JUaa2MMxU1VMl7D8D
         KugZFzg8JdkUV/9pAXjRbAouB0bvylHHy4Hzx0aNSEQrTzZ1gm7XDmwTOVMlE5blOO7+
         WthQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717405; x=1799322205;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4U2G9E1fMFU521fa41NcpVhji2CdQ26zxFqVrSMG9sI=;
        b=MkQtscXeGb3Gc6b7RDg8IhI/2JqFX/ubvESOc94cYqsF4p4wjnXbHgWAlxMd2IS5nO
         N7OePpAEnJo+I3582VRzOHsGgeRcDAcb/sTMBj0VCJr3/h3yeXJXpsqIoxnclZlNVqPM
         2/nqn7Ta0n8+3JjIKXROF7KTY96AcHasEkfAjvnpKrjK7bPwBSI+1p5W9fqal0AsbTZu
         BsCQiyuZcTSwBJ9Ro7Jl+Iv7+IW98XMgSzZy5SK3tRyCbI6Udvusqb7RhG8/QSLAevo3
         59MIFBjuazPG5LrgZganloYGzRwY/upDYDgNALlIDaMDlEWYt5RQD4BSYeZY8xP2ermV
         ArGQ==
X-Gm-Message-State: AB4q+uH0AHuNxIUDwYWc0Au12Tgfno5HO/Ga8jZEOvPuzllEj1yD0a0R
	JcgBjzr+pP3Q+xbDy6W+mtRpgCK4UA7a+mPyIGDQccjXZRnwxjqQFgpY0XK9q/dIU2Q=
X-Gm-Gg: AZFdTZfwDWpIm1IENrQKqE6DeMNMWEEqvkRLgy930d5DnNIO+Q/MtllciF4xWcCN6XG
	2+rlpE7XKI1bQ6OGguLsmeQSwuPGRUh9flKlbnHM1JawZhtgW83BjsA/r0jAtsNwuaRFZ8J+rIB
	sPbVj8smN591/fPzcyw4oPyqlGbir6O04Q2aLOlsTgA16mf4bWh6OHZyCDtjrk++uUX+KSUczAT
	gf2ZUBj5Hv5L5HJfKfp53BWCYkshBCogc8j5tUxJsTN9TvmCMkwO+QmDLw1QZyf8hl3m6jeGjnK
	kRjGeZbdatrD3WvP/Bmk/kWB0wZvT5PCGQEFfiaxDljQdZwC1NLyEw+c1qB/dnwZGst+KsMyU4l
	hcf3RdbNY83H4ltRiphFHPV6Dbw+PzixiU+YjD0QLzrp+z3zXF6MxKkpXYNv0Sqi/fRdnNjankz
	zvnwmWn7nsaiG3M1Ot4s2EQ6lhu8nDgZb6z6QgiqbJKMBWc/i36y91wJgwxqbVLralE9HkEqyz8
	W/8Pm0I2wC81lI5N64eIXukyb3I053GSRmhMp8qzH4LU1Oqueyt+8Fo+kQCc9uIcNeh2U7aVQzI
	N9bzbykMyFLXLC0WR96y/fQSy4PMAjv+6h23rncC6bxC6ZJKUaXDS5GlU2yc
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bdcf891a69mr439975125e9.9.1798717404861;
        Thu, 31 Dec 2026 03:43:24 -0800 (PST)
Received: from [192.168.0.167] ([51.37.66.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm932738715e9.5.2026.12.31.03.43.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:43:24 -0800 (PST)
Message-ID: <038583b6-205c-422d-825f-ec0ab87c718d@linaro.org>
Date: Thu, 31 Dec 2026 11:43:23 +0000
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
Subject: Re: [PATCH 7/9] media: qcom: camss: Add MSM8952 resources
To: muzafferkadir@mainlining.org, Loic Poulain
 <loic.poulain@oss.qualcomm.com>, Robert Foss <rfoss@kernel.org>,
 Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
 phone-devel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <a1-mAltRnWVtRKze4vitepDv9MYP8mDmNYgj7GiirANMcxPAtq3XNU_SibMhsj0ctOvQdSR-UJGVt7KNXAkoIw==@protonmail.internalid>
 <20261222-msm8952-camss-support-v1-7-a709c141d393@mainlining.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-msm8952-camss-support-v1-7-a709c141d393@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 08:16, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> This commit describes the hardware layout for the MSM8952
> for the following hardware blocks:
> 
> - 2 x VFE, 3 RDI per VFE
> - 3 x CSID
> - 2 x CSI PHY
> 
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
