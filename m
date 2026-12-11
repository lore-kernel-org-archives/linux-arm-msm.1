Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998690;
	b=nGvqtXvaV3IiBIE2qcYL7dkXrXrJmcPsrBEjejtJKj4WINadJNlFeSP0ieNWYjNCs+8d
	 nsgu2sQFX0i8L8YSDsxs+El4FSHZpmXtptOfR4doZYlDUnPhXC2q4cnl3nKlHaFHUgfL2
	 zQ32WT6prGSAUG0jNtacskbjX87caqbRoo2h1qt3AIHnBKboDbTBWAwarlCgo6j5xXN10
	 kF71OzoDkKZz7nSPA1gj3+c34BoEP6MJq3r8wQL3MJIDZN9mTu16DtcFp32+sY/HsZF7B
	 U3+JT9r7j4eg0neTMXNZ2ZZLCgycrf8mFeAAjPmw9i4LVN5tFoktKW+dpzwgzfWRd6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998690;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=;
	b=g89t1I2GRDBe5QR/2OmA68p9zZrI2QzRadLCclikJEPeu7Q9ulVGzSmHLBfIxPfHqui+
	 28IG0+rlCGsWrLwm+o0QuAYyViYqavYYRGWGJ5eixIIIwDY9+IFxyzsvH2MJ/pkaLjh2q
	 2Ndrm2YFJRbHDFYOwRutoE4L135XaZ/rsQgMa/iqOqFlvpoNEzjkpK+EJmg5VJw3SQQ6s
	 C55k2wA27QuB2h61ayIqXja27aBMmZWFf//IRymV/6j0sdgTo0swqR0DL9HsiGfoPzIix
	 N2DZcRPqLTJEbm1AgbJTTua0avUyyUyvWys8pJzxbKTzLDh2usldoK++OxYupTPlX1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFbH4THu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ioog2tCd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA95606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA95606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFbH4THu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ioog2tCd
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pA1T074121
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:18:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=; b=ZFbH4THu3sM/8+Hc
	qnw7ANFUPDSz1f69ISDXn2I/PHEbTY7ALCVPZ3/4DrH0CxnWpSZu4ixYuI5Q2Jg+
	DLHr+2LnxealF1Q57uV/GbGzptm0dMBct9CtvansSwOIRMVPALCAcCtQnOW2iWvU
	AxOzBqOaSDkDsUawKj83pLxDVZIsuMcfdt09+zbd0JS620wlkF+WVttHm/kBf6/z
	ONfx1KkufE13geWkyewDG6xJyaV33c4oI0IN9agsSGcgFXM0T38MM1fqbPc6dkeA
	2YWBuJCy++Msl8hzwI1u0e0rFoWeDRW1qeCXBZfYSzHEUoqqYvxWdriv++jE5+W4
	qblUIw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91m7b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:18:08 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db0636d859so28754137.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998688; x=1797603488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=;
        b=ioog2tCdENr+k0gGCAcxCPfLDhN1pspYaZ9N7wm67xNVF0PS8ZVi6ebPzSuoneJQfC
         i4XHd05cInmhLJxAfOJVZc75VWxKAhkEAC4Ndp25+prKnMLa2dd/jl39qe5PJE5VtiGc
         Hs4zRrEYVX1s72yzfnfB9YXzMsDLi8ssp9EJLi4R0LW3PxrqOu3nn0gtGOIZLHXWPwkR
         9L05YiY2KjNrbghwkNY0U9zz/i0G0auz/JAN5FsDBkz1OATkNVJji/kS3AhylPsbdtul
         7ZqgnuFOku9ql5rNrS5Jj5MxADctg4I9J4MEgH97knJtwA+IUJIXM88vjYXr3uDfp0rY
         2c0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998688; x=1797603488;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=;
        b=aMRQbARmxOrTDn2hSDJClj/dBZhLHQDd80si8V23qg5TAtbgO0bgdsanKBBljSdvTH
         9e7kCZp+tDLqrqDVETubqFHbtUDwzQJO2MEAc621/dheSCF7JPoo4738rsQMcFpxJKUg
         0oVniVQee0GtdV94q4QVDKL8xbnwKXdehMet+Y12KpTa1DQBZgFAGlixKYWCUOcDwMAS
         s/dDV1afvHq2XcjOV9mHJhFY2T5uEJL/glXXpeEOFNSSOYF+LomvN6X1R8Kxj06FrD2M
         tCwkyyzxilPA8CQi5igDPGJ51hWo0vVLMWaa2+I9wQkXDaXN6sr98OtZs+X5wXGJzGNB
         q67w==
