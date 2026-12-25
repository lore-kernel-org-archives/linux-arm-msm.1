Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798193016;
	b=pDAvA0xRmpUjCpjbJwpYRFVOKWp2zJXQJ21cY8+Yx7SetTjNLA9RSVJ9HzbiaeNwAsfN
	 nDrVe62BwPISq5Dmdg2Z9oC9/u4tdAqZHFwvQ6KoSIKJxMOj0AX9P4WZvGZS2NQPWPXoJ
	 ebUZVq7brihkMD3UmoJOee3NTvJ7IavPHJ/xM8nTO7kTmj7FP20h6uaCYPHMmX/sVrsFV
	 bxdTOaAX8JHGS6pFZpIyCoFqSbcEH2VFyl/GfBVDQ2Y92TnLyB+eAG5fx1B0EnMh8/7Sa
	 q0TBZAVUEupu2oc6qsEZLm2Acz2o7fM4cHfrzPAYD4uAkUyaI5+foRzMGYetqAFWbLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193016;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aW8vyobOJ1vw3qHe25z27tbzPZ3dDIywEJlysM4Z7sk=;
	b=Jlhw9IDxV+KTZIG2fYKxZ6biDb5Ctkddttp7M8lr7TcnDEimWB+PV0XiOV3GThBrnoFj
	 pwpKVjDW560fpb/4aijuccsJZFdBGS39yVmpiH0pWk+3hEJG+Y1/9YYdcDXqJVIFo/0U9
	 5ZADIaSnMsdXK97MwkBeXw0Zu8Y43V/RYk9BYYaRGIoNwyZUdEGuux0v5xcoU10jwoDsR
	 lCylcBJ0KiCW9lirzVefhn4WXvzlZr9nN4WD6XlRtIdMwBNRp9en0RUY9p5HnH+Gt+cUO
	 b7b3OLS1+/VSY55V1pMAR5oUJN0MjkIBHJBMNhNs/qnQ1N6joCVwLsn4Rx18Wc/rIbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wx1sfrcK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fp9QeEZW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BF4606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 10:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0BF4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wx1sfrcK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fp9QeEZW
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP86frx3715261
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 10:03:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aW8vyobOJ1vw3qHe25z27tbzPZ3dDIywEJlysM4Z7sk=; b=Wx1sfrcKxi7ej29Y
	t1tY4K7mkEbTJI0Fm39RyxbAmKs/PDkDDQV9UwzFvbtIusB2/RGSYn7xVQlcQjPK
	hMclHrmLyBgseYO9m4aCV1Mik7UCukiauidOmk8KhL4S5wdvTlsxr1xUAfRjYA+Q
	sL0pbwTPcykzk2KtHSWNgaEKGv2PlpKVfwak48ebz32XN4fRgZeNv37oBjZ7on4a
	++FEgFv4Z3AT8GYypWMcZ16SRkHbjVEjuDTk4JIISI0Q9se/vbvpz9usaNdp87YN
	4bpqxag5Ro5tiMU6IcSp7V98lx3aWrpiNAdepuf1OHH+KjeVu+4VqunN5FFlJGys
	lxJVRQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26waw9c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 10:03:34 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so2306766a12.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 02:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798193013; x=1798797813; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aW8vyobOJ1vw3qHe25z27tbzPZ3dDIywEJlysM4Z7sk=;
        b=Fp9QeEZWarHJkktYTLD8APq3YzLaf7YJ2G1r9nJrtUQahTbeuyofwkTt1p2s2UeMMv
         kAcODIvvuAfGhzBu19zu9PdyVfGbPjRukRz9AYz9wQxdJGywlTk3z8D3s08TbFM04rMe
         96v5vaG3pQalyeATy+nRseUFW1Qk7AHQM6JCZ57u16qWHX2UKYUYltgmFArjRXN+vGg3
         ITIdqunVg7pQuB84YsOm/yuxgDj42YUgW8rQYylqcNx1gAVVl1lYE/sRxOapp2mEPp7G
         K6Gmaj44Yju17K3/tKNDZV6zIbEZCyslkB+GaNP//2bqJLkaFqqkDwi/+aYS27asJ+6m
         4EyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798193013; x=1798797813;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aW8vyobOJ1vw3qHe25z27tbzPZ3dDIywEJlysM4Z7sk=;
        b=POVlRpyuB8OBuCnPdYyfwM73JSpZLUt1KHzjYVASRs28+KrvU7t4JXe6JdQhqmh8Yf
         vBkc/7m6XRbx0+uT3fsGTTX+HNmEyule9qNZBCOrJsasGQIpmD4nlH+s3hxImZl3pWge
         xxIAJ1MaONn7cQmEbRJ5mWm5Y3ApyFtH6MEZiynmNT5i+TLImKcu2rz93SJSWEY203DC
         t3DdJLeEzUMmHy0CbmF6oaWNVMg6jKPhe3dQ3stigLFB8PB782vEJBvN45ly/RURLTHA
         mJcvTVP3Iyr0rIB6w+ygjBfRxmSJuxZt3eI3LhuVB+WCPiaVn9MeIK0b6Yp/cIkO4cwM
         DrQA==
