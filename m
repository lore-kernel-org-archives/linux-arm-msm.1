Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008411;
	b=W2u0hYZaX3+9nupvXP5nalB3Jy1ozU57vt5O/tw2IIrSYqm+jsLFoKxrcqy3ekyA1d37
	 bgK6YdaeBNkY4G+JGyX8uwgm+245cJJLF/KZPyc4xc/UfyXXlCRllQCAu/9nV7/PaNknf
	 KjGQpFTdoG6PHBULKe445l/ohxbGUp0PMKGjH1ZrHtXdLHYsy38rpzeli34xmkti1BqTo
	 Hw9IuFgKvO6SsK5u4kDD2pK73oVk02xdw7wkFGNTmJjGc9TrOJC20wXvVBryxCfg5Idlj
	 WAEdigoY/myXVkyxc9ZdkvzbHskMM3W2iQkWhcqMiLqHTPzcVavq3ilC+kOXA6H7fPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008411;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cckA7TAIyyGRay4nMsMG2L16oyV4BkAydB9AfZwfBW8=;
	b=B1LYDQ+nRtbmq16mvgwaxgo8959a/cddMVBtJPLDn8ROHGfcwOyhKFy12iSb9XjpresB
	 Hkz/si27NCYfmOgrRnEdf0GwiFnMm/YMgN2flvyCUJUFbCD0ftAYpqowzZFsJoyoNUL0j
	 6m7hj128kzwDtd8UD0ubNJaGk/BAw3iGAP/0T2j+8JXlJi2ZaDpgcuHMdmLoI62f+7S1B
	 DjHUxrzBWv4qQfZ3FzEQym7VPTROiFP5JLD5fsFRiQhtx31ST9zMJLkc9+Y3VdIhh/NqV
	 noEfQF7+HEjWvOr8mvQT0B0j400DLRpm4bi3Tu0hO0AQMDpHKW2QKJRwT2lcs472MMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IhhEWqRU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PquLgVQN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3370606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3370606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IhhEWqRU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PquLgVQN
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGudcg1173572
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:00:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cckA7TAIyyGRay4nMsMG2L16oyV4BkAydB9AfZwfBW8=; b=IhhEWqRUWZKXp9Ax
	tfWggr6/ftjEI9F8S68zp8NtOFxrDoV1lqDervXgOD0aQvI1WH6FtGMh1QfHD0Co
	ubS1RXUdVX1ZX6ZIjlQ7Te9pYJh5f/D4o+/C3J0HOhA4Rf8JfAzRwWsLdm656RiD
	y3Ztt32kQoemYPa+EnWWObY2kjEf8ZG+B6ICcLrx3KORd4gNuzegQpHhvtV7ZHXc
	3Lr64+azbTvhCCPmiLuDzg9LR+iN3z0l03ts7iniupuUmcPChKbj/PDE/wqFnSlS
	2xbdWA6KtyhnA7TwUBPWKqfX9qFlHZlFIW123QDD0Ja0g6hb0i7AnZMHV0QkrZeM
	0B8cFQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt92bw9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:00:08 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso1706252eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797008408; x=1797613208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cckA7TAIyyGRay4nMsMG2L16oyV4BkAydB9AfZwfBW8=;
        b=PquLgVQNMMNHOs18FNxn52MAfJKQgMa9FgV0hsyFHqH7FwJvcf+YFhr/bZkTVP5L0X
         XJh8BoFKXyktQ1OSPoi2CnrnVFBflivr8LDGXx1EgK6k0nth/K37y13Ng7LDdRkyRlk4
         aeiy3DMxXs2fMlsf57JmmxfyA4syqDMq1gzRcz2mBxuDklUzB2t/Uur+B9QzsY9LJxzg
         yrSzTRpzyzz0WscrLVil0IzZ4tKMy0t81sGHje/t5gR6gbk1zOGAZn+Wddf8+XSmYHpI
         eg3utPMPAHOstv5TcBerTy5SJFYvINX+RpJeDK40CnDFVRN+e8I5unJzpAcUxdWM1nly
         HZXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008408; x=1797613208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cckA7TAIyyGRay4nMsMG2L16oyV4BkAydB9AfZwfBW8=;
        b=I4/rq7hkLNBJpQy37woUWFbQwZFXE8ZCxFajif0HkMHFij6I70Ab1Q1PqvbdE3OAaB
         MGkc+YJg0noehYSTPvG6IA5wrYXevV1CkcnhRkafWbCgSVoA0wHdTwuT8Sh8droH7VgM
         Qvf4UhY4ok4oCYnAtytsMy2XT2+eBHmRVBIdcJGuu0OhyULtD0ChO/vfqrAT+CBSe/oT
         ENrjosvJGVCC/MMuutKcIblC5W2pf4rrmv+SYOI56dfxznWbq2hh6gECyvfKyM79cCaM
         nRL0D/EVPap+QxNr0Mj7AIqhr0jU58XNGNY4sel559hbhv2+ku4yvMe/SZI2kZT4Lm08
         JgNQ==
