Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514890;
	b=ffcQ40344F8ILUHy/w85qMwbS2LtkpvHbI/tFWXFRtSpGHQ3gRWCM0+Q1QCGj53y/rSE
	 u5rF7UbQS3/+sp2s4E9WcYrHRBPg6AX9iFRZ16yW8d0L4rdPHk7WYyCfWKhVxofQWy1td
	 b1jHn9uEdLNbX0dVqcSms/qhhjJdlknnWesDlx8OA21l9lc0bTPUbIwhurqdFYeJbzsfu
	 K+sX4pTQHUDQetVUC0l8a5GQpyRj2cqbBNvlTXrwnhMWbBZwBz+2E9MBkq0ElYHadsA0E
	 OxAOhlgbf9CyFw7mIYJtWw5ax9Jr4n8TTdaW81wE+aVrDccmu/v+mSSGkjWdjDNUk6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vYs9O/37ZNHQysp4d8XHraSPCJS0f2sLAQvUWU6tmoQ=;
	b=Dvq57XDrLmg07fi+0AeiICiKs8UbP2MaXvx/ZPCpS6n2lZ1+mfj+IgpLDdgugaZpDQWz
	 asnWqUG6REDqqF8usvrqA3xW48iLZgui4RKDpgMVAc5ANtSB3/aDzVtDlo0wSUQKwzYHN
	 pAXmjbkKK4z/uILRidxC3qFyxQdO7S+T8aGN6aZlHv6/jbrkQ3wN75QMCBjaO3nk7FfJl
	 +dRcEDHpmZHPwtqMCqT/lOHJUWOWEiLMm9uNh5/d2MbG2xtXC+90VHrAt3lOfplC9zqwF
	 CdEhtYUZSl5noJ9Hjd0NeTxmzoW7TqGJ9wiKsmXzot61VL1fVuGTw4bYfO5ewjv5b8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=d5CgcIen;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF799606A332
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF799606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=d5CgcIen
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso438397f8f.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797514888; x=1798119688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vYs9O/37ZNHQysp4d8XHraSPCJS0f2sLAQvUWU6tmoQ=;
        b=d5CgcIenZVGe0OeiSTsMN/lFk6JmGjatnkaiW/2GKo7X3dAZyuHAD7Ht/rni4a9fJo
         dMHQbEgmwpgt4b6/aIvbAIdBL5CEnVvRrdNAxU9SuJgrsWcNLeCzndI7sTgDVF6LafO6
         ALnivc/4Wo+VYJwBhSBvwriKH3rvz5/XnSA6iPxg9rKnw9yuEYwN5oA8SBo+I603iL5E
         KwDO3RP53t1YBW4I7vrv7yHNKeYPEduOQ2gonNpof5fDPW2qSUS5W/DxcIkL72qwAyFM
         dabk+eRsZj74C3kwP/P/aQmAkRYOqaSjp9oH9jF9igSAmumpHJxr3wUyLlVvpzVvWou8
         l+1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514888; x=1798119688;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vYs9O/37ZNHQysp4d8XHraSPCJS0f2sLAQvUWU6tmoQ=;
        b=mrhb98JXhEcinIUnB/VJjlNuNjUs79NtHPF/rufi4lWMGfNcbRTsUAiGMEelrFpdV7
         0lztk1Dh2SIhnDxBLBI9/BbmAq5OLuLVIzkuGQ+ZTggvQ/V/1LeyK2Vsy10GiMZzUKQ8
         0QkidYrhcDTB+weAsBVTyIzIuw+QFRJUghVoiWKBRmDobwc7V0tdZmjb/gC3GRyGjUCN
         gHkNnrj2FrXxZE3O+tQWPK6I0gywlhkGMRZdj1QyhAP3rZvQF0Et3n2ZoZAsAjv2+Vxu
         SeRjKlKoG+UIiB6v28jlK4pYPMIqDOg+i8NkccfSCBsPpiJRba5IIgiFCB9kx2RL+6Vi
         dGEw==
X-Forwarded-Encrypted: i=1; AL+hErH9TNudZ2P/zbvzN1w7PfhVBBGLdhyNJIVhKfmJLLLSekbwuqRFselH71DRZwR/S8ZfJVFLPN7lbUAI11DZ@vger.kernel.org
X-Gm-Message-State: AB4q+uG7UR7LhHd90eGWPmjV7j1nUy6HC9FIY5zus2B5oNKnMPCAmvaa
	UXbW7Y5cZQn8YIM+oz5Acobiuxt7w6QKNrbSVGA4tm6JlaLe0ixQ6TAZM7LT4FGvL6OTiigdGu9
	Vi83hWbhx8Q==
