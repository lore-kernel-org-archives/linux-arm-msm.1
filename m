Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428673;
	b=fDLR37B8kdxUqsGBqsAjFbG7cR003Dv/WyHGuEpK9dteUF7OfJwtLm4DfCAT0XNzqYNk
	 7oIjm3vC0HiUQIqIYx+7Pm/EUp/FOJy31h5awoaQDgOwYORTpkHidqQvMHgfRh+mZAAg2
	 nESX6EnYskuuyGm7h17HD2Creehyd479QaesI4zI+3BRgAjNVoQOtvm3oQ4XFTHR73lr0
	 hPqSp1DRpX1flYOt5TuG43C+2EpJJbqHZLmtgEvn6M9Uueg+8WDAJBdRjaYc6Sy19Bi/W
	 VD3jnIH+gzerIy9EyvHxBML6myyhq+kn6Drf5u/b/G3EGpHloW0JYlBDy6DIvgRgztA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428673;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0yoM0n/bVxTAXeSlsxaOfBOooODQG6qnZTnZMj59FH0=;
	b=RGG0bQeCZrUBYeX7HjWUp1J79EHzdlIfeEXqU6F/0wE53craIByOLJDeYp7gimJvXFFw
	 ZDwSsjR1pq39xQ6fN3EtrK/KLHWO/GqS8GRsMKv891M7mS8Op8MbpIo/Xja52ls6H71af
	 o9tl6GK6XKmKHEMOhx0YRh0JhUaXwcF0IPXCJqMMQHq8GAxXBFeeHiQg11pTqPFD2BJ/P
	 rLyPJ93Zxg3Z4hBs46oG3HTo7ym2EULKurclV5GeJN5ccbDaJEH1KoPPLxCHTdlDUgDwx
	 4FoZSwnmohdF8WhCYrL5X91lzLFlnPKOh9ISvyO0HCEDtkx0QSMJjznOOu5BjPP5B5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UE+gx35Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="LPhJiQ/C";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E61606A326
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3E61606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UE+gx35Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LPhJiQ/C
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEbo3506338
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:44:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0yoM0n/bVxTAXeSlsxaOfBOooODQG6qnZTnZMj59FH0=; b=UE+gx35Yp6JAIzuq
	Wd+j59sM+TZN7XljCC4E5SYCSQiw/z1H4lXwmLrF+wMoQyFARMYKl6YMwOVbgI14
	LsF6bs7OSjj7xDb4lIBgUdBVUQaOnFxoqG3y0cpcNftf60JZJbpPPATcBK85BMWC
	EXajtEdDGCuWAkXQWlWs/5UbKw0UN0uZePx6g9tI+zCezqewS5x+chKvfQ7hRIFy
	o8yp5r5BOEFmvFSmCkv5qWfl2+YhI1jW/lvG5bFo4U1P4AtNQlpyUvIEmsPOlEVw
	ada6VpAbhjX7AKVt7dQs25p4EqBIkcpjgxxkk5ohOfeRSzW6ILJDhkBb5yYn69Mz
	4ukM/w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7u7bp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:44:31 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9539f7f9fso97878a91.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428671; x=1798033471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0yoM0n/bVxTAXeSlsxaOfBOooODQG6qnZTnZMj59FH0=;
        b=LPhJiQ/C24ZSWJ+/CuJ492KbHe6PKxsVsWcPRy/JJyB46zlwOHKcD654ioK1sNr+j0
         0yOK36huasxIr0zQBnaq8U6HteFBfhdrWzDu8dcFwnlj5CrPMty8de7U7KUqFlukNWuf
         0+YCA2i29PIYN40Kg83+uS1KclGAWs09D3cEFWlY8q91vW1pCsKCfEMtHlBKr6NxyUdB
         lEncUDCNxoKnbgZRZg8BDoHDOQNTk3TVi3kHKIiecuDPzLjD/6wZqj3UlNG4tYFDFOTO
         KqPBoS0DmMkog+ftUIu3YGL0m0BfMVrB1Ji8FWVrF5eIHn1rJXjWUl4tKmwmwnyro9wF
         vFJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428671; x=1798033471;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0yoM0n/bVxTAXeSlsxaOfBOooODQG6qnZTnZMj59FH0=;
        b=iCpFhjrmZoeh/jSWqCG/10QvcyADX2lsGlRhI8Vfq6AAOndQUGTUDGU9Y5DRIp4RWG
         lnU7dfIpcvRH+2loEl9Bkh6OQ+NMM01J/ca8JzaUnu4UcNEo+HeZDlMwL4ZFeAueehBw
         ngZA9RG6XEfD3pBmDrQlJ8jSwFcyX3/nVJnkVrXcb7ehrrKDyni67IHFH2YZ3lmj55lI
         vxaMJXv17wKFglfzfAMXou+0tDxYeIv7XTceJxD01P71lH8Ig9/QxhACN2dMSaBhPS1n
         BipKDJg9KXYAuCXuCxbUsARv5A4P4DoWNZeCF6pIpK6bAMn7wNdf/lApfLBhkrwrQEd6
         q0iQ==
