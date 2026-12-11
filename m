Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973209;
	b=2VsqxieEyVEcmfK8hIEvEsReI6hIPypPOjOFW2VcFZ0GEhhLKMG0B3E7W417B7JqOsUm
	 uVf/j814r8TPEeg0b86ZFTcMlz5PrIFaxNhOxF8XzwsTuMT3p5cWvnpZM4i4XQ3EbJ6Bs
	 HPINDshDr0hhxkRYZ++GNIQOL5yWR84pQX+kW2W9iSARoU6YFD1XK2Ea3qJ1+hEbVrnzx
	 FQlQ8dWUkUQEkDd4laR2MllkuJ5qNwvGBNPHSC6st1f9KQhEztmHEt/TQ5cJzaL+6nOYx
	 N/leV0vNielFqeJT670eXh8kCOfkFBiAYRrylDW58LgJJp6Rk8zciK2OKToimbJUk+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VDH7HMIyZMIjKVZCG5S1ufUvv6xVJho88hu7kOWuW9U=;
	b=IkgcXVylwnQrJN5Y1L+TEY6aJadu1Iw7nrwiNZqzDnLmgF9TlMgmv+8LL7fMDp5OzG7n
	 QmahSrkgyCwdwFTlYcy4KBzdzhaf8BnnXCEe1kBFHvU4uS0bY1ZE78d3mc+epqCwt09HG
	 w4lJwWqeiQ5AaYT8jk4v789LpFy1lBMMpTaAw7OlV6EOPgruvkUT2LbOg6yjhESVPJX2h
	 lXpqiYRpKzFjJyUC9IO4ZjVYxSnH3a8k9k9p8f202ELqp5h3Bc29uYFKce1M0y9jBnn7T
	 ORgihmgQhkB+GeGIFX5dTP9zS8HmJgXd0GuVkpNFIpCNbiao2UibSsf4s0jxAZ77org==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQF9Xh9F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JXrRRZ2E;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B538C606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B538C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQF9Xh9F;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JXrRRZ2E
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6JR5B3924156
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:13:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VDH7HMIyZMIjKVZCG5S1ufUvv6xVJho88hu7kOWuW9U=; b=GQF9Xh9FvfcYTQc6
	WWbXB2AKpX3IhlAGZSY62PLJoEgWKQO9/fdg+XKr1zvP5hdbazkhffEyPzEzbEpM
	Ue/tjpypUr8t0R+QSwOhvJAUMZEh1TcuTlYn9ztO7NwOka0VwW7n1qmT1hcy8md4
	n5BRv09G8zXoxUMyM1flS4YrD8S/IdIMEcbW5JxvaS+O2oKGmBMVPOoFClNj6TGD
	7zHbnxvF1CcmPR73SSpGI2HqA41b9mPCCI5JoIjdisNixxqWN9Itv3wNz7pJ/PDL
	eg1VEehfiTEBh5k/V94daQoSuUdFyCAzosqddDY01VIdAKUt6Ebmoc75rJNQRKh9
	mT+aLg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt906j0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:13:27 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so550425a91.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796973206; x=1797578006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VDH7HMIyZMIjKVZCG5S1ufUvv6xVJho88hu7kOWuW9U=;
        b=JXrRRZ2EyezFwzfVZ6FvLRo4F2WLOfkjw7UvML93DARZfxPUu7L68VGvriPiagIGAS
         zdMpkAKWcIGFxph/drwSoTPitPQBx+A4GToGKd5dLXM+E2tl2cl+F3tmrqzN6KNQV/ZP
         r6acvK0M8KKhBM/cXkip5pEQctJgJzktfb8EDv3jjXSjUbUrdnMUih9fO09VOpH5l9Uu
         /2GKbxO6v4f4PYuzq2vkBtZmGvKnOSXEr4N7M3+L6p4F/xbYtRQfFBiKDHFNnaYwF/EB
         lTu+NzlUST9zL4Coj//PhtG0jA7Y+yFgC6ytGhMn66iUBfwPweN+H+CsqOB5lvuP/HKu
         EvRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973206; x=1797578006;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDH7HMIyZMIjKVZCG5S1ufUvv6xVJho88hu7kOWuW9U=;
        b=SJRIMwp2rqF0Tlb454aEfwtgWEUASnhnJvw8HjzCSZb7NZ0LSBeLuL2trFTy4NQwPi
         rqa8oh4fmP/a3+Zt0XdJPSac4Req0Gf6ki+EV36JWO46ug1nG5iA7o0IvCxx2xcrrV7z
         70lzjN8w2Kc3hLHdC9UwauBh/ClpoKHWNzWF2+/AuKJKqyNDYYoxWXZBelBUq5Qu7LWB
         nTZ3Bm6Ef/ZgnDIvP/yixFReU/pk5V1sjMyKVDof6B1eWZPtx2eZsJ+sOmPhD18wvaxy
         FqxCCC9ZPkosu08tcbnzeGIVXoBuN8PaQczYQmdBo9RjqX3+B4foUAwHt1eaNMWGu++4
         NCyw==
