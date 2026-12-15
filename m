Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325368;
	b=zLUKnLbZDlkk+8atdX7DNKbUKWVdxsLEn0MFdnELsWoOLmcss6wcGknMzXLHohezCVmI
	 f8ZsnvCVaaD0lPkJB8UHBr3ZPNneyTDSwQmPXRkl5aTqStQanCN/sGesiLBYzzs0tjEhi
	 F0KD9FAwVLzepRdjLtQHk1OIbGZSJgzx4RERen4vE8fsTzxmOUo0GvVrnVHwI3AUTCtBr
	 fwH0vuqeFJsA/RqSOCcpfONczFSRsXeKpon1e+D4djGhL1cxTV/IxKyomRAXGaLNflE6w
	 +nGE7k4jFu2JK+2Z9hX2sCR3ueg1Z/nA4OL+56bHKFWKrJKF90j80V8M6ad5JXxWYgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325368;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EofTE4fwQzq2Jgycta4+BJCe3kPLXNL9PDjed3CZ1Aw=;
	b=p6f7A/42DBXM7PKCdbnKiCfKRs+dB5diz0AR5hADoHJcVlxIJY9bK1u3CQ6X1zh92Gn0
	 E0nCdrrdemRNZbDoEdb2uPcwLdFXryIL3ISTtBgVmkmp7qEB/DWbvUqa1WzcYjsQSeRBO
	 LTJWYaVle7eQhyTD8xX7DwLPp0WaJ4u+PbaeWyU40cjS3DL9Lvcd+hCaBStveWwZ+5oRI
	 YHbHASle79uaSY0eFTkxoeLm6aCpBepikYyDLE/FvN7oCmPHp39U6KStmuvPQJ09/aer+
	 puP1r0U0wscrg4EIamP+dCmu7SsJtr1npo26JvuO6UQvHWpWMmK9ksYkLV9zNkWzJqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SIYcA6N2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ak1UuFyF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24862606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:02:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24862606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SIYcA6N2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ak1UuFyF
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GHGr4125896
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:02:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EofTE4fwQzq2Jgycta4+BJCe3kPLXNL9PDjed3CZ1Aw=; b=SIYcA6N2oi1kdiIW
	CaSIsW5w+GooEGrNZ9mDbz9Ey5A1FJbeVt/t+TEVXZsp5q5sIS23QA/evb2/AhX2
	g/c7sKGq+vwF5l5vyIN+D+XOOC7USRqC9uQ9MqbRg+3KstOtJC34cqdOrt8Ib84I
	+vl7F4iaPjnDro+gcwqcUyEY0gC36xcm/Ld1vteuaOZPjgrtcT6eXjMe4z3Fa/Vq
	nGI2CAJor1ne7y2mwbRUm3QjXQ9V39igFrntslp3Lz/jdhHf/mkkrUVE8RjnOefr
	H3Y1iglYmFoA5K5WYcs5zjf/o5qZzH5h8Lj/BFIbUlrfBwzRUNHP8XGeKcghlcez
	Ez065g==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1smv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:02:47 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc2c798d76so10166137.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:02:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797325366; x=1797930166; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EofTE4fwQzq2Jgycta4+BJCe3kPLXNL9PDjed3CZ1Aw=;
        b=ak1UuFyFfMGZUUPL9mJ/sCOYJziDesDSmgX87+kemQ+HL6MavmIywy/MTMfqN39kCp
         qVJTm+E7lndemsMjrx8vx6o0lAk+uUJBFRiDP+I+g/zbjaTr/8wWd2yuyuVbwuC25J7y
         Na0b4Amrx7hxwNTf1M4c5dxsUrS6asA9j8+T8FkNzjyvjXkrYZSzU55DFpQ5ycrDowEc
         MXYUdedhOmm0C0H2Ond/MOnfwOXwITCG7xkoahnFyNNyO4GmMbEsHhZogeQ4Jv92zGIx
         P1Y6Xr9fTd5elKPxl2U8ZnsIYZopuYf/pSeHAkBEzamm6HrT7zdqUVuGMx2FG8JVCzh3
         z8DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325366; x=1797930166;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EofTE4fwQzq2Jgycta4+BJCe3kPLXNL9PDjed3CZ1Aw=;
        b=K5DCBytgFWE4hRRH5ssiu/eu9t8XcCUjvjT/Rhlv2mO1wJ0AaCLNYLTai2dv1W/zbu
         F1iGC1qD41y/HSDxQpzNNFDGACfmds7+jzc1r6c0Pczmej/pqA6kvhZxS6czkPcFkfuZ
         Xls1fFu+jRaLWYo5oHgJGUqsMz1bWO97HtljctxvKp3YMDtXV/CNjRi1Qi59hjMLPQsu
         xTuu9CjJyb5glgmf1I7acwV/mrX/6qKjcaYMscQxmZfhrHmfyT7CfTWsoMp3NPe1pkzI
         lncs9lYp1iJppphK90h78Ol/mswniljDTKSNEJavMX05G3Hg2WZd8K+95GlU3jU4LyXm
         ADwg==
