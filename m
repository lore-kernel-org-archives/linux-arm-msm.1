Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796825089;
	b=gTyQh79hE69zcRXEgGMMhlxPPuP1o8vv8Big5dsP1aT9Va85q1fPfaSNeFvIbygElMjk
	 vKzFTovzmG1Anm06JsS07dvaOJsGJz9O4IoY8vq1FPs2jCLGiDm6ZiRgLzdAdjoH48Sog
	 T6bVWPODf5G9kWnGI1sQMXHGtaqz997WUEbcxwoEG5JhIcFRvnADAw2rdf9Cz7mZadReI
	 zVhIO3tMQNfThuJqZZXTKiNMmzpbcKG2mOWH5qdv68wkn4Fkaq50uHHyKuwjKjy4hLqNt
	 hsiFJkKgDbmzYBOhsgDDXSWgPjQwdmkSuEaBfGqOgOi4IelZh7L7hw4EqNAxizeiAZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nTuc0Ab/KHINtd1l4+gtVG8fb9kyRLVXwDzUZdWl9UA=;
	b=Wi9Y+Jf53I4jkTTRXx5mD5eEVhc8lsqjD1sm0t0t0AArxBZWXMybKZUIM3tLbB0eh+SL
	 7rnoDNYhJoNDJnyap6E7azMfAIdkIOL+KwOlH/t2wQ3Gg3qrSe5hSCw1wUh/Z54PiyqCT
	 xwltme+TEdr6/ljz8BPVa4jp7Qs/RVHC7a+Al5nguTkwAUVNvfgFlStutVNN+VDmPXQNQ
	 qVFAkZ7HpXxsIK7HXLlQzBR/syK+ReLp61LRtRWhu3qKuoZKjXQgNvCIZr7vC0+wF4X2x
	 wYN8kJfVcfv98HmQ40lwylsnpq2x2dyIvZJIZFO32LPJEQhj29jCIUaamX64AjzU0fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uvtl8APG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jViKHSi+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C151B606A680
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C151B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uvtl8APG;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jViKHSi+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASMb31498682
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:04:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=nTuc0Ab/KHINtd1l4+gtVG8fb9kyRLVXwDzUZdWl9UA=; b=Uv
	tl8APGMembgc8lzGv9Ei2sJH2rbtfOcvphJLkX5MBC+VFet3QzMI4IRU2kTYz9dJ
	z2INAZa0RJRP6br0ctT0NqYn9aIdAq6UztU3UnHw+vKTSbQ6SXAOc+AIJAeYsI+e
	SE0R3zmYEYjX6EiGRCNNU+HNhsT6jerbrMitL569AjkmAzLhx1JYdfT5qkPOFBk8
	LSI56gYb9/cunSo3lMK0hHdKXN9Uxw4ow/wereqEhVtjla8IDChg8/5IK73uXnBV
	JGTf00+sw7SdH4OivAGr0ej9I43QL1pOrRHsnzcwTHayLVMqhmwlxhHkWLqQPHUY
	lbTmUkFyHWpOWeXXSbBg==
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1byvk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:04:47 +0000 (GMT)
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-469debb526fso837189fac.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:04:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796825087; cv=none;
        d=google.com; s=arc-20260327;
        b=c9Oonk3VaV8fKDhfWR3v6+HJhR2XmW8BVqmi+nXvYZVBnc0feC9gRdscyRB5cpoKRD
         BawqWOKWeDQMMl7CtHPambvUR4LlfOMnhsAx9Uy1XxS94netTgVVnFSmkW0oJzLTziAs
         EouD7buYpFj83GPEPLwBZXJaolSEH1f7s32KeO7txJtya6C6CZbuxi6dyfWqJ3PHDMOD
         ZbR3OLEkf7EB+nrDh/RK4EAfgUHtIzPLTQqFIcpyegCvOU0LOGdd7fqmCUz0k9Iq7JPy
         NBL/oEZiBK62Bl5tOsPqNRZaimFCtpF18eI3FLXK2mtZ0AxRmqPc0S16PP/7dqMtoYmQ
         aXUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=nTuc0Ab/KHINtd1l4+gtVG8fb9kyRLVXwDzUZdWl9UA=;
        fh=hR4oqKxwrlAAmF6hSyGgnE83p12DELRJq/He4K0P81s=;
        b=fQ3VSmCxKD7VMbzKMEygX1yqiCxB2x4u7ZknonWqOBDohTxHf29zIPCgGkVcS0yxg2
         4Q6MdUCCapG8PhGSy5ML7QBmciYTK7DU2EkbMqZq6Kp/FH8HMk716m14UFzWzqSmiHzl
         0/ffimIBErKf4NE6kh0varCPKXjKzJWGu6oTFIcuAZWNzdGB7TgYqFCYaMWe2Qqd1tHb
         3W/ZURxm4NM4jReybn4zxdlY1NnaoNsJyOElmJgcq6gW00CYnU1ffTBmdZbLbDwLwx9M
         8Vnxvwp/XPQ0w78H3oacRPf9bv3eBjm37SIlektxurpNLeFGxW0ZSc679ZY9VEeX2c27
         Ikog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825087; x=1797429887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nTuc0Ab/KHINtd1l4+gtVG8fb9kyRLVXwDzUZdWl9UA=;
        b=jViKHSi+e7rzLwxfLTeRtv9suzV7hKAcf+DhE9mvjGOOSJ6zHdQLx2JCg5k00NLpnX
         xQYyIDdkSVyM6PKp83UuYuDfALmFyn0Mr3uaVCo7yaz9hBGxxLPsltNwqHnsT9Aut1rP
         Yu2N7lzC4/Br0vDt7hMz6caJPM2k1F4xQpb+0vW8pUJ7pda+n/q20bWLCiqVfPB910Oi
         vN6tnln59E2MOEoKtCoiKsZPYvcf8vtzzRo+A5K3RWib5NkEYpHz+NfeYMrB4eI9tTcE
         P6JJ35iVQPtQeCaiut31DdF+2Nzk/z+Kl+BT7ubXStqPbGr/DiwEHFAzboB56ojXyyu1
         v0ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825087; x=1797429887;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nTuc0Ab/KHINtd1l4+gtVG8fb9kyRLVXwDzUZdWl9UA=;
        b=c9V8lpNe73e4Na6P4C/1p8bLcbMZBs6nB/TCIwax7dSzoSWiK1F1L4NjPbxrouZ2rS
         vLzQUiRNCup9V0aDC2Lb1CwfCsXSopp2yhiuvUyVjoIksfocyUVrS3sJJdkhLUr0hQQa
         GvD0r9RGWAlUfNWdyy+z2mjrhcZdTTbHX44QNt+FQw433RdO+RlaFE/dT8IarmvGWUI7
         UEtpOCGnPgTEECI5wvFCxaPPL0tQFAJjdMiAKS7ooxYxWo3dNBi7yip9tQm1zI2PTHsM
         EE0l8ijzZc18PhbQiu6eTRJt2ez8bCSnIKdbVArXcwLiz1Pwna5rqhMTWpX70me+9tlp
         V/cA==
