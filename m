Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818695;
	b=pHycxJ68/gCCUksQwNQ7SqabWbGlo9eid26k4KwiD+1Nt6x8/YI7oaobDfvIVhlqEVAX
	 HygRXbbBvkEUZsgUEA7aorlQ+69cJLommRGd3fe4Ph7kSw3ycxlGx+SeX2XMjPbOQBHlx
	 KowSxscmy4go2hjw70vYYzlT3Qphm2jKSBkXTJ7AIte9crw57f2b8JtQ7jZ7qideYO1kb
	 +RKkGTvRtD9y7SqHuC67VlYpVo/C3HUu9vHk3HXWZiL/eBVlaa1JZINl/wmxSZOpk1vFN
	 Qw3sHHlD8zp5ch8pPdkq3+eXnRBkN/JOSASvjSulRx/+RNu8QM08uMcja0kIqCCrHuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818695;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k4ueXzim5dz+v14N0BO1WkwV0U/d8ThcW0IKEMRmXRs=;
	b=q3+H89sLZyNfNun9FpdBObD7euV4UnKQfbib/4ToydgYs86Ta2YGINp84D8qXXfM4TC+
	 N1G3CK63D1pqOM+3msYwon+ycOVf1wuGRDykzZ/9BpDQGwHVPNbVpLRJ+lnSBVZ4r5L49
	 +40b8s6thz7RPw0GDsaEc5hIODmF0+Jc4bkzdU3h8Zl9NfQaKsDX1oubpTUymUdV2qf1T
	 +aYFv46aGSrIz6jciEF+OqPM1sbJCmetcaWL4m8rv7Tav9psWrzajq8KqGQYjSIBfze0j
	 aG5IB4/sQlkYMfFVl/gauwsHgJC5kWc70p7+AYPdnvRlfB2ZEgdZuaCr1Fb2+4iqP8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SvevfREy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KB00nJxh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1FD606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 02:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C1FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SvevfREy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KB00nJxh
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v4V01880244
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 02:04:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k4ueXzim5dz+v14N0BO1WkwV0U/d8ThcW0IKEMRmXRs=; b=SvevfREyqVwBNF/S
	cipvCGgAvTFe8679La297+gVi8m7Mh12n+lvUnF/gtdVlgW0dWXTBeH/gxFLtDNJ
	dGEpQFisIyxmulQ0STiRDOTuYiewzqWOsRhOFQK85rwBiaD9hjxZ1R2NJJXjEqy2
	QjPym2JFHmsq2/lkf6O6Arw3/KT4dXqkZb47d7d3G4HVGNhEwQmEoZBx7NbGbYwQ
	zuPJ5Owz29ihaCZzjpQkVLchIv/u0tcktSTkcS63HuRqp+aMm9nE+8t/hJA1F8CB
	129ccTlwvHdKO5a3Azm6RzlCLov+/VckM+vWIU233JDTuV1eS8X84Vyxfh0kumgj
	Pux6BQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6mdcr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 02:04:52 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d3232fso701983585a.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 18:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797818692; x=1798423492; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=k4ueXzim5dz+v14N0BO1WkwV0U/d8ThcW0IKEMRmXRs=;
        b=KB00nJxhnnSp++0kOwhxleDMZ1zLPxkFswj8fwrGnDO4T7/NQ5WzSaqRdl3Tpcsv9d
         xnVTnWQTORgnExxPX7GU45CW6Nrt4xV+Qc/5wWKrWEycn/s7inWYlmXA5+wnx7HLw0bO
         hzXXyLewiD73wKNSyK4A1NbJY8L4+8augvA6u588ZLb19hojeot9Pr4Io2/RNYiue9R9
         VNQvvi041FOGkzmeg6YYhZo2/34ke+6kjDykQmQDDBXmMQJ69PG2mUV+VTEaQ3xMTLKE
         QoLcmoyNhTjBDzqIpe37hrpjhf5R93cZdRHagM7oFNG4RWV5KSxi/ULFcUdCe5nRxhqS
         qbMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797818692; x=1798423492;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k4ueXzim5dz+v14N0BO1WkwV0U/d8ThcW0IKEMRmXRs=;
        b=oV1KJ5ZVjTchJyqB+fzpVsxccyBkBfXsyUJc4uea6QBsTQliiSBB6h7aYyF8sQ7Ug3
         1cz2VhQF6gReCLp+4xRdcMNH7T9aOsMhY0P8EvgAPLIxwi46l7uej/lDS++fF205JTbB
         wyvJsP2uwq/xC+O6xd1CEiH9DEIwZcYEZbr8Tgv0/3A8rnB6Oa+NpwZ5RidqerBQ5oqv
         +55UPL6pEBo+12e49NVvYvzTs6GMa2XVjkY6ZVX+9c59BQ0Ie7fqd0qk0hsh27LYSIO/
         irhOEa5zCMTp/wuqfO51xXPyjqX2NZLJZnIcRq2jh+oQ/u39S0yQTNqp7tkK+lAGJM9w
         aUCw==
