Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813126;
	b=MULmycTCferhoyWGMoyzp/pBrrKp4JarrqgUyzn4QIePEj4NZAsEM07Uev0mfCwxvctJ
	 RU9KX/FRJjOeHEj0PH5q5arqFSm7KOg/jK40kwG7OR0CYinKD/baeKbE1M1bZOz2rGC9m
	 HRa+gkI0+Gh/+YcwsYQJMRx09OUmEv2iAG7OYTW9xVuzCwLiAJEebw1VIJVV86DjMREiv
	 hwnofwYSeB13DxmykDhIMtNHCyxxvAWPIacPlFCGDgIgNllaspZmOYVDVxSg236K6V2ZI
	 /RG4Xdnf1o/nCH6rojtlPy3dXECO+BlkPlsQepKsRTwXCAEO9f+g14FaNKJPEVeLfxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813126;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WYUhUjj4cXpwxNb7a4bNQkrEuJDKbhu+OCAZT4goL9Q=;
	b=ieh9F3iMOTy3z7WY0iG+GW6/kTh655zzhDZRsLge2JyCbjfoyhGBLEddMHGhbO8Z6m8F
	 vrwExKrXwJEPJdjOAtEaGiG7NnhbW5W1NOEaR948tpuCrkQ3JOhVcmoQCH6F30iA3VdDU
	 TMBnaeYOGMA/e9jb1A0+vdoEhhStw5cnC0KEyPUZMgDJD8ZD1QedlrM2Y8x0ZXvYTqgC5
	 0WS+n1ngtErIfNjMGfHqZepxhuU740x5f8poMzkK5A9MEOKPwxFaVuXprX0Kw6E/KDJmL
	 +wxscmfCBQPFOFKVGGSqnc2QqJI3S2er9U8vkUZAtmHY4F7yy3EwCkfkczNgv9bvmwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NZ9EX5/c";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="eOkzPHz/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54BA606A68D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54BA606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZ9EX5/c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eOkzPHz/
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASm9A1101072
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 10:45:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WYUhUjj4cXpwxNb7a4bNQkrEuJDKbhu+OCAZT4goL9Q=; b=NZ9EX5/cwf2qI9cC
	+b/rTnyyH7xW7nCXRsDv8W+bbavKkTTQSrOY5gsWWpLYvyvlhvBxPTLpW6BPdDL6
	2ISVbpA9snwcTEUKxhZKUZd6sfoIdIRvdj0V5g844z29qd28b/yQHZdbJV3sxvCr
	/NE2ZX6cVnGSOAVUAmPKD+tf18EqghinP+TxigfiEri5bGSa0popIO4MMc3PuGtv
	lQS5WB6a5mIlij7e8i2W1PDv13mHzW8EyxvmOdNhO/Xf6Vc6ytMjg1+i3wLFg1ho
	l5J7TWt3m8novTJ7BOzdTIqhnbZvw1x+fWpopUzsywtATAdwbe75Ap8iQtrzlzWq
	WmzRMQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh92xcx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:45:24 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1426c0ee8so8607065ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796813123; x=1797417923; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WYUhUjj4cXpwxNb7a4bNQkrEuJDKbhu+OCAZT4goL9Q=;
        b=eOkzPHz/Z0ZSt0LwAzMo8cFP6RhBPQzE13uZUSok9o7FP9+v9amcJuq3SJGa07l6hT
         cFYBre2xQqKQd7XSRW9xRdW0HyKDlK9BIqzsfYar27idbCE4gj8bS/+Bt/gwNtmz36SF
         OwQXSXxfkNoqkWsOPvX98jjYo6K5zYIUv1apAezZxPLZVX9BXaqk8GsBMMB/UD/86Fjb
         BFk7Li7WtVK9DptHdnLJMqEetyF1lyeJuEgzf/+AEElFkLX/h2A+lgrbYmx8/NSEJPPJ
         WK8KBrN/rWgt9RC/ybkDyaNZRkkeFItf9XnIPTF8hPam3ZLtSpNzCNW83v1lFLDTVyUt
         L3/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813123; x=1797417923;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WYUhUjj4cXpwxNb7a4bNQkrEuJDKbhu+OCAZT4goL9Q=;
        b=vVbf5dFuo8EMOV88CFKJEt8FMKmlIJ1A8usTiKY+5EgLIlKI6ye0yI/cm9awhHyTmo
         GFwtwTZCbg2MonU1p0JlIk4q22dmEsEGyDy9eDw9oKThhd6O8pXpb5lIjfwsEcI9ChEo
         Rp9Cm6Zz5CmIsiEEawwX7nOErPYAPVty+htkBRoZE6XJL9/rdmI8UJrJXEBF1dw5pqGq
         qA6MbiZEPZWmCX9lJlja+4mcP7ac06sXPtdtRCeaMukikvg9PGSXyGNRwAZI2xh8P6Cu
         by0s8vz0ZgsHRRJ/6JVIo2apzj9sFLSzYHxAx4cgN+NYUWhs6Jrq/ptcnTNVcYeTn/DU
         NK3w==
