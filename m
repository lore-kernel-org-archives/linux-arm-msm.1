Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108256;
	b=rzmeRypKP6IsK/fQOUBfHgCYJY8WsNZBPPtcXHXG4Y/HrH4IBQDE3t/oqmRSMdmYaYxY
	 3kmYcwYkPBVtImb9/n/KeNQH4GaPpU+sgJJBGYKOvGCtqI3dUiGBWsPRToznKGSjqpUvz
	 WlAOdfIUl1K7ikTiWc+yQXyPQO8CC9eQyboiDqGQoWKFC9bM66E4Vr5XZzym7RcfF8nsB
	 7RNbP+Vbr01w5Ur9G314fgw2yNXQEEEpWllGfLEGjoFDl09r4TRHJNadjFLoPuld9ss09
	 yL3K4VOLemKOnc1N86QXcg4xlzHO1nq6nwZVO2upAdp07mwoMjre1JWvBkNxEVrf9eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sx6ZdEjZkE7nZDu2C6f28Or4IxgliPb6xnHY4g4OD+Y=;
	b=gfPViUnDlfwluWUqxg4ue578KaAH5sWoDN31KKUqJWYCfd8ujiS3AsIFVnMBU45W4eD9
	 CXbLoYckeZtRtpJkTLjdUR17eTqabs0g/xU4TVaaMrLD43Q/G2CmsoLI+tGSpSRGitLQX
	 JKBmbMx2pzlUmf868SuBHS0HC9PrM1SkddcZ3kW28tG0qT1LMk5wkXTUeLUqyvgV8Zf0O
	 uXkKVZo1XG+/Mi5H9Ltrw5QMxrrqR0ZRsCs6vc84FLjOVr/0YKdUGAFR1grf27X6NoVlS
	 OiByb5TvfF7FDh6M1U6Q82js2avH4D//+bjtfNYW7+g0buYcWuJ5DulgVFYvDyvDZ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HaPR6naZ;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F22606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 10:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1F22606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HaPR6naZ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efce145bdbso1588442f8f.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 02:30:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798108254; x=1798713054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sx6ZdEjZkE7nZDu2C6f28Or4IxgliPb6xnHY4g4OD+Y=;
        b=HaPR6naZJ+0qhdbH4Jun6kRic3EUztHJ3r6Li8l9AZgkLQRhutZa3Dk5ekhgmw4EvT
         vrgro7UFoUKmtyN+0ZEL0uuaBa3mRF5xIU+VvcZh5fGwr5oNV8/PvhIgZ2NCFplbXKwM
         y5GBYEDjxcIssGBupmC3GL77Q2RIRI9RzYGZkoqtDioQ0Xnva25xgB7SIYGWjuwcYqWN
         pF0BQVySMnGBR/MPYg4K83t+lgPe+mlEM6LqCLOw6Kguovzc1PgEEfBPI9FqfUa3ReF/
         Sa6Y7rc9LH88WWGU9ozK8+TruVZ1+v5pHHibXmslVDt8b1q2v9gEQYOAKKzkTRARz3ND
         ztvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108254; x=1798713054;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sx6ZdEjZkE7nZDu2C6f28Or4IxgliPb6xnHY4g4OD+Y=;
        b=sBmmsohh6YLZ25ZBmapL0rKzC/BgOWtLMHaWHJeigkTGBEdztNOXawBZRZZoFoH1sV
         NVdTKB/NdSDoEMxWGWa2oESfiqiZTUDW19wfDhFuSlzoQJqDV11S5jQenS4iQp1G52SN
         caWVT48RBMzPHqxSOwxBhvIVa0arcRyHiV/iN8jZyhkVzu1gjYJVT+8taYIN8MOhxR6t
         lufojxj1aUrtA6WIsLpLP+2gF5h80o0u7OHH7zJBzlNYb7ELG39uZl8B97sZFbKwzr9F
         d8DJWeF15U8AcVD1ntjveVQggdXSLo3Ltk+9LjjXD4SrftNgEWoB1Sma4zDlOCEcHzJY
         SIlQ==
