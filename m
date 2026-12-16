Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458076;
	b=lDINIq0YmkdT1D5u8S3PMenpQJPYz0BLS0OQn1/GL+6qfPSMhPEktiG79TiGyhbvE0yO
	 rjV8vYsf5VLzkwyJME89IvD8pQHZInCXLH0xVveEFV6ho8nogf5MGZpq3hClyfdKJJupX
	 W2mlSm+BcxrRht1H5GJppCo55TrCTj07lciSj/EdIwOOnYRBNPOkZrNBp13GrdpyMrYKF
	 CQZ80mMgRjAtgsLpyRlJlEyNR6Lmb957T+0lnyjf0B8ncQP5H7FCcQjbYg7D4SibFQsA/
	 ux0QX/KjyZlB3DczS3dFuCEkjsvyblBKe+2ViW3eTxrg75KsIAXSZv5+ESL2uChO4lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458076;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UOy/1/V6cH8VfzCAm7UEqCQEM9pz68Unu+b8BlOGP2U=;
	b=GbIjItaT+nch0ggcmZ5iIoGnKzd74KFxCvV5W/vwh8QBRI+V/DeiBkleWc5AY4OqImhM
	 puVYDGOMn7mXCvBa2JkdYBR7yBsczIvWvcOxjynb7N3wvxvo8L2126V3SJxPj6+VeYaFg
	 Nt94SqUeFAqkshNkogPFZPW8smvaYGe5eujlWBlBNsutOefh/2pD0H3Yqpw5Hd61Mcr3i
	 ppUb7YNF7awBuv/6ACmAfyY6wPnckUsIxHGz4E2aJZD38pb9lPspQBmpbd70vSwaL1hxi
	 I5o3mXIzqYE2CJXF/F0PhGaf+AyKZiEUi+3ccuYYwTPJJj4xLHVUdzeC5nOawlOu5XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=POosl+cu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bjfwqgC5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8254606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 21:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8254606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=POosl+cu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bjfwqgC5
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6VLG3467089
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 21:54:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UOy/1/V6cH8VfzCAm7UEqCQEM9pz68Unu+b8BlOGP2U=; b=POosl+curLsuSwGn
	FDAXc3gJ8dP0udq51gOGNtWa4qT4UkJq/4WjMS3cL1TcbU7592PMSXCNGLmv30+2
	8rPGNsIMfVdQZD4ubHXNeirhU/T7lD3Ro9JQdPkexcHWzJGDbtncdlDX6SJ/krPv
	EA37pvYwTggzSdLUIvaHdYc5gzC954VjwJSd7FqH3rqoYkO7geBSydSc3fAkpUAP
	jq4CxwUlRMiM2eIUlQZtczJz0cGHkTszdLx0V2Fg2DqNBFPJUbeBtq9sZCg0hpqq
	iDnApJFoIhfQGIbjRSMdtJX2yDRLf4xRJzOLl0ZQPOlXN2vj4RyrfXcsArLI8JIv
	nsG4cg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cswq6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 21:54:34 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536778a8137so2329251cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458074; x=1798062874; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UOy/1/V6cH8VfzCAm7UEqCQEM9pz68Unu+b8BlOGP2U=;
        b=bjfwqgC5k6P7B2+2+QddP+rb6z+PutAbmU9NwHHwhEfVY26GHkqRzFhOFP8CZxOwxJ
         Q8P6YkFgc+Tni55k0drPxNNVuNJwNcX+jA+Jz6BNoMLCk/2BFFhKR8vjraa9D6YK7due
         TPz68ZqaT7aw/P7kIdQ72UAtST23QSatG2d3SmmUSkcbHR1vMGbnNyPjmkG7y3Ne7Cyf
         BQ4vVCKsmrNQulwFUPwKQ0l5H54FvsVyki02csBOUrDST1Pi18t3vTE+T20lkyKkqqUY
         L6QuPRBgyhZ76JhpCWvUtsLM52faNCCuUZHONvghkYa0VU7mbE/R5monKgj1QeCU/ksy
         dreg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458074; x=1798062874;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UOy/1/V6cH8VfzCAm7UEqCQEM9pz68Unu+b8BlOGP2U=;
        b=2OmLtBesXecYguilk9Qqfnodd47HnACTpSuHn7PrkQUh0WKqEcTl0gaVoPNDLoVVkv
         RVHFuYKpt3bDuRzdM7V4LL0S9WAdFYOC4BFC8ZuQ3pe+deDD6RlPMCYpguHKCiIWGwDV
         WHLlpZVLE4kdDIJk0pgEfzuFjikJnCNxg8Xdrxea8pqkFMCH+c697Y0M4knxSTvHUQg/
         w5Rkyy0cvMs+K2yqCmUapZwW0tfW+T/dkQ5kzlXsVKjBFRfNWTMuoSCOR4ZBTBF/w/Jm
         6BwjENaVV/jlnJKlMCge6YKdb5AIJBd/zVYn9TdTi/jI951bWK8JNVFNZ9fXpw4Xhubh
         TKYw==
