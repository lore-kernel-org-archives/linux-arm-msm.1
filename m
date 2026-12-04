Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363564;
	b=yVoHvzY2tlcjJ0syM6HJGQ7x4BIh5aLcroJAvotB/dEmZzupFkq+njCuioaMXd9ESdhk
	 OjqoqxkkBtyn93NuhfJLwcud8hT8aSEf+7UsWMlGHYtk7yuJJnRl6n00APEEKWLspfkcd
	 eok0Oqq0VNwMR7V8tIHMEe3tx5BzXieyMyjVWRUVbXVaxDItuPWK0FaN6A2oBtO5djaX5
	 q6VloL9YJuPtjoF3Q6seMHCzqdTVUjdoWZu5MlRQLnj9IHuBqE4Vvde4Hu1hr1D1GTyxQ
	 NsfosqwhYgGZ+QPDweDYba9CBh9eGqrbzCe3x+MOcS9xSVOs/XI54CFg0ZnhUVAdYuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363564;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VvFd/cp1dA5HHetn31OSMQQLZ4+afvPa9cXzj9AW0so=;
	b=INcC2YdnI29cM5YA52CR9RbXeiezJCu70BWlzM1+RJbLDgxj+rYet7A9w4ogbNS7j2mT
	 Xoixtxdt4GP8hf2mpXoUtNaULY47TS4uqhwN6VtEBVHuwN/pb72ITTQ775Y6zlIXncSdY
	 XiMkQuvEpwlcjEbkPSCcLEQmUoJwG3i55NkLDWEWACHpb0u7EeigIbaDXVl+UISrieeV2
	 qE1Oh1KZ4+Akt0s2GvAwzMuz0Wc5h/hCrCm0dfFtveBkW8JnoyviCHTLBO/whD2CQPVhh
	 KCfdc9O4X1Fc4HTZHxUpsC9jHvR5xTa6InBy0b4jcgNnHkQTRKa96N1eVq4RoBxJ9LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JFtUd4Sp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aj1EXUpb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E575606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 05:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E575606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JFtUd4Sp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aj1EXUpb
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45IRYA1541399
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 05:52:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VvFd/cp1dA5HHetn31OSMQQLZ4+afvPa9cXzj9AW0so=; b=JFtUd4SpN5U7+J1y
	93RkHqh54dsIpPtpHlfODCmdd5fsgcl9LIieTz1t+5ZDgyS7wHvEHb+EL6gHEb6D
	rUyT93vLg935Xk56tQYKEfY2D034ITGx40za/GB7OlLeJJfPQRszOLD0IK9R0Jd5
	0EmbidJadvV75q9VB1AxhBr6y656LZtsav1/scJQ0agnKgXqioZdx9j0O8vi0zVS
	0wrWVLxJaFXFrjzM9m2Py5FEMEQ9hVKDVthHBLsCsvX9o5D+jxOeliQJSTaW+Y5X
	WanTULnb8dkyBrBfg3YlGtMjkvA5+OUbsUrdl9ZLnzbeEgqTV5+jOnvHFTWt+FUw
	y8IBnQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8ng3th-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 05:52:43 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso500426a91.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 21:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363562; x=1796968362; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VvFd/cp1dA5HHetn31OSMQQLZ4+afvPa9cXzj9AW0so=;
        b=Aj1EXUpbBYbptLzNmea1VCzF/6aauoHDivz/NuPLIaCIiydg0TBN7Oc03vakilYCtY
         IWwRraewVjZDZpMAn+l9iSOb/GhyUu2fZt1XZUbtz2jE6NHbFXAJVLOYE8BnzrG0fhlu
         XX2CZwCfTsuVtGns1EW6xIGN8IJgM6HsjkVuTLAMsdWbPfzUj8OiXGA+1CDiJOlkiLN9
         3I6x97MkLaWbmjy5hx3s1FQlJ9K2vVsxQ5FdQ589TatdKyV7XhrjXyuSEjWBlKFMnQED
         0/mt1PvuqeSlobhbEom1VpbgpkHck9/HzUoCwwtFAHDBqDEZjDEddrabBqsJc4VdSdip
         sTVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363562; x=1796968362;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VvFd/cp1dA5HHetn31OSMQQLZ4+afvPa9cXzj9AW0so=;
        b=R4kbEl6XjW9irHmuT4poci3T5Pe23oCAfeIKC+VQTBr5FBttyr2rbGCEKrKxDqxt7z
         YWqRX09G8VVKCi/1UJ7evWApv+Wb3afDq0PclbhQKZUomXTXN8/KLHNSb/VQQdnpaFnQ
         LEa7Ea2/5a08XbN/8oeUZ7mHn0iKHy+noOU6+guP947AEEPynNHvvyoXCMC7zw1j3sFH
         dICj4om33BB1VElyKVBHAabwI+MvNeupltkEFRdZrc8Oc9fhBXYj4tUmpzGujBXYcMTl
         Pb+79CCc7TZVTR7tnVb08EmHkI8XFtNB84vFT+vKmx6HXxwmLwYLWKQD1MKOmM2IsNzi
         8HmQ==
