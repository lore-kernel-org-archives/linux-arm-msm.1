Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515980;
	b=V5vxX3VYtp3vk+Cb3Fe37JaYXnLegSZ+UqGRbCgIkECgHK/jYKajaF2pmX6DoC79GchU
	 qY3oyO7R6Fc1WzZjAYbswVB+hSMjaSo4jNiBcfQkiVV/7MSNHdQyj/SUTaQKgsAMC08Rc
	 /IrKIraxmSR8VI/TOY9Mb0lQvWK6yiaVN+0st/gKOPgvi5qs82WjSS1Bfa9ULhIep45vC
	 U1LvH9orTaQclp9VUBvxONKmEGbcgMmtw/JMNK4yKCdbfFYT+POZDNVdtlpM71mCiYAgu
	 1crYCmNcKW7YGyrtks4xCAZaGEg4xozm2xam5ZEdgMWBrydaebDgvRw3bHtJ/+kG87g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NmbuR/B8JdiK2tjrog3s1YmSO+uY7K4gElhWOypib0I=;
	b=eCEJ3p6PsvMBCJcBl4bL9x90fNprU2fjmGxy8+x20og9bW+IweyvOfuqRFvW+r9fYW1Q
	 Wi4dADaB+ozOIIchERJ6A0ngVKQn7DepBV+jqVfLFCZjtyUYefBUht+Ij+Av40hHryw3/
	 FF6i33vVSluPtsbfrGQPQx6L5ACNBBOY5ygV1J+71G9L451hd4PKkgtfIXvhZ2y3JPQtX
	 Fo970YY3Eb/Do8iyxZkX+guxwIQqsZQsBzveOkUfAeVuelMV3v7CIPOEmu/NMaw9m+JFd
	 Ot96keTlbOuc+mZ7lnRxAo7w8iCz996rGS0gRBND7hy1psqkgV5FAF2cxVMuhZ5nlrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DHYYVoB7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eKOlPTAJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B26606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7B26606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DHYYVoB7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eKOlPTAJ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQg6x454177
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:59:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NmbuR/B8JdiK2tjrog3s1YmSO+uY7K4gElhWOypib0I=; b=DHYYVoB7y3kwyVse
	414FVZ5PvG/BC04Zp+rXVKf0lJcQ8bdWrwXrNvxaXhnvVhPMdu/FndUDTDrPsTOU
	BXPqXebpE8s+JLViXsdnzCPRtiTSCF5gKyr6tz/qD9Y6LtcyrqNMpIlvpELMz6kl
	mTyyGf4AyWd5lHtCSd/QGtFEjKRGBXAv6JjJaVKyHhCkaYlnjqiLCtbRNk4hQTaQ
	4kkseg87/TlcHZcw2SakYSjuUQs7fykpkvKUoh/5gFuNAiJGUA4eaXAN0HMR22Zj
	jcEIyiFjB1gdArojfmRYiv8y2N6Qko/jZXmijfKgPrnwM7ijEI6beMtZ/urlcKsB
	dQ7j/w==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2sfg1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:59:38 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so50080e0c.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515978; x=1798120778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NmbuR/B8JdiK2tjrog3s1YmSO+uY7K4gElhWOypib0I=;
        b=eKOlPTAJ7c+VO+wEE+K7mvIFz/oYpg3zLlru/7lehuqlGXycmrlJQlycPg3czN7TjA
         tZC7EQUx3vzNxHzCZy0VyDr8r9m41d9z3PM8HI+eu7Td7BGKWAlb9nVxxciUwrP0JLSx
         dUtt+0aiC6kNf4S9IVvXOzvRj59nF73qRK4+72OrfLehN4R04r6c3G8iE1+uq+HJ/vPc
         b+fBewaDtf4xIX2AKJVVy/eiV6gl2wdZ4ZGkQbWhlWg/YUUkN74SemQi0qxWthu5T5/x
         rj7pvbdj0QR6TQOacA77bnLM9TALilJzoeYqaafEtFCppmxu2C2YuNzFQetadwFlY0X6
         m8Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515978; x=1798120778;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NmbuR/B8JdiK2tjrog3s1YmSO+uY7K4gElhWOypib0I=;
        b=tfNTE1EBdI3yO70i4REWzWOqE6+NV5mt50gd/zmVuUkFqKNq2nORcsKaZ+d67WUjsm
         ZCekzI6sLEn6I9TGadCUCnmRNp+7qhP8HOHtFpmQWM6Z9wsa9UuwXHwjtk2eJlZTwaua
         HgH0np/yKKUh7xX/ImpB1R5tDKsZYwp9neUjnbZAitNhH7O6vPnj2LjvDTZ5nvhKWxI6
         2f/6CAZARiCLmyL9vaBtgCnxyHSn2cqcQHtkBSq7jYukpnFz2PT28U7XGyJtvgHSHO9H
         lD9So8p1q6gfRQZt6eQUR1R2tp9Zn6C0ELFvwbHPTS2JtQkOQsfC23Ccti/6SxHwo65e
         3Ngg==