X-Gm-Gg: AZFdTZefOQBMn0vW2GWLviDI3febv99ZQNLojvMUz9YYHB+6WTlcVFEXmbE0miHil3a
	KORbIosWMycpvmHnPJ6OdF6AhGspb1DQMxtynI3bucbDDWJ5fq7eIfWZQnY15krCD7N00CGe14p
	d74/HyKz6IwGcU4QfoG7CVUq3mYn5kCUmpiMk55GcyxPJKlLAUI5hvYke3VtZWIp7z29RFjxloU
	0ddi9jqI4gjIWyiykldK9c60xkbFKoE4WbXaYIlRtqorTr2vY8JyNZK3gL1iDN6YI3q6Rs1BMSk
	ZS9HAV6aKP+0D33ae+q6gKcRcYVEJBTCKxZ55I8LGFy7pt2hGzTU3pI4+c+M9uJyO6BkQI/OSyE
	zhxUIG9iN3xrf2dbxiVqYamO4HGFN/XldUCpnI9LADBur+bJDVs7nyROualcgxdDpe0wIIM1ZCU
	YOXUklFIBzVS3YRrnke09AXqOFlzpTW9eB3N96zuf8ZJ2w5RCHiImRisqgXZ6I/swprlJQoI7g4
	1/ZoquEa3paocyDptXRDVxu/W4etgzy5g2bLr/ocpiumlIO2Hz+3B5FyIex5cwoW4vkuC9vlGlM
	KiH7VRGsmbZeMW0IJVpThTHpF2LJgrXXZzZzeCgMNkSjQJrzlbZeNWY=
X-Received: by 2002:a05:600c:698d:b0:4bd:812a:56e with SMTP id 5b1f17b1804b1-4bd9e069888mr31502605e9.4.1797514888258;
        Thu, 17 Dec 2026 05:41:28 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm13572502f8f.51.2026.12.17.05.41.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:41:27 -0800 (PST)
Message-ID: <d4936196-358c-4326-b8b5-8fcb8b49b1f7@linaro.org>
Date: Thu, 17 Dec 2026 13:41:26 +0000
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
Subject: Re: [PATCH] arm64: defconfig: enable the CoreSight ETM4x driver
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
 Leo Yan <leo.yan@arm.com>
References: <20261217-defconfig-etm4x-v1-1-f4b32cf52fd2@oss.qualcomm.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261217-defconfig-etm4x-v1-1-f4b32cf52fd2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 17/12/2026 12:44, Dmitry Baryshkov wrote:
> The ETE of the CPUs on Qualcomm SM8450 and SM8650 is described in their
> device trees, but defconfig doesn't build its driver, while it builds
> the rest of CoreSight.
> 
> Enable it as a module, like the other CoreSight drivers.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   arch/arm64/configs/defconfig | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
> index b1d57aa26cff..ddd054bae0da 100644
> --- a/arch/arm64/configs/defconfig
> +++ b/arch/arm64/configs/defconfig
> @@ -1840,6 +1840,7 @@ CONFIG_CORESIGHT_LINK_AND_SINK_TMC=m
>   CONFIG_CORESIGHT_CATU=m
>   CONFIG_CORESIGHT_SINK_TPIU=m
>   CONFIG_CORESIGHT_SINK_ETBV10=m
> +CONFIG_CORESIGHT_SOURCE_ETM4X=m

Hi Dmitry,

This selects PID_IN_CONTEXTIDR which technically has a performance 
overhead and isn't desirable in defconfig.

Now that we have ordered decoding [1], when using ETE with virtual 
timestamps, PID_IN_CONTEXTIDR shouldn't be required anymore. We planned 
to make a change to add a new config that separates ETE from ETM4 + 
PID_IN_CONTEXTIDR and put the new ETE config in defconfig. 
Coincidentally I started working on that today, so if you don't mind 
waiting for it we can drop your change.

Thanks
James

[1]: 
https://lore.kernel.org/linux-perf-users/20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org/T/#t

>   CONFIG_CORESIGHT_STM=m
>   CONFIG_CORESIGHT_CPU_DEBUG=m
>   CONFIG_CORESIGHT_CTI=m
> 
> ---
> base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
> change-id: 20261217-defconfig-etm4x-c164d7a25e55
> 
> Best regards,
> --
> With best wishes
> Dmitry
> 