X-Gm-Message-State: AB4q+uHQbFR1xIMV0ooVSUF80rjqPyxAqs2av3IXnFiZFnXj9kMAdds5
	2uEBQuOwgUqJCyCjAaPy+pFCZ+h2IvbTNAmcF9x49ImIsSA8rWCPFXpCZpu1hEVZwCaq2H2qQrm
	09oGiPYbSnSf4qibCw1Upd1+uEzH4yQU+DKA/S4MnFqIqyVR3rxDll65AiwV1uvh6BiVB
X-Gm-Gg: AZFdTZeF6gdz/EgJoGhN/ObeqBQER8vF3rPfxcv5i6jYIMj4XFOUaImvCVIOYYiCG05
	WlXt9zR7OTTwYPEeIVZ5ELkUWSndSRRuN2qWIvevNS2AA+Yfaf8lDE07dbAgilfg5OWLnz55Xgv
	Y8y/kigR33P5k1iUQelb0+vy4RH8z+pGYnzTdYxvA4pWIrJhHU5ZI+Kzj1ToXw32Q6fifvQiEfO
	0oI5Rvsu2ko8HA9ZU1BSFwTUj6+zMnL0HOKRKc+5PS5dPvSyEmxagl1a/w4ikCt6NHJ6xx/Ybzu
	lxCNk21aUZty80osfPj5Wdo/eYRHsBJAM97dOfxQnv7yGTC4SYet2s92eUkni1cIUWSYydty3IO
	t1QShfqTnSvJQkOmgQTNxj2z1BN40Bt22RK1dFqo++PyuxKCV3ogTJ8oLFLZUGTjYQdM1reCOJd
	+KT0k8NUbqP4p2vwxaUiVxhEI=
X-Received: by 2002:a05:7300:6d22:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-389e3605fe8mr3177471eec.24.1797008407635;
        Fri, 11 Dec 2026 09:00:07 -0800 (PST)
X-Received: by 2002:a05:7300:6d22:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-389e3605fe8mr3177417eec.24.1797008406742;
        Fri, 11 Dec 2026 09:00:06 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77968e2sm7694009eec.16.2026.12.11.09.00.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:00:06 -0800 (PST)
Message-ID: <9857e4b0-935f-4f47-8097-03b73c0a2ed3@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:00:05 -0700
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
Subject: Re: [PATCH] accel/qaic: Synchronize access to dbc->bo_lists
To: Bilal Hashim <AeeSec@126.com>,
        Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
        Oded Gabbay <ogabbay@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261129065740.864-1-AeeSec@126.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261129065740.864-1-AeeSec@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX2PWXAfhi0DmI
 wxl//CHqdT5nUz0ktgF1x8lD6JlNKTceV7LJqtFNIOoLudlHbW1YnrI7qxgcogJHk0u+c6Rx29n
 0RMdS/fTbhFL1Bp7LntZ7h393bkUHFw=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c2c18 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=gnbuhwpKAAAA:8 a=4O3EUyK0OcZbYpYB6GsA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=HL_VsaX-4L8esMsM0cMV:22
