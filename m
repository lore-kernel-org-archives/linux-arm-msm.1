Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895851;
	b=DxcVu7Tm62ja7oKP+NT6G1TLq69c+a/AQeja+jY/RespXMMjUxogk7/g8COLoZV1DAel
	 310u3ix6/oDcWdthGmSDNS/QBmnHgZcebI+D5jHGs18DXEE04wMYV296A9seygbWoUR3O
	 hEdgOsyE8493gfPg7qqbREzATBtce3+0L+qAv8YIlN6CJzFVIyvGNozq4NocA1fRH743B
	 zyA7H/UknlOn9kQnGfRe5G4VTid12mWSSlKvwjKTqJ4oJRU202FJuiGx/7x5ENY+ZmKLs
	 vGoyNZ477dmeiOdAXE/hnC5F4/X22jvz26WOnK1sSj+8c2W8IP7+UK833gdmK6VE61w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QyZ5+kNAqKWc/um0r7cDepgATWOqfPHJs9u+zg3TST8=;
	b=ZUoLxjARJFz1YGuxX7433jiOq9l90o4sxQoCi4+PhTa2NOV6xlqyOOnXwW7dJolVBunr
	 qOoIcMW3cy28JXEyHH1Hcf4dUfa0yWNn0Qv3GB42ryuwxKZVZXrbhgJli3IR/2kNkzWlz
	 fz5f46siNsrE4oioMKbLjyBrjwblJTEtndGDcfGt+5r3hR4fubF1N9rXnuhFdlnLZ0/tf
	 4dcCvhnuftjNP0bZ9niaZzGNctxSGK1MR0C5YwL9hVwK8pmJFPr4I/aygm8LOrsoo6FsS
	 ij4Dv/1olPm/vBc8/XB5rzEsa1bU+xwVhpZEaqP2Dbone4C5ci3Ewr2YAhHJWzZojDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJ9cKY0E;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E79C606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 13:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E79C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJ9cKY0E
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c598e3634b5so221085566b.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 02 Jan 2027 05:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798895850; x=1799500650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QyZ5+kNAqKWc/um0r7cDepgATWOqfPHJs9u+zg3TST8=;
        b=nJ9cKY0EIP3XpjFGuX3Kf2RJYdlbmeikjyjUcsN4fCsLYxL7x/Ydqzz+gz3EPO3fHV
         p1wz7DisomWTh4FehsFHNDbmP/P5pLabo0cTq21uyZKzrjYrWyY2g16qW9R+oUg+QEix
         1qtsf6FKxNPEwiEfi1PQFrNX31iMA0wFtb4pWFkYrdvJAKtGAqwTyVvEoD8CYDg/SyNw
         rWF/dmsaTwCFTahBQ8lqaU9Mul1iFfXntSYeShp1ZV3wo/2WaMrGIXagSMLojtcWeEU3
         cdIpghbu/KcfMPFkggPjnSuubI584XMdTuEv7GNBWSHq4UUQAbrowlU1r939zxXTjlzR
         idJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798895850; x=1799500650;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QyZ5+kNAqKWc/um0r7cDepgATWOqfPHJs9u+zg3TST8=;
        b=1TQGsK4nZeKkdwog1tkUZDksoiIa0OK39vw37H15jGzA40nFMU+rAFlnpgZ/23dzii
         0dWH5i38eBjP+SNqxKX4T4n+EHaNw2FzYrkLf1jkkjFJhxrn7HHPlcrpVXNj2flFlFj5
         WYtySqRuH5dw4y/yglfH9DjWfzquPxYSpNZTAQBVZbeaCWUfNc1xee7IH+KfG8qroOak
         uoH0ILnwjHtliK3WBRQIQPGSIkez2W8I9kj9kRmV7YTuyXPmJcKjKir4ypa//Z2SQ3lc
         riwUrYaGly/j6yXWGtWi8fustiAIJ60ZnSWFYRXEze9YHQo+IvBcN4FiQ62mnFHMMFrX
         f3FQ==
X-Forwarded-Encrypted: i=1; AL+hErGqmsULe8mYP27Uj5st7YooexSEQxOUFuLImXeKQ9P2SbMB0U654auUul19JHjpgyBIVxdJ72BvDDJRrOFr@vger.kernel.org
X-Gm-Message-State: AB4q+uFAMsGN6MSuiWJzZdPdbAOxFUJBSMOySuA3J51BqGzkJeZW8/KK
	io4CAvH2adCmP9X+V65uXknju39vJunZOpuRE9HECG44GZ7cItozGGjAoMEW1OkF
