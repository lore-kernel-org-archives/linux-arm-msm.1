Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854742;
	b=xGhrDVr+L4uiQnVQ/B2X2+H4Qhh9GrcS+BMWS/BNbnKiMDQZpah/NtW7FwkucpbvUUHY
	 Rd0US84ELCAu+yJG+SqS46QF3DH3rXX5pbMK5lpqBK85uJ7CfVYiwij7b61TVlkY8A6Wp
	 qiyvF0jTLdY13hCwqGZKemPYKxMUUvFnuLEw4c8jZqt4ZerOrjThG3q0kys6dAvofDytg
	 r6hP7x/3mNKeziLYcx1KjJOyu9r+t6IPEzumD7qBCFXutAgybThnwHaMEDWWBEmpS95NU
	 lZFaQmiEEmsTb1Nt/hq9/5A24EUPwoEWtWQJlraZ/Jrt/p7EWQX/qXa2mwajz/FBrHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854742;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:X-Google-Original-From:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kNOhIKqi1Kpt68hIrYfmdFaKIrwaVaHZUw8T5+F3r5o=;
	b=Cu5fiMJcNf2FJ46qTZqrIcFjnNTN01w7OEPSbO+oezU65y8ZHfNOawFYae5FEW1TMJef
	 xTa7FWql//4lA5/oZGHDy45nItvk5t2adWlANykN/nFgmkmpkbcTfq8SKw0L93KBEkbcn
	 6W2NIHPPrNVCjOELQam0TLbsaFp9QPGh/wKADP7qjVlQy+hgXD99Uuu5kLsuLAfMq4emr
	 i0tx7sJNabXLYzlcOuo6nUp2kjr989+zNVQtN5UncWHQcAt+yFmkGDoimWyW465bPbDKn
	 FzNGAW54C9eqy+jq8tio0oNcSDFLF5rrFYfCQTfkIJrimPFsrbEqdWApel63Qt6PBWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TgBPi7vN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QGg/CxM5";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7644606A332
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7644606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TgBPi7vN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QGg/CxM5
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVFdv1036884
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:05:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kNOhIKqi1Kpt68hIrYfmdFaKIrwaVaHZUw8T5+F3r5o=; b=TgBPi7vN1P3+4i3T
	u+OQmUiK7oXIoKCGL+r0HstuPRiEWkCEHcv4s1U8nUBaSo8wvNIPAMB9U4gBFPld
	nRJJSDpwVA0HX7Likq1uLPdgjXmL3X9TasqTZg/Y03IhYLdysdyzwUGFicQ/WBj2
	RDHb39WiXrLWYgttAieXba0VyfNI6LWWa1ZaFAcv3mQHSeE7CJ7AR7U8g7btX/lv
	2wC7PvV9Mee2Hzm4v98r+XWpca8jZ7PquxXBgjekjxtaBLgx/Bwb5DtvHxjhpNBg
	aOyLoH/JaIyvD4EfaQGanNnyDoXYxhfctmDZUA8w/lCFdeh3IuLte0Oogyx/3dUd
	eEg73g==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rh3pm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:05:40 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f250928625so1200514b3a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854740; x=1798459540; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kNOhIKqi1Kpt68hIrYfmdFaKIrwaVaHZUw8T5+F3r5o=;
        b=QGg/CxM53RFLvnxzyuuuwRQmzTmuRqrYD0SKFInpRBkn0FARKXp2/riBPdy62LOTcN
         YRfn3YTVQwSoOQKYotXDwOb6dDiBjbANdLyqe/N/gNtKAZnFq0S7J5Dh+LRictZKxyDC
         duqltDEYURH985ALk7E5hhX1BJQiPq5yIksWggC9a7do1IMtPuqz5qSFoMnxfYk90KhQ
         F7FB/YBa4t1is/zCRT5m/Lshn1ZjZ6pkNyipiulsp9pPaAO1JUhXwS95sb9iuK3hccDw
         2t3f141uft4qYAnFWWy4WTEPwwmKsSDJlsLGI26qvWTXxW+39D5ginccM7mhNBpz+0/L
         Lrtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854740; x=1798459540;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kNOhIKqi1Kpt68hIrYfmdFaKIrwaVaHZUw8T5+F3r5o=;
        b=QKzZfo2Lym2wnMnEyEEmkBzaKiectW1HvEPJ8VRH9K1GMYhI1FfntcHm8rCSLw6Ej0
         bMDYD0aFh9ajhCH/+cHhX42nJ9yKchO8tH/enWiha0B4cz5wi7wCrZMBPSEZUKgsa6oU
         IkqsunX2BvbTmq3jSNnh+5CcBFvJHzRT96rhjUDzbvueg5Q8s4h28sQLlv7sHMe/eTe3
         +2keKm9dOt/Ua/4uk+MKb9r52+xKrY5kf7rreGdBiHyiV4Ydu+AkOo7NQHWxxXB54W8u
         kANR66TF4hOaf1O+K+R8ZXKsO6rm4axaZCL/hAtU1bYw2ogf6xC/Hk2Rs2MK11BI98AU
         NNjQ==
