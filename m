Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307465;
	b=XbYS/z2/NkIfA7se/sFVd94dC8RLPGSncu+7PefEylcOT4kmEkC7lnjQCtyTBpPQ3cWt
	 8/iopYZbMRCEUcKcG4oBcoURG90iTInYvP47cXT+MzaYj+l39cQ7tV2wFxUar/yK0C72r
	 m08kAPR/kHMP0ogdq/pPX/E+GiNZxscyUMs1OFutP7tVZVjNiqfU6D6w00KypsN3RSAII
	 JzpkT0q2p4xSd1ajD5c/8/DelFhhdWAyduhn25Ewr7QteZf2gQhfHMSNi1SAF38HYO0aK
	 s/38TbIsuxNOmoW7PV1bFNzQGaYEDKPl2nd02H6efoAWhpp1ToM8WxiwquOSdgARk0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=JXsStPoMb3luc6/v5d2+f3Q2SjIHYPU7tbbu3Srqnuo=;
	b=J7xR2aRm4+rogLvWRdrjlJB7TUSzi7ASPLBzqh/39XZZRGwGER+oqkJHsP9XOw1HTcRS
	 mRsFVSbHAERYM+IZsmwo0OscRgGXCpCsItEfL7c+rA5XijmbgVJN2t+Jvo1MghAZy9/KC
	 yAsDkN+J3OYnnyq7pYUMJNDgzIi+7YBkal9MiPWT9//PtrQQ2/VwgmtT8ryzISOfvrnNy
	 X2/RhX8nOemO3W3kwgT+PPGBqxAeI5lbduDHwojt55/MpbYFN48fsrv2k6VEpZPkKdJE3
	 swz3IeJ2k6P1jQmjx6s3s0TW9ckq6dBp+0ntjlrBPbbZD55LoDpbP5i/j9iuF78BCxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwoPu6JT;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038E3606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 038E3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwoPu6JT
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4d28f75d62so2448394066b.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307463; x=1796912263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JXsStPoMb3luc6/v5d2+f3Q2SjIHYPU7tbbu3Srqnuo=;
        b=rwoPu6JTxuEFsIsefoQnLEf8ltkb3Z7eciPEidaEZ6UyRHTCxqXDvj2j4pvW9jJrm0
         9QYfV1Kh0HUZukZFDE+h9bFwPSS+gjtmjkIzGtuWALhP9hAoz3k8aS9pbws6xnKOu/8+
         RKfeX4yHD0AAzHt61wgE7wSoHLqS1l0IR9gbUMF8dJXhUZe9ncukkB1UPo5ih13MjXI2
         Kzk+LXEGOtVvll7ni39kaSWqgLki0VUI9W6ef77kJvusejXOmQ1nEUdq0FzH3ocjHzmP
         nR0oCKPwT99xF4RpNDWscR7WsiCVvduvHfFjZybFPuOR4vAQN/KqyNesOXAvOXS9zg7+
         wQ2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307463; x=1796912263;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JXsStPoMb3luc6/v5d2+f3Q2SjIHYPU7tbbu3Srqnuo=;
        b=VmSdWXyIxHkF4umf1LiznB+2P0b7C1s/tkP3T/zzgU719iqOGKxhqNxWwEtEuGrUIh
         OBHQiuBlrEbyE7mffCiq1bLigGGPodrOiA31r0tw59Z302Dn7noMi9ViwWP35XNCaR+t
         bovMrlQH3FJFVP26cstj31LkC05E73QbpT9+iV4jhNqF7zEB6gVcCaaERzS9z54dI5Nk
         5tu0hrdOSGjThh8vY9u3cfuIt4TAq7kcJePQHxmO/28TICbH9cNXfL55DaeGoSwEh41g
         zU4iKD2MDkInjwIcCo2+df0voLjgnFmntvvnNsjAEIrzdcPwucQunkgBsf7sgR1CQaKV
         4lfw==
X-Gm-Message-State: APuU4Z9bjZY02wfvJyHt8wdXNLTrI78M5e0lyF3n4zRL6hDgpVBJ0AgP
	rmATHHpBTKSU8JzfofMDrT83Nf2V9dJKOqCUrTGWHSdB/VZt6PUQtyxHRAdsBJZh
