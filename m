Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246035;
	b=E6iYtrIrSws6dFoKwgD3kMsPkz4MWV722ks8qpKIKYJMwWNZkjs6E+H4ZmybbK+Yqd+N
	 TiRINj2Cdqn6TYkSkjPwR2PMp5OF0yFCYMtkXTtNJJdk4stBxbCTkaLJ91nV3eW0v8+YB
	 vSp/kw+b4o49UOlCLZY64duRciifMUcnIcY99C1iHds+FqHOY9ra5UvhBqhvlEnNgwrJA
	 mHKn18gb2ZuHrM6NBpq09b6cJbSbKoQqraSAiLmQ+Z95+duvqeziuZE91rnme2YagfLrs
	 ZnvKNkdKmacid2N01kYWBdNcf2tPPguM59qiVHl3PGaL+5UFsAfVAdnyikbEiQkjQaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1GyjC47CPsDKzttbLwCs5hg01wGI7TwMFUBMxDgpdm8=;
	b=FU6PheIwqXzsspsz5IYcnPEOKjNJ4KTxNqcMK2FfffVFG8EeGUUsGL4Jg65j9WtdL4nm
	 i+l4Ccl4SEciA6dZAs+HwF/X9SBg9pQW+vKquWiowqslo2tYzSTHS9GfjRSghGLQsFBvw
	 HQKWlQTmlYjeRraY+lnKkU8EIqexgfTon5A0/k0gMtWtcOnTyGfkYtfqLRbDtmr+SIj/J
	 f+btlrdwsT01LLi6SUawAwxip9ikbie2he7ypfL/eSY5oulAbhE4M/RjRQWUyuCCSy74T
	 Q4bIGX2nUpLlibtwGYotPh6DViIJVQTjfRoVBa7oylmu3mKHpTtrgYOQKImeg2f5/fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L4vXLxKS;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B64606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B64606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L4vXLxKS
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c559e9bf774so470663066b.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797246032; x=1797850832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1GyjC47CPsDKzttbLwCs5hg01wGI7TwMFUBMxDgpdm8=;
        b=L4vXLxKSYWNTQb0tb0i219zobAbD9b0rLQDiD2CNbVqxGMdkuBOIW1FP424yGrWaaX
         UJ78VQowrrFL8Z1cicYMarbdaHSa6MUdgTbvILzi50fs5vMRSNiVc6T6Uu3LOsC/LTiF
         cDQvtBCOQnyuZHDeL+jZcLfg1OoHPB1PCXUZ/9QQS5QW8zEbYQ2gP98acTtkzzgGpPYf
         n2CazG0fd6wGzH8/JX0f/6FDj3SZGFEOuD2RBQXed7+NmScOH0F/+TgvOw45Ilxg2Kzi
         ub5bp4zl9Fjs0o1JY0hZCntb3dAdJZf6iJe4aWl3FxaCR1K/TBHcQZNI/1ptDJW5y2Yq
         e93A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246032; x=1797850832;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1GyjC47CPsDKzttbLwCs5hg01wGI7TwMFUBMxDgpdm8=;
        b=gsR8ceXC6gBTUO507OTJUt1J2iwpm5BH9YsWzMSHBdHtlSKmdSjukOkLTuKbmZs7k8
         +MSpkRMlng7IfFPHtecsTaJB8kHNL1FyIhLam5Z2YU5nn1XBXadWacoYbLWHf9EgCNp9
         l9MXngetFTmYn/Ys1rHJqQdFXCKDKVnkZaRNcEjCpzIpCzpPNz0me8SQtntdjDPe+GZN
         QKWFwgY6628iYBGW7D2205BL0VVT+e5GT+mGsGK1Dc8EnwkmfQsF3YxhW3XNX9f9xOMT
         RIX2RQxVaqyAEmW10bSGy/VGC/4pAFjQVS0RqpDTCkd6KxO4lhgT4O+0gdOGcaK0Wb0N
         gzhA==
X-Forwarded-Encrypted: i=1; AL+hErEKSS7zda4CHc1jtC78C7XzWERiDnBOdELRihoqVQ9D59mMfPU+Sr2lz33kEQgmYpGjz9whZnEWIP1YVb0m@vger.kernel.org
X-Gm-Message-State: AB4q+uFXiLbuW3XrOHulXf0JqyroqmbAY2q/aXYQdnOMmkXQxAjkxiMf
	IJJRoqoOJWUSwFHeQE+f4vs4r5TeT1FW0c+mslAUCFbjsF6fg0Md81S6Uw12rs1C6OU=
