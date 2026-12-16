Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435733;
	b=Ml5g3TvsUSOlWvrnfvg8SpZvame8ocYvVdovik6e3ISrVBspM1ZqyE6K69c9bEd8sPkZ
	 D23yEA0L6iTgGj/eDFzlJwHw3BsKNQY6wKQksqx90D1w50/3gKuBo62QSTxto8oP2Xhlc
	 hvNoSdklcGOQZgv0ceb8XBgw/Z6wTigb+8x5jsFdj45hPwsEupH0fiNBSMKRPEyaCBoj6
	 zHmP2kB/mo6WaMZk2Ih1KskGvAgFhXnVsWqfManGFgF02AM6BoxRE4wIBkOqiu9eo4wRE
	 cVNZFugP3GQ5B5L+/40Y/Z8BKaEn3kwDL9+I6y2LuLj9zueHqxJCiGK2j7BsH9dCtIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435733;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R8jrYSv8rzhNTlBBIOa6S31H+cFtImeuPLyHuGYHNG0=;
	b=OoVCyWCILRBz/TRHdVHZzZf/FP6foXr49791vW8FPrjamVuHrZeWfGpzof0/8O+VFQrm
	 dxVhGVU21LUgwyz0v4SLhMfNcwWIiu69od1cj9yTPNPE6RO2Y2GE92rzpKQB9jR9yJsQ2
	 eIvnjDyRZxywFAzIBCNJjIRE/BxVKhxAzXtNkbG9IOdZnVPlji3hBkfBjxRooxKOXzxvV
	 RkGv4oc5CFkftKmq7m601GnmgRvsUtIEfWpc6loGYEPm2J2BiXY48L3KdA5iLzqgcnSkZ
	 xXVi8kT1iIxNdx0hkvulHIYPhjg3de1LlXnfO7HRmB08lV8U1qY6+r8Oo7h49HhSzUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnCzWGnE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LK8H7AKx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3C5606A326
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A3C5606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnCzWGnE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LK8H7AKx
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGEI4DP1762804
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:42:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R8jrYSv8rzhNTlBBIOa6S31H+cFtImeuPLyHuGYHNG0=; b=cnCzWGnEmaNz4J1u
	DlCJAPymW3vaE3Fld+5mY4SbbHeiB6GDV0rWXGCcp1J3rNq0R2kRSZIyLRiIGFaR
	Je86QWlSnkvwV/36ckeD2z3OHtBZE4tGdUrfHkN/85FM2RrX1DFleOhQo/nIob57
	HUiuqOT7pofUeg7rr1DBeSMAVgfKqIhZxLZ2gxXmR4fe/SGpKQpP9w5SslSaYRZB
	YcKZG5w4AfvPs9+0rQp1c7AUR7LangW3lJj2a2zvLlI9i5KN8S/K8IQF2GSdVeQN
	9Sb9R3KOOlejTqdCgJgz590SQzneWNni3eNm+vAL8H9A5CQSz8TYwEwd0my+cIXn
	hwF4HA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h0ajr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:42:12 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a18a302385so30117241.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435731; x=1798040531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R8jrYSv8rzhNTlBBIOa6S31H+cFtImeuPLyHuGYHNG0=;
        b=LK8H7AKx0fBLDTifmUkfo9o3ALoIAvEZBiYm2tWg2azqJUyOS5ZRhvi7sj31AdTtjP
         NJjPrjUadQZD3oJFB8eggBjiGfgsN1E5ccBxoYMWhfC6aInPP95BT5euvJoMG07iw2EM
         Il1j0pmhLD4XFEZd9ipb4BXCmuZ2fq0TyC24+lPv6RRJVHn+ch8tHXDy3BTP/iUcc2ky
         ExfIZ4k06abuJuMnNN65wGRC/SrAv+4q3c2B2Op1sV24LNdpdNB6Qe2/w3wVJjZ/2gfx
         HNrOUEBL7Yo7P8IJ51qF81gGJKX2tvX59gWnIT/EcKjJNHwg/LlBuB0S6ZxuHqUsXuv9
         G94Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435731; x=1798040531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R8jrYSv8rzhNTlBBIOa6S31H+cFtImeuPLyHuGYHNG0=;
        b=OJu4KsytoPQ3AQ8EOUVtzhwm0wEf6dxj8g4L6R8zuRa5laKJAefP6bBUDBThYQFf60
         D597mfJ3gHh2uCdkWgQJkGANJhntiTwmORJYIqmEwqliZBUomfv81d4lENKh20IqonW2
         iga5UYTywG7QZQNHeOtxNDHW/tIPkg5VIH6rhrHyMIGDhvb4Ip+HoL6KIMZL5nUPJR2a
         LOvI5XZIR9SDkXmbWS0pwI5TRPe4lbX042OCPvuQuHIFPSABKryNUNKIyb4CwMfG6akt
         MZ1tVVpDZ5d4vB9WQPdyzuhM1zF1gxVJPsMl3fZK1EZ8DzFxCAsmxg/1AbyjT3aIw0Od
         YsLg==
