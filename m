Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921386;
	b=36O5QX3S9TNkg3Xwm/gzuXVmDZ0bieOxUyUpdJOeWfcJ0hhRAHBsyhDmEIBfG2oGFuxN
	 8cC3I4kIHx7ey87D16V1jJ/TLcTRjgyYIzIZeJSZMPjn63ICiqbDeYGrcjOOLAhe8d8r4
	 76AvJmJ9bTOESbIiwwB79++f+tO0mpG6YpWPR+SwIz/fkgToUtgVFhFHBQ1ob+Xa8ok6B
	 wSBW43C/oxk5L8awpvQrS3rQ9egNN7P4frc3688MIE3VRIf8x7b8oGu6LBPvjRFDYCe9x
	 y/pCVOIpI+p193K3IRqcMUBGSRf/7O3cH4CWPU/hPjk2m9FVKJjW3Qamo27RcJxq1qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921386;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4SY8TEBQqIe/j8rdoYZravjzmU8oRm3irRf3gM1EteI=;
	b=dOrpD+bmsDNa/QiJvCSqHGTpWOXAmiLbESuhABoJZJvKWkqPPkQ7XxOytv+vIKfkLg/l
	 Hmf3FCTXAipBkM4Fw4pdCyv1zY1uh60WcrGRwtjYy4H3B/ywSUN0hlvMycAygiDgxa97H
	 csOsSiUS0xIlQ6PBSONbWD/yT+EUPFQsIK/jKL35xTi23yXgmC3T7cJMTLG68afgcivq2
	 KCf6hIWcPXU1K9o/Xk3rsPQMuNEMgo4UCmMXCiM9o54LmAdfMhvZOUlsUvSGzkqRJe8K0
	 HuF7Zh8Vk0yOTZhWPLBi8zx9yYgdgAH9bRHtDlv3Xrt0jHPUcYy8m/1SdVNxzgqgVjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YRjdPLc4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZunrZH7m;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3821606A334
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3821606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YRjdPLc4;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZunrZH7m
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5V27j2756449
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:36:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4SY8TEBQqIe/j8rdoYZravjzmU8oRm3irRf3gM1EteI=; b=YRjdPLc4vWIqkRTX
	9hEX3UOYM//y7Z3xO9pHmYKVTwnVxcwsuWwG98mhONL8v2LKpxif31IlZGH5l8uc
	UUOEKEfF7V8eR9GsrJPS13KDTIB4eLv/tSDS/rD42Vj3x80Yugs/CbXclF4Zkxzc
	pRFMMTEeP4KBEDuvftKOKjo7n9D6PG8ZA+OM2BVXsWZIIVe4Xs5xMzSufHJnmS5J
	5dSyjrRYOy2RZV8VS2SknY4oSXtmgJRl+v08+FT08M1j3fod5/+vetAD/KG1Qged
	EJYx2xgaVPQZ31mLyxIjQtVJN410Ta4C9QH4DgxzBV0DEAs2YtiDKz84dGgmHmqD
	2QrRDg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbug9fw0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:36:24 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7607efe98so6832825ad.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 22:36:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797921384; x=1798526184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4SY8TEBQqIe/j8rdoYZravjzmU8oRm3irRf3gM1EteI=;
        b=ZunrZH7movUk2aR3JHxjUs9zxJ7/LYaHl+SPAwpVJoFcfZuaVtCI7TyohkrdrD8TnO
         kZeBwU0Hlg36d3yhfBkTJpep3iMxYTgG1T8hhuFAGU03N1NrinWmIOtHV3IJY2juHYMh
         XtoYc133MRJsK1nGKd0x6qK5r5eP3XTSQi5GvqfOhEg4qxTqN5NjrNa5h+W3MXa35eRc
         D2RujuZF7+p40REs+wxgADlve2RD/8rWZqgdoYRNO8/qeKiTdh7vHYqJpQjojE2G/AHL
         uMUEbKj8Ru3kF6WkSPU2sCrp3QDwAWcwFJCowKsoiankb8RpkrSRHTH1sa10zej3zFc/
         yg1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921384; x=1798526184;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4SY8TEBQqIe/j8rdoYZravjzmU8oRm3irRf3gM1EteI=;
        b=DB6INAl6Yew4LNvJrNmRlHF6FIgfOSf+ch9riSBz7mwqoFVXxswmQ5Qv7du6k4yvK+
         IdesphoFfMQNjJE7DUZlMBT4WJ+nRU2RkmWmVU3ZSLyTqCJ1+PjcbMo3sGKDNPhrpQYX
         xiOHWbCDF9mCYI/snk+0mAlE7bB7xsM6RAKxICr6DN0KCFV4UJiBr5ZaaynAhbBrKBSM
         Xoufn4kMRcv2Dx2HqKRKAZh1yLMFA3bxBmtBNGFGkRuFTMDechoZCr7SGzqH52DeimJh
         Nxz8JsizqnsxdlNSRTJQfxCWyBHWPR1SLtTbhqsR8qIjiEXcYVoP8elMCLYwZs61Y72p
         9DHQ==
