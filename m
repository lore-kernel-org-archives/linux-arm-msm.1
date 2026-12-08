Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718300;
	b=Vf3xHDCgB/CN/0a5EktizCqj8KjTD/eoJAKL2PIYK4b/TEy7bA8/J0o6xvU3hTceXgtD
	 TsEIMbs3cSO4IBj5UKkcT/doXypMJHT1Uau0Y3Qtdx6QFLkRoKjMdLyH6KIkH9/oBENiT
	 hyJypIyduN/zrW9ry5bKO0jZqae4ktGWmk8K4ZLsL6E8MTil/RW91otlsqsW6z/b9AQFO
	 L0BGTxaxOsv3Kv87SMtlvyvTLsYllx7H+MXkWfnfSl+e0wwiqH+xPS5LCT3UxD2lMb1Pn
	 0W1y74GeJpQOhZqttnBs+dMVQfVgHlQCIh7NkH92emxIJgdgIDpTq0rz8C8MIQHevdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718300;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LD9BQyo/fLy/X4wFV0Bm9VCzfMlpmB21E3Oh4ns7SYM=;
	b=JdVDBlzcXY1jaRf/M7kenz7zoW9jQq1Mrr3nkOEEUEzIfiUaUzhe8a4BdVtYtt+djVg+
	 po+k75W79tG9KAXeCeYQ6NdB3kxB0FqBW/pWbvG8EPs9n5piZLjchn8Jo5cKX1UE7Me9d
	 51/oSpU+3u9yEPgvGy4TNijZqj3510s1Cs16VJrNFynQ3UyUc1eHFEFbgYh+AhYNbJDFM
	 dkRoUDfDG4YOqoZaXWcFRM8XXRizIUvKqVm7BkbVogJVhxm4xlozc4W3RyZYdt4Xo3lrT
	 hdEea7x7nZDca7pShEeOITr8DqPlzewYR8uNKIaXtfKDxH3LyW4po670oCndE94+okQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OoFckAHH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cG6nx9WT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7256A606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 08:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7256A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OoFckAHH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cG6nx9WT
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B887GEu2872397
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 08:24:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LD9BQyo/fLy/X4wFV0Bm9VCzfMlpmB21E3Oh4ns7SYM=; b=OoFckAHHvn3Dpqk/
	8kN41w8nMjPdj38wcGEYlylyc8a5EA3z6/NTjfgq1kx+2eMqpzGotLxdxd97yxJg
	qyyjxCiAS/GhWSLU5+JaWJ80XukDxdWLTDBtkWkFyfUdziREa+MJMlEjR2f+zhhX
	hBw90T5Z5263gVAIRBNK4E4GdC7QZd6BTuhDkrRAMRICA6SjaTDVQ9OITAN0CNdX
	IqSKfcIRBl2MJ0ifBesvr+y4MvJWWGSbkysSU46fRl+v8kZ6v76SZx3zj8wz+w/K
	bW+iTFOQcYj2dXGuJ29vBupWC/CxMnVZs+2D6YAI/G6MWFb6nxigTLMR4qYameR/
	v21nzA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n825f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 08:24:58 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-387568f8f14so4399682eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 00:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796718297; x=1797323097; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LD9BQyo/fLy/X4wFV0Bm9VCzfMlpmB21E3Oh4ns7SYM=;
        b=cG6nx9WTzoNNgVkkG7j7av2fnk740mYUjiSYEw98san5B/HCBkC9sWq24Qy94oP1iG
         uQv7iT2cVUZFincXW/nNfXlustoakQPGFe++EEen0KRq6ffTq9Om0H7brO6DzYMYFXfA
         GLi8ttql/4zx4AusKmTlEIyxBakBVfFQEw4NUQhiOri7ywMLI3p6Vwtp2b9cqS4If5Xr
         7Cz2H4MP2KSFfLbY66xphRG4/BlP/0hlButAJHyDofBK/kMaj4jMpjWQItaLxf1n4vsa
         3YzlUtb0WNkI3YGeSPwq7mcW8OGQQDcwvRrpOvzsojh3Me3Bm6ytx/rvVBhi77OOl5Q2
         FZPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796718297; x=1797323097;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LD9BQyo/fLy/X4wFV0Bm9VCzfMlpmB21E3Oh4ns7SYM=;
        b=bwmOOzvEOTvuk67Uc2bfpqmKTqZN0b0gX7rH9AAkOvLut3FI4c969XRKUDMYj/9cq4
         2icv96iB8nCW0fhyw/9JV4LkHHJU69+iKw+fg/gnp57HHJ7vtNZkD/XBGL1uM0CYcVNI
         EpQAIS3vDcf1oEzd1iq9tlvRjjhPfClZNRJBCZRkAZNthdHJV9++KEP3a0bcBsPFHxrR
         W/S8mcy/yHwPDozeahhV/QlXc1ziCZsgBDBoo8WnHBtufz8+lgRui6oj2wW3Pn30kRdg
         4it4oZDK9s+0+NdQrVjIEd6InRqOOoXsDDmj+s/OYm8ehhLLWo9VfFxJjYX342HaKYmJ
         JsOQ==
