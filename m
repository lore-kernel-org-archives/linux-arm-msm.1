Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222898;
	b=OhokfNDTuRNx54uL1lDm4iSQmrm7IH28DLSPthsUZ/otyLYtHSuEMhxiUavCBc75mQVc
	 /xUQblH7O5JZbKRGOCAsTmlh1bzDK26tVPqbItXnPw8+5W59C6MCda5QrMX9p7EcYw0da
	 yi87T0YSNBJ+1WWUdCqfRa1+K5NWCA0lgiXPBcGyrR0QpJ24oGE7lJQIp5dDKKY0a9uMF
	 8ulxZgQy9gOqzzVbV5vHGyIQp0wK3avpSiPdtfNnQMVOskJ+9Re9Fq3WU0Cm7A+KD58WS
	 K8cLsqlYJkYrxTlVaivDUMZbUJBp6QXL2N9IJHiVpKoz4QxzMXj0zqquXCNkFCm2QlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+P8LLmcp1lzuzc0PevBMLagQ1xWe8u2mqkzqZVZxJTk=;
	b=heE81P1BIOE0CBa1C6E5/VKW3/GeYYssGz92f829FsxvTt4USeaEzI3vGaRf9yfsEsqt
	 bor+srw/VufLB4kj63CYNh28EbydlxN/RhYsOZ7tyyzkTWW+cX34nYWVae+irQZ52n+R5
	 fh3Emts5x3LQSTQX1GXqL4aVfdZABRhOgrbJ2evYe0zLjFQCpgQN4BSuxZICyD/Dm2A5F
	 d+BZm8LHsSSNxzMki8IC9cA3Bq3DGXxC4DZ3YSNOxGK8eD6UHTio2M06FnmRPYjn+hn1b
	 8SvGVNBQ/MsebTWNUneryRC/8yOveei1T/2SrGI407o3J3sEl8LK4bSxQefw9ZunpJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iu82m7AK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kdUlJXLc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7CE606A329
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 14:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C7CE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iu82m7AK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kdUlJXLc
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQMnF418680
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 14:48:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+P8LLmcp1lzuzc0PevBMLagQ1xWe8u2mqkzqZVZxJTk=; b=iu82m7AKywUyZYHQ
	AsamMxDfEORJC6FJ8L8vvqHsa3SPgLpmbh0W6i2L0tAfOSyR4ZRxQ2ChuoU2eSvC
	Uvl9qvRTD0j8xiPnFMNLQ0IR+NA2TIhF9p2XS958cSxzVtQsJthcsGrYG5M7ZJ6t
	1VHiCIwANVQwzI1lR58yi2MwNdE2VObkKlBtTHf15WS+r+Phr/b+oESnZxqu9UNK
	htQyeYh5ylF6UUCeUqtN6MV7xj1rJCr4NHGNyKq3Bq+mrF23XUTsYW1QaUnU6M0P
	wSR881skuFbvRk7w6pBz0GDPZVSpRa6ZXvM0c3gqjwYcxEbuwuSnJ33tp5BZm5CD
	T1Uplw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a0vcj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 14:48:17 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5ecba171914so702618e0c.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 06:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222896; x=1796827696; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+P8LLmcp1lzuzc0PevBMLagQ1xWe8u2mqkzqZVZxJTk=;
        b=kdUlJXLc3aHLi036eWef4KrGydxvD+/uGUP6rfNpa3mtk47GZuDNTPRLTju0fCktRr
         7rtqShsar2331eV54GRumxI1SSBDecuMSIi/HdcZlMnA+TR5JtQlOHEagxe0AgkUXoDh
         3+N14I4PsjI71X1AfgiDp83pz/nA9YeZPoiN9YkkqCPigwTBSClHQuP4STudcaGqumA3
         kDOOOuoiKesgLiaDrbNQ6+/XVoqhAJeLMpUk51lRCPgsjvNSl/A9e+/BWBmjJrvSXYJC
         oSTLEVquiR0afVYdp54G/RXKl3XSS25gWfgropEnyr9U9YbU3bCYhtcWp4xJWAvrgJF9
         Db/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222896; x=1796827696;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+P8LLmcp1lzuzc0PevBMLagQ1xWe8u2mqkzqZVZxJTk=;
        b=g8NKibuz33H3YY33/bOM0rnaSBhJCqdmOtOxGT46kLF6SMnCKL6OD2BVbdVYVQGuo7
         UsA+1FUw6NSwf+zuzUHcNWclk8NWOTytfhA06ZenBK3Un0axySkSfbc5Ja0B8fEUpCIv
         BJR2Xz2FrEwAhszs9EQ64Wu6hgK2/+FBvCApF5hhurNV8xca98/PWmWiPgFsejycF6LM
         5FmtI3x0MMiMaOMJvOpW6GjaoZvUhAB6UYr4JcqRln6U7oY/rTQ3juSpJ3W2n/7VGk3T
         kVi8A/FXIXmIN22pdvGtUfaRNPFnS5XD0XAletysji9ltL+F2CnTi67cqw+kc24mXAsv
         9gkQ==
