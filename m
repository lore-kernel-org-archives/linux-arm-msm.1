Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999668;
	b=xvZ/qS7nYAlBiGyN09jLP31QO7m46yakgy+gZRWKh90VbpqnUVz73YsAQcHfCvt1h3Qc
	 vEp9ZPn6t6+0E1WViek2sA0cwtW37qloRlzcg8ZLzqRuxQ/Xihrg0kTJszB2TyWsOO7SY
	 eMs/75J6rdkjOFr02qEQ+pzF6O3ARx5JEE33fT+qg48XWVQQDqDMG83XwsQSMAVaUEfrG
	 zkPWbAnXLMBIH+HmS2G1zNWevWE4tUJzJy2bxVqmKHuepSc2g9sYxc0y06F/pbX/bRxEE
	 WvwpzCCeeTs0BPTug5GILbpZEgFp+SG/Buao5O4PrjSL7853n32EOKsy+j5WimUbxJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999668;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=;
	b=kTEH6DPZp11KzImaxD5Tpz8nhrHiWSIVld9WOSJtmpxhJSO1+q2DPEJD/lhnJjWxlu4/
	 TOcYudmyOCZ6MNdN0sFoJk6pDwG06YsDK0g/1H8ihToSADinc8wiUkLOMqDak5yV3O5B7
	 gg3LG2bJJBzhLYMhWwQr661FGK6Nhrs2GDqLorSxRw9xsg/r+CF2rY7gVEJyQaDQqlr2x
	 RfDz1QmsbAu2k0HAj5/gBuT7eqskmPGW2UyhIv8o1MlkIJ2ZNIfJ5eG+/vIsiL0+P2/+n
	 HrydYMpi/cCeSaSO0rjEVJ/iQb8SZ/sPl7p0t954M+JT14O7o3N598CrPPmyj6PhuEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aGFKzSsj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DTOYmjOO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A71606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4A71606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aGFKzSsj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DTOYmjOO
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p4cW1483769
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:34:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=; b=aGFKzSsjBv9p0zyi
	9NKQpIyvrvs0xvzeDM6Vw7UQOyJiqKryRODTi5cc35nAR4kJGD7C0EGhdiQ0GouX
	6d7Q/+RFAR9HLOvbHWkXgz052ehSSaFHYKVTe3jM65JWqfibcaTm/SZv1Eygg4Yw
	01HRkc3yc2vZ+Tr0ZK0ZXDeCtSw/1T1Vpt13gO/qcL9Sr/XGX4kDk52f5tBlllDx
	ZRVrDrSBj4RK5ia15wM2YCBxju6iQTA0jxRkewkEZ3i2X0jB7ouXFzLDI+0kYwYg
	CSLGbdpl14djofQdyxzuevCdEYg/vF7ykH/MCheYtu+imvrXs5CaPsQNdUM+6tBs
	vt36Kg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhnkp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:34:26 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db0636d859so31037137.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999666; x=1797604466; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=;
        b=DTOYmjOOjHLtvpJX5Nj4MPNxxevxLuKdAwBJQQQpT1JrfH5E+TTcheYvU9ccHyps0k
         4viUg9B5mL4R4cEUzgslncE3MmWfqkpzGEo5sVBjaQtD9xNLPJr6wrm10GnEwMPc5EgT
         lR8b2jBPD0OQxln1S+93O7SHiP10Cvj8be7mR3aq67ere4t+sp+irbXfEVFzTMWj0d3c
         tzIA/xfQqiGXZzCnyPt1w7ZiOSkP01LL58tKv70NrDG2pAXHsWHhhdrXJvgC0wOUdN6P
         lRs+uhQDRaK+DN6kw5QOrNmJki00pfHmScF+FtwCk8bWs3avDHht7eQQ7s2N4Fh8i0bz
         a8Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999666; x=1797604466;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=;
        b=Rz3M8Ggeobf+U2Gcgk5/SYSq4Sq7TZF81Oc/mxOjsJ9t64p7df5kxlBKJNjqg9i273
         F8wxYKAGUjnwt+GeGLOVV2wM9MyTaAWuYyvIfIDBy7xa7tTTRZiIPTXc4Vr2otIYaCwe
         MVbuvKjA9Emjp8bZE0mwtStqTnOKUHJD2f542siEKiZ4D6BZ4IdfYKYVtVNoQcEWun6T
         wN3adehDmbJLdWpqjIkapBBFM/7tIWkIe0M+8injDR5qBJ2jJKQoPEgJqTBD0CvNQVT1
         C/tofAsN5pNsC/cXKwMlAceA51RBGCYgDZ2crfBjetvA0Q9ublZETxoX53TULnrVb1/k
         mcQg==
