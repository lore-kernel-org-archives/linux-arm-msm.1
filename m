Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797426601;
	b=sEXq+1XMUgmBWiEqC5gKrJJ1Xj+R3cejhX07w3/SjRNzLmFR5yaATXvVSBpmhoYfG3w/
	 fyFpB9DjHGhEJw87d5RpbMd5ucWoSGzmL+IKE7lYwnC0IC+7htoGKXRVD3zhcxKoXqsDA
	 QHLbGYwrC+aZKVB7PkFdtMS/jt8wKTxuBRE/yh7VTKK82nvOlmZ2wJV7Wa4EbHpmxF4Fe
	 TTnQhN8q/pJU4GG4SPLw35CP3vjXSggdLkfvN9r1daaL7HKn8rWcQh8kMye4haKG6PJVZ
	 /xOOg/vDYlVzd33F57SfKiO0QaYbzsInQk6DfKA2Jw/vzJI8Gm7tG469O/uHseiiWew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OeSE15ktrVtPOCDblDsGMgrvqnewtBQUxm2LDwO3JJA=;
	b=0YLy/VxuFuhwnX1C/Fka2Yso25toL4p4NQ8p4WWA+s2O7WEV/Ej37lSGliiMDbcHvPRv
	 iSXPymI1rIxJN+MhWYrKDe+ounuWF5GfLgJx9SDcINazmtkYGxnaKgSmRbiVzSBiAARaF
	 NlY+qyJ0humVOnAQt4V+NRdR8z0aOmvZ8yXy5PazsxSJzG3ncVkNlIYG2Shj2C7IVA4KJ
	 WTwmKsNEEj02D4StocCuwJH9Bc9J9+Fau29cT4J1Kj+WIYa4Yj6BdbYEnKdaNxd1mnH0f
	 kR+jN7pJtNP9X0cni8hl/cTdPQxDLnDoOKD4wr35ls5KfTIgl1H8PVed9WsKlGtCaPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="o4u9o/yi";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ajXtA89U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6108E606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6108E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o4u9o/yi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ajXtA89U
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbRat1405619
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:09:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=OeSE15ktrVtPOCDblDsGMgrvqnewtBQUxm2LDwO3JJA=; b=o4
	u9o/yixB3k0wOMoUhNl6+/dzx6avYKwVq837TNodFBzEM8sjGqtvMBX7vDw6Vg8O
	jf+USOvqujFeQe8wZ/8QvE2eJWKAlG6NsuvQhbbScH71C+kiYj7z7OJqbsDjY+Qy
	5E85JSpTtgj2OYY3HuO5Meo6QRlYdyT6ceijuHy1jaaZgdnR5nPWA36YVe6gLbQk
	0RFJ2lYZ5019gfzvgCNvZ0YvkqjkiBWLnULLgJDWL2+XeTNfgTBFSxXC5iioKJTc
	ocFBvqItCC+d0bXTN0kOEyv75QxOqMjffubRT/AUbzax0O9tFSFphOXdo0ttkQnz
	DhIJzK6tvJJ9Us5HiLsQ==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5buhy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:09:59 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-864cf42b571so1447836a34.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:09:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797426598; cv=none;
        d=google.com; s=arc-20260327;
        b=NHKl4UQaIu9c6zmE3vsGIeVDYOK/LaoTlhS9nPYcW6ZXGhxHoB9L6pMpPbggtTyLbE
         3hdicReRkiW/oB+ywJ7fKQrB+P3I9OR7XLKU7igOfvgq37Uh6I2aXd+gUZNwQf/WTcZj
         t/55ArEjv6vYuk9ya1lsMhX9J5Nj0NMi1PBMWdtSG57QUKjsXTAj0vQNkFhT+X9vO0YD
         BqRTIWClEp9EErEhggqi68bP3bpfswsWar+eZj81/VrQhWX3+P+yhamiXAfjpi99jchO
         fgFRHtzAoqKGbUPztpTLPkCvf+vgliLcuD7sRgT2G7Gb56pwGw47FC3x/Zacr/3UjwFI
         9smw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=OeSE15ktrVtPOCDblDsGMgrvqnewtBQUxm2LDwO3JJA=;
        fh=1A8F7AEtuhFdQwZBPmDEUg50M334emZYU/CbH3FTra4=;
        b=mu9Pv98sqwCBvPNWczdVd5b3k6azoNX04T5XitJeZVzCECzkXXAxNGVMa/0oHGgLCR
         uQLZ5NfvLy4jGjpZ8/xsbWCGinVa3ZJ6/KpN/cfyQd9HwfhelQOg/gmyBqCrbYCUitQr
         9kOXAhpqcIsN9CHjnKvrVadgbhNKQAexBoqUYNrEaCIx681brUD3trMVOkdupferS15o
         heDaN4b5mRPc769D1Efwlpi9W4DdSjFVJAwEP5dU6oSfTL62anNDOq8cL57LH6HR7O1g
         CkC+JzQCm+0Sta111h1pdoF8UUIQJc7Y6/k4keFukJ8Q8x3M2KWChFuzVS2ket8AILeq
         F+kQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797426598; x=1798031398; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OeSE15ktrVtPOCDblDsGMgrvqnewtBQUxm2LDwO3JJA=;
        b=ajXtA89U3M+LO5HaKsMGBs0QJhDcpCBnYb8+xjG3PFhgw4gU4GKhMU68UAg4zzL2kO
         kg1J21Xa+UDPKzKPh69omhwvGavLnljoFB6TsTuCjpZFDxW2J/6RGFJx5kFItFCfSCwZ
         9IVxcnyGuIhqiT5fqaR6kMrKqT5ONA6OvkLfRM6hZjdgLxgPlT22R3X0ka8BIjd2tIyF
         Hw6NGoFq+9ePOGqpUG7YWn95DG3mqLhW8wi4ZAotjeRsZI49hQhNylvd/VBrZkqmy1Xj
         ELCwPEdZyBn8k/+47+dBrzdavlGbaGhM75qhuzo0N+cMQS2HhFy9dA1BJ3+Hmsj2Ly2U
         aUDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426598; x=1798031398;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeSE15ktrVtPOCDblDsGMgrvqnewtBQUxm2LDwO3JJA=;
        b=DafPftbmgkgRPFtHiAo4dgqFdyXxZBkiJblq4y2ax+4Q4X+HFQY8aL8Q2FmW1VfIb+
         13tXQwYDGOmTokAVT7z9JO56d6Rd3PPy6SyFAXCz/BW3DHIBCJ53U3RyYBoGfMVGin4f
         t81iIfSluNWeUd/mzKmGtOnGcRpRPseUbpCTm3ePtQUJnpcOqaawXxJe7t0kWEX8CBjq
         3vR+NNrOG1BuVQIKSJyd+7doykCBpWw4wV8vdqCdNYrN43NiAh+7GK6AAs/SvThxWH7R
         IxP0lelRk2kRYOqRyQKu2d5XDkXwyefnKwkk6tSsz6gKn4ql0O7d4511aKsPzTmSuTj0
         0rXw==
