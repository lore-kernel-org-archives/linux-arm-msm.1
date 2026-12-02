Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222541;
	b=QWyBIX54KRfwc6tVZUkHLPdUeA4AmOl84NIQt+T/dYZroqLyUi8SV/+zAjwsme+PFKjY
	 294Z1bqerOnCtqFjfKh3wo12k9uvLxKw/QD7+wmfzz42RWhtStzEGYiXc7LdERlFOjWiz
	 2IMYFz7WlUf+KR3uYNtkNIZ7MQWo76SNuSXP6513gQqU9kZuVcjahCnGkubOIkcYKAOTy
	 eYGiUUk70qbux9ANZAyYPbmIu9yNr9z51g8pcrY4d85PS2ZZ8smSh4HHNqIFPyJiA3ONl
	 Ne61TrG/eZrk3/yvWlDE0sYovIpLW10NQx66A1CFPAUGjSit9d2zNpWEL/6qAhrwz3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222541;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CzUWTi10K65jC0pLxNJMI0HcYoUfZsHre1Gdkbdg1uQ=;
	b=H+Jt2a0vhfr1gg/AkkpPb0on9tjIL+9K9Gi7JQ8zXS/lrqGkdvsLlUwyAkgI71kHI7ql
	 sDMVLG1ZmTsVXgTqJRcOB6X38Wip41gHPndw+jxKp9fmd9N0Pu9OGFM2NKKByKy/Cy9vM
	 qYVXAtlvcEfccolvyzE+JPe18b+3bZQDyQOOeAWJPyKqMJB9nJjPy/kQLbGJxZM+sxv/8
	 MbtqOL8l3uNMKvA+SbnMhvk7s097C+TD4H2DYRkT3SQW5V3mM9i+eDisbb1zwnfBjOZTE
	 Mpr9WRDpqkYue5gAryMRmp1Oika5NEM+ptw8m6bMPEcqs5g2j0dBd+IU9K/98DHdGjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0JzXMHi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Knk2XAz3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC51606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 14:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC51606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0JzXMHi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Knk2XAz3
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQ84G038442
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 14:42:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CzUWTi10K65jC0pLxNJMI0HcYoUfZsHre1Gdkbdg1uQ=; b=f0JzXMHiXQpe/aHM
	BJ21bwiwT7AJjA3seCWlVEq+k7TMIS+VgcQm5PbPFpcYN1bIQ0swMA5vg9pXkqI2
	v+E0o1GCDBhK3bmPEDxoTD1CbmcM3QxjwBwJ7mfKCnGkmPXia+yY8RE3r9m0hhi+
	uSTme6sInSshP8ZS6+X4jO5sLje5wLDi7nl4Kli2n5LSYzeCCCeiZJwa2puSJsPt
	jgFw/mGvCK9kYOD2H1nZZQDNuvBIRpta822XCR07WnKbhtgUNjlFsWMNjOTyhIMQ
	96/NDZXrcw+asWqSy8d2JrwsJGPGRHMLaG9IIfXZc9XWvlYlcfqvFrDFlZq8ssGQ
	zxWIVA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx133v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 14:42:19 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5eaab6f56c7so805394e0c.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 06:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222539; x=1796827339; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CzUWTi10K65jC0pLxNJMI0HcYoUfZsHre1Gdkbdg1uQ=;
        b=Knk2XAz3Kd0ZFoD+lF2RrLVAWOYgAIQ7ePlCVRLe22BEDBY67tKM1ff8Loio5vnOLv
         bW2Y+B6G9BlTHOF0BPHzKVL0ap376rMFPQkKN1y5//muKIyhvYk7qbGLefo1cAWUgu0s
         GpMrzIKijIkWxKX0Cra7CO4rEURytB/crmotaTMnINwXU6peca7RirivSvOx8VbUpVie
         ymkP0w1I9yrLywww5Ej44wCgyMOe2uzTtmUlmGwS52X1iLMI06nKU7EY7g/Vxie0YvdJ
         vizfGsRu/ySaUjuHzGxy4mN/Bno+Vg6fvpnkseiScARb03k6ueUyEhbtQiakzCZcutl0
         Xaag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222539; x=1796827339;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CzUWTi10K65jC0pLxNJMI0HcYoUfZsHre1Gdkbdg1uQ=;
        b=gWv5pzPJWU8A2cuQb+xN31Jwh/w2tVprphcFbcgfm2BPU337/qMxzsPFPzgioBnKmS
         9DZMqjtBvFaNA2EvansYUuYA6lJ4kU+MY10/dqwXiY3Bna3mtKyO5pb2XsXvPHmRVdDW
         TvTWb/AB2XjlH2xCqhfyvhMeti7QRhGtHG/6jSDdK3toNIkuoyeY3vBBkbGTdbOTA5uH
         iwRSMON3XcDwZRQTLX9244xxc9KXNa6s2aRxoYPbCRv0mQlwYoXwDYp6pfL/mJvVybYA
         477E7HyI/X6HD1nYiyolAdT+RLyZip8zKFBageYiwLWvHhO0n2XmcVpqOt2NTdWB+8KA
         xbEQ==