X-Gm-Message-State: AB4q+uEglh9bpx0sJLa7EKhM+o0A4+/DEEvBe+su+EEFipvVD6Uzf2/g
	2PMcmLHceAzxvM5vc35484CnD1oo03lB9aW+cXBuEsr0SQi1jT0o6b7L9lU2ncGY5unKclDmZlB
	h+oFaCziwQ8W+jfR99ucC4Nbv8kHCdrwZpZ1NvmV0FDvol7rHNRb92psTlrUoFlOt07zfUB+lLy
	y/
X-Gm-Gg: AZFdTZfhKgZP/Alisrqly0eAlefsSUBnJGgh6n6UnkRuV6UHjxWUWmhYGnztycZ0FbL
	jkn415rtrJ+e9HgU0iu3EI62O1SsQs52/RQ0KF9sxEXxETkoZmVauoTUGno1VZgg7c6SWUGzQKu
	rraS9jsjfxzMe8Is5gal/7gucOzDSRr0Sh5tielmStgMfkBUTV+0WZaDiVdF5VlaiU2JlI6EmeA
	UUxxRO2pbOlAXmAQwNivCqfiiskvpuNdV+MEMUsD/tnsUHklQ0LjsA0vVEyjVJIGiW6T4Qw1LoM
	vEKgoJnL80j6RqYm60F1WQ+pOR0S1TpfZponkYkDX4YgU09lPNpfoyZWQO9S4c5siCKyp9pk9ct
	bGWfwyk+cRcFu0mX05cp7t9EECo29auBktaUg9OQnYjSVUlC9twVbM/afq8cuwtY7730EcRqn68
	MUtQUe7R1ArMFAZMSdGVewyAc30r+mp0pPpbydFSQ6F+dWIR5oGuyg
X-Received: by 2002:a17:90b:3c91:b0:3bb:66f0:4aae with SMTP id 98e67ed59e1d1-3bbbb7e0d40mr9006992a91.66.1798193013329;
        Fri, 25 Dec 2026 02:03:33 -0800 (PST)
X-Received: by 2002:a17:90b:3c91:b0:3bb:66f0:4aae with SMTP id 98e67ed59e1d1-3bbbb7e0d40mr9006969a91.66.1798193012705;
        Fri, 25 Dec 2026 02:03:32 -0800 (PST)
Received: from [10.133.33.251] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc3cbbeca6sm1455252a91.0.2026.12.25.02.03.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 02:03:32 -0800 (PST)
Message-ID: <50520411-53ba-486d-adb5-92e092a4ee21@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 18:03:29 +0800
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
Subject: Re: [PATCH] iommu/qcom: program the context banks on every attach
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org
References: <20261224-qcom-iommu-reattach-v1-1-1b0459c6c65d@oss.qualcomm.com>
 <sashiko-outbox-287178@kernel.org>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-287178@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 3CYckW9penuHE1ey6JZHDiAnfdMIkY8o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzOSBTYWx0ZWRfX99FVXZrprFHp
 mRuCzf6O5OFsUdNS0CYGVXlLlg8HTDAGTr5motdouKCYiWX1aM+6YkBXZnfVQ/DGAj2/HFXCFp9
 J7H5bZIeZpJm2T1BoP2+FrKyWo9pqiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzOSBTYWx0ZWRfX7vc9u00kQFIs
 2upLtxKk6fKVxK7BtPzcP0sEKhsVP/5cKe74FX+VJ9Z8BqtYLesZVGTr6155lq0OOEx/bApcu4H
 zk1DIiaOUP/H0EM7qhLUoKCJqxla/LBYnw1QB9Fs4P8KPLq0mVPvFuVcmXG4pAwKqUfyV5JXQ1S
 pKr171Ee5Zq8cgosHsNdE+rdUu/7RClKeEnXy6Tbb+m8xuhfWYkCteFpEPlDMllgK3ear+Wvw4G
 68g0lth+RVDx1IiIKng3+9mGtCRocKGJxUjD/KfyWLjR6YWVnZ/Cihvma22Eu+U+l8gcrnaP5tF
 AyZ7Oivpspe9IhDeB5OFLxgtPv0yckOv/KTrMnJDiM4lXpG0eW3Blhx5P2bCMDLDOldJfjT9PgN
 7i52ZI/zCVaOEQUyY4XxUZev5Q5hMKRZGPJaxdXsrJ9IXpOl1NbgH8jY8CUJeZmgW17LvJYa7vb
 QCuh8bNJeBRb86zmp8A==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2e3f76 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=t7NBPV_DDdZHVMO5WvEA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: 3CYckW9penuHE1ey6JZHDiAnfdMIkY8o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250039



