Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119704;
	b=jtLw1wJEiVBfDMse2CubRu6514/q9pdxeg2yCegvXczVsbZhFoICEFQ8mP7Xs/ZQqsp1
	 LnBA5HwHCdlYHeHuWTDZqur68AAZ68EV/oTrHyeDOABRt3onq1tQS8OF2ybBreEOh0B8c
	 xexRDq0ub1exRxgeaRKI+WmPzCs9NCCdScgVZ4z2UKbBdvU7IA3xHBC6uuPGbiMbME+gJ
	 jPwKYUaybXw1ycEv81ApaRORW3iOEO08mvcvNxLfzLaTD3YNt/DrYetewoxqJrMhHnYXY
	 mpvlovIF1pKF6u7PYsThQhCKPAxqNjlqOOlzeO/NnvBw2R6guY8UElR3sLk9Nt/Aqaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=;
	b=Vctn9rQ8SSYEzVzdbjaboipQjB7PL44+f/X/7hItRg+8S4zHytjKKo9KyYcgh9wYH4es
	 kdggu0yjnED2Z+hkmtvfjBfw3IYHMBAZSHlWky3OGPWzWdYqvFXhD24XMri7wGLQZSZ5j
	 x+b63SkBfJ1u1HIJPdlAYK6Hc4CLlN7hrRRq0K7cLS9HtfIcKb7WgAg6Hwm8oCkC9Kqa4
	 n5gWSuJIp5QzHtT1nPni36iPWbN+tKJXaCuI3uK1dkYukHCU5y58wsjWdXJTGZy6ATfFR
	 J5jdZKgy+ktth5Hz/HxyQardAHHxzAXmC+HM7s+cjy0lnE2L87bdhGYOFV0ieAn4Znw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BVzVCguv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZfIyG2yV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C46606A32C
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 10:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C46606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BVzVCguv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZfIyG2yV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18aOT5851730
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 10:08:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=; b=BVzVCguvFCURx19O
	yKDysWg4mF+/Ta54/doQHLNjbGcAm+qKLXAADFVYKisKciEalOfGfBPn5UMJr8Xp
	+02LC3xl9jDrQxwqVxdyOVEq+tyfWEjqTmcFuXNJh2GgvqhSjBpvCseMxLssWR9a
	X+GgkXwdFG9J+W9DtuOhJtZfJ1tbpcP0f0p/mE5k2bZMZiXcraF5oSlvXrw/fOph
	47lm6SPDAfbo47DALsF4KF7tjrufWZlNEslym8J1l3RZ8sdPNuFjuGVuLDiVa4iB
	OCQFThf0uOCApAnTyUvXmjYJW+ngWrG682WzcAER3cMtaK/14K2JR7/sB1Br0yx+
	G3NJCQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg8d2k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 10:08:22 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d659d9d106so452379137.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 02:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119700; x=1796724500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=;
        b=ZfIyG2yVPDl4UkJuSqhhV3j/wsMSC4x/xnyxGIGCY6LjvKq+n1/+xifj5h+2jqBGwB
         Gt+xKivGd1Bgr3bcn3BWk3Hv3H+X/mAKnLS6EIRnjzTbvBVJk5nJJ46J+26FvMsqzvIK
         d/elwDNH5vgQgj9uciTx9NTVbrTz3apehmBJyvdYnDHnTJ/8Xs05ZHBUkUYDAO8q6N1V
         40b1t/rEvEV8gTgTShZJUC37M8UJGtM8G+CWG4RqmNwLHs4qOCtmqSLYPRiJlTDz/ndK
         n7Cix16czYFdwJEbNfCWBMbYsVQ9kt2X3jzOwsbU5ehVyRHdlZZTp/FmSuw2NywpPG9I
         Fbbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119700; x=1796724500;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=;
        b=m2AgbJuUeXt1PYUSbYKYcQDzTYQ+o2QIuaNzCFuF37MiDwWvEBpJK5oMjtMeKLy+gu
         gFn8Pq5MaJ1fRtzGsISSeFPkfbGRKKZ7z55MJeuzNmB27M5o92yiysgmVQDeC25guVm8
         glQwxtAKhHNjWEHZdccrUAwNsh0eZ7jS6b5jVCR4l4ABmuRzxZX+hzfmtelvRhQtD1i7
         SvusmXW5+I3nUMzqhGgPzDUAI95fUqyfUohLb6BPT4fokZWT5hqN0MSCS+DQyb2brsyZ
         kGbEME3yx4sYuoyTLHAZP8Xvyrs2CLKrrtttnREfQ8g+bOeb89Uw18GnD+qVGLl77jaN
         shHg==
