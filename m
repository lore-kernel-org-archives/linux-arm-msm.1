Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593488;
	b=hcispCK9YDM59qxJJe59ztSQQ6QPO7M3XVV6uQCYN1pl0cSNK6t6DtFL1M69+GQfTZuF
	 aFnvNJpHyPKB05ZJZdqnfce64nfnnKwlt5l9imTCglDSdUh8XmIJMaLP2SYeWTINJhETc
	 N//LF61PXdR373P4JLGsgVwB+ridzqB5572xp6t/6ncAWuynzyzIXOj+J9CWLfnU8KG7C
	 NPwSfrB1wWNyc3g+PBhwNhgoElkTMMPedYvcGN6Ss+NKJU+qAxU/YEIO0ZO/dfoW5HTcS
	 /Zzn8wzRLc0RUjEF8INtwNCF7V7EST8BIwTMFR2v3Vo4Xh8HHyWfXpZ9q2j1dbND9Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6uLLxCIxChZSNezhDBj1R9D0FNGC5OKggVAKAxALfvs=;
	b=wbyK08dwdFMnVCAzc8lf7sR50WZt1LhbrGuYY0hbA0/PRfsU0PKZ56FAyQa3odW/h/73
	 qls/BqbAyKPnXKCPn2xBXt0s48twIvh//Y4kucPJtj0e5O8PimkjiUEf6ZfX2cNXGDHrn
	 +wjGbRcwV4mM6gMWDNenijCln9xe4HYoAvgVO9GXjqo/4e5hFLqxwoHDtlnGKei6Hoyqa
	 ogurz294o3nH6m+niG2DT3fhpJFIbQeFpFkFN99cgoOSB5HScohKvkbq7vZvrRN1UB9G6
	 NqUrNZtPsJDiTjwFj2Vjt6uXeTjwDNboP3vsOqfFF/IaO6NhOESR4GI4xydJtdwL4og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TC2QxiqE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="T2rB6/pS";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430B4606A331
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 430B4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TC2QxiqE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T2rB6/pS
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QBC61837228
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:31:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6uLLxCIxChZSNezhDBj1R9D0FNGC5OKggVAKAxALfvs=; b=TC2QxiqENDrRt+uP
	NS4Qm1vmkeGvHqJzCk4TFk5dOJT+XtcqNrbIeA7Fj7gbmJSKNf28ytRiHY5k6KRt
	4SvH+CJf/bhH7BKlFtZ+uIniq3kAya1cwHbA+Lrf4DaDsyLIFIB9k7VP00ix+PWg
	Mr8mynUyDbzaa1jaNGbS1JoFZU0RfQfiuguyyb6h1LVwoVLzvlC9Ux8EHthUjWhq
	eXbsQbiKaTMzzxINEGhdRGV6kxUMHQC3JRU4HllT/wKPKEGh6wjc8uWXSB5rIwZV
	8bQCQnu3sOx5FaN7RuzMTJlwrnpQV1JMd0o8YYcjZGApsmHLpHBY42+wlStQt9c3
	mtYdxg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2bcv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:31:27 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f04d6b4736so90289e0c.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593486; x=1798198286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6uLLxCIxChZSNezhDBj1R9D0FNGC5OKggVAKAxALfvs=;
        b=T2rB6/pS5K8I3dBeHXxbHgW5tY8ErsAvg7R6SSdXUA+Ii7JdXVFy0CZzqYxahRqRKH
         tqmxCdqb8xDNAeqsEDHFns9OnIyI948OOrR84bzedIoSEc1xXmECMbzlXR2u7uIWz4Sf
         RWAxNv1lO0zQk/hjC2IxLEcuR00EcAVq+YpzazDj3OCZnVpyXdDS+XpnfJN5swUCjDLV
         DVJyKv9vDwOpn/FHr5yN5wOxD458VHh+YpGJvjUCN5l6J4v2bjUmEuozRh6dKKW9gx0g
         Rmf70OAJoPMp774gH32/fA5nX0gcM2cfXY8iLzi9eWz+Rv1Dbplax/8as9P5HTsInX56
         9PZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593486; x=1798198286;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6uLLxCIxChZSNezhDBj1R9D0FNGC5OKggVAKAxALfvs=;
        b=XeDZId/lpo0X5Sy33GSHgAj15sybsNbjP9xt5QGUhaOMrxxQIurvSqrwaAUf6KGJ0j
         iMkbzOHtpP6hlJctd4AJQhppiicoQrn9+LuONEdRIqSvFs5CVs/lcy1hAIGpyQr8Nv+2
         7bgTpqmUCOJRsL6qA8yb3t9zKcOdu2In+W0Cx/jKO3e0uEgydIlbecczVhhuvPYgDLi+
         QqYaXMG9fqqp6HAQRBEXKd5DMTifv+DUxXVOqYdnuDgfzQ5SONAT8Mq8q6JwShAB0DFa
         CU+1f/qtF1fgpBZ2woHUD3H2uHRUGgWXBmEl8Nz2yJASjgBCpUMMZUdGwjh++4Xx8DK1
         rM3w==
