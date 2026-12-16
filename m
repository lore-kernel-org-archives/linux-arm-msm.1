Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435677;
	b=hq8WEsqRayIrRf+cXFjepOPYGaX0CzqRg5RTZYWEv/6jhuy22i5zogz6+OHoV7A0YsZV
	 oPT1tmEO5h1Z7K53iSnimpwGZMq7/abzdZGkkx+NKmo+NjzO7AUBuAWCsg0nzoTG9MVZR
	 TsMyTjAVVpocpMMsRuY/wCl6B0o4oysqBJ47VZmTW5qjxT+d8/a0mXsItDTX4qn+/DsGU
	 EBUonitX2AbXUYUHT3stOSzW3y+7paREW8cNUR5dTDe680dbChVUC/O9PWhH4/Bwcssr7
	 Cem8+0mhY1TidroAtBfN64fPItv0NcmqK2mjfxRCsNr7Te7GyyIZr4mKgud+h/1VgjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R7rs95KwMtxImANxAAKb92R4TnugEszNqSmnAPw20oc=;
	b=HcR4zdgl1bC02rB/JfCb/+M11moQGKJsiwReEOKeZyqvZE6iYBsdMaCPxYTPzPomMUI5
	 I1AQdkAhcpk474FNp40M1jzSRHWUNrXjNtw3z5jcuZnffAW6wFyTpllLqbZHXfPwldtDu
	 rDE/+SZCYw2JHJ3docDJcf4yeZj0gkp3wVCZjFQMHdP9fmWocw5cprteVbkB66/tHVcwd
	 BFM0aiYC70+h/jBjS8+ISoy73WrLGJl70+BOUoC0V7jqAsF+FzS8xK1fCM6TVtkZ0Eup9
	 QmwzaopKSfm3n2S/L5EeNqhCbnUBlwGtMQ0URj3VV4Dy9ip27oPNcsSucCS0fRWLg7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ODDAXsZ/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EwziybC2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968F6606A326
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 968F6606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ODDAXsZ/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EwziybC2
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGEHQ1I2686158
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:41:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R7rs95KwMtxImANxAAKb92R4TnugEszNqSmnAPw20oc=; b=ODDAXsZ/kJTC2tQ6
	3XiztpAwmnJc34I9GwjLT+U7Ic8x09fHzuUOsgcqAFagp5ZTHTrC1f7t2xUMTh1Y
	+QhQz2VooHE98klj8kA6AKdu6MqKriJm4T67QiQT1EBM7QS7ys4b/aigNGFQ5quE
	GnOmO2rMmWxUgeKSny9UFDgZLfCb7MJlz70X+dALx3kXBXwQUGbcoaww3uHu7CRm
	r9CAUVII9kMgNkBwe5KRwID0w+eX/GHM2Wbbd6AYkLOmiDVt2kYgfTGGEQmnW+5Q
	CTB1YYhzN6jS46tCkA5uJnT5eRRHRwtwj3j1mRX08My52hpwjq442tQAI/htzvk0
	xsLvFg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9craf4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:41:15 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f04d6b4736so135616e0c.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435675; x=1798040475; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7rs95KwMtxImANxAAKb92R4TnugEszNqSmnAPw20oc=;
        b=EwziybC2A0qHdYGiXqSg87tamlBLo9P1DxH8Fp+UGxGK7pa1Z+eYMlj3gamwK29KXm
         yApGVd+IKxWJ0XVzISgx7bhA3WhhLy/BkqYaLFSRFlIz7WM5cvW/CH3iYjSPHsHUnn37
         Z+5DsyZUa8XWdgnCjcCe5lQ5BAN8vjpKgBkS5ScSWa+u7mJNQf5hyuBGxN1LskpgzYSe
         X+EtQiUG0+Thq63LFYJuMdc74B9Dr+hdICotDQYIndQ0txLQ+9uYx5/CvAj1uvwy2GWm
         6QYsMv4p6u9ev5qqZSc+qZHxJpRnfVYamWhlCeVg4SY0+JPv2ugaxSY0baredDbmY4B1
         X/Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435675; x=1798040475;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R7rs95KwMtxImANxAAKb92R4TnugEszNqSmnAPw20oc=;
        b=uF8zsMXX5M+v8NfXzl0EM97WTAVx3Mr1jWtpNkFyGT0C8cZbEVQrqgLkXOeFxhEDpf
         zZ6TDRl7KcUMkg8ushy2vbI2UclW0b5+dbeEfqzSCl6iwFOJE5OLwhA+/r6kyuGollmJ
         Z/9lalYBWRcgJ6YwnAly8bhrWDUmY44g6zwfD3fy3pARLxjr2SzRa3EtVIR6FyT3zH3w
         y4S1R9if5qbpcWIGiaE3yuj7WQfN5nJXkNIssj8wXsoUcN9wC3zpL1lmFQ0u+x9BbV3r
         xJSebgruCuUWVF4+7ZyUMPVgsyoDolONuBq+p6Fdjq33BRBWvBLYnP0vWzxMB+kq4uGC
         XLVg==
