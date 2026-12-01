Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090433;
	b=fXfMF4RGp6zpODFXQlQHJBIXt4rIN9t9STKY4v+Ds493rvvvPrGh5WxTdzlIeuwmHdAn
	 um8RH3RhR6j+Y4ogFynSnFFuhmZW6bXRcOYliWHzh2w4SO7Lql7t/cY5VLbqNJ66ZZ8hg
	 ZzTLLj2Pwlr9Lz7BpxBSFutoxuIhbHUHGsM4x9I5wO9aViTgYqyfc+e+G5tvV6wdIrM62
	 aJGdGgLFtCelLpzJIIChcdrgpfXa5N449I5EugKjM9OA1y/OdP6btqlCj8Y11iwg9qQ+1
	 t0NzSpfDMNYpYHTYe0gZumf11tfKdo3U/X5smLZ1kukp50ONKLP5LQ5QN5jBNsiqKRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090433;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v0aE1m1RIg/nNsnLrGLejYFGLrkA8NYI2MjbeaugSCY=;
	b=er0eQUkcDV9BCcIt3WyMz/yWEr63TgUgg67Kfq51MJ6jMmlBB0b3EpAPW/KW5i3qLiDy
	 YgTpbEEuX3N6wLJS4Y2HzQ3AQsHa3Z5bGeu6rGi+LiDNIP/OGaNYg9z16sRz2Ud/Ans2m
	 NgrJLvwTVimvcsHyyZLo/ABsrDP/nwSDQO+GBnlN/q4n6mOBLCZ0mc2ecZ/HLaoORMAp9
	 crmAm7PDQ4c2qBzWTDd676hb3MUDvdK5crgB3AMz6LC3wivF4hRcem7P/NiUJRb2jdzcd
	 OkbdvIGuSlBtaR61Grso82SL4/qJyI99VUphVJXUMxsKzW18XhWkJ3H/aI5jP0yJ6UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NHamAQbh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=af6ryK0M;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE5D606A327
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 02:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE5D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NHamAQbh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=af6ryK0M
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10Z7gQ1718986
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 02:00:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v0aE1m1RIg/nNsnLrGLejYFGLrkA8NYI2MjbeaugSCY=; b=NHamAQbh/5iYRXuA
	3Xeur20826POQz4z+o/z5kKoZ0myNhIzN9UMP2j0vCqYXr4r4OFQghUfxfZ9JLh3
	AmH/B+SnRG+0dR7sdtcDuHhe2GN20u/cwNLeT2F78SuoLu88CTze4i6l9x+U7MC8
	IkSHEsGiUpj+3AFqNt/FMwN+n+bgGar+79M3Qctv5B3fqylC2TLDKOUL0ZdqLF/8
	66gdWKl2p+n18Fq14ck+6SVn/FcQebYM7eTx/UbAdEsKn/qn9QbziWQe2HQfYYvJ
	YXSQn4N0pVYlo8F6QKbgz1vjltOnQkNNnoSTae+VjPUwgyRHhNDGwr8Wi3czPqXS
	OzPc+Q==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphsyce-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 02:00:31 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b60129a46eso2817450b3a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 18:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796090430; x=1796695230; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v0aE1m1RIg/nNsnLrGLejYFGLrkA8NYI2MjbeaugSCY=;
        b=af6ryK0MaBvAeCNBJNvrwx0V4J/uvLFMEdkV/BBBReIWeCNm3JtkKgMqD3qgpfFURT
         z6VjNH/qERWrnxLtnOS5lOqkRHO3OqNvYTUz0T6YDuK4rL18dr706XsBZ9BGJffGuTYz
         abIYtDiZZbDB6GOPF8SIaASLd9uFCPma2havPtKG8YlTePQldTWq0lSf5cH5K762Wzyh
         y3phVVgUobyeC+n3XyalUn+shgt5JyoGP3BUyBfiHulkDRDB6G1v7gUoDpjjA8iCQY36
         TzCy8hRhZRc1oqR4veguyIuPNK628cIT4Q+oaFXEaP3A1e1HGB3kHwNuEt8/d33SRm9w
         HKew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090430; x=1796695230;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0aE1m1RIg/nNsnLrGLejYFGLrkA8NYI2MjbeaugSCY=;
        b=mXXNFfpxEtbv5hxJVeYJKPzF9nnoIoFXhuefledEV7NTmbOis2FezDTnTKmNjvqhws
         iNHhTk4XBdXANyCm4qLmAo0skDTLCfYGpCqZRD9n7pvCIKBkS2emMymfWl029HJ352Hl
         ZePT/WLibGnWSM7RddvvTTSh3iaFkQFTno78XvV1ePW5f5CQ3regASeyowg+sXNIGhwJ
         dTSPQIWmn6Y6f1SlGPnEJY0FaEtin68QMY+7Xw1GItN8JMI+eRlHo/f1+7CL27lEBToo
         MPoxo9uiE9aYadSguweU6KZmVhAHerLxwCsXxXiRdWZpTKx6VjgbpQI5sifMNj6sB4GQ
         5jCw==