X-Gm-Message-State: APuU4Z+MX8RRmtS2NyZqPVZKp8Jwf4o9QhbYJZSquV2lX1wGEJJs0xmu
	K4MiL3LIRdmIWRA/9btdHCCDOomQhcOQp845vBENByrCJOzoXfrCJPl2n2ocLJd2wgH/3Tjx63B
	on8u6Nm7dqn+HI5rCd9OwrAnG2Q8TAxHrdM9y0PpfjS8vROYsGone8leNiYLOsUhNwYEt
X-Gm-Gg: AZFdTZdZ9QzsjD8usu3AUQkxPinRGBbJCxqBXjhQzTA8zhRrJppdqApzgk/RfZnDQja
	+0Qw+Tgipq/Gyvz4RO9Xjjc95KXjl1+Up56zqelJ4LUrNzoSn9TjWZI+VxJ+rOx8mDyrdlMBgum
	G3DgTj1WIQxVCA87KYlgSvvZKyvNziG4Rx7OZs4KOP2OX8xVOXFTzT77QsHtFD7JHwoB8LhWKNB
	tC27FaexsybAUuFVruwgXtEC8e6efBmDDM2/I6bDBQ27ETy15JDDwZtyBEA9CWRYay0y8OqKhhW
	GPotV6nheSzqhobDzF7AbGCevH51RvOVGNzQ0OhkH0i6Dh0Bpnyei48RuazsBzRAJDgcgTMOqP2
	CYJOs9fWzc+1uQ0nrAOVT6nwH+/EzAS+lO3AGUmskHO0sF24mdTmIq3kctmb0Nprkyuaksw==
X-Received: by 2002:ac5:c00a:0:20b0:5ec:afc2:c0f6 with SMTP id 71dfb90a1353d-5ee8ae00500mr33419114e0c.2.1796222538736;
        Wed, 02 Dec 2026 06:42:18 -0800 (PST)
X-Received: by 2002:ac5:c00a:0:20b0:5ec:afc2:c0f6 with SMTP id 71dfb90a1353d-5ee8ae00500mr33419067e0c.2.1796222538169;
        Wed, 02 Dec 2026 06:42:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdf022sm1337596366b.67.2026.12.02.06.42.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:42:17 -0800 (PST)
Message-ID: <4036a4cb-1c03-4b90-bdf2-c6b10a99054f@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:42:15 +0100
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
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b102e4b cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=5Dy6X8DhN6NDOYiQWHkA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: N_58e0k-G9mjL-jgkbqLSDC7E3zm6oOv
X-Proofpoint-ORIG-GUID: N_58e0k-G9mjL-jgkbqLSDC7E3zm6oOv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX1SoKk2FvCjkT
 umFz+4O+RsjO4E41xT4pK2fxeZQC6tTJNI8OtiyuDcdFC11dCfIrCPkqaRuA3E82mYG7yaiKyQq
 fW8cmcpcx65jwmQSDllO6W1+PFCTua0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXxodVoxWPHzhD
 kY4kxcAKYo4AQHfoTwE4aPDF7a9QQClOSdecF4GtSptvvMhXK+046oRNhLC1s9pSJhaGkERGz40
 NoqJl6I5LYTJ0e90RB1u3PVowzvePVwkcbAgfR5ET9Um3l4BNMHr+m8bB4vyZ/eQ2hUbcxEodmr
 0thwC1jN1SyyvOwasPFPwZM0WEj3pivRbBI1nfDqXt1+j4cejKTb5KTrOKaCntRgfd/UV0g+LSS
 /FfL0z6pZB8oqKgGCepmLzoWBepyHzTxXTvBTK3rXV8W8w127kQGNlDub8BSJ2myl9DgGzV8rvC
 EBEQnhwVwNICULLZk2sYM4Pht4f3p3HlxhK52drCjzpg+LYUiB9ZNoj8iq0TaeK+HHVtchxAZD4
 0WpdcNJfCP8nfmIIK7YeTRrWHlSSeYDywyT3hwTUv38acweHrSr9qAmO/LA236TTLHYOVS3jori
 /lGZh5IPqqs+fQhZ3tQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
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

[...]

> +			uart14: serial@880000 {
> +				compatible = "qcom,geni-debug-uart";
> +				reg = <0x0 0x00880000 0x0 0x4000>;
> +				interrupts = <GIC_SPI 373 IRQ_TYPE_LEVEL_HIGH>;
> +				status = "disabled";
> +			};
> +
> +			uart15: serial@884000 {
> +				compatible = "qcom,geni-debug-uart";
> +				reg = <0x0 0x00884000 0x0 0x4000>;
> +				interrupts = <GIC_SPI 583 IRQ_TYPE_LEVEL_HIGH>;
> +				status = "disabled";
> +			};

Are both debug UARTs?

I2C and SPI nodes should carry #address-cells = <1> and #size-cells = <0>

[...]

> +		pdc: interrupt-controller@b220000 {
> +			compatible = "qcom,seca-pdc",
> +				     "qcom,pdc";
> +			reg = <0x0 0x0b220000 0x0 0x30000>;

sz = 0x10000, see e.g.

ce4014c27071 ("arm64: dts: qcom: sm8650: Reduce OS PDC DRV span to 0x10000")

[...]

> +		watchdog@17826000 {
> +			compatible = "qcom,kpss-wdt";

This compatible alone is deprecated, we need a SoC-specific one

Konrad
