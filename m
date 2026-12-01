Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117675;
	b=b3gP7GodQW7jDFGUZmiE9ZeEbU7wIltBxNocToe8JEoTZv6K3qhvBqYLAdXufkgdQJm5
	 chPObf/9nEsd5IsM2n/YtjXZOxht0NP9BODUWGfEOBZ9v8eIbJkOi6fWPj4rpto+pB4rk
	 RkcHWPQmXBxokRcwA9RiGpRfPmdSTliR3gGxgvrOeBjOOcXmAUDmCrlg1MKnuZyuzyBfM
	 JdibKv+lz3ZFq9od5dxfZptU1j8KGMlozAhUBeB1gr9REQhEw4LiDp0E7kx7lymHo4f71
	 +s7HSC7uUzhi7BX/N+S+pIaGLs8D8AD6KxESuYBuwtEzNlbrCcWFkBDshAqG9We3ZKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117675;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Sn0Pz8+Wxic8UvLElJ5g7oLLroP87CmRcsw2ltguTdc=;
	b=wSsABIJH+166aiAo54rfLSC08isu2ofMNJ11vZdEu5lOVKlkiE9OX5OLVZ0/Ry/m7fNO
	 aJmAh27QcjL0/rtYAzTKLHNmqDjr5A4zcsHa9hG8Jgd9QcKx29K6KTNBYF4eOTF2I6eIe
	 CxMFUOkTqkQC/mca0hNJLS4+315d7d1dZfD9LbuFMcODMA/y5yTk6xG0QN55XM6bS5bNH
	 OdRKlcA05+eRrb+CRInP//vKDHIgMTJcpK+JuVv8Kk8CSXbfp98k02+Egpx718guAQY3g
	 W0nv6bMV1qYQdS61XFGRhbVvYlittBR0Xdfrf/xEJa//nrU/vgQVaPZGu4DygpjxFkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O0Jj48vt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H2UOECkM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6546F606A333
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 09:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6546F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O0Jj48vt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H2UOECkM
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16moKI469265
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 09:34:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Sn0Pz8+Wxic8UvLElJ5g7oLLroP87CmRcsw2ltguTdc=; b=O0Jj48vt/kk/oRzm
	8vNGOvE3U79amAQt0THVVc7LGMAySc40YlOWOcVyzi3dFXQf2eQoZQOLtvHtlyKy
	RiJPA2MaLpryO0GGcLyPolqBapiMOTEZGixW4x3EwY5+d+PWM3SNWtNcHNNYgqCX
	lZxSKwbYfpqSB3KOtRMFizQDo6Zmsc70Hvr01rcIdtGTEopT2FcXuPUSNrsxq/ap
	rFStwfyQ4iUe855c7R5WgC9hSqEEqMMWSwy9D7iy46HXMyRYPaioT5xDmbbVXh8z
	woa5lzkce+tDaj2hQFH0IODzXcjzeKwkeQUe/eLHELFm4T15rVKDj1VYTT8RUa/q
	DJEtAA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa20pke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:34:34 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0381f07a0so118653735ad.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 01:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117673; x=1796722473; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sn0Pz8+Wxic8UvLElJ5g7oLLroP87CmRcsw2ltguTdc=;
        b=H2UOECkMwOgq0ScCl5YOa8C+oTxM8xvkXNGlIS1kL1tIhWaFUwG9WrQ1tXrlR7VgtN
         0vsI/y3mPA9ku4YUp+kIysBNiZvf5qUkogOGjm5QODPHsU54QCancDIpL9wtqf6HISAF
         3cIC+D6Ck3aiDYsJnoecBBLJHJGWmZLyJeHlO7TQ2lmt1koen02LahlbEjoHiguwkI6T
         i3Np6lpJKdvmWOnCTsCrMHlEjn+Ophywst0oWZwYZABPAm2z7fc0c2zbSR6iHQzXPomC
         1kFZ4QFJ5RdoN0OWVJns7WmAO/zEgEQOadgYFUtA9QZtV26Z1pMcL3cPtbEh13gk3Crx
         MGZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117673; x=1796722473;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sn0Pz8+Wxic8UvLElJ5g7oLLroP87CmRcsw2ltguTdc=;
        b=NMlJ7n76rGRgDE2C2gjpHV2HH0+T3UP6K0AXl6w53WFar3flrwRwaa9KN5P4oZHfyL
         tipm9OV9QlS8cU83A7owtKCaHmJXn+w+oqgSWtL4sosULdsstd/WJK0VuQSb98bs+VMZ
         zmr21HsDOB8NoxnpkpQFvHzrcDnAauijIx0b7kpN8/WtHcdK4mwJh8FaSaUdVqcKdAjp
         39Qe+0mPJ+19nxT3IPZFRqpXD+5flYMf5G4KP69EDTZn2D49u74G2/bH2rOLNZAeYdys
         VS/KAb6unzdVaP3KoPGukJg6X3ciPRQTzCryVaq5cU/v9lm6HT9jce/JL7ZZOSmYsdeR
         2E7A==