X-Forwarded-Encrypted: i=1; AL+hErGCHG22IWfzLBM3gbbU8yCAbOa0ZROC9D8tNa72OVImdBvlgRgl4u4GvRDNmCCLI9/DR7SmT0yaYlLCySW5@vger.kernel.org
X-Gm-Message-State: AB4q+uFr6XGbojxynH3/MWp5rAAS5Vx75ftRk1so4AM46hkJ6rj9A5Gd
	r8wFeFyz4s4qVgr/9IzQkVNMIDQb6OJHbObpif/ONycnZqyllGJEMrmI5Dkuhk6oatRbnXrU9SR
	luHYSGqneaAtKdSr/4nX6mQgbmzU+15hJ5wmlpdyZYqCmcPQ4QDp9wmSC5jK12n2fZwtt
X-Gm-Gg: AZFdTZeUutgIanTRycCuNHSidq3HFS2wwgTOjQIqz63Bdi9K2apATDBJGXUhjGguvoP
	Wr2g8YahtTLsJE8zEqTvDFuxZJLXhxJIgHL7G2U4ZaOkTsTuF08+zYCVFpj5hTmzdoxp+w2amWp
	hnvNTmTuunR3SDDrC7CuhvhbIChXd9+70KxsOdaThs+HR6+EL4fw6nQzelJ0FS62uGvpWKeoqlB
	QZ0E4/5BMDkGOOTcLLuga6NqUOwcIaVSWc6X3n5ny2SDdvrwH2yh2sdoQEnN4tfRAB/zNHdpRCz
	j4F9d3Iwe8Al1O1fB31kvyE+DG6QTEy4d2br7ag9ddaAFiF6VInggRHkm46mBNoTlQYdknvSncv
	jNGhjamXS1Vi9WhIWYjCLusy16wFQFKI56HrpmpxftB0bu5aDRyh4YN3LlLjxMJvu4XIKARRoXw
	hvj4G+PHD35fnOcs7WXXkDwCNJp/gXUDIkceE1VIihYCSchgBSfMW4FCE17nMIpA==
X-Received: by 2002:a17:90a:d60c:b0:3b8:adae:e1d0 with SMTP id 98e67ed59e1d1-3b8ba80a295mr1457001a91.24.1796973206221;
        Thu, 10 Dec 2026 23:13:26 -0800 (PST)
X-Received: by 2002:a17:90a:d60c:b0:3b8:adae:e1d0 with SMTP id 98e67ed59e1d1-3b8ba80a295mr1456967a91.24.1796973205656;
        Thu, 10 Dec 2026 23:13:25 -0800 (PST)
Received: from [10.149.107.227] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cf6f5sm1099033a91.2.2026.12.10.23.13.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 23:13:25 -0800 (PST)
Message-ID: <b5feaa62-4679-46ce-912a-c09bfba02d06@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:43:19 +0530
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
Subject: Re: [PATCH v4 3/4] remoteproc: qcom: pas: Add coredump support for
 secondary processors
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com>
 <20261126-oob-support-glymur-v4-3-ad4ec5dd4b0a@oss.qualcomm.com>
 <20261209183844.wvms2kngmtcaca64@hu-mojha-hyd.qualcomm.com>
Content-Language: en-US
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
In-Reply-To: <20261209183844.wvms2kngmtcaca64@hu-mojha-hyd.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyOCBTYWx0ZWRfX9GWB9iUbHM9B
 BWFRfZ+/t8V//RFwP9TReQ8mBE5M45OIeQaxwRdFVAAsdPiG0fSVT1lfRQgoHWPexJ4zpL8gMUi
 InhaiAiWbbwjIHwXw03de9vi/XPoYIs=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1ba297 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pyIlvafRIhIPxStTWMYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: biDCER6rhC9Ld1lik4OU54PODSnpO-aL
