Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981471;
	b=jolR9+4SouNwUnUb5WLpIpLRfM3IBU7yjrOPMEp8U/LWDuCnVpH5hw4/p7f2+fxekgBj
	 j9cNQWWseshiYJUF8HBiI6q8XtSHKd4XwIKStFcMnOlhDdTM9kxXrAyIpFLz7lQizCcNB
	 qeQz97y8I84s0Fy4OM7Nf9+yvGqNhmBTV1DRyBLzjmVRNOo4rF/T+M8abKruwdNdPuJp+
	 EphCysPPZkP069i5qTd6gy8gG5A/NArNP+uHx6eVPaTHwi+3kE4J60P9yiWde+2STBcMK
	 mbKwBjuBV8/rUhEscWjNcqtbvVNxsBut14DLXRG0Rqv+uOg5a03BZWtvuyj0lgERx6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981471;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rN4EgKdTBfpal24RQjbc43mRFzX07nO3B67YVUpMX/M=;
	b=QzbozrQyQZCUmHXj667uQyuOWFeXB90FtMQSMWO+LbuMJEKSB8/EWjprOplawkYzTf1m
	 JW2WpTIzZbsXXp9m7jkv8cIp81rzd/4DBG1s1H31LJf2im8Us48JHVbMP1O9y2c1Kege7
	 TARLuxpdx9AQr+uHx3+QJm+5sDQuxL4XAy+m2xcOYqqiJk2wnXudewunRSLOiGYgF5kPc
	 RyXV+wkubHwPh5X/Zedl+U7KC40YAESGrbZpXawrlyC2A2idiDS3klpjJiQDMgRRFm2bK
	 iKnk/kkxs/y4IQaTzJ2bVj0MgDmRYg/6YOrC2P44riXXOsQCpkclcCwckkAUQ2OobJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DGOwI9PA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdiMi59Z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213EE606A329
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 213EE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DGOwI9PA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdiMi59Z
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8poQS904612
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:31:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rN4EgKdTBfpal24RQjbc43mRFzX07nO3B67YVUpMX/M=; b=DGOwI9PAW0vVYj+Q
	7E6GxwMou6DHl6dzZ5jKgLYNS7Qj69ypNf+TZJ2Q++MYd/J5nuR2RVQhEeuhfA2c
	aUUpiXadrxK+Y3KBx1mPsJtZp8BevIgWKv6I/BDE3tKLD1V0vjLO4LjH8B8UCphj
	Eh06VsnkbyGXlwlKE7fAB/7EzM6Bl6tUm4j1d7wVoLbM6StVAOjamiDd1GwyNb6E
	z+Q5DCwYSfwZC6Yl0zW60bO9wWrUQP7JEMwAirLInIGhjO2hSy5lQZWsEEn4FCUm
	J6Uh+ywoRKzIVaw3IijBITmApLJMDBOZQdq4Y+Vtt2dJnHbgtY2goDLqvmdgqmYT
	BfQ2YA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp9ta2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:31:09 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536720195ebso8975521cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981469; x=1797586269; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rN4EgKdTBfpal24RQjbc43mRFzX07nO3B67YVUpMX/M=;
        b=hdiMi59ZbNJObOMblKB2AixaxHzoCnceo6lijxtaIRnp0QEyT4K+jPfQhfQWXqUqhl
         VuL7592/PDOkvKSxfFIE7JkMkPPSHvMUgtWgafCj1ZI1nHkK+6iULWofU2JG4oF/HAaw
         Y2oqTKXrP0DRMRYJMjtOXpPKZmu9YT0ve7Ud05v/FD0J0x5ySQvYX3Z1fmkGokunSvHk
         wY4bd8aBMeUuZWoOCW9yRN/JOvqcdZ0cCupnYDrOyOJo1HMKVUU38m9yYhhKcQVcK5Ku
         5mWK35FSzDTxGJdNHNjZKB8rLCAXgI0zKo83Jd6RQ3gQ7jGBbndGFOTRtCyeBofu0RjG
         /Qnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981469; x=1797586269;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rN4EgKdTBfpal24RQjbc43mRFzX07nO3B67YVUpMX/M=;
        b=nowmMU3nRh7nMPUa2OuYyOVa6r8SGI0DRrzIzO3xfphJqk4ynxlBwnpRxx5cz61y6D
         xoVqltpLfVfB8/9aqAKuKq5XdLa/U0CF56zqr3eIW+h1iqlDkKNZaUWuDc7vBzR6GTsb
         Iy6PZVRGHB28CzAWvxuMQKzJZyVZRSOVE3Ym4gIP9kVldWxDtSSUoqDxpbFg0j88NGkH
         S5qZtezVn3unsKA5wa8/LnuANpgPNBfD+uzJE6VY/O2BCT5aDKLnC4bgGk4OJCFBG2M4
         2bXtCe1E6guqKdERkLi82qJOGJsOYOvI5+eQ+iruKM4WTUSX4Oj3HjDT6i2JsTnD4Mla
         D3Tw==
