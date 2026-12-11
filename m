Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997491;
	b=CGlEKws7V+Yu8bW9EDAOjLWngx35Pgo7k0Xv0KOhZXPC7kV17KmQHGzLfONmQx8T/3fg
	 X4/Q674NK3zAUgvzttK/l0AIk2fHA3xpPYiMBdmAEG8CqgTZD4k7oalIOawd5w+fu35x3
	 i+8jp/B1pu11egQNLu79CD7XQOZysAeOb1jjYUygxzW2oCbug7J5D3JbCZAihew04TXnJ
	 Ietg+LPc+AY6d43CHXUgl3q2fmxqRwgoARjYfWxLpoUyOzXpby65GAsTgeZW/jnxuhyk6
	 nYOtx6k7ZAAtyoPOXXMsX0ChDOPY/k1WapSkOXnRdWYf5z4ybtfzSiXUyjpcnoD6NVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997491;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a9wMeYoN0PMyuQdAiFDhBePTxlnCVwagJvaUAiBrnDk=;
	b=1geVLCjYTDzu1WOFSTrGN4jlJ4P1KaoEWLNVnfTZc7A/oY9YAYJUNLBK1VKygUkYOYJI
	 CNLjVpVlIsblP2KPr6OXs4ACjglZkG17RrrSZpADGBedg9oOCaiBgTYeuvYOGRfjFFwKV
	 zsDCFV6y8Lwnh9Q3IY04A1V5p/5EQJDDPnBk1up/FFz6BRkRwVPZnT1rAgUQdabFf7wcr
	 k+AwAISyyuf1GdWMg8+YvIyZVzshsS3rRcSyLVCTFl3XbnaSZcBexWnFZsnKr3n2/gcA4
	 zI8kqLmwKLVImQWzuNO9FoYUIrgN3dRPslTcR32QFlP2ZpJpzd4ACXIOGmIu/shMeag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jdrYI0HK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CHMDpP0a;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F82606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jdrYI0HK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CHMDpP0a
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pYgJ3513093
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:58:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a9wMeYoN0PMyuQdAiFDhBePTxlnCVwagJvaUAiBrnDk=; b=jdrYI0HKD4+QFXhB
	ROcHLJ8sVugYMRjlPpAqqynYtq10dE9aEOA0xg+hnl4e0kR8f+qtbAGptvAkUe55
	ClVdGedYPbjI/963UMk74+lif5kCR3/Rxl3Eo0Vr1NxGmVOKeb+FdUykxxCHyH1t
	rFQsBudL7KYg+UQQ4paFWOS/SUA4bgfOaFVjnTt0ifkmJXsSbGDD9NlicVuHltGN
	Ez+P/72z3S4Fx+MgJUWMBq/ih8eI/4px/5Vxs4iCJvMFxnZQ70+zVkRrK9E7ClS5
	+9ThxEEMTQoFEY52CINg9xXCzLyzGadf7PlmT5Xz4jDsPSw3gU3SGRQ/8v7H47Fx
	O6dMfg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbgq1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:58:09 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d3ad11f50so2079031cf.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997488; x=1797602288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a9wMeYoN0PMyuQdAiFDhBePTxlnCVwagJvaUAiBrnDk=;
        b=CHMDpP0aYgrF8B0SSOZr8D/G5/k+QFKCMbDUM0lLeWWUt8QpRHEVzjGJn91Ss5T/H/
         v+SDllMu0XlgKLZmgzxxKDpbs+CYEhMxBGBnfRankwvJ89dfoAhyRsstOtN5NgU2CKtm
         FTd5rbiyqU7R0aRvc2Q1Ja9iDOu+FQvcwJ+n2C9fSHkPNnIghfLpRkDEOhWyiJk2tU/b
         PEAXrAFWMJfdrSWCUp2j2U5V8Mnic6Hut4/8F4Li7a79jyMq3URFnmIcy8ab204WuQaF
         mFvMUxxqO8WJV9byixPVu+qu0imGverkIIdqODNN8UTi43HScNG4lnP169hwP9g1szlA
         Oxkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997488; x=1797602288;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a9wMeYoN0PMyuQdAiFDhBePTxlnCVwagJvaUAiBrnDk=;
        b=wwR0nsEleKlZ7UsTAlFXY9mCXOmw5wITObTyviw4MMYRsonpwi/NwSI5eYmgMB3er5
         KoOjxmnY0LFiRpUaSOdOVUgczREB66ydoILkBwaxZ3pdpntBdkzdEbXvIA5mH303bojE
         HfxQwO+uZBWMI19T+vjkPWAMifdorw0vI1aCT9xisn1QrOEkDWfzJcCNgJIWTCORaB8b
         2NRYAw8b1XskLZLtzU/TMIZFLqIkL3wa4bcvPQ8DFiMLO141+vC2rMCYfxFIOFj2B8th
         T1FnPIIYR0jWRKinxyOPp953wbOBwxGTYCfoGQWelorWogrKUBuDVrWgj+TA/HU/hRil
         ou+w==