X-Forwarded-Encrypted: i=1; AL+hErEGUO/vLSgbOL+A2GWIHazQi/jeauvRdbAtfFFEKq4xR9wBuqbt5UsAeyi7sEq3r7s9fp+hi8VPzH5qZeqp@vger.kernel.org
X-Gm-Message-State: AB4q+uFUmupPPtJ8V3FCKvUT+HZi8G6KwMUDDGRfnDnIqo5zmqDGfvb0
	KpiepJJDY4NlMTrFLF7mhrtug/1P01M0bwKyARHEcuyh6B921r8oQbxxCy2hYu/NErMTGxzqUve
	8AgARoN2Ip5QorWsAABptmhrZbY4tBpq7Ds+9uGPGiojOVq5nCphVEkNpzdTti+ODSjEk
X-Gm-Gg: AZFdTZfK8hJbXFmDVmxGYYMsX5hsBugWRsNgou7hjcINuq/j7qXajzEzbvGnlSF98eO
	6+vRczJ8/Q030ndTojXnChxJ3/hJ8CVz5DE+WJfaygl0UDGXhYNl3AMn/RrYoy283Y3HlsEHZB9
	RRNRI9PFb2G9OFRhlvFilvO3YhqUqse3/BlAS3KYxlPtzkNadSGBKH9aAFpv7H0STct0sOHzajz
	E2jIZCTy2tbEIqIiaO6C111ffra8vlcKzKwFX6ZEtAQoXH9SEQnSqBwAOI6UCEpU3HN9/Ad+VyQ
	gzuJW/C7OkdCHuIuFb71xHuJNc3EONGGWCPh6Y+JbFa56D07HWNQm+9/LA2FxkjsSgMft463RgJ
	IfY74CJBvXL6i1ebk3mcQArywbEoFEyVNFEXPHQgZ3ElUaXbvOzDE6bd/q7cS9FEFz0XsVnPXoI
	k5tZFM
X-Received: by 2002:a05:7300:fb8a:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-387521455e9mr18298421eec.22.1796718297010;
        Tue, 08 Dec 2026 00:24:57 -0800 (PST)
X-Received: by 2002:a05:7300:fb8a:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-387521455e9mr18298385eec.22.1796718296258;
        Tue, 08 Dec 2026 00:24:56 -0800 (PST)
Received: from [192.168.29.100] ([49.43.193.75])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm47983447eec.6.2026.12.08.00.24.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:24:55 -0800 (PST)
Message-ID: <2e0b77fb-bd25-e149-2633-c5e6d2a8e8df@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:54:48 +0530
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Thunderbird/102.8.0
Subject: Re: [PATCH v4 3/3] media: qcom: iris: Skip register access in IRQ
 handler after power-off
To: Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Wangao Wang <wangao.wang@oss.qualcomm.com>
References: <20261203-fix-disable-irq-safely-v4-0-2774a9e036b2@oss.qualcomm.com>
 <sAO5m9xSAbBpzFer2WHmcf_c5hxmR-DhJE04u0kxX62DYUWLCES8Zs38XdT1RQ84pAc21C4DHKlcegQm10wYVQ==@protonmail.internalid>
 <20261203-fix-disable-irq-safely-v4-3-2774a9e036b2@oss.qualcomm.com>
 <1c36bdee-a3ca-4830-a652-ba669e5eb7f9@kernel.org>
Content-Language: en-US
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
In-Reply-To: <1c36bdee-a3ca-4830-a652-ba669e5eb7f9@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: wLSyIbeFrBZwLJ0rD4E6xOVxSuQsWSj8
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17beda cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ea1isw1uPX/JrK11RVs4hw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=mKarnd__498ananSBrgA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX1ecxqlnKJX5H
 E8adGDVOFHp0TrQhr9URIRSjWuN40lMWdavIrFSlcMy0VTRdewQ01fcN0B5Uni7N8LYFyn5DV3p
 j0alvlGp7hOa6xoJ8VpgE439bBgr6J8=
X-Proofpoint-GUID: wLSyIbeFrBZwLJ0rD4E6xOVxSuQsWSj8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX7xJvDyBei88u
 z/AKQcNvagKbh9aUwo03F9hk3RD+eII6ej+NJ6K7+0uTS/XTixCrfvh1wPB3rsABDyn1Gff05Qp
 z8pu6lzOf5yquMdKSZ7mUFuRS87+cTnVE5Rts83qGvAVzNba4kvogO445xNpJZTy44uABKRPkK1
 nnN/mRV5+W+BwBbI+5IADU7WDZjPzWA906bLAVVFHc/0e9QcPfEgmohRyPuDz6eBqc7IJw4WAi7
 vTdq6nFNGAFZf03GnZl9jGUhhfef0CMOOeJ4gdortw/DubtnbIqX63CpNcn4mqpuhDQ/u5hjusL
 qepg1hSYnXhRjrnW7THYbWu2vQrkjwo6UYhrYzYO7I9uTDaJaF5B7QvPxoiX4VucA4Hc6n5HreU
 CIlz+DSRnO/XyYROf0q89aeYD1rCXBflgGWYkBzACFbk53fr2n8a2t+kmp7lCPrF88Zj9QqniaY
 YNI5D9Z8TpagoTuGk+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080029


