Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149066;
	b=QmPZcDvwteVQFXtFmgKHYmW21rVNEqJCsZgQAzjeGQHAaqHkU/3ILDmwyrGMmcByEreu
	 wrIUhx0w9lBmwBo1YUvLWEBOTZdl8WJR7m5J/4pamX3qdrMSwk+KuIrlM9YaxDf3KkWR1
	 5/WlfiBbP0wTpkgmLVjHvLIAv2fLHqj6x0vieNIexb8CtnQKbp2NHb+y2KuaxHebBUq9k
	 xHaVnwDZDfE3QXZp/HAbn4MXD4guOnANuuG51sfERq1lyHitsrdskC4Y1K8f/s9ltmDAp
	 vVYFviiTgSP0qQm27DPw+0tM3UkCwRwjypMoHwqIEaZmbzYxtJbj+hkjNVQZXiIz0Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6Q0sR3mIG3a3CWA1rtOtAJTI+QTQVO5MCLbh2yzZ6FA=;
	b=vTAEwuEQgaHu9hdp3gjVpR2a82pVzoui+icxxeBymJ0S4LF8HiA1stImKfiA7pA2K4+r
	 cRVMQjRrQJ4YhlHy6I9UqsdnYDTStmFSCYztUVkAOUMiRbhmYzZi5sfi6hIFRzrcpq9JQ
	 10SrR0s2q/sQOiBLQvVT17qNEr1JB2N+TevLwOJz5eRfmFMi+bfmfNE+plcYEy4tdE8GF
	 g98rDlJRwttJS7cY4sUr5osyyrvjp/rfCFclAZMuusrxX2WfRklXnAO/FguSkPEJS5Qff
	 32axZ8zFhJodpzgkuuX5t4+n4nRQNBGSL4ox9TVyI5yzePAqxrp2fwlrAZHPOw5qj9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LYaO8NZv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jNImG46A;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17F2606A32A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 18:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F17F2606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LYaO8NZv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jNImG46A
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6ocP1575287
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 18:17:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6Q0sR3mIG3a3CWA1rtOtAJTI+QTQVO5MCLbh2yzZ6FA=; b=LYaO8NZv3Eu0PMub
	pvFdydQGVCJHSXXMxq9JvrK1UcZKKu4NLR5jLrTT4R4mN6ev+mCA9Pg02+BRlXbj
	ZjYGTK74sK1cPWjzasBfy4DNudTkjF2zE6akvMIGku28oU8A0KSWjikb9AoYDPSn
	qoYxHXlNU9jwEYIJPq4OlCbE6v517jOdtshGE2eZAP8h+jbSUlzEqRwrwCt6FF3i
	tu5q4H1S5RO7KJWLDTbG50Thi7pnqpQY9LYBXJ89LfJ6UiMprpeVUt+2RPEzCjcE
	6rnubJzX44DBbW8gFA8OhywPdUkVg33SkthVAq8VpEhrYCB7sR8Tq7rwTexOJynb
	ztGNwg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa22ykn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 18:17:44 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869ab689c6so1075490eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 10:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796149064; x=1796753864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Q0sR3mIG3a3CWA1rtOtAJTI+QTQVO5MCLbh2yzZ6FA=;
        b=jNImG46AAucq+CpFmyuPypLt984E5Bvq+21lBfV9Py2WzQRl9v9R6fD27EFYgyLzil
         r92wCKdxY8vT2QcEBxWcFXsuVHlWkB09kxMylja1K8JM+yqa8Op3bX41ATB6/Wl1MRIe
         6JPv7Oo89Oa6VBvukCYmrgjKcQfsMqS3iXczo2ohn5i+EUlxOhsf1MzrAUgmvYTzefwj
         P/dbcJCWSMp40hVOdnO2SCvxpzjaCzx1Tvf3FdqRE35NXgWSPeWZ0EbIAYF3s4pmRCnZ
         LZlhsQxX0pe5MikQv6WehourCobfZ1HM6CfOsSGg3+pPUcwnL3i3zWTFxVZ7Be9T0K2m
         3dmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149064; x=1796753864;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Q0sR3mIG3a3CWA1rtOtAJTI+QTQVO5MCLbh2yzZ6FA=;
        b=crubfxoDkDT7RWh6yHp6L/REpb+x3BmTqARYLG7JbdRo7pHMfrwVvdBGro3xRSsLBC
         2Bt1Urvp/Yhj2X/C1qWBwgvceXN5gnYtqktFRlsePntifE//ZPw8YktKPC5limLPdYUe
         Aer3ko+NHACVX+xgOBLMQGmO7bL8nbSRQPje3acMaB94s5U2CASrB0Z4hydJhK41Q4Ye
         6jfN1qA1BCKBctFLprd/6FrId9E9PbwgRV1AqPOw1VZqzU/UVtasEGofWL2yExQQOJCS
         uLsTXm4uIgSin/hHoWk+NWy6B96ZEDS15blErQyxKfLNdUngUIoEmT9TLg0iBbUYFFNy
         kj8A==
