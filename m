Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252664;
	b=vEv02wysQCTCu3fLtR/CFCZ3c9iC1sj4+oTgt5GJSm95IvU366zgtUcQuqmyT9eTaBzP
	 q5EZV8oxBImNqIOeVhg9LM9tRu7p8A75a+YK/VwqC1P1bc6c66fJUQVWpXzNtHQx3iW9V
	 7JR1tjMROUiWSoB2ZL1P+S+iC3Sd7A9Va4EUeutpX8XjqOJvVjRjRjZT2S5kcgO5nbRmT
	 I6ckr20kJSHuZbox7DXOq+5xd49MFmvvMboFrt9DIuRf7wCkNUodpAwxU1UvKQPL+jzTh
	 OePbg9Wv4wgn4Pr61lM8+VYaO5Un50F+aj3rmSSPhTfa747rGmIY45OLX2RudYY9eYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252664;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lEmPKY4Ai0ZIGU43Gz4A5cAv0LZLR32G/28MfZg5hbY=;
	b=k0A6oXqsnIL5ClMW+PqTIqfbRhtuYtB8ukPs4RsALey4o+cndzzcWlsappbrAyHRlQxh
	 2yCxEQFsfA6pxeDjnmn5gzTUaDOVSiY9BreQz5m72GdCxmCyhK+oX8CiaOTGOV/bxI3mq
	 J0NFmqnm9PgfLLsCWCxMN95M7GnFLcgRL27YByeX6MrcJu+Frp89WcLPpTeC0J0X9g7tW
	 2NprmBHCOxY+CLouxuYOYSludv+vQev7m4BVlXkFIaTZS9UfCY/z+qaJBrBJVk1bE1PW+
	 Q+oi0ECGZ/QUUa1ojgjBHkErcvvVfAnhUBcBprnY/slnMHOCvmJ+u2FwHkMcIz6lyfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R6UWayha;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WklWMXgV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F9F4606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F9F4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R6UWayha;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WklWMXgV
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHDSv1586939
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:51:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lEmPKY4Ai0ZIGU43Gz4A5cAv0LZLR32G/28MfZg5hbY=; b=R6UWayha+zoEFmZ1
	g0NFrR2Z3cGc5zMwryiQ8NE/12n9snMK7lK3E9SmNzMhqX6yBBZbNcG1aphkr1BM
	TKZZC4weBelVKfi87TFcPetn7l4TyqSDjtZ2aFLsiLB1QbPFVpz6uAJ08dpR2WUZ
	WtYZibEQv7uyraCZUft/L19XAjhMh7QRjSUs0/x3YTSzV5fpE4jONDs/+1nFJCSd
	31nFam3+JjP9QnMovJacMoom21kbDpN8BuTaQzw2eHba7zeU0+B//P56q97y9NOU
	mqGqx3SsO2wi9wnRaReS9xs4zuhnXpVdEqe3MN4rMbMfFXRXcKQfZAXhFptpWy/U
	XD2duw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988kbe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:51:02 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e8d663d7aso89949211cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797252661; x=1797857461; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lEmPKY4Ai0ZIGU43Gz4A5cAv0LZLR32G/28MfZg5hbY=;
        b=WklWMXgVvk6BVfZSMJObezZ5H0E4AyC7qx6V0DTsncTNHMvpOdp28MeaOvutddX3v9
         No5wOgUPE1fnowsaCUlN489DJ59omeN641q9y0YyYbR64YNlwdsgYhnqWXGN/vWwOwTv
         4ouWwQAA3AIOvrHqopN6HY/xTSHycyGnKCTEWpXT+RqQSF8HP5JH/nnq7s2RPNanUZd7
         6SeAeEqJZRFm2+wJSiq9t1xG8cxpo+2ULgXMGWLpGw9FWOhkBblS9pc1Sh55KMB46yd9
         sEqLL1uoM684a1UnbDrovlCLUCrDdxSDxL90guw++cTWZRER1AxTHjyWAdCpQJDr9O2u
         5ZTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252661; x=1797857461;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lEmPKY4Ai0ZIGU43Gz4A5cAv0LZLR32G/28MfZg5hbY=;
        b=cMYJJ/18flCaTK3a97goZTzo9+8ZHH0y5YtmbNazyakdzzkZSyja752j1ai/8h8TZB
         wvD062m5wDaRB7rZd8F79UnXXhCsI4BuhuaxD7S9sndPJPza3VFMLfxSk0S0ZBPKCY1v
         Ij64PW67aDXKBTDRjyvBjmFMW4JXyewXx68rmQ8HS8NmUeFDxFk783nr/haPgutVlMdf
         VSTxaIzt1GwgSp155zIB25BKm7iIT2w8Z+PBRse/klC1PH9lO9dlqpvRn6XsOk/84eTe
         IB/kvFOgtbwSEsR+Ey51o+r3H2xRRd1SkGz/ki5BMnTjrmdCjtY1KBXdxMlx8K36ht+R
         j62Q==