X-Forwarded-Encrypted: i=1; AL+hErEHeCNgwsilM+7/OoBQwYQifjdaxB5H7PeFBZAPuYckwfAusq9aUNLY9WkZFH33rJo125zoisMza1mkp1V0@vger.kernel.org
X-Gm-Message-State: AB4q+uGG2ZXIw9PLj4lP4Oa3XlfMbthsDMlU9vqq83APOS70uDfPlnyb
	0ZU3zQfuhyZKxcgHjjZUkaWI6eMsPXfw3yTEdpR3hskT7pLC3ax11C6HHeg8U9rCiTa6hdrMbvc
	zx2yYt46sk0DHiT9MjqOkVgCg69QygACBOtx/XRyAuilaVDytSVZ+UV8v8tbxESzOqC9N
X-Gm-Gg: AZFdTZcGq80farAme22D7Mp9sRHqarqyniZEZDPhbSNWefp/knWrQwNGRs+SFNnFP2o
	m4k2y+JsXJ5ZJkNSSqJyQkdhiRUB7yFK0o5ug09HSgvclEYfAwrHaTCDpI4ScIgl2dj5zlPC6CI
	ld++letVSLoWCQPBoPC45pkLdCJPmxt9rrNF5+dx2CYwD8Ft3IZpBLmdBoWVK4hfBqJogZVjzuV
	hyuLVWJUzJGxJfIlhFVtsQ3wvfiuiqCfmESVSzu7ekc6cJO0zWSHurWw9xkM1nzVPdpDiYUcCou
	41OltnWCZ9EIj2Syanvh31jtCkXgKZ4sOuD1bSE9Uk1o9PkQjyRh9js6IqYfImAOTZJvWRuZ1wO
	AgXixL3egstYmvsQXB6bU7wrqLkX3pzlTIaC0WImIiQl+F8zV3K8LOxAQddkoxzLAs0JzZ4MQZe
	6RLsogUiX81p7F9dsyCaH4SeBZQPQVEPyIgYRptFawKqa8yZ8=
X-Received: by 2002:a05:620a:d95:b0:94d:6c7c:f99e with SMTP id af79cd13be357-951da7dfa88mr1137822685a.2.1797818692245;
        Sun, 20 Dec 2026 18:04:52 -0800 (PST)
X-Received: by 2002:a05:620a:d95:b0:94d:6c7c:f99e with SMTP id af79cd13be357-951da7dfa88mr1137818085a.2.1797818691682;
        Sun, 20 Dec 2026 18:04:51 -0800 (PST)
Received: from [10.38.242.210] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dffe2adasm444614685a.35.2026.12.20.18.04.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 18:04:51 -0800 (PST)
Message-ID: <6e28c57a-8bed-4158-9514-1d1e7ef38685@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:04:45 +0800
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
Subject: Re: [PATCH 1/2] media: qcom: camss: vfe: Fix out-of-bounds line
 lookup in buf_done
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Depeng Shao <quic_depengs@quicinc.com>, Robert Foss <rfoss@kernel.org>,
        Andrey Konovalov <andrey.konovalov@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        stable@vger.kernel.org
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
 <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
 <774b9178-4b73-4d42-a10c-2d7c3bac052b@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <774b9178-4b73-4d42-a10c-2d7c3bac052b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAwNSBTYWx0ZWRfX+Vz2hkVjQ7fl
 OKEZ2LMqjMFeYTsg4s01LY3PySubvX/fRcrpBAY2QUD/dnDZQwHdTyGrQhw+g+sFKCNZ1j1Lgbw
 TESImMb16PIXL2ly6GrKTsHZHv05MQrRANp/SnFSQ32PYoSlX/beya6yOsslb3Lj7f4llxYIJWi
 w0ijf/NwXASV5w5SZNnzN98cETvpZCyM2dUDjNX3jmXcYJ5z6ElxX9fcAH+u0/LfGuhOZSpqakG
 /FsXgqSLajL9mqCnsKXdO/OOUUvtPsFjd5uWWUVhrCYhhGAJ5eDFVD3ZZAc+9UIcq+WdNvLeRi0
 5fsaErMg0XCharD0e37qXAb25T+8pcB6Q4kCk+u04QC+7lEHiCjzqPPbyoABPyfv4csF2l9dUGH
 crQK5mjvXA0RbStL9O79gKhV66oOGF0u+8G337CnJojR8KPZuLZNz4ES9iqnXb6GiYnCTGvhm15
 VL88VMiA/4ILADuvrPg==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b288944 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=nN-FfHr2Cqw_AkU_bF8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: YFM-ZLrbHH9KdN2bWLT77JF3xr_Ve870
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAwNSBTYWx0ZWRfXxodQSth8L35b
 L0+sxS0ERyxpIx50G4BnJ013loiBz+m/ccNnQVhvs+HEQ/VSH1DT4N4sx8/+EuG8s0KF0fK8VsX
 gpeltNfCiHdDo6sO8n8gHd4pwgtHW2g=
