Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601743;
	b=LY6Iu3C2PhUIP12VsJFYAZrNZ3Sq2Xa4+kyDyyNhHQ/soXeeREEmaHXITc8XTqlxO3f5
	 agYA3JPWDV+Dcrn17SkK1LD4UyQ6BIN+U+CLpGmdn6hIL+1V6XS5MxfUF0C+Dytol4Skt
	 kpO1oNs04qk+NxKvXLz1R+n+vnN71CE7WVhjN74nqhA2ieXTY4bxd5U2pW9kKGeGQBSZX
	 7I/R9c6H+OP+RSjpdRlhg/6PIWdPWQBwUSb7Hh9z823kat518YN0461EwsuuQCy4bk4ak
	 BzgLwZaKwVDQbaghGeiKJwL7Rl/FGnFC/R4f75ZAZWTvONF8+jEdeA15WTvSY1x2otw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601743;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wqHt0I7MSB3WkojzjPMQB7RbxhSEqyfviVbKWHv33kM=;
	b=iUrJ6d5tAd398ohst7XnCewbQx1W/SUfbujnMaAYYz35UI8CTQbngVJ+OFcf5XKDyq49
	 NAk8oYFvAFaQip8Q/a5m2m8Z53gJprcnTfAQPYz409qVy3DBI6i505d26Q0R02eMOu7E/
	 xXav5w8bPfG1Nf/AYUKuNJRb3Ker0FRTTG31Gfq54Upu4//RQBwEEqxWM/gQgtYEprx3n
	 tHJgP67ghowUqMqEnIcprb4s4XznyXaDCNWjqQzSKwnEeAXQG/QkAa/eWhuO56lZnYl/R
	 dKNuGNEJHAd6VKBSvq5oLKGtvoYiUFpF58+PipqnBeyiJrmbF9x6Fud0HnUbSh31dVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eLZtHLaV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jHOYPOm0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A9E606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70A9E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eLZtHLaV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jHOYPOm0
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfj8N3727253
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:49:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wqHt0I7MSB3WkojzjPMQB7RbxhSEqyfviVbKWHv33kM=; b=eLZtHLaV4IEDdv44
	IWaeTf1Sik5ukKX4iRo318R9dElJVhHtGJJjMN1MiJfqpBmamG8c0fcyknFUZ+Nx
	2GOZsjZNnqQTx/lbAuOgTRxxOO1Bayr4Dxf1evd4QyTdTOaipJCZh0Wq/tKyh+3n
	H45yUZpiBIvp10U2OdForMgKN4K/YhNROKphlY60AWp3bmnvwRwPjo2VY9HR+bqc
	I/Hxqpr6POhpk8EtaCrHoGZLIRYEduVSx0gA2u0ZVosE0sbfyZmvAjRZIzVeWwi/
	Eu3/3KDp6WOSAJrB/S7mZ36rGikcrJ3L97VwSHfUrPBp8D7e+dBu5kjwXXxXjvGs
	yluFcw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9qtd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:49:01 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a19edb7931so28964241.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797601740; x=1798206540; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wqHt0I7MSB3WkojzjPMQB7RbxhSEqyfviVbKWHv33kM=;
        b=jHOYPOm0+rfKtYH2Y7QhMo20h63+N7wXGjE/DcvvPDPfQ9kBUZG4D3hszt5WZBIvb4
         NAt42VWTHjv7LEBQZrZxNjUqE4PbhwcuBgTLOP69e6NmMkrJhij1+s1TRXoaUjyGgVa1
         Ib+W/hBpIto3eKv3wNM9+ERVqyl/SHGhrdLOjgmn/oWM81CHvugf/mtB1OiY0OwY+8WG
         24wwtrMqVX3eLgdWS3NOJYMNrRC8EAevoJDZZaKr+NgYcnsU9qXLKBlQRYL6gx2wlwFT
         aNjgnS/9+zFmQ/Of+h0xtvKsKzhb8jwrcS1iUWeN0K7OeByREBX6BP2RskkJfb1+2s/H
         /onQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601740; x=1798206540;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wqHt0I7MSB3WkojzjPMQB7RbxhSEqyfviVbKWHv33kM=;
        b=wBMgTQc6ruSrA8Ejeee5DUeTGTZW+yp+i6ZNwl2X1udkpjH6v9xm7FcZpbLGOMnGTI
         KfRSyfPYFXb5N47aUzR+t76EXOyVTlSCN7hkWHXHNPqd3zCIPGSQ6B0iEO3nml0/ssL6
         u0ZLAZOMsGGdP7vMOiYeJjOfnCa2Tc7Rx/zJ5ncLsqlRGl/hCsuEYw6Os5OWXjsCuDfU
         Er/INia0sz1asZ+UACkcYH+/SIMzBmO0KqS3nkBxFjc0qx4yKVSE4f4vFNVFXGpynBO3
         S019mTBbRAkJERIvEjpI3xeeSrAaMocgGRC2XHNcn3ssa7qzVikn8eRcSoxVu1lXhUJZ
         AwfQ==
