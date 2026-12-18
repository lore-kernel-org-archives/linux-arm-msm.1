Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595765;
	b=jdxoBuzTavVIfaPvNBamJit6iQUtHy6Si8NG24rhO13jWjU8IC9JQVp/NQ1gAcxkcQcQ
	 wgm+W48H6jmhjDLdmt4f3ebpv6WsKdmvRNPpr/NrUclD8CC1M4KH9v/D1ID2rDJ+38YlG
	 fIH2WcBGTxdxv8MiX6r16NfP6HtYLvepdz+d+9aXHYPVwLlxlhLOEjUajgyaqHMF2mbZi
	 r4uO+jaBHk3Oyzi5n3VTvV4+ohIWLOZ0A6kHs25jOy4JB3Nb6khuCT3icZz60O1D1DTWa
	 QdKdGLaKItsZeLJyp8ij1N7JSNtrdK5w9+wlzU1q8Mwz709aFgFbpBUXNJzi4s7qMwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595765;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hU/3CrbZLFPmwGe9K/01UIO8NSYuB5/rWo0Sh2HJE8Y=;
	b=v4QFA3mZQL1tiRZHQyzW1TIYRpMIR8/H31yldV/Gp9jba0a7AA2gLEZ98Ox+ryije36U
	 lmYwyVzIVBFpcOvNxJiwy7Oi6wZ25oi0O/CtZmHEGSLEBs5Pb+7nh1SzgkdRPjmTUVTCu
	 nAI8qhCjKwRThuFihFQWYpU0T8EnOVpQqa7SFvgTo13lYJPyB47pOeuLQBdatbQ0wQ8hC
	 MpSdbLg+69LUaxWqdqulvzJz5dZ1beGEuExiMOqt4ulkvDIOAhmHtrEKWtw5j3X5gQERE
	 GtIKTyaqmO5rcfjF3fuudW/eCx8pSueHueBp49kAE1/knHiwpCb9aFbfkPbKan3aLKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ginf9f+C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TTw3/t9e";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30FE3606A331
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30FE3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ginf9f+C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TTw3/t9e
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg1iY3235757
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:09:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hU/3CrbZLFPmwGe9K/01UIO8NSYuB5/rWo0Sh2HJE8Y=; b=Ginf9f+C7+VFYqSq
	8fqvpk5YRJF8NRQTzCGsQbkvCi3VlxlT5HA/Koa5FebquiKxvEfICHNsq2B0FR4o
	NUmDG3Ss8c0cHBv+lYflv/YIQ1EVQH+MyJQthnThl2UKACVIB/zc/K2SKWBRGGdj
	0CGEcZmYChftSyUvNwB7T1sZzmbGAkx7Sn6FjYrlxgUqHXw38R+O8NXCrzqvhx7f
	iniHDlof+wcIzexbknag3y47Nqm22vpRzA7dibOTKM9iBPS4n7fZqdbAz85S5KAO
	W9CgLJMPLQaXFQbO7n4Fp74P+aHFm1PRLn4xvs6VvRSMi+d14W8aTh1tYsDLimCA
	snu3Ew==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2rygfhc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:09:22 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-77f133855b9so93997137.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797595762; x=1798200562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hU/3CrbZLFPmwGe9K/01UIO8NSYuB5/rWo0Sh2HJE8Y=;
        b=TTw3/t9e44xW7yiOaEtZZbdFLRqnsQEuh4Aq2OJZdDC3BxX9LHeXY9t5zA/JqOFhrX
         H6CWLiHyYg36rD/dIperS/svRtAQHA0P8lGJElvEMKKFY56lnDErXfHAUF8HmwwKKpMf
         g7zAryJ7NE78VCO5ggJCtHyDRcFkfEFnmAC1hGZwHcYjL5lB7HdE/MEbj6uyxMFI+Ran
         kv18JVG51tZkxYyvC/NTu80oWaDgz/YkWAEn8Uf/MAEsvjYrw/ulRBbfgHjW15UYbmPh
         XXlgaur6bDycJ1BKuup7iruS3ByooBOHS/5hyYfRlfF7zHBd+ZgBWfnhfhs2jOEekNxj
         yZZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595762; x=1798200562;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hU/3CrbZLFPmwGe9K/01UIO8NSYuB5/rWo0Sh2HJE8Y=;
        b=pboDTMl6DpHR4SQZSJMH3e6r6xAm69G9v2T9d0Np6q+i9HJH01lT50Ya36GYGSyPUb
         BGaJTLWhM6k4hewg0cthKx5nklU1mpo16gmfvt3RYAmtKDA+6oaD6vujKPDKDFWmFIQD
         FkqCGg+rjIZJ7q1QX3zhimOIpXuNg8rqRshPGOTHIbRzInvxUDnfwjSuGZlQlgtXmCc2
         VkK70kac9n/Q6TXNIqBdkVet0ssJkniK1KtA4GztnYqtH/1aFYRunNN841/zDRSo43jB
         ZfawAnDpEeEjPl+Oul/CYZqkaw7h+RHs4Ctf19MqmAY1ciZrgDDfg0Tv/4O+a37A4MiE
         UPlA==
