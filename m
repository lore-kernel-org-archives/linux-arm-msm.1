Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326874;
	b=ZYlgQhkOWWBHp2SyfsQh8V5DMB/4uXvahPYDhkbe/B7oN1c7TACbvACaD9IVMHEo+Nnc
	 d4ZBDaJFRvxB36J6wLcXmMryYpbowlEX85vTdVlWlRDyj8eVvc+jTErCqTNBuFN1WP09j
	 6PVU7vPvTkI4BMifmEGmdEGzblgf0+JSAtYiymy22RbDEHohD5tAMpdfo4JIFEv6Fykoo
	 U4992zv0wFqri44q+ixHPkTiXlNMaJMxYo6qlhsngsy/0ho5KxlnoG7bHa3uReQdCgVFm
	 bmOPu1dBEk7cdM4IKZzZZhIyRm0UeXniXSNgGHZwxRw/3gX2FqrJ4m+fd6O4ySTCZ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326874;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=;
	b=cmw9vWLk+LncwZ7myTGRvU7lmnupDo7L2dfTQp/EuD8kiJ2w4RCEAz38xYZIYsBchviI
	 SYa7Wi2j4DvS80pRnUPLjG5Lff5yyPltLaAFMpSCG1RCqCZLq8vFAfAhuGJqEVtEX3l40
	 3wGHJ4crVf4aC0xLcs50tSDl/4wDXjf6i+AwIUm+r0HYpRPiIZunCGJgf7bY5gBzkt4sL
	 MpcFHzCkWruAiAScx3YhvJuaigyY3575oRigNUgAaWq7yS+FsTPUGf8HzxqJRg0jhbKWa
	 71xQsO09RLGyeClP94/22ylWb+r/jXwHxGt5GuDh1/npNY6aryWzCCbPm6I6qc2qDPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dQ4YGdBy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBI4iPpu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0C7606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE0C7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dQ4YGdBy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBI4iPpu
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53rZG145789
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:27:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=; b=dQ4YGdByaIBFrUdD
	Q16SNFdYJke9a4HJc2n/ykwE8FA+HmxHZC8wI9PsB9E9eefNk2BSll7wQ3r6dhBO
	odU0U5D+ducIu+ia2ruYAvAhVJDMvmtIzYl6js5KeZJPBa1xGO03yj46Ywb8uwQp
	0RIRR2kBW1qJ+DW8e6FomQPs39YAaVWGss/cr9560jF37n52U5ha1PVDlJwHGdcW
	BsPWg9OEE0mReG6a2/DX5LUIO+VzOmW2FnDaH2qGYWPcWfixuIcPHawTW5lSxHk4
	4MqQRu5rns+EnFsNG8/bx2uqP8JKX73lQnSVU/fK1tfRmY25OYL74hUuIOLyXIsp
	EpCk3w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mh20h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:27:52 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1331241cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:27:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326872; x=1797931672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=;
        b=gBI4iPpuvphmHA9CBeG2HR2nY557S+YQWoN7IjWbYtxSySX+ktDS/bMmBWdZiDu57q
         Z3t39Pl0xqRIksEpK+w3hSEKS+6aKGleDEuCed1uk8GAfWnua4HiqgGwKVkAdAKk5bbE
         aaZMp7z4N1D/DL+Z1yCmaUapCRvQHOIaSGUhbteeqWkxlHRGAKBcd1A1piYPMXAkjyOF
         kZD1EhztcXrPbGqAzPn+Has8R9MIQLGF/7gT7PuuUL7QoMP21BgA2uYzNvBwOxdTGsiT
         2DFBTHpiRG6jtFO01BvdAhl8kizbaOAVvunTaRK/K7TYCE9ZZx96T75x9SLFZpBh6vgP
         PVRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326872; x=1797931672;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=;
        b=nu8QF93h1KCuhPnl5m5QuPgdI0kX07oDlmv02i1jA9DKPNypIehsiovykLbk1cXptp
         MEYEZXGvvElVjQF4c5WpPoOKugWc9kijaGUs+6I2SfFjASRdpZU1QK/YyJKGLGrYUR/x
         8GnkEMr0Ov0NWF+Zycw7kOoWqmk6JmbDR8JT2i+bwu6fHWZY/amSBtN0nco/XigGT0/C
         G1Eb8+bTABva14M5ehYmdGiRAhX9in9UyyNqRMkG8ECJ3+zCtoaBVA7Xif+cqdtIQ0nM
         09v2v/4z7F6+KvyoEhjjwS3MwjFHdWFAxsx2mrS2dGcoZH68rTFk25+X4cbwOgsjR9pp
         dh8Q==
X-Forwarded-Encrypted: i=1; AL+hErFtrtNX7k+PtfwJYCBDqYlVYPpIMqfgYTIihMcaSBeIuA6H4CSxBT6oEDpNqtutUB0lMGBQhjcvbrOxCQOb@vger.kernel.org
X-Gm-Message-State: APuU4Z+mn85sB+xzkGo/uAiK50ccLDCi0eNdw8rqexHK3JArLPP7s4/P
	EyrahWV9JH4tBhOPwe6PxcAExk8mErktP64EyQrSDaeyk5jBfWaBwXLOi/fusgl0SRNIybHd4lY
	GwxMEioexC7MXK20MZ8uOmWcBQv4EgVWdeMSliU4mhI9K0T36smiwLX76OTYUXt1VwGAk
