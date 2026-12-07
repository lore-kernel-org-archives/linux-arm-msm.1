Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639640;
	b=duDrcq2/wD2y6Jzqa71zrT4IvAy4xewOuDH2MRdyUZlLxe1IPxSaeou+ONGJs7JFeul/
	 Ds/aGOCuPwp/xWZ79z2oeAglWrynF6+72fMI2u3+AmUnLK79oCHoDZsYRIPsGUVa3bci3
	 eTtRI9OTGGUjxgK4QG+av80C9TfM8LL6f520duroO+xXYBW+1B6EjjhKpcs9NShjWJNUs
	 WWXOOiZ5Sdq4QOhNMzR8bh5c1KN3Oj4GENUynCTBoATa/h1vHQ+KbBGIXo31225n86jWL
	 9WAfhn9Oj7iokZ3k9GDt3AgLmVVmhuyIKKHY0tMQJvDdnPvdC1vAuPx5J+D72Z2QdZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pdMosxKYKm88QfDfLLAlComMveRxUiYilkuAKtab6aw=;
	b=lAhitRVBH6zZRcYrOFA0aMWBvAD6wAiLPJqH6Sk1mKDa4mwbxV3bLLTCFf59oTBLaCFa
	 HoP8KFvCiaQ05GqVXj02n1NHLs9F8FzL/ZUdxFZsQ1ogwyWieQSCfFCPVYcsoxRs40DJt
	 d1ihfs0yNPhkeTXIo4oeCnsLDve3w8qbIvUr+bAH6O7xTDPiA8OpTWSZa5UojGGpvYzi6
	 9cjAoAALu3g7mBhWklN/XNSOEuCMmh+p2fBFNJwQaqPmwnfL9ZtQL8k6qgdZAAJWU69Bk
	 FVm5u8gVSWMrIjuZZm6w+7A4S3r4pHzFu9mjo7wCJ0inSdaVZdmSq8KEB1epSVuO8NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rJ3B1RM0;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1C3606A321
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC1C3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rJ3B1RM0
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso20306745e9.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796639638; x=1797244438; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pdMosxKYKm88QfDfLLAlComMveRxUiYilkuAKtab6aw=;
        b=rJ3B1RM0V5QQsccql81caLKrg0zNFb/OQWif5tmnSJRdRtNH87qW7H84zlKDwgSfCK
         qWvTqFx7i63FKX78lMTnnSgnEbSJRmkyDuZP1w8dtqRsWjv5lr3Ef/kYOYnkX7FPBlFv
         30pYBnISJPNt/QYpcT3OTAK8sgnxgVfV9Lzurxv3iRhtEo3z/LL9rdJMgMBjuaapho4p
         rGc7Sx1O1lniIEfEBarAwmtBuewAZcMoCatmQuRPh4OgCS4kLuwqAZvanPkkHpY0H8TO
         62yBzX9ShZxEABpZg0tmbQd+Bpp3fuZk+SUqll34u+Ug6q7iRi+KXeswqEnaS7CVDvi1
         oHJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639638; x=1797244438;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pdMosxKYKm88QfDfLLAlComMveRxUiYilkuAKtab6aw=;
        b=oMN/rTMpZn/ESxpmx/07dtO/CxrU6cMUpmGkGeDZHS52hHLNn3wfNzBYg586Q6VM/Z
         MEpEWwJL3PFhJvOsmdi8y8yDgnB1FRjJjMz9hYFRvFnrW+0NveR/cYGxhinrcL3Y3VRS
         wZWhRUQe7ZeE0wLgSnQ+gzwGb/+feko/b3h2/83l5t11Yx/DoTNr6wiqroAWQO4DIGWe
         RjwFAaqyP3IWaU1/vni7hTTqZgHc3airk0BB8xXpAEFZ4qROLINxgqDtnZ2no+LrB0WG
         7FXAQ/9V5K2VhT0Gyivq5bkhU3UMGWOwoc7EHoH//lKZPVjJx36upMebyDsBRFIM3ItO
         Sp3w==
X-Forwarded-Encrypted: i=1; AL+hErGaSt9iCyv2XcBiyUwFBmPPsiZCoyBkCEWqhD+uDuOyRTCBPp8ricAtf+wgbj9Hp84qoKudGLWEswdofrPU@vger.kernel.org
X-Gm-Message-State: APuU4Z+9gohyhI95nu3fdiuzgYRvI2G3a+dRmcA2DsYLltgQDwSVqoK2
	UJgHc2tdJI5Ew5GtOMlZB/GfyaT0Ego5CyIqKIQ+/oytb+jR1310GXbm1/4+ieTtv2w=