X-Gm-Message-State: AB4q+uGlbX+XvQNNqxVryV3vTdKYiP/U3F7/SKLbv2gtdNweC0Unb+tM
	2xJ3gBo8Z6LhipYuHyrVJo2u0ynPLwjfZoRBCYnYzFvvjUlqfQ1AS6R4bTXPYupdC13qsYqz3xM
	YGmu9awrpCY6xMmaq8acvR3XCHsyCt8Sb/WFPYVdHy5G+u9Cz4HCsJmgNjedoHsUDeANp
X-Gm-Gg: AZFdTZdDsNGfKwyz1LbNVffjg0U2NYUd49CV8GVQR110EsWbCyUuqVxguvk+Qv4ImSy
	HhB0mvOpqBaXSZ24ndwxd9tVsNFt7yoED6/DWFkyW8YHVWwF5/Y7JOpSMH84nwylKKJnD7sCAif
	uEH2YPaAD5TA07I+viDFiYX7jOLHjKU7WZWukQ+oky7YyAgHdNCbCnvrJQfxfqNUH4jfQIBaUFA
	xmjVCK1+Ar5+y/FCkpVhEeVsthzW5ejd7sz752/2qeXJNG24NTuR+u3GWBuzSUR3pUjtqH6T+hG
	5FFpMTSKmkGEWHTfpQSF9LfOOQ24N5BOcSSQRgD5Ta5gVxNAP7KUzwFig8+SGdsbVhmNcttsE3D
	T3Z/U04r/qrR9qX1EfUyKimPvX+WfbsFXo3oWEpXZ/55dhMkdnmMkV6ylP4rrEeyTHhpL+B99Fy
	PJ1aFJS0gWRpyewmRItmoaz/KYaf2rB6M2b3woIGVCqTs9KawFGvPaU4AyhE79Kv7YVE90a/Dxy
	9I=
X-Received: by 2002:a17:90b:530d:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3b945f06b34mr4693483a91.2.1797428670474;
        Wed, 16 Dec 2026 05:44:30 -0800 (PST)
X-Received: by 2002:a17:90b:530d:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3b945f06b34mr4693440a91.2.1797428669915;
        Wed, 16 Dec 2026 05:44:29 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm5363493b3a.10.2026.12.16.05.44.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:44:29 -0800 (PST)
Message-ID: <ebddc0b9-5f9b-4da5-8af8-df2f047ca936@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:14:24 +0530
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
Subject: Re: [PATCH 5/7] arm64: dts: qcom: monaco: Move platform resources
 into monaco-embedded.dtsi
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
 <20261216-monaco-gearvm-dts-v1-5-39a5230075c0@oss.qualcomm.com>
 <6334389b-225e-4346-9375-1c273831c3b8@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <6334389b-225e-4346-9375-1c273831c3b8@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX1l8qs8Xq6BaB
 +7JyUueU8dwi3KNivNYNBYKikDA26wn4eb0QckJIjxcZ+Lf+6+dwPsB5s7PM75dABCxWGiWA79C
 J9NlA9grIZE5H6SwLZw4HbgJM8BeIL3QzDw1R1IE9Omh2L3htY34NFRjRHVbBzP1FMvIvAi6hZx
 nZb7cjdjdvtKKNP5sQpjaSO7HHZ/MwqaeRlMzl5wUn5a9JNZU+KmLAjy4RJfbLCmgk2dtt+sCmd
 f/6OrcxRkbaAw2VvGehZzg2VXwbyYdFDdwgnJY47Hu1HyNKgKlYovaTNU7LS/GeXGktFh4r7Rl1
 28P3AZOOoKK/4NSwKnsO4VO3jTuAFrk8HZappUyZCBrFgYT2Tw7dTLLoPBNHA3RUGMJxzu2KWrC
 gKZD8zEc5qPee1stV6OEj/jSVZbfc2UR6Vpn5VGv3nLrMX3jG6PEmF+olIoLpsbchCedoKAvVf6
 mqguj4Xcjk6Tq8FDSZQ==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2295bf cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=QMLQDsPoGNfF-5m4kqcA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX6t6vwJrIz6GT
 ksP00z52xdATBCPHkXUBJYrYDcy3V5ZAI1qFqc7X7fxigoWAaxgP/BYvzi7Nf06T53gUoA1ECBM
 9DZJTUSSzd6WUY8Hg0B6c9eiU2i9rE0=
