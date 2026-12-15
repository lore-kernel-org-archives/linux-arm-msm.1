Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333725;
	b=vghsIhrE+9D/pmFSvppq+E0lvNUodFqok2wuYOOR+VgJwPT/H5tqJu5+miyIwVCw+MEH
	 lNiSPIOB2ndS1TT/7ioHUtxtzeR4hw59GS3SJg+Qz3Q5XOQVFf/4ZEkNYfm2cLlPWmzgZ
	 UMmR/idmqsi9kPlToxyYr23LGNQXRec58AdzVvjCdyq6zqpdqMkBGksxkl8/OXOBqLqdT
	 fNM2UzsXL7m26nDJw9Tu20oxvj31cg2kyYcCj5kpuCiq8HmTxW2VjQOhwQwlIudykcNS6
	 u0/f+wEzAEqD5g96d4DuNtnfb4RJEyibeyRKuCBlKrVapWA0oFZA368bMeJFiiP2aqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9USEWmUKH7c8QDPHBWSWIqEKpI/sNeZTD4z2vBGd/6k=;
	b=Vkgh1inuSFQKZeo0o9/8FCl2RoT0vRwwoRJJnieTDgbSDhoyjECL4xC+/q7YbxRPOghE
	 bLPZ7KK9hipRhAcGDHxjDKpx39+uwyMbqj1AuUAkCxA+Ezh5cPR4yTVQb/stJA7uKDAoz
	 HnNf13xy97R/zJcjk34F6Tb0FCuit21iBVdKENMDxlPcQ5FS8w3xnrB0iOvDhz2BQoVtb
	 p9Iv/iMj73+cSVnWcqQi8NSozOCZgRp89kNIvGSgxuqtmjwDTuLzYit0c/ktMO0TaHyIx
	 domB+68ZVx6fmaM1SfllXfCmc2TcrF37JzVsJcMK8ORmwHdmXqPjytZPCvlQNtdiL9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTIKO1WV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I6VWOo3n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8866606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8866606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTIKO1WV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I6VWOo3n
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAPdtS144823
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:22:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9USEWmUKH7c8QDPHBWSWIqEKpI/sNeZTD4z2vBGd/6k=; b=NTIKO1WVyV3PLuf8
	kjH2D31XnJg5M6Znh9+G9F0bvZp18V3j9+trl/nOpAsP3jUelVJROC77d+g3IlJp
	d1GiC6ANaHFxaRt/bZBXGTLrFlPFWs+7WzZDaJaepKeUZzWKb10FUCsJsCR7X39v
	zj5fmfuUFYtQVvp+bZEbts8zWgQv/QK6fABf3H7FadiOERToMkIZ9HDc2NoCekeo
	csd9gpw1ffJunfmiHSFacIhwg+TUkHD9dxfVGo5YTJXwXcWPWos+gHPiZ5/grlI0
	r++nbK7bWp3PtLSfWwH3iF2FvKEw1QPH3Rv0fup00IvRF+vPiWDWlRS/G1tZNdai
	EWzh/Q==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhkd0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:22:03 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so876021cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333723; x=1797938523; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9USEWmUKH7c8QDPHBWSWIqEKpI/sNeZTD4z2vBGd/6k=;
        b=I6VWOo3nNRxCD4LIw8GzL8A8gbud7uJf0VyPnrtVaVKGaJy+W21pvbLRE6fABkHYp5
         AKTdawr/1aC7ZfIqFpRsQn7cNoTEIcgXX47Crj445ay7cf9lpm98VdAsI6ikQqj1sIBC
         Derm2/RSdmNT6scPUIdeORCbxH3EebH4ijospbj52yPfzRfc4Bh105v9oJKexjtGILPG
         o13K9mZozAjfXZixAYoMLa0iiyP9Ngw4laDCesSruZvQcJb8NXGxyXdR9OnlfXeUCghE
         EnhnOHtzzm/icEGpqOtOJiZaeF+SgWylZRTW8ZO3sF6QeV9CgLfz9LwYDp6loLYJaV80
         3o7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333723; x=1797938523;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9USEWmUKH7c8QDPHBWSWIqEKpI/sNeZTD4z2vBGd/6k=;
        b=HMOgIODTln6MH9aAa8KHnA3k/wZDKS/MPwwxlD7FeO3QGP/czVk54HZZx4EjyBvZsO
         rZQ/MJZHiLZdTqTweV1pD2Vadl3IXbQfzfx4IVSWStQjVFfon2sGxZxjSIln3eMQYOgG
         IZLoD5ivg5d/rpEsnOkBCE6mTkUccI5wN9v3bqbeBLDBXE6LtYXFmfKSFZKFr6Yu9bbI
         gK3c9fCBXIKwZzkNGWlnXPbrJZXQnrIXpqF2TV/f0b4hdMZAuXVRGrNerMdt4xJOnyfK
         5Mef7Dd1VYxEl6WWiO+X86Tt0TnZiv0wnBt/tdGmngjLZ/CAV1/cLp+QRY0PnAFieR9q
         hHsw==
