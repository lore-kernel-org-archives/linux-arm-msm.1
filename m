Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810413;
	b=oF9CUr1ob2h6Xmnp+nS9DDlupBMaV7EpOjBQFFBDkSULJU76FjrlJCB8uzIstFDApegl
	 R+pgHU07arwJoXcxyZaIjo7FJhmUZaMw5eGaJKW+r2ULmPfHBpWtpgG5M6eGQGJ1WjccT
	 kCWzKhgDLKFgcsJR8TYTmJ2owvhdbruO9BYH9YjAxvEKuBunjEPPGDGTCmKBHX9GUhNR5
	 3ECz6KfR5QnpJPXenkIp3hS4I3ib5DpRmONbNDgRq2OTxA0tEAyv2/X+FDYk++owjDPU9
	 H2H5zM6p7iYQqmsDa03SxuWnW+s0F+4Wwgn9qACUXcYehR85Ly6Scay/24w4K7r7ydQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810413;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=90s9aFUDzVhNKYioNQ+c4s0nd2bws4teFRKtn+j9Fyk=;
	b=AH7B163yLWv0XQDxcj/R0K3d+Xyena2Q8Lkh4dosNbatnQQTJJjcyRD/b9ynBfyNAhGZ
	 uQPof/325I2aejR6NDA4xEkkY3KKdjYiu1hXzE8+Ov6yRcXlSQLgJOkYu2HcahjFVBJA/
	 nPtCXZQ1q8KjhH0CMfkmT+pWIbdwU06Dhc18GH0War3rLuYrYRT9G2FBnNTU504miDnKg
	 an+RxfuiAmzNytUKAC+uXJ8sK+bkUqpc3xS2Wx4PSD/uYl8IBa5SpoT9fKuf+RdIkZYMS
	 ma+dnfPXopyAKfvHjpjtTjoKllrNsCM/xb/sFnj0pLLrwHmAG8MjlBmeQcKsaVYsYCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZShb743u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5WTshJZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F22606A339
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:00:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F22606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZShb743u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5WTshJZ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aT7s1111196
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 10:00:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	90s9aFUDzVhNKYioNQ+c4s0nd2bws4teFRKtn+j9Fyk=; b=ZShb743u8qlCtUev
	V4HWMF2NjAF6/H6Ib9E0UKLYoYQSWlk5+zXCERHwJpATPdTzfhVPQrraSXfY4gxA
	gGPg7UqqFqTxSyOErXqQwZHsars3By9qY1zS7dfGoymm35+85EswvGEW76qiJr5E
	ePURFnN0ni/LJ6x/FJHYx3hLBrzqgx04ndoYO42nJ6SU6U2TELtONHRCBcdGHivo
	LgCuFOaUA87P1Qm05VAuk6RHPS5MowWujAcwA9ql4HvgCCao69SLOxQ/ZwqrQ/ki
	8Ml2qb0Nf6aVZ93+W81DFBRHtmgXckPNdmu93hkgbFLR2PM2GAEo9B1IiZoaVn7f
	P/lXRg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1b03w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:00:11 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536540909e5so1749601cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796810411; x=1797415211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=90s9aFUDzVhNKYioNQ+c4s0nd2bws4teFRKtn+j9Fyk=;
        b=g5WTshJZeLsYN23qgw5kwub952TG3xVW5tURsmBwU6Foug8U/+gu9uGTRKUP6b/3z+
         rK354xnkEkdQhJMsMKvfK7iDjIUbOHi4OXZuLuOQmPgTkGGYDr+iZOYMzKzqjhuSe4vb
         jhQyDK1SwaRpNV5fSz+YD/jVEzcbm79EEYRnBS2fkfHYHhVkBwUhqB7pBBUytrqpEsq+
         j/me2cFsug7TbDSpaCOMOLYOwCf3ZQptIyqAoUKkWpKihh2AgDtRAHZQV1xzN3wkVn0z
         mkDiZYZR6T2EQEq6As8T3H/f1ujWTV6gYw7PaYhOVOUIMfmsQ2O2n64N9xQ2m82TwyDQ
         C6cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810411; x=1797415211;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=90s9aFUDzVhNKYioNQ+c4s0nd2bws4teFRKtn+j9Fyk=;
        b=gSrh2Jh6GRbjUMs+rbKU4o2OndJOrrY3X/4Oosy4rT5TGJZ09esCB5ZuO2F7KJ+/mf
         3CNrTRnANeeULkGoMaKv5ATYYk+pMCNSvS3SBpyPm2nC84a2vQGEtXR3ue224fsrnu0h
         IFUG9SCBfLYTt4Qnlcx0etQuQ6FcLdPEJkouq4HQeyijK68ipkqRR9o4KraLBPTyty3B
         mo3KFQ5nHoM8G71t3HfT7vO5Unv6PlQRE2KMLH5svaknrepXDF1XEs7H+GXRKlhb87wK
         jLOpkZxfuatL6iuBfdbcJVuxgUiKGjjxnoqV5zA8erDyg+GaP5aZbmWGaUFHFXiM6Nx5
         SS4A==
X-Forwarded-Encrypted: i=1; AL+hErFA9rmYVhT24vWwl62hfMpcTxMTyKCHnXhi7ZSsLZI+OSe6Tga7lAr7FaSbyXirfPb4JiUtIZDcqfWJn9rW@vger.kernel.org
X-Gm-Message-State: AB4q+uFyxYLQA3ku6TzFE8GzC/Y9LUyB2340Tq+rTXPgbkTVbd3oA04N
	dPDBNBDb+m/lZFOqxpKYUXDGoIGDminSGeK8b/RfZsMq7AoTy848OCKjCqBGOZCB7lDWS55SC5n
	/5TyHfw/v6W9pqaVIRn2tYfH4PFunmbYtj6O9ET47qT7cplhwmMFj5G4hqeAeXwjH5dzd