X-Gm-Gg: AZFdTZfIpvnkCMp0V8ynl5nWomCVDDKH4X53SiJWyZPDF/KBhSY4vx1AI8gXQR5PzQ4
	uEJM7tMojMhOJP+owcj4JSmFSJgveY6aFpkQZkskpQuztm9dT/b8y/QweVqM1nB/wXS4888qvI9
	nLjVo3gZXl2uS4USKJVNUGBzfqXXzwar+MXcqYZ3C/0v+w3DbFtYJDz8YQDTUkAwhn2EsH5+x97
	S7TbCfOVVEmwa1IIDrX147+Thpzxt/mQo5tdNprJTXJfeZkZbQeg3kDu2DipXo45pBXllDnbXDK
	bNXPDRbw5CLDQNrGW1RpAnZIyox5k6kfIvmwmtfL3zYHzQcLpDsQciTmjYAOTqeJ0xUBd6p5dBS
	z56xzM6ukAcBOb9FzQJJlHkN8GHLZ4puZODdXx/6qHUy4hcBl1XSJUWuIBCsuVab/yv/gc2W1AZ
	Rotc5Ej+d1KKA+xKgCJlftEQPgcjN1b5SaEdG3L/oFlKZhxuCot6vSrtWwFN/c5yt5DQpPJOxud
	dhqzjKwkpNQZIYGKfgkpWSt4ok6fT+Ch/PvhtwM15DcRY2JX0jBVbXxRh0ybStDov8/DidXDCGy
	jzheTfIPcTYuC/ooFJIeHRJ0qGoK8vsaT34r0MrQCLC8QkP4cYYJ0NrHqp36RD0=
X-Received: by 2002:a17:907:7b86:b0:c51:268c:a129 with SMTP id a640c23a62f3a-c55f3981842mr367042366b.25.1797246032482;
        Mon, 14 Dec 2026 03:00:32 -0800 (PST)
Received: from [192.168.0.167] ([93.107.68.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56016814absm162881866b.7.2026.12.14.03.00.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:00:31 -0800 (PST)
Message-ID: <fc9f15e3-8167-41c7-aba9-1ebc4aa7e9bf@linaro.org>
Date: Mon, 14 Dec 2026 11:00:28 +0000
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
Subject: Re: [PATCH 4/4] media: qcom: iris: Fix DCI-P3 color primaries mapping
To: gollusciolorenzo@gmail.com,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Hungyu Lin <dennylin0707@gmail.com>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
 <v9_cNFWcijA9fOdmCQdSkYWFoERxYdDDhW6efuYEe5AkZ2wBtBZEOPTBEKOIo7w6sp36to1uL7Y_Few8T2x5Qg==@protonmail.internalid>
 <20261213-iris-pm-irq-fixes-v1-4-f056af12509f@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261213-iris-pm-irq-fixes-v1-4-f056af12509f@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 22:59, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> iris_hfi_get_v4l2_color_primaries() maps HFI primary values to V4L2
> colorspace constants, but the DCI-P3 branch swapped the case and return
> values, matching V4L2_COLORSPACE_DCI_P3 and returning
> HFI_PRIMARIES_SMPTE_RP431_2.
> 
> Match HFI_PRIMARIES_SMPTE_RP431_2 and return V4L2_COLORSPACE_DCI_P3.
> 
> Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---
>   drivers/media/platform/qcom/iris/iris_hfi_common.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
> index 8c8f5c34a..36a66335c 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
> @@ -27,8 +27,8 @@ u32 iris_hfi_get_v4l2_color_primaries(u32 hfi_primaries)
>   		return V4L2_COLORSPACE_SMPTE240M;
>   	case HFI_PRIMARIES_BT2020:
>   		return V4L2_COLORSPACE_BT2020;
> -	case V4L2_COLORSPACE_DCI_P3:
> -		return HFI_PRIMARIES_SMPTE_RP431_2;
> +	case HFI_PRIMARIES_SMPTE_RP431_2:
> +		return V4L2_COLORSPACE_DCI_P3;Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