X-Forwarded-Encrypted: i=1; AL+hErEeCGXg+M2xfV7ouSHzSBnJgxbTd9d+JEvvpfZBVI5QHwaBr+5BvF0kKe8kAhjlVQ3sHXpnpVzjuvukGHK7@vger.kernel.org
X-Gm-Message-State: AB4q+uFdIlP+tLkxD2UNStmSxrpjuY7LQ+t15Jj/sdaaT71MNk3j8CfQ
	BUhePVzFHmGCIl59XMBA4r55bs1QSRQNiIn64oPgq2fjINBO842rcc+r7fvBNiAVwUbcy2BjKqN
	JIQPGSchkat56e0XAdQkt7z64SDHPqcvR5WtIX6AxPU3hO2YjrWiqZpmJ7oV34GgMKqxE
X-Gm-Gg: AZFdTZdYthAE7DNfWYbY3R2u4NyADfrGArIVkT35zexjyLG+PrCGembVx1PGhRsF0+W
	2e3RdAp7vsxIOyoXAHQjMSnC0Xa+pIFXefI7qzMxpopITA1muOJwRu2iCdsnuPnWozPcHUv2uIW
	CxwwZjLY+PmTlNO0kaeIZ9JKyuEn39FFnoZK8pd7b85SO0c04oiihZ229cffrXNj5mXO0Kt3Opl
	o9xNMMSPunPTn5uDqY90NzTINGbNlMBJfHsexBpgfCy2xUEywrZQZUhGUup3D2o07kmjS+0Yvuo
	ahwgKo8IsskmJ+LsLVxw3XVBm1F9h4aEQ8V0CtEI1odIPx+BzVWmGFP1Od9S8Bl3wYGTQuC0YsG
	g6T3FZIHscysKB08jTbMDys+5lj1Bsld/ldZRVH1nztdzRNvmVrblqjnVSpy7NL6J8dX4LUQ=
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2148706e0c.0.1796998687923;
        Fri, 11 Dec 2026 06:18:07 -0800 (PST)
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2148638e0c.0.1796998687334;
        Fri, 11 Dec 2026 06:18:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094f9bcsm85672466b.13.2026.12.11.06.18.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:18:06 -0800 (PST)
Message-ID: <7dba69fe-5548-4855-9cd4-151c254c60df@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:18:03 +0100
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
Subject: Re: [PATCH RFC 0/3] Support the Nord CCI CCU output mux
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-i2c@vger.kernel.org, vikram.sharma@oss.qualcomm.com,
        nihal.gupta@oss.qualcomm.com, vtumati@quicinc.com,
        bryan.odonoghue@linaro.org
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX3m4GcpAZy1xB
 Qaj8FhhhfjaxkYJThFq4NDo/DF+WoFOdyqj7YQrBaokODGPy06owWuhmjgLxKJDc3UwVkDmqv44
 aH8FAL9JGBHjZT7hDNnqtuBmiqtp1i0=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c0620 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=gIUBf7DKTi6cb_oZSvEA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: T0-9IaHPKLbs7XfSskW5tmBQ5QE_LoEq
X-Proofpoint-ORIG-GUID: T0-9IaHPKLbs7XfSskW5tmBQ5QE_LoEq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXzzclQA8SoV3l
 qK+sPBAD1iim6kWtl+dcXdPhSm8A9LB09Erzr6zMk3f3V637S7+/+XiwpzlISfb1syFRkJVRr6Z
 +oY+6f3OnVHYJV+IhVDVvZpodgfxjIwBQcLNy9J3NHhWEWkkW6wkgKH/7SbnLfiuPNm/llSjAA3
 yhrpazRFA5xwHl+Vrfm9T2XVzi4Ww2fXZJYQFbpV5bNB3Ga4axE1APryacybciUspQPOnfN4IwL
 oEsqM90AzQO5ggBljyutoVQD7gECk4MMuH/pa+1qlQFHdQ3bIJGTYFCrDADdhQRIR8voe1X449H
 zJS++T91lnoAmpaEQ04h7jrMuW2D0NqJtPE223o6vRjlQWMuDXzApxXwvFivvAo+6DfUQAxAk9q
 EqlY2/DwrZa5twOYjGaRK/lbV1QMvsew3S/cyCjUPVBa7cdii5LHJH/obkCGKhKSuXr7e9oz7cy
 7Jr4P0cQSMGI3GnAcnw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/5/26 12:10 PM, Wenmeng Liu wrote:
> On Nord, the CCI controllers are wrapped by a CCU. After reset, the
> CCI I2C ports are routed to the CCU, and the CCU output mux must select
> the CCI before it can be used.

I think it would be useful to explain what a CCU is here

Konrad
