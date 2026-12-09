Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827774;
	b=gwPYRkrqP4XxRhj1bUoltXHPLFnRoNU7GtULFIzF4Ws+o0Qfz92qxClf02HJ4LVgSvmE
	 6tIeJpMKUcdDVrKnbbkFvL5zsUWTW+QNpS+OpYFQhhSf0Cm2ZZ9O7ReRY5TpslsT9Ivw2
	 9WikJ1k1fU+qDYjdg7s6PS74VsPHrTFsFfYhksqHlXtYHpjinsH5XhjqX434IKTVIZy4o
	 EoPcZ2YUYUDCGJg2bkudE4dPSktW276+wBCAMqkQpvMdl6EHXoJlUW/dTGc30sucvCgmP
	 r+vo/C7gbofrYnFcAS/icffRpATWq483Npsw9M7X10qFHaph5A70pV3kDgzgD6szPdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IwsN7Dp9UugQx6Q8Ycpbja2G40EcCv581OuV7175UJ4=;
	b=urbC/rz25AiT2F8auKCsO5st/Xr/1o4GgZ7knGWeqN8FfmHU2JwUivYvzzIqRowrjyee
	 WNDgxx1i9BeiLH+Brsnp4CZ6zhYDoY6SBUQFcQbnWMMpa8QjOVnVurWEa8YyLP3q/3iET
	 +okjksyYr6yzykDqI1jkayTFWESxD/IPI7DDqovQeyA2edSZgMeMvBH1djoOnbXmN/v0f
	 PBFWTbkZj1+Ls73Ec5w3Af13KiVsVSwdiyqm0U02h/hpkXnj7s0BTlE+sEmx0jSSNpfRw
	 jaUAx3dWZuw0D/HGOfjb397WUTrjPD+8Kkc3wa1eBFQWNKMqChsSLQwFDbGRUhOUbQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5AIyH+U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WUzPD6Ry;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47861606A330
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47861606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5AIyH+U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WUzPD6Ry
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASHDr1863756
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:49:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IwsN7Dp9UugQx6Q8Ycpbja2G40EcCv581OuV7175UJ4=; b=m5AIyH+U+2ENEp85
	QpJQgchlxhHvflzcfP51ncTdXNCVQ7fWYZdjJiFPLgiUB23SiMXcfdi9qAExkxut
	P0bWlv+wwnWgSFbTFyWRnsqtga/8r2HCVtr1fuBLLH6ifWrIM9UoR5gWQLjxuBsH
	tBjINHlL3xidhhFDJDmUhd7uy8V+fhc8H8cWLD8I3xSPKgw6KCDfUOjNUTfcrEoY
	veNwGDrqhDPHumvlyq9E70IuMtimm8Sg3VeQzwY/tP2LhBwZb+3ta7If8zGpXZf9
	Zdu2KX7OzCm0rI994NR0ApR7nIHqQK0qkEuYk/V6SZjuEk2HCdUrNL2jmbKp+Zbb
	rx/mMQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererc2m6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:49:32 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so74687e0c.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827771; x=1797432571; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwsN7Dp9UugQx6Q8Ycpbja2G40EcCv581OuV7175UJ4=;
        b=WUzPD6RyNy7X/ihroFJX4ic3S3Tz2ddZkWshoOGgbG9+K7zP7HrSXUNO/2VNFeyCdc
         OCxuACrqHiq7YinAWj4YpdoNmT2R/9PRUJImJdzF+jT6OvlwwjTK2Y8v74wb96mdBZmT
         PR+YOKr4u6Lz8P/3oKWSVXFtvcZaLnimOR5yogTHcpfy3LlsGB3xthZjkoAVNjfU74+b
         1QYSmIj4Z2Qa7+SdlMGHV0SI/vtWVqxqiHjTgKMTLNHtWLN/v5Ye4R6mFrlsPTm3qY5A
         IIVgs4m0ipyrEduko9vTWli4pRg4wt7LhYAsG1wITLriQqA60063R38W1jb69JK/gIbn
         OilQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827771; x=1797432571;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IwsN7Dp9UugQx6Q8Ycpbja2G40EcCv581OuV7175UJ4=;
        b=Y0fWWz87RyG+Vmi4qih7Kh7arZ1rixz17AUGgvIt1PZXcIfafGyuKum05dq0i927Eb
         cq+dGE6RYhQy99Ty11F/F6cvYEnmZzLfyLfqJ5SCw/CyvIXL4oCbhIj26Xz3af6kX1aa
         xSccdKbsODh38tILxCVnzzOZhNWC8FtHnbyz+gDRg6KTBDKzAXlvla6joxm7CW1apot7
         SS3ftQ8qxJe8+qmkcjoibpMlCVF7tPhFdsML1aqwI2BjKL6N2guMVtwEKROIqR7db157
         DKSgDVMx3/wKqGGF0LGW2htN+ftvnxiQSEJFKZ4lSOGyvKx2FuOtgnWImXql4S/KRht7
         S3+g==
