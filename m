Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500780;
	b=tz23W0wGmpFLjBjubq5aAEZ3ItTDwO2znmfTHNbk6Oadty08Fhi7c0t7GgiZVpjrQSAD
	 A4pI9x/UOEMvqdkSiJ+aJusrwQnEk1Cx6K9laZa+indjk6KqdC8CWvqIg5Nji54EXkB2T
	 xY1ldrc/2CAhzInfFCUfeyHdLAr5Y0/SFuUAtI4m8cKB/Whq6LtK4JGWiUlAIC1p3Vl1n
	 K6YcBg7Ubphy98AJg4MLkVXWj/+KpGH/w3wWghzddGMIv8dz9xwAiAydyKyyupDVUjIlp
	 T/0JnmpbvMnblK2ifDocHkKDfizftvvKTF1l8XAt9tsrSy68ZIpc6zy0tlH/YcAU6Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ya0IK0aKOWxjU+oc+hBhnTn3RGLrJe83qKqVVrM08Io=;
	b=wykAwngcxDQp7Z/4nXz2KlofpI2m9JuHXt00QeFbyFKRxRgVmFKxyLnlNSy/e2Pp4aki
	 UyvwRPskwBIcnI32HTWu8iPLRSL3WTYO3+2cXOeSFW54BdOvmf/VG9dHC7EhcQUdhGrta
	 K19Zo1JJzbn6XRgWbKKQhzhU7bZ8NcaP2tiH7bOR41RrX0H+3iA9Puvs904B7ianLOCuM
	 st1ASVBIJ5In9DcByob9+fgIJyrF5TCu1dXnlFCCWyroxlqLBgO49U5AsL5hZcmFjTSMF
	 wryyk8/0wmKa61RhI9MebuyTdr0rkCcAHD0UEigvv6oajdArKnvPXZW8SkA8EhtVMew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eFP9VMbc;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B83606A682
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 23:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B83606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eFP9VMbc
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so42092405e9.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 15:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798500778; x=1799105578; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ya0IK0aKOWxjU+oc+hBhnTn3RGLrJe83qKqVVrM08Io=;
        b=eFP9VMbcKEtYBM0gHUkKtoYNYpB8wBtYPeQJt2+VRUFQnR8A7KN63WP4P4V4+WpAiC
         u87jloEcRfN9E5pgU2oU3XNG6OkJmHJydcZ7mWl6ABx2VaOPlbMxPa6BEOIslVJ2jcX3
         WUt+rDX9nAosy3kCAx0IRveRCUZNExXIqsMunLSRXfZ91T0Sh2xZBHROZdjMwQ5cBxpY
         mk+xEypL/Q1vOLYKTxM49bm6u/mpar95YC67l0AHPPT4/CfVpQmEhYX/+cnecalfbwwu
         59Fc91MbtEzE8pLQWQv5oi6sLnVgH+nVmOMXH/AU9AEwuf7SX6OHndQU/QkGMBW34qER
         sT4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798500778; x=1799105578;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ya0IK0aKOWxjU+oc+hBhnTn3RGLrJe83qKqVVrM08Io=;
        b=dCdRitvXswV8waDf/uc5HUQPsvKzPHFQUMLQd6XmNUYUQUQoPTSu0VHXy1ee1L8sgh
         dLmHG/WGaGk+Lm722I3gnPOJSDNebudJMTjWfb4Cx/ANJYT3lVqsnlo4nZRkyRQ+EHFH
         mAkvSndvwvNKzWhc2VCgXUqZnMZi10IaHiD/H1OCsFyufzJa4ebc17WyvGAddXTLUD1M
         2VhQLHHl+9MqHXzk7BsaUFaj/mUKoIef9b1pn+2EutaJLwW5/eM0KAzDS6e2sbG0emwS
         27wEPWgRwI3mQbx0HHNZvsSAar/eI3uzTpeVtuRbZTNhhHfhKLih/rECtWyGquAJ0BSN
         nP2w==
X-Gm-Message-State: AB4q+uGBugXmf7S94YCJHv+1VYEjeEfcR1AvlVpIW1HKcmEa2SH1iHuv
	GPwuZERblPnJI/y7goAnoqSl4UzPD7eLVfi/uGTzHHs+TdJpp6r92N7k9iaFbXLI0Bs=
X-Gm-Gg: AZFdTZd8W0AmoPQZo+5OGpzx8UAmf4tH4JdpNp3ZqCS8951nBOy1hXaVZBrbOOhPj4B
	tjAbWfjn97aQl35uOG1YE2RpDZI+nu9e1dPzLx5nmDIHtOhtvunhrQXTIwipshV4jGJheFfs0Hu
	Th8aUr363R61f7YN3pYtn0toxjFnJgxiTlP0EgAJ5AJOsZV+MMqDWbAnQgMJ2hHuzf1XGBTUJlQ
	aLuzWqCDJ6XTs68yJQZKjnVOhVrNhWgQpfyJ/NHhk9i3nDrlKPz9xf7xyd/eR1vx6ygChGX+GSL
	5z6NmSBkxlunqsJXxJu4GfKZGljFvrW8Jzm658F67/MQ6YncwQEZaDRRcZ0eGByfGp4ni2/6LuP
	zq+yzGeusDNJR6Uv7+e4P7GBf/UWdeDLUHC95F/GM2Lv9ix9uzfubmCuJn8Pyh+cX5lkKwzEBzi
	D8kOixNaFr50JLkR5Vey9W9oOEpECH+70q75Ii/rQJ9njHiBMUTXvGNEzSImUnVX/CjmvlYyTCB
	ipzF7XqXBeXpHbOMajuuToMumZluT1gn/iRP/sievPBgnBDuKvMpXHDvO2OPqJAjuos7Dc4wEeS
	CqmiA72yn/1aUd69OlpOmqCmJFDVw05ut4IwSBWZE/ATusZJmd6py7QzzlasU6Y=
X-Received: by 2002:a05:600c:4e41:b0:4bd:8bd5:f38a with SMTP id 5b1f17b1804b1-4bdcf892644mr317016025e9.10.1798500778245;
        Mon, 28 Dec 2026 15:32:58 -0800 (PST)
Received: from [192.168.0.167] ([64.43.135.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm621776315e9.12.2026.12.28.15.32.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 15:32:57 -0800 (PST)
Message-ID: <e25f1d8f-5179-48db-8c45-78225f4d8a31@linaro.org>
Date: Mon, 28 Dec 2026 23:32:55 +0000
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
Subject: Re: [PATCH 2/3] usb: typec: qcom-pmic-typec: support waking system
 from USB events
To: Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
 devicetree@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
 Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
References: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
 <20261228-add_wakeup_support_pmic_typec-v1-2-620b971aa401@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261228-add_wakeup_support_pmic_typec-v1-2-620b971aa401@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 28/12/2026 09:59, Rakesh Kota wrote:
> The Type-C port IRQs (VBUS change, CC state change, attach/detach,
> etc.) are requested without ever being marked as wakeup sources, so
> connecting or disconnecting a USB cable cannot wake the system from
> s2idle suspend.
> 
> Add support for marking the Type-C port as a wakeup source based on
> the new "wakeup-source" DT property, so VBUS and cable attach/detach
> events can wake the system from suspend.
> 
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> ---
Acked-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