X-Forwarded-Encrypted: i=1; AL+hErEj659Mte/i+M+soumH5AvJtw17NeXgLDfM0WVfbMJcbZAzXjrlqKzhofVp3v/e4BMOZaGyVhnCJK/lZ6as@vger.kernel.org
X-Gm-Message-State: AB4q+uEwqfIW2Lt0BSqViFPmL1bJC7WzlC20bCQXF9nY3r7ILk4H2uw/
	FMemp7Ytly/NPPX5FGgVV4hUQGKnLngbND/DMyJAcsAdWdjyx8NGrNsYN50gXF+2LhA=
X-Gm-Gg: AZFdTZc/fT3mFGvfSpEbwPeGxkZSiFNv/BGZ2azpwOJTWJgDRDUNM61YI8Vkd20YyTZ
	nrv4SZoel//Q2pedTh73qhrS4W2wxbqygTr1w4GT+UPP8mMskxbINb8jz70udEbCZhyUgsKmTP1
	yPtlvDBth/pQJAJWiDCCxV65zXgZSGjgNPlXT+/zBQqcuJvMPsB0dTJnVjQO/y61Q2DExO/QnQx
	8xLo/PO316dT8I1CRkGmRFa3hGh4ktjfs6Nkry2a+SORUp3s+ayYbeac/7fFP7VK83YfT8KuEe6
	afCfnDxMnyqHooqwPp+y/K1qI8+WJZ+3dFv6R1u1MN1MziOd5ARmSgFsSufyb8SYgzCrsqqpqyM
	mHT7iTuGL56smKcXNHGLD0I2Iyzy+yrsa1RR09vC1AGzzSvxfSfAkd2BCxTOC7MZl9yL6tQKE/7
	moMQ+fGHlIo7QbqsL77alWQEBkGFMnRUIMDE0cwZeNpTNL1+Bd5k5qZiDKVKM2vnhJaO2rWwyWX
	Xq81deP4C/1BOypKdlxxsPNbaHYVlnnrZMKV89dW73Lk63YVkV3d6T+T+fXPSiGnTSdLgYrhH4i
	ns0djqvdN5hYUJ6CVucoWl5r7Csr/PaJfvDfLcwTupb+OqPw4R9pXJr0bGhPOQBg
X-Received: by 2002:a05:6000:2381:b0:4ef:21d8:f24a with SMTP id ffacd0b85a97d-4effb7a5c3amr14935556f8f.1.1798108254164;
        Thu, 24 Dec 2026 02:30:54 -0800 (PST)
Received: from [192.168.0.163] ([78.152.199.105])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm11600753f8f.36.2026.12.24.02.30.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:30:53 -0800 (PST)
Message-ID: <d0b00c43-b2bc-4d23-800b-9abd32c9e9da@linaro.org>
Date: Thu, 24 Dec 2026 10:30:52 +0000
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
Subject: Re: [PATCH v2 1/3] dt-bindings: media: qcom,sdm845-camss: Add
 interconnects
To: emcp@enser.io, Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Robert Foss
 <rfoss@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224-b4-camss-sdm845-icc-v2-0-eecdfc9d4822@enser.io>
 <20261224-b4-camss-sdm845-icc-v2-1-eecdfc9d4822@enser.io>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261224-b4-camss-sdm845-icc-v2-1-eecdfc9d4822@enser.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 24/12/2026 03:22, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson<emcp@enser.io>
> 
> CAMSS on SDM845 reaches DDR through two camnoc HF ports and one SF
> port, and its registers through the config NoC. Describe the four
> paths, named as in the sm6150 binding, which has the same two HF ports.
> 
> The properties are optional, so existing device trees stay valid.
> 
> Signed-off-by: Erik Peterson<emcp@enser.io>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