X-Forwarded-Encrypted: i=1; AL+hErHoQUQdBZSf7mA2I5l8xGhAD4xUNRjzfBkO0PSliBXB0Qza46BAM0mmyHnGmYVjyFeOb5yS+cXKz+FxRkL5@vger.kernel.org
X-Gm-Message-State: AB4q+uH9MchVvyRV5/4O//4jJ5nmt29X1z1wOwfAjcE8DCDPdFbPd5oH
	Tn4MHklABNA9Az3B7NpG76hbwvp/J7j3LCl8mYcfH5Lg/tFY+0EMLKeM5T/iAoKwLRW3C8+I3tP
	roUSp/WxKTtUXZwA9vdQze2baUF2t7G/Y/EJnJcOpR90LSnXqLUi3Wfmox30a152Iy5YFIB928N
	Wtlt2CfzaQ2ZrkxZvttneQDLGxZZ2vNkTYMfDjKTHgzyKci4S7+K0=
X-Gm-Gg: AZFdTZccCI9opmdT4nWDqXKyY346KHnlt2NGamIepFOclYd4eWSwZx2xaqSvcGw1SkG
	uVpbow8oQYF0GSunPlBB4njIxymKT4y3sppsvPYpK9e9WQDKuR3Gn70uUjLxKaLfG+T7TgZwYTs
	ZUZUNH1VIwOZYE/EksBpwyCVd+Eri7yNaQ4zWRfzh4uO2RylfJlTdZ7R8Y5LM55b165Pk2N0zDm
	o+ddgg3a2ikkds5C+2oxg==
X-Received: by 2002:a05:6870:8193:b0:4c5:badd:8846 with SMTP id 586e51a60fabf-4f5132bf5d0mr1739029fac.20.1796825086830;
        Wed, 09 Dec 2026 06:04:46 -0800 (PST)
X-Received: by 2002:a05:6870:8193:b0:4c5:badd:8846 with SMTP id
 586e51a60fabf-4f5132bf5d0mr1738993fac.20.1796825086367; Wed, 09 Dec 2026
 06:04:46 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203143807.7404-1-tvrtko.ursulin@igalia.com> <c7791206-5bc0-469d-802f-377c4721be8b@igalia.com>
