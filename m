Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796552320;
	b=o8aCnkNbPL7gGorL27nNg5yDH0j2wclI9HV2UJUFFK8Bu0+u7pu9t/5TDBgGzRO3RPtk
	 ibFzuLM3kKs1kq351KAQMlY09t3Q0jN3KTFLd60WQi06K5mv2OFxAng3kYgs5gi5M1h9q
	 7Ept93Gy0gr1F4kgRdunUZiR7XXvMF4yy0eywn8Xa0NPsRsQyvVkg8h7upJp9f9WcCRQN
	 sMPC0Hqg9/yfoYIv0ts4sq+6+hzKyzDrmfYcsMBFEyw9Rl+z0rHbF/LwKiIvb5mffOrEa
	 Gm8cgkND1Y1NfdAVEXp0pt4Kj18N4gHy67CDJb0QD0R7l2uukDCcPsqp9TB6UXXNynw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552320;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q2rjH0/FZNh+LnP0n7DLX4yDTJC2HMlOJ1Q/fptrOqM=;
	b=Dcqods1HUU2G1MiOCSLgVXNCAp2ZlCzZcdPYzNcjm9wrCAaXn4hpUW+hk0wuPUWsMC+a
	 f/PjCnAiVVUzYB9+HJ2aqo6IT7x0CV76Lt3rJvg0no0PHqNS+R5BPDbldihX3Rk0dMNaa
	 Wg+9wVuzuGxqiiNaTcxLDJXkgzYKQ2A0nzjJ63/pHDYTrDp65YizAv5a1YTR6fC2KXRHD
	 NyyD17c//t9Qd2cKB3u4wtsomAQ05YRo5qy6vHbKWcjzs5yzOcbMrfeKiE2JRAU3KrROd
	 3A37mkAa9OgtRHKcA6Ssn2YhWidd8S1Movw8N0jMTulnPR12FwJSSUWiozYoKPDiHTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUvSyh07;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DfXRpbtl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D700606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 10:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D700606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUvSyh07;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DfXRpbtl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66bF4O1477381
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 10:18:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=q2rjH0/FZNh+LnP0n7DLX4yD
	TJC2HMlOJ1Q/fptrOqM=; b=QUvSyh070mxVZj3D+clJfkNTqcNSz8NezyYGJfL8
	AfwpOOeQAglYZvNC4E2NFvDskunTvuhCZDJNb4CJoDwnAbS4w14tXLIOD48YgISd
	aZ8EfTYppWvD1SFBv6GSXqO2MkyXgXV3OKwtNaXeNDFoBH08gl4BgQznnlTjpPC5
	AsaMveJEHkE0Wq7kP8a14ancvgcx5UFshP7fJ0tUPYNSiv7sbj4Cqhcel1bKfEmm
	AabcLFxVEu1Q12dQAnVYgszH8NXcFMwoHH6hML9OGRxzu373X+Sm/HnLV9J8gdOf
	PgzhRydM8ewbhO3XxY7iGTl4k/qnb8Rf7UyF7/10v+IB+g==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr3864-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 10:18:38 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a37bdbae0so341866985a.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 02:18:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796552317; x=1797157117; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q2rjH0/FZNh+LnP0n7DLX4yDTJC2HMlOJ1Q/fptrOqM=;
        b=DfXRpbtlSQipzgLHAXoqvTCReFRYlYgwJBfLLxh2SJG7Eblc/PNRnF7Xv4wXSzgQrZ
         QqXELhah/KIEPRpI19TudZ/xVal/vC3DlM5jrEd/q1rf5bNDlDvdnCatJYAxhYBDFSJW
         8sAfJ+rsyeZpvoNJQ3Y8RrBmw/UaCEHR9qDrK3KEcMASSJf/3TEi1iMEDroLuPJ8Z9f2
         rEhbh/FkehRwGL0sd4ziuO8Tx4DcQDhBCEnRWxUhJIsA5qeJn7rlDFZ/xmv/+YmzYl26
         /sP8Xz/RRN9E4g3aoGFoLJ++hykD6BR/6ZI/O2lRhT8kRIdZ85dX0hMhURPC0VcyuLj2
         AdDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796552317; x=1797157117;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q2rjH0/FZNh+LnP0n7DLX4yDTJC2HMlOJ1Q/fptrOqM=;
        b=oBXKnp+P4491j0txWXo0FWqN+HAWe4uoq3chIDWZK1gD52EWh9Wb8BOoGG2acAFTtT
         dJE7246/o2ryp4fJ0rXLogGQiCDmGDL6SOEIvWPlNVicdL3O4EY+1wxVAvvS9ME0CZiU
         9DOQZLFfu3dsBtDu7vJBsqR/rEfbLcrgpr72N/XAOeI1cPl9ykwTaebh3sfDTbWSfs40
         iH226ecaFs4znqE8ncf+vvIkpe7X8abeAQS2gDw5epNxrIcyHirPh5/9K0wvVo8O3OhW
         5YP6eFL4k8vDK0Q/zewcjE/DKnZB2xX9KFwVQq6HkyxwvHhujuvGGeeiroD9dXiAelFs
         qBlA==
X-Forwarded-Encrypted: i=1; AL+hErGMNyaM/stl1emwOLfPFIBdemyoM6beRWYqN25KqU4oW5BJ+z80pInrvSyk67pCsXfB1jiWltsIicFoG+YD@vger.kernel.org
X-Gm-Message-State: APuU4Z8fcXCrpWiR0G/0gbpe27kwsVjEfUj1uo5jym82dTUBqp8KUoqa
	eFB7WMmLjdf4SIS1a7dXJU8YhJsHH79jJm6AtWY6+rKl0gX6eJdtgybNevTq19/FMtCZYhlBmJp
	XlcowIFBVNfbTXlYYWLjGLmmjG/1udzO/kX6LFA6jjY3z5NGdtYkP6ig4LbK+DOBFuKHU
