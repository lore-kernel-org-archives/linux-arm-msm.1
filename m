Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133254;
	b=YdtbVr0FAzI9zd2c5v76CIESEd+52d0AeDBcsBgzwbvg9vz8QDi1DbY78Xc5NSK7SeDP
	 Pszux60Osh+lpI/ltJ90LyXNAmYNMgqYMoH12qFkOnpV5B/Ee9TUDrnM3+vroZ7PNKt7V
	 OA5J1690iITIrT1mj75I96WXPDNmADzTYRBJhUN5gf4HyaIGuE/yWxM/slaMO1sh0sQsL
	 RJ+li7zEO1TnN0NAeXu75XCbKtKcQes1kOazIRw/mgucxn8KbcAMxzCNdkC9mkVkYRac2
	 JURpeZtDHp4qVW+j233t1SyhLZ+qkmCLhz/UCk8tt5Wi3x2j19zJBQfxy+Ga/hx8mig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133254;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=;
	b=iYyWR0TWGC4eFlxdiaDJvkEJBS/Z+Ip++Qqtf+Mr7UPnSyAaqWAqTfBgH6e4ITktdbhZ
	 818jtYmZmPuxcjcBeKlLs48hLM7GhnNt/G5qDHz8wL17Fs8G8A4T+uqkxYbRwqE/Zqnnk
	 0XBQBpOyr9++v6Tio++35VSnzRnGbOVgOaRgHuPkOJEfP3ptUoefrIw9vikhzH3CKYYSi
	 gliQMwkRflFYTvY97/mDzFb34kjAJsHCAQlrLqi9/BFB+6Z6XIqQIh8a11Jup6QEr4QpV
	 4hkMJtuE0IJCebKQV9wnx+gRZyaAMi7+Dik5ukfZWEtY6IrfTxiNo8ZLAMq6gORrJbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o71rAHSc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cY7LzScs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA2B606A325
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FA2B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o71rAHSc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cY7LzScs
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1VN62471002
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 13:54:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=; b=o71rAHSckF2WRuki
	WgH/o+c8a1JavC9TQPzeW/DkGMt3t9LW6uo1iekUrK9C4XwNKz8LMk3sFG3uRhmu
	0r1kCdf7Y3uCuUXqbRLIXvEJ5fDdg6fwKVv9JG27tTV2EoFYE3IxfM83C1HMZNmH
	frn9DViAM4IZKokELcVET0Vuf68fXw1ZtjThyovUZlaAl4CEfTL7j6xqwUKfAjcz
	8yC30k8mDom9KdwjnEMNM5BrvGn+bjmuzD25MahcNvFTwxN9Yrpx60o2JtrZOrO+
	QZCAPL759gCZu4k+bQHy2K36qRrXkMQucBQs2aA3eqEp+0pqAx8aQmp6TkkIBeDr
	AMWBTQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke331ny-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 13:54:12 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93edac5877bso160963585a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796133252; x=1796738052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=;
        b=cY7LzScsIDpNtNXF9B2f8TH7DZ3dFwOHC1V1lqM8E6u0O4ix6TkNjpgz8UnORYuHqz
         LjtB+KBtwc4dcwmNA4khKVF5B9WluAFfnnhU6Z/oOaw6zoCrZXTTtWyVBP7GkhD7xjG9
         CNz8sWZbFqNPCg6l5U/wUZ6XKMqzBLmkOgw2qWsYMkSN1Zy6juRGeial+9VSB45B/27j
         JvWU/d42iktg5cKJ9JfkWR5IsDPClAZYiFuftjsJHcmDCurNIiPTMTQtv7D3yzmwx0S8
         rTWo/Nh8Y3jBT6NJVqKCDuYyntJoYMVng0wPZl2wCN93Zj4MI6eiEFms/Gu4oZvS/6as
         6Qdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133252; x=1796738052;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=;
        b=SjxLMgs2LvMKTXWTdrr4C83ukFo4t8sAU3y5UPZDn8b0LhbtPT6gDRZKhXgWpTlCHk
         kj63I4G358fmI0OVo4s9cM0xA3OS/8ZHbmLh5WayPmGoaBHkHjB9LLmckZBAO5CUPT/A
         6Sr0rN5lb6U6XviHnylZRB8U7w7NVSBXRVE0b68PTRgrCy2l1wz1v6mXx55wDW4D9g7v
         Q1A820wVXk7DoYK9aleMhr/p5El6jRHgLmCVykdYUp0uRMdxKFjVr5Uk8QbXF6HzR2s5
         gJrzEA2SaXJleM0BLAWfSLW2I7i+KIfTKIyXVKkvpvFM3Unr6UFLGkOkoLMy1CVcYGKD
         5itg==
