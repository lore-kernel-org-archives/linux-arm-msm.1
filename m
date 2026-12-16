Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797390642;
	b=GrYuhj4eAFeGVRav57nQ+Y+ZZPflNNtKoV4PG9RpU3yo2NC5BDIj1QtTbagTKGERkOs2
	 8q5OqClX5z17+Fc74qmFuSZwXuHxBYS5sLpj3bhM1a7rlXDvkGPXMrK9UQ41jDEul7f93
	 TNO/n3EX5gCHa+erKg5B733ywzY7rfb2d7M41FD7VMwNzDht5c1HqDAVR3fQPLbLZsbE5
	 DRkgPxioVWjf5lADmejUT+OhUfKBciEk0Y+bqRD7UF6nHzlO4LQALEU4/fEZjO2gAfIp1
	 K8oj+EU1s2Vp21KrOuGqZRtfGodJbLRyd1+37qeqLjnpcRwb43NmKumxmTicYa7LEiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r8sKXGSF1vYjobdsiRRa63l+1LIWlmse39u8qFA9VQA=;
	b=vO80+EaRPQKyMZXGfIcpzZycWVmZOmpXgZQ0Nt37MTmmu7Is3rySycs+sIJ/nm715UIn
	 qlnf2honwNX0UxMjv+Cm55wN4/+/1yVHeUBWKrmYWVz56Ni59JP9c1KEUAo5RPhn8jvvd
	 k1KGZZgtwLDjEeLZ1+ljlbsSVu9fEVJfyK8S3Y1QgR/iO9WOR6dA+kVW80nRIaze28o/K
	 RFQ/hxcvoqzRouMfgWyn+C4sbcx4wlW5dovmM75HavHv3PG4Uz2TAkxbCLMYGMTyzdOPD
	 ES+KeLLrNfzl7EEQnWYYdTTFdY/tc7Y8HfgWpt4FTQcjLk3UBDLT/dW67L3nKFXbDzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9Yafhj1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvhZE++i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87EA606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D87EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9Yafhj1;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvhZE++i
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bCJj978137
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:10:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=r8sKXGSF1vYjobdsiRRa63l+1LIWlmse39u8qFA9VQA=; b=R9
	Yafhj1VCYNpFjA+LcjUNiCMhS49FwA5v5cxa2UXMhU9ae96C+BG4LvhXRf1P1xIX
	k2aRW2JVKpHZ5dfZGkaaCxdnXZRPFoTsjd9igZDjiUOcbPUu0bJy0e78ykw2/MpH
	H8pcisLrkhaZ27yNrYwUcsSfUAlLDjnRtsOptY20Y8JIrfiVKXz1O1fwLD0fXhIo
	U1pZ1UVXITr9OjEqWMBbJVEl1fU1G+m2cO8J7SJK7EtMACihhNV/Zyyyz4+XfBYC
	r5Ayt4xBLKaajQO1Hukibhk+1vv+5IopFucl8qvVUqWQB/5EkH87V6ExyaAKCNwb
	FQK6W5Rqiw2wS7X820HA==
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn51fkm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:10:40 +0000 (GMT)
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-4ba0e4ca606so1122088fac.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 19:10:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797390639; cv=none;
        d=google.com; s=arc-20260327;
        b=RfAOwQx+xgeH5Hwsye2MgnyMpnLgViiI0W/CrNCkjLIHUn0bD09YAOGVhwmHfD6CwJ
         iXk8EWRCghHjVo3Tk/TkrWMSoHXPzdBjz0KINtp0zBYvwCGcz0aARNXRcrIpAaXobwEF
         7XgX5T3EjeR4cw6ei5LsrxnGL78aA9XVkW1KSR1nvJ9XZAhUwxm9hHsGSP0r8nSOcjy6
         b6z+0hiCZ0UDaO3xZF5+qzC43EXf7VJXeR4UFOsYjRsw0WGqhgDwAsNLygmqaMzVFRKD
         twPj3urSUOAKtk7TM1bII289fTpNcPw3qutZ+CaExJcJjy7fuepd8OFTfIObmtbFJ08F
         xMdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=r8sKXGSF1vYjobdsiRRa63l+1LIWlmse39u8qFA9VQA=;
        fh=VFVZ9OYaBfOFxw9Lqu73dLc8TGSyTyw5nIwlG16W6dM=;
        b=kEM/6uplv3+GeZ0zoJrrZ1ceTILl2Hcb4UVH8lgIgoAMBzRWrNvLM8D4SPACSn2lym
         9RLR2hpXmUhnWgCbtcyrdEyIYyODaFlyOj+ZbEPiY/l1LKyZw+ei3Fpnm7Gct1NnWRFj
         WL3x5NOqXwxPvunFK4zcwwYwprY9u2s0MvbQ9OXEp+VUtsTihM1nl/2as6Mj8PCra1Xj
         7d8wfIDxK3opE7PSNQdT0UbDSq9ATlO6nvIilJCAW85ALpr0lcF+rgEHvkXGRN093WuT
         3UrXwy7h5rpG/qbFJug5ZA9XGEQqwhON02vOV5+Ji20CrgsL6DhAdSQqBR5UEg3c8M9p
         oHgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797390639; x=1797995439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r8sKXGSF1vYjobdsiRRa63l+1LIWlmse39u8qFA9VQA=;
        b=dvhZE++ihqyQ0Sp2GQEmdhWpsprdEI9KLUkFWROEwJsN771GYmFrUDmOu6PYb3VO/I
         fl7Tig4njHKelkv9hjy7TBSpXppLuRyr/ghAePI1xge6G4jMDZm7W+HEPmXYr4mC0xgf
         KLjRO1CINpfYrb26QufWqPkdZuiNd+oiaj6k4AoJUgynHEXm0AQ6zUwRSczjZL1KtQPs
         hsc7vm9ipZFfmywjPnSy5FhwIofeMlloz6gy49ErpPbXDv4K1Qtns84umniRcd5SPAjH
         tVxdP4QcN+9zYFQc1sMt7bBdzFoMviMXlBuilSOu7NKUKlI2TBntHE3HpQHYY+r2J3+n
         /l+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797390639; x=1797995439;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8sKXGSF1vYjobdsiRRa63l+1LIWlmse39u8qFA9VQA=;
        b=YI2U5ELY8MG9C5jd5ck/cAHCSxgUgQg2FfBxmHpE9yasXv2p2QzcpHn37OBJtr976m
         VjsQFHIbcwlkOhEKqSwB63gazvbGQnoTc00A45UIebuY2sM0zv/gOmglivwiY0vgvU/u
         Mr8nf/UWH+YGT2XDTCY9aLOTpQL4KVsGjf//n3MW6HZoe0K/cpCUkgy4FHzhL09evvpK
         DRwm0XgEQfoBetwHLNim7bFOD9UU/tWCbDaLhGyuyS469FXdCyOnU7OAh/dfJxwbvhur
         kOEOuf7SdaT/Yf6pzNUeIxZK7hltUHnMtBmsamDRA/QNNLIhvno9+CAsl3YM8ReKCj/T
         B91w==