On 12/3/2026 3:07 PM, Bryan O'Donoghue wrote:
> On 03/12/2026 06:59, Vishnu Reddy wrote:
>> The threaded IRQ handler reads and clears the interrupt registers
>> under core->lock. Power-off disables the IRQ without waiting for a
>> queued handler. If the handler is woken and queued around the same
>> time power-off is entered, it runs after the VPU is powered down and
>> accesses the registers of powered-off hardware.
>>
>> disable_irq() cannot be used to wait for the handler. The caller of
>> power-off holds core->lock and blocks in disable_irq() waiting for the
>> handler, while the handler blocks waiting for core->lock.
>>
>> The IRQ is enabled only in power-on and disabled only in power-off,
>> both under core->lock, and it starts disabled due to IRQF_NO_AUTOEN.
>> So the IRQ disabled state tells whether the VPU is powered on. In the
>> threaded handler, check it after taking core->lock. If the IRQ is
>> already disabled, the handler was queued before power-off and the VPU
>> is already powered off, so return without accessing the hardware.
>>
>> Fixes: bb8a95aa038e ("media: iris: implement power management")
>> Cc: stable@vger.kernel.org
>> Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
>> Tested-by: Wangao Wang <wangao.wang@oss.qualcomm.com>
>> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/iris/iris_hfi_common.c | 13 +++++++++++++
>>   1 file changed, 13 insertions(+)
>>
>> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c
>> b/drivers/media/platform/qcom/iris/iris_hfi_common.c
>> index ed8d6e0368b4..bbc5d632473d 100644
>> --- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
>> +++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
>> @@ -3,6 +3,7 @@
>>    * Copyright (c) 2022-2024 Qualcomm Innovation Center, Inc. All rights
>> reserved.
>>    */
>>
>> +#include <linux/irq.h>
>>   #include <linux/pm_runtime.h>
>>
>>   #include "iris_firmware.h"
>> @@ -98,6 +99,18 @@ irqreturn_t iris_hfi_isr_handler(int irq, void *data)
>>           return IRQ_NONE;
>>
>>       mutex_lock(&core->lock);
>> +    /*
>> +     * Power-on enables the IRQ and power-off disables it, both under
>> +     * core->lock, so with core->lock held the IRQ is disabled only when
>> +     * the VPU is powered off. This happens when the threaded handler was
>> +     * queued and then blocked on core->lock while power-off was running.
>> +     * Bail out without touching the registers of the powered-off VPU.
>> +     */
>> +    if (irqd_irq_disabled(irq_get_irq_data(irq))) {
>> +        mutex_unlock(&core->lock);
>> +        return IRQ_HANDLED;
>> +    }
>> +
> This is a horrible hack.
>
> Just do disable_irq_sync() in your power-off routine before taking a critical
> section ... ?
>
> diff --git a/drivers/media/platform/qcom/iris/iris_core.c
> b/drivers/media/platform/qcom/iris/iris_core.c
> index d558475986ff0..7ebe513658c64 100644
> --- a/drivers/media/platform/qcom/iris/iris_core.c
> +++ b/drivers/media/platform/qcom/iris/iris_core.c
> @@ -17,6 +17,8 @@ void iris_core_deinit(struct iris_core *core)
>
>         ret = pm_runtime_resume_and_get(core->dev);
>
> +       disable_irq_sync(core->irq);
> +

It doesn't work out here. iris_vpu_power_off() is called from
iris_core_deinit(), runtime suspend, and the iris_core_init() and
iris_hfi_pm_resume() error paths, all with core->lock held. Moving
disable_irq() into iris_core_deinit() alone leaves the other paths
powering off the VPU with the IRQ still enabled, and the next
iris_vpu_power_on() hits "Unbalanced enable for IRQ".

Moving disable_irq() before the lock in each caller doesn't work
either. iris_pm_suspend() only knows whether it will power off after
taking core->lock. In the init error path, dropping core->lock for
disable_irq() lets a concurrent iris_core_init() see IRIS_CORE_INIT
and return success for a core whose init has failed and which is
about to be powered off.

>         mutex_lock(&core->lock);
>         if (core->state != IRIS_CORE_DEINIT) {
>                 iris_fw_unload(core);
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c
> b/drivers/media/platform/qcom/iris/iris_vpu_common.c
> index 243bd845349fe..dfe2a737b7576 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
> @@ -238,9 +238,6 @@ void iris_vpu_power_off(struct iris_core *core)
>         core->iris_platform_data->vpu_ops->power_off_hw(core);
>         core->iris_platform_data->vpu_ops->power_off_controller(core);
>         iris_unset_icc_bw(core);
> -
> -       if (!iris_vpu_watchdog(core, core->intr_status))
> -               disable_irq(core->irq);
>  }
>
>  int iris_vpu_power_on_controller(struct iris_core *core)
>
> ---
> bod
