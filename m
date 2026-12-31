Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717225;
	b=IWZZhYV/mTaTqt7Nkh4zf49Xyryd8q82S3frQxupU5kWZitVwnPhhLhSbkXL1DSwGh8F
	 ThA0oz5odZBPdkwcovR+stZ+JJIBWGUtCnrCJEodHuxnWiQgKgIv5GmX2xvdbbifTEUio
	 n9XGJa9mTBjF3iaJlr/bAjlKQymum08ZRGZqi+YRO4QLQBCY6ptNCe0HnXQHu8t9LFpue
	 VkbZmX2TmI3Iu//QEWxxYNUfjDuILG8DiVj5zNVdtbNV843tqB3alKtzRWHdR9Zh1p/wR
	 sf6oVhfZUHehiJC4rWxy5VBj3Rxra/6QBqaMOzjyiYV62aUFVcNkzfxTrzqNEFG2G6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+2A5aCM3tEpY1dPigam4cpe7UEz1ntPJEUDwarV5mkI=;
	b=yG4AWJyF1DW7QLchAHdmbkR5BVCXS7qEtwfb3MPshqG1DnV0+oHzgFzhhIvdaq96ZjAx
	 0sbaNAB3+BM3zrFCtDg8quNpjri2TSQ8mzuJcEK06vUaaWjqzKNjjxcr9KGD+1K/P4Viw
	 ZjplaCJSOyMX7wanb8WRBF7juG451oOcScb9pZEoqtwMVJepMLDbBU3JFyr23c9ysUmMt
	 xOQ7mfVldHPR/H+kJ9OdAkSeC01warZAaeeVySBpiEGaE/ecJ0+5sIgWSrtLM4jEm4YbV
	 O62emPoJ18roeUN711iGvMahpnozNsPVwiUp5i1f2NPrtqSxhrIdsYdpGlx7An43xOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Mgj/jkdi";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD8D606A68A
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 11:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD8D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Mgj/jkdi
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so53624625e9.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 03:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798717223; x=1799322023; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+2A5aCM3tEpY1dPigam4cpe7UEz1ntPJEUDwarV5mkI=;
        b=Mgj/jkdiTNYRNjxBJsSle87D+3EMdxEUmlF+k8Sk1fqylgrfVdoY8Sy3VvuG0OdXyI
         PonBeUlJjmJMPZ5pgnyegW6KGtMZ7zn2RbDohoILQUS73Lp0sFaidvALy1CXLGZTGUpx
         IkOLwdC97pfQ1+8MsN1Lqt3vtxspznw1WWLVdqIwOd/c2/XPsn4nrxyE2aYzEr5E5QYm
         dxjS/v9Mvjd3LGmimO1/YcIkAs9XzEVBUV7HLzy2MDjU624uVJRgn57l2M+zBFQQd36E
         WgPrVVSUYdVcSQf0Ka6ZM0yo+bgP5R8uyzOYgYQhEI0nmCQrpA8BF1P7g5+HBUCnH+LJ
         ORNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717223; x=1799322023;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2A5aCM3tEpY1dPigam4cpe7UEz1ntPJEUDwarV5mkI=;
        b=FuQvVRyhM+wCsFdQHIrD/RVTc5K7Qqlu9ZPKaaGcqRQTfkeosTHrtFIu8rD/D5sUiD
         2HGOLEdAJF9orp5LU7Q66JU1++c9rXoDDoYSxCqfgPCwvTRc2l30hIIuS707GjnFpRyW
         437lD4C0U+7FQHFEZW+0O8bz5bNaEp+hWYvlgtdMOuvJ9jA1k/t1wiSUbSWusuSX2cAb
         397HXM4Wz5Krnu6GGH9iKOIrbydzjbnQqcNiTwDB60zY/TzQiVdsaWM3J1yl5v37JJ1P
         qGvWi/gpGWncleIk8kMbI0I8hkYp3mUvxPGztY1nNGGQzcPS6/MeVIdR5XAZMW76cEUL
         5PZw==
X-Gm-Message-State: AB4q+uEbs6kndi+ha/A3pokr4spxvK5kzzeTA6a7C/AapXXvlKmjjrX5
	GhZNQkdiB9lc27J16M2C2XLuUJVSI6ojMpOcUwt9+KGU1FC9obECXY8Jhq4nyz+69bVQJlrLElc
	lMN66sEU=
X-Gm-Gg: AZFdTZdvofLKAe7Y1ry6RlHKuVjkYh0Qim0X2A6Wmsjm4Byv8uB1GbfEX58eNouxzOR
	lDnUlxUJBbxAthWKHKLyUC3QKG+CAjxTeIyLDB5JM4Hf/WzRDBmryrpSJCTDotnn7kcFfNxmCpw
	eL5k8EvXg0Qa8Dog1e/qhTitgtyeCtjty65TU/dQlYIIP0wJ5ZPMKMnU6O8EKGZbkMaGzFWwhex
	RN6QPIXFlRCXy2HxFwLQ7Td5bdzjN9zbY8DmQIggJ/ykphGQA4S5Z693QAk7u5E7gGvvYRHgxFc
	K60DYDxnp4ABDnhCWaLX16yMIY69jHjXCOsFytIDrLayNRpF/CwcH7YiKfJ9LOWUSfsPt2zQEdQ
	SGufHGJDBiN+JpkM73NcyxoCJavogcUkSVS6J+UcPNK+x4Zf8sZ7yo+YlnZPj619FZAOIqCyzYZ
	Hy0y+vwfFosJ5fMDGUPjFuSMhnEKnh9P4RtsCouFfFKoNBuKjUDJiWjofKm0lwqumPMCQyj716f
	aClXvf784s13xb08NKHI/k+W8qjL7OtbrMq9VFD92gKUPP3hUYKxoUn1RTUR8zspWpLe386jvmD
	3ceZZjmRpI0FsLlgChwV8vNey3ogVsTqhqVVPslNSaIbbp/KqlmL1EUoIk2d
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr455258255e9.4.1798717223341;
        Thu, 31 Dec 2026 03:40:23 -0800 (PST)
Received: from [192.168.0.167] ([51.37.66.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm1097558945e9.3.2026.12.31.03.40.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:40:22 -0800 (PST)
Message-ID: <89992d68-53a5-40c9-a2bd-2bc57e9d9963@linaro.org>
Date: Thu, 31 Dec 2026 11:40:21 +0000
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
Subject: Re: [PATCH 6/9] media: qcom: camss: vfe-vbif: Add support for
 settings for vbif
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
 <-aFlW6-YZzG98WaK8a8ZLDVaAggt1RP3UrKg2_GkC6pZ8eLSDKzdq5Q5aYNicMgeQ_5IVOmwW1MqKY7cGLwreA==@protonmail.internalid>
 <20261222-msm8952-camss-support-v1-6-a709c141d393@mainlining.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-msm8952-camss-support-v1-6-a709c141d393@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 08:16, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir<muzafferkadir@mainlining.org>
> 
> VBIF settings are different on MSM8939 and MSM8952. Convert
> VBIF settings to be specified by soc specific vfe resources struct.
> 
> Signed-off-by: Muzaffer Kadir<muzafferkadir@mainlining.org>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
