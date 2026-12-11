Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967912;
	b=ktb4d6XdI+okhc5pQeCjfefvg5UFiF/gJ0xCcKC13H8AtLd5pLQNEbyxULdHixZegmhP
	 7hRzQ+Aqm8lovyyEdeEXtDo6x59rfBB7COXapbYqPq+dOYVQpkLgd6iGP+j0CRIQzV3Gy
	 7ew0YclAqGoX0yGAkYYa/XVRd3HZ7q8kUQup4lty8H34qF1uFDOW+a0NlxpNZLv5L+X0l
	 6q8P1Pmdlk2ugLyMX5tyCUWV8G0mswlXF3OAJnGSqW/PrpFPgUYu6fRohsUIftSGWM2im
	 /tGVX8FH6OedWz/We3T7EliCbHOIjUBHDCNZr6f20SmkBU76k+WCCOpa7+2w262vKYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k5S8Fe26GLJnq3uammyfJaU+4I2TEbZuNBoPekCWahU=;
	b=G/RZKqZaLrG/pGfXERePZbOhQjF5028i91UTcsXh5Mdd8okfCiJkLMv8wlncwBHbYbh6
	 JoSM8Av5r8HMLukNvA2MWQ0iECxpBszONWvaO1b3IYsPWCxJV2gItuQhBvM9736YRXA+3
	 k9wRU/M17AmmhGA2mKLBy9AE0juM0Ux+6o9eae8phwUwTANuq0k7Xb+t8NKCIZ4xviF/3
	 x1U+7q5QV48SDX6WmLA4J0k22Wq8o5FGqD9BEmUZJUQ1DTTlUTii6XVyqRi9sGPhdwNR3
	 QrVz/NTRs2NC/6KpBiSO3uRzzajeDokwuXSkVtmwpQYkvfcqRAN8s13aySf02i4fQpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KJiFVowU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UPi/HQvk";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3410606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3410606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KJiFVowU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UPi/HQvk
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u7CC1847452
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:45:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k5S8Fe26GLJnq3uammyfJaU+4I2TEbZuNBoPekCWahU=; b=KJiFVowUPJtNLPZt
	1IcGb4dlDB4pstY3y7nJRm30ixKD/FaiaHz4BdLZl91Wt8em48X01Krf+3wvpLu4
	lU5gjBg4ghMNZpsfs9MhpUCtFK2dV2r4P2aeLtd+gszD3SmpafZf2+2OyTMbKUrM
	knYcVEXgYltztOicdmS1WA1qWhBhGywAKQiZY9hDLSfKxyYJQ4SVLrR636qFVGnB
	XVlRKweXihcDL/jMw+K8TBfiIdZi3GJegqV8GfwePwfqVQLk8SWwvBDcZU0KLs3I
	oh1lT2PKW4B4X9drRjwhYlUidnnVsB5HQ6xe+iLqEF3LkSPkHVDCHAL1CcC31OqI
	o4Xl4w==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fb8xsh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:45:10 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1316d6d59so640745a12.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 21:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796967910; x=1797572710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5S8Fe26GLJnq3uammyfJaU+4I2TEbZuNBoPekCWahU=;
        b=UPi/HQvkc1y8uHGIN5JHNpf1EG1+LAZ0mhUCA6PqM6mc6azhO7tbejV2DW0TlBF3lS
         SxGUhJVRxDROxRfkvwP1y3vEvad5VCAxGwzJjdc4L/NEsoQss2yzG+f2p+CCYBgB0x0W
         lWwslkqKd05xQpkOQciH6OHMFdkGUbaEaH3Py/Qtrlsecz71GZvUYBvwcxnTYAOCo457
         4rHr62BgZvOoPoJlnn7RtRFeHhB8DmPrLetmpF8+0HOtRy9hQnQ1POPV3+3yMnGbDj7j
         baTyGRe3tjA70xeAOBfjl1Jy0pdkaC9hNwYY3EsxgQVNHN6iRsiWo0Ahehqlm+Q2a3Jt
         Em/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967910; x=1797572710;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k5S8Fe26GLJnq3uammyfJaU+4I2TEbZuNBoPekCWahU=;
        b=PH0taozV/4IY1MWHzMMDZvaxeKjvEey/EdsdITrXYndzY8hlNX6nnmsXE3gywgz3vb
         0xXhedPtrAHECu0mxsvWuJ5eE6kxnnd0lqvmvPmJ790ArfgzLP27QuPTpaaFFIdRKB4u
         kZGEAc57puJct9eZE935t3GHJafb0KCH5ofBkvZ6q4N1x08aNn5tspzDVd560BlHEi1v
         Mx3oDS9AEuFSSED2K4X6vtFqQbxFQ6HnmFX+/iZpwzuZt8TFiAb3iC0Bn0hEESJCf3ry
         fJGsjjARybUqeEk4v4Uf06pGsOn1y5gI7vCWBSQatYeBqB43qo6WzfVRZMvYu5GiTfOy
         effA==
X-Forwarded-Encrypted: i=1; AL+hErE2z5+SHlOl8Ug2Y3BhuUXkiHC5H4WEIciNGTfISh+rLwV7pG8B8WoNspvjkvV49rnKVxY7tSn2tAetyUu+@vger.kernel.org
X-Gm-Message-State: APuU4Z86x1W3ZZVI321vH2Q/PGYjfPvLsZe1Qdkm3bxeswUnfjmGRiIu
	iVB9mDi7wRQccOTEFAhL0jypbKASQHysTNhJQw341llv4VuceTTHQGQIvMzkauqycf1jqGHdzNJ
	XzDOitvjIO/aFCHoujuZO1dXWZLrDFX7gcgeAXE9KilW7lTXV1qtw8cC2qiY/b4w8fl7Q
