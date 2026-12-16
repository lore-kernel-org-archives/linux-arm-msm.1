Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438672;
	b=nP5hdGUaaS0PuIS4fxF2iZnssuUkqT6jOZL9fI7M9rt8LCt++k95FbUWCslA8/POafD6
	 iicImWUuWUDyO1SJkZa8U/Bfz034EVI2/HPqG9hnjlodyoOUPJXbbiFiXdLGpnYUeSqVn
	 2xdpiWjYM49GHs4xAH9QylolbjQl/42IF1OVTIqVo1gN/vuJUII/34eebau/4nOFcppo+
	 JiEZR6FCOifxPeqZo6owyM6lFoqprKmZHwymWJUwTq8WwKmdoQ5iC7DQTbqkOm5s8IaJw
	 YqAclKhQe+R7fOYODfU1jIpLCDAfh+i0bGUQzlgU7sbwfl06s0AR9qEfhwGXI4VooZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438672;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HHVsIj0RuOxwXETWW41IJcBf/CmGBVbThWHIQXVA+GM=;
	b=HgAoW8y/UXCf58Xz/qJjmWKXJgQLq3bzpC2r5VFTdDCHnYyBJ3xFg2zV9zbryOCj1BI2
	 7TTtryHFX/z0bzcyC/m+IOsTM/aNQZl2T49z4Au7OWjoYht0YogfqOLy6pZ1sPQFsShSL
	 M/ZLZuraetOQ12jsGGDlMGRxd44ee15/du9/W+O9sT2gohabHLQRvYQB5sbh0LBY7FH5j
	 xb0WVRzISI+qtz5zwUv2giZQSjhwQNOKsnvLP1ml5yPB9mfs/Ydq0r5W8qL/I2MNH6wVz
	 Sh3UD2dpaWCVrYmbSBZZUbIpdzLOlnYLSjQeeWmxZagpeEHzH1mc5Pd3Dg5mq5+D+uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TsEGKovY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LSA3BNOa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB62606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 16:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AB62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TsEGKovY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LSA3BNOa
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFp3e51970175
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 16:31:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HHVsIj0RuOxwXETWW41IJcBf/CmGBVbThWHIQXVA+GM=; b=TsEGKovY9/Xm6m1A
	i2JiOISWewXTveW2GcAdE6t9Ibk6BiULAbk0ja2FycKJZyr16NUcukwqnsnzXeCu
	e6hSqZ92jSI6euhveeKRaXS7oNq01QajEwoFmDEgHIZ1Hp9hCw4UDq18vgoSO9JY
	ajGF398wU0gyqGRYjaiQX615ZVCiAcdqAVWR+t3xF6sbX5dBn0Y9J+3kgRJVoWhJ
	X8OGq+cMyvvlTf96CnWc9dy8zdI5n2TxprX3Ls7fcehvx6URPX1ZeIcLl9H0VkVu
	vu3fwYt1RSweeFbaCVvq6a+YivbGN0d2CM+EJb6nlu5q0pZvCkbgcgI/Nnuoy9pf
	mehVpQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h0jan-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 16:31:10 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1210f6638so190869e0c.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797438670; x=1798043470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HHVsIj0RuOxwXETWW41IJcBf/CmGBVbThWHIQXVA+GM=;
        b=LSA3BNOaPpGNbY4ej5Dh2aSxNu6UO2LWAE4ZDZqPcdFH23bblbFW838+cbP4WLMkt5
         dfcBD+0u8LC9BftTn6Vi56TXE6EM+8ZAlGZGAbTU1RxEypClRcibYjYPi0fy8q0I9SsP
         FWYo+u7K8AAkqvfQQfVPy9eKRok7iWtjnX6XZhB9bzclxttdDzRVOE0QdRbHSMoMZmeI
         YQx6bXLzdW1uRray8hEPP9eOV/hbS4sVkrwDFF0m4p1cTW7LG0Ipl1MuMIBVzkhh0P4F
         yG5Dll9EaWSONlZo3D/ydHMiOvQDvkTca2M833MuKKr4rZTVbtsJc8Zj4i8NAFQ7RUhu
         /OSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438670; x=1798043470;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HHVsIj0RuOxwXETWW41IJcBf/CmGBVbThWHIQXVA+GM=;
        b=0W1Vw1/Susoxh4zaWuOD9mptn7kDsXs4NILxpGVJsHLQ3fd6ArzpCLAqZWRVvC3TiR
         1P25t3HLyLjYpyQa+qK6b48s+Z2k5LqLCLaG2H8Ucv6XeDZNl1teErT/ZjTlPWOboh99
         7veXEpg5xeeb+fsjdjtHMwoIQzdPKvni5hRsq0SoRRnK980BCtIEo+GJ2jO7dT1dYQyj
         3LmsffsEjEYJjseIxs6Ce046TGvPlVzD5k+Y3AZhKA+Bfl9//4GT/3dcTABB3hpDKCVU
         /TRCoDVCK6I6twM8OzIbDB5u79stNGNpAYCId9HO2SswVhrzb21jC/eKoQ1hwFHKxir0
         OFhg==
X-Gm-Message-State: AB4q+uGS4vyt2wNzS/+Qh4l+XkutUnvVftCPCOpukQIjQZJjKxWuIw0z
	NvSidsTxVUEFskWiqO2EizIzU9+jBH/yNnnY9/H+TZPbS948Ttuj9KwziJ0sgSIROMlk5+NQppi
	cteqBoL5+NMQS7R16z4FLB+cDEq5UXySz9bouadQRleINldA6HpzxQBGHp1qbACeoG1dT