X-Gm-Gg: AZFdTZfw2T0dLcE/R5subej8AOI8s2rMazimwCuH8C0p0a3cWKbpjN4DMO7tvNc9sEh
	guLxZZDBlBWiBT+Bt0X+gYbOlmyWyE5emxrJDYGLWNtdX14u7d58QJFUh/BJoA5IUhrG0V0QV/6
	Z4cJPgJrv1lKavAvCHKYLKIGWj4vYNfihdVhjQgDbjCFTz5iz9YmfZ1vcOz44we3alta9HgoS2d
	utt5116Hcwo9Bntq/pNumBmVyTKYcjxfQmewfOI2/9xhQFALsuNw1xO2CGZZWQuhnw0GCQvBmZa
	uzG57Lo0mojdshq/irH38+c/wZWGTo0NFK2j0frd0P6370uCMB8M/tyJPigHSh2+ckY5DiaIEyi
	NQRlkUrDqH624L99Plszn4ZQmJSXG59M3p6T8kIP/ReOXqx+oOuzm6p0PQjss4UYcedmNwwxUgs
	aXFKmS30Zvy01tNbxaVmiKW0evn4NRuCGrKaefVaTWAfbZM9/8TEVWhE5T8/myqXld5uDdo+5h0
	RxvbPGnoiZggYKlTV/ABIlGhdeQelkU26g3FkIcX01fqHDoUUNh3NKgaE8nseoIoS4dPk6SiKAm
	M4TZv6aBGYrmhioma9atLbWjKUPqKG4GjM9fTUqUldI7LervAv3opwUzTas9j0jdPHQ1TCqA8Fn
	2DhpFyqqGu2FlYpfrNL2H7nRV
X-Received: by 2002:a17:907:3e06:b0:c2e:2944:d6cb with SMTP id a640c23a62f3a-c513aace994mr3384393966b.13.1796307463192;
        Thu, 03 Dec 2026 06:17:43 -0800 (PST)
Received: from [192.168.1.30] (23-239-166-62.ftth.glasoperator.nl. [62.166.239.23])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c524df5499fsm57666766b.24.2026.12.03.06.17.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:17:42 -0800 (PST)
Message-ID: <7ca4fea0-f4f0-4cc9-8fb2-bac4aeea3e37@gmail.com>
Date: Thu, 3 Dec 2026 15:17:41 +0100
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
Subject: Re: [PATCH v5 0/3] Add Xiaomi 12 Lite 5G (taoyao) battery support
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261005164303.1208127-1-zstaseg@gmail.com>
Content-Language: en-US
From: Stanislav Zaikin <zstaseg@gmail.com>
In-Reply-To: <20261005164303.1208127-1-zstaseg@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/5/26 6:43 PM, Stanislav Zaikin wrote:
> Xiaomi 12 Lite 5G (taoyao) has an additional property with ID 12 that
> breaks the parsing in qcom_battmgr. Fix that by introducing separate
> maps for lookups properties in both directions.
> 
> The other approach that I tried is manual shifting properties:
> 
> +	if (battmgr->variant == QCOM_BATTMGR_TAOYAO && prop > BATT_CHG_CTRL_LIM_MAX)
> +		prop++;
> ...
> +		if (battmgr->variant == QCOM_BATTMGR_TAOYAO && property > BATT_CHG_CTRL_LIM_MAX + 1)
> +			property--;
> 
> But I found that more obscure.
> 
> Will be happy to switch if the maintainers prefer this one.
> 
> Changed in v5:
> - Fixed the commit message (patch #1)
> 
> Changes in v4:
> - Added Konrad's r-b (patch #2)
> - Dropped RFC tag
> 
> Changes in v3:
> - Fix QCOM_BATTMGR_TAOYAO enum ordering (patch #2)
> - Order in qcom_battmgr_of_variants[] is already right (no change)
> - Revert the qcom,sm7325-pmic-glink SoC fallback (patch #1 and #3)
> - Rephrased commit message (patch #3)
> - Design question from v1/v2 still open: lookup tables vs. inline shift
> 
> Changes in v2:
> - Keep the qcom,sm7325-pmic-glink SoC fallback in the compatible chain
>    of the taoyao pmic-glink node (review feedback, patch #1 and #3)
> 
> Stanislav Zaikin (3):
>    dt-bindings: soc: qcom: qcom,pmic-glink: Document Xiaomi taoyao
>      compatible
>    power: supply: qcom_battmgr: add Xiaomi taoyao support
>    arm64: dts: qcom: sm7325-xiaomi-taoyao: switch to device-specific
>      pmic-glink compatible
> 
>   .../bindings/soc/qcom/qcom,pmic-glink.yaml    |  1 +
>   .../boot/dts/qcom/sm7325-xiaomi-taoyao.dts    |  2 +-
>   drivers/power/supply/qcom_battmgr.c           | 86 ++++++++++++++++++-
>   3 files changed, 84 insertions(+), 5 deletions(-)
> 

Hello Bjorn, Konrad,

A friendly ping on the remaining patch. The binding and driver were
applied to the power-supply tree on Nov 9.

-- 
Best regards,
Stanislav