X-Forwarded-Encrypted: i=1; AL+hErHeYAB9HfmL5+XlKr0bge+F/cCHd6BnBarc29923YWWysn4PxlFFOglETtUDZJn6ZYF/Kkp0BeMyw6wclpy@vger.kernel.org
X-Gm-Message-State: AB4q+uHrgAvqMjUHqEmcfDRuBWV0R9yl4LFPGRNLKbtaGyKUBxSm0Grh
	7g3fc4ehxW8dvj6/PFN2G7ofQzFICVOdZvClLdr7vlpUNqsAB4NiZr6V8Tctdj6suOIjGcHQjWN
	6/2BRZX7y/dLhf/LzmmNMHMk5wK3wQ/TjDTVn30yR962eYOPRFihgYMH4OBbBqostGYjr
X-Gm-Gg: AZFdTZd1Vsa8JeWY6RXiGv8o25C4UXrrAPYAlEGZSexEy4C/tf6MS5bkEBDkblB+Xt/
	qnjekMmRdJZKBFExyY6s8n3o24GK15Z/SAmj/Ws0pOmd990EncU7gtX5m7iEqugQGzgXWoaO2KC
	MBWagTZElTHkCtEaB+xvysdIYfDg1jDUYvRjSbmfU0io00GycoPKqracUuioAFNgYAGBk2DqVEe
	Lg97Fy8mw9IWZrStF0RNFYD3qDAmfsKe7Bw0sXSknfRNyZc6Pn6/vu1JUInBGCWDRdhEr2b2sVY
	Y0n0agwSHUZEtTgdz4oHgKdlSea1T8reufGNtpSNxJ5W4gGI7yRzXTmY7eqW2ZscfCiW/zJ3jhK
	fII2x6XIEsAyjF4TbzChSDa16daobAjAa0Jy6UYC6rBTfbKDbbFMdtUgCUn7qTM0/4zjEYpZg/n
	0R2D9DUQ==
X-Received: by 2002:a05:6122:3408:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1ab2f7016mr2587231e0c.0.1797435731509;
        Wed, 16 Dec 2026 07:42:11 -0800 (PST)
X-Received: by 2002:a05:6122:3408:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1ab2f7016mr2587199e0c.0.1797435730996;
        Wed, 16 Dec 2026 07:42:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e9350dsm91363766b.27.2026.12.16.07.42.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:42:10 -0800 (PST)
Message-ID: <dd5347a0-8bfb-4a64-9cff-aaee32dfcb32@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:42:08 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add the ten-core Surface Laptop 7
To: Jizhou Tong <fqwqf@fqwqf.xyz>, andersson@kernel.org,
        konradybcio@kernel.org
