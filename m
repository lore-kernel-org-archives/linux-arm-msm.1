Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486144;
	b=qa2hrLT8U8+49clMJRRnzdxvPH8R44whUgGQwAVzNP7HBUpS0v7rYe4lC50GtRCQKCwg
	 HwwNw1KR12Fil0gRhw7NOK1V+4hoh8HR69zP3W/EoeFKw+PXEjl4ThY44bO7N4Bp1TSMB
	 14YMVPQr8J/cjWD1bbTFMBE3ZVCJmhEf4hQV/mmE3B3inkHfa8J6A8Mat8I1yCxodQwPM
	 SILN/YAwdfJvKnmWxXbYQiTejABZpmV1J0ebTR2hloiYLWt1Q857xlUqMlqoVdiLiTJa1
	 dh4H66bHhIyqVngOI8+qBtj694bk9wSd2eiDDQn5RWXckMfacVO8bE5nzkivw6/aI0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486144;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Wc7DWqiDK8K8kK7FuxuBtw723auDGe8KsAEyv5/ft9w=;
	b=VMh6ZSErvZy9pvYqVgrym9STqtg8yqVwNFx9IE9noshz736RgVg+RA44SXglPsinqgpP
	 z1WEtxnFurFMXXQrSRiCODiU1G1ioYUUUG6Xh6q0bA5QUPiM2NwNmZbMU+/vgnRH2umgf
	 gwPljrpheLtxG9XlHBw3++wfesCtsw9vdW+rXvH8Gw97118wS03euIZ/YBPhCqE0Coozs
	 KPp6ng1I2/V+b6VhSK/IVsFS+kv5025rhuXPS/fodSIZAOllWP6QmCEnwhnf3dCU+nff2
	 QZeeQXnG1BX2YwZfqmpQajeSNuGlfRlAhpHxD8LYZu6yae2Sz73D3adtT2DJ/e1sktQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pAJdJ+mx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QYR0G+IN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89295606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89295606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pAJdJ+mx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QYR0G+IN
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bCge1849575
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:42:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Wc7DWqiDK8K8kK7FuxuBtw723auDGe8KsAEyv5/ft9w=; b=pAJdJ+mxdApB57/w
	KrhiDBZ+0RoF/J0RmkxHSkZzB5zBukq1e6wJdXJTkadE0IOb2Ld3wXZRz5PgtWny
	B3ECreuY67ON9ygzfLZFMvIEhjkth5tmdwiZr+aOVMUNTQyd+StCy/AoS4YrvM8T
	VpqKor1fLtqJeb7NQ59Lbhi9Ts3IHqRKw9nz3x+za9o/b3WGPAoiH/OX/M1855Xa
	qC8VYLgBM3eGx0RuS+MG8y14HQY/ZzaJyaFc/RfL+PbGEyqo/bWe+glvA5ZpyiA7
	UNPaOYw0Iom+vSZtoeK6t8tH72mb3y5CqBrjtKRsN7ptdLA4sIRiH5zucMg/4AZD
	NwZAWA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxjq9a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:42:22 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e1b177df04so303164b3a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 21:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797486142; x=1798090942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wc7DWqiDK8K8kK7FuxuBtw723auDGe8KsAEyv5/ft9w=;
        b=QYR0G+INfxZrM4YT8384l/NaWtnaWnyc6NjZrIM4Elid4POx5l1D26ilcrgn7JvgOP
         MW9GV2z2JHMCVAQRM50+uUNQZG2rzZRTDJwvR1Flo7JXHEFQZwIfo3NgKFXVD0zzzhf0
         fz2O7odLMx46as5Ubgwi1riQWVxGzDkGsxprk+4TM9nvuaMD5Ezy4I19b3wqluuY68Qd
         xdip+sELHG2GGczOCcFfqXzXwADh8yIqOXDIY8iZEsaGVY3eh99pKWk1HV+udvHfGArH
         7CuWc72/bx3RwTVqjnlTlW49Q13x8ycZm3TTXCpaHeyVV/CyXTqg4d9DLBSmz5Id5Vus
         wnkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486142; x=1798090942;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wc7DWqiDK8K8kK7FuxuBtw723auDGe8KsAEyv5/ft9w=;
        b=MkaQ0xEtN7e5w9hXngsuMpv002R1hApYILW/W74DxLcYtqvCBNjuUwPbZVUdJh/93j
         0v4rKbX29MlJ/vlMiepGUDtSUAtWE8+2M00ISFqzuX7yz9YtLcqVlINDhPXvbHh+mrqj
         pVShBT4ClQOknl3IbGq0p6pczUk/735WnJe9+bPJm2xJCrR1bmNoETc2wQgM+zuHHvbw
         ina1UwUQFkYVbXhFY9KfMmYUFLEF4bGq4UprkGoBGOaBB89SVA4mbQIkUkFOHeNUvPjm
         JXH3ox75deOPe1A/UGo8NmITOBCJdXQpUeoKtsPekLYsrDGmATGLBzw3IxENIQjqn23t
         pDLA==