X-Proofpoint-GUID: TWr-AwwpQIsVaAd747jqIjXreaDW9QAh
X-Proofpoint-ORIG-GUID: TWr-AwwpQIsVaAd747jqIjXreaDW9QAh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX6twGOgyMvwc+
 4sgNY5TboN5WCN+XkcF1gSGAyB5Tuy68RjNn766IVK/tGwl2YaEAHmPNf25mXpF1bvsluNcIGNo
 NgotGlltXMj39XYWqrVJx7tjwnaPI/Rk+bZEfL+7FgNVvpGoei/HTvyWRX/C/sfwdLDOHvEaOQi
 9vPn0wFIB6L/6ljke3oLuRBPcYhZvCnWsnO52z6keOwNSGWb1iNnLMrBa2HwJyryVZBBpY8VAkJ
 txo19DR6qwfIU/SVcEujbWAR6Hz2i0HCq9IPfJKFLeFSubq1Rm4DbWCATwGpJ3PaevgCjJhlNZV
 TXryMqJ2jOhhgql0O2nlBIj/FYBw9/s/aaj3DyUE9vZa4EbiEXHyy0rDO2PQSBPL+3Y0fbDoeTN
 /8jbWZ7lQjJJ4VGh/9Xjmsd7OFvrCPknkonMSI2MgN5bYcSd4/i+DU0m/BzdgYzXyAmoe6O6yqP
 Ei8gMpXD+Z0fRa6BcHQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110067

On 11/28/2026 11:57 PM, Bilal Hashim wrote:
> Each `struct dma_bridge_chan` maintains a `bo_lists` linked list of all
> sliced BOs attached to that DBC, which is modified in
> `qaic_attach_slice_bo_ioctl()` via `list_add_tail()` and in
> `detach_slice_bo()` (called from `qaic_detach_slice_bo_ioctl()` and
> `release_dbc()`) via `list_del()`.
> 
> However, `dbc->bo_lists` is not protected by any lock. Both
> `qaic_attach_slice_bo_ioctl()` and `qaic_detach_slice_bo_ioctl()` only
> hold the per-BO `bo->lock` mutex and shared SRCU read locks
> (`usr->qddev_lock`, `qdev->dev_lock`, and `dbc->ch_lock`). Two threads
> from the same user concurrently attaching or detaching different BOs on
> the same DBC can race on `dbc->bo_lists`, causing linked-list corruption
> and potential use-after-free when `release_dbc()` later iterates
> `dbc->bo_lists`.
> 
> Add a dedicated `spinlock_t bo_lists_lock` to `struct dma_bridge_chan`,
> initialize it in `create_qdev()`, and hold it around `list_add_tail()`
> in `qaic_attach_slice_bo_ioctl()` and `list_del()` in
> `detach_slice_bo()`.
> 
> Found by manual code inspection.
> 
> Signed-off-by: Bilal Hashim <AeeSec@126.com>
I acknowledge the issue you are pointing out is valid from a code 
inspection.  However, I do not think this patch is a good solution for 
it, and therefore I am reluctant to do a quick fix unless you have 
evidence of this issue being triggered in an actual real world scenario.

My preferred solution would be to have a singular dbc lock for all 
operations that modify a dbc instance.  That minimizes the number of 
locks in the driver, which lowers complexity and reduces the chances of 
lock ordering issues which has been a historical problem in the driver. 
Attach/detach is not considered to be a "hotpath" of the driver, and 
therefore an operation specific lock for performance does not appear 
justified.

I know someone working on this issue, therefore I do not feel that the 
issue is ignored and I would really like to have a proper solution.

In conclusion, as things stand, I do not plan to apply this patch but I 
do appreciate your efforts to look at the code, find an issue, develop a 
potential solution, and propose it.

-Jeff
