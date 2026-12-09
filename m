Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795756;
	b=E+guxEJbE6JF6zjLCebUs5Adz/EngOyMQpmF+b2UeVvldtNvaOGGhgI/HASYj8KagggJ
	 7HLIQaOlT+Nt9Su9qvcxXaT9/xaicy5MmKsGrKuUGokNeVxlp8S4tHW483BRdNf/egH5h
	 WokOn6/3GrCFK+ut3ZE8fXAO54QnkFyNIWgHy8wSsfXqunEnqFzE/YfLvn1gTX8Mj0auY
	 U1WGqY1IlFt6+9SVIlKccDAKV3yubzjJwhie2PK23Gfi3oWEBrzCRuGZPgpWxrf5lYRfC
	 l1INa+lEPGyS8QUnHcK2mbJf5nV9+5yT8Ml9YjSE39Krd4/WP6vx3FHwtCEYark7L7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0xo/3AOOOXjfZEACydlQ8QRewDFd99qTLJAX8Dg4bAQ=;
	b=E2oRcYBz6idm8gL7v4GqXXnaH1xpR46d2Z+8DTicRKz4vhNqVHog35JW6H3ERJ0Atluq
	 StMn18Kcn0r8KnTQxO9lmhLRQaI7BlUbWi5H2KzCz9VPApapdSEuIMxJI6em2G4i4UjPR
	 N4JtV7/OVSS41CihiNpcPH674tyH4ndf5NsP0CVOmqUnbzBolDFbw59xoQLSIjuaCX6d5
	 RrFNhQ0p9Fg0ZtCgaOKQvyrxOk6QZTe3VpUoGZMS/yTtmEDcWiz5HVdPKrFx/y5BogWMQ
	 /5QeSE+1XOXVtA/x/iXc2DkEw6arEa8/V2KX4ikSF1pqf/JeGtFGyvQPiSvG9YDY7Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="UH/j/anM";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bA+A1wyd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCE4606A320
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 05:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCE4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UH/j/anM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bA+A1wyd
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94Qf94025390
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 05:55:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0xo/3AOOOXjfZEACydlQ8QRewDFd99qTLJAX8Dg4bAQ=; b=UH/j/anM0Ra0nGRZ
	ENEXJe2zYC/1TnutD+NbYZe+pCiE8VEfmbTjtbHEfr1DWioUgCM1IcWMwYMQFwRp
	OyY3qQez2YvNG+OhED2OE+UJSjnfr1UUQa2p2M6AMV5FB9uIQBjW4Mo+mzDyxLOL
	LhwDlNzzOO2qhR1IMH4EptdBUWgDPaoOiPRTa2DLwDV++Nz0Zv7DMx/hkNWdPLnD
	866gZX2FZO7ZZXzxtbzXU7a0ww7KBzodLgND2wTYQFOBJMCbmtlB50TRRgWIt+WX
	w0yFrqPHlM/Xr+qLRBhZrvvIOHwp/KYUQtAUBNFXQ8JvZ9BK/xoMAbdjukWQMpvE
	eTOnKQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerer9w3w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 05:55:55 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f439ebdb49so181625ad.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 21:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796795754; x=1797400554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0xo/3AOOOXjfZEACydlQ8QRewDFd99qTLJAX8Dg4bAQ=;
        b=bA+A1wydypRmjSc9/5+86QF6as0GCuGrCxIPvYlkK+BSRdqA73X4xK5M25HB/SXH/1
         LumcHy4LB62VPmgFUD8R2ZvgVNdNSUSo9nOXVqC7v7HOC/9vaIr5JmFD9l9pmYRaOODu
         b4xI61s+nAN2ycaOkDCm8H0pROtfl2sMZCq/fgSw7O+v16Spx8huOHxLreip4rG4z9Nz
         PKuX+sJSC+zo/vwywEM9k1poBaqjpP4tN+Qh3m4lXojBVKn7xBttC1iwMeGIOdX9b949
         YD0MNCwu/l0F5eg6TlAxkaDtvHP2Hp2ILFIkAJgQYMLDcjq6xrYlTOpOP8rmpyh9l5ao
         ieKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795754; x=1797400554;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0xo/3AOOOXjfZEACydlQ8QRewDFd99qTLJAX8Dg4bAQ=;
        b=MKW+Rlbm7LQ6wJcdq7JxCk6xfz7x7amfJ7P3yDR1c2F6ppZ1d7mSPqwygz777X7SZw
         XITXT70jka2RtaAxUrPcl+NQUl0CF+mQCOy2Mp+wMLePLej/qKgvqGP9TQR/LJAAa+K4
         Ax8WzEPBS59OVZVOmYfkLia1gvbpFNU9I6O5PPIWDuy141bu2bTuAwnEOwu6Jf/icbzF
         rW+y1QNRznmWH2sw1gADzAQKzaLJG9f2OIhFsi8rEKS0eK/W7IEd10eoXDzsh+Q6+ftc
         GlMoN0ufGiOzL4HmC0Swwf48ar50R3QAwPXzJXV3o0g9DHCAeXJo7GabeqhqIkmebQM5
         p6/Q==