X-Forwarded-Encrypted: i=1; AL+hErFGbUii36taORZXqYejNhnMmskVjyc/vzCMSbEyBEUgD5MRUC2OYaP1XwrS3SqNBAS0ZqmPsDWq1qyMgKUw@vger.kernel.org
X-Gm-Message-State: APuU4Z8GE0uuEbHkuhjlIKenDAASuYuwdyuM+xyjaInP25zbu+Fsoyjp
	cnG3LQDRHVZePncF6ameSKcSXvLK4yFWSBcyohs0cO9gc/hhKY9iROn9w6o1BtFNRheCEvWMHre
	qoDBMh5voJGYtdtephK2Eq2BlN26JhLZeJZ7XLP81K4oXWPKqxzrXR3xjoPeAGyI5a8Oa
X-Gm-Gg: AZFdTZcdbJkyDcYVl8EQiUI2Vs8hDFHdocYrP2Rzs6cOKWM21yojg9p9PkvLihQzlyp
	38Rx86aAx5clWtkopjzYHL8vM+XMskgTO8TCWEtJ8GKY/WLfEPiGgFTtRa9XIthiBWo+yo9ddTS
	nR9fv2E0c9Z4N3NQPK8KhCLvPrm5lcPs+cHu6rgO7DH+9gcOSLXszkz2cRWUwWkCVhLaxJ0lvPR
	uY/J/jw/69iCHr1nAkGVsPDIRyJprWPaDf48sGY22ifs/gMsrfyCJWvP6JYieQvbquYd0lxRUYU
	u7pS7g3aUeTOT86fjijZpLKT8aK8+28WEQhAlVYQfBT3tt3giYxekLAN5t7O9fKBh4jVNt7X5Vp
	+H0TrKkzSJS2/V1nRZIJ/v567M0SBuh+UsAYr+IcpSejimBC7wvNPKZYUnxJB+H/wa2so3IUGn6
	9zyEoDTvzCe7uQeQ==
X-Received: by 2002:a05:622a:651:b0:55c:9c2:f3de with SMTP id d75a77b69052e-55e991f26fcmr38463471cf.64.1796981469172;
        Fri, 11 Dec 2026 01:31:09 -0800 (PST)
X-Received: by 2002:a05:622a:651:b0:55c:9c2:f3de with SMTP id d75a77b69052e-55e991f26fcmr38462981cf.64.1796981468512;
        Fri, 11 Dec 2026 01:31:08 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7836f4sm35132935e9.8.2026.12.11.01.31.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:31:07 -0800 (PST)