X-Forwarded-Encrypted: i=1; AL+hErGVIJows8dcG4wDHrixDXFNpA25y18mvccH1dtlIWlvL96fFbeNl8TL7vT+BTzrZHjTURock5izAyNNpvIp@vger.kernel.org
X-Gm-Message-State: APuU4Z9DqlqrJc//rfTPn/ckZaeIYzO7NT3xNRXL7vGXXacZvnvJZM6t
	J8UniAY2OVnnRVVIfbH0wrB7igzGE5YbF1xX4OQ0USso4Sg3gOi3D0Li4xHpYHGT6U/9zLpoPR0
	zdAJQjMYiHan5CZjTxZbBwReigNK3SGz/5JfkUj5P+n1O6Q07Z+lgjQ0sSxZ0nkDkTCi8
X-Gm-Gg: AZFdTZfuZ4yYo1LPlyQEEhIv0NYMI2VnioNkm1sfCtyAU2fMxdc/t15njlJE3g3azjw
	wlR4Ym42fgzWeEB/eCyfrNdRdaBPMnAzUlRoEtfPn109hQ7w176WlfzS2AsnKWFyszlqZB243sq
	JgVb3bLf8xyUcP2A7WajlOHb/L/3AArAFw/cLmGK6t7qigAn5mn3zRShrnb3qoiOLyNDuEMg3dV
	isxEaY4KSBWAx+wB45xSVBSBal3BDvBsVxr16uu03j6aIfbYOYYHJ9Yj66I+AY3KHAWsnsLESid
	VTdaXTWgVIXUzRdkEgT2AnoK3rKRvjgncbTvSDRGiXVP2WnF+GnsvDUVLh3g+Xul1SzbRiYu8L6
	YSQXVRj/hZKOCgrc/PIA+JW8Nahbmtf7mmUDjYhCVdNy38pg57LVCWkAgVhJpGN34ZWotuqA=
X-Received: by 2002:ac8:5f47:0:b0:55e:67e9:be7 with SMTP id d75a77b69052e-55e98e67d97mr65935851cf.0.1796997488268;
        Fri, 11 Dec 2026 05:58:08 -0800 (PST)
X-Received: by 2002:ac8:5f47:0:b0:55e:67e9:be7 with SMTP id d75a77b69052e-55e98e67d97mr65935191cf.0.1796997487730;
        Fri, 11 Dec 2026 05:58:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d098560bsm83581366b.43.2026.12.11.05.58.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:58:07 -0800 (PST)
Message-ID: <9520f895-a222-4f11-9c82-3afb64f8b714@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:58:03 +0100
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
Subject: Re: [PATCH 1/2] clk: qcom: camcc-sc8280xp: Add sentinels to post
 divider tables
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das
 <taniya.das@oss.qualcomm.com>,
        Melody Olvera
 <melody.olvera@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
References: <20261125213433.1438537-1-vladimir.zapolskiy@linaro.org>
 <20261125213433.1438537-2-vladimir.zapolskiy@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125213433.1438537-2-vladimir.zapolskiy@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: aYLf8aS4smSyvcI2JVsGRdbf8n4qwd6e
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c0171 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=q3b21Yqe-SLSUWmYFpsA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=kacYvNCVWA4VmyqE58fU:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: aYLf8aS4smSyvcI2JVsGRdbf8n4qwd6e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX4Qeu+L3FHTHu
 sq/creGIDamEeXJi1BOOMLx2RRqAQmlAKtl0xnSNO79X9urSX44Q5I0g7FUMwKJV+1RnJ4ZN6yr
 63mNNR/WlrefzBDa7f+dE3Jkqtt+C6YQYFRRO7Bjo2iD6ZJxb+OnWxrS8mD+7pcT7kTasQR2J8m
 /WdEcso7TSgDzny9j2/DNKd2zH03J3KzjC8zqLAl3GsACWSLGI0CQgF6/g6BZQr5DmTtFnoQODD
 ncU8sW3KgNrqpIaDR4yxfO71bGPjlcb6Tqi5h2NzL9LFH/IsfDKnvaS2bzafym7rdM/dYkFaE8l
 E+zkumVP5tlLSXsh9Y+X/3m5mcPM/a3029FKljTdsBxFDi4kR8TS92ueZvaEtgBlG6fSRot/Jwo
 cWMMgyLjAdYSWX+GCfBeZiC4GNgLBPrMC7AqPyhQFZf6s4kUpm/61qjCC3D4IPxVa2uyZjRXC/a
 5dvY2y7RhWQSFYRbtJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX+RrJtNBmcNBg
 ucNPudUnqMgt/FMsMQEQIjfe4RhtK1YT+WgAvu19WpPXFYzOO8JUBRBLJ6LgpSh8zU+/47tcZSQ
 HqRkV4m1Wh8djzN++KuaBjpoCabQIuQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

On 11/25/26 10:34 PM, Vladimir Zapolskiy wrote:
> The PLL post divider tables are passed to divider_determine_rate() from
> .determine_rate of clk_alpha_pll_postdiv_lucid_ops, and the generic
> clock divider helpers iterate over a table until they find an entry with
> a zero divider, however the tables are not terminated by an empty entry.
> 
> This may lead to the out-of-bounds access by setting a rate of a clock,
> which is supplied by a PLL post divider, for instance a rate change of
> IFE, BPS or IPE clocks propagates to camcc_pll{0,3,4,5,6}_out_even
> clocks, since the RCGs and post dividers have CLK_SET_RATE_PARENT flag.
> 
> Adding the missing sentinels to all post divider tables fixes the issue.
> 
> Fixes: ff93872a9c61 ("clk: qcom: camcc-sc8280xp: Add sc8280xp CAMCC")
> Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
