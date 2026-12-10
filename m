Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884889;
	b=1EQl6ua4MGWgS7P/vQTcK/El32ha7I0jbW0cmABNc4YpKuOGkv1NBoykSg5m9txDjHcB
	 4dlL6XZspiahOLX3klePcErIo4uAcvCXrXNDYxJPfEZBIrb2lYFRQQFsMB0eXLS38ersj
	 G04R2IL40izc8a2ey1VvCtGA+tD64CSNoruPYoBWqrTx+wwomAWMNCimXk7paidBZ86Ag
	 meaq6mHillY5r+QtGAbyH2uGQe+k8+mvNGB/Dvc4lDwjCBzE81V49E77hRG4eBNYsMkbv
	 RKIhkuIyTzEH8rYT2IMX9W5ZTXXYXsz1OSHj78R3iG0MzC/NDfMJ5x6PNtBoAfRNPBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884889;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=;
	b=pfjOW8L3WdnaxN1mcgx7fFAJpnz5fhPkmbpodpxJksT7j2YmQSeqA72JgZuFGPSUYTCY
	 rEqmkHRCp2hxPKl5elWymuDqT8NR04KSw5IiMJGt3Nyi4ng6f1p5jG4bUNAbdT77ToGIw
	 87Fr79cLesB+yW25RWnxiK33j93dqeFGCrJPV6Ql75GZ48mAPma/Xk3fagqdz+EbpBP5t
	 K5SaapKgiSp58BkEanGjC3A2B9XwQVBi2DoyTHL+4A5Zs18A4AOAPEsQWX8HoTBGsGZPJ
	 k7PbgZyRzS8viiDyV9BFybzQMxL0+b6w+caAmjgiHurcxK62MPPpcWlJEjymkV56urg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T2EaxpSb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBvWjiKJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A24606A325
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A24606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T2EaxpSb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBvWjiKJ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6Hgpx1063050
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:41:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=; b=T2EaxpSb2iDWrAdr
	922cXE7iqdP3hMwf3tQqHaHCeo3EW3MYebrUnnZW20pCXtp/sonKjuK6SS4wWi3E
	UqOi9WLTFj2XztA/ZBt2fr8s7473EfZF9Xnvl2+jv5Ytzv1a+lze9ZPxVkPvmnMp
	lC7xVg2VmiUuhZTMZGK4yNKyDDtjP6xFnETJHy3BFdHglszo27SkidWtnSUzxamX
	VRRGijXymn1TtnKJRUb/SriVvoRs6IVbLG5Ebf58vrnBujqjNst4Iy2JNPASmmKO
	iNVpDhqBOrYt6fk1ZpbJ4L5Edx+r4qvFJ7gUuYYqk39SsuvFZ/dWYbfLW3K2j1uo
	84l7hQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqvh45-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:41:28 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b45655b428so2045241a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 22:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796884887; x=1797489687; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=;
        b=jBvWjiKJ5rSh1i4vUleKk0zt22Tcnb4Z4ruhUaTOW9YuEhe2yvJ+UaNL1EEhfuNGZz
         bjFTzC6LmpJoVX71YXcyadE8oGacd5bS/2NScjtwvjSJcLa4MzcIPrbwR6J893qxHvkH
         Bap5YZcMnfNFi8Tsyu9+1CO2PRPibDaVYbRuhPJRYGI9OifeWli/Z/gPt/Txp7PTsal6
         6Kve5U6PmYdcEpZHd0h962DF6iG+ws7005j5vDqSAfahoaUPDm3OysCnphbWdLHulgNi
         Ztz+1jXrb3LuQ4irwH1t88hidKWpJOELHyYu5KO/myUscffBhxH7w1H81glbsk7oqFKr
         lwKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796884887; x=1797489687;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=;
        b=MzrvRC5KxQsU/PSUxF5QBGYX/UP8Isg62XqBJqJDoCI6OY9cWFpdT+i3npkG+m/bmc
         ehxjgjS5NFvpeodHn2QXlFnXJPgPFyUtb5iIkMQiL6uEJJOrHb7jzxMXDJrypY0dYf3Y
         RyJTHsKdYMTMoMgKQE21baysIJl6/+x6ncjCOuJclsbGY4R3++IDOTLXubqptTzquqqj
         OgF/5udxNQriraPjcZJa7oKU86egy1k0RGr6cCXnGLKMOtpJdKHHIAUi74NbNRZjWBew
         W1dokOpnhcA2IGPHwopcqBLSeQ4J7NwCmG7Ck6//+yf1Ir3HWsyQz3huLEaMfFzKeGYn
         a/6g==
X-Gm-Message-State: AB4q+uGSF4DaujY2as4ZpKOZrHCXHH/huLFRVdshImpu4nVdAU/C7Hsc
	5U8LapEMXhZW153BlRPfHpx3Cpbb0lfNb28K0NMwOUlaXk5NTHXP3hmmAvM4QxEMiWsYlurWhHu
	j9Quksa78DKhQXQy/GGPmOQ7+R5lUXh1lAhla6otX24nn7OkfUt82LDDLUAwTCsJ5reGq
