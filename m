Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045634;
	b=dmvEQD2Whm+YCccsmN81uGjR/aVR2jaDyV6lH8Plufv1HyE9MlbLrpOUfR+8JFpwAO3G
	 h95Sq3EPKWmF4bksTkTSVqyS0FwKzCrLLpZ4uH4UmQiL2yuiseqoH7fs7hE2k2r3CJ29Q
	 GWHYaS52/c0jb6rXB3gbPWnJlSEpGKRhfbb78ZCYSfOIzQiXOJTjirU7M8w9uXBkw8m7F
	 niCHVs2139g9VjiQcGNjYklErDNQD/N5to5Nulls5s1kqQ5PjpKsowcUgjD0P3wS8hDWj
	 0IAydsSAsBfDW+0vJcWOIhlsJ/FgNh3MIO3Z+zttj518W5rTnrtgGlpYU9hdBV3VDgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045634;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WHZCl2iS2SYpDFrB9qeQduPNpm6GSLh17ixqhCH67pY=;
	b=uCG/KwI+ysNsO4Hlhf88vZ/m86My2h3vEQGkhcph8dUOX+ww3DqPmhxcpqLrVzFw8cPM
	 K9XPYSNC4s765uVthIQekskaYd159gXLYOkL0NFFhbYXomeYJ7wHuzLP78dLSz/6eG7FK
	 zAl7mmWgkHwFhNUBMNtQxv8MpwH4EpvSyOynsyB4nJJu6/RCMJ9dnj+tWohVkKzyEgrIe
	 HhRV5THUTjYpZRQlUMSIIBa9ftdOH4g2b7pPJu5rNf0wXMf9TinirAf4yuLDvwntsENL7
	 YtB+8sZF1XskbxDzkokNpR6uCnprKjVDb6zaN2kU7hYPIFJgaaBpW+DPZDvhIL+UTUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DmkYaSyb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Is0JkE2U;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CEE9606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CEE9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DmkYaSyb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Is0JkE2U
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8DmP2857716
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:33:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WHZCl2iS2SYpDFrB9qeQduPNpm6GSLh17ixqhCH67pY=; b=DmkYaSyb0umCSGY+
	AUrqKD5IfmM2NOrOBn4SBz6f5kCEA9PBNZD8vtY3BDKwbAzLQ2VyrszeCwo/iEJR
	1L+JbrBIxurO9XaRqO4MPPtZ/ljllLFecc8QsxVtG7GSaVT9cp35ISK/rMKO9DxQ
	oX1/WwxPVRd1uiqL3J8qMXdjH/SPvgm1yTh0xQcyBKR2y+3cGQyNlseBQDKPQxKa
	ARegrrbOfeiAg53fbh0EOeLDEl3SC3ziTYalQ1k41xfa1TA720is+vyoRgn9sL/b
	gxseF7Sk/NLi9W+B2s8jYu142yKWnB/kxMBiJL+lQKUHaiYxoerPvXB0PJr94+Je
	qLwGzQ==
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0s051-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:33:52 +0000 (GMT)
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71acb14d90aso278309eaf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045632; x=1796650432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WHZCl2iS2SYpDFrB9qeQduPNpm6GSLh17ixqhCH67pY=;
        b=Is0JkE2ULm10bdYBXaxJ3tVoLQTLzxsrwdd5XAvyVzAJKzO1dWGwebw+1FmsiXzigd
         RK8bkzhvSco2R/iJGPb3ZzPIt+1KwJMnkNSVj9FWbBYj0oIvcfu3bXD1B3b+GaoaqftN
         tg6hkj+e44FOvZmc311Y7q1NXrwponEkM+Xex2GyjbOvBmGdeaofwyRfYvn5KyCYX7OQ
         tDh6AVJ7VOi2GZ7pOKn+wADu/VFyiH77F3OX/UgSq5p8vQUQAiFySZ7eznZzrOl0Xyqh
         eo4/Qy0XqJiUqq/rAXZZ2bJzZaPvE7fqMKhccmK4qFMgfnEGqFFY/K9hlxZYowhhuDDW
         32Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045632; x=1796650432;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WHZCl2iS2SYpDFrB9qeQduPNpm6GSLh17ixqhCH67pY=;
        b=YxwjBhQV/oOfsIP1aGeXRHyH5QDVymoHPik0JXVAwp494xjFeuf3YTNxUK87IyRnwW
         wSXPiBTPhm6qYw1MuH2DlrdYOj+5Z5Ru2wKLv1bX/RqlxVo4bsEnM9U6Hd/sQBYzBszV
         ijR6AuL9tnNM2AFy5XYiTCnfHw3WBeViJu9mD4z6ns3MLEKjBsWFs5uA4AsjMOywvFuw
         oANrR5+y10vsrMmueX31jkC1DeNCQEpkwql726pOYD05Xn2XAdUWTgqabnT7RV3arsK6
         Qf5ZhWUXXt0jy2CcaPEZbvwLyyS7EoP3FbWdL/el/HkwEsm1Hn/nx52bwmYaApuxGqEQ
         Escg==
