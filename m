Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134311;
	b=mFDdS+yozFD/7yd6UTiOf5XxpQF/gZYbFLnZZu8i5YP10+RevGMrqd7cI5Om2FiE/K5a
	 MZcyo7nCpUVSW6QOj5jsikWBu33OpYyt9xuZzQbuHjFyghstfZyULtPIzqG7851fhFRgB
	 NHGTVKJuhV/26TkeFKp4uEuUD9zxzTIusjmW1eQBIj0hNr1fvOx6b8jitIOQBYRxeYjYM
	 7avSGSutCQvncRRJsf4n/6UZCD7uLvxTi+Z12asD8zIWWX599feAse0Hrxf7yMuc7gJSD
	 0uW/baPcGMUDFpRxSDxbEdhiVsSsBNLgiNbo4gHX1PFsHlO3uc9ghn7LnE0C8KtLAXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=e/TtCqOzzxt33oEmmL9BR4O4En2inD4NDi2bmfcHOBc=;
	b=lHNrDUoksgGdvtuD2e/orH8mGqrmHqFJybNDoVw4GjyrOsIPrRGIkRZAPlVC2DrA5WnN
	 ImsidhqZTSbX58ErkQ0cxbo3cBBhDty4BUSNvjBRWLiXYQ8kgrFyLtwB3v8ltMYJny0/c
	 12xEkBN31kdpU8xIAJ3VOmYOmwl7XQCBrXi7lj4E1cv3JskHBAoGj5KWCkkjZRzAqFLYu
	 UFzIqJOr/ygl9YATKhVzX8d/3dFCP43f1qAJSczYk9LwkAQrXeK7f/3b6vZVoSb6/F56u
	 i3evMSxyBWDAhq7ZqD4ZDI2itqX/WvHlvp5doFy8upXIPzcxnMvupqRFedq4TMsZJHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="vASr3Fq/";
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C683D606A33A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 14:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C683D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vASr3Fq/
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c0f0e04628so1026463e87.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796134309; x=1796739109; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e/TtCqOzzxt33oEmmL9BR4O4En2inD4NDi2bmfcHOBc=;
        b=vASr3Fq/c8gc64U2iHco0C76V1uB+VxfOA6Tt+fzulccoTwWjBfFQK5syx7PSleFO2
         56nzPCmd2kNh5osAROLdcuNhXZdkVxrrVUn+wTHpCCwp9ToW3N1CyxofupEtgIITeHh4
         dElWcbyRnFGt4SLcM1+kc+rGvRbHMwThsWawfiCx6HnKITa0PWYfC3GqQcBIRJyv+dwn
         SXajyb8mvTSDOTyXsx3xtL7iKbW28m9SHNuMFbQlm9Uk9qIC1Tqmq/+csdUhNn4LDOTU
         CV5Oa95lEj3NaLz2jFNtGC3H0VVI6dY1BWbtRTPaZHqSLaSS09+ZtxqdjyvoCuO9kUNG
         e5dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134309; x=1796739109;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e/TtCqOzzxt33oEmmL9BR4O4En2inD4NDi2bmfcHOBc=;
        b=x+zASOZzCt126eiGWBzCsYaRTrDkfT3FmlxNsXSJnFdR1iMlxuKm+0YUt5tNZ+Ih41
         KDXfmomesgoxGshJS2xj+ZonfnpBsusFSurezXg+JyvLLDIFrj4QjxF/V7T4rGsB8VAS
         3PhGocSLcypYRlrK/GSuQUJr0fPtw6NFp976cvtCSQG8p9McYV3ze2DKrUrULH8w88Xx
         dZCermvtL14rGhoLWol2zGWW0E552pCX9uwzIfb7o5XWl9vKky2pt6AQPp70+E+3Ajsn
         uonPLsB703WDSib+wNCpUKx+dolXDl0aGz4QQC5O/NygKQweAJMzqs/P8xIqjYiYmhuj
         YAfQ==
X-Forwarded-Encrypted: i=1; AL+hErHEHLXwh95xI6w1cjxD7mQQ+rDsS2ZISiAeVsT1tMSqN9lSsfhbdPyYbA5vDGbGsZbGwVGs7faOL3Bbb4V7@vger.kernel.org
X-Gm-Message-State: APuU4Z/bVt5jOmYMphg2XnNBoIQfePK6dWUOUt4Cse4xOr6+Q85ISO51
	2vvOwYzrxHm7xX0u1qCxeUk/J5MkKg9tdFoNfVDQ+e3wqHeAE229CJHtChCuzKONjvU=