X-Forwarded-Encrypted: i=1; AL+hErH1UPCPxGfy/d8QFZBMoLqQtSSQHNHF/L+ngwzrTXUjK1Amo/nC6mNKTnI1IYcpykUs/xee/tYRZFeqMkbP@vger.kernel.org
X-Gm-Message-State: AB4q+uEjo43q+GepJxHrdWSya56X9zhYzBVaJ2WzpuzolHLLYNkESiAt
	29po/zwnyrtnfhnBbNuFJBA5FS1aFxAqjcYwdnhq5P8DOtS/cwgJHZ4JYQHMA0YnpIV5FA0dg0T
	WGtIcHkUnrKu7JkFZDlyW1y6tlnQNzIK3ePic5snU7RyQI0710MLNfJwKhE8xY7GOK6utBqypLN
	bKuny8MCckgLxzUl0Dy5QgJIAN4cDEXYrfiETuQ9b3e3E=
X-Gm-Gg: AZFdTZdkQM1asJaiMr7wAPpqtoWItKLHvn3oFFSOeHRdOn9+QDFI4Jb56+4X1LfU2eo
	TYcPPCQH4u5pMqIg9bXnMFWVxDzAKV7WjuQVOKaOlWOkX7nInImGPth2Fjnhw32SsOOSGPZSNex
	ws8iZlYGPu1J+4QBJ01LuGpGgoqy9t5GddNt1Gk+WgzewWlYsuet6XPfXpjYnmJx9d1U5nMSEcV
	LDVw51CdWHNZIkhV2HsjMZuNP5HRoPM
X-Received: by 2002:a05:6870:1d08:b0:48f:e137:dc80 with SMTP id 586e51a60fabf-50928abf04cmr997928fac.57.1797390639071;
        Tue, 15 Dec 2026 19:10:39 -0800 (PST)
X-Received: by 2002:a05:6870:1d08:b0:48f:e137:dc80 with SMTP id
 586e51a60fabf-50928abf04cmr997915fac.57.1797390638556; Tue, 15 Dec 2026
 19:10:38 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215223743.233144-8-robin.clark@oss.qualcomm.com> <20261216014705.759-1-arpe1618@gmail.com>
