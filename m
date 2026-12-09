Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820333;
	b=i7QzgtsVH0MvkaZuWCm0OSmokiTOxuVaTzeRKRKqStWRyzHepfedOmkkPnYKUZeSOV/H
	 BpukWytfaiCA1/qARIXQYIUnpfG/Ec9kdruazyUDJGOVJmFSQVBJlG810kiOt+/uD34Nq
	 NniWAj/NE1T+xDoTHXu9Kh6rbRHQhBPjL4PspA3EwTMSUgAUpdzn6K1SRE4FglxBzUW65
	 in2mNKBawgw+GPZugXH0TZLiDblgHKi8SO/5vTRriQBDmDFT6AahcpX/v7HlBCqWo7KcE
	 hA+SCZHHOderYTN1i4MScRXyf1wgpnyoLFhyI2ZNFcrjTlkyq1/5gG2xmYjOU9gF84Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820333;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zn1DInwtk5AlNN3Mxe6U62eU8Yb6GsUyECLWC2RVfMQ=;
	b=uvkJWFRiS0Wfzfeffy78Zdkf65+LTyX8ukpCAehH4XkRQ/b95+/oF3FApPbfkDHn24hV
	 kRpKkAVJ60nOyvYZyRPs+AcxcGZNz2isTlgkVhpiznckAUgiNoF5PVhFTQMbfCOT2HQbl
	 +WCWEUzdTvzYW/+Ym/bkoWLbJONou4dSqM+M9PlEa7jzF/zQ8vgUJA8Rud0AKVv+W1Vze
	 8eAnmvYzKckQHjPRZkhof7Bjdq4u5sNw1aG210Ze1vBQy6ndZBQFrwITC86gEGPao8jZ4
	 htaSAwu1Emsi3NdJiRxnzSopXgzD17ZZUXiNpla5W6ZJl+zmTWLAqpvp9GS9IOXebLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cC4FAKKH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SajE315l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80950606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 12:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80950606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cC4FAKKH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SajE315l
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASRNl2324725
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 12:45:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zn1DInwtk5AlNN3Mxe6U62eU8Yb6GsUyECLWC2RVfMQ=; b=cC4FAKKH68uogC+f
	pwH3garGWIRWkonJoxWp7ZL/w8wWLMoQZEIEublmujkeJ12xxh1uAXBat3VAolof
	AYJGwvUeb3iX5nJ481K1i+hJaINwl+oqfC/E+XtKgJAkBLt5TiEfBllw9PMkLUQY
	AITQ/mkUJjm7ZhRzPpi7etxkggVhUuR0UguL+78ZkcXFqyJvBi3asEnF8wUQ6NmD
	W61fY+5aKBXV9zd+QPkNlHXuJk3/9wkT1qZROhRUFTKaeQ72JSesYKt6LQqBiE3h
	ej4AxdakWarfN8ZOJ6OFKdxbqtnqOTpRk54soN1ex/JlrMDYFdWc0c4zVOlL0YRw
	8tDjAg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amhaf8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 12:45:26 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53657d237ddso1703331cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 04:45:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796820326; x=1797425126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zn1DInwtk5AlNN3Mxe6U62eU8Yb6GsUyECLWC2RVfMQ=;
        b=SajE315leCNLCRmQRhgnyZlaPV8+ghjVJOwF3GXf0FP+IM0Y8ueSz8gZD4cXt9QkCp
         67E1RxPqUSTJl3CT3BXw/VHwDdTYA+J43tL0908hB5EzrcHWyii3IDCQMxsLbbvlfTD1
         NoPxwhrliVvnuo9ED73ZF/oxZSRer1cFpIZXSqaQXGdc1K6CEHsfUP8AvyxcetbyYVs1
         o68ltyEkL8LCxSuKbPuZGlxBZmbYusnhQo7fbUUWSCyowZ2M3N6NWp2/9VpN4F5hklFx
         D5RQ4NLU8opgzbwaRGa5SN+HJSb+8HR3dc6kakbeujcx7rN55oRylx6fAw5F4eMSE6Vj
         rMLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820326; x=1797425126;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zn1DInwtk5AlNN3Mxe6U62eU8Yb6GsUyECLWC2RVfMQ=;
        b=zZvxB56kpMdQX89xLYdWc/zA1PMyQTbtSNIdMKnfcMWOLyMiZOYymXhRhg1VByFJJ9
         xqDs9k0LvuVIiewvoRld9yvW7VCmvJcwrSJ3yuQMqwg4JQxjDGeBKplpNo/rlEXU8DSv
         qfGJ6CKofEFIb9IQrkCNwwX7IjNMwzh1nr9oHADg+hqjkoSsYwsqQEyzWm+27AsYwZiA
         n7w4SqYDCOrPUF++hYJ5iNcOgOf//8bwDplu6l7/TDVeJ67ZrGF2FNtUu7qzk0HBPFaa
         rEc68aavlVuXyUAYsFeM5OtsPPEMSOSBb7RLBPQlUrg3DGdcalDOaX3ZGFSNTcwXyY+e
         pLHw==