X-Forwarded-Encrypted: i=1; AL+hErGHi+hcJ5EyRQJWfgeKNNw198/iFwlYKViHl35zKZdrHN8XibiCESuOQ4Z3j8JjyzYMdbSsTrigSE120MDq@vger.kernel.org
X-Gm-Message-State: APuU4Z8l7lHAt2idpa8Oq9mFTEuMkY75swh9U8anzKusNSO0cAwACznP
	3K4q84qX5VawQsnXPFAvdLrT7Dbdl00Q1q5tkeJF3TaZyoSIPeYgb+L0797ML3OyqOCDryfeG3f
	R0IvRtskpk59cfcPgcc+rjQ6dkfdhpP5FsbgBPCzp4YpvlBGFin02qN1cBjUENkbOSJCS
X-Gm-Gg: AZFdTZfXaDucu+Hc5JTS3bbo8hTIgJtysoV4gsCwG4sKG0Ss4yVGy9nc1ZAsbS4fDtv
	aXMTK/MARtbb66wnAe4ibLEOUAXFMYj8y/rA803EhHp8K/CrrxoRTA/CjKogUPLyOx1COyqyobo
	LfBNLTveALMjk/SwSsyDvLf7D9jPRMDzAi7mS8xBkh4XGGRQJUlkWGywxo7+D7szxxT0ashG6Bc
	3nh7q+OjnTzk7jVLOkqraaY2glOAdv/XNE8Am0srz8pN6tb6nFob/8yUIqZUS861HjLF3ktbcXB
	tccggHPAYf5J8ClBkQeHLJDYHpGyZXlt0jdc/z22nePlbrsRLLaoku3fBnUKA3uVB79feHLgSt6
	49TpTYkflFWF61GiKFzt9as2p3TqKY/2kQdNwjWh6bGq606RgMtQNJkripUJZz+d+7AF9vlZW8r
	VE9JYNGWE=
X-Received: by 2002:a17:90b:3909:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b5e063ee26mr756717a91.24.1796363561422;
        Thu, 03 Dec 2026 21:52:41 -0800 (PST)
X-Received: by 2002:a17:90b:3909:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b5e063ee26mr756688a91.24.1796363560911;
        Thu, 03 Dec 2026 21:52:40 -0800 (PST)
Received: from [192.168.1.102] ([157.48.129.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm2019164a91.14.2026.12.03.21.52.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 21:52:40 -0800 (PST)
Message-ID: <ee30c110-b91c-4f09-83e4-8e0d327b596a@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 11:22:32 +0530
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
Subject: Re: [PATCH v5 0/7] mfd: qcom-pm8008: Add support for PM8010 over I2C
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>
References: <20261116-pm8010_i2c_support-v5-0-5626ba17c0fb@oss.qualcomm.com>
 <20261202165724.GO43081@kernel.org>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <20261202165724.GO43081@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: cMJMF13J3G5WxuB_HhJoVcATVzYx64mc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfXwx40I2qs3imp
 zs0wJXX6hHKHu3HcGOGKgH0vDo8RxAFWnMJ0c2eJM8t4aY17YqW4Harn4tAijU2qEOBUglsVpFb
 Hk80OKp2MfuN53C6S7AdiDP67JXt4T8=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12552b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fBJvoH9xoVUJs2kXBR+3hA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ZT4s7uTawWzJdlgTruIA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX6JmoevYYPyzU
 aIO2qwOm0DwpHpnXlBYbtqG0zxqrtrP1wpZ0f4ZuZ4Fy/9RBTFe1/wR88Hx+2jAvxJQDc8c/fd+
 HUYX0ZXS5g7IhHpFLbM1JztM8r+fLAismEFiB8+m6Tk/QPy282LA7MLNM5Bolkze6CNHFJbuiIY
 x0BfELmYBjQEp4JNj5mG66lX8KSy03cNxpOfvs6QQTz+KVYNsX5+bnItCQ3pKinme1CVNm628jT
 FlyH8uKILBNuGnss12pjxYT/XQpbBBUlEz0gtRhPKRZKQ6AA0sxlwWbAac88DvHibgTxx213why
 t+zlX71N35ga29de5ea0oGjf+8f2od+T7RE4z93cKIqNIKxrSzSM4bkR7WKfJkVKlf8lvkDIHNN
 PlLah7EUBM11ovU/swJbQilnN1QtEyWD4XHKsc7/f2ZLhmebeanwQKqLlsj8OdwlAzP6sgbdjHh
 G3M7TUWOQTW2ZmPZy3w==
X-Proofpoint-GUID: cMJMF13J3G5WxuB_HhJoVcATVzYx64mc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040023

Hi Lee,

On 12/2/2026 10:27 PM, Lee Jones wrote:
> On Mon, 16 Nov 2026, Jishnu Prakash wrote:
> 
>> PM8010 is the next generation PMIC following PM8008 and has similar
>> functionality, providing 7 LDOs that power camera sensors and associated
>> hardware, with some differences from PM8008 LDOs. The series also adds
>> support for skipping interrupt configurations which is needed to support
>> SoCs where the PMIC's interrupt pin is grounded, such as Glymur.
> 
> 4-7 do not apply to for-mfd-next.
> 
> Please rebase onto it directly or -next.

I have pushed the next patch series, now rebased to for-mfd-next:
https://lore.kernel.org/all/20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com/.

Please note that patches 4-7 of the previous series are now
5-8 in the latest series as I had to add one binding patch in the
middle to address a suggestion from Mark. I have confirmed that
patch 1 followed by patches 5-8 also apply cleanly on for-mfd-next,
so you should be able to apply this combination. The only change
I have made in these patches is to fix one merge conflict in
"mfd: qcom-pm8008: Add PM8010 support".

Thanks,
Jishnu

> 