In-Reply-To: <c7791206-5bc0-469d-802f-377c4721be8b@igalia.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 06:04:35 -0800
X-Gm-Features: Aa3M54oDMB7bx8oGTSrNStqXvO9V4jTA4hGGby2auVg474Ue7SsFaZG5B35PlHc
Message-ID: <CACSVV02YGRzEEnvz7Njp8gp8cAeCVHS+hLWUs9cnFXbK9TkvHw@mail.gmail.com>
Subject: Re: [PATCH] drm/msm: Check drm_sched_entity_init() return value
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com,
        Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
        freedreno@lists.freedesktop.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: NdKmxKPhaCfUW_IyetXrNfLhyiRsxlX7
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b195fff cx=c_pps
 a=Z3eh007fzM5o9awBa1HkYQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=V2sgnzSHAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=e5mUnYsNAAAA:8 a=Je2FYa6uP1TudNYl2HUA:9 a=QEXdDO2ut3YA:10
 a=eBU8X_Hb5SQ8N-bgNfv4:22 a=Z31ocT7rh6aUJxSkT1EX:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX6+oZo1aN64AV
 89Hke8gQExGAyAL1q2QRSPAj+o7mRQOw7aFzPA/eV8XZJ6/5cHLqJg/Uw1U3+K/8nHEexW+VRgY
 RbiVjjhT08nYfxyLeRwQrSemyWyywRzbCYUAlI5NcpQQKvgjAekEswhj5gVSZmryhKLMD1pz9aF
 CXlXWUSEY3fe6n32NmU1MRYCSz5rNp+QIIkgEO4FcsIidZEsA9kTk5QOsEguZ0V+fMbnG5R/NRm
 clpBWUl/Tx18UCNlB+fDD5xGFXwSrxjfOYSXyuIOGOtbpqRzCJpTFmjp38mEQ3oIBMVs85qr5ff
 0Er+ODcuxXF5KJCaM/M/zum4p5zRYEP8+2UjHqiScTisFsba0uTuWGe8vVhFFrzLeVkgCmAmvOY
 sdDJItcOhuA/RWggn2dmKgIFm5BJZAJtjm7ICqpfS0cFYQMert1GJVsciN5CxIV5jKkTvuVR5xF
 aDUySaqrmCPU4m+8VYw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX+Y09n8gA5Ybe
 z4sITVqEAmeE72HhZoJAw3Il4MtgZ4ERfZWLtPMVPIiJobmAmKc6QEjzQEsIs/odxCkxNl+hgeV
 88pUSinbA/uI73U9JTJIg7mTrPDlDxI=
X-Proofpoint-GUID: NdKmxKPhaCfUW_IyetXrNfLhyiRsxlX7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090052

On Wed, Dec 9, 2026 at 1:34=E2=80=AFAM Tvrtko Ursulin <tvrtko.ursulin@igali=
a.com> wrote:
>
>
> Gentle reminder if anyone on the msm side would be able to give this fix
> a smoke test and r-b.
>
> Thanks,
>
> Tvrtko
>
> On 03/12/2026 14:38, Tvrtko Ursulin wrote:
> > Check drm_sched_entity_init() return value since ever since commit
> > fd177135f0e6 ("drm/sched: Account entity GPU time")
> > drm_sched_entity_init() can fail with -ENOMEM regardless of the sanity =
of
> > the input parameters.
> >
> > Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> > Fixes: fd177135f0e6 ("drm/sched: Account entity GPU time")
> > Cc: Rob Clark <robin.clark@oss.qualcomm.com>
> > Cc: Dmitry Baryshkov <lumag@kernel.org>
> > Cc: linux-arm-msm@vger.kernel.org
> > Cc: freedreno@lists.freedesktop.org
> > Cc: <stable@vger.kernel.org> # v7.2+

Reviewed-by: Rob Clark <rob.clark@oss.qualcomm.com>

> > ---
> > Compile tested only.
> > ---
> >   drivers/gpu/drm/msm/msm_submitqueue.c | 9 +++++++--
> >   1 file changed, 7 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/msm/msm_submitqueue.c b/drivers/gpu/drm/ms=
m/msm_submitqueue.c
> > index 8d550d281704..16852cf0c081 100644
> > --- a/drivers/gpu/drm/msm/msm_submitqueue.c
> > +++ b/drivers/gpu/drm/msm/msm_submitqueue.c
> > @@ -227,8 +227,13 @@ int msm_submitqueue_create(struct drm_device *drm,=
 struct msm_context *ctx,
> >
> >               queue->entity =3D &queue->_vm_bind_entity[0];
> >
> > -             drm_sched_entity_init(queue->entity, DRM_SCHED_PRIORITY_K=
ERNEL,
> > -                                   &sched, 1, NULL);
> > +             ret =3D drm_sched_entity_init(queue->entity,
> > +                                         DRM_SCHED_PRIORITY_KERNEL,
> > +                                         &sched, 1, NULL);
> > +             if (ret) {
> > +                     kfree(queue);
> > +                     return ret;
> > +             }
> >       } else {
> >               queue->ring_nr =3D ring_nr;
> >
>