X-Forwarded-Encrypted: i=1; AL+hErHQEwujc7S/i/Aobpbnp0iib/FoN2GpVjnGl9bWgsZw4d8DhSSE8AQ4i6ZF0ozx8noXb1Z+ole0QO/yzGKi@vger.kernel.org
X-Gm-Message-State: AB4q+uFj/V+jq3OjdKWIUlROj+KsPhnwY2XwKi2e4FEa0h7Br02PYzTI
	VCohF5owMsArWXyYIjYJ4X79OwnfUmjNXAwdc7pnqWe1pCGoHY26zTQ1c4G76indOux7XRBzyzk
	zkTjFGOlv0xjWbiffA4b/L1T3siTF7X7CWvapo3hzyam8U7pms1tMmPq5/fExzCJDB1TI
X-Gm-Gg: AZFdTZcD0tLB1TXKFTbwKgrp5H2gojoBUEuwDADUcIBaQucwMn5bGHdR/QZUU/3C/9/
	WJUGREA+9naDL2I9gQ0ZayidryXGKP2dncxa4GJ8zUdS2lPIxxj3J5QbfJaGf1x0TCykMMuinVt
	hGvzeRMx0bFkX/lf1QOOgfGQiRp/vdpmiPrzOPqbLVoBemA4bzbTOWJeEjRogpl5Hg4ejBhRR/9
	exAmmPugrmWv0HuFdHCEFi6OGUEQGH0coUm4MbPCWOgMaacvhYvhTXprBSqT6d5L+81nDi//SUf
	6HK35JXByzJeAf4mjDQXp9MoCiAcENnAACOAvpeM4nMER7r+veg1eDy7sge0YHz6IHbO9x0qoDu
	YKuq+4ir6J1k1nxaZV39wajkBEzcbOK85XgYUR//jaGFAdJ7FOKkAxd6DJIK54H+mslWruU2kSs
	KmY9og/w==
X-Received: by 2002:a17:902:f642:b0:2ef:ee1b:8e50 with SMTP id d9443c01a7336-2f42c3ebba4mr22613245ad.18.1796813123485;
        Wed, 09 Dec 2026 02:45:23 -0800 (PST)
X-Received: by 2002:a17:902:f642:b0:2ef:ee1b:8e50 with SMTP id d9443c01a7336-2f42c3ebba4mr22613055ad.18.1796813122966;
        Wed, 09 Dec 2026 02:45:22 -0800 (PST)
Received: from [10.218.10.175] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm13673255ad.73.2026.12.09.02.45.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:45:22 -0800 (PST)
Message-ID: <36a8a0a4-52c9-43fd-913b-faf9f3cd463b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 16:15:18 +0530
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
Subject: Re: [PATCH] soc: qcom: geni-se: Silence firmware load warnings during
 probe
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261201-silence-firmware-load-warnings-during-probe-v1-1-4b6df2408f4e@oss.qualcomm.com>
 <f5e8a881-d9c9-463c-932d-1160a4942934@oss.qualcomm.com>
