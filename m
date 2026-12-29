Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531013;
	b=JDnXrYG2r3tcXQ6N9bTHeSb/ro383V6PDW5d7QGhej5ll29fdwfoURa/xBwiFSyK9rjz
	 t7bmtlERBm9vZE1hpNG6Klop9Nko1bzLwnmrZ8WV6RzjFKQCHzkdKKBFtbtgUX5/t8XIc
	 STDbK9UkrlbPEEDLLVJ1WktDZixfmRMCSjd4u1efx+LgTXQpEqvTKJKNIes8kI81QEQDY
	 ip9FhbVzkxihhIocQcnPmSKAF6eRa/DWyO8TGRyh9aT3BlkPNAnZjO/bofTXkSI305Qsi
	 B1GUEYQljOYON0NKZ/IeEPL9wzJkK800KsLxsvbnt1dITC5fRMSNLlEpavuyUpJ9xnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531013;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UGP6EGDd0r4ogoZUr7q+nstsm5Rn3DJE5sLYj+oUMQA=;
	b=HutxlHef+7JP84Bud/eGWhJCRDVghw72QYZA0pQMMT/aDroP77o1YZ6hNHZddu5rnYuR
	 BjaRoFtuqRxKtPZbLOYY50WPnq+tq07D7dNpz31OL+I9mIQ5Br44rTYjk5HF2C43DPfxc
	 OdrMwRHWE5Q+LH5dM40+UpbocVsfL5+DB//ldWigibtqrep90ReX+Bvnte8PDGu8oFX+E
	 C9QwMwFDYitNqol6d4l1YCpbGyIeM4XCAPCTLtzo7Mv08OF/WQl7pCxzfJxWGfQ1XNm/M
	 IuDi4xdvoh29wJzyYxqx/YbwOuclAO5BseOHOu9sTmw84v80z5X6gqtdT1Xi3+kUKiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L5ynpZeb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DGRODQdr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2607A606A330
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2607A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L5ynpZeb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DGRODQdr
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kHqJ3740879
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:56:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UGP6EGDd0r4ogoZUr7q+nstsm5Rn3DJE5sLYj+oUMQA=; b=L5ynpZeb4w4jVcvi
	CVbA1fR0zJu1ZZ/HytBfFhaG/iMTGf6OngNdUIvWcfhOkE5I4nOYQhR4wqVeCrku
	Z19Cpo8YH/w1UE0t0UA94WZnG0+9O1LOv8bUxgbqUoRHuhqUEpC9ZZPj8uLmSaUi
	rBtiGA9h2lIT4kZcHEq1etwDBlDZ9VNzF1FVvCSHES36ZTmEEy86AZxUUbbhFv5s
	QC6F0Ur326ngD5SQHjFqRWucNykIvYDqJx3BFrDtqbWCYplmfMg45UkuXr4ZEUYd
	Slt7CzpzQFFBZYqvCpxpDRUluQ4ENmllnozzB/No3wKWDA/6QjFvQZPGHIjKqDZU
	++S7ww==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jupgn363f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:56:51 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bba327a527so8278270a91.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 23:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798531011; x=1799135811; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UGP6EGDd0r4ogoZUr7q+nstsm5Rn3DJE5sLYj+oUMQA=;
        b=DGRODQdr+CmfoNhzibXDm/nz2muCrDG2tITZHtiGRgROAAPFe8Wgh8O/O1FktNqyAC
         1RTIAshAGLrhlhoV5+8XdI2uW46dvo/N9qIMSEyfgjLAxhF0kxmbkG9U34fz9TcB5sjA
         mp9gfY+Fnh5MNPBwEztDkIib0b/eR9qmiU3xyEJ0U1b2hpvFfCbOtjQdq3nMy0vYEzLz
         14YD0ZLvfFh2OdOhCKR5kyzsgQn7c6rF139LJL8qe3a5qiVbOvbR77xsnm+trInBUS7P
         L8K62fCvIrGCpJEpetyMUD1c8U4uV8Y10XFJEir87GqMOpy61homcqPR6VnLp8VgsI4s
         ovxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798531011; x=1799135811;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UGP6EGDd0r4ogoZUr7q+nstsm5Rn3DJE5sLYj+oUMQA=;
        b=ikDACAvNfdonh2svsU0Ewoqj3f0pLxCceb3UWGkjTbDfiSbukJ+3FctdSoPNWdJtUt
         MGYxZci9cxLY/Bvz7Vn5NhAang2hEVMs8Ra+HCAqgi2kg2V8goECqdaADGq1hqp+C+rQ
         kPAub6fR0/Zq+ugSf8LtbcUXNIotDyEi14+KotDUZeh1zGYgQE2xvSkkXcHPjB/F7Ke5
         +xiHQJNCdM1+e6onfV0wFE/77WAzYSB/gegC+b3umW1JBuW2K7xr6bp+eFj9C5DqKSNw
         yXajnFAxPC9spdfpyJYjINCFkbPFort70GatRW2p3hI53zGYVQRnTUVZKfH65nVIb1v+
         5TlQ==
