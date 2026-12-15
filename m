Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326043;
	b=4MV9tmRa/FPvAWOdcbIiTKSEa2R7oAPVG6hruMXjFdRiG2fY4rkpq5LFIlc0qwqRk1B1
	 uKGXphkvK4f4r5DRTpJQ4XicKtZxXhbSeOt6+rMxJXFmQX6TCzWIk5mdPBL9Fp2y0n1+j
	 oYObC40JHintw4mWqx/0L9Ar+aoXSzjTZUKnUeGjkftGfdaJcenHTRch0fby8nobXHD8n
	 8t9t0i9zG7Gy7sZUUj6oAUM15TyqeVAn5PxRHsvhyj3LFDY6fgxzUJVLfC2MlH5nshFK1
	 HuNYsnuFE9bQKk4TJqxxXRA17L3bd7FNm5FP29r+FKh8nM/wsuX+VKHipIT140SbpMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326043;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=V8/X0Pb5ZqGkHq93DU2SJisaqa+IpumnPfs442FJ418=;
	b=mPsT7n99rk/5aqfeoGw/vDkOnsCO9t6QYAHX3pafNSqKY7A07E/8v37sg/I7RdrwNrqN
	 wkwHzecGT9ceK+IQ4pq0x433LrIvX0Pgragm7q9CtAWz5UC0k5b+LSxsANCtCW09BMbUb
	 DMIhbAgCMcGCYbUsokZNfoluX/b7QDWyVYsjvo24qzpePPqGpzCcVWTyjdfpPHTWyEdZE
	 Y5hUheQwbXWdT6shEGNKTjt+B/iddBu5cDtRIxebVtrY+Vb169z5ACvM0p2XUd61a+wOf
	 PRbiRlzOldmL+Ir861ZfdVwS0OkeIeC4lp3lMXs34slvcLCwqzYoE4/lXfsfPqOTApQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NC/e+mh3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gSQrzqII;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6C5606A339
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE6C5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NC/e+mh3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gSQrzqII
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53F5l144732
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:14:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V8/X0Pb5ZqGkHq93DU2SJisaqa+IpumnPfs442FJ418=; b=NC/e+mh31WqBJsfY
	QWkFYlMtO4im16ml5lsG8QiKhGtKHwz083N2QInHfMOGf9VcBIcgVjDCV1RGDFRL
	0xhx3HuOtmWPHmSBfEzX1sCV8MvOpRINbrnWwfdreFMRE0t/j7ocme5xSjMIg4zg
	DGMAFpt98c68FyItLT9BMskWqYmgv0f3onYOoZbnWDgSKvtMXr5YlSxOZAwsF6Rh
	OsTPJwGQDoW3OPTdv60wODh0rDvcKKwgeNtI/SlDs91lTLMDHCM/UISqOsIq9Ixb
	fKnMxrPv/UcHz1XBekJrlfxB/ZN3u4AF50NJrB64KUl8/1uuMTXmC30vEyNmydpx
	8S858w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mgxmd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:14:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so598371cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326041; x=1797930841; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V8/X0Pb5ZqGkHq93DU2SJisaqa+IpumnPfs442FJ418=;
        b=gSQrzqII9xLILuF21FpuO9q1Ekz6KJ+xjsmDOW4hV2jOT7FKB2Uzhh9dsGqkoVEtbl
         acRS1qxPXzOw3cB2I/QEr+JrjH7t1A/vfSyzVWgqjFYa233yB526DhGf1i5j6gLJb5aE
         O+vdT0aQ7uh9U/Pt4UdKewRg7zh+gWlDyfKJmVvvjEIVCFZ4RwgSFIWRclNge5MpuONe
         KJntVPZ6kva+vrfWSKXnIsiZZQH7qXRsD0IUErL/3cw15q3ScLWLoCIL2V51h91m2/b/
         Kk3Doms93mML3KkKXm9WaWbklxLGjHNPTmtOEPxeIOdQWOQY66UF0LEzD+mMSzc4rAyU
         gLGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326041; x=1797930841;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V8/X0Pb5ZqGkHq93DU2SJisaqa+IpumnPfs442FJ418=;
        b=NExKoCxwVfw7p1XZ9yjbrY1WFgfkHygHWpY6HPuHJeNZMf2rcpg/ExdbIR5MkLiqzX
         ar0vMNlKX5j6yBzVoA4bQWdCvJRll8bX2N66/hfGb1STgwlwAcvFlaNxRhYHeFNnCeeH
         ZVeFJz5RyrN/FeJtX4IiCB1hy6k+gPkw/SRELgUXnsYU1Zp4ggaxA00UOrwmzeDfDC1M
         +azAHkkGjmoGq7z42v5V+Di8h0jbW0srzKinPoFc1irmwM/eJiAUcnkFXcYq1Yo1hqV5
         chu18VgzfFLHXG3S/WPHKqn29Mj03julMAM6mbePjSWP9eWT0FRX+lxPuIcAxcxpLYat
         fxxQ==