X-Forwarded-Encrypted: i=1; AL+hErHHc+ibgaLUyRwq4Tqr047kuCdZloGlN4IeOjWNhko3qgSbO2zSKBnZW2/cAbIYpqt4Emhs7vdmpPJs6u8C@vger.kernel.org
X-Gm-Message-State: AB4q+uFDL/4E3+/Pr87oYo0+zPYfhlxcGmQw/6uxyz6MgJwdyGkAqCDI
	/9wNRioHT5GIty/U8gOHBaZ+vxvyWgPWKwwQ5E3KeXWfoEz7XUBPlxF+OETsoMzFZhgTwI6hiDc
	OXsKrry1678H6K4z+OykUyuTz7/w+sJJcNn2bxNvAu0jxljpIqjClY3HSudsDXxlIJqWSvQdejd
	Xz
X-Gm-Gg: AZFdTZf9/yVHZQA1LixXt/1toAoeGlF/k1cdi2mZ/CD89QWSrTkXb0fgCxPJ6tiiUUU
	SH7NmKkihVk14vKnUfCV1loeNPTYJmSoMeY1Tksebqiq3rieAQyPLM1bcx/8XuskaQA1tLdbxJ2
	ThoGaNytCnUUG4di4152u1zVjzrugm/tR5ZvzV+NZcQBcg/e02RrS6ujoj9KXhR9aMNa663CvZg
	QkFX6G2I2JEhJhS55P6zgymHyw0NIxN3xrevMWF39rG139uuedQuInOviQL+tdlgOPf4aQEUe/Z
	jwNtnEJrG2Nn0eA5N+mtjPoYyC3CJBPbOot6JiRWZfRQjJ77hHaql+JJlsQ6JplXWXGAh6E/nas
	IBPdC8+b0XnpCUu9olYd3Yr2LV9YXfnPt/GtPfekI9YgCM+7c59rkccRRVY6LKHGRiMHV2A==
X-Received: by 2002:a05:6102:a1c6:20b0:7db:f8e:69ee with SMTP id ada2fe7eead31-7db48858895mr1093218137.0.1796827771280;
        Wed, 09 Dec 2026 06:49:31 -0800 (PST)
X-Received: by 2002:a05:6102:a1c6:20b0:7db:f8e:69ee with SMTP id ada2fe7eead31-7db48858895mr1093207137.0.1796827770814;
        Wed, 09 Dec 2026 06:49:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6662fa48sm768204a12.9.2026.12.09.06.49.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:49:29 -0800 (PST)
Message-ID: <d900c37c-b058-47d5-aacf-55a1872b5254@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:49:26 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm630: Add the SLIMbus controller
To: fabricioakio@gmail.com, Srinivas Kandagatla <srini@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-sound@vger.kernel.org, devicetree@vger.kernel.org
References: <20261203-sdm630-slimbus-v1-0-deea19192b3e@gmail.com>
 <20261203-sdm630-slimbus-v1-2-deea19192b3e@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-sdm630-slimbus-v1-2-deea19192b3e@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX7kqbR8j9rqHo
 Ki0NAhZ99nWmJaFF4Ar3yCuK+ytje6mMYLiFWcrRhDFFSvoXE9n1lZU3HJJTCmR1mzu/8i73laI
 7LnflVHcntjDWHOn+gytvcSmwO+rYHi+AhO0JdShBEbETg4g9RKMnhvYaoXmf6dFhcpREbnZs6e
 wuNmu6rZK400fEUK5s+azC2ZXqhC3ZHEsk6or13say8ijzHqtyoOZzIwhFcRXiofEq8QwNGNwxS
 dqlAlP+ZMEo8ycLkmlEbmNPXbkNy0q5+5pUozQewg1eocFUZyqqr6RI2+SDAJpL4tfCo+jdSb4v
 n8QK14WtdyuPB0sIGFcu+af4sR+JYIFa5ypxKFCs+dO3CysJ00k74qYQJPBwopgxEZwzyARW8BY
 iR3Pq+KK903gxkjGgXx07+TaqNNSvthMmM8jPyLxbpUDsq3KRabDHfkaNiALW3VQvOcwZWjrmpM
 Vz23moV6dUUgqdf4/Wg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX0epSctQD0AkL
 YfxlUuoyLj474LJaMqzcVlRwxDJph+2N06QZZvwEqyO9k6sLp2jQLzydmiSBHJkkSI5yW8TSiJO
 jsUc5IAjqjhf7WdQh+SGaGw6ICwAbwU=
X-Proofpoint-ORIG-GUID: 5VZ3kUIi-_OFItmOggfI2c6QlV3sIOGn
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b196a7c cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=dOGttlP_3VR16QbyAQkA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: 5VZ3kUIi-_OFItmOggfI2c6QlV3sIOGn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090055

On 12/4/26 3:01 AM, Fabricio Akio via B4 Relay wrote:
> From: Fabricio Akio <fabricioakio@gmail.com>
> 
> Describe the SLIMbus controller of the audio subsystem, managed by the
> ADSP, and the BAM that carries its messages, both disabled.
> 
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
