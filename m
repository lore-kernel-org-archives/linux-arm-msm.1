Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436902;
	b=FQqN9vvYc9MMUaWbLoFTmZFwaEW6jToWLj6SM938CxwNONbo/MqNPgXUYYnpxqKEdpTk
	 WCwIkkJaKnjGfYHPPMXBOmFz3yiMNHKYMfYSUCFYmuNBPteU069b0l6t+P43V6v0+TIaO
	 yWdGeb7b6+MLJSsb88oj01xhsgdq2S2bCVRGKNjXs4qDo4q257W3O7ahrTYc734j2lb3C
	 J4gGRzr20CBiZQe6VfKq48nAPJlrWyQgoE+F2O21xBqZHg27osLpAucBcBt19YingoZwf
	 dOuU915f/yyp93hzJS1/F0pgD9IeX6zFNVFOdup8vl71O0N/OiB/YXNS58CFpW3Eqng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436902;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YAORRSiknMglsPiwLjf4ww2bLAAoMWGalX5W3ytsZWs=;
	b=Z5hPPe06kAV34U3v9ZiUBmRiPtoNo3rQEebRKVDhzzd5D7vD9c8hLB+wqXVy/tG+pJko
	 5g17z8JHG6y7slpYM5efrGeXy63Q9XsQyv3OaGeE4nhL2PO0LRYDV6JbzkKKtHTj8Jpc1
	 9aYZaCH2KBd9AHEk8t0Z4M8UBNrfTlcycdInpPl9GILvkwa/HSc96EeF8/27ABUhyQPvX
	 fmMkapQAFhxI05eWaYqy7On9kM4mGk8UwNOxY3vCoWFmXCiirYUkTGOXjK9oljGm07sDh
	 pYP+rXgZPA6oBD6STst4BVQrIWh0d+fnzdcNR29m2cpwccep08AydO/zhxF32+mBAIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VYG+hwN1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ykayg0dy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0132606A326
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 16:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0132606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VYG+hwN1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ykayg0dy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFp5eE660687
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 16:01:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YAORRSiknMglsPiwLjf4ww2bLAAoMWGalX5W3ytsZWs=; b=VYG+hwN1HiRwMjwr
	QSRjOghP/BJA0XpggeOacS/Ic9cLv+77ne1Vq8y4SH5OkZOMzXn976xPWWu5cIM/
	HmgUspIbE21ihcJmrICIiso2zHt80n/fiY92199kPrNktnvvh5I5CUSiMMznC8Bs
	JkW4KdwFUk0+vMFfqYnRNIdeW+naq66IiuygN9CUUnJuHANXSo/O0S3oUStCl2vy
	iqBXsIBO8S48Csa8mF84L1lxf3gBevQarIvIzxllftWvplhtSP+pTSsvVI7bp46J
	C2cHgrlu1BJYXaPWiD/qyXs5Sph5O2gvq3uio83ahquhtfc0G3vSeTtSXsw3l+iV
	+8laUg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs3f82-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 16:01:35 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f02c63901aso14540005ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797436895; x=1798041695; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YAORRSiknMglsPiwLjf4ww2bLAAoMWGalX5W3ytsZWs=;
        b=Ykayg0dyI2QpgMDo9QIHJiI13Qzxw6PAh4Yj3oFltBESdoXWG9wDmosdHHlAAJo/3W
         jaezf0ACQTmPAPmxzhj1+xzFOiMzL2ZRhnTUuh78U9DySvcDBXVuOjZBSMQQG1VE4/VI
         UpHTE1TOQhUJOdWct2tWsmIoVCindBPTbP7esafODyy/ZhPhJvPcBIclQ78Vsubj8I6P
         XqatPbHTB580jwOUtytMWBSN6PWbAkz7jnYvxhBtkqgjhYeChQZAzCjJl0dHTY1Vfzed
         UlFyNiGHjIQVCIUpfVJ4KK75z8shrPbNpohFGgNaCzlx9bMNv8DSI3PcMaFFLtQHpBIq
         Olpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436895; x=1798041695;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YAORRSiknMglsPiwLjf4ww2bLAAoMWGalX5W3ytsZWs=;
        b=wAbGlNaQTELO8ViAGvjVN+BV7biPzR5lF+9z2RHUVObfQPV9JPT9Lisb6dpTQqY8Lc
         ufcSfpbmhRbn/fQaFFsL32+AoK9BS7JKGYLjzl4NJZAnLsOD9NhJ6oEPKvhG9hYYVjJi
         N03EQdVCKaD8/wWRECZwEg8PIo+piygduyO3gegkaOkxF6ZQR2L99VsPdDdAXnYy79uA
         lCCt7l9VumiU3A0y6n9HtRFcS4Lz2LTGayfp6gsQG22qrbsQr7PoTu/GDrf1t2pygdLn
         ogmlHaPkUVcwmZ0gSCdZbMzTrdpvOsiczixLhzqmOBNi+oG1uI+DaUY2ocHx3Jik+rKa
         X51g==