X-Forwarded-Encrypted: i=1; AL+hErE9ayLh6QtOGJ4I6XmZpaHKMDzppCAnwn1QjnaX9fBYfR0Bnjz3s1GYP6ZKurZ80DaRYoC612PRmCafwC2n@vger.kernel.org
X-Gm-Message-State: APuU4Z9gIM9qJh0fjh6J2IMZgWJYt3gcFA5CLqE/Py8VhHPYuxC5KzKs
	LOQ0O2y/4E0GJhPmKbKkkZwuzQQCUg8gzT/XoWPqoZqLqBpu5nhTwy/1UQzHq3Y+oyzsAyLSAcN
	ZjuLrNiqTiaRRZGL1oZ9CSGpHYp7A3LAI+OYzUsuslLZsl/NsaQPSYwdipE0iqUmWBd4g
X-Gm-Gg: AZFdTZfiM15f4xuNwSn6zNXS3IKRxZdXyt9Q9zyaGrO+LmvAoZjiYCKiYbHUhOpkuG3
	olXXRfZ+X3AtIr4ltTqCewqc7dR0JVJiR+X/oa9NA530HBP5ncHBU5CZk8jXSGoqGostvjnpsG6
	AHpoeqjbYUoZs8BjfHvaUlyPC87VC591R5Iqvfh1Wal4wvZFQ8w9gOnhQOv3NcBGjbuf9lLjg2F
	Kx/MJlOu+PywMZgmkqkClil4RbxI2enP3v1SjQqDEl8LH+lAAgklYOfQePCjr4UqEl7Q44dKpOc
	na37OdfOFrrki0wSeHqYy95mKpP5vawNDVJUXpXuukse0Mv5yDgvxOY5W+lMcMYurNlAshzM7dD
	CWDmdTWYn5OfMqkc5GR0fPCsoY5aYoxy7bkKTVuuuWKFrZURKe9t/v89/2Ug+At09fwwC+A==
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr28049084e0c.1.1796119699944;
        Tue, 01 Dec 2026 02:08:19 -0800 (PST)
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr28049063e0c.1.1796119699484;
        Tue, 01 Dec 2026 02:08:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc42bbsm1218929066b.61.2026.12.01.02.08.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:08:18 -0800 (PST)
Message-ID: <9cec8dc0-72eb-42c8-8d03-6231b44f2883@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:08:15 +0100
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
Subject: Re: [PATCH v3 5/5] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 battery temperature node
To: Luca Weiss <luca.weiss@fairphone.com>,
        Jonathan Cameron
 <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Laxman Dewangan <ldewangan@nvidia.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Hans de Goede <hansg@kernel.org>, Jens Reidel <adrian@mainlining.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Val Packett <val@packett.cool>,
        Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-iio@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261113-bat-temp-adc-v3-0-743979a8fd90@fairphone.com>
 <20261113-bat-temp-adc-v3-5-743979a8fd90@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-bat-temp-adc-v3-5-743979a8fd90@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: QZ_O_FKtIhpyxWiNtsuuZN5k2hqFZvVF
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0e9c96 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=lHOzC1Qmorwl0DmwTLYA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX3sli3E5jUaPn
 noMV4F5lUPym5dF9Ne6tOL/GsjCWrefMsfBOdC3X6ZJtJ3dUEf8McTvYIKEHgrRNk0YYzgmcbai
 SdCbCQM6U/aEMQvlQTuajZ6cfJr10fsG+4ya63ebuRC6ahKf0ulSBCnMwEs5AnaSuzha4RWTYmE
 nkwBcREz/w72fiu542ICR/YZRGh5KtfyKPJQQwJOkOUXhSsbQ49aavsUR5odDXrRyCQQzV/D1kb
 km17CeqQgd/1bEU0NuvcsnrEXBWiFcuGuKNgcBhuxH1acvd+9u0d4eYi/EvZBjaWaeNVV4wp1Qf
 ITeUXYcDbFWqhBDkDPx7qstRcolpGQ+/KQEVBSyJRe0jb4LfT2RuO6Ozn95TxxNAk8BVOmyuOay
 ogXCg4oWolW7hTxEJxv7dHgN/xWKYAOo63kcQ6hNDsin/JRJun6SnLtLOltO8r7HEToGgGOuuK8
 MkQmgdLK1CyUHTYsnpg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX7CAp2DLaXgO/
 o8BJla+LQLEqA4ieMc08sgI4ck/NG5dQK6e48qQ5vWfQ8EX6qnU6uYhmgN4R43q4wwGCz7RLpuJ
 xucEMx5g1t11fd3HNTFEh4S/yh5TXy0=
X-Proofpoint-GUID: QZ_O_FKtIhpyxWiNtsuuZN5k2hqFZvVF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010040

On 11/13/26 4:56 PM, Luca Weiss wrote:
> Add a generic-adc-thermal node to convert the voltage read by the
> battery temperature ADC into degree Celsius using the provided lookup
> table.
> 
> This will later be used as input for the fuel gauge node (QGauge on the
> PM7250B).
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
