Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434737;
	b=3Bz/etyiBBAKYmZmOQKPOYJaa+YOC8ZTYqxkidTAOqGUbvnU/0f5Z02XvDRNfIQO0Ojk
	 UleazHvGrmFxLEy6K2PyuVth/ozhc1D96iHF2tyRcYrmJHGlJphAfIUsQcBgJPfNX2yf3
	 K4dFHdDc7rb9CY2tc7UwCHvMlrqchEtSeMzP1wb84ytdRUkTv/Xbqbtw/z70aHoyC6tmL
	 3MXKMzhTX2rFY7FNFV6m9Z1U9tiaIbN4ZScT52RByxw6dKx9xnNWWteWa7qQayIX1PonC
	 1m/15tS4FJq8sBcS7PB3m0CXRTjn8G2xNnqmm16nBRUGpVIfvO83+PCfD4jPlUWrCbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434737;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HNNmbP3JLizugLVCM2qwy1uRJHdu77YMYKEoDrxvQz4=;
	b=QpL09j8afMzcveImfV1U8fDASjv2szIZslZniQiUkzLoJlo/Oro34jIqcGBZDpI/Mwl8
	 6wR98MqikfWydMsOx/0BKsP7tprKb5bmoIkmK99KxKJ1lldjZ6LUzKPkRRKRMgHN7xr8y
	 YkWgZ8orlDl8+w63o2Vvyr7fr0MH6p1/ssxwMWrSOGg3oR1ZofeJILhp/5E/B7wYEmvNA
	 Ao/ZTcLlera5AZCLukPSU9Rg3jw9sRsNcf2LYEsUNvfol3AcRz7dkGow21pAPUpNXBs0j
	 4CxME8Yp84RYzqkLG6jYtCXu1o60HVIBmwKpn6rkTFLFkebR8/yXyJ7oPqTij0Xv67g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPW85ilr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7rY2Psx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B446606A326
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B446606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPW85ilr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7rY2Psx
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGEHTTg2686180
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:25:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HNNmbP3JLizugLVCM2qwy1uRJHdu77YMYKEoDrxvQz4=; b=oPW85ilronEZZeEw
	gBO4MIYq3T/0sKfQnpQgxHqRI9YgKFLKtAAFKekRDrkeeq/U+IOEIYp/KYc9cks7
	Fr0p52+/VwjBJKjBv5gdRpuGP00/I2d4s2SyeOybPp+xL2yfkigsJev4ykXMTZr7
	zfaNbNtLMpG+yOUygspCeoOfUWAoii0bxJ6O2smxJCK3gADTDBj4XigobsAtWWeS
	7HNXlnvEQY9JjpZaJ1UfvLGUbw11pQJnm7Lj0DfBKniCGNvXNXVJkQ0SxWqYEcew
	mkEiq/SBvUfQVGv6QQkkdi6bZoQM75EB3tUpEjsKw2c6/VlxXue8535NRoowREz8
	5LfXAQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cr8ky-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:25:35 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-77f133855b9so120233137.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797434734; x=1798039534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNNmbP3JLizugLVCM2qwy1uRJHdu77YMYKEoDrxvQz4=;
        b=i7rY2Psxa02i49LEcZWsVC42JNZQXYUeWGmNG4rOAtPNYhfWJ5axVibCigegm3Grvz
         /+Q4zCQczKojRTKJF01B7YnHkfBrtiPTuti1YTqLZTX3oQuFGeOCOWilgRLKVdmNwmZm
         PI3FkniUyXH9wSlF4sA2eD6apaEM6UqKqPVY6RUyozUXO2tn8AKDoB/R0gLoQ7lFgWxn
         F9RXPnL7+UK4Gz/CJuCGbDqdhIsVBrYbzY7bq65PICX5rjxWvQ/KwiIlit7V/UgRUhBb
         BPEm9sZvTtDtIKxFWAdT8pHVwQo3cRdpvHW0HTeXu9P1dwow3/Emb3xaRL0WvWqqUw/0
         u3DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434734; x=1798039534;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HNNmbP3JLizugLVCM2qwy1uRJHdu77YMYKEoDrxvQz4=;
        b=n6qbUTibw0cALs7ZAwksajWAbLZeqkV6f9BIufLlUKdPTjoe8vnqQz0GbsgYESvzGC
         NwCTdlBA0M9EjwTRS7MHHLd1N0jjLHn9e9ZgkNsEVvG6IkRMWUVGYF9m83JA7qQ68EQb
         MO3JvGUi1J7dMCX08gOp377TwEEYACIAcbUeQYg+8jLmdDFyokke1rEU5AKpnkgHvy66
         sSzqXx1mM56uuT0YtDJlWczOd92Kbk3a/5Wekr9uGAJBsalf5AhoxDRjprAwmEqj4CZz
         Ow84Py5A6PwQdVbVTihxiEcLVMP2sZpkviy/3vPQGnrJRl6i8Pji9fB/8DIrcCdrNvlE
         sn7g==