X-Gm-Gg: AZFdTZcWlulzu7MNJYYAqCgWKJo4aEY18eOGD3YbiMfLU5pjx4WemvvMqgkK2klArED
	CCrRV5sW2SqrFMo32GHGfwD4UOAXqRh4qkknIG+acyLBYaHnp5iYwIKJZIC9TlFLssJRVjUuXOh
	f6pp9/3zHlouQQXSq83tGqClbH1wZuQHjAzCcvO1kdYrYfwjs6noMrSSviOOB6gZ0fQaXRnng5s
	8umJnY4ceT+YHVIJG3nAJ5AUksE+HfODu1Cznj/5TWigaWLIkdMnXaJW/IA0Ma+zvPZGnzQ6VCs
	xtsXU7WtvKZzFryZW7WAxTEiHIjM8eAby9ZPwwzAmgz7pfZHBC1wfrMdErDiKQWbkBwzgHzu9mR
	2/ZtG021+6LIc4+aC87jHNURYTMm3O+uwqWaWIVBJxZ5M1TX32bnKj09OoVbYpatKdRyaRbQ=
X-Received: by 2002:a05:622a:2590:b0:55c:ce7f:400d with SMTP id d75a77b69052e-5602fdd6e9fmr38340601cf.3.1797326871940;
        Tue, 15 Dec 2026 01:27:51 -0800 (PST)
X-Received: by 2002:a05:622a:2590:b0:55c:ce7f:400d with SMTP id d75a77b69052e-5602fdd6e9fmr38340121cf.3.1797326871354;
        Tue, 15 Dec 2026 01:27:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f88a7sm36747966b.30.2026.12.15.01.27.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:27:50 -0800 (PST)
Message-ID: <6c141bb8-a202-4336-ae33-1e54e79c994a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:27:47 +0100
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
Subject: Re: [PATCH 01/10] dt-bindings: power: supply: Add Qualcomm Gen3 fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-1-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-1-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: cMuWKfXpzuxTi2Q8Qi-wqWO5CL7EHOuV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXww+kg4ATFHFf
 KebbhJFL2AijnkI+hoXnptWxNfkMvr1iepf0igu5jf9xI3OQdcWNykIqzeGIOte+J8/H2Xgcuyl
 KOz1bjX6X/hzSCrEhn6ZxGN3LzOfvlGj7uCefD8OVYUpRd6c9RGU1HmOFUraItCTsWLU1Mi3+fL
 rwW73imkVd6UhJocwo3CzjJwmQ3IVjLBKqEktOiO/GiUvVBw4lgz7YpNbK9nS5V5JGHgabM1KDi
 GZM373AuvNywNgOhZSKa4DnWwSU6jsUjf6HzdXpvoPWU92CV9Y+lrD0V+XQL3Oqqkljevo95ESn
 1VpRMpAS0aoTw/XXhqoHQDk4uulHkF/cRUOFrTQEbmrU/18BqWMl8RshrqKfiszCGYnrJvR/aMO
 4Bwxocp+V6qjp+79iUdnE5VkTD5+zR+PFoK//++IWflTHBaz9euglQ3E47L2skJcrUJexlQlF0b
 pQQ3FRu1d6y/ZScLueQ==
X-Proofpoint-ORIG-GUID: cMuWKfXpzuxTi2Q8Qi-wqWO5CL7EHOuV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX/pkgoiL6IBIE
 WqyDXxo6uYuKdDTm1d7RohOtTH4bj7RSlZU5CGaDzbLw3g3eFQqJdbuaS/ZERoRKLvO3xjTyYGt
 JJWpul0kQWpGgcq79oAsEMY+TpBaNAg=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b210818 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=aV2UUagJRzWls5HVjzYA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Add device-tree binding schema for the Qualcomm 3rd generation fuel gauge
> hardware found in PMI8998 and PM660 SPMI PMICs.
> 
> Describe all three core SPMI peripherals (BATT_SOC, BATT_INFO, MEM_IF),
> the three direct-mapped SRAM DMA partitions on PMI8998 (DMA0-DMA2), all
> 16 hardware interrupts, the RRADC IIO channels (batt-id, plus die-temp on
> PM660 for TSMC oscillator calibration), and optional board-specific
> thermistor coefficient and current-sensing source properties.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

[...]


> +  qcom,battery-thermal-coefficients:
> +    $ref: /schemas/types.yaml#/definitions/uint8-array
> +    minItems: 3
> +    maxItems: 3
> +    description:
> +      Three hardware coefficients (C1, C2, C3) characterizing the battery
> +      pack NTC thermistor curve, programmed into BATT_INFO_THERM_C1..C3.
> +      When omitted, the bootloader-configured values are preserved.

This is *very* "eeeh" but I don't have any better explanation..

Unless maybe +Kamal knows or knows someone who would know..

Konrad
