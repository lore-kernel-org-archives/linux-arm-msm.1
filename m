Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832888;
	b=ohX1phZDox6iP80w2pPj17exuGmn4E8JqQjwH/D4MbJubRQ1dffMbUUPIGQvkc4Z/R8B
	 H6bfd5KQ/W4Woo4IXsg1FMTcqP4eIX/UpOsXpjr1AYBUhxdMJIrBC2pOVW21ACuhDA21m
	 EshkBuA4KVhBiJVYtkQY3kvr3Ek6qo6lLQgCtmyyWqi/6XLgUzPZXwXWxJFrnFiCOFrFK
	 yvMsaXsBMhQfvY2TGaDOpFB4CqvrSrbsFDLkPVxGB6kXASUS4tI0QZWciDIt8nS6OTJ49
	 ZJIVPx6KdTQFnH3tqoAXYxa+tlQFIUv3dm1BS26mXLUO1rxbOI/VBTMgnJftG+KtmGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832888;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KPcBdRa48kHE07gXk8wLFdWNH3K2+BKykHlrV7ul98E=;
	b=D109udRtKPFNFilU2tslyCDt20H7qd8MZ76mkGQCxyWZKrM/xmAnJufkIrmqQkiGAZr0
	 aUskeK6iO+Tbdc7w3k8GUvt95551M1oNyT8rOA6VovFdmWuGXxBxQOBV7I2m+4tkaHdwd
	 n7ToJ86hKDX0SLOJgFM3HpmLnN0NS0wF+2ci8eFqnv2DsxHDNVDXGQox0gXUnqBX1fEmk
	 BeuxL7cJFipcgNZqC4MFF4TkkPSBhOOLS+uTz8NMRWTj2C7FhiweESeQnaqEHw4ZBEUTk
	 npBIEe1SXtlpbZI45OOkdHs5f3L/GkBg9lc05ILC2IXM2XBwKMWH04oN4//WuJnPdpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KmVdg3AL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SOL5rUEx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31822606A334
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 16:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31822606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KmVdg3AL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SOL5rUEx
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fqi7t3665891
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 16:14:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KPcBdRa48kHE07gXk8wLFdWNH3K2+BKykHlrV7ul98E=; b=KmVdg3ALAEkG/mMB
	rachLe0KzpUwd3DAUF47xk+XVRwjPwCOSmEm8mQ8BZn9ETBG4oOX+E848eyGSL1d
	swUf9fKEQtRHl5+hYeelWPTkEm0jMVCw3CkGvOBq+yhJoXJf+XzVkqtMEzc/S93B
	omk4p15FqBIiudIoplAWdYgAkxOrEJOQrVkb9DcJZcM++ErQM1CI+TtQqkoPhLtK
	+6gf78uFgSmMdO9t2r34TXMLf0mQ5fT9Z2eGpGUnm5k9VJe0Mk+RZZyA5J6FCObY
	3FsmuofC/2CqWvfiJPeBSJoE9D70F8gMgIkvT72LUUax9qm/V5mYY9ENoWVpey62
	KIFfGg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9abnj4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 16:14:47 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-77f133855b9so55568137.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796832886; x=1797437686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KPcBdRa48kHE07gXk8wLFdWNH3K2+BKykHlrV7ul98E=;
        b=SOL5rUExujlIzaJ9Wkl1h22qpbd5trjbat6T1vKhHcFF4o4jdUgReYkPftnqGThC+C
         dnQwFlXrl74NSS3aX0Sblb7j1RMrVA4VJMo+5fXRAXxsFtG6y9XRZE5E+Baga2NEcn3c
         g0dvsyegKZJGG8d0jGuMsQXajXhUhR4uLgWqvBHgw5oKPXhqCBEbiVPIJR6A6kx72smr
         1Cq+WFrdC+p9ADbVkf42pxxBbeVBhLzp96QMrZb64Sd1bfTjas9mWnDgbNVDgvJo29i3
         3JHaZ08S0qJToHpGImpjz9iwNe0NmUUr7+QhSFxWI/isTq3wQOvuoE+ucF4m+BzlW3An
         FJBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832886; x=1797437686;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPcBdRa48kHE07gXk8wLFdWNH3K2+BKykHlrV7ul98E=;
        b=Rzjf7sA83WIHuRfxOnDpQeLYNUruD9kRS77q+rHHwqzPLJSPrQ7B2EJFdOQiaqa3Zu
         vQM0KYs09izYDbtHl6qYJ2Yew3JTOFdZ8U8t03+isDHCl5nF8Zsad6h6NdMfcZ/dF0MO
         lIoP6xMj45810QOXQ8+FPDnnNGMs3ebI4OOaA6EJggVlBgTWT0iGd6XmiPi90Drj/pq/
         eptkOwGcYhUv0bv2Ae7ogOybEVkykoTHle23/AhhYy2s2jysAE4r/UwkpW1eEHaHMgn0
         w1SR+SmyUh0+7kurZQNfr+j2fvnpsP6q2+kAhSlY8mvRM2iJcwBP+1s3gy8dkW/H9wN+
         IUsg==