X-Forwarded-Encrypted: i=1; AL+hErFrv6OYmfRN28+t+mrxc/rs+THeW1SXr1lNRugnYRGT7bbfpkn60WtOVz5wfRrYMEq7MTyyPhXbsFFE5KzD@vger.kernel.org
X-Gm-Message-State: AB4q+uEVG5mRONVUU7IU7qfXU60ORR6K+wHBXAhqgcXmkyvceM6i66qy
	Wov2FhzmR7GRU9xxdwkRHECdE13Ln2M/66TwR/qQDfu6PX+Rgf4oZPhRWqBCYXvZdxecrJa5opM
	92pp2gWfmjVY6Lj2Y6dsJlvBnyW96v2mFiZqXDZM6rmMiDVEdFIR3xkXNH+7Rix6edw3s
X-Gm-Gg: AZFdTZdhwGQIklYBogIiaSE2tRSvrX17w4gQ1b5w6AABfJStiNPld6+847ijCYQHbGv
	MUml2Ql9lokisUwOreGiwa6W/4l2qJVWhXm2PCGmCsO9E/UswYnuBLT9ERhwsdOeQ9QnkfrC2Gk
	l5T5j9OP/JfPt0C/4gwudltJfaRxCdiguBZvvRBm2xd0iKvVMo4JXrrPenhZkD7nzHiygFVvrKE
	hR6Z7sAxH6tccg9r6X3H3IynuWPHT+Td6guBVafQclSC37XHmJRvxXG9aMg4PQ2yECyqQXaiQUR
	koPhKSxsqHILBZIZT6U4w9daLz3paL6LdK3cmek6sgIVf5/32ZKAIuN9b92xGvlkcls20aBhFTN
	M1JzG4pQlrOAJ89fxggYMH6Af1qnCU+BKmoYIWrQQcPdB/p6a1dyCNSp8DUg73ecj4ZYCXMCcyP
	ZYT7Y/XUD9wmGXDB30/cvoj6bGkRU8RGIH
X-Received: by 2002:a17:903:184c:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f438e8a6a0mr6140525ad.0.1796795754420;
        Tue, 08 Dec 2026 21:55:54 -0800 (PST)
X-Received: by 2002:a17:903:184c:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f438e8a6a0mr6140215ad.0.1796795753914;
        Tue, 08 Dec 2026 21:55:53 -0800 (PST)
Received: from [10.110.97.41] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c334798sm8357135ad.5.2026.12.08.21.55.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 21:55:53 -0800 (PST)
Message-ID: <5993fd9b-4570-4d20-bb9b-980ffee9e785@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 21:55:51 -0800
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
Subject: Re: [PATCH v3 1/3] dt-bindings: media: qcom,mahua-iris: Add Mahua
 video codec