X-Forwarded-Encrypted: i=1; AL+hErFNiIsXZTeQhMZV/8Nlbz2RFsy3es0aRfr6ZYwhvjOCjXFWZfux9hf20b9K70U63Foq5FSu+VhPqF0BOK9h@vger.kernel.org
X-Gm-Message-State: APuU4Z9aj4+LO8bHkglxIeMFMRIksh7JUDRpFEyAlpyCS23NhTn3OVMV
	Z+gLTjj175WzEGc3/yAW/GP+hqtiL3Evsrdmfbk4BbElprlXCebV3xzm5+FVPnbiFskNMLjIKdP
	7QjJTzS2IJF/W2Zz34stvn9VskFLHa+enyo+kx/y9JwLWoTtRFcLJHxzbu+8EAvvDeRhC
X-Gm-Gg: AZFdTZcIPVFB7L11m3Wih8uYJEppNrxAUEBYlxIIAJS5SaUqXNH36zvEVq5wK3+az6c
	FKgOS2Uq/Kc2jHj4joc5xUpADHI+d6rYhQ4hFFACEvVzUL3Yv4xrC1HMIwOy6i7AjHiUc4HUOpK
	ZJqkozftNKmnxzJegm9dszXzDJunM0u39Jmyue4MKKmchaJTuTUCbRj4I8AV8IiFb2LlG5qIOUC
	NkAegsgC+XXdDBaVtQzm0NQfk7NQEYnaaXkobSeCiCeFWRHE2uF9OdtvMh0BWa4NMwzViLpeuq2
	ox6Nhs8xd2hko88d8J9yQuVyz12jpd2VoTWt5vpslIMEHy0pEh25Yw5DL/VCSe5N0Miu3dZGH+N
	BgZ3YFoGQG6jWcZGbJI0p00FjiA6EkizVEZP0gHS51Cwb6nt6+hK55T2UWKKEOJ/mHpl+vrG5/B
	qbMy1H
X-Received: by 2002:a17:902:ce8f:b0:2f0:ea79:1280 with SMTP id d9443c01a7336-2f0ea791333mr136149455ad.41.1796117673146;
        Tue, 01 Dec 2026 01:34:33 -0800 (PST)
X-Received: by 2002:a17:902:ce8f:b0:2f0:ea79:1280 with SMTP id d9443c01a7336-2f0ea791333mr136149275ad.41.1796117672666;
        Tue, 01 Dec 2026 01:34:32 -0800 (PST)
Received: from [10.218.39.50] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe7f9d1asm81205545ad.54.2026.12.01.01.34.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:34:32 -0800 (PST)
Message-ID: <501b7274-601f-454d-829d-82b1d0dc8ae2@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:04:12 +0530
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
From: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Subject: Re: [PATCH v5] iommu/io-pgtable-arm: Add support for contiguous hint
 bit
To: Jason Gunthorpe <jgg@ziepe.ca>, Robin Murphy <robin.murphy@arm.com>
Cc: Daniel Mentz <danielmentz@google.com>, Will Deacon <will@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-kernel@vger.kernel.org,
        Prakash Gupta <prakash.gupta@oss.qualcomm.com>
References: <20260921-iommu_contig_hint-v5-1-e7fbd1c3774d@oss.qualcomm.com>
 <20260924001502.GO1540250@ziepe.ca>
 <CAE2F3rCVh0CmW6+a__PcCrBgsMJVompKJX_qYBdQ=exj3bYtCg@mail.gmail.com>
 <20260924225340.GC16465@ziepe.ca>
 <7ab6eab6-ec6e-47dc-b387-eb380e2e365c@oss.qualcomm.com>
 <52ba8a64-2d3d-4c3f-ae8f-54ab4f0f164d@arm.com>
 <20261009163232.GB14213@ziepe.ca>
