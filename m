Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826795;
	b=HhUP39AeETo5L1m+npw540cMpUL0UcgXf9CHpecbkFeq5WSsI4DYsBAb5qkrrmAzfs3I
	 hb0YSpvMWE4WZjpiN4Pb44pzNFfGaXomepRtq/6XtCMUBXgV80v+cw8MVBrmTuSFkbASi
	 UFxRVrqF+FyejE19rFaKSPCgT+MF0EzFURF5SoL7sEA2dEtzutVBQbTIdekLHBtpsMBJ6
	 fUS/l4mKG3dxiSkOoe4E0w/BS1XMNM0GwtFXDWLmA1cNU5NoU+dg+cIywq3kHlf63Jp+y
	 f0Nl/1NQsi9i845QbzO0DPRPv/tVY3to7lhS5DaPTgOa+kpwfC4IojrB0S2BN9n+W1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RTqddP5iSiU9/tI0MOuX/m6pBx9WsoGm8DkyhiZOfk8=;
	b=pNd2rT9IiVBFZVZftcp3goISAxtcWRpmxgX4gbuDy5+8poY1srqfcIeMAFS565NhwNbk
	 v06k4/GxQ05wso8jsrOYIXHQiPgJkvDucIrmNNC8mCd5eFHXnRk7eESc8fDvJdfUOmLR1
	 3KOO96PDRd8N743tEB1dQwT/TU9Syhl8ZbeZikXzeS33rKS+yfSTlE16GFCh+NjVnS4DF
	 mQKw4aniBu2YxNwsnOJX+3Sg+WhI3gEmyRpv57vA9as/2uGecgB3pN8mPg4oHxe39Js31
	 IZNk5ViRzBbTMTqBYJSthPzqQw05LDGBMoGf2BaG6rexyhAt22VMpMCph8GzUUOQ71A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="iXgg/4tC";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDB8Ob6b;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78BA606A337
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E78BA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iXgg/4tC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDB8Ob6b
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0vAGA3192999
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:19:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RTqddP5iSiU9/tI0MOuX/m6pBx9WsoGm8DkyhiZOfk8=; b=iXgg/4tC1oIrfiC3
	CR4SDcB9gztXJMHD8gZ++byfpiIj9fNY7s/9/9Boi/0HtAr53RrB58jifRwkaYIP
	9gCYgvkeiUUajQvsAhS1L9u1XHm9qvrhF+AS9N8gtglkIMhIN6IVJV8kJF/t0r+8
	+S+5Ukckn6eo3QSMAh9/86oCN+hLlEv0kHlktg6+fMbIwq5Bk+vsXfoimhuKjWAT
	wnBYdyh6KQrhTKDTbNjRVL6c/ySmLSEQHMs2MGgTKxl/r9R3pWS3auev68yGwh0t
	Ckr6FDGpaa9Llx8rV5tBJGzFOhdx3fBVuO0vEWRGQYZZJaXJu+6FKtBUmmONHVmS
	PGz/AA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nvy85-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:19:49 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9c903836aso749676a91.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 20:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797826789; x=1798431589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTqddP5iSiU9/tI0MOuX/m6pBx9WsoGm8DkyhiZOfk8=;
        b=FDB8Ob6bpKxfoVa94uoTmRHCph8hXXrKRKUpQjw7jt5e6E22XHaQoKMZrHH0yWI8aa
         1HXqWVgjZoBG5436SY9Q0yV39p2iDW6e8LFmSYkwTuf6TM3ZUJg/ynK943coXICtOxbh
         gYniJToDOu2DVPRFxHmm3S2BGRkvOzZz4IIECFRXYfDb+jFtDiQ9ZUtNgdO6YrqUBD4r
         WRT+Ic7TOsxzxRtZYKxuLNThKmICp2sjdtj6EkkAn+yw1t/T+he7jWSZlfKVlRBuQD+c
         np04IXmPpDuGP3uKm9FXgahcCZqLWUDG4HWswj9yHEDzp+0EH5bBBOu0NP+PVXR2Vj2F
         cdDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826789; x=1798431589;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RTqddP5iSiU9/tI0MOuX/m6pBx9WsoGm8DkyhiZOfk8=;
        b=mzftA4mEMZu2P+1iDqilh+dtwb2EBh5ArEUvuEst8In4j31iH7pTInl3e8BZNmzJTu
         JSoV2J19oheM0Q+j6jYrfy50KLFLr4yOAD1DfiTFboNB+7kW9J5c06tC0eZKE9vqv+Oa
         paxeXkwjLjQKaEsIjvdcrh6jQ0+UoLPQ4LND5HzN8TRhGiUA9S7YjXP3D9CkpltNA9K8
         /1v3FfM4d50u1c7D/v3k6OwudhhJkXgqnyV4xeLizv4l0SYR+IBilbJ6sulj/BJeFKoA
         Ew1DoB8hDuo5aADP7aLOTlNGS/s/QACKh1+cwlbjKxk2Xo+UzS8+wbnR3U5BCsH93P4M
         XCUQ==
X-Forwarded-Encrypted: i=1; AL+hErFej5Ou75bJ2TAh+JgHnyeQY5hrgA9zV01Qo4w0VfiU0SOT92aRp+HQW/M6RSi7+JaGyLxjyrtigykJxl+y@vger.kernel.org
X-Gm-Message-State: AB4q+uFqjZ+dKuGgaBF3SNlrNcsfCNZIsBCl9gZ+cgCaCOdkKuQDmEyH
	iHMjP2ph9dltAxsJuwtEepqF9fs2Ok8Jq+0vks3ZoQ5eIx/rAteSLhRUxWNGipMaBRdicqXwPBf
	3Iwb72yk90UaF+L3Vld//hJ60OjQGFnJhMO7tFTImiCva2cPyP3wzpl923sf4DyK8Cmbv
