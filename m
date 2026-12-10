Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891474;
	b=d6ktq237YUOf4MArKS2sBdwfhfZnJwf0GlKcquym+i8CKw6EZuef3mZf7udRGsJgLCvV
	 9UgzM0k/eeC0xDCAYpYD+OOyEiC6Kjn65OCZvbj/qpdkb7lggmuZJX3sYzO7O+aVTLIj0
	 TQM5oqrwe2koTylPnRKs7oRKO7I8uW6viO4LFCbuLLj9N+dMvAgeyBpRG3Qz9LCP8oAe7
	 T4/6YQ6UTtJ6sO6xpuou77Sm2j10wBo7pFdHaPtHgrcbfUNIhZ5rnYln+MAmc6w1b1EU0
	 VB6BL9zH9ZfwBBAlUQPNxmMe6MLrhhDRxbIkzZ2syUYIoLEGNQd1S4DNTmKpms1Nz4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KSaOfve6jobmeslG8jW1am61LQDiFgM1TsE4twBdIGs=;
	b=LV9z/LCrs4O5YAUpBX9vZxC6/BzCO0CqUK9tiuhpoTkL8MX32Jko/0pQflZjbfpvGDiR
	 /79E/nAwmWcP/kxVVORh26GYLgdAg4izIyRCdkFPtek24w0N2SBFboLqFuEr4/OvIf+Kb
	 9qvSsv5KRDeuqVFfdpt5iF1Ro6YGBGLIn0Mz17eSvPdi8id+jVn3D3F/a4YQvWVEhq9X3
	 i4uVNxira0hQ88johIdsNe4J4ZaqxwmoSX1bAUv6e5qNQA5BxNJLAEPAMVPdUgaAz9mlh
	 b7iMCNwnz+XlPa+fM0ehsO4S9tzPydJuMqZMEwiXf6DzFxRtsbaDBF7rRWealhKN9bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IXpt7t7p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GdcvoLH+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7FE606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D7FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IXpt7t7p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GdcvoLH+
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5xuCn237506
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:31:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KSaOfve6jobmeslG8jW1am61LQDiFgM1TsE4twBdIGs=; b=IXpt7t7pGWAkphCC
	yPOKk0KsX31rVmmLH6Y1rdH7meFT+mqN4s00GNerSHjRiyaQkeECF9pVr4YSfOKk
	ENCYdNpkOrB0QEVD3MyeaQ/JYjeQkE5+Yd+WjOvfXCX7B/DdW6eFvWZw3bc0n2rx
	EpRvQlWHfyceOKkpQMowb38GWGaeZtzSa8Y3MAe7NupUJIA9CFCdEWpI1CocNRrs
	4S6CSdAnoEF6gWy3nuNXRWtEpd629C9Dv+CeHyzwei3OliatX06bdCCNk4r/8qNH
	Zlood9GhghmGe6bV9OWXj+uz0i7hnzXeZXywLKA8Zy94bYkf8YxsCEtpZm58QaM1
	8+olcA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqkteu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:31:13 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso494103b3a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 00:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796891473; x=1797496273; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KSaOfve6jobmeslG8jW1am61LQDiFgM1TsE4twBdIGs=;
        b=GdcvoLH+LPlVgCZ6re89+sHgqhsr47cnZhqfPSLtzJAUOU/3EZdjNt96peQrUmXrAm
         OY4uI1KdXmi7XmH0nRGaeRSMjCPCxAOZUnvhVVSO1I+B3r7LOle94wIFy/kmimblbGuh
         doFXlibceMV7K03bocioEul2meTkFIaq1nkwsz8XXf3DDWWl2KNVoUct3Zq/qJrW5ls6
         nV85QrDc0QrgWicruy/DM2yeT3wvLxU3+gW7BftrmxH4kFFWCQoAROK8Dd59hyRO1400
         TiZ0r3/eNhChv7Ikut7q/OLYhCBnD+d+ZZFZGKzhfy9x8EEam9az+55oTkiKt/zTZ5fp
         0aXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891473; x=1797496273;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSaOfve6jobmeslG8jW1am61LQDiFgM1TsE4twBdIGs=;
        b=eKc6Df0fahUmvtswV5y2xRSrhg7nIhx9xmr3oWW78TqeP6dnVnzCrmuUrXzPd0kGUg
         jZSM8iCy+HV/K34frYwX79XpA5UkKoIrJfG1Wb99VuLbj4lLc4wF7WZZ4mkZZLs+x8zf
         pLcr7OqU5GmAywjIt3hPAtMjUXpOaqdViOXi+kUoGQJY8YdzFCt+RwPH2jds0RR8ItTQ
         e8FXtIBpJ0FbeiQs5JXijZYmCPqw0wsaX5s0K7dZo3mrOmSLHjPw9wd2a3We8RLOfwRt
         tGbzG9CTGgwAExf+UYVH6VdNaed5eZ6X32O+ijPqgDqpLqVtrkeNUHpiAnchbtiY9Hkf
         7wsQ==