X-Forwarded-Encrypted: i=1; AL+hErHbKWUMn3Ygw8PudOPKEsjoiqux+vIeQqq2RfV8hbukFKFmBbzx9MGqnzNllwVEOYspS83JNdPmXCS5Kg14@vger.kernel.org
X-Gm-Message-State: AB4q+uH13SzJXTo2pzmqoywVlfaq5p6Ciu4OEkbJY89InoRyzJinoAoV
	B7o35wV381s0MZdmCq8wb3cCugpuNvf2mo5NyYInnXOP0c6OhoMbNBkmgyo4AlE9GnPiEMpfNjS
	W2KF7Ihr+FEBQWQmb/zQTE2Mo4tVwUsaU/V8iEHTwS+BNK7qShmSb/rkIdN0TLaWual5p
X-Gm-Gg: AZFdTZeDD9790RlQtxpe2QX/8j9gFW7cIX8WK358JGUttxc/4TiBEKIV+Nw0McJHOvt
	kzaIgWMcXYe/82/yOySaLvEfnk9FYPRfdwOQXCwX6TkCE3e7wD0IF6011vNgU+Yp638jwsH+nLG
	EBBV4DTfgTpBoXx6Tn4LD8n7jEXO80IkIxzGcdYbfDwQXBLe5DziATvY+oenpw19e0LlAp6aWhW
	A36fOX4jUXuR5fMU6NtHDhqEI2p7RPoqNz+DrmLC82fjlBZYhEgajIfnuxpII1nFyAu0mEJy4TA
	TKzO2I9+YLncyLaK26DZZmOmt5A4WGyR4FW9BT4MEFWbqmIlFHKTK0Zquk/7dIOsPs7bRWi8iMZ
	e49hgn0q1uAjp89T+oo6g+q5C+w+rIJQ1stSzWQICoRn96K799ytDjfPBQ4ExwkbLNBp4WOhLxH
	rV/lLQ8Q==
X-Received: by 2002:a05:6102:40ce:20b0:7dd:7e22:924f with SMTP id ada2fe7eead31-7dd7e229552mr459931137.3.1797595762119;
        Fri, 18 Dec 2026 04:09:22 -0800 (PST)
X-Received: by 2002:a05:6102:40ce:20b0:7dd:7e22:924f with SMTP id ada2fe7eead31-7dd7e229552mr459924137.3.1797595761620;
        Fri, 18 Dec 2026 04:09:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb1fc01302sm1743773a12.2.2026.12.18.04.09.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:09:20 -0800 (PST)
Message-ID: <7c2131b3-7ed3-4acc-a142-084a84a8edaf@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:09:17 +0100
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
Subject: Re: [PATCH v5 3/5] drm/msm/a6xx: Program the PDC sequencer on Adreno
 620
