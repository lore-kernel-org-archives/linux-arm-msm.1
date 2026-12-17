Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504488;
	b=M09pkyLE90u2OTu+gHmLOIB395pmOPeMhsEJIPyKXX/FLHqLh4oNGvjutTs1W0VbASLt
	 TmaPIeZTparsJUsZZ4T7vQj/oyKln6Cjqbe/6n7mYmdW1dy/lrACinZPzz5KKcdWUpKyv
	 jCrSotf61zoJqAWTuHPC+AdUScUtbK2jSpO17/NR+zeSqRRohawMMqZ6ChzMflLapC3l6
	 MB3qKjOjZ5p8vtATBPaIOqiRqqOnbWP5QKswkDMKI0qd1GOTE8SSiurAxGh1FupM3NsWd
	 bSNGubUY5LfSU6Q44ir+YOy7oopE8ocgG62dzaR8vREUsQxBJyZ9LSyhlXYJkWV7OOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yysfdIdDiR4FjPnIGnIHKsjvrbSGvvaWvq72uU9KLw0=;
	b=rDaiY1TGTGXjn4HrrfMYrx1husXDvu68DLPs1JMkfMTF5DjDsVzKzH8Q+Us3MUPq1DhI
	 niZ/E5pSrLldi8uy1CCvPmn8pRC+v3YR7iEMzRURvS5XHfuZ11j+ahYp5tOMEcKwyXjm9
	 puUeKnE+UXHlGPCwI5sCM1Z1hDOvCeDs22yPa8SNYkrxcXzQ1VKzPv2zuS2vP4texFrAR
	 MTr9/zTUHpTufgfydaH6YsZYUHfaZ3j0PYAaNfC3njpEqVEaRyT8C/mRnPOl526dPtO84
	 /3d11GaT/NOaBd6xGb0dFepn44Umw5uyc+ftdXJKwgBVBQXCRY+WSNygqPTOc2h09hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkXX5Xeb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DA8z5s4x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9932606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9932606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkXX5Xeb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DA8z5s4x
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9AKLW1013138
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:48:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yysfdIdDiR4FjPnIGnIHKsjvrbSGvvaWvq72uU9KLw0=; b=pkXX5Xebocci9NVd
	w7GacqvN1ATeCVMqOHZ5rt6ToRvTMhkuFA5deQKpvAWDls+A6GHlZ69Y3bcsvaUV
	VGECRjQEDkjFcXCMeLhGQSDKMyHQwoTZtpic+b5lfTVJrLdXJBC94jjZWBbon0lm
	9yh6l0l5z4TwizKl/Lyg3c04ThPXgDMNj3LKmgl4elJxysN/rAual2OZMqjMMuLD
	e0iJxVx9Oa0z//OYwG98RCcwV2PlmL8UBDEN1Sz+U+JgLETlf7hEsUakrmS6gLN8
	rowJl34KY65u9+6lKM/B+PN0OR2vgcDe7vEP7Osx6Z5EHjO5854XQeSQotJXMVix
	4u0jQQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegbrm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:48:07 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e38b1d393so16953985a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504486; x=1798109286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yysfdIdDiR4FjPnIGnIHKsjvrbSGvvaWvq72uU9KLw0=;
        b=DA8z5s4xLnioDNnINTFr8FWIxS7Ir1jzQRGccOLE8c7xUeELSwC0eP4k0XQrKQ0NTX
         16wEle6j47njJznpujSxd3AG1Uzy8Elxfcsu/YxrzONgN6dKuDaT3UJUnV/gZkSzZr+A
         GhsDOEXJg93G/VIA0fp8vrJIfBGQlaxsFl/Qt9erUl4iXeO0tAmPNKD00OdeUINtBooD
         2P64kbMC0E4aYQ9oo2KmAoNbnpNpdWTBjDgEvQWFaHXkDkoa7/bbo23JqOHrKgzvPkHv
         b5RCZ4fY4LFEHkIMXEswsvi+QJuq+HyPw0JnmMI2AszerfZxYkhOXPFQbcLIgRfvAVFR
         3Rvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504486; x=1798109286;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yysfdIdDiR4FjPnIGnIHKsjvrbSGvvaWvq72uU9KLw0=;
        b=tdPaz8sJM+YOPxfG6HeuYF05dFIGcCU0vWyIc6tz+VwPpY/Z7lT8tix913YOJH0RRJ
         0btxfrr1Buqp/PajnJZhPKyPo1dgzPCWqEB5rzAoWNOQ8GqygmTwGx0vcFglaKxwRvxx
         IQJlDsI0jZTb4Hk6lnkPXyrCIaYdL48s/JdgJt87Hy87BsejvnnPmqFMOfPfb+8/V6au
         6zQ7m6HyEJayk0bPuK/aNttefLBb+oalzCK2x5eKQC+dGM2VhU7JeBOU3geQ2uD15aGa
         2dTb9g3O3p0+eZ+gpVFvZR73i4vj9o+lvuo5uAJND1acsqnTyl2TFv+RZA28Uifp+g7i
         NE6g==