X-Forwarded-Encrypted: i=1; AL+hErFeFMIcZKLkt21r6BIRENaqO4OPidLhNii2HOk6vikF78FjAAALwocJ6ZAWBuAAGnlb6kbvejmFHqddohvX@vger.kernel.org
X-Gm-Message-State: AB4q+uEg/88/yYvnPdefjzfReb2IVSmc3FTmPyoIg65MpQMgTG4MGJh/
	a9weLU/rRVVqgX24R/7/TkqN12txdY4DuPXruNleMeRA5qgBjuG+4m4sFYiVu8PtZ4STfmVqZW3
	4AAGX6bUPI6YmPtxzGZRFzOLJ9hHWqCapA4lOU5dfDz+CYBtwQ27eiklCYOGIR5cNxQLi
X-Gm-Gg: AZFdTZdbXPwLMV1Iew/EQaiLE+nFmuIo3P3EIG6kbNu31Z9bE/M/ba9TJfk4EusEgNF
	to0qCqgpmrPR0cxedIHEp5K25E6LM/ja0tmOPMEuG5MG6Y13UlKhPEG19+X6eBvS38/KB6C4wmV
	f6ITsY6UtsOc54gMQvzRu23pUoL1KmA0sXtVixyWSMdsEFX5ihMehdcMc0UzoWTrYn0unBQLkXK
	XK8f1ZC8mAgDQPtR2On4b0mDmqVVa+iEGGU2ScCjrJsPl3g8i/lMSCuDQfx6I82E6DLcPBzLKIb
	j0hPLx90/PeSD5Hd0stJWDH4Q9jKnBK53glPPQjdSDYug07hb54U3TtMLj2reC8PcU2BN5dCeVm
	RIHGCvElUIn/Man3pMMJIC/cP+Kc5hyoyd5IHBi9+aZva25z0lrbqKn2IrMRxBJbm/ENJ7/8Upy
	VtLKM=
X-Received: by 2002:a05:6a00:4b52:b0:8e3:f90a:7b8b with SMTP id d2e1a72fcca58-8e4fb9a4885mr5326768b3a.23.1796891472998;
        Thu, 10 Dec 2026 00:31:12 -0800 (PST)
X-Received: by 2002:a05:6a00:4b52:b0:8e3:f90a:7b8b with SMTP id d2e1a72fcca58-8e4fb9a4885mr5326737b3a.23.1796891472394;
        Thu, 10 Dec 2026 00:31:12 -0800 (PST)