To: Ishu Brar <patches@brar.si>, Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        konradybcio@kernel.org, akhilpo@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
 <20261216-adreno-a620-v5-3-7c05c2aee974@brar.si>
 <c082bd36-0892-4644-8e88-29be67034bc7@oss.qualcomm.com>
 <010601a284851ca0-db3cfd26-a476-4d3a-a8df-717ff9a36d19-000000@ap-northeast-1.amazonses.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <010601a284851ca0-db3cfd26-a476-4d3a-a8df-717ff9a36d19-000000@ap-northeast-1.amazonses.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 2MhBe9YvB06-i_VihDcUAylB-59a2kri
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OCBTYWx0ZWRfX4qhFhIYvBAia
 AbHb71WL1BtibWdku360NJHWRUCJhwNSew8BU6bJr0fjYBH3QuknRYALlr9zQCCk+igYzLsSehS
 Q79jDiloItUniJBYaL4ZFVyt3L9z7jK5apuAbpI5tKBaiZieif43OqpN92QvUGYTRUEiHBWHps4
 pwH4zfUpjSHHZyRYlWjfvBDixPbpBVA+9328CiZIaKCqWIosTwVFiLAKQbNYAiR3i2GXaABEnyE
 Q4VvYc+cpHJ+LwJta6sXXMJzc2rjH1SwRvy5+PrLHSyKrHwcFVFjyepfkd1R7l13Epr7RBEmvxf
 8wLRezEErH3aThgdQZJQRmM4LpxVfJQ+2fHoA5+e17ztnE5spQxEdRBZwFF1nUZ8d7zhSvfYMX+
 aU4SVmLQ1PHoy++9qyX5Yuyfcs86DoZFCpRhyv9cgmZx2F5cCAtB+E/z/bNNO+hKkzgWTH1hu5X
 L99TCM1oYKv60fujkzA==
X-Proofpoint-ORIG-GUID: 2MhBe9YvB06-i_VihDcUAylB-59a2kri
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OCBTYWx0ZWRfX3I5nJOFur19O
 7sqXX34tDA2LKrw1a8rczkJ3ywfAUWZVKyU8FpPfgbEZuGrvL+0wK7KO314MWgiyNa0wjSXbC91
 Gp9Dg2a4TTnAfJIhyPK0UJfLXq9JtsI=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b252272 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=j2lA4qITCwEF9Sj9PmoA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180048

On 12/17/26 4:00 PM, Ishu Brar wrote:
> On Thu, 17 Dec 2026 10:28:22 +0100, Konrad Dybcio wrote:
>> On 12/16/26 4:48 PM, Ishu Brar via B4 Relay wrote:
>>> From: Ishu Brar <patches@brar.si>
>>>
>>> Unlike the rest of the A650 family, the A620 does not get its PDC set up
>>> by AOP (the downstream devicetree has no pdc_in_aop for it). Without the
>>> sequence, the RSC never acks the second power-up ("Unable to power on
>>> the GPU RSC") and the device hangs.
>>>
>>> Program the sequence from the driver on A620. Like the downstream kgsl
>>> driver, also program the VRM command when cmd-db has a vrm.soc
>>> resource. Add adreno_is_a620() for the selection.
>>>
>>> Signed-off-by: Ishu Brar <patches@brar.si>
>>> ---
>>
>> The Sashiko comment claiming this write end up being inert on the
>> RPMH side is intriguing..
>>
>> For a quick test, if you drop this commit, do you observe any
>> change in behavior?
>>
>> Konrad
> 
> 
> Tested both on next-20261215.
> 
> With this commit dropped, first GPU power-up works, second one fails:
> 
>   adreno_gmu 3d6a000.gmu: [drm:a6xx_gmu_resume] *ERROR* Unable to power on the GPU RSC
> 
> and phone hangs after it, so sequence itself is needed.
> 
> Sashiko comment is only about VRM command, and I think it's right.
> Enable mask stays 7, so 4th command is never sent. kgsl does same, it
> writes cmd3 for vrm.soc but leaves PDC_GPU_TCS1/3_CMD_ENABLE_BANK at 7,
> I copied it as is. v1 of this patch had no VRM command at all and GPU
> worked same.
> 
> I also tried mask 0xf when vrm.soc is there (0x43400 on this phone), 
> I can see any difference, GPU power cycles and system suspend/resume work
> same as with 7.
> 
> Should i drop VRM command, or keep it with mask fixed?

I think we should keep it, with the fix.
Akhil, any concerns?

Konrad