X-Forwarded-Encrypted: i=1; AL+hErGDH9NfvcgRcRRwAYQwX3Ykos+CWUoImraFezQPXqIt0uk191MATXcBaioBF6MlAwYKSwjRimctDDzApTaV@vger.kernel.org
X-Gm-Message-State: APuU4Z+8OKlQUntpn7v9SRMvNNoxCluzsCDz3g5YrTvRPMG7YNDIWic2
	i71UM2ajV0m6DUI2W5P5FY/Vjs+lMGTzrnY91pJJoOA7JJbi6hYwSosxVZYP9HyywKpAatxbIh3
	grFOtg4ooyAQ188ZnCJ+bOLX1x0A9ijE4O/8mBHblgwBy2kfF1gKI0dL6BCrLNjQgTRow
X-Gm-Gg: AZFdTZfKGc6rgY/H4PpZj/zIMaz57Ey2FqBixgkED8xN7AjJ69gRyQfzx58EU40Jtmg
	ohiITzUGN0S1lGj/FVL7VkY0AFDn6U1z20bt4xqZNmkZhgNpoQ4xCd9M4xy/OSrEF6MN9dK2AtA
	BLZCCHaoitxXY+r6XYGiD3+HUpUM7ihGJIXD8sG5L3uFo4ei6N4QJawTv8lG6/2bPxt8QNJiuiM
	aDpPtwN5e5HnLlPSrmfr/GJwz8/l0ZInTS39J2Pbslot2iIfcGjFp65Nc1/QFVVSb84Aoh89/v8
	k7CZ2s9HV3XuFzvv4NLqlPBU+uhSqsWMkXKy7fHQ24hKX2XsIpr0h0vx3RcJgx3y7xyLRbOjUm2
	t4eeviRykeQLYSDZkOuCzRGvnds+YwX8TiphgBJsxze9qCy9+xVloDOtDinO9foff1vMZzRk=
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr192673701cf.5.1797326040929;
        Tue, 15 Dec 2026 01:14:00 -0800 (PST)
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr192673331cf.5.1797326040494;
        Tue, 15 Dec 2026 01:14:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8060f8c32sm490652a12.28.2026.12.15.01.13.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:13:58 -0800 (PST)
Message-ID: <2c592ec8-d809-4cab-a604-15c0b9b877a5@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:13:56 +0100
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
Subject: Re: [PATCH v3 4/9] crypto: qce: Configure Crypto6 before issuing data
 DMA
To: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
 <20261215-codex-qce-dma-bounds-upstream-20261201-v3-4-fba1486dbf2c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-4-fba1486dbf2c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: gTq-a7BEENzQkUKlCMSopIz_pN_nIIZe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX6k9wjUMdKSwU
 uU1MojaRz1MP+GsgY2yWCK04JQ5uqk8KDjRWK0tDbeH0WcM/lhipfZcE3Ho1TljIOjpK/Vbr9Kp
 Gj6z0pKn5pEcEgBRRciA2/2RjjLI8iGAmHhjnB4ua6uYPjtK95J0Kweo/3jI+5njcZS3OXfsHjS
 WWv+kZx4PAljHygbzO9CzZaYzy2m9IDUFb3ciZ5j5lgaKiHjwOoGZwRivxTDZKBgYfKIfj/e4hn
 ejSxuy5TJXYfz/bAf9b8eo6y+5d5/Ivhhlvq9IpKhZt3HmVOfWZizED/eVa605DDiszdbFoHqb4
 B5E5V0ANywG8/Mff2S8+Y7A/J2rrD4gjls2e/YPBOmv/JFDQblfZyiSSMwpCeKSDj8ukKHO//ZX
 S1FkXRh+21v1fPENQxVgziCZ0eg/odvARnJIaEzyuxobyIgERd61YwrxHOqFG1wUYM+XIdeXFjW
 7Q38ZocsAdwPktSqNrw==
X-Proofpoint-ORIG-GUID: gTq-a7BEENzQkUKlCMSopIz_pN_nIIZe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfXwb1jJoZrvtPq
 u4wthyK+cosqeIeVOS8wo8Y8dAsNgBiAE4JetT6mjwCkrs5SBLwpY9f5chIJozqY8t6sBB/kFOk
 xTeV7kCI+0lseuoJHKgyxhJ56ukI3EU=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2104d9 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=0eceOP_0dnPHnxLJ_okA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150036

On 12/15/26 2:01 AM, Wenjia Zhang wrote:
> Crypto6 requires initialized BAM pipes and programmed crypto registers
> before data DMA is advertised. The existing request path advertises the
> input and output descriptors before qce_start() programs the engine.
> Changing only the data/configuration order still leaves the first pipe
> initialization after the peripheral configuration.

Does older hw tolerate this, i.e. can we make that the only code
path?

Konrad
