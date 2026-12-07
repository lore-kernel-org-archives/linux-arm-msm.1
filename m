Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609525;
	b=1/ER6NkwYuhcOE0JsMdNN+EVq34WdUPZzd36+7XBsOjvsyG0IiLoG8EAas4l5vcjH240
	 wWHcVL/qu79f/+dpBR7qL1hWVfFr+anyqBqhDjD8FcSuwnnv9jPLUPsKUXtq3YvM8QlwI
	 8IKLd0S/ax68ydzacjBJdXzF+dQxS2+vracH5i1hjrTetK2oESM2kFNhmws+nPH/llEsD
	 tQD3SJ6+PcwQFxZwFB5bmyJY28/cJeVgla30d7nKtvhpiy1ruetV4jH/1ZdztuU7jVoo0
	 tIulbJ8kXbkdymT2SquoEtWOsGvZHDSQexBPP/9vSVsCsJ+h2PtUcoYofVi653LSORQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=88Sp0DiZWgCFtHgTAN1CdLg4BCU/0ZiNucpH4+AJ3EA=;
	b=HRqv7LxYpvmNvhOn9/kaduaS6449VPMqLS9peNm9byEbZz7okrM87SYoR4echx6kgJ1o
	 Xgm7L2beGKpX9S9VZ+MI2NbxZ5b3S0hn3EzF4wIN+y+ta3JcnM6Fp4EI0pNwg0nAMTyj8
	 Zb+MzAg3YESC7SSA5D3CrHlSzTed+qqNjiNsBGvXMotge5sUq8cRlPdKv04scw5XGMWbP
	 VDZ8aKT4MIQc2a//jsqFFNJhMIECVtJcW/WV1ZC1JM3MQeGdy6WtI16sMuk0v3ASf/I04
	 0nBWvSrCo198e3Dnl8nKYbEHZbFe9ZfvmP89ywbuJTqNvc6/xeICXZUQNuuN9QPuUGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqjJwwz7;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385A7606A321
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 02:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 385A7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqjJwwz7
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55d846e884eso18727781cf.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 18:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796609524; x=1797214324; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88Sp0DiZWgCFtHgTAN1CdLg4BCU/0ZiNucpH4+AJ3EA=;
        b=uqjJwwz7G1MmjprQehNX8ABS/oPp+NOB7Um3D4FQm6vOx56xGpwCw9o4BU2KYX/MsY
         SQqkgj/VWKp3Yb34r5ZccpAcLa35M6YfXjsOUgftAcymLYjTyRx2C5m/x0D0aZSARJTN
         jG7qOZSIcVXkNTMItJnCQng72eSBIPrdNtNYfEqWCKeq9ngITgusNAAHG8KlbCZ4zaXy
         ndJPyobL1phMcFw3BKVSmCE3ne5lV6QumNXQ+JV1RSke4F6/YruhpjsV/o/FUZm6P3gE
         aNmCjb91W6umd+WFSG6gIw/GWrjnv85MiMcQQT3OiedGkPqgRJ7OPryTCv6YgcjqjTVf
         y+7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609524; x=1797214324;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=88Sp0DiZWgCFtHgTAN1CdLg4BCU/0ZiNucpH4+AJ3EA=;
        b=HpDvk63TWioVitp+k2CIzgPPfXkUk6LuKVeInK7p8ztMfgbc677G9Az8GSdSo1rs/w
         s/LVtIAnrE0ClpUxsZy1JfuoDvJ+ZZh8dbxrApvHa1KkDJOEldAbAriRk1DHE/mh7wR0
         NUMuuIkweJTRPl7WAMlzLeUV6ZQSvnlbPXI+SRY/DIw4f0kEPE5skxXAR37WhcEQfJLj
         klHmpyTguslQHW/gHPn9KaOybjBpR7jQGv3X3VsMOntporqgbSfJ1kA8rxxnJREhLLBe
         17YTZ+q77S+zoWcn3cs9CbRAuC/4UAv7nQ7HCallqO6LxF4JshKQdVMADUIK8uEGFXHw
         +BXw==
X-Gm-Message-State: APuU4Z8X/xS5fBTosGfGa+HFU+/hGnrp1bGur5mAqL2Zvt88sojX14vZ
	+aMs9eR2gKRA2sKaGt2MpndS+1eQgmbpTu/+m9hthdvAVdOqk3ZtEjv2aLucJdoiDU0=
