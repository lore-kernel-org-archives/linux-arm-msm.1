Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326778;
	b=SAGmeVXZ2UncmZb1EQK/kOVcR5YsWxamNW75cmu2kFybRcawRkIz/Y00hlnVmjjOJwme
	 f5pjirgkEn6XVzNelEyjQ8WJqU0wfXAAjlB12ENEdMGHAgCuZ9uZncfyXxYDFKzAix+IC
	 084DsjlW+WWgvfpxnM7gvaTbD6/7wJbBDQXD1xduuKYWi0R6BJIEj5DEa/APMLdBzH6LV
	 3QnjlAnrlpRB/FwgsmQW9x+uVK2zTtcpG2cSD7NP6IAIlkQ4KE4PWbQXNrzBbvuzwIm0R
	 IDp8IXKCd/jq93mebIOv1+WnaPCrz11ITkY8h0yGYLEA1jjaDVpt8CSioLE/ItbYUXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326778;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=;
	b=Cjq2HPoyMzvLpOjiJOF1IcfbhlPNcbQlzpGoSNnmDo844mo6itwh5y1+Me1pFob25uyd
	 q2G1VrGOLXY+yjTNa6W2EOUy6P16ZcxlLu1zKjenGK75ST+BO6gvY/zxmTlicCbC+Gr7h
	 7zIaloXAVYjYgiuxn0BDqfQOgfH7g0VTxf5gvqFe4RIiylOpoK3JPIn1FPrEEzb4Pu0eE
	 YJu12TwjahPTC8cloGXSLi81/tLNE40NND2z3VruO96mQ1WBefkowzPb5x1/I9TVpDdLm
	 WvWSuNY2WqXzWpH2ZRQoRAneal5ANeEC5blxG/mEOouNoUWziXorphpMVBpVfiNOWXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E2n9lkm7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VykhzHnt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD76E606A6A1
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD76E606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E2n9lkm7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VykhzHnt
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9CQIl726341
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:26:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=; b=E2n9lkm7+MYLS4nD
	q4y9z3N7nUkrl1m5S5pjwglzVBUjL4jMrzO3Tli0vN7N8Z9GiQkmqVorqQnvBbqI
	MhDkEsEAme4KoV5v9+j38Q/Lq9zOiZpP9wjFcNIFK0eX1O5WBguJ+7YvjX5jFCVP
	BurYwvXsLX/ZCi46lGiRnlmwhwB0lcM1iZ1SLk/r6q/bcAt6YkgTPbWthWDI5ewd
	AaQD3ejg2s9BslmpeFJJ2lbMuGu/JaKOXc1O6YNx/WfV5NKTDkpxX6mHCZT//+5z
	GpOVwDzrLMOagw9EPURdtP/pLkfz2ymwhGOtVSQ0VoYG4wYoFRkHNsQ0kvS28kKS
	FkIkRA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhsvea-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:26:16 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53657d237ddso1286311cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326776; x=1797931576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=;
        b=VykhzHntdCzgBeQUDFkj5zWh/86Yj+aCQn+L0OJdPHJiYdFIo5A+akl3q13zVeBEda
         l1XQ8GA0tn3A1LKy5J9x1G0kNcPTiw8yYV07TPBcTXUyf5s01exi777tbJ57Q8QrEdhp
         FGYGS7iMvQiDN6AFigdTsQXg0u7jd+jsySK0uFETtT0XQ8kV4459+gMwTMueTqU3V7VT
         puwOeZMsL8eB6j457oMMGqnwR2LKPLSCy4fHUUXBLCM5/pxEwHJQcRmKCA9zWsfU2Xva
         eXJIfIaFls7fy4/qNgCWpf0pPwgsMy+joHeldXxay2U2+KvYiz51ztATVdi02heeH1fq
         C/Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326776; x=1797931576;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=;
        b=usqjrvNi/K1DFXYel+LO8NYbEEn2Hg2RHsuOmSoIDp5M8N76t/gnspLulu9AApUAF+
         fWhECFuKz6Az1VXoRf82wQsgKiIjauByqllmqrpKshJMlrcERG90fbZt2f17s2UTw06p
         QMCl+n9k5VLYiE0sPDDRsdtQQt7mBvXrawjSgRmdKtRE3ApObKBcRr5ARH+vO/lmObUz
         HmsZbfYc6rXsmoiY3AWTIv0jHToTJxR1uLV5c+nZ7UcPCQLBbqq6N7zx/B23TkHrKiyv
         G2mdZA4wFqUxhy/cgr3a4wWv/444QTMN7mZkNmj2XPbnCKjA7qo4270POQ5CrWpUEqZf
         fpPA==