X-Gm-Message-State: AB4q+uHHvVXd5J2QESpo9VUdTgGRfb4v78hpsOMw5VZzeRCwH7kXQk0c
	Bb3+lqLljD4OY9e0EIeSTX5G5j8Uate47XNBFtY1fMfzMUx5jmkY4J9iQUEwlZGd7Pzxu6EHpYQ
	rdyqRHIC+Y86+e7PpsbmH46f+zE7waJ495bSzrgIsQwmfn9CSHIahd4ivDojBvzbTV3i7
X-Gm-Gg: AZFdTZe0uaiaEIJz/fLwLW6WzQB7INYTSIIJAFM7dbrBrCLiZHBL/DP62Obmd/c2HbT
	EDzlyfSfr6R7zc05BCMZhVK4VB+ZdVFaZmmSr0w4euLl52Y7ssPifs+1MpJQA65itIeHEHkIDez
	xVHvn4l1RziUXxeNDyv0KmvfqYlpGgvVdB1vIiGn0vXMQ7d0qDfsvj5NU5Jtz2DJ/H7Fwl4rTK/
	S5XIU25YR2JtURoTQlChGVhbQ0IKgKM+B55ty3c9vwE5Gq333bXD7qkB5yssSiI1xOUdeCqjC6c
	DvDDJEk2/rkK/YkN6CLdZ4rfPkp2hqfaB27a6H5uTCVnQaJmbo0dQ5c9SiQDrCd+YWkp2AwQWB+
	9pza/s0PI266GXGClBr0TRg/A5hfh3twnmbtt9mzuZaCcSee+EXpCeq7d8VOd+2N5/7aoBJ1gKC
	gQx9TPyA==
X-Received: by 2002:a05:6123:4204:10b0:5f0:3fbb:a905 with SMTP id 71dfb90a1353d-5f1ab68a6e5mr1972483e0c.3.1797435674743;
        Wed, 16 Dec 2026 07:41:14 -0800 (PST)
X-Received: by 2002:a05:6123:4204:10b0:5f0:3fbb:a905 with SMTP id 71dfb90a1353d-5f1ab68a6e5mr1972446e0c.3.1797435674210;
        Wed, 16 Dec 2026 07:41:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90823sm90738066b.30.2026.12.16.07.41.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:41:13 -0800 (PST)
Message-ID: <fa72530a-b0af-4a4a-8019-0b574910e312@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:41:11 +0100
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
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22b11b cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=pGLkceISAAAA:8 a=RicEkzRr8COnbafLahwA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfX1c0Dsy1rz8Cd
 98xyz7Vd67B5RIi5wrITdRLXRVhnCXXVRfhNI5qeYWiqgyCMSwA2IlsZB7PDnDt9DmaUVluxZr8
 M7g63adNTgxB4qG+jkalXwxB0tlULno=
X-Proofpoint-ORIG-GUID: DBcXaDBYCRG3L5MY7gCNQDlUv8iNFFgA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfX7PxNGSERzi6q
 YUapRH6Kj8brqqKabWUwTEGzlChIUnGrvWRfH/s3L5hlKwkH/1GSBi+QneW7YfD+Hc7v5YnckRF
 RG1T/FYf100uUIO44dL7vx5pEiP1Hl3xnWwbwXXU8TjNNm9DsJ0pDDjNRGQPDONXxEffuk7pXj/
 t6aMufpPOt13GJ5QIWZSvH1aPe3nSsVzGQmLk81rgFLu6VM7HhLqWJrxcP2I/HTEpJqIkHZHmc1
 rVAe5wtxpsDh1ZXVwu2Fnsqpeco5Yekywe8dTPdvESCEfZkN3bejofdd8oLaJj/piq6li8Bp3UW
 F0+bpO0bacnrrq02rA08mSssmK6WDGSdKa3fHRgv46eCRZSLpS5K0/wm0EdUpX8PojGO17JpyhB
 yJ6vnYrYhRKD2pjzXPrEO2VI4gtbb5E/8FV3uG0xzKuMeNIRrJGYgjKgCVBvUrmd4kWZm0uKzeo
 xR6K0ZTNIoPlmVd54Fg==
X-Proofpoint-GUID: DBcXaDBYCRG3L5MY7gCNQDlUv8iNFFgA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160062

On 12/6/26 3:28 PM, Dale Whinham wrote:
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

I gave it some more thought and I think it would be more obvious
if we just called it hamoa-10core.dtsi

Regarding my comment from v1, it seems like for the 10c variant
it's always the same cores that are removed

Konrad