X-Gm-Message-State: AB4q+uFBmuNsndkg3vMS24FF7Mhz/DNWddzgUCYgjDqFj+1D6J/3VYOz
	0y9PWlpQY2BGTMQGIzwoaXvGmhj6f8HgPUfTX/hQpQZVUsJzH8/iWz68c0Kw+UJ0bIP+pv9zl0M
	Jhs/u/weBK3JQTE0nxWMNK3XuUsLYUKdRSIET7mUwiY8PipUjEGlKPKblrqO37o9CPyJr
X-Gm-Gg: AZFdTZc4PkHRlf/bQMmiwXyPUdCS+MWY8YhG6P8XkdaUvrG93ImWxDMOubf7fplibLH
	o60LUK9WD6cLnUWV9P05HdjOqfEiHs9olycFrv/erMVw9Obz5UH4w3D7bLbHIaGsfYzQfLYvMs2
	WleM89HwZ2Hvo7/DV1ypSOUnHsHELmoWVpryVX6VNmLkBgGtnTQgZ1rsWMd9fjKlCoALCc2xA/3
	BE6oC53fd02ABNGQIPtDq3shcuoUeTjUt/1iwMlKyPX1PSWO0ibht0Osex5aQn4e1ssufnHGVnI
	BlugjH+jINBXyWsopY8Ww8nxQtJCT6T4HM5sBKi+oUpabuxvT6U2qfmTRNDQdltz5njWnmXwCMa
	e75N1UHwK4qN4MR0uNdp2Mha6O2urgo9F0qs+SnbVsyelBDYagjoOkOp+b9+ki4SttR32NtvnPA
	WvEVuZkA==
X-Received: by 2002:a05:6102:8491:10b0:7db:a33b:c095 with SMTP id ada2fe7eead31-7dd6c309e45mr527090137.3.1797515977934;
        Thu, 17 Dec 2026 05:59:37 -0800 (PST)
X-Received: by 2002:a05:6102:8491:10b0:7db:a33b:c095 with SMTP id ada2fe7eead31-7dd6c309e45mr527067137.3.1797515977503;
        Thu, 17 Dec 2026 05:59:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm2244754a12.10.2026.12.17.05.59.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:59:35 -0800 (PST)
Message-ID: <a2d99d6f-2247-4e64-b45e-682af61087eb@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:59:32 +0100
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
Subject: Re: [PATCH 3/7] media: venus: vote the CX corner from the venus OPP
 table
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-3-f84dc98cad59@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-3-f84dc98cad59@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: WnA_kzYUrTo6TpQQ9I-Aoc6xQkRXUFMO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX4TgQcybs3VEL
 JH0qK1i5II0b9phc2y+98SB6fIUI7e7QcSso9Yr+dmrahRbjL81EuGjlBYD2HwDoM2TjCP8tnOe
 3dGHEHpiMGuHxYl1JO/cIsm+kEF6l0c=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23eaca cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=t7f_R0eKAGQQdc0g3wMA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfXxfWnjmo10das
 FtZ7haAj7J4Z195Jl9Ed8w6yd6OPolOHcPoHptgjC9xAJLyE+1VjO6A5W0Q0TTql6tn4pTsyseL
 1nxS2+5+maIVdJ/ixMWC1BI+3drRX17iepv3e6Ou30jJZ8y0PJcSi2BCeiizPbhiyaO3phwTQZl
 SU/6N9ZpuBzFQOwKTf883dtGAs/XKJF1ex12Cx+e56vy59G4fX0nM3iyxsmBMBq5cWNRGLpL2DY
 sDzjox7hWFN6ZN/iJRAtaZ5HYxdO2hpYwvc7puxtseHB2j/VpWgwZSaTzH+9qhvsCW3jv+6fv4+
 Dh5FEVPCoBGDwG/ZV6D0B0jyf9wf5D2+1Rbtll1NU1O/6SWzHE0rxbNcckXpvQHrhpYC/od0B0V
 vX4phuPtUIZ5ZT1SthfsJWceX4CKjRvJkz/p/bLkop4arbqHiOKdTOZeOhieJkLBL3Cid98fGqg
 T/vHIXIwcV/t2lrn+sw==
X-Proofpoint-GUID: WnA_kzYUrTo6TpQQ9I-Aoc6xQkRXUFMO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170055

On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> MSM8996 casts no voltage-corner vote at all.  core_get_v1() only calls
> devm_pm_opp_set_clkname(), so the OPP table stays empty and
> dev_pm_opp_set_rate() degrades to a plain clk_set_rate(): the venus core
> clock is taken up to 520 MHz for 4K without anything asking for the
> corner that rate needs, and every genpd in the chain reports a
> performance state of 0.
> 
> Consume an operating-points-v2 table in core_get_v1() so the OPP core can
> translate the requested core clock rate into a performance state.  With
> the MMSS clock controller made a consumer of the CX rail in the device
> tree, gdsc_register() turns its top-level GDSCs into subdomains of CX, and
> a performance state requested on the venus device propagates
> VENUS_GDSC -> MMAGIC_VIDEO_GDSC -> CX.  This matches downstream, which
> votes CX (pm8994_s1) for the whole MMSS clock tree and never votes MX from
> MMSS at all.
> 
> -ENODEV is tolerated so that platforms without an OPP table in the device
> tree keep working unchanged.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

I hope we can make a switch soon.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