X-Proofpoint-ORIG-GUID: biDCER6rhC9Ld1lik4OU54PODSnpO-aL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyOCBTYWx0ZWRfX7x25DpaU9nMi
 iM0u3DLqCMDiQ5n/Og8K5GOSd5HBpJsiYqMsphEb6y9qm/eNVui+cAOaP+udjA0Zi3uICVORxmf
 J9NmEfRYu/52MrK/Nz3j0bo+3eOFflvFclnKZpVKXQaU/rmprxywaHdxmuSqLVqpAZCOlMngIYs
 QzJ3ZmALMS0bkizOBUtrIyQZiCwHyRMGi3JtCFlZqN/te8E0NLuVtCf7000UBvoX9pTlz39kAW/
 D3/oil9Z6C3t9VxeLo36qUazF69kaUbVF2NDtBT4F4/3/pfgKXgUEm7s+x/N5IDxyWzW8Ak6gAc
 rTnxCHhSLUYUekde7NJKTQ3m66WnrBXXjN1r0QLmQ4K9RVR/gN7JrA4CTCmTb54ONOomC4T30FC
 te05kvzg03Ls78DAoKhs546WkAMjgayqSWmjPJWxSmfKZd5dRyFnI5KJJgV3zzUTN214+wnxVu2
 R4y/viC0Wj24udoKaHw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110028