To: Rob Herring <robh@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
 <20261130-mahua_iris_enable-v3-1-311fdb15a11e@oss.qualcomm.com>
 <20261208154126.GA373793-robh@kernel.org>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261208154126.GA373793-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX1Oy5X/gZdbTM
 ATUxE0Scv7KV+hUR9uvBAyXA6uu5dflTB7RePFfEGYH4vGYYjeQB6xEmXn1h2sWuqtxm/gjVZBo
 jXh1NFhstwEbytivHNqILdTjsTifdGDoz7Tm1rvAjV0tmWrhVJvpaM4ZH3D/qnaUPf3xdDZf0EL
 uuJEaOWm3Q4DsN4TP8dMQ0rbY98JuZz5EzxrTkLjANd/9WVWwoJSxLeuU7DznRXaDDdRwALrxZz
 brtVuEE5aXn92t+UA14T/ui9LA/kwt3EZR7XGZFuAhYiQaywmdqmHCDmhstMeWq36HYCxjh5biI
 aD8bpI7jOC1DjH81a4V/HrqEQlr7QtaGcVrWBgY7LKjLlvZaj4JC0BfQHFX3+7H2Fa+DzKvVEUL
 4dne/vbTUyzLKqMkdnmI/RRWCr2UmeFVdOVdOoW0dVQMqLnx/916U7/TBQzy5Y+cpVjA4BktXdc
 g3SqfbDaJzv6tom7LjA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX6burXlOUwSsj
 hMVIKG1Q7yCHeq0Mrm4mwFXBWvDHPX4jO4iyUkqBeQqelK/vYqpRGgwzhQ3REf/WwJtXAvSEMD8
 c40KDUX3BTjuos/RiJk+yea5L0b4RFk=
X-Proofpoint-ORIG-GUID: YmuSYNmhhHnnAWKBF-jHJl-VAGTCnjIH
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b18ed6b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=swvzy3COHgrqm_aUyRwA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: YmuSYNmhhHnnAWKBF-jHJl-VAGTCnjIH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090020

On 12/8/2026 7:41 AM, Rob Herring wrote:
> On Mon, Nov 30, 2026 at 04:00:16PM -0800, Deepa Guthyappa Madivalara wrote:
>> Add a devicetree binding for the Iris3.9 video encoder and decoder block
>> found on the Qualcomm Mahua SoC. This is a single core derivative,
>> leveraging most of Glymur data with the clks, resets present only
>> for vcodec0 core.
>>
>> Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
>> ---
>>   .../devicetree/bindings/media/qcom,mahua-iris.yaml | 200 +++++++++++++++++++++
>>   1 file changed, 200 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
>> new file mode 100644
>> index 0000000000000000000000000000000000000000..5a96fd4ea08422daf3eb0fa832a75a4994e86ffa
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
>> @@ -0,0 +1,200 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/media/qcom,mahua-iris.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Qualcomm Mahua SoC Iris video encoder and decoder
>> +
>> +maintainers:
>> +  - Vikash Garodia <vikash.garodia@oss.qualcomm.com>
>> +
>> +description:
>> +  The Iris video processing unit on Qualcomm Mahua SoC is a video encode and
>> +  decode accelerator.
>> +
>> +properties:
>> +  compatible:
>> +    const: qcom,mahua-iris
>> +
>> +  clocks:
>> +    maxItems: 6
>> +
>> +  clock-names:
>> +    items:
>> +      - const: core_iface
>> +      - const: core
>> +      - const: vcodec0_core
>> +      - const: vcodec0_iface
>> +      - const: core_freerun
>> +      - const: vcodec0_core_freerun
>> +
>> +  dma-coherent: true
>> +
>> +  interconnects:
>> +    maxItems: 2
>> +
>> +  interconnect-names:
>> +    items:
>> +      - const: cpu-cfg
>> +      - const: video-mem
>> +
>> +  non-pixel:
> Nodes go last in property ordering.
>
>> +    type: object
> blank line
Thanks for the review. Updated in v4.
>> +    properties:
>> +      iommus:
>> +        maxItems: 3