X-Gm-Gg: AZFdTZcF/MCkq10xwaO/esdGTbHF8/oPyUDXexE/S5nSXRXFvrU1fS4bu7y5Kk/C1pz
	noa/rZzC5rgg5+bdRjvYU0pPEFK7q/AzFCz6LoFWhtJNske/LsJhIEWKjokjBf0AmdFgmAWDB5Z
	cNFNzjll86dYbHJbijtSfki2i8d1MpN12cbmVfz3e+wg3AdzKdOsa70WWOaupP9c3eUI7WUiCeR
	+qTrCiO++VqHJo09jD0oSd25l4Vy1nJptwvLdOVvNr0trKV9ObYUMXtxSMvC/lC3aIsqvaWK4hi
	982ShGf3dDFy8Pvmr8rRSQnDVGtIf15DMWOyLtIr1YbhNjKI+6PvqOetWEUVWo4SGPA0A7PfAfL
	KEgJ1Ck5GfXJpqs1Hp+1+uhi5JxbSIoXbY7ZFpKZj3qBjfg33KzSH9J/70xAiZaK1Gr3BdOrDO3
	wr0+hELUG1ZpXr4d0zLGCCVAyfnrAwqoGVDNdP1Z3GXuJpdbV/lWptSMNUPyMu
X-Received: by 2002:a05:620a:404b:b0:949:5c62:e774 with SMTP id af79cd13be357-94a827e2a6fmr1099822585a.24.1796552317605;
        Sun, 06 Dec 2026 02:18:37 -0800 (PST)
X-Received: by 2002:a05:620a:404b:b0:949:5c62:e774 with SMTP id af79cd13be357-94a827e2a6fmr1099820585a.24.1796552317125;
        Sun, 06 Dec 2026 02:18:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b01e08ec4dsm7944401fa.26.2026.12.06.02.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:18:35 -0800 (PST)
Date: Sun, 6 Dec 2026 12:18:34 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
Subject: Re: [PATCH] drm/msm: serialize cross-CRTC SSPP reassignment to fix
 underrun
Message-ID: <olmmymskjsi6cvbkxqdrhap4oyz7cae7mnq6ivsm4dkixtiiqp@4ro4bbzoacxa>
References: <20261201-underrun-fix-v1-1-23af33abd2d7@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-underrun-fix-v1-1-23af33abd2d7@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: UcsQQUqEYUBU-dunLqGZ7HWCGlSsrHE4
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b15367e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=1Rqv2cqeJ1aL2pPvLRcA:9
 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXyX3qdeccnwN1
 eZEP/gSgNiLo67fenit2/J7TWOq2uyBYjg/aWks7x7XosixGkey6z3KvJrJ3/bU92KCLh09s3+D
 3xteYqLNOuujgLqjHUunVdnL5emgnOOPjRMnygFTF6Ioh/yqGai4lQ1t4B3qU2ATFs2A9IagBdb
 QweTepjdt6knyn1kDx3437SNMxj7C0YsUHdWxZ3kkWQIspYFfhNDvIwFb8hjP4zFZZo1aYw0hH1
 dRF60pqMZbCuD1aD746pAdwWMJ9L3ilzu1KCC08xnyHylOb/xgZU/sGVxIYy8rbWnVZqwuoVD9f
 ihRXtzegcUcuuAANATmH078MTvvzxGDSYZiSAeDHWzVAPSE6CJ0CcGsm8totGf8fafxTAWyWd50
 4W1ubhLetg0pLYeckrF7vVs0iYQ5EsLp/FLGqrbsxSvWiCIiRfFRXKWVchswjI1zRwNOvHutpjM
 r5vav1L95AtUDHWZyzw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXw665Gx6yY9eu
 cZg6R98U83dhEmWnoOydie4Pg4V84d2uDbrRUboagyyKLf1YJXMf1GGpqtwghEiwMS88gSemZ/8
 2vojmSLWzsfck1Tg9XeTW7Z6CRF3xxw=
X-Proofpoint-GUID: UcsQQUqEYUBU-dunLqGZ7HWCGlSsrHE4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033

On Tue, Dec 01, 2026 at 04:29:02PM +0530, Nabige Aala wrote:
> SSPPs are shared hardware resources. When a virtual plane moves its SSPP
> from one CRTC to another, the reassigning commit can take the async
> (legacy cursor) path. On that path, hw_done and flip_done are signalled
> before the hardware is actually programmed. The destination CRTC's next
> commit then calls wait_flush(), which only guards its own CRTC mask and
> is blind to the in-flight reassignment on the source CRTC. Both commits
> end up racing to program the same SSPP, causing an underrun.
> 
> The standard per-CRTC locking cannot catch this because the two commits
> operate on different CRTC masks, so the cross-CRTC handoff is invisible
> to wait_flush().
> 
> Fix this with two cooperating mechanisms:
> 
> 1. Veto async when SSPP ownership changes: compare sspp_to_crtc_id[]
>    between old and new global state in a new can_do_async() hook. If any
>    SSPP has moved to a different CRTC, force the commit onto the
>    synchronous path so hw_done only fires after hardware is fully
>    programmed.
> 
> 2. Cross-CRTC barrier in prepare_commit: snapshot the drm_crtc_commit
>    handle for each affected CRTC into dpu_global_state->pending_commits[]
>    at commit setup time. On the next commit, drm_crtc_commit_wait() on
>    those handles blocks hardware programming until the prior
>    SSPP-reassigning commit has truly completed, regardless of which CRTCs
>    are involved.

I think Sashiko correctly flagged issues with this patch, please take a
look.


-- 
With best wishes
Dmitry