Content-Language: en-US
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
In-Reply-To: <f5e8a881-d9c9-463c-932d-1160a4942934@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b193144 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hF_1FFl_4bZZfSf_YtQA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfXzoILSGMOZ/9Y
 XBve2f9gHLjbRRjzOdTK6dUKM/27xoTlAEXMHiZpAx8jePxXLMYZGhCpD7p5ePXhBFYpspzUXCQ
 kgNwNX+ci5o2pKaV2tXUPemFHbjzFvNzgy2DnWD++M1dAaqXjOHjOzDNPJRhQRnK59VSAGNLwEH
 PoCb+xYhVaI7DFTpQzPfAqfLnUF98PucO6909gWU30ClOG7fMnZSadeXXUl6MaBJLOQiWlYCFAq
 +t6I4MNyRCrZHb6dmvQOQJE/ZVIOgl0pqxDcXV0QbjgiHdVNgw6cAP4O/Vo4e1S9xMutyumKaBR
 LLaE5ompEc26Pz7aeYLaimUfPVAHu/5uL9edoXbKPVYZyVtfrS4HmvuldOvbykun6+ht+ZPxqNi
 /tBk0TB2YW6TWFjTa0bHXiYLuHXeKFOzenQWjW9kxM9a6kQmfI0COkA47SmZJ3TpY/x/pkZtXFz
 0dwlMC+Vp0bk8hfmHXA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX+cUWjaZ8OkuB
 EFguuMkX68PnycitmgI/B1Bo6mnhVU55Qy/rxIZM5vz1CKF2o5rOwtbRwJX4Hkzf0ZEKBPx2s6u
 tCHnWv1qs44HyRdXggcjGcYMoScqM9Y=
X-Proofpoint-ORIG-GUID: lW7UZ7c4GSrqlFa1MIjqoFZqUmZX1VJA
X-Proofpoint-GUID: lW7UZ7c4GSrqlFa1MIjqoFZqUmZX1VJA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090039



On 12/1/2026 8:04 PM, Konrad Dybcio wrote:
> On 12/1/26 3:11 PM, Viken Dadhaniya wrote:
>> GENI serial engines are deferred when their firmware is not yet available.
>> Each probe attempt currently emits a firmware-loader warning for the
>> expected -ENOENT result, resulting in repeated messages while the
>> firmware becomes available.
>>
>> Use firmware_request_nowarn() to suppress those loader warnings. A
>> missing firmware image still returns -EPROBE_DEFER and deferred probing
>> retries the device.
>>
>> Fixes: d4bf06592ad6 ("soc: qcom: geni-se: Add support to load QUP SE Firmware via Linux subsystem")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
>> ---
>>  drivers/soc/qcom/qcom-geni-se.c | 5 +++--
>>  1 file changed, 3 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
>> index ee519108c107..5257ff7d7918 100644
>> --- a/drivers/soc/qcom/qcom-geni-se.c
>> +++ b/drivers/soc/qcom/qcom-geni-se.c
>> @@ -1599,10 +1599,11 @@ int geni_load_se_firmware(struct geni_se *se, enum geni_se_protocol_type protoco
>>  	if (protocol == GENI_SE_UART)
>>  		mode = GENI_SE_FIFO;
>>  
>> -	ret = request_firmware(&fw, fw_name, se->dev);
>> +	ret = firmware_request_nowarn(&fw, fw_name, se->dev);
>>  	if (ret) {
>>  		if (ret == -ENOENT)
>> -			return -EPROBE_DEFER;
>> +			return dev_err_probe(se->dev, -EPROBE_DEFER,
>> +					     "Firmware '%s' is not available\n", fw_name);
> 
> Sashiko has concerns
> 
> Konrad

Addressed in v2.

Regards,
Viken