X-Forwarded-Encrypted: i=1; AL+hErHtjbVkm1S5U+k97gB5f88jotWJvVNgp0mI6x3G7u0RqyMI+u1+7bk5v99FpCIRBG81E0cYkLsYYU4ZIUlB@vger.kernel.org
X-Gm-Message-State: APuU4Z/MMrTfWLJJkrQs4BGpQ1Zhjt2eCy4OVUw4iKFPLDgbmPVg2Cw4
	yyA0ypmdfRQRjl1Zcw1OFCgn+TyPLVxR3QLxRE0K5oHJneVKt1KOS0sDv/+ebRtsHp5minc8YvW
	wX+8PvjIZzFIXzwYO1fBwsO2fIhmqqtaVOufze5ltAcIQov3H8uc6qKOVxiW9dMFeT6GK
X-Gm-Gg: AZFdTZfq2MpPdyHl9YZCym1JNQCap5GQ/XLpcGZoLWYKVnvrV8TrEjW47tGZ282IVc+
	hFVwmiuHomFVFqFNtdJphioE8TKfKjqrQvLprNVIGSXsBv7XNJ6eCbtw2riLqJeD/o0ZslOayFh
	jJowuyFA6E31Kro9YMl4DA5yStOdHuyyW7XBpZPDMfUEWVdrdgerPKVpHsgn3QMvCn939McYjhB
	sp6In8rVDAUEG6hvZSexbh+xuxa38XLaHmpCZZOkdyFmjcAwzJERmIB2zX3+9AA1p8E5a90M1ih
	Z1WT0RYah069t3O9CrNcrpbKIl0P3K128vPuEuvVyi33SDzPTGPxBnczrYvHi4UGAHQmRkNgrD5
	n11A6o1qjdmSq+BkBQk3Zx4PBAk3FEktZpp8U66Wa3fgn9MzKSR+bfsT8hmtLbktnXG0bp9SGW6
	VGdmytqfALgGJvhgPz6MrudMQ92XKX7E2aUos=
X-Received: by 2002:a05:701b:4554:10b0:1b5:4596:8371 with SMTP id a92af1059eb24-1b5566e72c7mr53515899c88.0.1796149063457;
        Tue, 01 Dec 2026 10:17:43 -0800 (PST)
X-Received: by 2002:a05:701b:4554:10b0:1b5:4596:8371 with SMTP id a92af1059eb24-1b5566e72c7mr53515846c88.0.1796149062779;
        Tue, 01 Dec 2026 10:17:42 -0800 (PST)
Received: from [10.110.62.177] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm136182668c88.14.2026.12.01.10.17.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:17:42 -0800 (PST)
Message-ID: <1fafc346-d7a0-4fcb-b5f8-1aea9ddd29d1@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:17:40 -0800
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
Subject: Re: [PATCH v3 1/3] media: iris: Skip redundant decoder input config
 params
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org
References: <20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com>
 <20261125-fix_dec_seek-v3-1-66c9889def2a@oss.qualcomm.com>
 <c87618ea-a42d-4daa-80a4-26280477b0fd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <c87618ea-a42d-4daa-80a4-26280477b0fd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0f0f48 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Epc6dumJ1TQJ2_HeESsA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: C3mbFqJOTIRUTTGTIwjKFZQ_PwoV5Wj8