X-Gm-Message-State: APuU4Z9vUUlChX8tgQihmcexx29eL03q2+xQ2JhvPUmdMSj0pI/ibI6E
	PenM1lPT7H6lzDI9lEP6iuiIJiPO36rujFTZGa4H2GYXyZ7rI+dM+YUNH6kJDgMlSmllTDOUvCw
	CI5kKblVPnrV26x/CCOt63NVx25dnGo3XC0CQ0XVFwADzSz3LeH3ouLXCFJuHk7bkYVuP
X-Gm-Gg: AZFdTZc0ytg4k9vYs8ceFOu7bXFWWN8Wkca4PCdXnJuJY+I0GjP9F8sq+OuNaNmfO84
	7P24Dh4ZC1srHwVF8bUn8pBrcF9iaEwyqP2u9/YIIw6Rl/GwOySVgIUj7IVSqGrOfB76Uq/Gwmu
	dulMh+BmwG2nIzqlR9rgzysDuURF5tANEuwrnPeIsB90nMS/6QZCimHOxXCmhuD4i2v0Q96Q/IY
	HdBCjGkTh9SGDawWszt96/b2nUr1JVtWGfXvJDoHHyx7AUS4JxA0KYMmFwAxjAQb/ux6ye8aDJy
	2d0L82w99V4qjigv1JxZlnIummKEX9aSbi0zPyc2NdjBpKybUeO8w9+dL8hjLOQwe14+yWSDYWl
	aPnWexsh1/pf5ZxOvXl9rZSNVCMusk99gBmslN2h+J5pvWqT3cvtG5KjMeuXxWbL7Z+wKHeeP6A
	zZI19NYwEFB24ZnFSkyckCiqX36nOl5eC039ZyePwK
X-Received: by 2002:a05:6a00:4299:b0:881:4b67:ffd with SMTP id d2e1a72fcca58-8c87bfa7f89mr35374739b3a.26.1796090430574;
        Mon, 30 Nov 2026 18:00:30 -0800 (PST)
X-Received: by 2002:a05:6a00:4299:b0:881:4b67:ffd with SMTP id d2e1a72fcca58-8c87bfa7f89mr35374670b3a.26.1796090429955;
        Mon, 30 Nov 2026 18:00:29 -0800 (PST)
Received: from [10.133.33.221] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c8707792e8sm19169081b3a.7.2026.11.30.18.00.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:00:29 -0800 (PST)
Message-ID: <bfd7899e-b975-4010-90b5-6035fb96178a@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:00:25 +0800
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: maili-mtp: Add WCN7850 WLAN
 support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261125-wlan-bt-v2-0-3ee862fec57a@oss.qualcomm.com>
 <20261125-wlan-bt-v2-1-3ee862fec57a@oss.qualcomm.com>
 <8ed56fbb-525d-4948-84cc-cde5196871da@oss.qualcomm.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <8ed56fbb-525d-4948-84cc-cde5196871da@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e2a3f cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=n7kn6OGyA54o-psXFsIA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: 2RWdqYGCP_gCMkwvT7RhFoWvtZkKZoPw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwNyBTYWx0ZWRfX5CLL3TBkZlzY
 ughukTVj4wWcKQ/VRUnWIN7NfXfPK2d+L8vbiT8RG6dcpcOMelNQHLlw5C+rFUdddLFWDIuoQlT
 2nJma988GuI8fXp7sK/xV9e6m5xaXsk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwNyBTYWx0ZWRfX42IZBIZUqG+J
 1gWT7x1oTWzcN33tLeAXlA9mxYgpxBwt7GO4Pps5SiUT4t5npmnZfLUuJQRT78CtS4tppt8rqeI
 Deh8PflHvLOTwoSUZyHHUVJaPfuBKZ6r9/3Owe+kv/5eUKrzinAc3+nW4+fw5Pbvd8rdPjzAZls
 fd7kT1Grsifjv6Y7bBkJIa9yCFwsx7UlRc/NIH1dDdjxRuzsvI8LdxPB5an2hEBX3S6uVFD0JOI
 o5lgyvABGNGnbrELxobJBo4lqw+V/trsT+7vSFdpXfWbaSxIf1a56K4MeKMUREnDFEe4tIMA0zB
 qejoXJhr+Z90nUQjnWxorVsih77tmoSrzDAuqzKpdzIn/aW4V4jGF/s7C4YbPKjntSVqr5ZTIg6
 UR8ooVvorWlHsUF44sJhutxxzAl3LHppc8jOjs6Ux2prtjS7jM1cp8Lu8OsUyeZbI1K5Bu5Vj9G
 oFjqmBCW1IUR2YYL43w==
X-Proofpoint-ORIG-GUID: 2RWdqYGCP_gCMkwvT7RhFoWvtZkKZoPw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010007



On 11/30/2026 8:33 PM, Konrad Dybcio wrote:
> On 11/25/26 11:02 AM, Yijie Yang wrote:
>> Enable WCN785x Wi-Fi on Maili MTP board.
>>
>> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
>> ---
> 
> [...]
> 
> 
>> +	wlan_en: wlan-en-state {
>> +		pins = "gpio7";
>> +		function = "normal";
>> +		input-disable;
>> +		output-enable;
>> +		output-low;
> 
> Drop output-low, the driver already sets the output state
Sure.
> 
> Konrad

-- 
Best Regards,
Yijie