X-Forwarded-Encrypted: i=1; AL+hErGKhAXXG5crDceGOv3MNlRtvPGzWtFxe+5+IBDveW4MJcGLLFMI9MCOdE9APCOtS3+Yq7qnL9J0ghnXG4P5@vger.kernel.org
X-Gm-Message-State: AB4q+uH2IOuiX+4t+VcJhEcanJc+z0M9lvWmkhpUnMkzgZ+APAUbnZbu
	x3BoG+8eYiZVa2slgw7Qq4vOn94wWMiFftuFfQW6CiNrMqJtDZ+19A+up54xixFJpzx2Y/AmB82
	wIdU28TGYvi5OmOwdbh/UXzRSlWLTniZYhLqUAoXc5wMvMdByKiL6VNr5TUAdjph32aD5
X-Gm-Gg: AZFdTZcd5c5HeAEcgrcL1l7RVBwhW+qVbIOG6H0BFmgPu3nvcoRkEAAFUvgn5miUNMp
	reEqqYau7ttBVwMEgRzDENP5LC+HN9AuQeBWUYJGNfX0SwiLpPIV/cJDLjnxPaysD+5OleCH0F7
	c/I9xkK8DVsgcg1J784VT1QvGJfTTZ/uJTJzolFTsEQF5vGbU0witeuVVAIm+EfauTmGj1oWDJr
	1z7Df/vuhkBqcZai9yoiR90uU+21EQ+vhn62cL0ukuuIwa9vp9C8bjvHLHFKI0zDHw/Oto0u8Fs
	hYKhKvQdw49ha9TkZNpPgCX2RD2J8dFZd6XBTK67GDCwCDU0Mn3ydAGUwffnh6RIMOBnJ07abCE
	ugz5VOw+cfmCnm3ozNldPeJqjqzEdQGu24zPvKvs/dYMYOVliGLmcbyTYmdxW8DZ2Lj8c1+Rn4i
	2PRa6uX1hnxlp+
X-Received: by 2002:a05:6a00:3319:b0:8dc:e196:d122 with SMTP id d2e1a72fcca58-8f210ee618cmr514096b3a.26.1797486142148;
        Wed, 16 Dec 2026 21:42:22 -0800 (PST)
X-Received: by 2002:a05:6a00:3319:b0:8dc:e196:d122 with SMTP id d2e1a72fcca58-8f210ee618cmr514077b3a.26.1797486141532;
        Wed, 16 Dec 2026 21:42:21 -0800 (PST)
Received: from [10.92.182.55] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm7112503b3a.10.2026.12.16.21.42.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 21:42:21 -0800 (PST)
Message-ID: <2d1b7940-a756-4c5a-b654-a937b6eb24f2@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:12:17 +0530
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
Subject: Re: [PATCH RFC 1/2] firmware: qcom: Introduce qcom_secure_log
 interface to display QTEE logs
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com>
 <20261202-qcom_secure_log_rfc-v1-1-9eaf98f14605@oss.qualcomm.com>
 <f961a479-0ea9-4224-b76f-32e3b5950457@oss.qualcomm.com>
 <b6e70073-4124-4da8-b85d-a08e136916ff@oss.qualcomm.com>
 <2d353c3a-b656-49e0-b3ac-85c1ed7a515a@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <2d353c3a-b656-49e0-b3ac-85c1ed7a515a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: kY9PLS6XNaKW_JDSi3yKl6RjaJnaou-l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyMiBTYWx0ZWRfX3uWq3W2L1T5M
 /gXf0rxRE6ViPatiJQchXzNz6cuiE/RX8zcOX9O+R+fzoOzxJCW/W4/Q5Ru+uTas2H3IRclv6L1
 WNacrN43yR1h0AOnUtR+LeW8Hfhsil8=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23763e cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bTDzsV0E7ByXg4lXFzkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyMiBTYWx0ZWRfXxL5emQG4iHdW
 e7MyiZ/8j/cNCtpuCwCQ5O9GMWI2panzdbtV5FRvBPe+9yEkxVp0EkpIPG7IosTpXBSm/yF58l2
 YBbnDWupR8M8+mfSGZ3PdmRZ+QA3DSRsM1SFZ8Wfm939lw60l0fkW9k2N3ii7pwWeRfjHAOiBZw
 orKTy4/PUuDpnXgB89E0sc0pLJQKJZTZzTJtiIl00/cfls2yt6qEuUlVj+vJnQaAZ7bZCGoONRW
 duDV7y4l7wXZZtwfxOtockOs8d33uaE3riF8W+UqNAhf4SwRy/5K8Mz5Gu01pA6Gi4AbJOAm5ya
 rEcR5JyIT8/KkMJ7E/O74pMGf7hINFEoo6yTYowrUoKXI7ZG3cuQ1tWWRz1oC44dZ69902ISTQW
 iQy4+g/RxTjmkSKpiCTbg6O5OAOUxqEyQ/x6mMRrb8x9ZttzGblLQwsNVGS6fa3wyESb0J5NP93
 RDU1OAMPXaVMc1sYQWg==