X-Forwarded-Encrypted: i=1; AL+hErEkyjCXTaGkBRSqJjZ6brRLQk/DQ+semwJq0S9wXS0fPXv79U0HQtZDVnnmvtzO+eIE5QG+voiC67pICpiS@vger.kernel.org
X-Gm-Message-State: AB4q+uHrstAPg7al8NL5Mk8M/ZLIw1wAnLuJk2KLGy5ziqwWq6u26cMT
	tAxboDaPa5NBcjVXiAh5/mUOZi4pEhWEQSFY0FfjbWMWmbY71ZxQyW4DPHa0obfMFdfl4qkUCT4
	/zXoYai/pMmguxRvAGW+RhJezXueGZ/VfjzzoFw3G0dmwIf4XN+5wjAdlMum1YY4F42Ii
X-Gm-Gg: AZFdTZes625pnUzYIV/a9jTy+sF5UZZpH0hxmEDKkCfkcUqi0sFyH5xJbskRGzWmnWY
	lSagvBGlgp8wTLjH+a1pxRfIFHm9Ch4w/Q3Zos3/uvEgeueGZ6zBT6CYZKFhqmFZkjDBLSY2SxD
	yfVWu2KwKopOl+NaTvqp62rWxaZB6qUWj1IG+NhTpYXiaWK++vDIEUDGefuHxo6YSR2Dp4Pdm4E
	n9BFunTQoYsQXZsDXweCFV52rDhs1b0lXGD3z+cqyol+3aFEi9NT9VIryEizr3u7bYssvA+ILB8
	+fgMhpcWVRu6Rpcu71N9ZJc/mBbMMv+TFEXa0pvicrF3MUsGZOBPEiC6DtDjIJYhY4z3O21W5zW
	QWQranTYdMatY8fSqun/ne9qa5wG+TjGkOpefVwl2aE+1wI1oPUm5ZmArgRYDzYb4PhF99/1wUz
	0y2lo8fg==
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2633713e0c.5.1797593486499;
        Fri, 18 Dec 2026 03:31:26 -0800 (PST)
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2633550e0c.5.1797593481165;
        Fri, 18 Dec 2026 03:31:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90815sm256837766b.17.2026.12.18.03.31.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:31:20 -0800 (PST)
Message-ID: <d7945d4c-650f-4e99-bd18-86f0dc7b3fe7@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:31:18 +0100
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
Subject: Re: [PATCH 00/11] media: iris: add SC7180 support
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b25198f cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=ZWXULbhTZP1F6FOqTKIA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX8EI5EA2FALUY
 M2OtU8y0RLmKR7/4PuVYL1TOGBHB6kGVs17T6an2YD/57vtIbUWYo6zwHMY80pAcvBQLpLbhdUx
 LySyKc+1IScd6F2QyhGgCt3G/kXhyZ2ISLNPGH1eFKcje4ZWY77llx69/NbDztI84ddyOA9+5TJ
 R6Z888VEVq+bs6UtoU+rC6qjxT2zRigia38PVSdaxijsldVKPHy3nrkv4/2NLaxt7+v+dWK3g3W
 H7+7kQfycXJNvasl/vGpV3PQPjP1xfDR3CcpjRl8TtXn20OWiULldTqBMDN1T5ROta8VOWEWSy4
 OnwEj0SNF32vLLnJfGqFqCVZ7lplpCMkVCxEjPj+feLwpIsnSWyK+NGuQIZPXs53xVSWky86Qkv
 Hfzkkb3AqRgi8yJ4ecWVyTXK6cnDY5JM193rSsTE0vAqwXXqw34jNMzca5Ld70+Z+M5Krj+nWcw
 lMYmL7as8CxN6Uz6KKA==
X-Proofpoint-ORIG-GUID: abcwCbp_M3r_pC5qZN1kn9cWxuSxy2ZF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX8VBdFODbRR3C
 JrjXU+yZ8meuencUDi3gF0nUSArod+o0sOgWeab8uNKHzy/xee7g6JJdM6T4BvpBeRxP/FOqLpw
 kzgur796cWW8o+qfhp3ZslU9LSinDoE=
X-Proofpoint-GUID: abcwCbp_M3r_pC5qZN1kn9cWxuSxy2ZF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180045

On 12/18/26 12:26 PM, Dmitry Baryshkov wrote:
> The SC7180 (and QCS615, which uses it as a fallback) video core is an
> AR50, so far handled by the venus driver. Add it to iris: VPU ops for
> the AR50 register layout, platform data for the HFI 4xx firmware
> (qcom/venus-5.4/venus.mbn), and booting that firmware without TrustZone,
> which the trogdor Chromebooks need. Venus stops probing these devices
> when iris is enabled.

[...]

> On SDM845 (RB3, with the DNM patches) the series was tested with both
> the venus-5.2 firmware (VIDEO.VE.5.2-00023) and a venus-5.4 one
> (VIDEO.VE.5.4-00064), which the RB3 boots fine. v4l2-compliance passes
> on both the decoder and the encoder with either firmware:

If that's any useful, my sdm845 phone uses 5.2:

QC_IMAGE_VERSION_STRING=VIDEO.VE.5.2-00051-PROD-1

Konrad