X-Forwarded-Encrypted: i=1; AL+hErFIRuosBB9u4lUza1dHb03Vf8qm6uyYkHzNPJGHmY99X+gRDDxBRMKee04Vi4RVHvp0dmZvPsqtnDINoQNc@vger.kernel.org
X-Gm-Message-State: AB4q+uEIkZvBIDAfv5l4BGTBCw+PIsxMbLFkqQv7wiUPwMzH7aFAAPCR
	eUOqYua+l/Y4Lv6NZp/3vja+5wDsqONcfeG4s1Ykn3T0CPOeR/yBvJlLwy8pbSqsula6zyevd68
	ceOOTvyO6TkeyGsZsJ+ihR+vs2RNVxFVe2Lh9rgtlwg6+X/6u6h739R+LnI8xx+dr2YiW
X-Gm-Gg: AZFdTZdJtQNkCYOYErR9KsnSASkG4/zay+22WyU6ys47MgVutjsZG89SZUjwkHHVL8T
	KQ/majC98Np9EEBkPaj/iSKMxXLoU0AOHoXoehtHoFZzSjcBkRD5tbskw2RbYEan8ZQWbw25brg
	M9mneO4MO6aUhTfFZPRUfzjPenYhK8ryQfKb+U6FYc4lHoSP08e+mzbULERjoV3PcE88hk7REVO
	SICMgjramOkFR+TWBzuM0Ifcer0wQxzEjeKQtQRUU1ae25Gy3Q1wpnXI7B6Fb4jeG2QhnchbCoO
	/7sWMv2CIOS04wVlqgKT+iyKNfdSFf0f9BX/nTHc/19rnud2xOKFppogqscIhNrhcIW9p11ZpnV
	m1KvAkfmYXiAk1FQuRGSgk+v0nlh1jO1IJ6Uc8Hcm+/xttFO9C3CsL1aFnbMspkhpf9ztVpyIPE
	FryuI1bw==
X-Received: by 2002:a05:6102:34e4:b0:7dc:1ea7:73ac with SMTP id ada2fe7eead31-7dc1ea77a81mr674317137.0.1797434734518;
        Wed, 16 Dec 2026 07:25:34 -0800 (PST)
X-Received: by 2002:a05:6102:34e4:b0:7dc:1ea7:73ac with SMTP id ada2fe7eead31-7dc1ea77a81mr674229137.0.1797434733723;
        Wed, 16 Dec 2026 07:25:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm1855824a12.20.2026.12.16.07.25.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:25:32 -0800 (PST)
Message-ID: <3fc2b7c0-0e5e-4c99-b592-9dbf91028c94@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:25:30 +0100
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
Subject: Re: [PATCH v5 0/4] Add Glymur OOBMSS support
To: Anvesh Jain P <anvesh.p@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22ad6f cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=9qJJKydTBXxuUsxtbRsA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX5w3JtHUdgTl2
 1BcxD79TaI9jb7Ed7cZqXIWzlaq6RBQNLG9oiigkCTbhcJEfHPBSK2qSnFWcWyhEmTZaTjkLRxb
 9fP9F2l7p2cuv8z4NXgkWisHyXgZRxM=
X-Proofpoint-ORIG-GUID: LGWw3MevyU_Y-3T90XBzIjmEiEGNppBf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX17NL33N5kDGX
 1icNM4B8mfKeD/MdB5thRC00tc5pJsNvF5Ci7aHrK5xwDiUfeUQhNocPxgI3KqB450XTZb/fAuN
 6rxG2k3ce03vF1D1AF2+dz4AB+H11xj8WzOy04U5m+MsiqlJKAIKd3JfbZW9mT3FBGzZPpZd7Om
 FgBQTZCT9Uyc4/PBh0i33udzGB2PooBok6I80pJweiqESlQ/tQgh7Gud3u8KK8TdxrwsS9yjzVZ
 n4TVvMp/xo5Eh3cNFtu7sE6qoRc+HO7j+Q1H6O6JHBZiOLXYkMYk7giOqT3FVLpQcvO8/bF0lN8
 tx2sisjrVsAca1E6bOpxuIfloRAZnwHphrlGX9sUOKpOfS0qGMBjzlniSEDvnCCl7CrvFZHK6jR
 nGBQH8mxVVAIjG50oXkcxte4P/hMwDmdufPCS+TjlKtuEZJRrv86IOPLQ/uvfFvIHVJEPffBH6n
 e8xQ8EZ7sLFhO1XZ+7A==
X-Proofpoint-GUID: LGWw3MevyU_Y-3T90XBzIjmEiEGNppBf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160061

On 12/14/26 2:10 PM, Anvesh Jain P wrote:
> Out-of-Band Management Subsystem (OOBMSS) is managed by a common remote
> processor and consists of two Zephyr subsystems:
> 
> +----------------------------------------------------------+
> |                         OOBMSS                           |
> |                                                          |
> |  +------------------------+  +------------------------+  |
> |  | OOB-TEE                |  | OOB-Non-Secure         |  |
> |  | Primary processor      |  | Auxiliary processor    |  |
> |  | Primary image and DTB  |  | Secondary image and DTB|  |
> |  +------------------------+  +------------------------+  |
> +----------------------------------------------------------+
> 
> The primary processor is the Out-of-Band Trusted Execution Environment
> (OOB-TEE) processor. The OOB-Non-Secure processor is an auxiliary processor
> that depends on the primary processor and cannot function independently.

I was thinking, can we reuse Shawn's work here and just plumb
the driver data in?

https://lore.kernel.org/linux-arm-msm/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/

Konrad