X-Forwarded-Encrypted: i=1; AL+hErHR3766F6yowQg1P5zKSV+mAi6wTO5LcCVRAGOvPxDbR1phFMdq4yTEu1tsV2eMRJxRyQUI4gb+M2CgJgOu@vger.kernel.org
X-Gm-Message-State: AB4q+uFA1OABspLh21fDMEuRklcbD5hwWV1s0PIP7i7Cn801sE8aPeVe
	kNiWbkSAbaIMQcHXgFd6WtUiRom6dn3rvqfEwiFdaiSfSR9vu1WJJSMEyYQLik1tlg9iaNo5IFZ
	LjxIH1Mu48yHiFDdwK1B93lEqCQSKWGbpAIIJqM34fNlNwGzTFqAnaTPeVcjDTjFM5G5P
X-Gm-Gg: AZFdTZeaTxCYyLsU7uzMui4BNWQmfePn6fTG4BB1UHP/27OoTZJNnRYe3wn9+EHdxlU
	wPeE7ePPlMlNaTOZyMM+NbG4pT8pdSj/IWmSI9H++TdFBBqo48Z+zHcMpm+phtOPEbK+saj0ZO6
	8IxRgW+mxd+RH33w/mYiiqnr6HBuZl+h9+Y6j7cBfRN/O6E3payKf7PKSupwbSD7l0ziKsJ1PRH
	52hWYimbIOJSUPRNN1/BF9EENnE1yAhUuB2hE+sNn5VtTumPT50hNKMWqbyrdE6PhWovDyDHd3d
	CNXmADO+qy+k6MLFUtE344SyBZkgUmPtXspGmI6vQ99bnng++IROCFMa3mBSLuJ0hhH6zDoycYS
	XA17YXOMPDRurLY8DUSqwWf3ybQCxx4u2diCGHvAKXNiamt3U4rpe5D1aADugz0cvEARZhNE91S
	VUjiWFSvjBbAMfm7OlEUmGEovLH8htnc3EFkcn1V07Al2gKYJ9+4SElUwp7r/BVArsUe8koqDR7
	/ZJ19A=
X-Received: by 2002:a05:622a:346:b0:560:2734:70ba with SMTP id d75a77b69052e-5603fe3a1e1mr60240991cf.24.1797458073455;
        Wed, 16 Dec 2026 13:54:33 -0800 (PST)
X-Received: by 2002:a05:622a:346:b0:560:2734:70ba with SMTP id d75a77b69052e-5603fe3a1e1mr60240581cf.24.1797458072912;
        Wed, 16 Dec 2026 13:54:32 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm225150895e9.4.2026.12.16.13.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:54:32 -0800 (PST)
Date: Wed, 16 Dec 2026 22:54:30 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Pierre Fur <piero.fur@gmail.com>
Cc: srini@kernel.org, ekansh.gupta@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [BUG] misc: fastrpc: use-after-free of compute-cb struct device
 in dma_buf attachments and buffers across fastrpc_rpmsg_remove()
Message-ID: <ayMIlmrIwHJdMIxK@tern>
References: <CAEKsbxKYQzZNjzYvpCptTtgz7=+hxA0sQJU5tU06=ivTCLTo+g@mail.gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEKsbxKYQzZNjzYvpCptTtgz7=+hxA0sQJU5tU06=ivTCLTo+g@mail.gmail.com>
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b23089a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cDO-VHO7k4PpLMbyTd0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfXz2Akobx9bxE7
 Mi0r4I9tMclsviszB9Mu306GkQEuzIHLlW6BA/LG4zLJsPo9wM1PBhvw0oVNI4TLYOEJuH7HSxP
 OEeZSlKekXmHgG/idh8u9pQJNXDdCTk=