X-Forwarded-Encrypted: i=1; AL+hErEqjeF330iN7w4gvhoeRM1Mn0qBckfXVaK5ZndtywNjLv0Wbh5bZpXXaipmPnUKFlfYXOGGr8TuzkGpXnsd@vger.kernel.org
X-Gm-Message-State: AB4q+uEX8Mup/DSnk+1fFWWt1rAd8KlO2elMkB9JSWh6lbDt9gfCnqOQ
	+s1gQ3V9LnrUTUW8GQdCtaMIDM0eS3w6qUujlWNO8EpV26hrSI5Fm+/6qs+Px9Xl3GLrS15lUxH
	lWN3TRwk4Z3L9TfPou/BXsT6xypfNbA7MpQfHCFjQIm+k8xqoLcG5yukPvmCQMjA0GWsD
X-Gm-Gg: AZFdTZcP5yCfgEKcG2DJhDd9qwY010EAFvqjqNhuD7w1lvVMMPaDXEzRBgaMgZiQAnp
	QwjDXeW3f385Fi6ds0mebxwVIVbn4uJqVYJEbXfKuQzrB3nJm4hZQMO9kTPwlFB482oLk5vKZYw
	cBwe2m6PD97GdxgF0JhD6v7L44qvE/QJzwGk8QIm3qBN90GyJKdgTa8bt6iwRC1avv+hCqe3ej/
	ZguMOcdOcG81P9q9qiLzldphj85DO4x7j0T4pXLM81Nl7+2zO93z5WlNZSZLDGi/qJrfWzzvekG
	Hq4HqA78VnVYfE9cTHthiXQVy72V5NBMBeTVU9k5+8Da/CAzIuDKKMgwt8LWhFecB5tYTt1/8On
	65g90SpJ3w4dkyaSYjG2T+FWOqrWj7gCyhyVzA0KCgKSuPhajePOTJ3aHTfZId8tPdPPqWQ==
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr1108631e0c.2.1796832886275;
        Wed, 09 Dec 2026 08:14:46 -0800 (PST)
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr1108579e0c.2.1796832885817;
        Wed, 09 Dec 2026 08:14:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7ce1sm91426266b.39.2026.12.09.08.14.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:14:45 -0800 (PST)
Message-ID: <4e5a3fbf-0056-4645-af2c-da32afb54aec@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:14:43 +0100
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
Subject: Re: [PATCH 2/4] remoteproc: qcom: Fix bounds check in
 qcom_pas_da_to_va()
To: Atul Akella <atul.akella@gmail.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
        quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-3-atul.akella@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106184312.100-3-atul.akella@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b197e77 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=E4ycadI1TCjYcBWHacUA:9
 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: nTMGlVfPki_NW8BJROnQe2x-mCPlHDWL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX8z+Zv1R6EWqe
 0jjyE90QzB/eWevpV6IJ6Gpxh8Yf6vC8bHDYXiJdUeJkFU3/FMZ5nu+l9Zh9g/2Gjn4Jq+ItL4L
 QGCySO2P7PXvmGtqvBeRSn2c/rin5kUIbTO1G0LInGT+IpTysxWXb7xUD38N7+khoRqURmr5Prc
 R8nxbau9mGxSUIOENI/xx0QsFOZRrK6TJilV/iy4BIP2KW/7jyqh/irHngc8EusP2yC976kkat0
 PKrolCLPZgH+QQusnb19lE93a+lI1zRxURme1D6jiSdTS7FcdIZ9gLXxmrMt8MRfVWSfDPcSKiI
 65rBV0oCO5rK0gzBGbNGoe1Lr447/UBmALt7qjIvtFp4SLFN5KFV/iMn3BLzWWaJye9swkgT5YZ
 8K/zEMYP3+gkx98jIq9zjw/PD2LSxJhIfa/GDMrTwwQAiGjTzbuAqGfN/UxShlzcjws9Zfqgi3J
 yeVZPFPrtZdr45P+rXg==
X-Proofpoint-GUID: nTMGlVfPki_NW8BJROnQe2x-mCPlHDWL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfXzsyHkKkw/+gH
 H82xCBzp5KtyxBBIMLM/wc+ZksBBcwpotNwig6N+7/g2MOZdfQ4iIHl2K7/Csx6TjYkk4ivq36m
 hogQp+ugaZcgdFo9Skis40F4umuU+fU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090060

On 11/6/26 7:43 PM, Atul Akella wrote:
> offset is calculated as da - pas->mem_reloc and stored in a
> 32 bit signed int, while da and pas->mem_reloc are both u64.
> For a sufficiently small da, the 64bit difference is truncated
> into the 32 bit int, bypassing the offset < 0 underflow check
> with a small positive value. Additionally, offset + len >
> pas->mem_size can itself overflow when offset and len are both
> large, providing a second bypass.
> 
> da and len come from firmware's ELF program headers via
> rproc_da_to_va(), and the result is used by the ELF loader
> to write firmware segments, so a malformed firmware image can
> cause writes outside the carveout.
> 
> Rewrite the bounds check entirely in u64 arithmetic. Reject
> underflow before computing offset (da < pas->mem_reloc).
> Replace the addition based overflow check with a
> subtraction based one (len > pas->mem_size - offset) so no
> intermediate sum can wrap.
> 
> Fixes: b9e718e950c3 ("remoteproc: Introduce Qualcomm ADSP PIL")
> Cc: stable@vger.kernel.org
> Signed-off-by: Atul Akella <atul.akella@gmail.com>
> ---

https://lore.kernel.org/linux-arm-msm/20260921-b4-q6v5_address_truncation_fixes_upstream-v1-1-f19b4b947bba@oss.qualcomm.com/

Konrad