X-Gm-Message-State: AB4q+uHbmcnyUlU3m359fyUA5PnwIK2npyb6UjEbl9WXu8BiT4ZMIOyv
	A/dC1rv7+sz/6KTRnBQRP+CMvM/IV7OY3DpPpkn3gErvfJNQQUP6iR8+XRXSVV89/KRgOMO4I7w
	Gr3fvWn/Kcij4VAsvRYChrVaeSpi0C6Phx6v4di686bKaCEVy+UVHSyK4meiv100UBzDl
X-Gm-Gg: AZFdTZcHKoxurIcQvRFhyGhs1RkNZktU0pG4NNStEaOpmvU5q+q4FKx6JEweK4E7pun
	bGBRhjNpGtRwVw4vCujhchWoj1S1w90q3f8SL24BgC5ASGGRjagjwLco2r0PZGR/MCHfeYfrrJ3
	0VkAvqclCzrRpmLzXzK5WmffZN7XW4W8R6iaDmNHcaFrI5vvgXYZKpHcPMnOUjRi1cXOonEh+ZN
	4Vopb0RscUhcTYAuWhiNQfwhx55ThLeJIGovsau9PWZ34NbGeHlcvAeYkWnc/8Md4fEyTE49M+e
	m5ZMKQcstwKQUtTnZ0P8Xaehcls/aFsx3bCH8yMitlBrEo2Uaq1Yry2AqqnBkB2L3a3xoiEqWCl
	c5y63N3OUP9g8YE3uWXwTSQrVDkP1Wp4MoOAmtN1LC0AKyM6nGw9/t9JaTDPl9u7oOnn+be0Kk+
	cz3YlaixZBu7BsMj5RZA==
X-Received: by 2002:a05:6a00:4193:b0:8e0:9b97:67d2 with SMTP id d2e1a72fcca58-8f2460e33e7mr5691658b3a.50.1797854740035;
        Mon, 21 Dec 2026 04:05:40 -0800 (PST)
X-Received: by 2002:a05:6a00:4193:b0:8e0:9b97:67d2 with SMTP id d2e1a72fcca58-8f2460e33e7mr5691621b3a.50.1797854739525;
        Mon, 21 Dec 2026 04:05:39 -0800 (PST)
Received: from [10.204.79.28] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098690sm5429605b3a.2.2026.12.21.04.05.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:05:39 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <a768dfee-fcd9-4c67-892b-19c4f73817ad@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 17:35:33 +0530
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
Subject: Re: [PATCH v4 0/6] drm/msm/dpu: rework layer mixer allocation and
 mode limits
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Xilin Wu <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
References: <20261008-lm_fixes_final-v4-0-fa986071c3c1@oss.qualcomm.com>
 <396781e8-8115-4524-87a8-ec989330ce4f@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <396781e8-8115-4524-87a8-ec989330ce4f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfXxMulf2FmDedc
 qwp8y9M5om4nlbKk9Jw4cT3K/49Fx3acQ99w64dno4RZPB59kj7kYgiHuvttQluucnNKMQWLn96
 SjzvZbP5h89fSwwv9bsH+TdXt6rgeleGRCiYG+4GzQ+KPTAWAJcdE7KGS9IrdZKgrY/6+r2FQAc
 UvD09hl+7r7XpGGFe9NCij5K/lBtz9WcJ4+2edEfg/pIqjAnEc2EKSGQQjvihwLHRZ3BYSmU74p
 72AUq7O1OcEHMhIzB3AqRRejcmMDPrf5Wt7Dzjww6gUSN+LxbvjMmw2OddODUNbiyjKPP/6toNR
 /NwKwk0uZIdAv6HjGGTl0cKQ3yb2Zn3gDkVD41PSDP3FanOB/O5D7dE9GxDPMi/j7+Wjjr8W6tD
 xgXnoAXcGJ8XgVFkp38Bujv+xsPBYFpPcoAsrOgNYLB0Aw+Jk991Jcx+1rH+Lffj/17EFnJ9YKF
 BhGF0KeQFL2pAoqxZ7Q==
X-Proofpoint-GUID: kFTiCb-qCW-54IUkq_dBWjLxshWJD6pW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX6Fhv8jW0PqSh
 cytDGcA6QM9xuazPt23hqbIENXUGuZy9i0/3PmR30312ADu+mT8ZWaYfyb8m42Cd7XAa4N+NNAx
 tJqRJjWWW9J0RHH7afgNYbmW76cdMC8=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b291614 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tZXA9R64PLuooBCueccA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: kFTiCb-qCW-54IUkq_dBWjLxshWJD6pW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210030