X-Gm-Gg: AZFdTZfD82lPEGF5Y2qvG7rGqC5UrM14c2C2BmA2KygNO62oYWqR6ddy0ZLuI2GDcdE
	WM9uHg+MNmJrGDw91iOBJgRjzOw74DJ59c9xNK1eG97xNuBwrhHrGX+1ALbZNqZ1BfzNjZYfKxO
	3wujOmosUjICZk1lBH7lGTYjRjQwCVG+/745mkKrh3H7gYxuGdsjac8BL47wqUtrtqS5AfUNVTB
	tqyRz//sb9DztwFuaQrG6Qs//ToKwoo3kwqPS4i07jl0bRBKfNigNPoQtFTa2T6b70UFIn0hB+x
	ik/4E3WTs1WKLEAWL+/tQR8GbaylqyjzvJV53cmln1c6sSuMQGcPFY4yy0ei4wUt+nTkkhoxbQz
	uIpTboX/1BjWNtDgGNUgSbLnyJz9hTmTn+kX1BY/PvXy67H22NV1yXbDHvYoBfwz5VCPJ1eRSc6
	5C
X-Received: by 2002:a05:6a20:7d9f:b0:3fa:7d10:d1d0 with SMTP id adf61e73a8af0-41f3197d217mr1898759637.15.1796967910182;
        Thu, 10 Dec 2026 21:45:10 -0800 (PST)
X-Received: by 2002:a05:6a20:7d9f:b0:3fa:7d10:d1d0 with SMTP id adf61e73a8af0-41f3197d217mr1898725637.15.1796967909706;
        Thu, 10 Dec 2026 21:45:09 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c708d7sm675471a12.12.2026.12.10.21.45.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:45:09 -0800 (PST)
Message-ID: <3600159b-e043-45cb-a5de-8da7d6fecd06@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:15:02 +0530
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
Subject: Re: [PATCH v6 0/3] Add CAMSS support for Qualcomm Hawi and Maili
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
 <179691257642.49414.10472956353806074420@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <179691257642.49414.10472956353806074420@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMiBTYWx0ZWRfX1qlMhoWM+Wq/
 elAd2BR3TcqyUEeXCt4Y1Ed9mcnOggOsDGY8xibZlDjg6SsY+zSeLtjztVeDwErbIjtU74kwqh/
 yDo2aG40fYA4iktZNEncGNsY6xZwnro=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMiBTYWx0ZWRfX9gPI1QdBEe+v
 auogiham/3eLJbnYA3fxyloYBkSXqfE1w7OQBw6zbThX22FNxxR5/Wz1/n55BLCb39sWcuFs1JQ
 WUsB6Sz3hpEuMVJlj4jcji1i082yFRRr0S6AHQL2AZap6Ejaz+LrN05QTBxZbw9qQMgd4JTYw1g
 n5Y8FwoPiIDGIVDHytMqZdplfBiULB2YY+5eBsDsB3zVw7bhHgyjsd+i1CvI45IeiGjRLOJFKfR
 7XM0Jt8ss+BQl2S9EeFLO2W9wU1t4ofR5nZ9ky8eS0pUl0FcXAu0O+/oZgy6r850p/PB9JFBAKr
 LEYuVVCpbt9zzIulEnZJI5FiCZGs3nfYRCIE1N8FxkNQhREDHHuht+XFDFsaVzT+b+sWnZKTwWe
 r3X/U8eB4SuGo4Gk31lRho9i+2TaO0DLXy/266aYjQg/vwQxMNdcvCI4n5kNOY0O0XFjBzh9rhU
 j4xZBxKvG6RmrPtwlmw==
X-Proofpoint-ORIG-GUID: 42bSzwWl7s1dhakLtrb3X7SNu_N5WQeD
X-Proofpoint-GUID: 42bSzwWl7s1dhakLtrb3X7SNu_N5WQeD
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1b8de6 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=FNk1lXGqoG4URJTtXA4A:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110022



On 10-12-2026 19:52, Tyler Baker wrote:
> On Thu, Dec 03, 2026 at 01:47:40PM +0530, Nihal Kumar Gupta wrote:
>> Hawi and Maili are recently announced Qualcomm Snapdragon SoCs [1].
>> This series adds Camera Subsystem (CAMSS) support for the Qualcomm
>> Hawi and Maili SoC's.
> Tested on the Maili MTP on next-20261202 with this series, the CSI-2
> PHY/CCI v6 series and the Maili camcc and CAMSS nodes from September
> updated to these bindings ("qcom,maili-camss" with the Hawi fallback).
> CAMSS probes with 5 CSID, 5 VFE, 3 TPG and CSIPHY2, and TPG0 -> CSID0 ->
> VFE0 RDI0 captures 1920x1080 SBGGR8 with the incrementing, alternating
> and colour bar patterns as expected. The CSIPHY and sensor path, the
> lite blocks and the CSID clock scaling were not exercised.
> 
> Is a respin of the Maili camcc and CAMSS DT planned on top of v6? The
> September version no longer matches these bindings (top region, node
> name, tpg and csiphy_rx names).

Thanks for testing the series.

Yes, a DT respin is planned. I will post it in the next few days and mark
the I2C/PHY and CAMSS series as dependencies.

It would be helpful if you could test the next DT version as well.
-- 
Regards,
Nihal Kumar Gupta