X-Gm-Message-State: APuU4Z/WMVZp3uaVMre0a+I3KKLvhLyi2BkZ24Tb0sqYUjR0Fs7mra6B
	Na9ozjjbKsc5oD/NCyZz4eJfwFaw3S6+tGSGeiJXEopjoo4Jh/nuScKzD2FxaK3gf6/6+o6ulvq
	2vsF10kvJGrWYR3LJs3HvB4R+XJWoJl14XHqSpS0jKnT2/ekuWlQNEqvqjBQL56c6jpw0
X-Gm-Gg: AZFdTZc4EFkjGSuQQk3LvFDd82JnphtUIaCa8KIuyPDdE7MU/axQ7KLInTjbL8peGWk
	5+xR11uqcPtl5lZbiQt2QBPlwZC2FrR9VLeTJjjPvdpIGNjXF7FUyDMst8Be4W7hPZ6b9lNzHNu
	dNJdVKjjjNHSF0BPZwH6wCyVV9w/wclZG4SWYz9l9ibTSHcEeNRWLynHNfJpaJWpmSdBy14d90M
	DT57yLb7cR16iJgV0PnRgF9iAYTmUbdtQkCAgoPRn5AakknUYnQrYPtg24RaZ3BAxz9pcPDycMz
	T5iG37vNyO4QoHltzYls1oNwVh6fzOOh9Kh/lVZY9eGzRubggbVxIwLTtvAj6+pnloqC0Wr2Vkz
	M5HU6UzdigJExb3dr/Y8TUGeU7u3uURsRfQhinC5ykgeb6olBDxxa7yM9owXwT2iT+ab9sg==
X-Received: by 2002:a05:6122:4a01:10b0:5ef:d97b:2867 with SMTP id 71dfb90a1353d-5efd97b3b39mr15544526e0c.0.1796222896374;
        Wed, 02 Dec 2026 06:48:16 -0800 (PST)
X-Received: by 2002:a05:6122:4a01:10b0:5ef:d97b:2867 with SMTP id 71dfb90a1353d-5efd97b3b39mr15544483e0c.0.1796222895757;
        Wed, 02 Dec 2026 06:48:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fc020sm16157150a12.25.2026.12.02.06.48.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:48:14 -0800 (PST)
Message-ID: <e16f2dbd-b7c3-454b-bd0b-42985ae66432@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:48:11 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: Introduce Seca SoC
To: Yadu M G <yadu.mg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
 <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: fmYLlCxY_QQZOdHnEyDaUTq8CtyWRRVH
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b102fb1 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=y6ohNTB4ITQ3M9P_CM0A:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX6dcqmvXQZsql
 5OykHMymVSvHCGTUJQCzqoBaItcn7mf0D/3JgpSeS4wqHBb/2A3GeSCbzAu48HxjGn6ZPtumZqA
 D2GWYsDyIxZ0+T92fdr312XkczUkEAURN28cTNIuyk/JuodTD8xnIe5d4aFOVY3LsS7lxt1foLw
 B5OXyyQF2c6XB9eVtpRwy4118msFlYz12FZktr8fbb3UgaGyQcOGRw3c0EtTqTpYK86vpq/Xyhs
 +xMnnZhiGjqMgNT7sMywns8nEW4q33TDu913mXfWdEVxirh7jmduu/PMJplc+z8IpFmrTrO72qm
 MH8eJgN8KQmPfS4XmOd/hMC5pXgEmS20sAqxtbZPDSJ9xxN+V0IzSectpSSrikO/FHufNi6oIOj
 RU9zRHZUsbbcYP/uqbyr7O/H9cqAn+e5VWS1JKRtm0dw02eV3cipQmP1tHzcaBFLfyG5C4/BfIU
 ZjTFpA6PvEi35xncd3A==
X-Proofpoint-GUID: fmYLlCxY_QQZOdHnEyDaUTq8CtyWRRVH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX8VIWgDjxfLqK
 NrILtT9tFBar6HpzBNZEBkQKykfQVLiozo7n9f06jsofuoU6QXM5D3UZtNvn8eIxHJzb/F2OwrO
 6a24slmOP/sNwdHQ0+UXT43wRb1IX/s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058

On 11/24/26 11:55 AM, Yadu M G wrote:
> Add base device tree include (seca.dtsi) for the Qualcomm Seca
> automotive SoC describing the core hardware components:
> 
>  - 12 Oryon (qcom,oryon-1-5) cores in two clusters, with PSCI-based
>    power management and CPU/cluster idle states
>  - ARM GICv3 interrupt controller with ITS, and PDC
>  - TLMM GPIO/pinctrl controller
>  - 6 TSENS thermal sensors with thermal zones
>  - 3 APPS SMMU-500 instances and a PCIe SMMUv3
>  - 4 QUPv3 GENI SE QUP blocks
>  - IPCC and CPUCP mailboxes
>  - PDP SCMI channel and mailbox for CPU performance scaling
>  - UFS host controller
>  - Watchdog, TRNG and TCSR mutex
>  - Reserved memory, SMEM, CMD-DB and firmware SCM
>  - PSCI, PMU and architected timers
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---
> +			uart19: serial@894000 {
> +				compatible = "qcom,geni-uart";
> +				reg = <0x0 0x00894000 0x0 0x4000>;
> +				interrupts = <GIC_SPI 584 IRQ_TYPE_LEVEL_HIGH>;

This should be 587

Konrad