X-Gm-Message-State: AB4q+uFDwXWkNFmIN6TfSIVyQ6fkqcxsk6EudzEar6u7hUbHCY9EMzes
	PxXHSpkGytqtdfAsXS8SKYamdXO3qAwkwWxl8/+tzLhe1hc25YjzSQdYA7lE7sOsGYyzkKZE2O1
	Rehu7rEaAq6Bf1ky3kO9kV9o7Z/LnV5qpk/qQVlbMDhPDFc2zgmyV9HRH6hT0pEbcLJF5
X-Gm-Gg: AZFdTZf7PfAbtmuK92lwAkue4kwGAvePNg/ekQsHKNzy2OPI2CuQ4DCaFGnyuKYK2qu
	AEBIVxIetoBZVcMCgm2oM7v4o4JUnS9ZR0mJlkPEjufF7osbwzCXQRRM6VT9+S6+O8TWlhJotNf
	PwAxinqDTrIpbcIAQ6SMT4xnvk7fLbXvdkDmlpwu+8YnwX585Fs9QZe4ZTuJuUuhFRMLAFt269D
	KMsegcvUxYU8vFZ2nRc7cRdCmNXD2gRJyjjBl0qdASmR5BMJxuG2plx7X1sr49+pKF6C8DjjSMB
	4T+w8gsIZ8+9bculzH6XB08NpfYOfoUEwMS28vhDmNRmYdlV59ULQa68ZLyKJW867AB7APQS7NM
	29SKbxYHv5i2ty/PNpG5LDy6RPu5Y5USfvahIvNbAnq3Y+UOf0sMY81pDhcICs6KncdcgSvRdbL
	zSq3kZdA==
X-Received: by 2002:a05:620a:8fc6:b0:94b:7909:b201 with SMTP id af79cd13be357-94f123e2c95mr182039385a.4.1797504486037;
        Thu, 17 Dec 2026 02:48:06 -0800 (PST)
X-Received: by 2002:a05:620a:8fc6:b0:94b:7909:b201 with SMTP id af79cd13be357-94f123e2c95mr182036685a.4.1797504485617;
        Thu, 17 Dec 2026 02:48:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2637sm1684426e87.26.2026.12.17.02.48.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:48:03 -0800 (PST)
Message-ID: <f79a6113-7765-4c27-8910-032e9b56a3f3@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:48:00 +0100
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
Subject: Re: [PATCH v4 09/10] arm64: dts: qcom: purwa-iot-evk-camera-og0va1b:
 Add DT overlay
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-9-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-9-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX9Lpvt1GjjjBU
 3IZussW1AHNBD6qant8ecL9UmmflvGoThPvdIOXP6ljBSKtjdaBB5ywhQ9wTNbpSZc/0qTpVB5z
 nknAld4g2D5zsk8DbfoSEHEqqUI1EaY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX/GifZfqF6CQs
 Qh7yxBqpAXombWPRacMrNBzh+qLlhJ0zkzulibOt7fQGJewbtehr+Ubd73eYk1jHzRbv0zvaDvf
 tLpjvcvE4ya9WHZy5/fk/l1mHuxSTCn4haBWl7BPDpmb1IFyazjp2aumZKUy5kioRO7IaxQxNNN
 Av5akYNDO6kiKIepv/zLw8M/URmcKETY0vhhFj58tm3rEfcNSiS5YiloUel3zbZ4ekKnV4rccuw
 qqwiMIl6JHgiH4s9DZlI2frKQUShRinSITVyio1G9c1VbTJuXJg4RXYhkwH++ksp2+lfhnjDMFb
 IhZSJcP+d0UrKt8YkVdK9KdljDJGOZDAygZnS2CX2L1inoLgwbaYvmSV1Nn8tTu45e413z6o/26
 lQWgIMDYs+rEbbICKG10DXEavM9wAbIY6layLRz14SXb9i0RmaVlZGZx8dNd4AplKfmfw+RQIiL
 HMD38ND1VArVlFYSgiw==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23bde7 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=oUkHkm2a-HuKAs9eKCgA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: jnSOCsbcgKmoBieHIrUOyTo9-kknKi0r
X-Proofpoint-ORIG-GUID: jnSOCsbcgKmoBieHIrUOyTo9-kknKi0r
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> Enable the OmniVision OG0VA1B monochrome sensor via CCI on the
> Purwa IoT EVK.
> 
> The sensor is connected to CCI0 bus 0 at I2C address 0x60, and
> streams over a single D-PHY data lane on CSIPHY0. MCLK0 (GPIO96)
> provides the 19.2MHz clock and GPIO109 drives the reset line.
> AVDD and DOVDD are supplied from PM8010 L7M and L4M.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

[...]


 
>  &tlmm {
> +	cam_reset0_default: cam-reset0-default-state {
> +		pins = "gpio109";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};

Ditto

Konrad