X-Proofpoint-ORIG-GUID: kY9PLS6XNaKW_JDSi3yKl6RjaJnaou-l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170022

> I read through the cover letter, and my understanding is that there are
> a number of ways where we acquire a ringbuffer that TZ wrote into:
> 
>  ┌────────────────────────────── header ──────────────────────────────┐
>  │ ...                    +28: ring_off = R    +32: ring_len = L      │
>  ├────────────────────────────────────────────────────────────────────┤
>  │ R-8  │  R-4  │ producer position                                   │
>  │ wrap │offset │                                                     │
>  ├────────────────────────────────────────────────────────────────────┤
>  │ R ───────────────── ring data, L bytes ─────────────────────────▶  │
>  └────────────────────────────────────────────────────────────────────┘
> 
> meaning we only have to parse 2 trivial structs and should have
> plaintext at the given address.. I don't see a need for a userspace
> tool here, it only adds unnecessary friction.

Actually, apart from 32bit producer layout we have 16bit producer layout
too for older TZ versions.
Something like below:
┌────────────────────────── header ──────────────────────────┐
│ ...            +28: ring_off = R    +32: ring_len = L      │
├─────────────────────────────────────────────────────────── ┤
│ R-4                    │ R-2                               │
│ wrap counter (u16)     │ producer offset (u16)             │
├─────────────────────────────────────────────────────────── ┤
│ R ─────────────── ring data, L bytes ────────────────────▶│
└─────────────────────────────────────────────────────────── ┘

But yeah, ring data size is always fixed per target.
One more thing, TZ diag data is actually numeric format to accomodate
more data in small 12K buffer(example) rather than having plain text
format(which occupies more space).

[0488a7e64][3](50001d ffffffff)
[0488a80f2][3](4009c5 ffffffff)
[0488a8368][3](40015f 171 1)
[0488a85ac][3](400128 1 1 10000 55d175c20 1001)
[0488a894c][3](400033 2000)
[0488a8b78]3 (500007)
[0488a8d4a][3](50001d ffffffff)
[06f29f3c8][3](1a0000c 5)
[06f29f5f5][3](4001df ffffffff)
[0760d3422][3](400033 2000)
[0760d364f]3 (500002)
[0760d381b][3](4001e1 ffffffff)

And after parsing with print_tz_log.py(and dictionary file as input,
both are present in TZ builds), get below(just for reference may not
match 100% for above log):

[06f29f3c8 / 97.136477][3](TZBSP_CEML_KDF_WRAP_ERR  UCLIB Error Code
(CeML KDF wrap Module) = 5)
[06f29f5f5 / 97.136506][3](TZBSP_MINK_PROVISION_KEY_FAILED
tzos_rpmb_provision_key(): RPMB key provisioning failed (ffffffff))
[0760d3422 / 103.155041][3](TZBSP_MINK_LIST_UNAVAILABLE
qsee_get_and_lock_listener(): listener id 2000 dne or is not idle)
[0760d364f / 103.155070][3](TZBSP_COUNTER_LIST_LOCK_FAILEDcounter:
Failure obtaining listener)
[0760d381b / 103.155094][3](TZBSP_MINK_CHECK_PROV_STATUS_FAILED
tzos_rpmb_check_prov_status(): Provisoning status check failed (ffffffff))

It doesn't create much difference on type of data being dumped as it's
\n delimeter separated after all.

> 
> Linux already supports a number of such log buffers (and unfortunately
> Qualcomm is great at inventing new ones every week!), see e.g.
> 
> drivers/soc/qcom/
> 	pmic_pdcharger_ulog.c (closest conceptually)

I went over this driver implementation and noticed how trace events can
be used.

I see one major point here is it's going to make driver quite bulky with
tz logs(16 and 32bit producer) and qsee logs implementation.
In future, we plan to introduce qsee logs over qcomtee(given precendence
with current approach applicable too) and then over FFA once FFA is
supported over qcomtee.
I mean we can go ahead with kernel but it won't be a thin layer.
-- 
Regards
Kuldeep