X-Gm-Message-State: AB4q+uEzjdCxoLiF4eoAoKyuTv8A9EVWmmTtS9wuk4h9G85dcAuZI4b/
	xNtMJ+1K8CDYuR6fcfZIZ8fgNsaX+fpsmrVcKDQgXMkew6OKWEQgAN/dfOmOv9hlWNg7YgCDttt
	R7cK1B5fVUkE2bv//TNliKj1hDpj5BrJL4hiUsgjJrSRn1IhlWQ6RXi2vH1Hwk0lfFtps
X-Gm-Gg: AZFdTZd2bDW9HpjGdM6hAqycDYSsjfIB1szNvf45/Hz47mQ9l0kaRmTl6QV66XoZHSH
	9tFo1ah+MvSyoO9/uRJ3n9j06rcef85YQGplP2TF8kwibVnzjRsT/k4rjwqRpJj0Q2y/CG/d8SD
	EyE7yFV4t7F1DHIWNudYR/BnfuTjQ+UZ8g5KQ5DgMPCSvbgX2NxineNUlBPoOrvJqrCmZqKT1D5
	w+V3HoZPlq+WcWgm8RNBBThSdI8vDymQOuFM8vEfxIL98geOTU3cB2h11nASgehQ2lXJXDfoFOD
	3RNsurn5F2r4yaTjW9x/HPo7QisdFVVMejJ4i/YjNhYjZ8guoLoupbTYmvF1TqirwsaVw9KdPY6
	DYSr0oYDpQoYDcKzTxjoeK47n9YQ2ycwRbw/MD5LJ9eGDd3KQ2JZVurb8wcU5BB5lXjn54PYYkj
	VIHmuLHYETYBu9JSetPIwNaXaO7cY7zdMDfDjGsp4=
X-Received: by 2002:a17:90b:562f:b0:3bc:587a:3adf with SMTP id 98e67ed59e1d1-3bc587a42cdmr7287455a91.65.1798531010687;
        Mon, 28 Dec 2026 23:56:50 -0800 (PST)
X-Received: by 2002:a17:90b:562f:b0:3bc:587a:3adf with SMTP id 98e67ed59e1d1-3bc587a42cdmr7287437a91.65.1798531009987;
        Mon, 28 Dec 2026 23:56:49 -0800 (PST)
Received: from [10.133.33.41] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm27054919a91.1.2026.12.28.23.56.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 23:56:49 -0800 (PST)
Message-ID: <98b8b9c3-95ec-44a5-83e5-b2bf389d3e4d@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 15:56:46 +0800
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
Subject: Re: [PATCH v2] iommu/qcom: program the context banks on every attach
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org
References: <20261228-qcom-iommu-reattach-v2-1-4bd39b1de94d@oss.qualcomm.com>
 <sashiko-outbox-290208@kernel.org>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290208@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzMSBTYWx0ZWRfX0+UJxSGR8kvF
 wYXHtKP+zsMKHHnYylgd4UxdbjQMAWU8R2CPgnvkFr8RyP0l97YmpbBpe+WLdRxKCMnUjrNLN4F
 1aLFv2fmsszw6EoBdAKub8h4ALRoZOa7FeaxiF+lq0i3VzicOxMzWTrMQRHf4QiHViUjp6rSX0a
 tSky5SHlVaIDV8ok4ZX9dU932rvlfb6VP9qx8rjFNObj1KyhEEzCarcu6thSxLJjoe5v7B6SInz
 ZW3dU8LYaT2W/oxdZYizBzjhDiGAqlzVTLZIb95hZ9UP+x0Uy3RcP5VvhTz2XnAriHur4dq27rp
 fVQRDZ7EDgDI1C41YEXdwGyRVWnVvkjh3TWPn6gR4npjLGFRBKT/CY2pfGOii0/9Nc21K9PUUa5
 dkMdbKfHW5nh646Si33xVWsi+/5ehaLC9z1l57boKEGZ9UJGIc6jV4v+4XX40T26/atNA0njR/M
 J+XiVxlm0iZrcxZ3a4g==
X-Proofpoint-GUID: SEFoqx2NT7TTjnCxNM_rXF7iISQ-w2Sr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzMSBTYWx0ZWRfX2orknE5j+FqH
 43i540HQ2qgjAQP8iZqTO6dyENITqEjMawmtnfS49Sukqp4eCVsCEKJ+Vq8Js+JLR3miaMA0JHl
 huXQXvlEGTCbgolDxtI4cc5WBRCoIVw=
X-Proofpoint-ORIG-GUID: SEFoqx2NT7TTjnCxNM_rXF7iISQ-w2Sr
X-Authority-Analysis: v=2.4 cv=W96txhWk c=1 sm=1 tr=0 ts=6b3367c3 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ENebYK_4SnnK9wfjDYUA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 suspectscore=0
 clxscore=1015 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290031