On 11-10-2026 01:22, Mahadevan P wrote:
> On 10/8/2026 10:53 PM, Mahadevan P wrote:
>
>> Currently, the DPU driver bases LM reservation off of the maximum
>> supported width for the layer mixer and an arbitrary MAX_HDISPLAY_SPLIT.
>> However, these limits are not hardware limits meaning that a single LM
>> can support higher resolutions.
>>
>> Switch to basing LM reservation off of PINGPONG and DSC encoder hardware
>> limits.
>>
>> This revision also adds clock-based mixer selection and a source-pipe
>> width guard for mixers without source split.
> Hi Dmitry,
>
> I missed the ongoing quad-pipe changes 
> (https://lore.kernel.org/all/20261003-dpu-quad-pipe-fixed-v1-0-6a6a00917b71@oss.qualcomm.com/#t) 
> when preparing this v4.
> I’ll rework my changes on top of your series, check the topology 
> interactions, and resend an updated version.
>
> Thanks, Mahadevan
>>

Hi Mahadevan, Dmitry,

I think the LM refactor series should go in first, since it removes 
max_mixer_width.
  The quad-pipe series currently uses max_mixer_width to calculate 
num_mixers and num_dsc. That logic should be updated on top of the LM 
refactor series, with the topology interactions checked.

Thanks, Jayant


>> Assisted-by: LLM
>> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
>> ---
>> Changes in v4:
>> - Rebased on msm-next, resolving conflicts.
>> - Added clock-based mixer selection and reused the helper in mode
>>    validation.
>> - Added a source-pipe width guard for mixers without source split.
>> - Extended the catalog cleanup to newer platforms.
>> - Link to v3: 
>> https://lore.kernel.org/r/20260112-max-mixer-width-v3-0-f98063ea21f5@oss.qualcomm.com
>>
>> Changes in v3:
>> - Rebased on msm-next, fixing conflicts
>> - Updated commit messages to describe the actual issue.
>> - Link to v2: 
>> https://lore.kernel.org/r/20260103-max-mixer-width-v2-0-ef5d3d246709@oss.qualcomm.com
>>
>> Changes in v2:
>> - Dropped PP and DSC encoder width drop the catalog, they are now
>>    determined in the code by using the DPU programming
>> - Corrected DSC encoder width for DPUs < 8.x (2048 vs 2560)
>> - Link to v1: 
>> https://lore.kernel.org/r/20250514-max-mixer-width-v1-0-c8ba0d9bb858@oss.qualcomm.com
>>
>> ---
>> Jessica Zhang (3):
>>        drm/msm/dpu: check mode against PINGPONG or DSC max width
>>        drm/msm/dpu: filter writeback modes using writeback maxlinewidth
>>        drm/msm/dpu: remove max_mixer_width from catalog
>>
>> Mahadevan P (3):
>>        drm/msm/dpu: split modes a single layer mixer cannot clock
>>        drm/msm/dpu: do not assume a merged datapath when validating 
>> mode clock
>>        drm/msm/dpu: limit the mode width to a pipe if the LM has no 
>> source split
>>
>>   .../drm/msm/disp/dpu1/catalog/dpu_10_0_sm8650.h    |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_10_2_milos.h |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h    |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_12_2_glymur.h    |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_13_0_kaanapali.h |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_1_14_msm8937.h   |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_1_15_msm8917.h   |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_1_16_msm8953.h   |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_1_7_msm8996.h    |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_3_0_msm8998.h    |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_3_2_sdm660.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_3_3_sdm630.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_4_0_sdm845.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_0_sm8150.h |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_5_1_sc8180x.h    |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_2_sm7150.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_3_sm6150.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_4_sm6125.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_0_sm8250.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_2_sc7180.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_3_sm6115.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_4_sm6350.h |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_6_5_qcm2290.h    |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_9_sm6375.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_7_0_sm8350.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_7_2_sc7280.h |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_8_0_sc8280xp.h   |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_8_1_sm8450.h |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_8_4_sa8775p.h    |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_9_0_sm8550.h |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_9_1_sar2130p.h   |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_9_2_x1e80100.h   |  1 -
>>   drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c           | 82 
>> +++++++++++++++++++---
>>   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |  9 ++-
>>   drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c      |  9 +--
>>   36 files changed, 79 insertions(+), 54 deletions(-)
>> ---
>> base-commit: aac26bee2287c88af5be5a5ff96d783b19a28790
>> change-id: 20261008-lm_fixes_final-9b9a8d0d9835
>>
>> Best regards,