In-Reply-To: <20261216014705.759-1-arpe1618@gmail.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:10:27 -0800
X-Gm-Features: Aa3M54oixZ4C3QMBPVnKrcsHDhfRhZMXDMj2iEBni9vaErmk9S7st3-TfyFdDNo
Message-ID: <CACSVV00Gev-Mp6+2VYYPAaTE5VofL-PA4-gH3EvLRpD8Gd0ZHg@mail.gmail.com>
Subject: Re: [PATCH 7/7] drm/msm/gem: Add VMA map_fence
To: Jiwoo Kim <arpe1618@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        freedreno@lists.freedesktop.org, Connor Abbott <cwabbott0@gmail.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: zZexq2iTxGv43XWraOBZAFg2-JDrdx26
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAxMiBTYWx0ZWRfX9Vlfk1cVthHz
 K+nYh/hzZ/VFXlX3wBzIBEfdERqb2x7Z0FlTE7R1pq17+9KtU9Kdq/37NjYyyQ76sCRQEEy+Gtg
 3pGORPsQR6g1D36H3sIAgbiF/hS5WOI=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b220130 cx=c_pps
 a=nSjmGuzVYOmhOUYzIAhsAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=fiujXig0rViN_rf3DEEA:9 a=QEXdDO2ut3YA:10 a=1zu1i0D7hVQfj8NKfPKu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAxMiBTYWx0ZWRfXx8/8rhmE7Iq7
 ogc9xhlI1dtsgviSExwJ3dUFQ70uulJyobydBFOjBUEhTWX6Tw6g9DkijtwOmEgi+WaGXTBw/t2
 qSqYRs81Xfmr2fU4QG2Pl0PHOz+NUpFGnIzzbLOOo38FmePOu6vX/QOGvFjYWcQ20fEVVTA7GrV
 vThPkF4FgQZtc4vvK16fS71gBX++feKB1s/4ZF8BudB1zzqSjGuD08mB2R4ucBW8aR3MfQAdBhD
 /PEPaVxi36abNmm0rJFyR8EV4vAEuOm01mf7cHzRsvV2cGataI98AD8AbvdQRccyYVLmsGLVVHL
 p66VuZ7Y/JO+FZFC9b+kW6RYd+N7OJdbXDBPtCuSK58+EjrQ4IgEKTTZgBF3y5M+W6QVHjxloj9
 YQqZy7s+UPCAu8qZzQ4lHf+TefY0PWHZfASJ1GTH9Jaon/IS3IMoLWX+eyeFtJSOw2AWJsPQp64
 rBfEfwvhGRHEqUbp+Rg==
X-Proofpoint-ORIG-GUID: zZexq2iTxGv43XWraOBZAFg2-JDrdx26
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160012

On Tue, Dec 15, 2026 at 5:47=E2=80=AFPM Jiwoo Kim <arpe1618@gmail.com> wrot=
e:
>
> On Tue, Dec 15, 2026 at 2:37 PM Rob Clark <robin.clark@oss.qualcomm.com> =
wrote:
> > Use the existing job fence to detect if an unmap on a different queue
> > races ahead of a map job.  This way, any failed unmap is legitimately
> > a kernel bug.
>
> [...]
>
> > @@ -1471,6 +1517,16 @@ vm_bind_job_attach_fences(struct msm_vm_bind_job=
 *job)
> >               dma_resv_add_fence(obj->resv, job->fence,
> >                                  DMA_RESV_USAGE_KERNEL);
> >       }
> > +
> > +     list_for_each_entry (vma, &job->vma_list, vm_bind_link) {
> > +             /*
> > +              * A VMA created by a remap step splitting an existing VM=
A
> > +              * will already hold a fence from the original VMA
> > +              */
> > +             if (vma->map_fence)
> > +                     continue;
> > +             vma->map_fence =3D dma_fence_get(job->fence);
> > +     }
> >  }
>
> The original VMA only holds a fence until the job that created it is
> freed, as msm_vma_job_free() clears map_fence then. After that, the
> prev/next VMAs of a remap start with a NULL map_fence and get the
> remap job's fence here, although that job does not map them: their
> pages were mapped by the earlier job.
>
> For example, with V mapped by a job that has since been freed: J1 on
> queue 1 unmaps the middle of V and waits for an in-fence, then J2 on
> queue 2 unmaps the prev VMA that J1 left. The two do not overlap, but
> J2's unmap op takes J1's fence as its map_fence, so if J2 runs first,
> it fails with "out of order unmap!" and the VM is marked unusable. The
> same happens when a map on one queue replaces part of V, and the rest
> of V is unmapped on another queue.
>
> Maybe prev/next could take over the original VMA's map_fence as it is,
> NULL or not, and only get the job's fence when the original VMA was
> created by the same job?

It would be kinda nice to have a singleton "already signaled fence"
that we could plug in here instead of using NULL as an "already
signaled" value..

We could keep the remap prev/next VMAs out of vma_list, but that also
means their fences wouldn't get cleared.. which is maybe not the end
of the world.  I guess we could just keep a pointer to the job that
"originally" created the VMA.. or just a flag that it is a clone of
(part of) an earlier VMA.  Hmm..

> This is from reading the code; I haven't reproduced it.

thanks, I appreciate the analysis

BR,
-R