Content-Language: en-US
In-Reply-To: <20261009163232.GB14213@ziepe.ca>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0e94aa cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=sG_tVPOB0uitxx3Vbc4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: 42GOmey5IUsDR7WbFX9UWnhkagzNtBwW
X-Proofpoint-ORIG-GUID: 42GOmey5IUsDR7WbFX9UWnhkagzNtBwW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfX9bymZirGppWr
 aqakz/luehEzWYgCdnBpMwy3+QdHkN6tr/pvMnKRMonMcy/1OpKKcqKJ9/012ugo+dTxAj8F7Kt
 2xrx8GnQ0fNdW2VoY3kJeq/posuhEu0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfX/31W6Vadm7dS
 EyAIPspR6I035ctPpAa6gK3dacjVgLGo2ByjdJBKQip7511o0ynWvaAbvMOuD3kEukMoimsQuP9
 eh3kL5BgM3oQiejZIBA41mmKrzaA4quKZkA1Ec/WRbhuQr7XXYG2HR22MOArlTXbfwb54620wYd
 mKMfSHorXgYmGzZETjbGD7NSzDlKojuRKz9hBtAHPG6aFu9DMATFw8inH3mByoZ3iSPUCzoD3yN
 Xf/5TzWFgH+yZaZ7i3tTSwtzXR1BSBC3D7R2tX355JL3RdQJhzEIZmtRlNLftV//ujsb3uExXcg
 LNRz1P7r41ZEVmvrbMpWX8kRG+amT495EGPBL8vodWuN4mzqdH2ffv/H/Yw8myLkn0qUUKq0yOM
 S+cfdCFVgn/bVyJ8xhLbIFaO2lK+Tth67KlTLVhuKsBvLIvpEspVudHA8KFOeLMbjR+uJeshZCX
 Ngwtnk+ihnvzkLykdJQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010037



On 10/9/2026 10:02 PM, Jason Gunthorpe wrote:
> On Fri, Oct 09, 2026 at 04:37:08PM +0100, Robin Murphy wrote:
> 
>> range size being unmapped, so even if the total gathered size exceeds a
>> single command, we still wouldn't split it _within_ any single one of those
>> ranges, only at a boundary between two unrelated ones.
> 
> The question revolves on when the iopgtable path flushes gathers.
> 
> If the gather only holds a single page size and always starts aligned
> to that size then the RIL splitting algorithm won't cause an issue.
> 
> It isn't a question of allowing CONTs to be split, it is about when
> consecutive unmaps can merge into a single gather. iommupt is very
> general here so it can create gathers with mixed up page sizes and
> trigger the problem.
> 
> For iopgtable we have several layers of logic splitting and flushing
> things. I keep forgetting about this bit in iommu_iotlb_gather_add_page():
> 
> 	/*
> 	 * If the new page is disjoint from the current range or is mapped at
> 	 * a different granularity, then sync the TLB so that the gather
> 	 * structure can be rewritten.
> 	 */
> 	if ((gather->pgsize && gather->pgsize != size) ||
> 
> I didn't try to do a full analysis that it really is enough for this
> series, but if size here is the PTE size including the CONT effect
> then it seems like it could be OK. The gather has to be aligned and
> has to have a single CONT size within it.
> 
> My original reply was mostly to be taken as 'RIL alone isn't enough',
> meaning write an explanation someplace why it is safe under the
> current system. The commit messages for the SVA and my later fixup for
> iommupt explain the general concept and problem..
> 
> Regards,
> Jason

Thanks, I rechecked the current ARM LPAE path. Partial unmaps of a tagged CONT
group are rejected before PTE changes; a complete unmap submits adjacent tlb_add_page()
callbacks at the underlying PTE granule (16 × 4 KiB for a 64 KiB group). Thus
iommu_iotlb_gather_add_page() cannot sync partway through the group: any granularity-change
or disjoint-range sync occurs before adding its first callback.

So, I see this errata is already handled in case of io-pgtable as Robin mentioned.


Thanks,
Vijay

