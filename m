Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596732;
	b=exoaZ8+xdVm30ZEFheolBjNtSQltHuHjA+uPwg0T0hq/bJflk1whXi7leoZF1A3m+iqk
	 2FGGte59e6l3EWwH0DO4qF65dP80iwJ0HTs/cOswHRhLyJ871xDpEsU8tTv16wqOOn0wX
	 VhKt6QB2vfFLRm8AY/lOKyvIo1BBjVmKKU4HNuHuiJDJtUw4/p/4f//rzycP8NmAzU57o
	 SU1xJ+clWuoG+fsgsfp5IrW/wAUHV7ybbt/QB1Rrkhb/29xEEtCGtqFPyNBGuKQlF7gnM
	 S8fKVO5ea5XJtORN2upERZPHpx+z/Ue0+du670c1TPZAIe3NSmPb6ADtlBwl4zvwNrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596732;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FhcGdrU3AstJqJEmX/9XU0QCCI+ft6969nIxPm1DauI=;
	b=u+7lgneKO9jHjtYJCr1ucQutbVXYbJsdL+DrJ7DfELaHEx02okGjuPNLiPLuTUZ0rZHE
	 JBHLKdKRQ1g7DPXSYDf1KjSadyb/KoS61eTmhM0KUy4C7LJmjmMr84Wt3LaFhjFO0cDtZ
	 u1z+Ii1dA3OLjuggpFdjb7GxLNgipKO+vmsL6b+leavcv1x7YBlb/3XM0X+qqEERA4w0a
	 fEQRtUK4Miz0jugzI12VHEKY3R9g3G/M2KtBjlQHYJ9lV8oYWIxETnkTTLaP1tLrinkvG
	 RhjLCVOaHYoqxXF8TGrAg6pHcQNdmyHapj3U1m91DaJiENSlVF+3EfUfhbt+jK8HfIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQ2GwTgl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fehL44XM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 010FB606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 010FB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQ2GwTgl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fehL44XM
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftZ92075176
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:25:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FhcGdrU3AstJqJEmX/9XU0QCCI+ft6969nIxPm1DauI=; b=GQ2GwTgllR/sXdJF
	OlP+ToTZFgziJiwSkJWCt5Lk2KRRVdSx3f9oUz5MtKOOPdiZj/HwZTKScvBGqrAt
	j+KtIkITScTKt4SCPGphl8SARO+L6zlhOZtetbc4sPa6g3ZsIf8lL0pykzo4cgat
	fvrK1q87dKomBNW7L2vZlLxoSdyFb9wCVX6H/duJIlg3ZqOoWFvf7+/FOgf44gcD
	runXyuf2f1Tk1XP/QLWwpl8YY2GgYhbByQcrhf5xi6uQJ43c/bNfb25Pkc2n6rTg
	hTqYrn4zTrewLd7aQYyqfRRaIjY+ZJHwg0PtvqwChwYzxScWjbD+q9tBa19QZHxy
	wso7LA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5aab4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:25:31 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f37c94ceeso126737685a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797596730; x=1798201530; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FhcGdrU3AstJqJEmX/9XU0QCCI+ft6969nIxPm1DauI=;
        b=fehL44XMmTny054693QrmVrF5SAjSVgKfhDfMrodc7BU/V1NjrxpsSoV4R+x6TC+0d
         0He1jgjZMnRN6QQpEyK6Swv63WUYw0aYz9lcvkt4pChKUvS+5jjfZYu+H7T1hZxLTSMH
         6e6Sn4aXs76FxSztKhwrABh5meeIb8zq5IurxxdmANav2vY8p/fBzemeVbHuY2BqsXvO
         E363aUQSTQaTuZYGTxyu02lNenmaW5tOivkSe5QKBqL9lJ6dwS79wsD1QeVqMOihEFde
         6eIgdRzMekjfGrJdWwb+x8o8m+UQhZtQCXcXSLDxid57MntqIzvhFe4omceJTVyDpkLq
         4UeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596730; x=1798201530;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FhcGdrU3AstJqJEmX/9XU0QCCI+ft6969nIxPm1DauI=;
        b=hd+brJj91POJOaLMR0rfutwSZo7eG8shTAwELVsEHNg+vpnuaPc25kx9r4608vPJQ6
         OvBBwtMF5+xbzgC3IlUPS16O4YyBNlileTkQo1lKWS4YLffg5jRqV72uyj/ro2jqBfD8
         6UEFSmkbXysKZG1mLqA4MNspNLbUXt2EB+cEn3odT1sOm6MzLoYqa45C6e1eWj+EiAXX
         YKyybtshFj4ppVFxz++XsCZu7qWbDMsUVMl2uOI9vVJf5Q2o2hQS+pwOByJYpavu7bT+
         gSFsxWmFqvqzUyQaHLb3g2nVbbGHz1IyKwWtZF3luxNSotSFk7+SyZvkRQ3jr8Ejh5KH
         Vnmg==
X-Forwarded-Encrypted: i=1; AL+hErG85JiT2V3NNwr9IxloJgUD3pPC1Ru40A4wtzeZuVWwr0R/0uNVuUGqu6sG9I5KCjLgZFuYeBkJpu5mrNFF@vger.kernel.org
X-Gm-Message-State: AB4q+uHwovaOJdgXrSyD67g2uoa77t1MdfUVpe5sgR7H0PpEjoBDZxAw
	oG8vkyDs5wNSgeHRbWaNY5n2GwN6+/fzc2iAP0rDjULerkTAlCO4ZySOQY+JIH15fLZsEACrU99
	G20P6jqqBGnRjigZ3GTU6LRo0gyfeU9hgirLEZI8OY41Z1qbSY88lIoM96AjQHZRJ/VGY