X-Forwarded-Encrypted: i=1; AL+hErFm+GhVt2vZLnfK96NW5SAzyL4lMYWrlL368XnyNfI8bRxcHYPyqG/Dpr8MIv4ebkdpRccNtsPZI5EVyPck@vger.kernel.org
X-Gm-Message-State: APuU4Z+IAovt2b2PF4ByMgJvWFCXgqFW38D8oHzV3/pkGamEWZ/JZN7k
	HiNzhtVogH7rT1Mr5OO6JS3vLME0CyM4B8lJyqq7Nf2DbkSjk5lP5M5jlObSHmtiz6U0q0N/gb8
	DxdE4qi7vdw1229BbmuDRAZtdJK9byHYb2BeT/Pmezo1cFC3VwrKrClrfvsxAA8sMpFgR
X-Gm-Gg: AZFdTZeyfmmMQF1j67UbSPEGR/rkrORH51mt/OEO6Wtd79icDE4vZXgeJbh5LglanKw
	Uu8WHjZIQkOEp2NozFMv+VLMkM3jxWYQkMmcm0SYDkDq8+Kt9jI8KXz2THZvP3fp3Gw+y+OaIzD
	TSm+/Io/cFN1rVXLB++pZJ9DvAZiZZAks34/stdD1ag87Jg3sN9+NvlxG3effKDj4UJGmZFw0xK
	CSf/Y65ppgpLteCAMJj31eH0stZ83qqcPtn/6HfxMdGBrLxgN4Xv0Y9e03u2W9e1OlT1BViDDFR
	6uHItyFt0NAp4mCY+ncmSsoVTgdctpZbqPfuuuVZy2T4ZVvqgBq8wjHv0wmRk+fYFACzUOd4afr
	JFp1gISfJokAO0snYDv0j5cbmdOv5ViSW6i9CLX0XmaS4Z+tww+eYdp+hCiAEkEpGGfy0dLrn
X-Received: by 2002:ac8:6549:0:b0:535:84e7:59c9 with SMTP id d75a77b69052e-55eab407379mr115708431cf.0.1797252660798;
        Mon, 14 Dec 2026 04:51:00 -0800 (PST)
X-Received: by 2002:ac8:6549:0:b0:535:84e7:59c9 with SMTP id d75a77b69052e-55eab407379mr115707951cf.0.1797252660236;
        Mon, 14 Dec 2026 04:51:00 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc393c6576sm86495005e9.0.2026.12.14.04.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:50:59 -0800 (PST)