X-Proofpoint-ORIG-GUID: YFM-ZLrbHH9KdN2bWLT77JF3xr_Ve870
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210005

Hi Vijay,

On 12/19/2026 9:50 AM, Vijay Kumar Tumati wrote:
> Hi Wenmeng,
> 
> On 12/18/2026 1:14 AM, Wenmeng Liu wrote:
>> Hit the following crash during stream-off:
>>
>> Call trace:
>>   vfe_buf_done+0x238/0x270 [qcom_camss] (P)
>>   camss_buf_done+0x48/0x60 [qcom_camss]
>>   csid_isr+0x230/0x4e8 [qcom_camss]
>>   __handle_irq_event_percpu+0x68/0x2a0
>>   handle_irq_event+0x4c/0xc0
>>   handle_fasteoi_irq+0xfc/0x1a8
>>   handle_irq_desc+0x3c/0x68
>>   generic_handle_domain_irq+0x24/0x40
>>   gic_handle_irq+0x54/0x140
>>   call_on_irq_stack+0x30/0x48
>>   do_interrupt_handler+0x88/0x98
>>   el1_interrupt+0x38/0x60
>>   el1h_64_irq_handler+0x18/0x30
>>   el1h_64_irq+0x70/0x78
>>   cpuidle_enter_state+0x294/0x518 (P)
>>   cpuidle_enter+0x3c/0x60
>>   do_idle+0x158/0x2c0
>>   cpu_startup_entry+0x3c/0x50
>>   rest_init+0xf0/0x100
>>   start_kernel+0x7c4/0x7d0
>>   __primary_switched+0x88/0x98
>>
>> vfe_buf_done() reads wm_output_map[wm] into "line" before taking
>> vfe->output_lock, while vfe_put_output() clears wm_output_map[wm] to
>> VFE_LINE_NONE under that lock on stream-off. The two aren't actually
>> synchronized on this field, so a buf_done IRQ racing a stream-off can
>> see -1 and index vfe->line[-1].
> While the fix looks correct, the scenario described here
> seems inconsistent. vfe_buf_done() already checks
> wm_output_map[wm] == VFE_LINE_NONE under output_lock and bails out
> before line is used. So I am just wondering how a race with stream-off 
> end up dereferencing line[-1]? Perhaps, an immediate stream_on is 
> happening before that check?
>>
you're right, plain stream-off alone wouldn't bypass the NONE check. The 
actual window is stream-off immediately followed by a stream-on.

Thanks,
Wenmeng
>> Move the lookup below the existing VFE_LINE_NONE check, under the lock.
>>
>> Fixes: 10693fed125d ("media: qcom: camss: vfe: Move common code into 
>> vfe core")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/camss/camss-vfe.c | 5 +++--
>>   1 file changed, 3 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/ 
>> media/platform/qcom/camss/camss-vfe.c
>> index 
>> 3225174c063eb1b351d00d6f369c0c5c80a0b587..58fecb33fffccfde92c7459a0b569aea615b3e9c 100644
>> --- a/drivers/media/platform/qcom/camss/camss-vfe.c
>> +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
>> @@ -432,7 +432,7 @@ u32 vfe_hw_version(struct vfe_device *vfe)
>>    */
>>   void vfe_buf_done(struct vfe_device *vfe, int wm)
>>   {
>> -    struct vfe_line *line = &vfe->line[vfe->wm_output_map[wm]];
>> +    struct vfe_line *line;
>>       const struct vfe_hw_ops *ops = vfe->res->hw_ops;
>>       struct camss_buffer *ready_buf;
>>       struct vfe_output *output;
>> @@ -447,7 +447,8 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
>>                       "Received wm done for unmapped index\n");
>>           goto out_unlock;
>>       }
>> -    output = &vfe->line[vfe->wm_output_map[wm]].output;
>> +    line = &vfe->line[vfe->wm_output_map[wm]];
>> +    output = &line->output;
>>       ready_buf = output->buf[0];
>>       if (!ready_buf) {
>>
> Thanks,
> Vijay.