X-Gm-Message-State: AB4q+uGZbYUQ8FyyuqAxK0ynoy/QdAwdus2bjqBeebFHYqWhm+Jhww5k
	a1d8CNkWNKcgwcJ7zhPbAq3uFU6q3rxgFwr5+elNOCVtpit0Y4zCJRvmBNod7Cqhm7l7LFXXx7r
	oq8PI0xCzvdK47rDQ59/8FSVk4qAMHPj2H+MmsxKe2vo1RB7wA6xgII9eq+g1gK482E54
X-Gm-Gg: AZFdTZfUOsadHuhMWfJWAcBL37erdvmpaIpNSx5UeAi+UI2U4YvnX2UYUkANhE6W6Js
	ggGOHv4qGc7u/Y5R3HihR0b/uHS/SHEHems17fl/Z1cmUlyZwyMPaUE6El3u8HjSBks0U8ZanSL
	sF8hbo+BX4EltfpIYQ0tThyzEf/q5pecDBiToiIrZkJSqc06LWi4ju7Jz/fLdpCKtYkks9GYbzJ
	RYPjVCemWVBMUi8oMytq03T8R05R+2bOV6vOvU/bqE/PV1vGfrVd3twyCPPqnFLCnlRw0QlZh9r
	WuPpR49GHMBK8dYBTHsFcIX+vwVouWWW38mzUp6ywSQE5VDQ6xCZwopQrCAbKvPXog8xUo8DVfL
	kp7Ucr1M63yLmgzSHIp6MCdmhV3G2LhJupC9kN4dNcLX9mO+7VkAoMDFJmCEPykuq+KA1qSo=
X-Received: by 2002:a05:6123:545:20b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1a17904e1mr456618e0c.4.1797325366024;
        Tue, 15 Dec 2026 01:02:46 -0800 (PST)
X-Received: by 2002:a05:6123:545:20b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1a17904e1mr456588e0c.4.1797325365479;
        Tue, 15 Dec 2026 01:02:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f89aasm34644966b.18.2026.12.15.01.02.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:02:44 -0800 (PST)
Message-ID: <6d804e62-fa3e-4fef-89e6-4e8082ef3a5a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:02:42 +0100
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
Subject: Re: [PATCH v2] drm/msm/a6xx: Create preemption counter record
To: Connor Abbott <cwabbott0@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sharat Masetty <smasetty@codeaurora.org>,
        Antonino Maniscalco <antomani103@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261210-drm-msm-preempt-counter-v2-1-c4db29e89d2d@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-drm-msm-preempt-counter-v2-1-c4db29e89d2d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b210237 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=nxc2Yfz6bPE9dFclU54A:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: hpS3HSykNRPGQQlVHGv7Stf3D2PYs4wa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX/R9EJ9kN22Px
 d6QDIidcsBhwBOVoXxE7ACqxtWKKptUOxHZBFXutex6Dc6rwhnXhEBZ0gvtgcKlwhIUDimscW6G
 JplUWhEj+TeZMsJuWOsrwyJwEOKDyPrcTTy0voQhHGBzl6OJt0JgC9r9BoJyBN5+wIFANATGfCm
 hqzXlV8xV3DOwiHWZIyewI/eJdUboUjwq4mIFEqbkLJz+L+hHbOPdAU5jRrWt77keOQ6tNbJyJf
 CyfF1rWIqOkLrGJ8y77xBx63KxmAOFzRUgWuSlzyLERmkEsNCKvbfsIPYb0/KQLXWZDFexx82dL
 Qsy32c4Rjx/nv02xnaTp0BaAwvYYQFck+so5I/8bM5qdKkTviGsR9q187iPM5iu+REUDA/2RXbX
 BDA4puIQFHrGrxkRsAHqXTu6KoTw51cegaWLd9rq9pl2tsaJkOiNgEvKmH2u6x1lXt+lxsbl7Qw
 L8xFdj8ZVydMDkdB92g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfXz3EqRidPRBEx
 /lvttO31EAafjpToHvjUUvbCFCKaQxHVi18z6lpBX4XwPgOgp7m4BFiWOWeI3IvhBySNYm8XwwD
 o4fKFJQqCVRGOEJwplORNGpWTIupC6o=
X-Proofpoint-ORIG-GUID: hpS3HSykNRPGQQlVHGv7Stf3D2PYs4wa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150035

On 12/10/26 3:58 PM, Connor Abbott wrote:
> When we initially brought up preemption, we thought we could skip this
> because we disabled save/restore of performance counters. However it
> turns out that the counter record is also used to save/restore
> RBBM_PIPESTAT_* counters, and these do need to be saved/restored. Create
> the extra preemption record and set its address in CP_SET_PSEUDO_REG.
> This fixes save/restore of RBBM_PIPESTAT_* on preemption.
> 
> Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
> Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
> ---

[...]

>  	ptr = msm_gem_kernel_new(gpu->dev,
> -		PREEMPT_RECORD_SIZE(adreno_gpu),
> +		PREEMPT_RECORD_SIZE(adreno_gpu) + A6XX_PREEMPT_COUNTER_SIZE,

can/should this be a separate buffer?

Konrad