X-Forwarded-Encrypted: i=1; AL+hErHB7o3ZAAiQGwQ1H3/97+ZmwFTcqCZZYMz4o3kDKBgRHqjZFOtMUV2VS1qec/FA9BHlmH3NYPagp/bOpt5C@vger.kernel.org
X-Gm-Message-State: APuU4Z9i07WEy1yFg6LMMFdGmU5pPF4oLV/y3/5s8+eL9c01m4Og9Hkf
	m3qcPvmvlmYRzFOQ1BNsolltffElGUaEp7bvcTXVQe4hZTS+8DdSwrkqIWdJcjxl1mS3Sjts/DR
	hmNp8PHJcOt4dsBscUTrAbUJfGqqvMw6GOEySOkijUdOvERDbnVOZ42AvqUKekVpE2svZ
X-Gm-Gg: AZFdTZce3M/w3wnvQ0LJ4H+yVYxIawktOYd5oHkXshUUBXniqphRn+MgUHTKOLdRq/y
	MKBAvsOwiRg+p24zt7yAPB/+KKuNx+CMBooXypy2Pm9QeISGLxMRLa7YSiwFhAIOk7r2uLJEXGb
	ixCdJJPGvxBfwGo7Ygst5Myi4APmp2J0huD+ovM2YVY5QEKntM9NaRCddhvSnQ6/lYx+vVzai/l
	EhrR2McJkQu69NZhH1p5d7D+lbA+XeexmjbRv+7bZQ3o8y9ois4zFkZNj9aBJZeGZ6ItuV3swiJ
	HYNfYr7WX461++ZoQtPM4ypOBEyb3AddfYKmIRQt0AK4twVVFxbcrKEUPbb3yPGFYIMS7CAGgvp
	NDOtA11CWXjYW2Zbw5Kfho1Zm2iQXPj9gNL8mr4cFdDBLLPJUuHXbEyZJo5XiGLfdLN3tCwg=
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr31895381cf.4.1797326775609;
        Tue, 15 Dec 2026 01:26:15 -0800 (PST)
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr31895041cf.4.1797326775083;
        Tue, 15 Dec 2026 01:26:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed40sm36128166b.38.2026.12.15.01.26.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:26:14 -0800 (PST)
Message-ID: <8a1293b2-5088-4390-ad2c-7f62f6173f42@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:26:12 +0100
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
Subject: Re: [PATCH 08/10] arm64: dts: qcom: sdm845-lg-judyln: Enable fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-8-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-8-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX2J/vyCGRhkty
 3ejaUvPxEdvzSW3m74BZjKTpOhY1Peh6KocD95Y1InZrDfLaoWhtjDQt23ZPCwlFYDdB6J5Mtoz
 K4vsOvp9D7XelZvpPj5KQjdIi2cCZr8crWaWrKLq2DzzLzZXw/svJ2xI8LuRTX4S2iGwQKN8Er0
 X2WesbBKwAVZOinKN/B9iqHAvLWJ4ONmlgUEXSTRuguEfwN1cp6kqFHNXyWEcTSU199chdaHsqv
 9cxx5EUE5/1xs0tFbVnpKw4VQ/AXMKVcisnZYI0H61ESnZB/DBu6jeFhl8SJs38sIo399t7XHFt
 Q1rcslRLQOr+YMavyqrO8kXY1qgo/8BioIs9TMqLZZ/fAnON3/celpLdjXGpykQA/Ey8J1Rjtae
 0Opn+cw40Jprs96VEbGP/JlmRZ/59umvM7u04dOAERcDz7bXYer5vRzliidgXYZW2YMWyaUCrau
 fcXAy62eTFByShdX74g==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2107b8 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=H5PGPPoHJ4rsCDFBmSgA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: J7oXlM6PDmnuxX7dLhC5O0BP2WqF2yf9
X-Proofpoint-GUID: J7oXlM6PDmnuxX7dLhC5O0BP2WqF2yf9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX4sTQjjT62isQ
 EXLUWVWHPBghQRLXexzAzXIMF+spNxIyU5VcnXxqdTvCCfNcN1LUhICQ/ZWZZqYr4t7fjY8KDR2
 oX0wJCnl7NcSktGU/WuToPMCPXR3hOE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on LG G7 ThinQ (judyln) and configure
> single-charger BATFET current sensing matching the board hardware.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