X-Forwarded-Encrypted: i=1; AL+hErFZ8baEZf0/M+aIJ5JncnmookdrjQfPcL01Z2gU2KgZOz8EqiXxcCLowcIrQrJTvgaSDMCaEIinL5NbgThK@vger.kernel.org
X-Gm-Message-State: APuU4Z/9ehxXUQ0/G3ZxlYamhd8/AhdZPegbunjHZrrW1MKkc9H5Qq7X
	erWzVSVlHtEOUKpyZ9xnq6PR74y6IPZCcSljs6BxcUfUfZInIpOkIKcfQ0dCPivh+j1aeM/Bxnv
	xKzNIntCoDKz8rv8kpRu7ufMs8RWjar5Y1IaVpqd676u7qzoACNa+2mwxPKqYXDBrFgB2vd91Ma
	Ul
X-Gm-Gg: AZFdTZc5+ANS1/+GbybtyV95Uqa0DnBZxE88yceinV/NySSBalPF8ydf2gjqpEuwlcB
	7rri3ht2Iz1QCotm4xsNN5K+TF8lZB57gOEblqhLOuHejcAqPUkR4hLMv5ExszMmpNgx9saSg8b
	NATz7QqGEQqyCo3AG4wwykNdmOXF+A6voMsIWUQX0Adh3GgatlIT6JdxPODd9ljCPEF7QfowL+Q
	3RX+OB7z6EVrwdvc0ooHl2XxWLsFBvNVFY8/SGxiMewgtmDzUjGVjQoNOQ5Q/puucGv935zZ89M
	owV75KUay9ZXia3wFdAIkURjJqWUxoGpFwx/vN75roEWjrlMnh1ZsWzabXw6fcDVBE00EiVOPa6
	SLgp+Sim5Ft8paHrTqk9GEfeNDNDJMaK56eG5P8SiZSKctyEXIErY7dJmLyXrhzhJlTW94Q==
X-Received: by 2002:a05:622b:288:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e85095619mr14792981cf.5.1796820325734;
        Wed, 09 Dec 2026 04:45:25 -0800 (PST)
X-Received: by 2002:a05:622b:288:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e85095619mr14792031cf.5.1796820324972;
        Wed, 09 Dec 2026 04:45:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7a18sm76788166b.29.2026.12.09.04.45.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:45:24 -0800 (PST)
Message-ID: <5e8179fd-1e03-4194-965c-4de60de06cac@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 13:45:21 +0100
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
Subject: Re: [PATCH v2 2/2] phy: qcom: edp: update v8 power-on programming
 sequence
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Christian Cortner <ccortner@gmail.com>,
        Burke Cates <burke.cates@gmail.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org
References: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
 <20261207-glymur-edp-phy-v2-2-8248f71f56d2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-glymur-edp-phy-v2-2-8248f71f56d2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: gOkuVwMMGhmXGeLcR1jSPUBIrFuvLSSd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfX72uvpeRKE4HC
 OpP9C+PreI5iT24Uc6ctD+nWvGhjaREvmQcK1YSwg39+HX3pNCUN0RsyAtIbFWJRlhSR4fxg2xb
 Zr4u9ddizD3KaGKwaowYaZdQTGgEQqJ81gyxAlLYaq88KYOpe1jOVJeoFwkZzggkfVgQ+AmKjTC
 e1CMVssfr31g5iI0eACzeQShi36MuFT5gkhgFaA02SNkMyqNAIUVEnwdW0/Ya8BnVABNVQrZhmV
 ij6brWTOJLKZiDWv417RNByZOwA6W9orXy3d2sLF4aaKZkwKp2UMMqT1A0g8y1iPpCYQykQ7V8L
 x/m/ZOCS0E34DPIbVlR6l0KVf1OLDQwaGDplxEUdWBVFuFX5nRFIkCDC8F5NR4v4DBdAfyerXT/
 xTYwWRgHZpR4+r98wFqoe9HHM1HW4C3Pg8AZaYM7I6NonrDEGE/faWTkF02xyZWVBxyWNVvQlS0
 I97QTpeSg1ia2rYepyA==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b194d66 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ult-92pueTGnnnJdnFcA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: gOkuVwMMGhmXGeLcR1jSPUBIrFuvLSSd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfX5BiO7+s5qroe
 s/G5OiQRLtzBedNeim02/Mw3nIUoZRjYjNEqFd5j4EvKbltc7Y/iBPtPpk3YWvcTZkXNn4TpbIj
 DPnPKAH5wElg5CY16D/ENQHMkW6Jm1A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090047

On 12/7/26 8:57 PM, Bjorn Andersson wrote:
> While the introduction of the v8 programming sequence brought functional
> eDP support for the 4-lane 8.1Gbps case, it doesn't entirely match the
> documented sequences from the programming guide. Further 5.4Gbps,
> 2.7Gbps and 1.62Gbps, and 2-lane support are both incorrect and
> non-functional.

This driver could use some further eye-time, but it's also required
to work, so..

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com> # Glymur ASUS Zenbook A16

Konrad