X-Gm-Gg: AZFdTZeJjQ6iaxZJOuvBNRJaeBhloQkatHYfUFV59O9nKFlB3GGaVsHmXu+rNDNdSI+
	aYBzDk0wGnS61UJEzFAFoov6pEYCgjvla7/oYdmCkx2PAoWZXHn87drc6es02a/FVqLslbLsrA4
	N6yaDaFuNhppmSD1qnPPBjWIEq+h5RjPnVTIiSlf6Dgnp8jpozWNzOrUUv21dQdMByac3sUU22x
	3aBNlYmxnj1DFwMwLohgwQK4m3Ji69Uk2A5F6sr8T0Y+0uoRnmf3Npj7d5fiUAqXABikDS+qm+f
	jY/pg85OnkQNYTtM4zNwNMIXLKhBfM127MQ0MxgEiilu6j0Z7Sjsr8PS8iVK3ACt+GDoYs18nW2
	2ddxzK9AyZNR2N2LoAs9c685mWKjzw6AxEjgZni47eic5v4MvSFfADxvtxfAlmjE0kuWm9Mq+Rn
	SRv6bVOxp602JpQzwUb6jRDxI6GnME2K7jhfSHIYAtZmMvFqeEbynFiiCi90np4GR+b+9yJHH+s
	IjPREwLTRxGH74ystVuRLenUdO3nz2p3YriFjbj76BzNJL4b1NqU3KpBfOmIetBVzTfjmhyI5HI
	7mtCJrMsPGoIhTBGYlzlPwDnZCOPIYsz1DLr33LIf9A7mBgyVzi3YwtuZOA52giW4hIv0HhvAKU
	=
X-Received: by 2002:a17:907:3f28:b0:c59:6a25:f94 with SMTP id a640c23a62f3a-c59ea7f8814mr2102807966b.13.1798895849630;
        Sat, 02 Jan 2027 05:17:29 -0800 (PST)
Received: from [192.168.0.68] ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ebeasm1263560566b.78.2027.01.02.05.17.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 05:17:29 -0800 (PST)
Message-ID: <7e2f62b6-108a-4c10-afba-d6f97ce47b5d@gmail.com>
Date: Sat, 2 Jan 2027 15:17:28 +0200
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
From: Erikas Bitovtas <erikas99876@gmail.com>
Subject: Re: [PATCH] arm64: dts: qcom: sm7125-samsung-a52q: Reserve hypervisor
 memory
To: =?UTF-8?Q?Miroslav_Mr=C3=A1z?= <mraz.miro@seznam.cz>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261231014816.267301-1-mraz.miro@seznam.cz>
 <91ab3261-d3f7-47c5-ad64-fba09b3e0348@gmail.com>
 <179879076334.1342122.7894853709323411489@seznam.cz>
Content-Language: en-US
In-Reply-To: <179879076334.1342122.7894853709323411489@seznam.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


>> Could you move this to sm7125-samsung-common.dtsi instead, and then
>> reserve more memory (0x2000000)? That should fix it on A72.
> 
> Yes, I will move it in v2.
> 
> About the size: where does 0x2000000 come from? The comment in Samsung's
> atoll-sec-common.dtsi, which both phones use, gives 0xb0200000 to
> 0xb1800000. 

https://github.com/LineageOS/android_kernel_samsung_sm7125/blob/27e3ac7947d5b00296ae49abcb96ca5238690ad8/arch/arm64/boot/dts/samsung/atoll-sec-common.dtsi#L73
Samsung maps 0x200000 in its kernel. I guess they did it to keep the
memory mapped continuously? If I try to reserve either 0x160000 or
0x200000 and launch Waydroid, it still crashes. Probably needs more
memory reserved.
This will probably be easier if you just cherry-pick the patch I sent
and slap your SoB on it. With it applied I get no crashes.

> 
>> Also, since you're fixing a bug, you should Cc: stable@vger.kernel.org.
> 
> The A52 and A72 files are not in v7.4, they are new in the current merge
> window. So no stable kernel has the bug yet, and I think Fixes: is enough.
> 

Fair enough, apologies for confusion.

Erikas