X-Gm-Gg: AZFdTZc4JOPb4YRr7eI68Q/KmMXFEZWaVosiqfxQwgjP7LoSMAgx3qF4o39M9+gYv0I
	Vq04Jl5lYPW4ePDtngGTsMJ+o9LNYcIhLLQH8pmY6th54OjGY+z+R04Gi5gZpADyVAvEtRlgEEk
	jKE/Zutj5ZKuq1yr7dcvl40gKgbe08DOXdwFrQSbk7j/QH3iMQp5gCqrMK0HEp5N3jEI9/wk64L
	WhxMtfzvD4W2ktGY0Gi2ImOqCoBKYzbD1SIAX+V4ORkpk/Vby38N/inHVElYdOSzAQZKAnEFg1t
	Nn+tNwbqa9ejEM/s2LCXV90gn64B6ERgiTeRkLOOYACkMJft75OOIX8h2/LvIzqX3Nru8QMFZrv
	0d8fmcuwAXZPfm8bUxY2V/qYivjGwmsmQxxSt5S9h0Pwvz0ASFhjNlzgHknspgExtAbuHEA==
X-Received: by 2002:a05:6214:5011:b0:920:fbaf:9fd7 with SMTP id 6a1803df08f44-923ca205f0cmr13957326d6.2.1796810408379;
        Wed, 09 Dec 2026 02:00:08 -0800 (PST)
X-Received: by 2002:a05:6214:5011:b0:920:fbaf:9fd7 with SMTP id 6a1803df08f44-923ca205f0cmr13956136d6.2.1796810407694;
        Wed, 09 Dec 2026 02:00:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc70e0sm63709966b.22.2026.12.09.02.00.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:00:06 -0800 (PST)
Message-ID: <8a8944b0-c651-45dd-a63c-f171970edcf5@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:00:03 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur-crd: Use pcie-m2-e-connector for
 Wi-Fi/BT
To: Zijun Hu <zijun.hu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 9Q-_pcSuHwpPHrs14qEZWsvKXqKZQdX7
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b1926ab cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=vQGs5hWm7UeeEqlAeOsA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX7or52npg5cD4
 xW9A/EasRiSHcA9xPR4kFkHHByoyOSTZJjv56XJKim7NU1Rfi8KJcMpEsqGX5yL++eDDVSziOFJ
 IUrM3Xnneqx9DfFeyTvzCLpU0iFbJL3tL6SSFHaSd3RpR0YsgvjenG1QajNdrc+V3bg9H9uF0UA
 Iq6/zUZkjdBiHhdfki8OllMMnXRqszkmlwe7OKp/DWcQzxrXTBDgLytDoEDyL5BKQ8pRuHdRsGk
 GMpTqyeFNAqPTHf0gvHfMmnX9nIjMAJK/cKy8EfYoCkc9IZuqTLB6K0owQ32Tc7yDre5vUni30I
 Cvf6YDEd79iEa2JYMLzVHVK9HR0wvdfliAPEQ/1/tjAc6HxxJaAz8ecoZjmcpB4obeNDQpz8iPx
 d75Kz3dYua9vblA/o6TO+lN9vZJf+ZSfZNe/kVEs7BuUyJWPvK//9QXMv/1d911CapTAkkaPyNs
 LJLRZH7+ahQU/OpMkFA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfXw5yyHMVt3S1p
 rCrf+1LytJ9xC/Z/OqeyEuTCul2nazx3+nkTAnVdIMwsezLGK1PiRfBeshWKSxAVH6llBVOfRzQ
 12x3ziQmhZfSuudOA1faekabgk5xbt8=
X-Proofpoint-GUID: 9Q-_pcSuHwpPHrs14qEZWsvKXqKZQdX7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090036

On 12/8/26 11:01 AM, Zijun Hu wrote:
> Glymur CRD attaches Wi-Fi/BT via an M.2 Key E slot. Change the DT from
> the fixed "qcom,wcn7850-pmu" to "pcie-m2-e-connector" to match the board
> topology.
> 
> Assisted-by: Claude:claude-sonnet-5-5
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dts         |  1 +
>  arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi | 75 +++++++++++++++++++++++++
>  2 files changed, 76 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dts b/arch/arm64/boot/dts/qcom/glymur-crd.dts
> index 439838e8a27e..cb22a6c3e0a5 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dts
> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dts
> @@ -2,13 +2,14 @@
>  /*
>   * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>   */
>  
>  /dts-v1/;
>  
>  #include "glymur-cob.dtsi"
>  #include "glymur-crd.dtsi"
> +#include "glymur-m2-wifi-bt.dtsi"
>  
>  / {
>  	model = "Qualcomm Technologies, Inc. Glymur CRD";
>  	compatible = "qcom,glymur-crd", "qcom,glymur";
>  };
> diff --git a/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi b/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
> new file mode 100644
> index 000000000000..f1a689761993
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
> @@ -0,0 +1,75 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/*
> + * Glymur CRD and most of its derived boards attach Wi-Fi/BT through an M.2
> + * Key E slot. Switch the DT configuration from the fixed "qcom,wcn*-pmu" to
> + * the dedicated "pcie-m2-e-connector". Include this file if more types of
> + * M.2 cards may be attached.

I see why you'd want to do this, but let's just contain this to the
CRD DTSI, as deleting and rewriting nodes like this is very fragile
and the savings aren't great

Konrad