X-Forwarded-Encrypted: i=1; AL+hErEJFTcfwJHVU/j3bVo9pZe85b1CXnDqvAK8X2VLvV+33oN3lF5y7yTIf73fPzKCLzdKR8daZGWb3TvpVRtM@vger.kernel.org
X-Gm-Message-State: AB4q+uEeZtss6BdOEBTqmXzs20wbA+7sEJZWAEwqWLl4wfgaQJudXTdf
	TNGoH4wzlmXdSMx7Wq3ztA9zLAWqgXN8CId8teIKcEXu1OWmvcwu/0zGh2KiTzCHpEBtBeDy+wx
	UaoSySjJOGMD7A8WmL5ndbB2XnRIFgeHjlHviXnIiJ+l8YihfVZeZdkNHE9mACmHLWpDWhe1wpU
	FVC+i2YSYBxmQah9kSFBw1yKn25QgvzGmN4zAWw5jPTlw=
X-Gm-Gg: AZFdTZc/qntMISlZqieJUyrshKjmZbIGcufp2UjzNsDqPUzCHcK5bgTp4g5FmPtjVvP
	cOIkTuzJUE0ahZglvULLuKK/Hu0ctUXjK3ojMOi7TcUG5Zq6w9YMEiESSkgYVhumt8AwGxRXvAz
	82jfNZvtpyZalTDdy7v/4IhMNobmznbODnI6zhC7iNCnLTYgVd4Ycu45tPXWaEN4ve2qJI7f6UJ
	PNIsPnZ/kj44fVBZuSJni0CARXIs/Np