X-Gm-Gg: AZFdTZe8RlGye9OMnkuBS8uEcYJIdm3s53aHSoHZ130Oz+5lDICFKmbCGgnRcqpvgY7
	u4GqD6DYutbzc9HJuKmHxXz+QAPvXH/Cz3pNYcNHXQSkkqSehowWN/U56RYyOBDVOFEDR8XafUn
	roQmtMKRME3y5mdk0IM3WksthFjTp7pCF6H6Y7DBL/aa/dTp1Xs2d5It2LBDgWPYyk2JwBYSNAK
	VxIjSFNNZtW5BuV6MiMsQKsd2zr5y5/Dy996zdlL3KyP17GhfMGqgdFOo4b+vy/WnTBxVvp10vR
	LJXHxyLuM2fsI5RfE/PXknmjRDEJI+J+iUUvsbQeuXoNtjZ40gResszKXe96uVscJDDWQJXXamO
	AmiPu31/LhVtC/IpYxVOKW6cBtQYqFTOjhVLp4fwHVhh2RoWruJuWjl4gb7P3VLrfVYU7JFJvu6
	AeAl0YUtR4ySa0REGEcoWhlZilPDy7MnD8mxz9uFmVb5sbtYkC76bywYseiOxsbbbpZpW7s7JIf
	zse9q6+mQHNUUotpIIZwfLYrBHlJiNb1z8BbAqPpr8EKCQAoqhdXSgZy+5ZMV6dkPopQC1kvW8f
	s7leGWmBXR17hitYVYGbU7SFH528tMFaxuMFceOXNfi9qeXqEES//v/TsXiG3piG5EjAdjLAIEX
	mGmsTVQ==
X-Received: by 2002:a05:6512:1048:b0:5c1:4e17:1ed6 with SMTP id 2adb3069b0e04-5c1bc80fd9cmr11475576e87.6.1796134308969;
        Tue, 01 Dec 2026 06:11:48 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcf3392fsm9280880e87.9.2026.12.01.06.11.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:11:48 -0800 (PST)
Message-ID: <76e8da6b-5df1-4464-b831-eee5b7e13068@linaro.org>
Date: Tue, 1 Dec 2026 16:11:42 +0200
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8650: Fix swapped CSI*PHY &
 CSI*PHYTIMER clocks
To: Luca Weiss <luca.weiss@fairphone.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Luca.

On 12/1/26 13:09, Luca Weiss wrote:
> While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
> "csiphy0_timer", the CSI PHYs 1-5 have those swapped around.
> 
> Fix this situation by swapping the clocks around to match.
> 
> Found by manual code review. Since in the current camss driver both
> clocks get the same rate set, I don't expect any changes in behavior.
> 
> Fixes: e8560ac937d9 ("arm64: dts: qcom: sm8650: Add CAMSS device tree node")
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
> Not tested on a device.
> ---
>   arch/arm64/boot/dts/qcom/sm8650.dtsi | 10 +++++-----
>   1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
> index 86fbb0fd6472..bb771c95c3bc 100644
> --- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
> @@ -5492,16 +5492,16 @@ camss: isp@acb6000 {
>   				 <&camcc CAM_CC_CSID_CLK>,
>   				 <&camcc CAM_CC_CSIPHY0_CLK>,
>   				 <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
> -				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>   				 <&camcc CAM_CC_CSIPHY1_CLK>,
> -				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
> +				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>   				 <&camcc CAM_CC_CSIPHY2_CLK>,
> -				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
> +				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
>   				 <&camcc CAM_CC_CSIPHY3_CLK>,
> -				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
> +				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
>   				 <&camcc CAM_CC_CSIPHY4_CLK>,
> -				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
> +				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
>   				 <&camcc CAM_CC_CSIPHY5_CLK>,
> +				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
>   				 <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
>   				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
>   				 <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>,
> 

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

Thank you for finding and fixing it. Fortunately both clocks are
enabled/disabled together, and the issue has no impact in runtime,
anyway it has to be fixed, and also the example in the dt binding
docs: Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml

-- 
Best wishes,
Vladimir