X-Gm-Gg: AZFdTZf9oIX6XJYguSVobr2op7GxKP6jUjrV7ZUl+dMkuT3brn5RixQln5CJmk8UpGi
	9supI7OXyXeaHGiD/v0gBHcr5a92ALOeWlZU7yhMbWVlj8WeA/lWAzV2PVl6T3G+8YH/CthNosU
	ehWFQzxUOWqfmGn6E4MjMqSdpY+rnXnR1WJowjJDt+D2m4lYXCzICRaWV5Khs0ZSrwFGYe16ki5
	94SVTqlyErySqFN7UBUuwWrN2qG2reC+HVOsGnFbDjugVthadK21bpCQUTorzSSO1mhHZr7XClV
	kmXr/s8GJ9FS1nWAS9+Kb0qsN2Z8yxoKglbZKatbgQqefP+b5AzHAFOClUOdf1GpTT8MHwDyW71
	kLaxKgsOu6/cniQBOFawEFaEo2gv40ykmD+Tjhg2wQ3Akakzt5Rr5Q2byZFvmHssXt2ETgYtq94
	b59PCHEwli/QmvAoUNdkO94DrLPDSSHqlRcjqsy+JxnR6Ui4HoRBBi0kEGfgpg5PwX6LoivF2aG
	FQyXtzh7VqxgVt4whHogIheEi+usyTk/k6+/dUX9fvSJxr0nwn+kk9GDN4YDELQpgV4s3fCj5hx
	0oSjqjeA3hSF7Ek1yYSgizWHamL5eozWVwY6kUu/0OAkkRjZKJMBM1nrFziwZ8NnVBisSA9vt+m
	0scwoc0cxlCpgc60V7Q5lkB1WiQkerpCwiOa6vGthl73RVGaXpqv1
X-Received: by 2002:a05:622a:5e1b:b0:55d:666e:48fa with SMTP id d75a77b69052e-55e38956749mr136128051cf.23.1796609524184;
        Sun, 06 Dec 2026 18:12:04 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b381asm77871046d6.41.2026.12.06.18.12.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 18:12:03 -0800 (PST)
Message-ID: <77265beb-a687-4f18-a757-a091e96fe614@gmail.com>
Date: Sun, 6 Dec 2026 21:12:02 -0500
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
Subject: Re: [PATCH v2] arm64: dts: qcom: Add X1P64100 dtsi with fused-off
 cores removed
To: Dale Whinham <daleyo@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/6/26 9:28 AM, Dale Whinham wrote:
> X1P64100 is a 10-core binning of hamoa: the last core of clusters 1 and
> 2 (MPIDR 0x10300 and 0x20300) is fused off. The Surface Pro 11 LCD MADT
> marks these two GICC entries as disabled, and booting them via PSCI
> fails:
> 
>   psci: failed to boot CPU7 (-22)
>   psci: failed to boot CPU11 (-22)
> 
> They also show up in the cpufreq policies' related_cpus.
> 
> Add an x1p64100.dtsi on top of hamoa.dtsi that drops cpu7, cpu11, their
> idle power domains and their cpu-map entries, and use it for the
> Surface Pro 11 LCD. Label the two cpu-map entries in hamoa.dtsi so they
> can be deleted by reference.
> 
> Signed-off-by: Dale Whinham <daleyo@gmail.com>
> ---
> Changes in v2:
> - Label the cpu-map core nodes in hamoa.dtsi and delete them by
>   reference instead of by path (Konrad)
> - Link to v1: https://patch.msgid.link/20261121-sp11-x1p-10core-v1-1-5fed8ce846c7@gmail.com
> ---
>  arch/arm64/boot/dts/qcom/hamoa.dtsi                    |  4 ++--
>  arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts |  2 +-
>  arch/arm64/boot/dts/qcom/x1p64100.dtsi                 | 14 ++++++++++++++
>  3 files changed, 17 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> index 48f47aa6ba3c..02e1e2c80c3d 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> @@ -250,7 +250,7 @@ core2 {
>  					cpu = <&cpu6>;
>  				};
>  
> -				core3 {
> +				cpu_map_cpu7: core3 {
>  					cpu = <&cpu7>;
>  				};
>  			};
> @@ -268,7 +268,7 @@ core2 {
>  					cpu = <&cpu10>;
>  				};
>  
> -				core3 {
> +				cpu_map_cpu11: core3 {
>  					cpu = <&cpu11>;
>  				};
>  			};
> diff --git a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
> index d96202e2afc6..cbe2c1a4adc8 100644
> --- a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
> +++ b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
> @@ -5,7 +5,7 @@
>  
>  /dts-v1/;
>  
> -#include "hamoa.dtsi"
> +#include "x1p64100.dtsi"
>  #include "x1-microsoft-denali.dtsi"
>  
>  / {
> diff --git a/arch/arm64/boot/dts/qcom/x1p64100.dtsi b/arch/arm64/boot/dts/qcom/x1p64100.dtsi
> new file mode 100644
> index 000000000000..6f3ffdcaf246
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/x1p64100.dtsi
> @@ -0,0 +1,14 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026 Dale Whinham <daleyo@gmail.com>
> + */
> +
> +/* X1P64100 is a binned hamoa with the last core of clusters 1 and 2 fused off */
> +#include "hamoa.dtsi"
> +
> +/delete-node/ &cpu_map_cpu7;
> +/delete-node/ &cpu_map_cpu11;
> +/delete-node/ &cpu7;
> +/delete-node/ &cpu11;
> +/delete-node/ &cpu_pd7;
> +/delete-node/ &cpu_pd11;
> 
> ---
> base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
> change-id: 20261121-sp11-x1p-10core-ece30a046de5
> 
> Best regards,
> --  
> Dale Whinham <daleyo@gmail.com>

Tested-by: Haipeng Lin <jimmie.lin@gmail.com> # Surface Pro 11 (LCD, X1P-64-100)