X-Proofpoint-ORIG-GUID: 4MvyjckPt1lKHLkiZndrOzGuhgMGtUUP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX5XTrxdylYQ3u
 sH5rEvZABflwFqbWddCNFU2O7JFgc9v2CgysWnwu8yzBVRxF96AK1RKVjZATffW410L2nUCuLAe
 3oVC56Xc9fwBLIyzvrQZpfvOMMjBOKpYpoeQCtQO39Nm28B+i4Wqcmq5h5MpleEWrVi4ge6g1Ry
 mVaAOeXuJQbV89xiyUg8HPkz1svITCMWbn+hkgNVQOlqUILS0ab0wBLtXhbDeekhILRe5LHO2II
 WDmxYqepTzjMnZv/Ai3OpkIzfZldJwhjNW3n2rApD5sKAaMzWNrRyreP9StOrC9+uVUz9lBTZMb
 N3a+vpeQfEQu8XkdJy+SZEaH0FslFe4CgUwDmYVZF/JBIn+O0qlut77sWWBCUgajZJ+6lbchYDZ
 XRUx026Vaxf2t6h3alzwEPA+2ydv8a0m+wiNFzvzGRg2oq6Pmx67aOzkCIsclVykM/4RDc1KEmv
 oihM0+8Zkq3d63AREhA==
X-Proofpoint-GUID: 4MvyjckPt1lKHLkiZndrOzGuhgMGtUUP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160087

Hi Pierre,

On Tue, Dec 15, 2026 at 06:28:15PM -0600, Pierre Fur wrote:
> Hi Srinivas, Ekansh, Loïc,
> 1. STILL UNFIXED in mainline (torvalds/linux HEAD d2aa638ce218) and
>    linux-next: fastrpc_rpmsg_remove() destroys all compute-cb platform
>    devices via of_platform_depopulate(&rpdev->dev) (or
>    fastrpc_cb_devices_destroy() -> of_platform_device_destroy() in
>    linux-next) while surviving struct fastrpc_user instances, their
>    dma_buf attachments (fl->maps), coherent allocations (fl->init_mem,
>    fl->mmaps, ctx->buf), pending ctx->put_work workers, and exported
>    dma_bufs (FASTRPC_IOCTL_ALLOC_DMA_BUFF) still hold unreferenced raw
>    pointers to &pdev->dev (sess->dev).

Thanks for the detailed report. Shawn's "misc: fastrpc: Keep compute-cb
devices across channel removal" fixes this: the compute-cb devices are
now kept for as long as the module is loaded, so buffers and
attachments released after a restart still have their device and IOMMU
domain:

  https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qualcomm.com/

It needs c3902eece111 and d344069044e1 from linux-next.

>    Note: This may also relate directly to the active v7.4-rc7 regression
>    tracked against 5cb8f2410bee [...]

It does: that's the other half of it. Even with the compute-cb devices
kept, the channel is removed before the remote processor is powered
off, so the buffers of the invocations in flight were freed and
unmapped while the DSP could still access them. On a Glymur CRD this
made ADSP recovery fail with SMMU faults and a NoC error. I just posted
a series that releases them, and the Audio PD remote heap, only once
the remote processor is down:

  https://lore.kernel.org/all/20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com/

> 2. FIXED in mainline v7.4-rc7 (not yet in linux-7.3.y): [...]
>    leak ctx -> fl -> fl->maps permanently.

Note that 5cb8f2410bee and 28b1f55cba43, which fix that leak, are
tagged for stable; without the two fixes above, they turn the leak into
the use-after-free you describe (and into the failed recoveries I saw),
so a 7.3.y backport needs all of them.

I tested on the ADSP of a Glymur CRD only. If you can, it would be very
helpful to test the CDSP stop/start scenario from your report on your
OmniBook, with Shawn's v2 and my series on top of next-20261215 (which
also has e1fc47d7e665, "iommu/arm-smmu: Work around Qualcomm SMMU-500
TLBIVAL granule issue", which I needed for FastRPC to work at all on
recent trees). A Tested-by on either series would help get them
merged.

Thanks,
- Loïc