X-Forwarded-Encrypted: i=1; AL+hErG/2qCP/QmTgR2rYIBUuH8WqoaU9JM1PGxsGDj2mh9v99ynS9njoX/doR9g7LTb6kx1CwkoCrBMz7cj5Jl2@vger.kernel.org
X-Gm-Message-State: AB4q+uH7GoG91VR0P/l3EtDaUCUDNop5vVdPwPVIMTNQVeg/f8nwxHx2
	qU67Y6s93GEYT51eJZyYKy/T2LlwLOkBijf1nqsNF/xA1SBYFmacxaPEE91/eqBXQhKfRn+/nvd
	9sX9Jg8hVUXWcLVjKBcpo9lTRMvVzMQH7xSA+FYMqnuEFdlpl4oLXE6RBF+OCSx1hC9fg
X-Gm-Gg: AZFdTZfA9IzwaPBUtwrjATMwWi9Z6tj2ZzW4JRNCz2Q90rrDmCth0zXNvKzQTBIBwZl
	rdZ0KWkUcpw1uKzqV4zHI1njvV6sgnGCqmh87UV8eb/D7xAHujz+EE5rt7bDN9HtvmwmT8Hb+FY
	n6IKU2EgZkIwOYJVZD2DL9lHc1Gn9nu0FveFVsMgzAnco7dSz3RsYCfbQHYROkHfUpKWR73XVXP
	GmhYI+wKHCAQl3RcI1uqq26Z3NKu0FUb0QZTOwF5tfdGBIO+hoSCpFasLsFEUXEhnHnLbUq9vcy
	5DxBR6CBq+8kAhSGZ+Vi4kMKSYIyBi07yOFfC2vwmA16Cy4srhgXxiySLGORoMTWvvqV9LgZFcc
	3C2ohxii1WzlLtb8t353E0abgYTwCapEmnjG6mGfGNQ5jbPPS1+WQ3HHGGiYO+RDCy7Ah0QCMY0
	bIpnDngcW0FUv7kg==
X-Received: by 2002:a17:903:2285:b0:2f0:6a92:721d with SMTP id d9443c01a7336-2f772375286mr10548745ad.36.1797921384177;
        Mon, 21 Dec 2026 22:36:24 -0800 (PST)
X-Received: by 2002:a17:903:2285:b0:2f0:6a92:721d with SMTP id d9443c01a7336-2f772375286mr10548515ad.36.1797921383689;
        Mon, 21 Dec 2026 22:36:23 -0800 (PST)
Received: from [192.168.0.6] ([183.82.184.176])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f776db4c6bsm5211155ad.44.2026.12.21.22.36.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 22:36:23 -0800 (PST)
Message-ID: <83ab050e-2b13-4d43-a0b2-f6827b26fe2f@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:06:17 +0530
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
Subject: Re: [PATCH 2/4] media: iris: Fix NULL dereference and leaks in the
 iris_open error handling
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
 <d026bf9b-14f4-cf88-cc6a-19add8189aa5@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <d026bf9b-14f4-cf88-cc6a-19add8189aa5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: -5TAwuctUyF5z_ttgdHsIDfe1ElNDf_6
X-Proofpoint-ORIG-GUID: -5TAwuctUyF5z_ttgdHsIDfe1ElNDf_6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXyWDdIxVw+Dly
 bUhdmk06A1O01vmv6KxHMzOPndLDbAGutDHmEmeNuRXUZXQaTLQG9rZiVZLvDOLC7Qr35i5TlrF
 cnArf4+njvaKw9p0MpWFBhgT15mmJk0=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a1a68 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=XMoqhDnEokvW6Sy6JsM86g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bb5okMkM3QETncN6vBoA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX/gnCYlrBvZB2
 u2t9Q0jLKnkV7zRvtVu3tjWT5kRG98zvOiGj5pXhitjjDNmwHOh/1+Zfc+7zBcua+PBUfku9QbK
 AdayqP+Cqb5KMi4MAAcmKoBGkXaIph3yLJvn+DV6n4JUf5HwYR2kVmPdTceG0uA4UAwRj7E/9iA
 ypI/1b3DOSsQJAN/CN+UUfz0wLkB+PNUXKTBU1Q9NKhRrfW71g5EpVGKUFDoOjduEsGw9p5l72p
 nA27CfCEgwly2wHZNHdRKD/f95wiJYlWlf1qMS9s43nnK5H8URSs8ph4FE4Y9t8eXEsBKwXblqE
 CFMkgPfAWyuXtxJwrzNWOG4QD8letuXOKHXi/lHRQOWN8LJBBX6VGMz4ZbBIUz00z1rbBaAUpjG
 SR33LP19zR7nCXhK5zP4mYxYJ3lDIHrhsMaURg4ZKi844MEa5FQFcqkrv8u3poyryPIXlkf+l7x
 rybCBLHglOLDYlGz/Sw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017

