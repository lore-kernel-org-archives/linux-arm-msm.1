Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045560;
	b=Ei0AWF8Qlf5hGfCAcKW38bsqhkiT4ea8aI8fo/IEH0tGimJuwCgSTSCth9e1PVf250di
	 f2ErQMXqSb5B85AWMcIsZOkx3R7HRgLhm9RRY3A5qL8w1jxLHkLJsCnsOIa4U5Lg5zkM8
	 SzxI13QFly0oZzRDDpxehlWrNtKm4mbWebrsxC7rNixJLISL+YPYaJWxFiCuSrcLePCZu
	 RMVJ0IQzSRuF9DDCIHwsRgGDMTngLaXQVzFGA46zFg0jjSQfIYgKz+bihLMRxPirxR59f
	 olAZ/2KiyAPwg7vQmp5e1W0xZ/FuhL5/GldE2F+pBPt4Mkrt0ucgNYfKdq77dRmhhdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=olgJYgesxUBZyTa4CSRBxPFsdjB2F0ePbVPkSd8uUgc=;
	b=5OVAznIpBT9ROKWTfPWNrWbjynAxpnZ0X1LxbY3sOShgdN5AwXorGvZwfdbWT0qPrNNX
	 j6U9ZWr5GYFM3X3eYPO+7tAshv29bjPeMbuzBKgKueCILE0ln7oJheBi6NKgnpxTS+MzU
	 9AHc13JshzSC7FjA8VfxAw9FdHYMmi1TvclgKVo4i5rY52CtNJsUHq1R9ZlMugtVoJW31
	 4hqk8oh0fCtwmX421NCYBJ2E8rwk8dDKT7dhumr3mJhK+LOndRf76Zqbl2sWVgptMcuIX
	 vNAPp5eRfwesaWuW+zsHCmaLTT7mI2/tJmHER5rmhoRWMhSVjncOOaz1+ziXQIGrhJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HEANbqF4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dok0C5CH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEDCC606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEDCC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HEANbqF4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dok0C5CH
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD89D52348430
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:32:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	olgJYgesxUBZyTa4CSRBxPFsdjB2F0ePbVPkSd8uUgc=; b=HEANbqF4Llsu2ITe
	9CRPw06xbTZuU3+rlYMqYP22xFnQ5Ej28DwlorRtjte4LbdZOwKg5MjJYgrejcwx
	xV7ZXunOleigXpnngr8dH40oVGBK+KTFaiMRKavkpR3U46ccYt6/ICSbwU/i923M
	TUXYukEptF8YrzuSRUPNOe9odUIUoEL46Pc2dodltcDjqI6W3Z9qZBbPc5VCr+ap
	a/9guPd1VP6J36RAbzBpphQR4sDWYgmXXP1iTWf7vxsevcaW06acQDw2BeER9cp0
	vs56AgZwbEEQnJjUqSY6HJ41E19calgY2TDeD6nVLfyzbxzq3j3K10FGFbZzV2H2
	qKM1Hw==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793gr6b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:32:25 +0000 (GMT)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-716f3d38655so320326eaf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045545; x=1796650345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=olgJYgesxUBZyTa4CSRBxPFsdjB2F0ePbVPkSd8uUgc=;
        b=Dok0C5CH/kuCke9O3FUOx3vcumR2fNitKnmFfTIO00EuFI3jBpwfe872grsO7srMG1
         xbhQTytFi1iYeTDKoKmD8LZM0k7H0zjzbT2wxoiLvA98QoxSGnfyHlIBmJ/QtKAY9iAe
         Wdd16hUJQsr0mqg72AM1trhPFFdlbeCTcXhAuYNSE8ifXZIvyjsHTi6gXYQp/Cmt6tmN
         kEve+IKtwu5ilhoyeCIBuWmTK+B5R92HJD7hlwvwJbB7tWvyBHokOS8GOAQMlnyqCn+W
         1BPLmzwsdc68Nf/WWAsVsgtXDJEllpw5SDn+e2Jcyk9yUbBHn4ZBj0x5pW1ypDQ+6ZG2
         SVJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045545; x=1796650345;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=olgJYgesxUBZyTa4CSRBxPFsdjB2F0ePbVPkSd8uUgc=;
        b=TLtg2Vtf7hERBaUuvjjhAj7JXRBkcA7OceUYnXoVp/lydpo0RXJ0cxOctrHQn662p9
         sKNQ516hhVHGJAyGjyOa1VJ49syTZwGFFkALWIogTLbEyufM8CwBYGRhKxtk/G3bCkgL
         8jczd2fEkS5G1/Aoy7kWWjGnjKSQPjlr2Ssj3ciEhtqBCrSbMBLeOqXuMnk9tFFvpxUx
         DI+G85ElGVzzk2pmQm3l8PX2ako6S79IQ34L0899DgML9VGeCUjxOGhPiHPjHsSsPxmv
         wKTwz88gRgJzmFWZanjEsqjovSaoLMCiakit2alRWBTL+lg9cTVuMYca2jvrz1Kg1MF9
         PQpQ==