X-Gm-Gg: AZFdTZezUBxcUkRe8IN5RRSpvPOejybZfgSFsFSRjgAYYwTl9xquqMbWJ9jbCjy5Co7
	6wOVS1pCMYQSZbAT172yVemf1ONMndOmDHeYFYz31Z728UyWcd08yW1bNuTZEaAXEus0Sktk5Oc
	4+5LPZzJiEfPsKEd68dQJSHra3+uAol+YpulaUGuHQ9feRwqZ7j/2Qng+pP6jmLVoyURlCjQwrE
	SD+6X21UaYUlZ8dSUMiBSYngOqWcrjR0wNnz5m/nQY+vecewswiYlWCElXENrxDHrCmJi3jeJ6y
	nSimTYIenVlZkABQtbASRVP7VCvt/OMAzrpfrmCXD+jQULJ3ERyXglEOUfAe3dLHTjgHBc5sZrh
	jt6NQAzJlnIuTEdUqHc7Js5uc2tWMP7SDg4FUK25YfTB6CHqg00IUfrQDL1fYZj94YrtF0aSbju
	tyu4aA+w==
X-Received: by 2002:ac5:cdb2:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f1ab6c0712mr1815230e0c.5.1797438669672;
        Wed, 16 Dec 2026 08:31:09 -0800 (PST)
X-Received: by 2002:ac5:cdb2:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f1ab6c0712mr1815190e0c.5.1797438669135;
        Wed, 16 Dec 2026 08:31:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e901f1sm95425766b.19.2026.12.16.08.31.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:31:08 -0800 (PST)
Message-ID: <1501f285-5ac7-4c6e-82b6-29e6e14a7d42@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:31:06 +0100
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
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: add ASUS Vivobook S16 S3607QA
 (X1P42100)
To: "Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261205224621.950012-1-ingo.kubbilun@gmail.com>
 <20261205224621.950012-3-ingo.kubbilun@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205224621.950012-3-ingo.kubbilun@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXxQGv2d73pe07
 XrERL/JNDA2MSdGW97KY+snBd9/WkBhxjepEd0D+q0Y2UUsg9OKo3MnMBHVH+PgLYJiGuahPKEx
 qGNxfJPDIkT4ziQlPnxhBU1lZboqEVJlourvGWkkiRvPjvv85wFA5NvaaDHtVN7KvQEr75FKsQu
 v1IIBA2DJPVRNJWhhGx/DGlVzxWNnyD+pe0Y8pPqjTLhfl6zsS0n1rPgQqp+VATFpGZ0x4YFpgj
 2ffEEIxGziRIvH9l4DrwfoWMpKb0NVXG7rrwEYedEoru7/TE6WTVKk9F2Anyk7LtEHjcIN+tluR
 Ath0X2kHzPRfJioNB1Oycxl3ptik4NMBmUY52Rq0+cyozkNWsDdd1B2X0v7Fy4kRtc5MPO+cg0G
 VrhQL3GQ1vhou8HEVGfyqY38jEBVn9S7CJHARHQcexfoj9gWF8HoPrHrj10qBtZJkdSNmYv22gE
 zrGfaIifDWSgZb/BFcQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX7jpJmSXEdLXX
 VLbX0el464XYA+vYxf90AjjJL4mZen/bvCnZHFxmRb5D47MHTVqSON6x5i/8L5HuUvfF9+tfTB9
 kjdDNy1FbP8Aay2AwldXbW66/XUYRPw=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b22bcce cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=eEmxqzp-_tUZlMh8pKAA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: iNrW4y59-nmk-oBs7yy3AMNE7PPXjGD6
X-Proofpoint-GUID: iNrW4y59-nmk-oBs7yy3AMNE7PPXjGD6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

On 12/5/26 11:45 PM, Ingo A. Kubbilun wrote:
> Add the device tree for the ASUS Vivobook S 16 S3607QA, a 16" laptop
> based on the Snapdragon X X1-26-100 (X1P42100, Purwa): BOE eDP panel
> with PMIC PWM backlight, Adreno X1-45, WCN6855 NFA765 Wi-Fi/BT,
> 2x WSA8845 speakers and a WCD9385 headset codec, NVMe, USB-A, USB-C
> and HDMI. Also add the EL2 variant.

[...]


> +	sound {
> +		compatible = "qcom,x1e80100-sndcard";
> +		model = "X1P42100-ASUS-Vivobook-S16";
> +		audio-routing = "SpkrLeft IN", "WSA WSA_SPK1 OUT",
> +				"SpkrRight IN", "WSA WSA_SPK2 OUT",
> +				"IN1_HPHL", "HPHL_OUT",
> +				"IN2_HPHR", "HPHR_OUT",
> +				"AMIC2", "MIC BIAS2",
> +				"VA DMIC0", "MIC BIAS1",
> +				"VA DMIC1", "MIC BIAS1",
> +				"VA DMIC0", "VA MIC BIAS1",
> +				"VA DMIC1", "VA MIC BIAS1",

see

Fixes: b49e37de8e70 ("arm64: dts: qcom: x1e80100-crd: Drop duplicate DMIC supplies")

[...]


> +&cpu0_0_btm_thermal {
> +	polling-delay-passive = <250>;
> +
> +	trips {
> +		cpu0_0_btm_alert: cpu-alert {
> +			temperature = <90000>;
> +			hysteresis = <2000>;
> +			type = "passive";
> +		};
> +	};
> +
> +	cooling-maps {
> +		map0 {
> +			trip = <&cpu0_0_btm_alert>;
> +			cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +						 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +						 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +						 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;

All the '<'s should be aligned. But as sashiko suggests, you could
drop this and instead wire up a skin temperature sensor
(thermistor read out via a PMIC ADC)

[...]

> +&i2c3 {
> +	clock-frequency = <400000>;
> +	status = "okay";

Keep a \n before 'status' please, file-wide

Konrad