On 12/28/2026 6:12 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] iommu/qcom: domain-wide TLB invalidation inside per-CB loop

Agreed. v3 will be based on Dmitry's series [1], where
qcom_iommu_program_ctx() invalidates and syncs only the context bank
being programmed, after secure init of all banks.

> - [Medium] iommu/qcom: missing write barrier before enabling
>    ARM_SMMU_CB_SCTLR

Patch 4 of [1] makes qcom_iommu_fault() skip a NULL domain, so v3
drops this change. A handler already running during the switch can
still see the previous domain; that predates this patch.

> - [Medium] iommu/qcom: DMA bypass window widened by TLB sync in
>    qcom_iommu_init_domain()

Patch 13 of [1] halts the micro-MMU while context banks are
programmed on the instances that need it. On the others the bank is
still disabled while it is reprogrammed, as on a first attach.

> --
> 
> commit b528fcadb1051c3411603d6b183fee4b8c6dca2a
> Author: Yijie Yang <yijie.yang@oss.qualcomm.com>
> 
> iommu/qcom: program the context banks on every attach
> 
> This commit changes qcom_iommu_init_domain() to reprogram the context
> banks, invalidate the TLB, and update ctx->domain on every attach to an
> already initialized domain, while keeping page table allocation on the
> first attach only.
> 
>> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
>> index 7ecbf659c6260..e194bca6c6576 100644
>> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
>> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> 
> [ ... ]
> 
>> @@ -251,6 +259,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
>>   	domain->geometry.aperture_end = (1ULL << pgtbl_cfg.ias) - 1;
>>   	domain->geometry.force_aperture = true;
>>   
>> +program_ctx:
>>   	for (i = 0; i < fwspec->num_ids; i++) {
>>   		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
> 
> [ ... ]
> 
>> @@ -303,20 +312,27 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
>>   		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
>>   			reg |= ARM_SMMU_SCTLR_E;
>>   
>> -		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
>> +		/* The previous domain used the same ASIDs */
>> +		qcom_iommu_tlb_inv_context(qcom_domain);
> 
> [Severity: High]
> Can calling qcom_iommu_tlb_inv_context() inside the per-context-bank loop
> access later context banks before their secure configuration is restored?
> 
> qcom_iommu_tlb_inv_context() loops over all fwspec->num_ids banks and
> polls ARM_SMMU_CB_TLBSTATUS for up to 5 seconds each.  On a multi-bank
> device such as the msm8916 GPU, iteration 0 accesses the second bank
> before qcom_scm_restore_sec_cfg() runs, risking an abort or timeout.
> 
> This also bypasses the ctx->secured_ctx check on mixed devices, flushes
> later banks while the previous domain is still enabled on them, and scales
> as O(N^2) in invalidations and sync polls.  Invalidating and syncing only
> the current ctx inside the loop would avoid these issues.
> 
> [Severity: Medium]
> Does running qcom_iommu_tlb_inv_context() before re-enabling
> ARM_SMMU_CB_SCTLR widen a DMA bypass window during domain replacement?
> 
> Earlier in the loop, clearing ARM_SMMU_CB_SCTLR drops ARM_SMMU_SCTLR_M and
> puts the bank into 1:1 bypass mode.  Running the loop on re-attach while
> waiting on qcom_iommu_tlb_sync() widens this window during live switches
> like iommu_replace_group_handle(), letting DMA access arbitrary memory.
> 
>>   
>> +		/* A fault can be raised as soon as translation is on */
>>   		ctx->domain = domain;
>> +
>> +		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
> 
> [Severity: Medium]
> Can qcom_iommu_fault() still observe a NULL or stale ctx->domain despite
> reordering these lines?
> 
> iommu_writel() wraps writel_relaxed(), which has neither a compiler
> barrier nor a hardware write barrier on ARM/ARM64.  The MMIO write
> enabling ARM_SMMU_CB_SCTLR can become visible to the hardware before the
> store to ctx->domain is visible to another CPU handling a fault:
> 
> CPU0                              CPU1
> qcom_iommu_init_domain()
>    /* reordered ahead of store */
>    writel_relaxed(reg, CB_SCTLR)
>                                    qcom_iommu_fault()
>                                      readl_relaxed(CB_FSR)
>                                      report_iommu_fault(ctx->domain, ...)
>                                        domain->cookie_type <-- NULL deref
>    ctx->domain = domain;
> 
> qcom_iommu_fault() reads ARM_SMMU_CB_FSR via readl_relaxed() and passes
> ctx->domain without READ_ONCE() or a NULL check, so an immediate fault can
> hit a NULL pointer dereference or use-after-free.  Using WRITE_ONCE() with
> wmb() (or writel()) here and readl() with READ_ONCE() there orders this.
> 

-- 
Best Regards,
Yijie