Message-ID: <72dee93a-ee97-41bd-93aa-a6a423e322bd@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:31:05 +0200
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
Subject: Re: [PATCH v2 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: Georgi Djakov <djakov@kernel.org>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>, bod@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-5-atanas.filipov@oss.qualcomm.com>
 <bf1acd88-83bf-4c33-aa81-d38ac66285b8@kernel.org>
 <e91858b1-0282-4165-8f51-b9e9e60ba1a8@oss.qualcomm.com>
 <271b316f-d99e-4030-b2f7-f5bef880cae0@kernel.org>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <271b316f-d99e-4030-b2f7-f5bef880cae0@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX5s+FqKvs7GFy
 A1j+QKWyOTKMfFb0hrIL3Mm6eW9wy15W60k/k60aDT3WSOQDsIjFGTH6jXV95NpzxlzTztvMFIk
 COOz9kXrW7m+GJs0uDO7Iv2Q5DsHdn4=
X-Proofpoint-GUID: 11qL8NGDIkTf3g-scfwvJEdsg9xZT-EO
X-Proofpoint-ORIG-GUID: 11qL8NGDIkTf3g-scfwvJEdsg9xZT-EO
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bc2dd cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=9kV24CoqPET-6cmp8SkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX3BrSKJFYB4xo
 cFzlmUa5Zhpd92cDSHHRwaJwvOHlOe/Xj00MjyEhcRZF6mKRyaUiS17/t7DFaIzUtAzjVknoH3t
 1urJS2xfE6vdn9J6h7DNPO1iSv8QMqpeoysAgYEfhgRx25AfAsolsK72SACStg1j3ykm3G8neIL
 1EqNxFv/9SUu/yk0y8OECYiVDxFT6N0OIybwHgqaadp4kknTuKS0SHBxHHxIPwRsK2BeDOl+cgO
 Mk4ygPb3TWrKOovRgvKb3CrgmF92yVCuUg3ot/VvWERlJAYI+YD4WnzQUHtSRDbpgE5oxq3Sr/J
 uoSRAoql5T9jZjc8J2Z0cNX9ogawsXsaLnim97Ru1LvE1yXQFCrgULaa3iudLBerFnkZ6C2PmzJ
 ZckGZzGdY6QJ61Noe2v7YVX4olHFAE15hao5bBRvJxzafI62qooD4vFPnd3vZzAi/7mxkgqICnW
 LVbfl9A+Gi5wmvJb7EQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110037

Hi Georgi,

On 12/11/2026 11:12 AM, Georgi Djakov wrote:
> On 12/10/26 3:33 PM, Atanas Filipov wrote:
>> On 12/4/2026 2:25 PM, Georgi Djakov wrote:
>>> Hi Atanas,
>>>
>>> On 12/4/26 9:53 AM, Atanas Filipov wrote:
>>>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>>>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>>>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>>>> aggregated votes, and the rail level through an OPP table.
>>>>
>>>> On every runtime resume the driver writes the static QoS settings and
>>>> enables the camera NoC error interrupt.
>>>>
>>>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
> [..]
>>>> +
>>>> +static int qcom_cam_icc_set_axi_rate(struct qcom_cam_icc *camnoc, u64 rate)
>>>> +{
>>>> +    unsigned long freq = min_t(u64, rate, ULONG_MAX);
>>>> +    struct dev_pm_opp *opp;
>>>> +    int ret;
>>>> +
>>>> +    if (!rate) {
>>>> +        ret = clk_set_min_rate(camnoc->axi_clk, 0);
>>>> +        if (ret)
>>>> +            return ret;
>>>> +
>>>> +        ret = clk_set_rate(camnoc->axi_clk, 0);
>>>> +        if (ret)
>>>> +            return ret;
>>>> +
>>>> +        return dev_pm_opp_set_opp(camnoc->dev, NULL);
>>>> +    }
>>>> +
>>>> +    opp = dev_pm_opp_find_freq_ceil(camnoc->dev, &freq);
>>>> +    if (IS_ERR(opp))
>>>> +        opp = dev_pm_opp_find_freq_floor(camnoc->dev, &freq);
>>>> +    if (IS_ERR(opp))
>>>> +        return PTR_ERR(opp);
>>>> +
>>>> +    ret = dev_pm_opp_set_opp(camnoc->dev, opp);
>>>> +    dev_pm_opp_put(opp);
>>>> +
>>>> +    return ret;
>>>> +}
>>>
>>> Have you tried to run this with a real client and PROVE_LOCKING enabled?
>>>
>>
>> Thanks, good point. With PROVE_LOCKING on RB3 Gen2 (SC7280) and CAMSS
>> as the client, lockdep reports this chain:
>> icc_bw_lock -> prepare_lock (clock calls in set()),
>> prepare_lock -> fs_reclaim (clock registration),
>> fs_reclaim -> icc_bw_lock (icc_init()).
> 
> Right, this is what i am expecting. And there is also an OPP call that makes it
> wider than just the clock lock. The dev_pm_opp_set_opp() under icc_bw_lock also
> takes the OPP table and genpd locks for the rail performance state etc.
> 
> Probably the best would be a commit step in the core, outside the icc_bw_lock,
> if all this can't be handled in the OPP layer. But actually can it?

It seems we have more general issue :/
The camnoc is real hw block within the camera subsystem and as such it
shares gdsc, axi and ahb clocks with other camss cores.
So per my understanding it holds the requirements for an interconnect
provider.

However with the current icc framework and the things you have mentioned
it seems we have an architecture issue.

Maybe the main question to be answered is:

Can we have icc provider with his own clocks and his own opp as of today.
And the next question will be: shall we support such an internal interconnects
in the ICC framework.

~Gjorgji 
> 
> Thanks,
> Georgi
> 
>> In v3 set() will only store the target rates and queue a work on a
>> kthread worker with SCHED_FIFO. The worker will set the clock rates
>> and the OPP outside of icc_bw_lock.
>>
> 