X-Gm-Message-State: AB4q+uEoKLh87B5dvo1z0zzi1JV4dQ/vw6J3oJhu10dnQB5PcaTJC6/3
	35TIIlgq33JxeGBN4OKUvh7HNeI7CSSCR9ytsHyHyjWBpN7fBLOLLhpC3epQnWYrdJHiJjEPibr
	5JkMzwduPrQTs0+dYJ73SsiT3DvgoDcTYYqXRx+sMinh2OP/IIVH6rvQjRfZZ35kTH+Eb
X-Gm-Gg: AZFdTZd22oLl5pXeYyw9a5/bEQQnW4kLbaY8YmXPyA4h0YWhPN4NUzC/+4e/IyPtI5s
	eZjApeWpNNB9VnXPfrIj2NWdJUmMji2hIymyDAhe2mkNZJyEhEs8uoXQFY/ygXUqrTa2XPbHytG
	gJjQrvUsGorebSOCiJrtKpJcxZ3sSnmPfkbNqVrStDQxWsUWtHQb8eJJsfHtiTJM65oPQFYA1FX
	OGyXYdZwNu6MLOz3xNXFUeXxK5qcWv3m7qZUe0YLps4RbVX8GVKWAYgYLve/KZy9gN/jh0Thfwk
	FBTKb0a0I0BvkvcbQ+D4DFZOr/iUW/I8Y3u7Vb09pB4lQBD6EtUMdWxNk80M1Co/Wa2LGHmlDAK
	PuV+M2Xhek4mb7JXb4T2NFKL/eEbddAn6A2jj0G38kBg6WzDS/EltKjAMuOR0dlVSIEuYWZ8n0V
	ZeuRX5KZUXu/a1unVhv5qVzMK47hs=
X-Received: by 2002:a17:902:fc50:b0:2f5:331f:fe2e with SMTP id d9443c01a7336-2f533200064mr15306575ad.3.1797436894908;
        Wed, 16 Dec 2026 08:01:34 -0800 (PST)
X-Received: by 2002:a17:902:fc50:b0:2f5:331f:fe2e with SMTP id d9443c01a7336-2f533200064mr15306045ad.3.1797436894227;
        Wed, 16 Dec 2026 08:01:34 -0800 (PST)
Received: from [192.168.1.8] ([122.164.83.234])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf900esm51276835ad.69.2026.12.16.08.01.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:01:33 -0800 (PST)
Message-ID: <3621fe42-802d-4d16-bd4c-24432074f1c3@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 21:31:28 +0530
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
Subject: Re: [PATCH 3/4] arm64: dts: qcom: ipq9650: add and enable various
 device nodes
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
References: <20261120-ipq9650_various_devices-v1-0-14f53b84c42c@oss.qualcomm.com>
 <20261120-ipq9650_various_devices-v1-3-14f53b84c42c@oss.qualcomm.com>
 <ef03ea1c-bec3-4a82-a602-79c701333052@oss.qualcomm.com>