Cc: daleyo@gmail.com, abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <010601a24f88001b-f0eb73dd-860d-4126-9f20-42ef26134a1f-000000@ap-northeast-1.amazonses.com>
 <010601a24f8e3e28-f3a76c20-7626-424a-a6c5-0cd96b017ae0-000000@ap-northeast-1.amazonses.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <010601a24f8e3e28-f3a76c20-7626-424a-a6c5-0cd96b017ae0-000000@ap-northeast-1.amazonses.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfXx3VZXr6zZftN
 0DTcnq8GI/Z/B/ddM4a2tcBQFt72wYMMRo3GO532VF+3LJvTfOr53w+lkCAfpnswZEGx16FpFln
 pVPOMM5JQTAduceygSG/C+HhOcypgR0IeQItuXzkfDI/SpB+OPe3ykbI1pdR2QBJh6m3+6E5EI6
 e1dTVi8lRICkfyTwugpJU0SVRXplCBjVcDzYzrLLNGvUvibW/ZeumRwm9dWA92tC7Y+rOsfaVtD
 /aP0iLpirty4YgLSMnYGYy1nXYCAYxYdXCIBP/FiflntHvIhgbHHHqhS+AhCZidMy5SogDFzLr8
 cPZxtQkHopHdBT0mRlqds4Xa0yqtif5d5Jm5QufZTumGV1s/hoWQ86hhWFSMO5IbK8fQfCNOE4T
 tOi8i9rPXZtXhnG6jW1QRzvzNdht6BTpZA9MYZc6LZ2t7gGBMrrwi6DBOfohR+Hi8yUglMxoJK6
 lBub/3ju+Cyr5K0ET0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfXwv+BPynkh8T2
 mZjQfSrGyJ4n7mWynJLjnB4TyWKdeCdqAit5KNTL8Sb9hqqcs63U3KQ/K1IryaXmGtBiH6cdeE/
 xIXbxrtNHHX79PzRdFnsu71mXC4RkJU=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b22b154 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=zfNuECduAAAA:8 a=wmJ3zZdCWMddB5jeRtkA:9
 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22 a=EUuLU4E-60pLtsqvbPQD:22
X-Proofpoint-ORIG-GUID: NDEP-Ce8zm7hYb0ZL2-argSAPDHDxVEE
X-Proofpoint-GUID: NDEP-Ce8zm7hYb0ZL2-argSAPDHDxVEE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160062

On 12/7/26 9:10 AM, Jizhou Tong wrote:
> The 13.8-inch Surface Laptop 7 ships with either an X Elite or an
> X Plus processor. On the X Plus unit the twelve-core tree causes
> PSCI CPU_ON to fail for MPIDRs 0x10300 and 0x20300. Linux leaves
> both CPUs present but offline.
> 
> Select the SoC description in the individual board files and share
> the Romulus wiring. Build a regular and an EL2 DTB for the Plus
> using the ten-core X1P64100 topology.
> 
> Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
> ---
> Tested on the 13.8-inch X Plus with the downstream Surface drivers
> and EL2 boot setup. All ten expected MPIDRs are online, and a Linux
> KVM guest ran userspace on both vCPUs. The regular and EL2 upstream
> DTBs build and pass the board schema check. Both Elite models produce
> byte-identical DTBs before and after these two patches.
> 
>  arch/arm64/boot/dts/qcom/Makefile                 |  2 ++
>  ...oft-romulus.dtsi => x1-microsoft-romulus.dtsi} |  1 -
>  .../dts/qcom/x1e80100-microsoft-romulus13.dts     |  3 ++-
>  .../dts/qcom/x1e80100-microsoft-romulus15.dts     |  3 ++-
>  .../dts/qcom/x1p64100-microsoft-romulus13.dts     | 15 +++++++++++++++

Please resubmit on top of the follow-up to

https://lore.kernel.org/linux-arm-msm/fa72530a-b0af-4a4a-8019-0b574910e312@oss.qualcomm.com/

once that gets submitted and merged

Konrad
