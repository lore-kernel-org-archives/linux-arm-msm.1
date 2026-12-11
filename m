Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004865;
	b=JpW0+GLky7DDiPy0Q0GF5WpMk1VjVWEshouyht9Tw0lv7wC37bIM03o0WAfb0CMvG5Ej
	 gQO6KDWx7h2B5qiFaoOom8Ye6mi4Y//Jk/T9zrIDnIAf/TOy74GUs20YfDryIu9A4cLwg
	 4xI/a+KhdArirZrolWlofcOso6E6v5eh23OE0KI6AVDzCsGOsaiSEEeUtsQ81iTIK3sIR
	 Miz2FDcbgZXq0pZ9PHMStm6LOfBgCp8ry8RK8BuJ83lPf0q5yl0T7AqOWEJiqz4i+fIAv
	 fLdzTYVCJJHpYT2cyQzKWNRPrGk4DaFcwPOHPJotsQNl45Kmz3klvjPaFlPxPTutF8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004865;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ncjp/TXevi9eO2/HS301q+JtX1mofJ7GAT84cI/hi58=;
	b=2Svuc8JIT0hRRdvKGeqrhZQrvqhpUJ1e2bOEuLfV6chGCyXY/hwYTZ0U+wylokMNunuT
	 GIVFuFEnOo8sSRuqjceM++/Q+iIHfg/8SdM7IKVg3FeUEGIhFQR/7f8EyJLNddJXS0ZNq
	 FtOE+lCe5xWjZ3PpGCgqLWXzxvX/IGbM8zcr02bJSh5rpd1vFOK3cQV4EontFltCPM+ES
	 S9CDv5BJqrLBwKmGmplfMJ0YiBshw9BlQo5Ui95bYiRxF8JFFeM/nOSJxcIPsuIS6Pr4s
	 OAq0rLTZGqJ8CO6vkCzF0sLG3LmH0v4LMIjJDPFl0c573jctVTPHKJZaNPjKo6Jaiwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsRNlKLJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g1gS2VVY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC29E606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC29E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsRNlKLJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g1gS2VVY
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvisc3932346
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:01:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ncjp/TXevi9eO2/HS301q+JtX1mofJ7GAT84cI/hi58=; b=OsRNlKLJICQNtsXu
	T3HBruqpGsmZ/+qrqJWjj8ZijMHRJn+//p+s9i2uRQd7YmYRdlYbC4DUt8N8WjoO
	CG8bIEJhUkO0gwx2ujTe4H7kGMEXRyVKsCal3uc4B2MYLziXAXLui4BqC25zkeCf
	/GkJGe7KkEg6R3xwFxakeEgStd+EiZya8G1u0W4odzR86ndGrXb37/+ykXP6jdqd
	89pAzkmivat6gJDEZthICL4bdb4Zpms3QDNZA4recg2AhU/biLoTHwkOKutWzl+3
	nqBd8yGohJZ91apPU4BGtdmrhcjXutJEkUMKFlTE8GhkWUz0ChxuPQiBd0WOb+mj
	KjkUjA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgkd7raux-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:01:03 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495a4540f2so5829685a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797004862; x=1797609662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ncjp/TXevi9eO2/HS301q+JtX1mofJ7GAT84cI/hi58=;
        b=g1gS2VVY8QK/dFm6DJTFJxEUYriWsq9WbcktQFRxAbzNRBS2YcuuY+M/3KeWZwQ3xd
         tVtMZq3An7PCI5Nfr7bEhaxPQs5B+J7zXOLayBj6HdURF5bNTfN9yurbVq2ouV4QHKlE
         8DIEnXFEkkB/lFTmPGPwocTuS8kcDSL8e5flTAhIPD30G1vaSVdAOntx5KvWVx4mTNYZ
         OuBf5rp3WCDvBSs8k7EqqMVDquaEZi299eV+sU7giMlj54fmXyEr4veSYFivJciXocxw
         iX6jnMuC+qHaX2QvkB9dfsKBgj6J93ZG+Zh0YJQWTsiV+zfOVWWWHuPH5J36M5fyzTz7
         JmVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004862; x=1797609662;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ncjp/TXevi9eO2/HS301q+JtX1mofJ7GAT84cI/hi58=;
        b=xEveaDwhIZug7mbtJIFiuj36oZxqFDBB6FsvruaUfmYC2oh5PUz15BcJ2icF1xLZjI
         rd+86VRDTFCbJeVBeu1YsXAJwCSQu2F2JLA/a2sZoyMzpADgVgnXqbbQ+qIaqpxdxsYF
         bIV7K5i9KKclnsl48PbmumSefU4h9NG5hc0hj6sZAq5QEl1UTgD06y00tmgWqn1XsSkB
         /JG34Ly9p49m9yHDqNf/IGu/Qj1SCzsWDYf04HFgo9pxThL+8QaFBuCLqdSJO/InJJES
         Okx9AtQF98duO+xgOmqJmg102D+rvneHWyse+BRGbqAKU4fr7qPWV8k2JtXxqiYPcqqM
         0U8g==
