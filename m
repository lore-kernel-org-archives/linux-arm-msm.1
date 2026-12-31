Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711454;
	b=BRf7tcrbFfbGXK12UxPSfUDgJ9LWnPu7lljbfW8T3gcpDmj6UVgvCemnLtiBTi2x57B+
	 Ush92wo8qacw6DJLEGEBddn88uGvaG4QDX0cJ4q2lwuK2PNTUsfBzbsWg9xS1rOBV5hng
	 2PtX63WM7ELgNO7FJAEdFTQbAvfc8JAtjmeHwQ7MnRKCUTg8mWQIGqIAdZdui8lnQXrgF
	 4B3PrnBQEOf5368ERXxKb/+EAb6u6n6T0ZjZ1V8ePPJcyg6HCIYtvoGtShh/aMisp2UzQ
	 NVDW04J7Fbn8QWu+SCuv2DWbHWulu5M3bU6vd+8eMqCgKgrdoU3jxn/IoSkfHPTRHPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NSPr6v/WyZd3EhMNB3nLv1MOUwQFzmV/H70BsOIDdIM=;
	b=PCe4/Y3Ihny230AhajzkxCzCnhpmWnYi97iqy0xCSE1yw7Jl1D9IW1yg0c8hKD55Zd0X
	 9j0eP2ndgcsbTjUH5XiJLYxx5iY8MahzyJfLG+s3op2GpaXP6BMqscIraK26WsbCIxtCT
	 NGxDDzXJ+cd+thrW24ix4A7GkbBvPRXEykBpRrjulNlTSuDOT/gi9EcN5To5IgMBI+zfh
	 aofwF68dSIqIJRHgxzc6OXeOH9XFhha03AWHO/EHt/22zPZk/6+2Vf0zJsef7C+pVxzPF
	 EbgYQZPTIkfl+e+l4hYJatjjrTwiLPRJAc2NV5+FGDzuL7R6NPA+zJ4sNDxOqIGgGmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SwJZ5IR4;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3D7606A6AD
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 10:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE3D7606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SwJZ5IR4
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5a89895a31so203207466b.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 02:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798711452; x=1799316252; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NSPr6v/WyZd3EhMNB3nLv1MOUwQFzmV/H70BsOIDdIM=;
        b=SwJZ5IR4JnU+Ty8Hh1EHoahlKCkzN6PHG1esKrpzGJW7TK61wTqGxirDSe3+CQlvxP
         Mln1pq7lI0dllxqRtrrDAPBcNP/F6Kw4DSP/H7RKBtnrquh0m3A8bbKMIG98RhfYp2Fp
         8REFBvNsVBJW8hCkcqWcj7mAOJShAAJNiQ+TYgLhUctk/OJm2W/XaetRiS4ttUAfKYZ9
         XPNJvnHcW1mjyWu3xUTmUhgNzKcrCtHdevF4qtV+M25FweGfDFSLgAYFuzOD9OwGxyr9
         bvXCX5A2EtIERIud9qDSqY5/MfCuoJ310Q8fJvQuK+LGtIqBhoyuTh+z3w/yyslnyGRw
         qxsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798711452; x=1799316252;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NSPr6v/WyZd3EhMNB3nLv1MOUwQFzmV/H70BsOIDdIM=;
        b=ChHZkQpfhiP2lV6qNaAbHOFQGfTKoN6eDdZWrwn8b+9pElXLJ9DcEMHxK3ITO0+NDM
         zgfLLejNduMw0G1TD6SPjRx1Pp4mTzau5pgI1kO0q4SOixQzlDzVNDg2y/xxYBPw8+ZA
         eOMd/Q5rVRpg9zB69sduWrbjONX0DWmbLZNrtqz9A1v089hQ49wxTVXgDfNU6k4lZz63
         FiINIyiuoLwQuBnwaCp0+o8EIyWXs2AiRlMNNjAo6O4AGkUpDrYWRANqamQdMFQMWEJO
         5SSwvQrZEQkpSSB+2YpWPdG1HUzZdT2jKiPH2minGVa08sFZXnyCfGEOsH1Iv/1dqj4Z
         t+RA==