Content-Language: en-US
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
In-Reply-To: <ef03ea1c-bec3-4a82-a602-79c701333052@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22b5df cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Pi1rOjSFH/wz6AFyaWONbw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=sfFhf8Pi9_k-2TziXycA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: TZmjUff62YybpUEgZNC3MoM_G1a4U_YK
X-Proofpoint-GUID: TZmjUff62YybpUEgZNC3MoM_G1a4U_YK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX8grYRqr2QSvq
 Ib8gZrJIl5AwgvPbd271eshmbG7a05BeObrm3nJLWJ6z9i/m8f6HocG+7HMR7BaZWgictbD3w3p
 gdNO2mKJeucNtphoxnqfF84xtw3JBcc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX9eLL7gKUmS7K
 C9/tzt6dAvBdNoTiakyY927yuBlEab8DKbnxs72K/j4SvtjKpJJDQ/HO+l0NCzQtW7tuaF4djM7
 geskYr6b1ZQCoLzNLYVizmdDeP5f5EKUqZBdzfGfLMQJcNBeGaaILgW8wxq5E/7m6uTGG3mfATH
 2HRcDxQ99khuGX4AGSH0AGG6sCftKEKC/yKzkEs8opbNoWeLnbfjepKM7/sAXTG2yfadgftTRMJ
 J+bgH9e3vkoQGTw2h0t4yxWlj0vf0hSb8jZNA2aUE26BWK5qsWX+3HPochdRzFDpGGIIinzyQ1D
 S/BFfkrF7mttdCtYCSLIVf9HkG3lQqlNSOwREJdcyzqM4oO1lZXXhR8BUa/+sfnoJ4lLRLri44l
 IMvt8JJ44nwrNs8M25ER/yPzpsDwsQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612160063


On 12/16/2026 5:47 PM, Konrad Dybcio wrote:
> On 11/20/26 9:59 AM, Kathiravan Thirumoorthy wrote:
>>   Add the device tree nodes required to support:
>>    - QUPv3 nodes for SPI and I2C
>>    - Download mode support
>>    - QSPI NAND and BAM
>>    - CPU Idle States
>>    - USB2 and USB3
>>    - DSU PMU
>>    - LLCC
>>    - SMMU
>>    - eMMC ICE
> Please break this up a bit, it's too much to digest at once

Ack.

>
> [...]
>
>
>
>> +&qusb_phy_1 {
>> +	vdda-pll-supply = <&vreg_misc_0p875>;
>> +	vdda18-supply = <&vreg_misc_1p8>;
>> +	vdda33-supply = <&vreg_misc_3p3>;
>> +
>> +	status = "okay";
>> +};
>> +
>> +&i2c2 {
>> +	pinctrl-0 = <&qup_i2c2_default_state>;
>> +	pinctrl-names = "default";
>> +
>> +	status = "okay";
>>   };
> Let's keep the node references sorted by label, alphabetically

My bad! Let me sort it.

>
> [...]
>
>
>> +&usb2 {
>> +	dr_mode = "otg";
> This is the default value, you can skip it

Okay.

>
>
>> +		usb3: usb@8a00000 {
>> +			compatible = "qcom,ipq9650-dwc3", "qcom,snps-dwc3";
>> +			reg = <0x0 0x08a00000 0x0 0x200000>;
>> +
>> +			clocks = <&gcc GCC_SNOC_USB_CLK>,
>> +				 <&gcc GCC_USB0_MASTER_CLK>,
>> +				 <&gcc GCC_USB0_PHY_CFG_AHB_CLK>,
>> +				 <&gcc GCC_USB0_SLEEP_CLK>,
>> +				 <&gcc GCC_USB0_MOCK_UTMI_CLK>;
>> +
>> +			clock-names = "cfg_noc",
> Stray \n above

Ack.

>
> [...]
>
>> +		iommu@15000000 {
>> +			compatible = "qcom,ipq9650-smmu-500",
>> +				     "qcom,smmu-500",
>> +				     "arm,mmu-500";
>> +			reg = <0x0 0x15000000 0x0 0x40000>;
>> +
>> +			interrupts = <GIC_SPI 527 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 530 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 531 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 532 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 533 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 534 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 535 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 536 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 537 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 538 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 539 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 540 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 541 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 542 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 543 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 544 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 545 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 546 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 547 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 548 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 549 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 550 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 551 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 552 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 553 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 554 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 556 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 557 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 558 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 559 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 560 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 561 IRQ_TYPE_LEVEL_HIGH 0>;
>> +
>> +			#iommu-cells = <2>;
>> +			#global-interrupts = <1>;
>> +		};
> No dma-coherent?

No, it is not. Let me recheck once again to double confirm.

>
> Konrad