X-Received: by 2002:a05:6820:a299:10b0:71b:7f2f:1691 with SMTP id 006d021491bc7-71f6861cf62mr1584377eaf.40.1797426598328;
        Wed, 16 Dec 2026 05:09:58 -0800 (PST)
X-Received: by 2002:a05:6820:a299:10b0:71b:7f2f:1691 with SMTP id
 006d021491bc7-71f6861cf62mr1584358eaf.40.1797426597895; Wed, 16 Dec 2026
 05:09:57 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
 <20261215223743.233144-3-robin.clark@oss.qualcomm.com> <0305af8e-cb6c-4c06-93a0-4e63b84e14a6@amd.com>
In-Reply-To: <0305af8e-cb6c-4c06-93a0-4e63b84e14a6@amd.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 05:09:46 -0800
X-Gm-Features: Aa3M54qXOCGGmZ_CSnetSyW6CR9bWd_RcR2q3kNukxZ-pCxMhnYh5rKeX7vaa0k
Message-ID: <CACSVV01K_OLNsTrt1W_yRnUvjMFoUWwF8O=st0yG=dxXefOr8g@mail.gmail.com>
Subject: Re: [PATCH 2/7] dma-buf/sync-file: Allow split allocation/initialization
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        freedreno@lists.freedesktop.org, Jiwoo Kim <arpe1618@gmail.com>,
        Connor Abbott <cwabbott0@gmail.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        "open list:SYNC FILE FRAMEWORK" <linux-media@vger.kernel.org>,
        "moderated list:DMA BUFFER SHARING FRAMEWORK" <linaro-mm-sig@lists.linaro.org>,
        open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX0o5HylKdg+3l
 tnFLsDyWrnt+m2PelGhjL7vl1NMChjeI68zo6U1JkT6mlDnoAsNIiwKM5MIb7i0t3Lcg2e6MgEm
 qIJzFYqaRdrBqaaTRF0BDKXHo7hJPl8=
X-Proofpoint-GUID: quRgyR5Aja74FgpseDN4jwqKPQ2iZ2vp
X-Proofpoint-ORIG-GUID: quRgyR5Aja74FgpseDN4jwqKPQ2iZ2vp
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b228da7 cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=2X-eFog2aUp_zU-trU4A:9 a=QEXdDO2ut3YA:10 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX3Vrmkn6j1Lbv
 XMBJDHSsXZX967T7EzKlnd8nzEoc9Ua8xCicK4n4p+lGRQYeF/9CteJIQt1QpCg6x5fRPbx56eX
 GjLaFbPXk8ch0yfvqsYfJ5MDOsMuXGn575f31jQu1cSCmaburwu3dP4U5kCJ0HBAyU3bq3am/cD
 FcLm7wM5EiiWOMN66g8pgc+p9AdlMJXWxqWjKnKbSBkELTe6wnG6hPP4gVTTTygy9PxuSxul3a2
 7Nm9WpfwODOhXHVBo9KXcEmkg6RttqHR68vmJRXsTvqEeyUagSaKTUBsK+isD5hmw5d9u8fPvo+
 a0BWOZiGrsy06csDqY7TjjxqlvWW4nmuSDezPccVQ9jDRSndTXQmVwXSTFaACUuloo+7QSOVfKu
 kCpTrZ1x9MCXoHJa7lt3gqbO7ucapTNCrWO5/UKr5usmNDOrbJvlfgJ4LK09O8f52gp0fGJx3XA
 8k3hDHbSRAyj0MPOx8A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160052

On Wed, Dec 16, 2026 at 2:25=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/15/26 23:37, Rob Clark wrote:
> > In some cases, such as drivers utilizing drm/sched, we'd like to move
> > all potential failure points ahead of drm_sched_job_arm(), which is
> > supposed to be beyond the last point of failure.
> >
> > Enable this by exposing the existing sync_file_alloc(), which can fail,
> > and adding sync_file_init() which cannot fail.
>
> Yeah that is one of the reasons why pretty much nobody is using sync_file=
s any more, that was not well designed from the beginning.
>
> You need a rather complicated dance in your driver of get_unused_fd_flags=
(), sync_file_alloc(), submission, sync_file_init(), fd_install() plus all =
the necessary cleanup if anything goes wrong.