X-Forwarded-Encrypted: i=1; AL+hErF8Xeqh+O3g4bAWLpA5xLd4XyyEdJvJt7HhxhlLdx73wwmEvyTTF34EJ7dCC3F3UPh7oFxBHHiDow1H18nY@vger.kernel.org
X-Gm-Message-State: AB4q+uGUh9Djzfoh9VZmjdqoVd2JaF9uxXtgw6IxlTzCcH9cVgdZOggv
	y0TWj/ZFcD7rUvOMsMn0wrJIekLinRr48F8YKi/DKD/cN4BAk1UPRtNnsbNbfFj0
X-Gm-Gg: AZFdTZeT++auIVAqSm94OoTYFsIlrBACI9XOeznyaXjPSEeN3Wv/dsx5vIPWFEhQ6B6
	rn1xBxQ7xJKzapiwMBOmgTCk9/hDw1Ku5kl/fi69aPArEhTL9CxnLuHYRnrJmRQtEiqpAFa7BSz
	f442X86YgUuPisfW/ehLnYex06ZrScEUWaClQd1QsJv3PP2ltpWrSrQXuWtK93/eyfP68rWAb+a
	TMSTsJL/dDVKjdl46022f62Vk3qZWBhMmr9BXY5Di/XGpWPTJKqKj+U2B4XIABua4JpJtc1HD5r
	xZ6HLpp28umWZUYIQYjihHbrt2mD563LpV+4uNWYuMU/HJsAipa/VGHrwAeXvHc+6ztKhN7ydbB
	wTRVwh+Jco9SiaVqJJ1KT4SAV+yofGIvr/It+BcvPspuhHQllELKhdOHh1H0wBW3P0okg1nNlqp
	fUtpSuufL6Xqv477dTkmmPq1KWg0Nyz26xcKz00T/5sZHnLOSZlMK5nXrGMBbNkIhOsLJeIxg2w
	R4B8z3DeYiOuDpVeeibUGyJ2R2wiOndGCTDdMM3DG5jFoSJJYYVf1iI0Q3qQSYt1m7vjGhHbIYB
	4ZMzMlF3SQsJC7Jb99mB2nLwgpaRUO11ecjyLqhtxwI8lFXjfr98ecI=
X-Received: by 2002:a05:6938:e08b:20b0:c5a:7e4f:8d7d with SMTP id a640c23a62f3a-c5a7e4f8e8amr293902566b.3.1798711451823;
        Thu, 31 Dec 2026 02:04:11 -0800 (PST)
Received: from [192.168.0.68] ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f57c5sm1038501166b.47.2026.12.31.02.04.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 02:04:11 -0800 (PST)
Message-ID: <91ab3261-d3f7-47c5-ad64-fba09b3e0348@gmail.com>
Date: Thu, 31 Dec 2026 12:04:10 +0200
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
Subject: Re: [PATCH] arm64: dts: qcom: sm7125-samsung-a52q: Reserve hypervisor
 memory
To: =?UTF-8?Q?Miroslav_Mr=C3=A1z?= <mraz.miro@seznam.cz>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261231014816.267301-1-mraz.miro@seznam.cz>
From: Erikas Bitovtas <erikas99876@gmail.com>
Content-Language: en-US
In-Reply-To: <20261231014816.267301-1-mraz.miro@seznam.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/31/26 03:48, Miroslav Mráz wrote:

> Tested on v7.3-rc5 with our own A52 device tree, on the upstream one only
> compile tested. The A72 probably needs this too, I have none to test.
> 
I can confirm this is happening on Samsung Galaxy A72 as well. I have a
patch for it in our sm7125-mainline fork:
https://github.com/sm7125-mainline/linux/commit/991a66fa5b356c84e35dfe19ae9fdc099678fa23
I was going to submit it after the merge window, but oh well.
>  arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
> index ecba5be81..e97cf037f 100644
> --- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
> +++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
> @@ -15,6 +15,14 @@ / {
>  	qcom,board-id = <0x22 0x6>;
>  };
>  
> +&reserved_memory {
> +	/* Owned by the Samsung hypervisor, executing from it hangs the CPU */
> +	memory@b0200000 {
> +		reg = <0x0 0xb0200000 0x0 0x1600000>;
> +		no-map;
> +	};
> +};
> +
Could you move this to sm7125-samsung-common.dtsi instead, and then
reserve more memory (0x2000000)? That should fix it on A72.
Also, since you're fixing a bug, you should Cc: stable@vger.kernel.org.

Erikas