On 12/11/2026 10:52 AM, Vishnu Reddy wrote:
> 
> On 12/3/2026 3:52 PM, Gourav Kumar wrote:
>> The decoder instance init uses the format structures right after
>> allocating them, without checking for NULL, so a failed allocation
>> crashes when a decoder node is opened. The open error paths also leak
>> memory. If the instance init fails after the formats were allocated,
>> they are not freed. If adding the session fails, the control handler is
>> not freed.
>>
>> Return -ENOMEM when an allocation fails and free the control handler
>> and the formats on the error paths, in reverse order of setup. As open
>> now frees the formats, drop the free from the encoder instance init so
>> they are freed only once.
>>
>> Cc: stable@vger.kernel.org
>> Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
>> Fixes: 33be1dde17e3 ("media: iris: implement iris v4l2_ctrl_ops")
>> Fixes: 397ebadcbc21 ("media: iris: reject open() when the session limit is reached")
>> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
>> ---
>>  drivers/media/platform/qcom/iris/iris_vdec.c | 2 ++
>>  drivers/media/platform/qcom/iris/iris_venc.c | 5 +----
>>  drivers/media/platform/qcom/iris/iris_vidc.c | 9 +++++----
>>  3 files changed, 8 insertions(+), 8 deletions(-)
>>
>> diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
>> index 0dd33ff447bb0..2c7d173ebd0b8 100644
>> --- a/drivers/media/platform/qcom/iris/iris_vdec.c
>> +++ b/drivers/media/platform/qcom/iris/iris_vdec.c
>> @@ -24,6 +24,8 @@ int iris_vdec_inst_init(struct iris_inst *inst)
>>  
>>  	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
>>  	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
>> +	if (!inst->fmt_src || !inst->fmt_dst)
>> +		return -ENOMEM;
> 
> This introduces a memory leak on the partial allocation failure path. If one
> of fmt_src or fmt_dst is allocated successfully and the other allocation fails,
> the successfully allocated object is not freed before returning -ENOMEM.

It is freed by caller. When the instance init fails, iris_open() jumps
to fail_free_fmt, which does kfree() on both fmt_src and fmt_dst.
kfree(NULL) is a no-op, so whichever one was allocated gets freed there.

> 
>>  
>>  	inst->fw_min_count = 0;
>>  
>> diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
>> index 2f2c56bf9122c..0be34d63ea022 100644
>> --- a/drivers/media/platform/qcom/iris/iris_venc.c
>> +++ b/drivers/media/platform/qcom/iris/iris_venc.c
>> @@ -22,11 +22,8 @@ int iris_venc_inst_init(struct iris_inst *inst)
>>  
>>  	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
>>  	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
>> -	if (!inst->fmt_src || !inst->fmt_dst) {
>> -		kfree(inst->fmt_src);
>> -		kfree(inst->fmt_dst);
>> +	if (!inst->fmt_src || !inst->fmt_dst)
>>  		return -ENOMEM;
>> -	}
>>  
>>  	f = inst->fmt_dst;
>>  	f->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
>> diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
>> index 05aab6e3005d5..b99375d7138cf 100644
>> --- a/drivers/media/platform/qcom/iris/iris_vidc.c
>> +++ b/drivers/media/platform/qcom/iris/iris_vidc.c
>> @@ -221,20 +221,21 @@ int iris_open(struct file *filp)
>>  	else if (inst->domain == ENCODER)
>>  		ret = iris_venc_inst_init(inst);
>>  	if (ret)
>> -		goto fail_m2m_ctx_release;
>> +		goto fail_free_fmt;
>>  
>>  	ret = iris_add_session(inst);
>>  	if (ret)
>> -		goto fail_inst_deinit;
>> +		goto fail_free_ctrls;
>>  
>>  	inst->fh.m2m_ctx = inst->m2m_ctx;
>>  
>>  	return 0;
>>  
>> -fail_inst_deinit:
>> +fail_free_ctrls:
>> +	v4l2_ctrl_handler_free(&inst->ctrl_handler);
>> +fail_free_fmt:
>>  	kfree(inst->fmt_src);
>>  	kfree(inst->fmt_dst);
>> -fail_m2m_ctx_release:
>>  	v4l2_m2m_ctx_release(inst->m2m_ctx);
>>  fail_m2m_release:
>>  	v4l2_m2m_release(inst->m2m_dev);
>>

