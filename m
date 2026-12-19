Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642978;
	b=DMfq8pbI2tmigjdDhexGIZaCivMytJtgdi+4+gakAKxtQyFDsTebZoGgO4VsbCT4osKf
	 yEQ1I7PTprU2mt6soXw4o6QiA/YglcKS1DTP6I67JL1l3h5AbJeW8DfDgeiacup8NvRI9
	 aax+jaxVQDtB1qH4dnywKkgTuNWqhwKRSZoc/7LG4XG6d9+fWFLhcZrfSTkkXj2P+TYVd
	 u8opuqaRoRop9L3ntokd7mpnj8Z6ej0MjVP/4mWTiJd46Sgysr15IPs7DoCD+fVmHVmxG
	 eCs1csia2xDw3q6+dvhNbcjGt0AVpyGDFACzREG9r8raDFgWsknG8d3ZPqHXzoPV3hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642978;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9mISpGUNUY1q+qWpv6HnxCuOr8sjHeA5Oxh/3OsU29c=;
	b=z1x/yHIoZrit5MQQfaRoUVv2kK/zAMuEesEk4iKXyMaBnzgfkj6XQaDMkfAAfbq8f5j+
	 62FHYWksexuEimrX07xg9m3/xCWq9DpHr2M+GG0fkZvwC5Lj+egV8I3RnpCEQir8XZ4qy
	 zrf9Xblds1Jh63981Dok9vs56u8Wxz6lz7f0t1Y6+CPwoE4jO/QJ+AQEoneu52nGGM1U1
	 EpoE25g0RoRnHn71Sz59p8SqzoiMkGCL5oXoRAE9VvnPYcEA7/DWkPxcQZOMi4ToUG0D3
	 pDnoI+QuMWi0cZK33rjf844Pzc3QW1f3XttCtCZ3CMSL7nqF4aKmX2G+IDv1KdWeWPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l73JsMmn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJH3LL1N;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C19606A32D
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C19606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l73JsMmn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJH3LL1N
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRCfN2068372
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:16:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9mISpGUNUY1
	q+qWpv6HnxCuOr8sjHeA5Oxh/3OsU29c=; b=l73JsMmnH0idBuw+MNWTSIMlaw+
	6pFWoG16S3scODYPWUbgZsu8EkW3gA99oI7WEAgF3Eg2rsBt/rJS1F5Hi9W4EcXa
	+3/ANmiaEIuJqeYpiMOPFFwXlLLXh8gHXOAsez6jCcV3hWF0uhBdl2AgGbuHLdp/
	rITI2IU43HNGbuzE2pOu/eJlDAAfGcDcatsfJ8S3WwI+jtbMTqGKZA0YilFv8Vgy
	AbZfuC8x2l2ZKBWC0KkXkLUQgF7N9MEfGe92XS9jF+2uziCmREAmfW9737ujew1m
	Cy8BNooepTFB1lOLmPkHq+69u2sJbfeaUfVnx3c32GsUydAOVWWP7uE9f6g==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r0wsc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:16:17 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b74e885da7so42335837b3.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797642976; x=1798247776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9mISpGUNUY1q+qWpv6HnxCuOr8sjHeA5Oxh/3OsU29c=;
        b=IJH3LL1NBvHnS8LUDUA+jdYDaljrVMw/iEE/Tj00HA8tM+LqVdK076ewomS2EBtt9i
         JaA33MzLLb+qOFder6X2vIyJCyNt7KW2hUh7ESfOwPmayoH4nDeBNzDoWeb12noHFvYV
         iwCmsXc9XkDU8UQ2xTWyxaiXBGTjDrNEHiww32PVWEblq6JHTuSY1ZHNccBsHVIxKVAi
         wrtzmQfVT01iDRVeMzEOk4wWBjutwQkHaAnddzkk1g41m/o7N+yhYoLJEmyqi30axcLM
         XZurJ95OnVcXyK93p29aCUq6eHArzGo7gko0wuONfIiYzBN6c3y4461FSRoIMJ1jzM/q
         ZD1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642976; x=1798247776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9mISpGUNUY1q+qWpv6HnxCuOr8sjHeA5Oxh/3OsU29c=;
        b=OVxmgQyEL51rrm4D9NjrZPpzMcZwjsootJkZAQCOFn58ZTnMUj7Was0U+cCq6G9lhe
         134uWIBQ+Op/SXNxHjZA/BA/cxxPS4X8ZKtE4qhVtTtmngEGYsNVtLSkx99tfMg8AKW1
         abNNe1NEVXEbzgY/vnidnnbm+kVw4faFBaoLtjc0idfa7fiLuoWiouPF524mXP5/ASWe
         oHo4p/QFizstzEZtnASAlQN4T5w2mNq34bv8O7eCpprVZVilWnbcQ5ObyXur8otRjCVo
         f/maicN9nQT/sRGOiiiPe4WsxXcfQynmK1IVSw/iQg2ackapmXoHFzdVVvtGLTmkpTQr
         ZAyw==
