Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832998;
	b=HO/1v4i8tYhrPIXXu32p2KnBq2PD5yUMvkUNplsRSbjVLTbQU9eQd71qrodlRQpeIHFP
	 B1XT0xL2cokUSNkr+x5lqMQu16NT5zE5dUwog4lZAhF3pjEXLye6FWtf2Fvjr3tnXaN5b
	 LIaCSNGXLbtm0ynbNcYs1ZRmOh+jV8MWcMVDCzhohlMEAxhfStorF5bDj1LSie3/FEeul
	 +RwmrwrrEwgTX6T7/h46diMmK6ZKY6ZHbc/4j2I/h5pjoDZn+ylDmAdkZBqk4GB2+cRSp
	 /uVEwvG7pQkoxZy5kDvN355SBz7yGKrjrgPDNQ0D0GSndlAANWOdoN+1jDC30WTNCNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832998;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GNhNg0hEv10FvujPtxtuJ5OiNJQj3ywejE4TXtqIM9s=;
	b=qF15yAM7AoZectiI0VD+2On6CUb4zMD0v+h+CyqjRRImLyNXXFYcpz/Cz1b5bOKrvdGw
	 YjNcol2YuQ7qtas/P6EzjDdIIIPhsy69xJrBne2TfbTDWdm4oj/KU/aKm50+w7fJ64MX3
	 F3Yl9KvM1JhCH+ZZ0QGjktKl1dO/+eJItPHNK24akUT7QOPPp0XozrVhDDLRDHQxHDrLT
	 w89MBuiUpbjQAAokNKrhsX2PhOv0hq2WZqpssEiJrEkHx7WTnxit7S1wF7dwEHL2HOJZR
	 LXvCbVitw8WQbs2341uDAh5OHwJ5fvJwLWsZpGDyvrqPuVMlVoNllRhrVDnkaYlYCEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGW2uw24;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=db4NUzzH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4ECB606A684
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 16:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4ECB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGW2uw24;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=db4NUzzH
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9G7kCZ3665756
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 16:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GNhNg0hEv10FvujPtxtuJ5OiNJQj3ywejE4TXtqIM9s=; b=VGW2uw24qlvwWMWF
	ilsJMmx4oriwcUPZL2zDBEyRh98o/jN7wJ9fljU3zsjxBo5oMRdzoVONOHUpdENG
	JHfZa084D8Jd4+0LNf5OsPuvs1uSF0YuFV47fRyW9qzJVWHvtaluA9BORW2WnDXl
	ipDvEf7K6xMUVknpyre/5ynjbi+JqB+ONj2QOkC/7QtWHWsQeK/Whc4s1HtHZtti
	Kui5G5zIqSCxwieFOK5hnq0LsC7pxYfYwuEaooU6zWG2Kr9YvGtOP5ZjIwNDwarS
	c/z5YZFRZCdd87Nq4OEfT3IjwuxDJVVnYv/eorW8U6xtwyRWVozdupF1tvvbC1gB
	I2fLfQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9abnu3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 16:16:36 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f01e2352aeso75036e0c.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796832996; x=1797437796; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GNhNg0hEv10FvujPtxtuJ5OiNJQj3ywejE4TXtqIM9s=;
        b=db4NUzzHc3T5Bjq9CGib4Cg5sScbRAsv44+gCKHGxZPmr9OP25Ko9e2hwYk/wFxNsc
         no1zRWZkV8tKZBy03Tj/GsnhnWWatTkA3FTDAwLtha9Gtxn0de72MWO3HB/0zM4TrT/1
         6iVN/cJzRfgAv+eMn3DEZQTPbaWgr3DGR2wsUaDAY22IbENlhwc9VpgXV8xasF82nxqg
         RMJCPUEvqV2vOyUFbXm/8+T5oPpKfN2ZMFpoaGTh+bosEXNZ5HRk3tgu7nQU+tLkmmEe
         9hVGP5OmQ4GqPhE7Mnxcxlyl7vwTFXTdcl8kgQkqRrs8z5ZOoyKoYaoJCSJA6CnBR9fS
         6FVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832996; x=1797437796;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GNhNg0hEv10FvujPtxtuJ5OiNJQj3ywejE4TXtqIM9s=;
        b=Xj7FwOuTr5/qGi5AMigfUXq6G3Dt31542Zum3qMB2tyeqqCVuVJbgCysvH4XKgGual
         euoDbKi4E4OF8ujxR/zTAStdM+SECHSpvotxeG8xpuv6m/hPaeMcBB5YqsoFIqHuyx9Y
         OkKxmTsBY8Ft5pj34H0CdvhgVno4gJl8kwxnvbufKQhdqT0z7ax4Ibxx8jDRih+iteCj
         YRZG3jQZ3vlQPZtdg4jKfVsSDW+TbXWPhj5LbMLfH3cgumlEh4dIQjTVzbMWN2gJMYkq
         P0tfN/WwYLfZgMg9IJAA5vCFAvzEL/npYxGaawyikviR4VmnwEb/euqKUEoQNLseQ1IC
         8u2Q==