On 12/24/2026 6:12 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] iommu/qcom: re-attach error frees live pgtbl_ops via
>    out_clear_iommu
> - [Medium] iommu/qcom: re-attach races with concurrent map/unmap and TLB
>    ops
> --
> 
> commit 4e67ed87582172d33f4a2caf05bd80e94295ef1a
> Author: Yijie Yang <yijie.yang@oss.qualcomm.com>
> 
> iommu/qcom: program the context banks on every attach
> 
> This commit updates qcom_iommu_init_domain() so that re-attaching a device
> to an already initialized domain jumps to program_ctx to reprogram the
> context banks instead of returning early.
> 
>> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
>> index 7ecbf659c6260..8e93e98241503 100644
>> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
>> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
>> @@ -227,8 +227,19 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
>>   	u32 reg;
>>   
>>   	mutex_lock(&qcom_domain->init_mutex);
>> -	if (qcom_domain->iommu)
>> -		goto out_unlock;
>> +	if (qcom_domain->iommu) {
>> +		if (qcom_domain->iommu != qcom_iommu ||
>> +		    qcom_domain->fwspec != fwspec)
>> +			goto out_unlock;
>> +
>> +		/*
>> +		 * The context banks may have been switched to another domain
>> +		 * since this one was set up: program them again.
>> +		 */
>> +		pgtbl_ops = qcom_domain->pgtbl_ops;
>> +		pgtbl_cfg = io_pgtable_ops_to_pgtable(pgtbl_ops)->cfg;
>> +		goto program_ctx;
>> +	}
>>   
>>   	pgtbl_cfg = (struct io_pgtable_cfg) {
>>   		.pgsize_bitmap	= domain->pgsize_bitmap,
> 
> [Severity: Medium]
> Can an error in the program_ctx loop free the domain's live page tables on
> re-attach?
> 
> If a qcom-iommu-ctx device is rebound via sysfs, its new ctx has secure_init
> set to false.  If qcom_scm_restore_sec_cfg() then fails on re-attach,
> out_clear_iommu frees the live pgtbl_ops and clears qcom_domain->iommu while
> leaving qcom_domain->pgtbl_ops dangling:
> 
> drivers/iommu/arm/arm-smmu/qcom_iommu.c:qcom_iommu_init_domain() {
>      ...
> out_clear_iommu:
> 	free_io_pgtable_ops(pgtbl_ops);
> 	qcom_domain->iommu = NULL;
>      ...
> }

Yes, thanks. I will free the page tables and clear qcom_domain->iommu
only when this call allocated them. A failed re-attach then just returns
the error and leaves the domain and its mappings intact.

> 
> Subsequent qcom_iommu_unmap() calls then pass the !ops guard and hit a NULL
> pointer dereference on qcom_domain->iommu->dev, while qcom_iommu_map() hits
> a use-after-free on pgtbl_ops.  Factoring context bank programming into a
> separate helper avoids freeing live page tables on re-attach errors.
> 
>> @@ -251,6 +262,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
>>   	domain->geometry.aperture_end = (1ULL << pgtbl_cfg.ias) - 1;
>>   	domain->geometry.force_aperture = true;
>>   
>> +program_ctx:
>>   	for (i = 0; i < fwspec->num_ids; i++) {
>>   		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
>>   
> 
> [Severity: Medium]
> What serializes reprogramming the context banks here against concurrent
> unmap or TLB maintenance on the same domain?
> 
> Because qcom_domain->pgtbl_ops is already published on re-attach, an
> asynchronous unmap or TLB flush can access the same ctx registers without
> holding init_mutex:

Yes, they can overlap. unmap() and the TLB callbacks only write the
invalidate and sync registers, not SCTLR, TTBR or MAIR. unmap() clears
the PTE before it invalidates, and on re-attach I will invalidate the
ASIDs before translation is turned back on.

I did not add a lock: iotlb_sync() and flush_iotlb_all() take none
today, and pgtbl_lock is per domain while domains share the context
banks.

> 
> CPU0                              CPU1
> qcom_iommu_init_domain()
>    mutex_lock(&init_mutex)
>    iommu_writel(ctx, SCTLR, 0)     qcom_iommu_unmap()
>    iommu_writeq(ctx, TTBR0, ...)     spin_lock_irqsave(&pgtbl_lock)
>                                      ops->unmap_pages(...)
>                                        qcom_iommu_tlb_inv_range_nosync()
>                                          iommu_writel(ctx, reg, addr)
>                                          <-- concurrent ctx MMIO
>    iommu_writel(ctx, SCTLR, reg)
> 
> In addition, falling through to qcom_domain->pgtbl_ops = pgtbl_ops performs
> a redundant plain store concurrent with unlocked plain loads of
> qcom_domain->pgtbl_ops in qcom_iommu_map() and qcom_iommu_unmap(), creating
> a data race.
> 

I will write pgtbl_ops only on the first attach, which removes the
redundant store.

-- 
Best Regards,
Yijie

