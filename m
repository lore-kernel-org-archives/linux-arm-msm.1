Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717482;
	b=KNB0bHdv6Re6/1EblG/o351S0ooi7mHQNh1j7Igda9zkBemn2Bi4c81U286Wu5H5AJ0S
	 D92/pSPB/8GLuyTK4t4tz7rfG2QEsfTH9OQAUjqrm3gl3A6ODPYHoD4yaW7wqFYl3ZlPd
	 AA/nPR1weCho7FvyKYeqy0Yxa2+tWOD5vGtQ78M8SqvIcbCgHZkDyVJyegL71B6loJ7Xi
	 sl9jb9oCoAjZwGSBv9J2fy2vFy2vk55nsIIypVJLNHqdKk1AhAlFWcrt8v6pe/qVf0ULH
	 5Ttq8OyVNFA4K7TlgHbtXzH2xHsy6xwOb9GeAaJjsVG2uV7c2rqquGoS6vdsxfVhg2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=gIbps/TL+AeQBLF4bLgCNbYqO0Ww8X4smUTeAM80XqU=;
	b=KE/7+NqpcNub9OwvJQRY5BiCinQTv8o5skaEbvSppdfe4SHmLv2s1OxNTl5dblia03jL
	 cdxefNuHI4eXypDxbyCYR+O6HgDM2Iup4RV3wZSe/HCFGIItDLdWUFoiBHUsPyLGKl1Te
	 /plaxzgfUwE5esdcYk7jPzytbM9patDrLCm1rdiaGKciiR3tazwbeSPLedinJWB2lC/YD
	 9HIVr+t5UuAZkEuQ731d+3unXRiKfI930AYnIh/50o/eRpoitXP9htMEviUqEU+b+PCx7
	 6qxdbvNCNqaKiZLTGtHb031gmM80QD0SPQuugEMl/yi4olS1j41S4Q6WZhEhAw0TLaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L8pIZMDw;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33731606A685
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 11:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33731606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L8pIZMDw
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so65660025e9.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 03:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798717480; x=1799322280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gIbps/TL+AeQBLF4bLgCNbYqO0Ww8X4smUTeAM80XqU=;
        b=L8pIZMDwW5qwEtBGk5kK83DFRO3Wc63TFLN2ctz7Ktg4/htdLOs/Rz+M8ADcbFtHrD
         jCkDGbgbrnuD70meVAXhK39WV7ethLpzv7X1unGpdqtIZBJ1D9teYCgXvh9X5agXl94G
         /YpHA9Nn/wGaWbwGS+jjUKBxwY9svNxZLvw6NgIN8Bft+gRjOh5Zy9f1ghBaxrN12bME
         StW7iG+hmRYNpeABLPq6/7CxDuGbNNes8NI1FOt1KDGrViBpRQYikbvP7Qq2T22Wnv5f
         GyT3yI5e5VmgWmFUFFUrqKuYULubWnjBo2aR5L5JIqxBNBbGnTUyp1Iori6A5uS02QJm
         U/nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717480; x=1799322280;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gIbps/TL+AeQBLF4bLgCNbYqO0Ww8X4smUTeAM80XqU=;
        b=vnEYw/T1Mu2PopYmF2n9RJQb82di7DfQjnWK9JxFFxVeoTS02BFYW1sFFLEXH/jKVB
         ctsMybQJhirXbVttuQ9ECeGiffY/4NAipZ7A7j4cHcHMqJhVjr97yTxDAtik2gSDEFGs
         h14/Y7BRRw35IBrwoQ99cswTt+AOle2mpFMdneeojaXLr9koVuMOt5SpNC01Jq7Z11Xa
         2y0xWJfq/EvssZB13YX6ilXhoYwgyEbeo3tli3oysVLIki91FPHOFxlINm2YOX79vqEv
         hr7fV8Y9ShOYYecGWwsshe4drOBPQZ9yiTFSM/ej2Cnq4HUnF+0LT2kvr9keI2aOU3pa
         Oe3A==
X-Gm-Message-State: AB4q+uFqQBQkoLpdmzmzjlkJ6aHkEP5zXMBOvuznPXtpWmxPJITg5RxG
	U4eBgJuPIGwDV8j2ByCq5ddr+mXFZjI54YU5gCLKwNg73W+lGm8f++N19V6BDovD+6I=
X-Gm-Gg: AZFdTZdY4VMviWXZdFyD8Kh5UEnv78dj/zYwLtDr5Q5P9dx+4Tw0/0mQT5Ku7mcEKZx
	qhivNG6fWTT+mzUmrHWib4mdjhT2XiWRojBLyJif0QiRkdCCq8Agz/lxKqJNFIK+GaDK5f4ndQv
	fj/VtaSFkUruI3PBYx6e3/IT5gC5HYCELnhkk+iKRZ60EPpLwcleHjMV/WEOI8fQTnWBsa7sAOJ
	GYuSC0Wxc9AhkI/BiwNQ0yB1DOtGxqX1OrGVQAwO5GK5vR6Qj9CTNSHc9Qa0qK9yWSp+SVAjzln
	9YFWnsrRK+vhz+3KM/2Bl7Jbd7bJ1FqDV7Db+IRaKgC6JtrWmrGzBy0+9tSmKETY6/7cDFm7bCk
	H1spwZrVyETHrKXO/20HqANYS+6V1Sz9bKwFJ8GgOCIRze1mw9jIHsz2tnHq/ZBzxlRsjf9mzO1
	CkQ0agjwJy31DBYQ3iXf5mF5wxGfcj2E5jb5v0FQajtAGDybwN0SW5aFxdET1QA6N7SyjlIAbxj
	Kp9JZCtp2iU1pqIdw0NHo8xGBuwM0Cinrfb6vuj6ktmkavf4yghJyw276PZXNZexlWvWXNMmEVJ
	QzNPyFZf5i0wno7KuArxNw1KQHBUVFZx1PNWXBxjulyf0oDZUxsfeGer3bFE
X-Received: by 2002:a05:600c:83c8:b0:4bd:c650:f6c4 with SMTP id 5b1f17b1804b1-4bdcf8c6e6bmr469381875e9.14.1798717480586;
        Thu, 31 Dec 2026 03:44:40 -0800 (PST)
Received: from [192.168.0.167] ([51.37.66.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1194797265e9.8.2026.12.31.03.44.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:44:40 -0800 (PST)
Message-ID: <5d9f4c22-0cd9-4799-a1d3-e11bd7d93651@linaro.org>
Date: Thu, 31 Dec 2026 11:44:38 +0000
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
Subject: Re: [PATCH 2/9] dt-bindings: media: camss: Add MSM8952 Camss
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
 <h8PbtSc1ZwqtXFtfi0Urwtwkp-9dOnJlofH-DF7_ePMV9aactMVO1c21MpQYFyUs1cSSP1XN8zOlXMMwAgOLFg==@protonmail.internalid>
 <20261222-msm8952-camss-support-v1-2-a709c141d393@mainlining.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-msm8952-camss-support-v1-2-a709c141d393@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 08:16, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add bindings for qcom,msm8952-camss in order to support the camera
> subsystem for MSM8952.
> 
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