X-Forwarded-Encrypted: i=1; AL+hErFaIKYfOnxOztEE5tAee1+F1rgEspdEaTBPVX2AMEFNqgFwWjRDtuFM9+PNkFlnadCaZMCbuttYBpremXGq@vger.kernel.org
X-Gm-Message-State: AB4q+uG7hoQqhMuQFv4bBNDaYdZ9ps7tlgwmN/JEs2dWO5zjMbHlhtLR
	PtTWBkTJTEen7VB68fHH2VAt7RHnQXePsLisljw448PNJku2s3yN8zpld4sY9whGU/y3zrYSzdb
	y82gVqaxTx2WFYdC3fOk7SvPmP2Nirxcewz73OoF3E1HNvh1NIOY92dbsYRuGeNYYRM1/
X-Gm-Gg: AZFdTZfmWKPO9KIle85kWXheBGnZoNOhX56Ver73HPDR6GJvKbTdDJpt5/1TKW3dfXT
	whYuzeqswADyBC21TrOgmg+OpWOzzhOpnZL2Ujz/Fl6TTR24pVaO2sb6JP6JKvXZNKftztYrR6I
	tbnZeM8WgCTnrtFUjuI2xVDrKH0L75nX8TbjjE8E8xiR1Oo1vyqMHmURjQJkYL4J2Oyecbuv/bm
	HkL/46GxQOR6gtkRb9fVmvdLYTdxpsJOqpJ9JMrvZDF6z1GOGd4FwMtE1o/HqWeI5T383PuNlKZ
	PyddDsgdLF25+J9jvLgm7Qd8NDE2CIr5MR7Nnn0oXmKA+i/vPAEMrDvp5Bq2yi5eRGjNyxS/sOf
	3TRwxhH9VCfid6ZUpxeam+RgPlXJEmn0JUZnEGo6cJO0QZxCmMqvX6xInKiHzqwmdhDVLb8KRKV
	8rDUZ2uAQGU6fTyZFBTynEWNkXx1zNAVw8IAKDPrvpN1bo
X-Received: by 2002:a05:690c:680c:b0:8b4:dca4:56e7 with SMTP id 00721157ae682-8b8e4e3a5c7mr639167b3.45.1797642976213;
        Fri, 18 Dec 2026 17:16:16 -0800 (PST)
X-Received: by 2002:a05:690c:680c:b0:8b4:dca4:56e7 with SMTP id 00721157ae682-8b8e4e3a5c7mr639057b3.45.1797642975675;
        Fri, 18 Dec 2026 17:16:15 -0800 (PST)
Received: from x2e.lan (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5cafasm2581447b3.13.2026.12.18.17.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:16:14 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem for Hawi MTP
Date: Fri, 18 Dec 2026 20:16:11 -0500
Message-ID: <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com> <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNCBTYWx0ZWRfX1E3PN+V+yyaK
 LyDTapr4yU39a45+k8aP+rGKgyUrQF2df0l7HJQoVucAC2Nh4REcop3DCUms5jYuLn2JpdL023n
 qW4ls7gP0UQsLpmdfNps8hjLCFfp3fU=
X-Proofpoint-GUID: 0Vtdmz6ZVgLGI4aPt3OJGDzOXCPglntZ
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b25dae1 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=PvqVm28KONnbIEspb78A:9 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNCBTYWx0ZWRfX9s1B9cTddVeW
 GwT+nIs8RB0Iar/wzqw3EfKUtGmnoQGQv2B3wmay0OWe1vqL2YPc/W0aLFneMc8xoFRiDfkBeBR
 Z4/y6HUnxINgP/7q4aAJ5dwqp5CA7G2WDXCqjniuwaHEdTiWV+54qfrjguewWFBD14KeMF8t72p
 GI0/0ktBsGsykAMAVTGBU6wb/P4nZLDHr6QtxRJ3AjRbWv1Am0FLOhbjbvSjAYd/0vndl0p1EX8
 5xWihgFvPNP2UcbwuHzAgUhnTpASDT9rVQ9CUx+ZE5vyOemAQQC02x94l+FfG0At5I0MIZ/1T/j
 ePq9YjUAg10jcLxA5Tj/2IU0aCFbDYdCNjjcXvIEarwb8OWXdWVtFt/cTkknDpwFz77KEKevQOH
 USPqS+sBJr9tAicY/Y9SKckz1/QT59LDaQ3l2LF8jm2mCWvh3JK1TUewqcS622ggQkY47sF/o6R
 W1W8zgNIfDfW++c/R4g==
X-Proofpoint-ORIG-GUID: 0Vtdmz6ZVgLGI4aPt3OJGDzOXCPglntZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190004

On Tue, Dec 15, 2026, Nihal Kumar Gupta wrote:
> Enable the camera subsystem on the Hawi MTP along with the S5KJN5 sensor
> connected to CSIPHY2 through I2C0 CCI1. Add the camera master clock and

The S5KJN5 on the Hawi MTP is not on CCI, so it fails to probe here.
It sits on QUP i2c9 (gpio4/gpio5).

> +&cci0_i2c1 {
> +	camera@10 {

This wants to move under &i2c9. At 1 MHz the bus also needs the TLMM
strong pull-up, "bias-pull-up = <2200>" on the i2c9 data pins, which
pinctrl-hawi does not describe yet:

https://lore.kernel.org/r/20261219011332.67049-1-tyler.baker@oss.qualcomm.com

With both, the sensor probes and streams RAW10 4096x3072 on
next-20261218.

> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;

Outside streaming, runtime resume of the sensor fails with MCLK2
stuck off. The MCLK branches need TITAN_TOP powered, but the
cambistmclkcc node only votes for MMCX and MX. Should it also take
the camcc TITAN_TOP GDSC as a power domain?