X-Gm-Gg: AZFdTZcy5UVNRIlJyjmk65nqL2a86TTZqcEv9fn0IiOdxwsI19DEGV7VIX8I89MTaUc
	Bq8m0zhnNmcZzIsTOvbuIhoZBqo3U12MstqZ7M8Tw9+IIK/T1tm7KtnTeqWaDq+aU18oX8KHJ6I
	Og/eKEj7Ah7dBf9xt0Fm4JD7vGUeHz6CCgidM95SdeMhK9nmNf6sYAIsz0i40d6oe3LIJumYlgn
	m+MKOjeczDqMhkMeopmcerO0aGmM/3WUEMZvSdV1Y9NGsSLwqvkP2hsJq9MO/D72sQCTxmOc/JW
	9bSZtU2BzcKEjlTYLk30ZiYMkpjFc8Iy6hp9Lf2U5cWU6hdneTrTpcmM4h07FhjryxlE8k6HvIB
	weeXRr5LVS6BKOmjlW6TYyH1GBkRfoeCEl0EUUcDZBX7vaqZzqDcsL55zYoBPP6sIY2H/NRoG9/
	Wg
X-Received: by 2002:a17:90b:4c0a:b0:3b3:c04e:4b74 with SMTP id 98e67ed59e1d1-3b86f35a6bcmr5715995a91.15.1796884886709;
        Wed, 09 Dec 2026 22:41:26 -0800 (PST)
X-Received: by 2002:a17:90b:4c0a:b0:3b3:c04e:4b74 with SMTP id 98e67ed59e1d1-3b86f35a6bcmr5715975a91.15.1796884886233;
        Wed, 09 Dec 2026 22:41:26 -0800 (PST)
Received: from [10.239.154.157] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb7aed95sm3214811b3a.25.2026.12.09.22.41.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:41:25 -0800 (PST)
Message-ID: <262e632f-dfe8-4504-b6da-3183d3a9c9b7@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:41:18 +0800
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
Subject: Re: [PATCH v3 2/4] leds: rgb: leds-qcom-lpg: Fix LED color balancing
 in HW pattern mode
To: Lee Jones <lee@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org
References: <20261122-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v3-0-f911edd40a31@oss.qualcomm.com>
 <20261122-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v3-2-f911edd40a31@oss.qualcomm.com>
 <179568561811.32537.12779758747288611716@kernel.org>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <179568561811.32537.12779758747288611716@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b1a4998 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=oKQXMmSqJLTsqkdCn-IA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNiBTYWx0ZWRfX0JKFxDgscb7U
 KUP9ztW0G+vrvcbyEdbpZT8Fm08KPGDFfrrkSQCAsUBwEIvuLw1KMEsn8q9ug9tuSVrLBXut4K3
 l/9Np5EdD+vK8eOHwLleANpD9bnjcL8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNiBTYWx0ZWRfX6JKqAcHYgbSP
 42TRTvE4Xbp5hzSPtqh4DxWirNARhbu3qz7dq0Lsc2f9tWN6lY8BVn8tkm0XX4kfLi2CgHhuzZc
 Mjh7SwJeXZnCVb71k5aCTqNYXl6MxEt0uyftiDmB6KIcibe2DkVArED+rGh4rg+ThzwNmLTSWYd
 JXTENeTNK+5DV+8vi928S4tblC0SbvnZlLvE1p+Cn8xOltNYPhCBi7XodkjspPK0axwgT1UR6fM
 hRmHy8hpa+PQ1Pm1fHoE5aWr1iA5ZO+GhKQlFoERQxGlUi4NZAmGRNkguveg/LLBoMb6rUiOzBc
 Y9krnsVtbI5sXEHfCRUaS9hiQuykADkIEphpJX1MP6utSYxCPc1816zh9eVzOb991SkhGDg8/Hs
 eCilsTzyx5RIL75qA2mqLlIWLaGHugnfRh8DE8QSZmZZqVC8luo8BmBW1WBJTXmjmhR7pk1OjUZ
 KwKCWIwFlZAvgFDC5Aw==
X-Proofpoint-ORIG-GUID: kFUrHIdc95JY5yW44cCYI7EZHxCLlWHG
X-Proofpoint-GUID: kFUrHIdc95JY5yW44cCYI7EZHxCLlWHG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100026



On 12/1/2026 10:24 PM, Lee Jones wrote:
>> +	for (i = 0; i < led->num_channels; i++) {
>> +		chan = led->channels[i];
>> +		ret = lpg_sdam_configure_triggers(chan, 0);
>> +		if (ret < 0)
> 
> As above, etc.
> 
> Below too:

I will change the rest except this one, lpg_sdam_configure_triggers(...)
function returns the result from nvmem_device_write() which returns the
number of bytes being written on success.