X-Forwarded-Encrypted: i=1; AL+hErGuGvD1Lwa7pxAynCWfl0lOwWcY2sDUVO36+4O0YFN9Gmdm6MQVMgxFfQeV5LNAjaSx6x75d2k9KVXilrO4@vger.kernel.org
X-Gm-Message-State: APuU4Z8LBu2FNqtIsPMzVZuMGt8CgqQ56LM3fnibWxxvS6oNj6y37PuQ
	IJmUOcJMbpQ5HgLeUmvhC/vLgrH4gixjVorifWV2sKaSPr3RWwQb+bz+cvtKqRYRZRG8ruAHkua
	pYSZJ4k/FlUxsYtq0CUlzHIyKSv0kqYo4W4py/McvkdB9QEVkQSSPiTGgKEvJUroWsD0Y
X-Gm-Gg: AZFdTZc11MH2LSFu0otTb5OhJs6ekCI7hHF9Y76h879N6ddlT7Y/IeNgJBYIvLVxSun
	h9wZNM+docb8ngutwlN0NL5sx3g6E/OGdhcRvTYEBJkpOI3CWzOQu2AA0Tl7PMT8P63HzwR7n/o
	4xsRjWKwRxLiE9S2+HG3igytVOGh/LhPmu7fOOrcSpDnVqsaf9weH4axcLBCsI7EUMKny1HmZZ6
	AWmvm7Gs0lEQFUPRwHkWJo+lCSL7nCcDhu4UdO5kYIp2gWMvg0eWo84wzXKYNcAUlcSGjgkEp4d
	NqbjJL7rSp7NYqLsAM29MM92dvM8QHhuVy4dGHuVUlDEwHcuQ1NDhR9bsYjF45Grq60T4NkA5jc
	upAm3el1bp82IkuY1Dy356ESsMArLWHjN6n69Ytae+fwV2PlUyth8D2N/
X-Received: by 2002:a05:6820:c0db:10b0:6d9:f62c:2698 with SMTP id 006d021491bc7-71b392f5007mr30183513eaf.1.1796045631988;
        Mon, 30 Nov 2026 05:33:51 -0800 (PST)
X-Received: by 2002:a05:6820:c0db:10b0:6d9:f62c:2698 with SMTP id 006d021491bc7-71b392f5007mr30183448eaf.1.1796045631369;
        Mon, 30 Nov 2026 05:33:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad026a4sm1177078566b.2.2026.11.30.05.33.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:33:50 -0800 (PST)
Message-ID: <1543bcaa-7744-4d05-b3f5-b6011caa1108@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:33:48 +0100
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
Subject: Re: [PATCH] reset: qcom-pdc: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>, p.zabel@pengutronix.de
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261130132005.82681-1-hppiscas@163.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130132005.82681-1-hppiscas@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 02yCnfQpYr-e__uQ9shi5rafwQW-uQx0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX5+rraU23lXnu
 nHzpG2r5kwgKUhSIL9UessfvFU9inP9SUNlyKA8b1VpKFXNCgR95kqUeoEqdIaM7nRnVc9njMQs
 3PB+JSEyOaQKcELrDoWfdYdZY35aLeY=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d7b40 cx=c_pps
 a=wURt19dY5n+H4uQbQt9s7g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=Yhi1oHZ5zbdxLsb3pL0A:9 a=QEXdDO2ut3YA:10
 a=-UhsvdU3ccFDOXFxFb4l:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfXzQSkwgHDL4hP
 dSo6wzo9yRPd46cydP/i4X8REa1CnGbUxvw6GKdOz3K9PaEIv5oupm87n4UUeNzfxxWMrQo8vFh
 cFL44/6ecIOpyE4B1mU6k39vsyc+ZR/28xxD12aAaIyKyGfz3VhM3nMxLYakgK/+gJB2nVfJa9X
 GS4VyLY0fQg+xXqFCHCMrNDnIOSmZAJTn0X7c4nOpZCIvYyV7l4HMFzGFM4xAh9wuyMFf1nVMth
 hFcXB7B53MSdkFLYZytXEol/+MqizqeFY0JZn8828KDSElTW1JC7vWCnQvb0jyTnq8N8bWTQrGZ
 0S7u9lwTPMYSKxtJb5BTmWzxoDzAxy0ueRCT2hRCbtWQFKrPP/hNeNithI95H0khuq291K9WP9z
 J0/Gg83wL7TGsV8DhXJC31GQsEXjEsjvh/j0u40Jxc/O69XjioSjjB4VIOn6N3mAIciY0sDmBOs
 WPLtjh+KLB2mPf6Zfng==
X-Proofpoint-ORIG-GUID: 02yCnfQpYr-e__uQ9shi5rafwQW-uQx0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053

On 11/30/26 2:20 PM, Pengpeng Hou wrote:
> reset-qcom-pdc.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but RESET_QCOM_PDC does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: eea2926b0a39 ("reset: qcom: PDC Global (Power Domain Controller) reset controller")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