X-Gm-Message-State: APuU4Z/yp/ds/ihHPp/mUbtCTICwI8JuztSRCgCgVLe4yDwEEjjTvFCo
	Em/3AbEXMexF87oqm9ikYTQC8K2RLvcJiyuyloYpo7LhuRt+sFBX95gKkqKKJrb1RcYhYg9aHIu
	4FY9bVhuzrS3ldYPKBvcfb27NbTX3BwJfqFRYXOMEI850RWO++zJSRgJL7nN/uDHzrNxX
X-Gm-Gg: AZFdTZds6sRwxFrMfdhQxUAvTFgbq9fTmkk50sflAV0mkkkv2Cdqo+YkHBGLEt8YYbe
	WoMJNCd5WR3TcPxWfGI9LEySgYcCp0hDeifgsXmAxAC4vjyDDfnegmgyA1ee4rxFNvshUhoYZ0L
	72NkfSviR0LqkmKNYF7EaC+TguGVOLmV5WDlcKezXZ18Mw95LeeroEMHgZDB4W9b1tOTT7Yr6+k
	efj7AkQiluDO1Re3NMY+iPcBZ7MIyJm7B1nI/EazFCNj8SB8G3M//jwGPTZvwZBGjznNyJwyu2n
	f0GpUTelHwvw453Pudk4ccmWAd/nW1dntI+ZNgZTPi0zrnRCiWFEnKe87304OFfjMsaplkyoboi
	CwTCdSIUyK1Y/PyC5M2zAO5iCqOKhcBSzPN4XVW7Yvqjuw5YnmeTVgpHUh/0N/VCIMwqqLg==
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr6451536485a.0.1796133252230;
        Tue, 01 Dec 2026 05:54:12 -0800 (PST)
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr6451529385a.0.1796133251674;
        Tue, 01 Dec 2026 05:54:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8dc60sm1246436366b.34.2026.12.01.05.54.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:54:10 -0800 (PST)
Message-ID: <20d3cba5-74b2-44d1-8465-eacac6096394@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:54:07 +0100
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
Subject: Re: [PATCH v17 0/8] Add initial support for Qualcomm SM7250 SoC
To: Sreeshankar K <sreeshankar0910@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Petr Vorel <pvorel@suse.cz>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 1UEiy-ZngapZCeNIX8gytdixUY9az09e
X-Proofpoint-GUID: 1UEiy-ZngapZCeNIX8gytdixUY9az09e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX7cozCLbgUWNq
 d7F5YsxDjsfFS9KTQ1uxJJ7F8YTXJVkeNyV3EC8/or+wm7+E5nC6Z1afHE15yul87yGMxZnUpTi
 xX/rcifg/mSQu/7sYtLI/6G5PHfxJ1s2oItUuyQjyvwQyjp25FgV5G6Uj+ktjpKMMADTh3ulkLY
 K1+BMAPE1WNak1d7errjA5Naf1E1lJX44a+oBsY6FakR3jtsgxqOqKfVKgiC6DxgDyVf6CKNqE9
 0XGrnmirhZZHKO2YU7VtOEM/x/KbtF/l06LHkFtvt73qDRz3fMZTV92H4V2TbKyEFi0+8c6UEzL
 F38ZM3miGFMni4L5U7cXjELrsksWyDSvk9qGpUbkw4chf8V71yTjKMYryWtz9JxkpC7Xy2/DDYK
 YsH3Dhy98lhvSal8v1kuUxcMpq4kYYlyKx7HiEvbvVYEJgY0KU3nTfDydgdavK2oJxX1d+XPI3h
 oIQ/2COc0PIA0ROO2lg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfXyHagAPw+2jFn
 hyKEzZ4wlVvzViQVEhKawW0eYda91tsV6vg3KmiuEyegvvs+ntmaolWaKt+zKG61us+RVIM7bPT
 4cyB8OqeNrXuwrSDu+ybB4aQnP7/NA0=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0ed184 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=Qef4VJCfpaz8FoOcX3kA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010055

On 12/1/26 2:51 PM, Sreeshankar K wrote:
> This patchset introduces foundational upstream support for the Qualcomm SM7250
> SoC (internally codenamed Lito).
> 
> SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featuring an
> octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cortex-A76,
> and 6x Silver Cortex-A55) and Adreno 620 GPU.
> 
> This patchset is organized as follows:
>> Document relevant device tree bindings (SoC ID, Kryo 475 CPUs, SCM, PDC,
> RPMh clocks/power domains, GCC and cpufreq hardware).
>> Add driver support for SM7250 in socinfo, rpmh-clk, rpmhpd, and GCC.
>> Add the base SoC DTSI (sm7250.dtsi) defining the cpus, PSCI,
> interrupt controllers, clock providers, power domains, and reserved memory.

Please slow down with the new revisions

Konrad