X-Forwarded-Encrypted: i=1; AL+hErEu/xdstC6n4gppNpIWKtFHL1NE429WWlLtJUlliqBQ37Wl2DmTJu/NgDOa91C/Vof/bGyYffUGXDWkFUrJ@vger.kernel.org
X-Gm-Message-State: APuU4Z/xL5Dn9GCjxQ/CMMWC/BepY04xhSpXFym2DuQK0nEibpz91ZUS
	EyhI4STM65cykfUnLrcCOF50GW1wv3f+I1KLCuCYWvfsfre2w7Y/AkT4M75e9CdlZi0coBVK1H3
	6U9cCpYnkk/VQFVQX+VE6+WqtIKzDzn1AvjQNl/zKtHZS5v7/+mF5zbtyjxE99jZTLLSn
X-Gm-Gg: AZFdTZdTbucOjqe3xqFjM0UBHDuHREl5KrMPCmSqKA8ERYzE2ClbXVKPdFgQnUi+v4g
	yBxuAohZc775k7/K6PNpCodi39dM9l0xQXITbcCcX9UuN2U5vyQI1heEJXPQOipFH+21voIk4g0
	OhEAfSWyEBzhSzE7pkvygu1WV/zrmOsrkMVMEvkzDL7pVCvh13TUoNWwmLxGDiIy0yfQNwTgs3R
	s8PnsBHBj7eH1kJ76CPAuINzvh/BZm6Qmv8G/F+cK3zMo5D5ZOn4BhiPTQUZB4rcImpz4wQG4Sl
	ygnySuBfg02kHEuyD1s1IWVqi7meQkpMeMGtAuuS8Pyqseqlt0/bvAjtPuuMoQUvngYtMSGXKao
	/yjfd5LWSP3Nzb0hV3I4Z6JkqcAHSX9cheRLarA8VWMHGBFyseHSsPm+X1HyfNksG8Fk8f2s=
X-Received: by 2002:a05:6820:8599:10b0:70d:73e2:ff02 with SMTP id 006d021491bc7-71b3932ca28mr31426391eaf.1.1796045545266;
        Mon, 30 Nov 2026 05:32:25 -0800 (PST)
X-Received: by 2002:a05:6820:8599:10b0:70d:73e2:ff02 with SMTP id 006d021491bc7-71b3932ca28mr31426332eaf.1.1796045544740;
        Mon, 30 Nov 2026 05:32:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afed607sm1146272566b.77.2026.11.30.05.32.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:32:23 -0800 (PST)
Message-ID: <6b5a059b-51c4-4f8c-aa62-d93c82c1f019@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:32:21 +0100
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
Subject: Re: [PATCH] thermal: qcom: tsens: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>, amitk@kernel.org
Cc: thara.gopinath@gmail.com, rafael@kernel.org, daniel.lezcano@kernel.org,
        rui.zhang@intel.com, lukasz.luba@arm.com,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130131553.81434-1-hppiscas@163.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130131553.81434-1-hppiscas@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfXzAhVjp7SWlKv
 wi7GxXxZ0P8WTAL8xXJFw8ivfwFNAhQPSpDcW32fMoMWZIv6VI3EYnxGGHuWUQi+y0AoB9mpL51
 anDMkX2+oHGkjXrwnr5iaEgh86kXyKE=
X-Proofpoint-ORIG-GUID: BanDZ9A4MupBbxemwPifb_OfN8ebOqgY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX96OotVv+WZdM
 xNfBodgkkyuMVF8hwqW9uVEv28npyl+R6Ml4DrGOTGOz1vifuiYsMf96AMfyepHhpn3rXx5ft7i
 SnkqrilazBf25AN43c28NlZbtjkwRgqR7LPjabEfT4TQVtVDvKfFJPsIhbAdmsLtA7vENhtS3Xa
 dVcFrvd5rPzfvZX0ZadLyF+oeV24exq1BW52B2deyMMUA21+Tkc3ZD0XfhB4Z3NQ1kJiAlvWlvQ
 EDabj1rjTgMx1DcHVWHMF3Q622NF2MDsWiSYuQt09x7O9Ku/k/rPoLKLf+1DseseO3EjLVAwfhy
 H8sUpflGO678CCcnOkrdP3wBsDi9RWLcq+peEAM2Xcb1ubi5sJXw/hFIuNxGNlaKV33QZW7qo+K
 bR+C7i/9I3ftSmH0K5GvR2fps9jO7W9rJ+Zc1bZMPPpmn8B/HvUHdQRiE84r9E2a2SVA97tlfLW
 6vBu+p2JRlizpE4heEg==
X-Proofpoint-GUID: BanDZ9A4MupBbxemwPifb_OfN8ebOqgY
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d7ae9 cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=QQHpjBfj-xLNFNq_BjkA:9 a=QEXdDO2ut3YA:10
 a=rBiNkAWo9uy_4UTK5NWh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053

On 11/30/26 2:15 PM, Pengpeng Hou wrote:
> tsens.c initializes an MMIO regmap using devm_regmap_init_mmio(),
> but QCOM_TSENS does not select REGMAP_MMIO. The driver can therefore
> be enabled without the required register-transport implementation
> and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 9066073c6c27 ("thermal: qcom: tsens: Add a skeletal TSENS drivers")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