X-Proofpoint-ORIG-GUID: tcvwsFW1WPMvdFK7KGb2i06Bnn_Ii7Mb
X-Proofpoint-GUID: tcvwsFW1WPMvdFK7KGb2i06Bnn_Ii7Mb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054



On 12/16/2026 1:32 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:49, Ninad Naik wrote:
>> monaco.dtsi is going to be the base device tree shared by both Monaco
>> variants. Platform resources such as clocks, regulators, interconnects,
>> pinctrls and PHYs are managed by the operating system only on the
>> Embedded variant, so move them into monaco-embedded.dtsi.
>>
>> Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/monaco-embedded.dtsi | 2458 +++++++++++++++++++++++++
>>  arch/arm64/boot/dts/qcom/monaco.dtsi          | 2208 +---------------------
>>  2 files changed, 2461 insertions(+), 2205 deletions(-)
>>
> 
> Srsly, what is happening here!?!?
> 
This moves out of monaco.dtsi what Linux manages only on QCS8300, such
as the clock controllers, interconnect providers, OPP tables and PHYs,
and the clocks, power-domains, interconnects, resets and pinctrl
properties of the devices. On SA7255P Linux does not manage these (the
firmware does, over SCMI), so the shared monaco.dtsi must not have
them.

For example, the UFS controller:

Before this patch:

 +------------------------------------------+
 | monaco.dtsi                              |
 | +--------------------------------------+ |
 | | ufs_mem_hc: ufs@1d84000              | |
 | |   compatible, reg, interrupts,       | |  <- stay in monaco.dtsi
 | |   iommus, status = "disabled";       | |
 | |                                      | |
 | |   clocks, freq-table-hz, resets,     | |  <- move to
 | |   power-domains, required-opps,      | |     monaco-embedded.dtsi
 | |   phys, interconnects, qcom,ice      | |
 | +--------------------------------------+ |
 +------------------------------------------+

After the series:

         +----------------------------------------------+
         | monaco.dtsi (common to QCS8300 and SA7255P)  |
         | +------------------------------------------+ |
         | | ufs_mem_hc: ufs@1d84000                  | |
         | |   compatible, reg, interrupts,           | |
         | |   iommus, status = "disabled";           | |
         | +------------------------------------------+ |
         +----------------------------------------------+
                  ^                                   ^
                  | #include                          | #include
 +--------------------------------+  +--------------------------------+
 | monaco-embedded.dtsi (QCS8300) |  | monaco-gearvm.dtsi (SA7255P)   |
 | +----------------------------+ |  | +----------------------------+ |
 | | &ufs_mem_hc                | |  | | &ufs_mem_hc                | |
 | |   clocks, freq-table-hz,   | |  | |   compatible =             | |
 | |   resets, power-domains,   | |  | |    "qcom,sa7255p-ufshc",   | |
 | |   required-opps, phys,     | |  | |    "qcom,sa8255p-ufshc";   | |
 | |   interconnects, qcom,ice  | |  | |   power-domains =          | |
 | +----------------------------+ |  | |    <&scmi3_pd 0>;          | |
 |                                |  | +----------------------------+ |
 +--------------------------------+  +--------------------------------+
                  ^                                   ^
                  | #include                          | #include
 +--------------------------------+  +--------------------------------+
 | qcs8300-ride.dts,              |  | monaco-sa7255p-ride.dts        |
 | monaco-evk.dts,                |  | +----------------------------+ |
 | monaco-ac-evk.dts              |  | | &ufs_mem_hc                | |
 | +----------------------------+ |  | |   status = "okay";         | |
 | | &ufs_mem_hc                | |  | +----------------------------+ |
 | |   reset-gpios, supplies,   | |  |                                |
 | |   status = "okay";         | |  |                                |
 | +----------------------------+ |  |                                |
 +--------------------------------+  +--------------------------------+

monaco-gearvm.dtsi and the SA7255P board are added in 6/7 and 7/7.

It is a pure move: in the 11 existing DTBs that include monaco.dtsi,
all nodes and properties stay the same, apart from phandle numbers,
node order and three new symbols for the labels added to the bwmon
nodes, which monaco-embedded.dtsi extends.

Thanks,
Ninad
> Best regards,
> Krzysztof