X-Forwarded-Encrypted: i=1; AL+hErFLmeLL2b37zTN6BHYs9YHBls+9fYRfaiMzv2oKhRl27cSR/6liSd/68ysgrzRZ+EjMl5qRGZVG+2aGa3bQ@vger.kernel.org
X-Gm-Message-State: AB4q+uH5AESWy0SxQXbxO+KwZXu8wVd3ZTe1MBYfibXZmf+gbcuTKFHI
	y4lQizTE/n2F7bF/kR5QQATLwufwMgYA41zov+Mf5BN4Qo8AeqFlnd4JgtCNkjhc1bwPGXtUKd2
	hZgjSP+/lM0McwuQpU6XQyjdoy3Q3XkyMtVh1KoeLB/ASTqGbA3ktmScbNhVyqEaV6R/X
X-Gm-Gg: AZFdTZf59/Y8aEp7zg5BhQPO+t3zgAqA7oscS6EE/z3TjFs4JbhuC8LpT8xjP4Hei6q
	MhiMyQJoK20U+xAEDUb6E8J++lLzsZQuOcUXa9nuXg9aVxSWyM6wAeW9HzGhbnTtKcyBiABA+Ov
	PdvykHV+GvLPJEKz+R052SoolkeMjoqkUmDxsqLl2QVEwMetGaNKcbe96XP7W4wRxud/HMrzbT7
	yhaIAidX5V+XebXwQPq7mnrs9Xf6/EdS6wUqErqONJ+/ZfSz5xg6Z0QFtw353H4SlN5pJrm1D4c
	iaW4zrsMW5V3+bxdZilWQdV2PLpjWhLNJ+zTMbye9pvhkQoRRv/n+RW0u5Pa2TqTkp+UkJpOIGg
	GuB+IOXhd6G6I28gOjAclsHAqsl5xi47NC4UkH6wJzVrJ7l3Fyp7gEmFQF7aGe6FLYDliyQ==
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr1057055137.0.1796832996095;
        Wed, 09 Dec 2026 08:16:36 -0800 (PST)
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr1056991137.0.1796832995482;
        Wed, 09 Dec 2026 08:16:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e250cdsm803268a12.4.2026.12.09.08.16.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:16:34 -0800 (PST)
Message-ID: <2cf67d82-7823-43b7-bcf5-57351b6a4b95@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:16:31 +0100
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
Subject: Re: [PATCH 4/4] remoteproc: qcom: Fix bounds check in
 wcnss_da_to_va()
To: Atul Akella <atul.akella@gmail.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
        quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-5-atul.akella@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106184312.100-5-atul.akella@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b197ee4 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=E4ycadI1TCjYcBWHacUA:9
 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: rVMz7KBhtIhsPZOIdE4azyAoCISlC1n0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX0yJdxxoT/mi7
 UWg/1qIRjmfVjCOdNhLpBJ6eLQI6lpQUEJYdXwhSAy6srFt4Z88AjO8C/Iz/67e3r21351EVHVP
 JP3P3lP6NTiulvunKqfOkonJtJvXId4jY3ai33t4TnozpRybluxyUQgsPoRRHNDdyZlXzZUxQ4D
 hk01RMbsLT0ubRbgC49pxdkmogbMVzqu+D3qthSvbgtLON2MG4MqdF0/tTmVqFUIXzFLwdPsZ97
 Qpo/jhxo/kwWz7qGEtg6pQUHB2pOd3I6tXWy84SOsRuCpjYz1q54Lu0xul7l9V8bLjdSawnJHKY
 MgRXqS6hnw2viVZQJrKAGgBUoqFSwL5McO0bWfaxHYBP+KAyng29jVyroMVv57J7oJVyf7jkHp9
 SKOiMy9kqmdU2uyI66MYCUWonC4Dy5G1Og4CLopThPdVEE80xdFnyTzMn1cP0EwOV/DCd8j/T2K
 nvsBG2oFRgURLWKWSUQ==
X-Proofpoint-GUID: rVMz7KBhtIhsPZOIdE4azyAoCISlC1n0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX8gPIfSuxqfgJ
 MjJVpU54pO4TkJTLVgd3bGHMlGwg3TgP9C8PMmLBfvfcfd46iKKzIZoCgMz2jxsiN8eFB6IOH/H
 EpgR2x78pyRoM/1QzDzQXQpCYvx6GrU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090060

On 11/6/26 7:43 PM, Atul Akella wrote:
> offset is calculated as da - wcnss->mem_reloc and stored in a
> 32 bit signed int, while da and wcnss->mem_reloc are both u64.
> For a sufficiently small da, the 64bit difference is truncated
> into the 32 bit int, bypassing the offset < 0 underflow check
> with a small positive value. Additionally, offset + len >
> wcnss->mem_size can itself overflow when offset and len are both
> large, providing a second bypass.
> 
> da and len come from firmware's ELF program headers via
> rproc_da_to_va(), and the result is used by the ELF loader
> to write firmware segments, so a malformed firmware image can
> cause writes outside the carveout.
> 
> Rewrite the bounds check entirely in u64 arithmetic. Reject
> underflow before computing offset (da < wcnss->mem_reloc).
> Replace the addition based overflow check with a
> subtraction based one (len > wcnss->mem_size - offset) so no
> intermediate sum can wrap.
> 
> Fixes: aed361adca9f ("remoteproc: qcom: Introduce WCNSS peripheral image loader")
> Cc: stable@vger.kernel.org
> Signed-off-by: Atul Akella <atul.akella@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