X-Forwarded-Encrypted: i=1; AL+hErEbXTG0/ke4Clq251xGv3E70bOvn4WflfSnWctu3KYHNkKzCz0Px8oKcaQK6b3nNsPe+92bPLq0Tky48TNO@vger.kernel.org
X-Gm-Message-State: AB4q+uENXuA/1jCERrYHHZUtIatvjImxoZtFls3Jj+/t+/I4AQ9SKdq9
	18DxVwW2Q0EXNRHlCjxm0zo6SfEF3T68pTF7aRtw4cAIU3zUyPDLTIBXD+Fy79D/Im+kDxcwbY8
	VTCkCqfHEmjBWmvvGnYHiAo2jzpKGerMAdBh8b0hK+l2YoO5IZrVAf7TZ6rINVW/5q99D
X-Gm-Gg: AZFdTZe5Uao4Z9jHHpBDZQ95fB46I4dlibb8URisL5tVjfdeyxhcPgMeYV8bS8SVMt3
	WUF7sG8biVmRWP9PhqaHD3ClVBbyVEzlMONngvmRswOzYEwlMGbtJ+vqXjMkSzjogvSx4QlkhNP
	+a+7snbYAas0P7APNPiiJXgdQwTPsmbdlrTts6eFSjIvilRenTJ5Sn93AxEZeyWtOEWNuMQCgX9
	TeKSSt4EYk5UMALav3Xu1cujAKHoU1aL1VKpViODEVCNviPhBF6SNLWkAFpR/zrTmJrctXa4nZB
	eFRQ3ZnMINgJFjubUPGWaKflSFOwZ386od3wSQS2p0QnrDp8nyU3xQihmCQyue/nQfGYGiT2bjp
	W42PA2nAniIkz7UpSVK6IovnKIzlJ6EEbcgcWttXf0W4/t3zSBSjFh7N2KYboWtIEhUgz1Ws=
X-Received: by 2002:a05:6102:a15c:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db72d4307fmr1538552137.1.1796999665613;
        Fri, 11 Dec 2026 06:34:25 -0800 (PST)
X-Received: by 2002:a05:6102:a15c:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db72d4307fmr1538515137.1.1796999664988;
        Fri, 11 Dec 2026 06:34:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a389basm569968e87.48.2026.12.11.06.34.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:34:24 -0800 (PST)
Message-ID: <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:34:20 +0100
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
Subject: Re: [PATCH RFC 2/3] dt-bindings: i2c: qcom-cci: Document Nord
 compatible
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
 <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 6so4n2-xypzubcmn0PQeVaf0Qbx-23pO
X-Proofpoint-ORIG-GUID: 6so4n2-xypzubcmn0PQeVaf0Qbx-23pO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX2UuW8L7VVN/m
 qWS+7DagcvPxjlI08yy/bHmC1o6mWCNzP2/2Dl9Oto3nAfLANCHW4sZtwDd/iLynNdJI3UlvODL
 KIYGXY7amGH0j2UjDZX9i8+sAjCISVPO00pxefSL/p205MjgyfWreqOvciXm6QpIvFv8MTp4KW+
 65wmicU9S7kagvQuXcXpfRf7i8GNWh2grLu+xEpAjhxJZIBOo0bgeXtsKbKvO1ovjn45peXIXaq
 5HX5r2vMAQCRWi4Rv2N3BJE77y1GTTaZlEjNSB4GrUrLXpgKAR7+HiXPuylo4NJPoLTwhH6t/rK
 G8qUHweFtuYqrflqIUhJDx2197yg6sLhHOs4CrE60Ih536VXwGc90Ixz+gL8UjormJBlvDc5O+o
 Mw785NgbKSMtLxQ6UB0roswfqKz6Qb8eAd6EtG1Y6gm0g6bCdLz9/JLhXOyn8T6Ey+ZYQ8BKzED
 e5DsP5uT0KwuVuWG+0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX49WegROddCyR
 sxoVTQlIs34ugTytuyNNm4NSBJJZDOkLUcIf4PrrbczRmc6Zxvj1uRlr1P03yPiXXAEf1Wrr8N5
 ZVZAthOhXZCiV84a2Sv/z/Rm1K63E7g=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c09f2 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=gNKNBjcraVyFTjPa_3kA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057

On 11/5/26 12:11 PM, Wenmeng Liu wrote:
> Add the Nord CCI compatible. The CCI is based on the CCI v2 core, but
> is wrapped by a CCU. After reset, the I2C ports are routed to the CCU
> and the CCU output mux must select the CCI before any transfer can
> take place.

[...]

> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,nord-cci
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: Camera subsystem top AHB clock, needed by the CCI
> +                register interface and to access the CCU output mux
> +            - description: CCI core clock
> +            - description: AHB clock of the CCU wrapper the CCI sits in

It's sort of my fault for not paying more attention to this discussion
earlier, but I wasn't aware that skipping CCU impacts bindings.

I see there's 5 CCI hosts and a CCU next to it, all wrapped into
the "CCU wrapper".

Unfortunately, the CCU wrapper's SWI seems to be CCU_TOP, which starts
AFTER all the CCIs' address ranges..

Then, CCU and CCI are mutually exclusive, but in my reading of the
doc there is a usecase (gpio control) that the legacy CCI is still
useful for.. do we know if that is consumed anywhere in the real
world?

Konrad