The fd part is already covered, the only missing part is this
sync_file bit.  Which is trivial enough that I'm a bit surprised no
one has done it yet ;-)

> I strongly suggest to use a drm_syncobj for the command submission and th=
e later calling DRM_IOCTL_SYNCOBJ_HANDLE_TO_FD with DRM_SYNCOBJ_HANDLE_TO_F=
D_FLAGS_EXPORT_SYNC_FILE instead.
>
> If you need to get this working cleanly because of some legacy userspace =
driver stack then I'm ok with it, but I would rather like to avoid the addi=
tional complexity.

It's already in the uabi (both sync_file and syncobj).

BR,
-R

> Regards,
> Christian.
>
> >
> > Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> > ---
> >  drivers/dma-buf/sync_file.c | 30 ++++++++++++++++++++++++++++--
> >  include/linux/sync_file.h   |  2 ++
> >  2 files changed, 30 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
> > index 2166bbdf7e4a..18244bb68914 100644
> > --- a/drivers/dma-buf/sync_file.c
> > +++ b/drivers/dma-buf/sync_file.c
> > @@ -20,7 +20,17 @@
> >
> >  static const struct file_operations sync_file_fops;
> >
> > -static struct sync_file *sync_file_alloc(void)
> > +/**
> > + * sync_file_alloc() - create an uninitialized sync_file
> > + *
> > + * Creates an uninitialized sync_file.  The sync_file must be initiali=
zed
> > + * with sync_file_init() before it is exposed to userspace.
> > + *
> > + * This is useful for drivers that need to move potential failure poin=
ts
> > + * to prior to arming a fence, as the allocation step can fail, but
> > + * sync_file_init() will not.
> > + */
> > +struct sync_file *sync_file_alloc(void)
> >  {
> >       struct sync_file *sync_file;
> >
> > @@ -43,6 +53,22 @@ static struct sync_file *sync_file_alloc(void)
> >       kfree(sync_file);
> >       return NULL;
> >  }
> > +EXPORT_SYMBOL(sync_file_alloc);
> > +
> > +/**
> > + * sync_file_init() - initialize a previous allocated sync_file
> > + * @sync_file:       previously allocated, but unintialized sync_file
> > + * @fence:   fence to add to the sync_fence
> > + *
> > + * An unitialized sync_file created with sync_file_alloc() must be ini=
tialized
> > + * with sync_file_init().
> > + */
> > +void sync_file_init(struct sync_file *sync_file, struct dma_fence *fen=
ce)
> > +{
> > +     WARN_ON(sync_file->fence);
> > +     sync_file->fence =3D dma_fence_get(fence);
> > +}
> > +EXPORT_SYMBOL(sync_file_init);
> >
> >  static void fence_check_cb_func(struct dma_fence *f, struct dma_fence_=
cb *cb)
> >  {
> > @@ -70,7 +96,7 @@ struct sync_file *sync_file_create(struct dma_fence *=
fence)
> >       if (!sync_file)
> >               return NULL;
> >
> > -     sync_file->fence =3D dma_fence_get(fence);
> > +     sync_file_init(sync_file, fence);
> >
> >       return sync_file;
> >  }
> > diff --git a/include/linux/sync_file.h b/include/linux/sync_file.h
> > index 790ca021203a..da0ab3dc1d1b 100644
> > --- a/include/linux/sync_file.h
> > +++ b/include/linux/sync_file.h
> > @@ -55,6 +55,8 @@ struct sync_file {
> >
> >  #define POLL_ENABLED 0
> >
> > +struct sync_file *sync_file_alloc(void);
> > +void sync_file_init(struct sync_file *sync_file, struct dma_fence *fen=
ce);
> >  struct sync_file *sync_file_create(struct dma_fence *fence);
> >  struct dma_fence *sync_file_get_fence(int fd);
> >  char *sync_file_get_name(struct sync_file *sync_file, char *buf, int l=
en);
>