X-Gm-Gg: AZFdTZfcP7jzR0JVQQewx2jyi2rqoNq+XByB3magBqDgsR1DRGOZf5GstnZgTZZthlR
	zp2S5cxYb536DQsX1sbvCELOmTWN12iVrFP8FGw76sHw3H+izatsuESQCuxSYTyOo5T/FI7VLr0
	a3fCX2GCIsEGYVRDZ3QzWxXVzaFFrr9ektp9Sb7VV5c6LJGXb2qbAQL2G7n+UY00rmmHg1eiIbh
	GIrt3TlPSyXAQtb9l96nMZxaN+C851yA8TxVhCkCTSQ1zpKBrMU4mwGe3QT4T2Mh9F8HTvy8uHG
	JzPoKi0QkHRJ/mDeANuV1Pu3QPIkQotnL348da2Re8u+y8iJw2XyJdlrZsUbuM08tTOMlm3jjYb
	wLxz0IUMCbvRGqAl9/z1Nn2dEMD+3vQV/JIaiP9iCCp0NhT0F4n06MSpcO3QGHvRV5VKAWMrZy4
	6jndGOiD6wzEXtaByVfoMv6TcmTLBrEAa3n3q3Daw9/j3sHazArPWBkm0pC17jR4DBsBZulAQb+
	DcHP1Nv+vkJsHYHVsKTNh7bxxnIUtQoZQZAoQlJrY0LLcV4AowebTZ5DyBiBBgIOehjx2dUz+Ba
	Ppn1mzLedffIWw98sD7fqKm8Y++0oNFujaT4pgZcj54NbkisfuFtMZtVbWzAcA==
X-Received: by 2002:a05:600c:8b5c:b0:4bb:e306:b046 with SMTP id 5b1f17b1804b1-4bbeb8eb2abmr194512875e9.27.1796639638194;
        Mon, 07 Dec 2026 02:33:58 -0800 (PST)
Received: from [192.168.0.167] ([109.76.87.208])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17cd773sm131776775e9.3.2026.12.07.02.33.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:33:57 -0800 (PST)
Message-ID: <48345c31-45c4-43c1-b80e-de355a4dae7c@linaro.org>
Date: Mon, 7 Dec 2026 10:33:56 +0000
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
Subject: Re: [PATCH] media: qcom: camss: depend on COMMON_CLK
To: Sasha Levin <sashal@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Atanas Filipov <atanas.filipov@oss.qualcomm.com>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207002900.2387449-1-sashal@kernel.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261207002900.2387449-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 07/12/2026 00:29, Sasha Levin wrote:
> Commit b3c9799138d8 ("media: qcom: camss: share VFE clock sources by the
> highest rate") made the VFE code call clk_set_rate_range() and
> clk_drop_range(). Only the common clock framework implements
> clk_set_rate_range(), but with COMPILE_TEST the driver can also be
> enabled on platforms that have their own clk implementation, such as sh,
> m68k ColdFire and MIPS BCM63xx. There <linux/clk.h> declares the
> function and nothing defines it, so the kernel fails to link:
> 
>    ld.lld: error: undefined symbol: clk_set_rate_range
> 
> Depend on COMMON_CLK, as commit 8771b7f31b7f ("media: bcm2835-unicam:
> Depend on COMMON_CLK") did for clk_set_min_rate(). ARCH_QCOM always has
> COMMON_CLK, so this only limits compile testing.
> 
> Fixes: b3c9799138d8 ("media: qcom: camss: share VFE clock sources by the highest rate")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261129024745.kWnbfDxS-lkp@intel.com/
> Closes: https://lore.kernel.org/r/20261204094159.dLbRDDa4-lkp@intel.com/
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
> Reproduced with clang on MIPS bcm63xx_defconfig plus COMPILE_TEST and
> VIDEO_QCOM_CAMSS=y. With the patch the option is no longer offered
> there; arm64 defconfig and x86_64 allmodconfig still enable the driver.
> 
>   drivers/media/platform/qcom/camss/Kconfig | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/media/platform/qcom/camss/Kconfig b/drivers/media/platform/qcom/camss/Kconfig
> index 0ba39ec7fac76..c79a08f5db1c7 100644
> --- a/drivers/media/platform/qcom/camss/Kconfig
> +++ b/drivers/media/platform/qcom/camss/Kconfig
> @@ -3,6 +3,7 @@ config VIDEO_QCOM_CAMSS
>   	depends on V4L_PLATFORM_DRIVERS
>   	depends on VIDEO_DEV
>   	depends on (ARCH_QCOM && IOMMU_DMA) || COMPILE_TEST
> +	depends on COMMON_CLK
>   	select MEDIA_CONTROLLER
>   	select VIDEO_V4L2_SUBDEV_API
>   	select VIDEOBUF2_DMA_CONTIG
> 
> base-commit: c0aa6ecff92a8ec912bcc57c13982f8339def315
Acked-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