X-Gm-Message-State: AB4q+uExBwT6Ey1CXFTX4c6jSv2WRqpWeHQs7MRia9o7yzh1HyTCeuHh
	qU5s6Go8tpykoDo0cuEF+7MDiX6LLpBnOGAwhvf37mwdyUKgUV05FBixPyqZdAn8JeAKznZoMsm
	zlhmS8SdGm0qNLCL/jro36Zi8ktsJ48hdHesA9rR4V7LSNOg+cv7cEmQ2B7y/cqdX4H1O
X-Gm-Gg: AZFdTZekktbJZ4KzAz1/dJofQI8rg+Q2d6Jy6fmBTwIC1MuOdabT3LTcsDfDACSKHC7
	Vltvol3FTKVJrYzscQj8xwEEEHlXXvnUIPr4osKm96kkeng6O/qzUT6pGO27Q64fK31Ll4e1Si7
	5/G4wTLNtJ99HzLlv5SMeF/k/PPCjiA0zfIrEmF6wCcADQu+t40TsBNb0XzNwoEaPgNJ6fwPEKX
	3ppO0bKwNvY01U8r9ae3XmsZ2mN2CuAORMXukZDIavVyHwejB/CmXnbbQqlDll5R0C0lfxmzg5I
	jU5c/Dp0bb0ifB2IdfTkZiVhAtBbAbPg1Q6P2//JUiFVjW0/vSWvPWHJ/2cPVvDC/o2k0vj3FdQ
	OQIgOOGzGMwYhK3sekOdpVoMi4UIAVZXSOlMST6CRNDdK5PREuXkFNogXOz0m0JpWtMjAPUY=
X-Received: by 2002:a05:622a:7390:b0:560:370d:1426 with SMTP id d75a77b69052e-560370d1628mr5447921cf.3.1797333722680;
        Tue, 15 Dec 2026 03:22:02 -0800 (PST)
X-Received: by 2002:a05:622a:7390:b0:560:370d:1426 with SMTP id d75a77b69052e-560370d1628mr5447481cf.3.1797333722242;
        Tue, 15 Dec 2026 03:22:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783fc7fsm47283166b.42.2026.12.15.03.22.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:22:01 -0800 (PST)
Message-ID: <e706723f-19b7-4a36-abae-2c8bb9cdb98d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:21:59 +0100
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
Subject: Re: [PATCH] soc: qcom: pd-mapper: add missing CDSP domains for Nord
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
References: <20261215-nord-pd-mapper-cdsp-v1-1-c2cb25ff65b1@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-nord-pd-mapper-cdsp-v1-1-c2cb25ff65b1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: DlnT3hfsPKvF8ndUEZkJhe-IGuClmVU9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfXxO0AcFKSzkwJ
 Ps7reGCqJfFQLzqzgq7zs+3vl2Rg4L+X9R0Fvyxs4tw5U+GgsDnTcHi0Frcn8YP00laew8uk3Sg
 RUl0LtGjee2dw+OdW7atowHhOf1Uj1gRw+25sEKcA1cflUcPXwDtmoEPs9XFqUmQvwnCa5OrFf7
 P57hbOAU1aVWfxksQU7oqHFS8Miwv2GbHoOln2eXCUYXFxcYT3QRSfdL63tji9jWuZCIBRWIVsl
 5f0OUIhRl4K/JsdSxJZ0byJ1UVQNGwNAk41t2Ox8kRJFsBReyf+oW/BBU2LmXpvU7HgznXxkygU
 HIqo0JfmjrwdkXEYCi7aH2ocDUuOXR0tt3/K/TbmM/HBSMdgj5WS0kgPUmlY8n5opu5RPE5f2x1
 BTk9BA6RvngQYFX5kBrGpgLf0fmt0obavxuBw4hQ5wMyWNAup7vpd6s8nfIIxwI6sWbmeO/1LRW
 GQ3/EWsv5+zxLAqK4BQ==
X-Proofpoint-ORIG-GUID: DlnT3hfsPKvF8ndUEZkJhe-IGuClmVU9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX53byq4rTqOr/
 aquWRSVX+erXV/RQ20dG32XiXHwtTOaosdo8SsJbpVR3jaCh0b+tLt5x4hkfBo5Q/8LmsXOgzLn
 G2F3DU5xWZTQURsT9HL4W06H/WJmgWI=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2122db cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=jNUynaF8dCUKoI9dRMUA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150045

On 12/15/26 10:53 AM, Bartosz Golaszewski wrote:
> Each of the four CDSPs on Nord runs in its own protection domain but only
> the first one is listed for Nord, so the locator doesn't report the
> domains of CDSP1, CDSP2 and CDSP3. Add them.
> 
> Reported-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Closes: https://lore.kernel.org/all/a8336671-696f-40af-99e7-7dc188ddb09d@oss.qualcomm.com/
> Fixes: 6efbc32fc895 ("soc: qcom: pd-mapper: Add support for Nord")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
