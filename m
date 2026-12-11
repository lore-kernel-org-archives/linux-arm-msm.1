Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995658;
	b=NenV+/Ngrpli/Ode+8O27XDxG4jZXTK8tHOdUtvXATn0/wXy59hqPc7goI8M71XHVm2N
	 WKulnJZRxOdgwri6M5/LR+9HTAmUKkWGGmr9jyreDUGp+XS6Y2S5GV1fnGkBAYAno5wU5
	 0rKYcklytll0NYZbV/N4G6yEPqxRMbzyziBY4tcbsmp+qMbP4jVOERM14EI/bkqB0Quws
	 eK0nE74VXiVyQnBlPNpsDzDxPXJCXIhAvdco+y80e4qusyevES2w2Iz9gHoMsNZJ13+4I
	 i4cbRjKOJ28BBiciGWaUGEJ1P4spTUj2Mtabl7SzX5y5wMHfZ/RIM780P3X2h5lTZTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AZu2vfn0OdfeQshVvancVdDTTFj8KCqmTKHoivB6r5k=;
	b=vC/7M31V3QUxveSgzBp08RkgPFkXeTvTYubzfb7hgBwKvFNCdsRZSdEtmdlicveE7+kL
	 2eaA8+eBMX+eOghSLzE7b7aRW/LCkXBTfwoL0VYLbYt3OsdzFV8rDdvIymTUDZkUrSRT7
	 zQeJ4O1dApoocGgwTi0b3AaMVnqMaqONFMlv32GwSjBRIFju+jnYuXWnZVpVjILmlOKCX
	 5uRkoX9x54HdxAVafJjrWNgPyhP0w3PKX2wVHsKtg8ps+gwnsoOZsSGKWipIMqlP+qVPD
	 Xjzqtfg5kkXZ5xIJHnTe1F8jPKif/n1kgtP4lA/Thq/idy2uH6aVAU+yKkRx6qGJPOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kIfFhxoW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="RM/Xvm4V";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD37A606A6B6
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD37A606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kIfFhxoW;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RM/Xvm4V
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5F91483865
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:27:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AZu2vfn0OdfeQshVvancVdDTTFj8KCqmTKHoivB6r5k=; b=kIfFhxoWZgJLbuW1
	L6VJuTTfl4vfjwuzTS7x+yq1IderI5Sg4hMsMnGMsDXSaMt+BsmuvgFh0sZWYPnt
	/tVEce3YulCB1pXcvcArdNVOIycZ5FpPA6GZg3N8gAyIFUi4RbC7iW3y6Ecm12Qp
	is7S71HBcmeublLEAeIanYAo+2xj9hcrfaWK5nAgCeM9Eq1RQNwD6JNCk5QWw/KF
	NDilTC8g+qIe3yfgzSLjDfyiNAQsmOXZsB18hF+FKBJTIF8yCrcAPZLZRLkeuLQK
	aNyMQqk9e0iYl0iB3xr7aVVwGuuT9HTk0SXkoc+9RspMLyOC1T/yfxxg3vaPexbk
	IyP/qw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukheaw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:27:36 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d2d54356fso2632791cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796995656; x=1797600456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZu2vfn0OdfeQshVvancVdDTTFj8KCqmTKHoivB6r5k=;
        b=RM/Xvm4VMrAgywdQPo+DqWvcg1odyb11G0DQeQKkk732dA6+EGIAqkBTGjKBo8iqS7
         o3vJoUCQMb9NYPxvgTrqcVSPhxHYLBL3ItZ/mrWH3C1+hZHhX7/JbD0OR6JA0dWP7VYo
         7CwqpTrVnAkXkwcnzNFTDQaee4feiGw2mZOLcgFHjUTUMIUm5PXuoiQKmm9dqGuaHKzK
         3s4GOJ4d/LQiW0LLoHQk1CbjPG+N+EuT2YFM1R2VfezveYFcdahlC/RBWNigxN9qRo4s
         HzdOw0MEFzzvr7MBBw3Z+rL+x1I0MuZWR2O3LisRIW2/DcJyCl4jOLxeYTkYozqgnklO
         hS/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995656; x=1797600456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZu2vfn0OdfeQshVvancVdDTTFj8KCqmTKHoivB6r5k=;
        b=O2l4gnNmYx+hoH9ND7YsCkl6EjRbL4sby4Kf/6nR5mEqYz2P1PfHe2hGnFubovjZbs
         bJ5JilvJHeIcSVtZuIvKmqwLKgTbM4uQKRg7RUrT9QLk/dG9AaIryhN7TQ+oxvt47etp
         eJfYKeIDOYiN+9PutvQX8c3PpYk3tOimfGoRrIP64+Gj8u485zMtpMkQ7AlxPSvE3i9F
         4RKl2g3gNsGGCeSj2mvx5sAKkW54zzjtI6pwvM55EgZOTyxeh5u2i6dNWBDnva1Qfxez
         CevZOxDuSmK5E0IoSSVHZF91z4YlETudLufbORpENy7vhVqvjaaryOr3coGX2Lc0gSEd
         66Jg==
X-Forwarded-Encrypted: i=1; AL+hErFCFwDfy3EnQovbCUbhjaErgIbr664PEm6k2scOLdXaNhyiOLzz9Vhy/EUvx5QgOV/aW+v0hWSERStnp5XO@vger.kernel.org
X-Gm-Message-State: APuU4Z8YX0AABCAz+EvLyhsFN8tZqcADQdF1NhyQvoDQswBGE5RiM9w/
	XIS4ATw/y1R37+bwwaskoEZla1cnrIyWNp2xt/H9LX82+lLs9JfQOyNrvqf6MGNJFmsLTZONWo2
	ldxDoOHlBY853t76gOkIMnYi5no4yXQ0SaxaO95Uq+AtQFATVNRWiDWUBYYxebJ7aNwH/