X-Gm-Message-State: AB4q+uFfn4arlrVCoVUZvHElNo3hy5xxwNjPAW86ZKso1Oo3dbTVIYT4
	Pc6iab8beNeBazwOyAex5m6ti5JHNliPhKHy8tuXqOXxDAEgd8pjBmIvnNSiFhjz2Furx+C/OOb
	lgX0ipxE3MN1PxUZIDsdCMUA30X0XSwBU7VtQCbFt0R41DrCitpdGe92qnUXmenjqS8P+
X-Gm-Gg: AZFdTZeOf1XBpkMJM/i3x8ifKgvmZeZ2T7PSQICSGkE6y/bHpnfaHRFBsm9k9t0xl5f
	7yKwr9PCMth7aRuAgIcO04hjC2KbaQkGRFa7ali0jtqXhLDg1FPXvdN7bwKeeX9HXDe16E5DbIs
	lAS2pzRVZ8MjBlDP9xfMSZIUzHV1dqHNpC766nPEn8ohnnTV1ECUqDMmcqI4KhiBYMYSEmMpAPK
	/VUTnvqBVg0ddrhsiYnvo14YCXiD9meIMuCOuZXKCIMyVuVNQmLY0zvaK9dd7KUyWtTfyMksXD5
	lZ09HyOCsph8VAsPjQGepflgM/fXzSkbEkbV09Oe9ND3tnRAt/06ElVvWvp2RQmFuuv0ldTs36v
	BKUbz5HIN0HeLoEIVjAyayazXcgySB8TMZ9ytpNYmT64Wacnu62NmItS6LigULY8NQl6AAbrVnX
	zKpjEaSw==
X-Received: by 2002:a05:6123:420f:10b0:5f1:b04d:dfbc with SMTP id 71dfb90a1353d-5f1bfaa977emr2794570e0c.1.1797601740410;
        Fri, 18 Dec 2026 05:49:00 -0800 (PST)
X-Received: by 2002:a05:6123:420f:10b0:5f1:b04d:dfbc with SMTP id 71dfb90a1353d-5f1bfaa977emr2794567e0c.1.1797601740001;
        Fri, 18 Dec 2026 05:49:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e8fe36sm264460466b.25.2026.12.18.05.48.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:48:59 -0800 (PST)
Message-ID: <6d04d81d-55ea-4493-92fc-c100218d8cbf@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:48:57 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc7180: Add GPI DMA
To: Erikas Bitovtas <erikas99876@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Erikas Bitovtas <xerikasxx@gmail.com>,
        Vitalii Skorkin <nikroks@mainlining.org>
References: <20261218-sc7180-gpi-dma-v2-0-60700ae295c5@gmail.com>
 <20261218-sc7180-gpi-dma-v2-2-60700ae295c5@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sc7180-gpi-dma-v2-2-60700ae295c5@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfX4Xu2ie1vvOO8
 IcQfEUf6v3f/1K4cTECPHhg6/m1uQFfPHKd3DXHE+U9iyLGRNzDte5xj3TEtUgfMI0oeLtIv6BC
 IG7RtC5Ha1h9GvAqwWP7oUIuROsr0WdtVMCF2TTW+RZV5w5iO47fbgrEHoY+9bqZrvvbobvFrM0
 wezAaPXvYq0TGcCMtBbhU/3KZYcvPvA+1tjDbVfMu1b1jHALoYcB1RLtrqqhnaGua8FjUqqga79
 eyuHEqwAH3LsegTvd0cYi04CoHbVn9KV3ErabgL61sMLn8s2gqpFRs6JxQxoq0fgsdFPzDp3upo
 nHCgOYMbBibkF1mjiVLO8gmADhTg9skcybjHdBq8UPAVhcNT3P099EsbCOxF5/4JYK0UonlcGs/
 VcNDKSOf4D/4zAqLUgrJXhHUXbXX3XV01P+EGMAD2m+mqTCt3cJ5sgLozJFsymJ/TOkDeAuU7Ap
 q4o1y3qcDQj9Dil8MlQ==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b2539cd cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=OuZLqq7tAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gFhkZguAiDnkHdPgFZwA:9
 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-ORIG-GUID: ygEvRKQ1q8JB6ke6fDz55H0gPJRHkepu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfXxDNe1gluxiit
 xgiRweYyJa/H/tcI1jFlX5nDYHJeSFLCeIbLZ6LAnbyvV9rMVvC9OOZ6msO6ODFkh9fGeTs2RKq
 DmPkiCSZyoAmzKFoGlJu4yHbNyIfsWo=
X-Proofpoint-GUID: ygEvRKQ1q8JB6ke6fDz55H0gPJRHkepu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180054

On 12/18/26 2:40 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroks@mainlining.org>
> 
> Add support for GPI DMA on SC7180. This SoC uses the same GPI DMA as
> SM6350.
> 
> Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
> Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
> ---

[...]

> +		gpi_dma0: dma-controller@800000  {

My clanker only found this now - there's a double-space


otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