On 12/10/2026 12:08 AM, Mukesh Ojha wrote:
> On Thu, Nov 26, 2026 at 12:43:56PM +0530, Anvesh Jain P wrote:
>> Add coredump support for PAS remoteproc instances with a secondary
>> processor by registering dump segments for both PAS firmware images and
>> temporarily mapping their carveouts during collection. This is for debug
>> dump collection and does not provide operational device recovery.
>>
>> Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
>> ---
>>  drivers/remoteproc/qcom_q6v5_pas.c | 81 +++++++++++++++++++++++++++++++++++---
>>  1 file changed, 75 insertions(+), 6 deletions(-)
>>
>> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
>> index 1e51371e445f..1e55b00357c8 100644
>> --- a/drivers/remoteproc/qcom_q6v5_pas.c
>> +++ b/drivers/remoteproc/qcom_q6v5_pas.c
>> @@ -138,6 +138,7 @@ struct qcom_pas {
>>  	phys_addr_t region_assign_phys[MAX_ASSIGN_COUNT];
>>  
>>  	void __iomem *mem_region;
>> +	void __iomem *secondary_mem_region;
>>  
>>  	size_t mem_size;
>>  	size_t dtb_mem_size;
>> @@ -185,6 +186,11 @@ static void qcom_pas_segment_dump(struct rproc *rproc,
>>  	memcpy_fromio(dest, pas->mem_region + total_offset, size);
>>  }
>>  
>> +static bool qcom_pas_has_secondary(const struct qcom_pas *pas)
>> +{
>> +	return pas->secondary_pas_id && pas->secondary_dtb_pas_id;
>> +}
>> +
>>  static void qcom_pas_minidump(struct rproc *rproc)
>>  {
>>  	struct qcom_pas *pas = rproc->priv;
>> @@ -611,21 +617,44 @@ static int qcom_pas_stop(struct rproc *rproc)
>>  static void *qcom_pas_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *is_iomem)
>>  {
>>  	struct qcom_pas *pas = rproc->priv;
>> -	int offset;
>> +	phys_addr_t base;
>> +	void __iomem *region;
>> +
>> +	if (da >= pas->mem_reloc && len <= pas->mem_size &&
>> +	    da - pas->mem_reloc <= pas->mem_size - len) {
>> +		base = pas->mem_reloc;
>> +		region = pas->mem_region;
>> +	} else if (da >= pas->mem_phys && len <= pas->mem_size &&
>> +		   da - pas->mem_phys <= pas->mem_size - len) {
>> +		base = pas->mem_phys;
>> +		region = pas->mem_region;
>> +	} else if (da >= pas->secondary_mem_reloc &&
>> +		   len <= pas->secondary_mem_size &&
>> +		   da - pas->secondary_mem_reloc <= pas->secondary_mem_size - len) {
>> +		base = pas->secondary_mem_reloc;
>> +		region = pas->secondary_mem_region;
>> +	} else if (da >= pas->secondary_mem_phys &&
>> +		   len <= pas->secondary_mem_size &&
>> +		   da - pas->secondary_mem_phys <= pas->secondary_mem_size - len) {
>> +		base = pas->secondary_mem_phys;
>> +		region = pas->secondary_mem_region;
>> +	} else {
>> +		return NULL;
>> +	}
>>  
>> -	offset = da - pas->mem_reloc;
>> -	if (offset < 0 || offset + len > pas->mem_size)
> 
> 
> I would have preferred the older way of checking via offset.
> 
> You may need a secondary_pas_id check before doing the range check
> for secondary memory range check.
> 
> 
>

Ack, I will use offset-based range checks and check secondary_pas_id
before checking the secondary ranges.

>> +	if (!region)
>>  		return NULL;
>>  
>>  	if (is_iomem)
>>  		*is_iomem = true;
>>  
>> -	return (__force void *)pas->mem_region + offset;
>> +	return (__force void *)region + (da - base);
>>  }
>>  
>>  static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *fw)
>>  {
>>  	struct qcom_pas *pas = rproc->priv;
>> +	const struct firmware *secondary_fw;
>>  	struct resource_table *table = NULL;
>>  	size_t output_rt_size;
>>  	void *output_rt;
>> @@ -635,7 +664,25 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
>>  	ret = qcom_register_dump_segments(rproc, fw);
>>  	if (ret) {
>>  		dev_err(pas->dev, "Error in registering dump segments\n");
>> -		return ret;
>> +		goto cleanup_dump_segments;
>> +	}
>> +
>> +	if (pas->secondary_pas_id) {
>> +		ret = request_firmware(&secondary_fw,
>> +				       pas->secondary_firmware_name, pas->dev);
>> +		if (ret) {
>> +			dev_err(pas->dev, "failed to request secondary firmware: %d\n",
>> +				ret);
>> +			goto cleanup_dump_segments;
>> +		}
>> +
>> +		ret = qcom_register_dump_segments(rproc, secondary_fw);
>> +		release_firmware(secondary_fw);
>> +		if (ret) {
>> +			dev_err(pas->dev,
>> +				"failed to register secondary dump segments: %d\n", ret);
>> +			goto cleanup_dump_segments;
>> +		}
>>  	}
>>  
>>  	if (!rproc->has_iommu)
>> @@ -667,7 +714,7 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
>>  	ret = IS_ERR(output_rt) ? PTR_ERR(output_rt) : 0;
>>  	if (ret) {
>>  		dev_err(pas->dev, "Error in getting resource table: %d\n", ret);
>> -		return ret;
>> +		goto cleanup_dump_segments;
>>  	}
>>  
>>  	kfree(rproc->cached_table);
>> @@ -676,6 +723,11 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
>>  	rproc->table_sz = output_rt_size;
>>  
>>  	return ret;
>> +
>> +cleanup_dump_segments:
>> +	/* rproc_fw_boot() skips resource cleanup when firmware parsing fails. */
>> +	rproc_coredump_cleanup(rproc);
>> +	return ret;
>>  }
>>  
>>  static unsigned long qcom_pas_panic(struct rproc *rproc)
>> @@ -748,11 +800,27 @@ static void qcom_pas_coredump(struct rproc *rproc)
>>  {
>>  	struct qcom_pas *pas = rproc->priv;
>>  
>> +	if (list_empty(&rproc->dump_segments))
>> +		return;
>> +
>>  	pas->mem_region = qcom_pas_ctx_map(pas->pas_ctx);
>>  	if (!pas->mem_region)
>>  		return;
>>  
>> +	if (qcom_pas_has_secondary(pas) && !pas->secondary_mem_region) {
>> +		pas->secondary_mem_region =
>> +			qcom_pas_ctx_map(pas->secondary_pas_ctx);
> 
> nit: wrap this in previous line..
> 
>> +		if (!pas->secondary_mem_region)
>> +			dev_err(pas->dev, "unable to map secondary memory for coredump\n");
> 
> this is redundant.
>

Ack,  will change this accordingly.

> 
>> +	}
>> +
>>  	rproc_coredump(rproc);
>> +
>> +	if (pas->secondary_mem_region) {
>> +		iounmap(pas->secondary_mem_region);
>> +		pas->secondary_mem_region = NULL;
>> +	}
>> +
>>  	iounmap(pas->mem_region);
>>  	pas->mem_region = NULL;
>>  }
>> @@ -1276,6 +1344,7 @@ static void qcom_pas_remove(struct platform_device *pdev)
>>  		of_platform_device_destroy(&pas->bam_dmux->dev, NULL);
>>  
>>  	rproc_del(pas->rproc);
>> +	rproc_coredump_cleanup(pas->rproc);
>>  
>>  	if (pas->tmd_inst)
>>  		qmi_tmd_exit(pas->tmd_inst);
>>
>> -- 
>> 2.34.1
>>
> 

-- 
Best Regards,
Anvesh