Received: from [10.239.133.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcf01sm3387242b3a.2.2026.12.10.00.31.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:31:12 -0800 (PST)
Message-ID: <89735979-d331-4462-96cd-416acc272553@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:31:06 +0800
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
Subject: Re: [PATCH v19 7/8] qcom-tgu: Add timer/counter functionality for TGU
To: Suzuki K Poulose <suzuki.poulose@arm.com>, andersson@kernel.org,
        alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
        konrad.dybcio@oss.qualcomm.com, james.clark@arm.com,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
        devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
        songchai@qti.qualcomm.com, Jie Gan <jie.gan@oss.qualcomm.com>
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-8-songwei.chai@oss.qualcomm.com>
 <f809b55b-52e4-4a45-baaf-92213bf8596e@arm.com>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <f809b55b-52e4-4a45-baaf-92213bf8596e@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a6351 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=ylUFzksg2o6YWs4SsDIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: Mej8rc-tixHXheaBnDUpT1FkKKAu8OXc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX5wWyPWlGVvGJ
 XO720z9MkvMwCf7+lLlRMuhM0uSpDDEkMFWC0yQiFr3+nWfTS5YxJ16T467CFrI562n/FFGIXRK
 Mi+Pecg2FtoY4f/7Jq1OsYPPlc0Hk4Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX9L6YqiNIVwXs
 CmemGg3yhqISpO7lQ7UAPEhbPIEAVAVe88xlJ8k0W9G4iVeyJJArFSnArRG20/GdWPbaSQnvBwP
 TywXAc0WEMz0guwU+Hv/CvfQxLQoKDM6uTPpepJS3GYwK2WFafLhs0PJ+qUuDlVwSf8plz+tHKv
 OFJaBT1hsSEMmmaoJ2fQzWAtF5Q8aXhsDN3SpMt3tOhB03QbmXOEXjyzXoWaiRzYrrys73ZsK9Q
 TnuezV9m4nYsFBpb1FgM8CPKDw8bTOUfetLiJQrXlwNncoH/GS3hT97z1xmuAJ2ZVozkRffvG7f
 /chYTbe19rFTaXcOaLRdQQeqNL9WI7LlDgI61/tYWB+BfDL9qXRjmcOY8WYbRbuozKutiAncTuv
 KVH68YMCFzA97fAQtKW5eh/+ObMH2yLYPULZt5APvvAzRD+A5Mw1HtxoN2aNzHwTGpq4PT/g7dp
 SbP4L6yqAtx8UsKzFGQ==
X-Proofpoint-ORIG-GUID: Mej8rc-tixHXheaBnDUpT1FkKKAu8OXc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100033


On 12/9/2026 6:20 PM, Suzuki K Poulose wrote:
> On 17/11/2026 07:33, Songwei Chai wrote:
>> Add counter and timer node for each step which could be
>> programed if they are to be utilized in trigger event/sequence.
>>
>> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
>> ---
>>   .../ABI/testing/sysfs-bus-amba-devices-tgu    |  14 ++
>>   drivers/hwtracing/qcom/tgu.c                  | 120 +++++++++++++++++-
>>   drivers/hwtracing/qcom/tgu.h                  |  39 ++++++
>>   3 files changed, 172 insertions(+), 1 deletion(-)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu 
>> b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> index c30b58166a0f..71187071cbc8 100644
>> --- a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> +++ b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> @@ -37,3 +37,17 @@ Description:
>>           (RW) Set/Get the default next action for a specific step of 
>> the
>>           TGU. This is the last register of the condition select region
>>           and is applied when none of the numbered select registers 
>> match.
>> +
>> +What: /sys/bus/amba/devices/<tgu-name>/step[0:7]_timer/reg[0:1]
>> +Date:        November 2026
>> +KernelVersion:    7.5
>> +Contact:    Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei Chai 
>> <songwei.chai@oss.qualcomm.com>
>> +Description:
>> +        (RW) Set/Get the timer value with specific step for TGU.
>> +
>> +What: /sys/bus/amba/devices/<tgu-name>/step[0:7]_counter/reg[0:1]
>> +Date:        November 2026
>> +KernelVersion:    7.5
>> +Contact:    Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei Chai 
>> <songwei.chai@oss.qualcomm.com>
>> +Description:
>> +        (RW) Set/Get the counter value with specific step for TGU.
>> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
>> index dc4e60380565..5045c0f344d0 100644
>> --- a/drivers/hwtracing/qcom/tgu.c
>> +++ b/drivers/hwtracing/qcom/tgu.c
>> @@ -63,6 +63,10 @@ static int calculate_array_location(struct 
>> tgu_drvdata *drvdata,
>>               reg_index = drvdata->num_condition_select - 1;
>>           return step_index * (drvdata->num_condition_select) +
>>               reg_index;
>> +    case TGU_COUNTER:
>> +        return step_index * (drvdata->num_counter) + reg_index;
>> +    case TGU_TIMER:
>> +        return step_index * (drvdata->num_timer) + reg_index;
>>       default:
>>           break;
>>       }
>> @@ -105,6 +109,12 @@ static ssize_t tgu_dataset_show(struct device *dev,
>>       case TGU_CONDITION_SELECT:
>>           return sysfs_emit(buf, "0x%x\n",
>>                   drvdata->condition_select[index]);
>> +    case TGU_TIMER:
>> +        return sysfs_emit(buf, "0x%x\n",
>> +                drvdata->timer[index]);
>> +    case TGU_COUNTER:
>> +        return sysfs_emit(buf, "0x%x\n",
>> +                drvdata->counter[index]);
>>       default:
>>           break;
>>       }
>> @@ -150,6 +160,14 @@ static ssize_t tgu_dataset_store(struct device 
>> *dev,
>>           tgu_drvdata->condition_select[index] = val;
>>           ret = size;
>>           break;
>> +    case TGU_TIMER:
>> +        tgu_drvdata->timer[index] = val;
>> +        ret = size;
>> +        break;
>> +    case TGU_COUNTER:
>> +        tgu_drvdata->counter[index] = val;
>> +        ret = size;
>> +        break;
>>       default:
>>           ret = -EINVAL;
>>           break;
>> @@ -199,6 +217,18 @@ static umode_t tgu_node_visible(struct kobject 
>> *kobject,
>>           if (tgu_attr->reg_num < drvdata->num_condition_select - 1)
>>               return attr->mode;
>>           break;
>> +    case TGU_COUNTER:
>> +        if (!drvdata->num_counter)
>> +            return SYSFS_GROUP_INVISIBLE;
>> +        if (tgu_attr->reg_num < drvdata->num_counter)
>> +            return attr->mode;
>> +        break;
>> +    case TGU_TIMER:
>> +        if (!drvdata->num_timer)
>> +            return SYSFS_GROUP_INVISIBLE;
>> +        if (tgu_attr->reg_num < drvdata->num_timer)
>> +            return attr->mode;
>> +        break;
>>       default:
>>           break;
>>       }
>> @@ -249,6 +279,30 @@ static ssize_t tgu_write_all_hw_regs(struct 
>> tgu_drvdata *drvdata)
>>                   drvdata->base + CONDITION_SELECT_OFFSET(i, j));
>>           }
>>       }
>> +
>> +    for (i = 0; i < drvdata->num_step; i++) {
>> +        for (j = 0; j < drvdata->num_timer; j++) {
>> +            index = calculate_array_location(drvdata, i, TGU_TIMER, j);
>
> minor nit: Since you are respinning, it would be good to use meaningful
> loop variables, for all loops. e.g.
>
>     for (step = 0; step < drvdata->num_step; step++)
>         for (timer = 0; ...)
>
> And similarly for the "prio" rity. It may be even fine to use:
>
> s, t, p, rather than i, j, k which is confusing when you see how they 
> are used in the functions.

Fixed, and made consistent across the previous patches.

>
>
>
>> +
>> +            if (index == -EINVAL)
>> +                goto exit;
>> +
>> +            writel(drvdata->timer[index],
>> +                drvdata->base + TIMER_OFFSET(i, j));
>> +        }
>> +    }
>> +
>> +    for (i = 0; i < drvdata->num_step; i++) {
>> +        for (j = 0; j < drvdata->num_counter; j++) {
>> +            index = calculate_array_location(drvdata, i, 
>> TGU_COUNTER, j);
>> +
>> +            if (index == -EINVAL)
>> +                goto exit;
>> +
>> +            writel(drvdata->counter[index],
>> +                drvdata->base + COUNTER_OFFSET(i, j));
>> +        }
>> +    }
>>       /* Enable TGU to program the triggers */
>>       writel(1, drvdata->base + TGU_CONTROL);
>>   exit:
>> @@ -260,7 +314,8 @@ static void tgu_set_dev_caps(struct tgu_drvdata 
>> *drvdata)
>>   {
>>       int num_sense_input, num_prio_regs, num_step;
>>       int num_condition_decode, num_condition_select;
>> -    u32 devid;
>> +    int num_timers = 0, num_counters = 0;
>> +    u32 devid, devid2;
>>         devid = readl(drvdata->base + CORESIGHT_DEVID);
>>   @@ -308,6 +363,21 @@ static void tgu_set_dev_caps(struct 
>> tgu_drvdata *drvdata)
>>           num_condition_select = TGU_MAX_CONDITION_SELECT;
>>       }
>>       drvdata->num_condition_select = num_condition_select;
>> +
>> +    devid2 = readl(drvdata->base + CORESIGHT_DEVID2);
>> +
>> +    if (TGU_DEVID2_TIMER0(devid2))
>> +        num_timers++;
>> +    if (TGU_DEVID2_TIMER1(devid2))
>> +        num_timers++;
>> +
>> +    if (TGU_DEVID2_COUNTER0(devid2))
>> +        num_counters++;
>> +    if (TGU_DEVID2_COUNTER1(devid2))
>> +        num_counters++;
>> +
>> +    drvdata->num_timer = num_timers;
>> +    drvdata->num_counter = num_counters;
>>   }
>>     static int tgu_enable(struct tgu_drvdata *drvdata)
>> @@ -487,6 +557,38 @@ static const struct attribute_group 
>> tgu_common_grp = {
>>           .name = "step" #step "_condition_select" \
>>       })
>>   +#define STEP_TIMER(step_index, reg_num) \
>> +    tgu_dataset_rw(reg##reg_num, step_index, TGU_TIMER, reg_num)
>> +
>> +#define STEP_TIMER_LIST(step_index) \
>> +    {STEP_TIMER(step_index, 0), \
>> +     STEP_TIMER(step_index, 1), \
>> +     NULL                       \
>> +    }
>> +
>> +#define TIMER_ATTRIBUTE_GROUP_INIT(step)\
>> +    (&(const struct attribute_group){\
>> +        .attrs = (struct attribute*[])STEP_TIMER_LIST(step),\
>> +        .is_visible = tgu_node_visible,\
>> +        .name = "step" #step "_timer" \
>> +    })
>> +
>> +#define STEP_COUNTER(step_index, reg_num) \
>> +    tgu_dataset_rw(reg##reg_num, step_index, TGU_COUNTER, reg_num)
>> +
>> +#define STEP_COUNTER_LIST(step_index) \
>> +    {STEP_COUNTER(step_index, 0), \
>> +     STEP_COUNTER(step_index, 1), \
>> +     NULL                         \
>> +    }
>
> Same as the previous ones.
>
> With the above addressed:
>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
>
> Suzuki