X-Gm-Gg: AZFdTZfeo3jSHlBAvpCPSgZN5b/kci18vTEZz5KDKnCAv7ZQg3y0iQq8gIPGDAPwQRT
	3Qf2Bzd08FVhtmFL6oSeqBJADomUJ2NeMfDHL35vesXKrtrhc4fK33yLR884vQi6sSO+rUu5WXt
	LC8sMfWrHS2WbVjJ4CXsGvL2443Uf1BDlsel7I2TdYWX8gkLOqtQ9FJ5O1sSO3vm/70dttCkxjZ
	v9u5HOpW0z3i0b8OKGzoeEmv4TCeckMBzfNOQdX8gwUGpz12Gul3PI2RBLvS8wLCcAtyWBIN5PY
	/fX+bec3IeOBbqw1ZLqEvya8AgtTcWAdPJpEvWo+JomYWDeMsWzCsimlefM+CNOTGAR5F3zU85r
	SlFjOvc3WUsjlgbVBkGysr27PKSIU0v2j+lDIGd8Mbj3NggCM33qS0suYfdB5wrd6p2V9HrRFoN
	5JejxYA0/zA5nXzyA=
X-Received: by 2002:a05:620a:4001:b0:949:8fcb:5cc2 with SMTP id af79cd13be357-94e6cb8236fmr1225241185a.12.1797596730528;
        Fri, 18 Dec 2026 04:25:30 -0800 (PST)
X-Received: by 2002:a05:620a:4001:b0:949:8fcb:5cc2 with SMTP id af79cd13be357-94e6cb8236fmr1225238685a.12.1797596730126;
        Fri, 18 Dec 2026 04:25:30 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a2csm254910266b.36.2026.12.18.04.25.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:25:29 -0800 (PST)
Message-ID: <3c2db406-2910-4c65-9e7e-e75cca4d0ce7@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:25:27 +0200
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
Subject: Re: [PATCH v2 07/10] media: qcom: cam-icc: add the SA8775P data
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, djakov@kernel.org,
        bod@kernel.org, linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-8-atanas.filipov@oss.qualcomm.com>
 <66b06433-3463-4630-af91-db5ec9cc4bd4@oss.qualcomm.com>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <66b06433-3463-4630-af91-db5ec9cc4bd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX0JlsJOQtcR5m
 +rDTZK/2wAzBCZlOyBUIGNk/BN33qqL5PKGzpsckZrvB04aqnMi3nm0gxevaLFHSq+NBcf9MSNn
 9tqx0t9EvnORKSlTZbZGUyg+4NXriIknxiHpi0/KmAjXtzU/tSQNShYuw042weKguSeX9HFDv2m
 9vTlA8GRGVPNhMnzNtbk6gMareY6Xss/tXie4jRGKjPto5wNgk9C9Gc4rH4kXhhtO9p3dU0kmdL
 HWeKR168h9GnmyhVBWakfP2IDbwcs1lLxwEez3xJmpXuU8fBG7+w7hozH9ikZUpGczJ2id4y4jd
 wo8xSXRhw7EVFKzojAnQKvPRLB4mFnMoA0ez8nu6OhEqkNDKQmIQGIh8cT/Kp9HOxsjcZV0vWhJ
 VTGfW4tjZsKlw0eONCCxT6jYLxF1kUVel2afgojFpRtFO0Ot6Zyze0bYGL0T5Fu2xN+G5Yd8jPZ
 fmCtwv3f6udYmLC1gBQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX7j3/0CNGYldf
 ZaHJBIGdjyQpdqhBYX5mNvvqALUn6/duVCbYSWXr50B7ijXwjuguPUrQbfkk/n3ot/9QOf3xMFp
 IONkrAPfkS3+vvp/CTJ8oKqUhLBcKw8=
X-Proofpoint-ORIG-GUID: a6tXjrClAKrsdFXMbzzqj0BXIU-I_Wlf
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b25263b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=_dxAuWobT3OqyNlPcWcA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: a6tXjrClAKrsdFXMbzzqj0BXIU-I_Wlf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180049

On 12/16/2026 1:48 PM, Konrad Dybcio wrote:
> On 12/4/26 8:53 AM, Atanas Filipov wrote:
>> Add the SA8775P camera NoC nodes, MMCX and MXC rails, static QoS
>> settings and error interrupt sources. The port list, the rail levels
>> and the QoS values are taken from the downstream camera driver of this
>> SoC.
> 
> [...]
> 
> 
>> +#define SA8775P_RT0		0x6200
>> +#define SA8775P_RT1		0x6400
>> +#define SA8775P_RT2		0x6600
>> +#define SA8775P_NRT0		0x5c00
>> +#define SA8775P_NRT1		0x5e00
>> +#define SA8775P_NRT2		0x6000
> 
> I think it makes more sense to keep them sorted by address
> 
> Let's also match the names - 0x5e00 is NRT_1_NIU_SWID etc.
> 
> Konrad

Agreed. v3 will sort them by address and use the hardware names.
I will do the same for the other SoCs.

Thanks,
Atanas