Date: Mon, 14 Dec 2026 14:50:57 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 0/3] Add Qualcomm SPEL powercap driver
Message-ID: <ob3igj6zwau4ktbae5sdmxb5b4rx73bdhbafevaeovfd5vs6tc@e7npn6muwroh>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fe636 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ZRyPzsjdNf8icVi3EJYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: 8zGx3F6V4bBfgmfwbXd-Ak5cppT5MVPs
X-Proofpoint-ORIG-GUID: 8zGx3F6V4bBfgmfwbXd-Ak5cppT5MVPs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXzoP9oaZoZdHM
 cQLpO6Mearhk4ldmbThsQoaP8huFIUo9XW4CVNudxImDJOdkZ/qYMlfMWIhVtYQ7W8mq81ymkU+
 33T57JvQbu6KEBaYdjt88nObKzPchqPAiZFwiEvZw6W+S4BOfn3g46Jli/QlIFgX1u7fjI+fwcZ
 v4O2NjO3/0VjHUFkPhcYCRHxABsLQ/NnUqCaBeumpf0MLZ6wKIasn13A/ybhYAic2zOg02qpUAJ
 t+bumdogPvD12AwMUAsdum5bRhsRcwK7ujBttpBYGqW5C2DKJ7opmFNY8wXbuKHnttdXvLTmmx4
 EnR40MB5B+ataYqsJsczWJU/nxLrcBUdN8tnpjezEAlGT+NEdcM5DkhwYCHQfrs3JyRAIIGBo7H
 tDLToJC0duZWTd6Y9yOYzthc3aaTGFD27+jgwJKk0zLyYkHsjqrkOs6GBvbddvZaoYiSPfxUaM2
 sgoyLsEEQDdAH0maVXg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX0le97yugFJV2
 w+7BKk1uO2YDKf/lh2z1vSo7FQfFNabLq5jpCDIDrSyCtidPHIFvnp21eDmbVJZTnWP/PjYA7aM
 uHEX9hpMHKIR07y+pw+Oi5fRxwnAND0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140051

On 26-12-11 19:48:46, Manaf Meethalavalappu Pallikunhi wrote:
> This patch series introduces support for Qualcomm's SPEL (SoC Power
> and Electrical Limits) hardware, which provides power monitoring and
> limiting capabilities for various power domains in Qualcomm SoCs.
> 
> The SPEL hardware enables:
> - Real-time energy consumption monitoring across multiple power domains
> - Hardware-enforced power limits with configurable time windows
> - Support for up to 4 power limits (PL1-PL4) per domain
> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
> 
> The driver integrates with the Linux powercap framework, exposing SPEL
> capabilities through standard sysfs interfaces. This allows userspace
> applications and thermal management daemons to monitor energy consumption
> and configure power limits for optimal power/performance balance.
> 
> This series is based on top of the powercap hierarchy patchset [1], which
> is already part of linux-next.
> 
> [1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
> 
> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>

Tested on Lenovo ThinkPad T14s Gen 7 (X2 Elite, Mahua, 22A8S0070W), v7.4-rc6 based, SPEL as
module. All 13 zones register and read fine; cl2/nsp/mdm/dgpu read 0 as expected on Mahua.

Same wlan observation as Troels/Daniel, idle, Wi-Fi associated @5.5 GHz (10x 1 s averages):

┌──────┬───────┬─────────┐
│      │ AC    │ battery │
├──────┼───────┼─────────┤
│ sys  │ 9.7 W │ 6.7 W   │
├──────┼───────┼─────────┤
│ soc  │ 2.2 W │ 1.4 W   │
├──────┼───────┼─────────┤
│ wlan │ 5.0 W │ 3.4 W   │
└──────┴───────┴─────────┘

On battery, qcom-battmgr power_now reports 5.8–6.1 W for the whole laptop (display included),
which is less than SPEL's sys alone, so the wlan (and sys) energy looks overestimated rather
than real WCN785x consumption.

Also: max_energy_range_uj reads -1 on all zones, and reading wlan's constraint_0_power_limit_uw
returns -ENODATA.

Tested-by: Abel Vesa abel.vesa@oss.qualcomm.com # ThinkPad T14s Gen 7