X-Proofpoint-ORIG-GUID: C3mbFqJOTIRUTTGTIwjKFZQ_PwoV5Wj8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MiBTYWx0ZWRfX7Er6IQiV8Ohn
 THfqj9XZs6q6kZZP8i3A2lrw3pmEZrk5DWLUH+k/QUBa7Sq4RLEdPd1ppLEFzqyNbslYIleTnNq
 r6/mHnXH/WXUrqSSBqOqOaFq7eXbpeI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MiBTYWx0ZWRfX6aclqenyrnWO
 73gJ6eVEUyDy9M/B7sbGRackPEyYMOc7DCQMcwWcvzLrSE9EXfXe+gGvG0OB1pHMhvcet4Q1E/u
 qOcYYyBkXDEy0tMzdtEH5KPk3sox51QgOI0QMmHq8i+S0CWF3D2+PtsBLeI+JFnWXbuDhxuTU1J
 f21FEZsBFyBes/ZV1Uq2EY/VOyC0hF3ELAAWQPDUX01VKGc9pNqhiPIWGtipRd/68qFBIBNOuzM
 SoKhnZStOL+74LNPs3snE8hiSd13JTapunZ6Yj41S6vAVIKAO6fzXVBtPS7OSL80bAoRjZlZ0Rn
 bIYaYot94nqTrn99Ev7SYMEzfTrI5rBS04+yWTKMgBTPFdWTISVTfM9AMYVkhJ7lgKa2n4pzikY
 qb6PJ15uslw1bZ+seeRbvc3XayOtr3jteiGLJB1nREJGRLdmHQY2NkTWW4iXbrKk31/Kr6CyQ7r
 gUharWjw12TV/UBM3Pg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010072


On 11/30/2026 11:06 PM, Deepa Guthyappa Madivalara wrote:
>
> On 11/24/2026 9:40 PM, Vishnu Reddy wrote:
>> When a decoder session starts, the driver sends the input configuration
>> to the firmware on streamon of the output plane. This includes the
>> aligned frame size and the default property settings. The firmware
>> parses the frames and raises an input port settings change (IPSC) event
>> if the stream properties differ from the programmed values. The capture
>> port is not started at this stage. The driver forwards the event to the
>> client as V4L2_EVENT_SOURCE_CHANGE. When the client then streams on the
>> capture port, the driver resumes the input port, starts the capture port
>> and decoding begins.
>>
>> On a seek, the client stops and restarts the output plane. The driver
>> sends the same aligned input configuration and the other input
>> properties again on the same session, and the firmware raises another
>> IPSC event. No PSC last flag is sent after this, as the stream
>> properties are the same as the ones already running. The client keeps
>> waiting for the last flag and hangs.
>>
>> As per the firmware, the input configuration parameters must be set only
>> once per session, and not on every stop and start of the input port. 
>> Skip
>> sending the decoder input configuration once the input port properties
>> have been programmed, reusing the existing ipsc_properties_set state.
>>
>> Fixes: 025398e9121c ("media: iris: subscribe parameters and 
>> properties to firmware for hfi_gen2")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c | 5 +++++
>>   1 file changed, 5 insertions(+)
>>
>> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c 
>> b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
>> index 388a36ff2b07b..fac61ece177e9 100644
>> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
>> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
>> @@ -668,6 +668,7 @@ static int iris_hfi_gen2_set_super_block(struct 
>> iris_inst *inst, u32 plane)
>>   static int iris_hfi_gen2_session_set_config_params(struct iris_inst 
>> *inst, u32 plane)
>>   {
>>       const struct iris_firmware_data *fdata = 
>> inst->core->iris_firmware_data;
>> +    struct iris_inst_hfi_gen2 *inst_hfi_gen2 = 
>> to_iris_inst_hfi_gen2(inst);
>>       u32 config_params_size = 0, i, j;
>>       const u32 *config_params = NULL;
>>       int ret;
>> @@ -693,6 +694,10 @@ static int 
>> iris_hfi_gen2_session_set_config_params(struct iris_inst *inst, u32 p
>>           {HFI_PROP_AV1_SUPER_BLOCK_ENABLED, 
>> iris_hfi_gen2_set_super_block            },
>>       };
>>   +    if (inst->domain == DECODER && V4L2_TYPE_IS_OUTPUT(plane) &&
>> +        inst_hfi_gen2->ipsc_properties_set)
>> +        return 0;
>> +
>>       if (inst->domain == DECODER) {
>>           if (V4L2_TYPE_IS_OUTPUT(plane)) {
>>               if (inst->codec == V4L2_PIX_FMT_H264) {
>
> Reviewed-by: Deepa Guthyappa Madivalara 
> <deepa.madivalara@oss.qualcomm.com>