X-Gm-Gg: AZFdTZcutzj7TKhqALKykr1ItD/QrFOfbfISH7bDekkuai3/vLPaTZ8SUDw0uoZrRL7
	5jfUC+Er/p8tV7GmHXvEXx7I+iETaNiKo8iOklWIg43EeIIJRBJ4iLT2gSwOmTZbFbUwH1Kxyaj
	FHU5FsBF2/DID1VX3nG/hm3ni1LTEO08kEKN2ef70S2OUhpUuyYPnaqHJDfZNzeeWF66TIuAG4u
	2RWWMJsTNlNWjMeOpSqwUWp/iL2KBPV3Kn0e9VgC51nJgdsY3E3CFizXDDGCUM6E0w8ndT7sR1F
	SZudY98t2YauJgqiKzRA0DNAPOWG71vVlD4RDVXVD6Fih+paCGMCI2Zf44TXSlRd+QueHsu9dpN
	hGwAS8zJz8IkrZDKO9MgyZ31ioTqxLFW+KVTST4lDMlWKDm2UnUyXJiwJmMlry/oyczXW5xA=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr16415461cf.1.1796995655710;
        Fri, 11 Dec 2026 05:27:35 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr16414911cf.1.1796995655073;
        Fri, 11 Dec 2026 05:27:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc65d3sm81816166b.73.2026.12.11.05.27.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:27:34 -0800 (PST)
Message-ID: <1d3414a8-d885-4b5d-8852-0db59172ca46@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:27:32 +0100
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
Subject: Re: [PATCH] i2c: qcom-geni: Allow minor deviation in clock rate for
 clock map selection
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Mukesh Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        andersson@kernel.org
Cc: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261126-i2c-rate-v1-1-6b8c5731077d@oss.qualcomm.com>
 <eeb651bf-a627-4442-b9de-da73f70c0e97@oss.qualcomm.com>
 <awkORIPhj/xiG2NA@hu-varada-blr.qualcomm.com>
 <dffada32-4630-488d-927b-e711f011c5ab@oss.qualcomm.com>
 <axkqbkK6APXddyou@hu-varada-blr.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <axkqbkK6APXddyou@hu-varada-blr.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: N8IHLEc2iwI_K1YzmVSnFyD_Lmz6MzHH
X-Proofpoint-ORIG-GUID: N8IHLEc2iwI_K1YzmVSnFyD_Lmz6MzHH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfX547mMFzEV9Ao
 j14iSDTKGrRp15mp54YUb7sHxdA0aNI0l+/EVUODF1MJGb4CxgibLwPUTDNkvfraEhMhQy2eQXQ
 ACYjbSww8O+hgw8fFRh5tMQjLZDgmoQ0J/qn/QK/nmp+uxRM/mlK38CjMftZvh4F+skO7IpPz/L
 7UFAzgYxhDAb0GAOBUeQmv4jJ+feQWcKjqmxw1Ff84ibE9MyXb9amIphK3nyQ8m7ZhHCO6CnXsj
 X9j9PswZRIcQrWhqZdU6hB2boUNkVTB6NfQub3BsjoSojXVRHJnAB/GaY8iUmziIwbb/dr0eAUv
 OffDMVG7YiRfBbqs4xZW5+ThRnLHjjQ3KcxNX5OamSB2koxl/nUwNGABH4/BMYD1XN+loMgbwHC
 SYC8Z0+jknSnYKP3O9G4gOG64wQ1Nz6jkYBLNCmFxhgmyq29AjhtISVInENxAlanWLRYFU4tTaQ
 4aATFoBejd1+lIsCyTg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfX1blAmFrUJmBp
 dsBWcG8XbMrTabLJInZcSITSeTTtqyLdJOcGQMhMYdndAV9HsRBWPSKL5p4c1pFRR5Q9touqQ1I
 F7o/reN7ggjruxobSuSdUqzUbzbvLFk=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bfa48 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=oxdbj0-VNip6i8DCBIMA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110053

On 12/9/26 11:16 AM, Varadarajan Narayanan wrote:
> On Wed, Dec 09, 2026 at 03:06:13PM +0530, Mukesh Savaliya wrote:
>>
>>
>> On 11/27/2026 10:29 AM, Varadarajan Narayanan wrote:
>>> On Fri, Nov 27, 2026 at 01:12:38AM +0530, Mukesh Savaliya wrote:
>>>>
>>>> On 11/26/2026 2:09 PM, Varadarajan Narayanan wrote:
>>>>> gi2c->se.clk rate is set to a value of 32MHz +/- delta by calc_rate().
>>>>> This results in the clock rate comparison against GENI_SE_CLK_32MHZ to
>>>>> fail, and the requested frequency is assumed as 19.2MHz.
>>>>>
>>>>> To avoid this allow for a +/- delta in the rate comparison.
>>>>
>>>> By How much ?
>>>
>>> In my case it was '1' (i.e. 31999999 Hz).
>>>
>> It should still pick up nearest one right ? which is 32MHz.
> 
> The clock API doesn't pick the rate. It calculates based on the input rate
> and dividers. In this case it is clk_rcg2_ops -> .recalc_rate ->
> clk_rcg2_recalc_rate -> __clk_rcg2_recalc_rate -> calc_rate. This API gets
> the divider values from the registers and does the calculation. Since these
> are handled as integers we get these kind of +/- delta.

I think 1 KHz is reasonable, downstream clock code uses that as a
safeguard in other places

Konrad