X-Gm-Gg: AZFdTZcaOCmSDFRGoQ/m1KY34sl+PCL0Bz1BVxOdJoTs8fD2F/+i6slNsHMU/oyfZhD
	DJsCR2N/rduAVNorHik+JSjOSIFIujB0FiivCcLX5RimHPqsgbLF7YRjPCNAg4hyr/JBMgaVziX
	jH/vjCKbIxlnYBSZ5Au55qEK+jYOXOnwoz5hetKLMsvK14IHmmpH792R8JjW2w4B7XouRQT6YVu
	sowhvVLlp+wnsrcdrZYBDW3kgxVZ90Eu943ccq90HAy7xknf3TuvAOeFUvYKLtlWV6Qef5uNW06
	iezuzJmktmZX7RgrBvTG1pgOu9jqMpUMlWot5nP2kAoIfvFQliqqlnlCSvMEpQxTjmc+lA9OaTY
	mYfVhH7YZX2zquvxudr9vcfWj/f42e4Me134ppmPZkAPGDfJxPzuWx31+/PwtIS+Ljen/tBPTkF
	WR/rz3Wo5+/Vn4jkQ=
X-Received: by 2002:a17:903:2409:b0:2e9:5178:4e83 with SMTP id d9443c01a7336-2f58cfd6610mr35875395ad.38.1797826788809;
        Sun, 20 Dec 2026 20:19:48 -0800 (PST)
X-Received: by 2002:a17:903:2409:b0:2e9:5178:4e83 with SMTP id d9443c01a7336-2f58cfd6610mr35875195ad.38.1797826788349;
        Sun, 20 Dec 2026 20:19:48 -0800 (PST)
Received: from [192.168.1.7] ([103.148.20.28])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212979sm34903245ad.18.2026.12.20.20.19.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 20:19:48 -0800 (PST)
Message-ID: <31b897d5-6fed-4f52-8654-dbaa49aef68c@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:49:41 +0530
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
Subject: Re: [PATCH v4] dt-bindings: dma: qcom,bam-dma: Allow memory-region
 property
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
References: <20261204-qcom-bam-dma-vmid-ext-v4-1-9498ec8cac8d@oss.qualcomm.com>
 <20261209-tacky-ocelot-of-control-cadfca@quoll>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <20261209-tacky-ocelot-of-control-cadfca@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b28a8e5 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=HJR4uFQtxy9D55A7dzNBSA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4_LuPZwGUm5YN7tYVFoA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: pqwIjHGSCGXKBW8qNhLmAKX3RTSTyZxo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX52rcpwsP9Zjc
 VbpW35Ho0Uw25Uu2yJJTrFf+JUvw55gVDwbhOBahI7Ba7M0kafldnLvDP44n3+F2kn583fCGFUF
 ZDu6oFZIhpg227Nqa+R1g1WJlGDJaaPAxRvhEdDdl1AfjaOX6u4kP4SQQwb0RR9EZnxyXs5kTKj
 zuIfCw2pPPY8mBe+ESY9SLn22jPTtPoEslsPyxvnfjjrOkOEdrhvSFlHosgzlmE0vMxxSPIqLIt
 NJsPc/Ah6Ns02ib0woXPdgQy4CHZRgQEuqcBcR2xQlFL6kEQAee3H8In1kTSGEQWdmtxYSOOjZp
 fcJD/i5LRkasn+yDkfviMUi1PXHzJrz0RSAYjOQMfTwljGtkVz7klnWsXbue8c3v81gZ4BWYfCl
 R7mOkwx63AJPSMGsae/X0nNOv8/bXOtKf35In+eQG2kx0RWlYkkVX/gvtjJPbr+Sk+LPh/fPAWK
 X/FyuTKUNeLZrEiaonw==
X-Proofpoint-ORIG-GUID: pqwIjHGSCGXKBW8qNhLmAKX3RTSTyZxo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX84nKkijW6HFB
 Mm5+TrtdSqIqDWjQL63HLTER9/pByu79qfT1hwy0lv4JoeD+KV9CYJd6HF04Vdj9G3u8zEAWTFU
 ek6gZDzVBYRfOcH+vholjAA4h9rkvX4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210012

Hi Vinod, Rob,

On 09-12-2026 01:22 pm, Krzysztof Kozlowski wrote:
> On Fri, Dec 04, 2026 at 10:23:03AM +0530, Vishnu Santhosh wrote:
>> Some Qualcomm SoCs, such as Shikra, run the modem in a separate security
>> domain, preventing it from accessing BAM descriptor FIFOs allocated from
>> arbitrary host memory.
>>
>> Add an optional memory-region property to constrain DMA allocations made
>> by the BAM DMA controller to a restricted DMA pool. The pool is allocated
>> dynamically by the kernel, so it is referenced through memory-region
>> rather than described with dma-ranges. Access permissions for the remote
>> execution environment are managed separately.
>>
>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>> ---
>> Changes in v4:
>> - Explain in the commit message why memory-region is used instead of
>>    dma-ranges (Rob)
>> - Link to v3: https://lore.kernel.org/r/20261021-qcom-bam-dma-vmid-ext-v3-1-299355e8dd3b@oss.qualcomm.com
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>
> Best regards,
> Krzysztof

Gentle ping on this patch. Now that Krzysztof has given his Acked-by, if there
are no further concerns, could this please be picked up?

Thanks,
Vishnu

