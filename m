Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630714;
	b=lDu+CiSW7xY5y7K7yAELDeTXVRMVX70Q9yqwkrFEJwiMQTUXXMWYUpE7tMNSBgzWls2b
	 /wKyqjbjQOPg3kNTVBF8zFuKCgTM7WdCDPdzTNLAaNovHnWwVCdl5bUpyqXSRid9ALtrE
	 gEa184qpnrr+U+F/tBUbR1Gdx2BHcsCHhB1+zAK2sWF4AxPun18c1qFSyVXDp9sBk2gig
	 JMAsIfhkrLwtuuY6AC1+/F2sOjUSE9Pn1VuenFv/b95LWS3fInM46dm5CY/2ffImQ9ih0
	 0R3LvgUr7Cv0KGg4FGNwTIx4kO9WaqE2tA1XN+EZrF7UM2cFV7jX/pGez91kE8eIUkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=JS+bzXCqPfLefkTgrh5FHZzG3bXiBKx61D9ODu0AeCM=;
	b=HTCetkgXmgWXlO/lF91iQ98QjamphBqVkfhDT1pFI0i2mtO9R+S7KNN49loxfo7Yea8X
	 NtObmC/OGuohM+sXluIrcfxcxgPa7jbpJwfy3DwrNMKxNzQOzXRn3chK3/ZLZJbuVio3H
	 bgmf3XlSMj0fXaPMZFZBeLgGfdpbOiGS+CqqiiEq0dv8Pw1a1wuH/SeiJrVt64RgPxoxh
	 /kVaXGSVX7YL4ik1zfxbIZknWwFYOCZ8Jq+ssCfhAF7dz+pZqEJRvtEvv3sJWGJRjFiSR
	 fAt333dmFiNWIebVTknLMouWLOvLnAkRH2u4BvwlqaagkZyZp7ZjjX8CXc8NQXkEgfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dHEX1RfY;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8222E606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 08:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8222E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dHEX1RfY
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39ccceacfso56227e87.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 00:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796630712; x=1797235512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JS+bzXCqPfLefkTgrh5FHZzG3bXiBKx61D9ODu0AeCM=;
        b=dHEX1RfY9Bgh7ZP2pkIzfMDDPVfLeocft8fUY360rKuTeI7/tAQE7eaqeEbA3dD1V3
         einrM9Xdw73Em1I9Y4/L94JX87cW6mp9e5vJUMa0i7yhvnhABX733mhyPwPmJUickdFi
         P0eGoFi7ryj6DZYpz+xCPSPytdnbQ+hPM5T8MCbM/p4g2nr/G3gUWicoDlWSmkH4ar/g
         Qt9lW6JrBvMlh1fFX0X1HpMXdKDMrf7izdrlep/2EaeRxmS9ze/Gc521NiBzfaxnu8GW
         uIwmCNk3pIF9ta+FxDFvrCmpyPHBgk1YQzjSSozWnZHDNfKi7xuRnab+BZHbx8Qd/NGB
         rLAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630712; x=1797235512;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JS+bzXCqPfLefkTgrh5FHZzG3bXiBKx61D9ODu0AeCM=;
        b=rCDDeRFlEFXPGanr/8Y6ba9JmkiM0ve9NRMCjOrcBVfajOvUDfz+S8/v3ExsqZcBe5
         n69cWs0Wgnqcfo6itwONLZbZ8Axv6QtwWXuakxkYZPP+CbMAi0idVVjST/XwuFroyayk
         1qtqcELIgyxX0VX2+Dtj/Y5xSIHKSYBjKXEZVD8++tuNbTQ6oceGoZXdcxqlyJrL7xZ9
         Vl4njPY6JSDT/1lP+rZJqwpdTq/H2EnaPoWVui7Kk69x5icnf8si4aRUpBGfwk2feFrl
         OLyhCMwTzthZE02WhaaXheb4TwfzGpzVO8CTigRIkC4gUEJ9fmp0rccCQga0yeYWtSno
         7EVA==
X-Forwarded-Encrypted: i=1; AL+hErHbmMMQ1dZGQp48I5kf2nxyh/QYF0KCslEts05VgCmo+A+nb4R1D0yMHPRh93MCJdITIqiEb0FO4SUS3dLx@vger.kernel.org
X-Gm-Message-State: AB4q+uGnjINgGLyTydbuvLhYqBRD7TuBccywNO2eZeasUT4tu5UDcbM4
	qbR8PEOfTIEqGF2iH13IzSmwA5brkqO/y/DWFi6wqe8GdDsesbKhPPHHgrpbLTPlnTI=
X-Gm-Gg: AZFdTZdWheJfwMomntsbTprNUdAYpnsi58esHbRwUNJ/qsrwMhoDsJj3/nn2BWBP1Ie
	pM1UoTQE7enz+VksK5qFRny9Ts/SK0B/ev9QQxZfHzpyyJ3GhU3vmjJS++u6dToMv70kJ1zrx9j
	rLwkIE8X2hBh/0ee/fG113CKu5FtP0WEzqbhIzj8eF52qFGbonsIoFLxpvJX2d02CN3jTIs2o4C
	5h7Pv7SDZQFq/OqzOIvyvoQsfhgRet9rNiGzKsYLHHZBGxCLcNNp/fglmjuJWgn2Q8PjW0qtxN9
	IbtsUxn+F9fDJ/ozhBwlKRRHFYHFeaJTjcLk7Rt44GMnl5edMcSIVls13b4UGoEql/fonMr9LAD
	0ntGwEEFxnXczwq80N4lvvkyfUiOz5Ui1zCXY5cYh1MtJpNhNYH/OhOr6NsL7f7dEOKXYmtlPBn
	xn9o4366BmcNmdUDHQNPRphFSnMuzvlrtgJz1OglXNvxA/Qo2BJOYAf5zaGe8K20x+KX+rcmrQ7
	Ra1Ba9nFZ2VOuiHs11OOL3cehL/hUikI0U3yCsAyDzVPUjGic4Rbcs5rMVDqWbDNHi7nBh+Ng7M
	3tYl3ciO/FlxBKNNKlJFTeSw7mM2Coz8BryUCshkaD7l8R1QqdGQ0/eFXZ0vPzUf6jWQ95m3Sc0
	WKZ7ODg==
X-Received: by 2002:a05:6512:3159:b0:5c3:8f67:419d with SMTP id 2adb3069b0e04-5c38f674372mr973630e87.3.1796630711693;
        Mon, 07 Dec 2026 00:05:11 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b01f9bb0c9sm14325501fa.24.2026.12.07.00.05.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:05:11 -0800 (PST)
Message-ID: <73159022-cc6e-4603-952e-f1cce41acc36@linaro.org>
Date: Mon, 7 Dec 2026 10:05:05 +0200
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
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Atanas Filipov <atanas.filipov@oss.qualcomm.com>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207002900.2387449-1-sashal@kernel.org>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261207002900.2387449-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 02:29, Sasha Levin wrote:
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

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