X-Forwarded-Encrypted: i=1; AL+hErFSd2/9T8HDJHjzSkBqzPwMA2dNJ/IPig5dRebygq0GW5rdO2EJqvTgtXratWDqfi4eLwm4ex2jCxK9D7FP@vger.kernel.org
X-Gm-Message-State: APuU4Z/kvvMKsRLLdHFHkXrUsTbPT9ee2puzoc2yBSp/p4Ag9bmZK181
	UVaOr01imI70V59ILkuOQdGBGLhnD5uhJc3ejNIlIbJn4hBbgte6G/kFxFayaN+4NDCbZK67MHG
	BSTuHfjH/8+jhBgv7v4jr5MtSnTkWUv0xEp22/SneR9J1Wf9OTmXGRwTw6VFAnhk4yNR6
X-Gm-Gg: AZFdTZcXZaQhyz2feSgSF1NxdU2/21kRGuKXYo09DfMgJuB85MOALQZ8CKfIOISnx2f
	uBIkUxxmygFQmFS4hkqJWxqhCRqg/GGFrmP48c7/Z0TSXifZOeq3P3Nmk7uk52KjgJmn9mTkiBC
	3UhIuwBveyFRku2PRBusC6Bkmlrv9m5PKpmdq6scHk07Z8sQwyWFhf9fZP+mNwON8AT7B3NzrPg
	h0dAYerpDGggjHsI1dgT9i/1WVOSY9UmzQOUYZHvIBk1DMfgK3CRdU+6xM+FhYahEL2NvTxVS3R
	JhDW0t2X6hRTRjKi4Y9AOXLD+Umu3TdKYGUMsZIT5vUFKft8CqwIpiBfAOhpL6XcLQ25waFhpa2
	6jnfmW6DWwL/acoYct8B4nOtRtlY/B/pGqkcm/idBMfEblUdzfkae9/vn7myDqiM+YQey1as=
X-Received: by 2002:a05:620a:668f:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ae6ee3257mr416707685a.5.1797004862142;
        Fri, 11 Dec 2026 08:01:02 -0800 (PST)
X-Received: by 2002:a05:620a:668f:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ae6ee3257mr416661285a.5.1797004858620;
        Fri, 11 Dec 2026 08:00:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc65e6sm95348266b.72.2026.12.11.08.00.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:00:57 -0800 (PST)
Message-ID: <4c592ccf-1842-48e8-8f3f-e5c65402377d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:00:54 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sm6125: Add CPU idle states
To: Majid Hajiheidari <majidhhdri@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Roman Linev <admin@mswin.me>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261125215550.1834075-1-majidhhdri@gmail.com>
 <20261125215550.1834075-3-majidhhdri@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125215550.1834075-3-majidhhdri@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfXx5k4m7i9ofYT
 DIYmqAJ7A64stb4tU7a13pNxdoOgUtLf0Psrw6RYQdOeLtMqu3xTPguYD7ktWFVoVoXF7AUaP1o
 1Ft8ZKmzxOh9dg5nY+0Wq7m4zoobGIM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX/oI3MfBurZIG
 L7KHKNNRbDeGF6YWRBnBIm2Nur+cKGx9wBEHMUcgKZPQyd6A4YFdf6F1YulWstIkZgs9juxAL1b
 YHoONPN4fF9Aldh8NKL0yQICEOCDQXNzNjqL/W5Cg2xUEfv3yqUjnQvJqt5qrL6KghQb4pIM2+l
 1AxFZuZohN193QGTnmCUKaQRRU5z6ITEWdB6JDBecm4Iqmg0TFQ1d9Mu0UBhVg2HCSoxn9i31P9
 rWb0n0u9orZk1mXsfxJ8eZupcF1jxCXq1IDnW6KfHXpzY55joayRu5Oz86qN3xKLdN3DLXDuCnY
 uhpLXa0YEYqjRql8FtZwnN/tKM1fk6wyCbuofo7mrE3THyUiN3gL3wa0lPp/Uu3gaXzFNfc1Rax
 wCfZb84Bkx4/yFeDVae8elbJt0BzUsPkPPukJ5a9U4dfSZJ56iZmRbNRdys+K63q+LTBB9+srTc
 rtuNyFf0of4CVbexvbQ==
X-Proofpoint-GUID: Qn0HgJrxmPMEZy9_kWESfoZX9iDcmZ9_
X-Proofpoint-ORIG-GUID: Qn0HgJrxmPMEZy9_kWESfoZX9iDcmZ9_
X-Authority-Analysis: v=2.4 cv=MJf1C8Zl c=1 sm=1 tr=0 ts=6b1c1e3f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=IIRzOrr3bYH70qOWrVEA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=mxCLXI9J2Rxn9BLtpMwc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 suspectscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110063

On 11/25/26 10:55 PM, Majid Hajiheidari wrote:
> Add per-CPU power collapse states. The downstream "trinket" low power
> levels use exactly the SM6115 numbers (silver: entry 290 us, exit
> 376 us, min residency 1182 us; gold: 297/324/1110 us; PSCI CPU mode 3),
> so reuse them in platform-coordinated mode.
> 
> Cluster (domain) idle states are left for later; their PSCI parameters
> still need to be checked against the downstream levels.
> 
> Tested on a Xiaomi Mi A3: WFI and cpu-sleep-N-0 show up in cpuidle and
> the usage counters increase.
> 
> Signed-off-by: Majid Hajiheidari <majidhhdri@gmail.com>
> ---

You might want to add the remaining ones (you can ask an LLM to
translate trinket-pm.dtsi into arm states) in a follow-up

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
