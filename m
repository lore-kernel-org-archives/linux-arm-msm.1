Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797447235;
	b=irdiVJBPKTaO4HMdw0cNJx5sXcQBIXDMYvEtPX4h4eEMcRM0TvY4ZCJLFt+/YGLG67Z/
	 VVxU8tQMA5Zee/kUwnazuCeKtHuoDHIe2o3VUZ9oVP+0KRlyUgiR/FVzsHsRIBy1XQ7OV
	 zyNSnVHXBDX82lo7XDKEPJy9vSsclGnc9XevCG+trFTcQ4f2pQZ75Sm4q9X/MaCQHhzZ+
	 UjQrgqcufFpPFxup7txrPeWed+TSNxfTpwrfFrC0hrLROZnF79WNfl7vNV0Qtit+ru81P
	 4YNp/4p1EWPHVXwvvH/RzBqs4rKHLBIpWfmNfv/64YFRVEvTllM/0NnyUzpnurHdPGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ky4/+G1jI4GCVMXk8qGuRt2WKcCf8V0QRnP7qTO7K+s=;
	b=O99OZq9UH5yf06vSPPnUnFdnalfZJzmRdIqZyjnLDdC4xNkKDgSjaTCewJK4EjgyYdqc
	 fQ6ZsfpnRmXrcTPJvbKQiCAVYDADPCxH2ohi5sHNUA9DEVpw5UFKncetEGkcDpeezpl3U
	 NhUSOmh6MI9mRgSZQvceJcGDEmlGUMUNIjJ0qIaEcaFQ7JdZEfgxJV3/kkkep+HDLsn4D
	 /Y/3wc3+OFW5M0IGj/uZMUkPSSbacyXLVmL4J/2FB4KopKoGEPCztFK8VHovpkjB0BXpZ
	 J0Re5n9HPI6yJU7Wh3fXk4+bQKaTohkKV5isJpZMupNW6K44hU8lTJOqgRAuBLuY9IA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KBUPRVMx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E48606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 18:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E48606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KBUPRVMx
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0d6a9e664so2023545ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:53:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797447234; cv=none;
        d=google.com; s=arc-20260327;
        b=YD2P5QffInI5ZjSal4ojeEmpNsUk4Lud1YJZ4Mn+PHq1sVMO4vIWAOUkSm9sy7EihD
         9HwUjzhUlduf36KU83cdtRF2uRaDxpgOqg5FIEHDbAY6I9Nwsa6G85k28BldshRXUpkX
         KJPvoVTl2rI9mQJT+ofOPp9KIs+BQbW51T/RZHXkt2uguF2al36YB//SpCO4PoYUlGwv
         XHrVfnRmlOblW8OBKIx2keyeokiXlyJeA6Mp/K5dFDgZCJHk35Q7lPWHSTap44Dxn1qr
         H+0oRgTD5TJEeOInEHDDKI9A1S99OTquxm4Yf52nl1Kv8KM9DuezUXhMDsIiDoKlk7bJ
         Fp/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ky4/+G1jI4GCVMXk8qGuRt2WKcCf8V0QRnP7qTO7K+s=;
        fh=IGMioGRdPmvx9kUUqxZuHvbnD4J87EDNjubGUb1Kkaw=;
        b=hXVe5DZcmFlnLqV74mbkubUY7BrGhjTibydV/2EO2RtVYjAtDNEC3/XnughaAbF8c1
         9fywU887jtiPDkP+yETD0Fy5j8q5IRr0YHf0Rk5+3gwVKZnURF+6GzCaJmmWkLuQX8Lc
         f9v5XlmLqfCB+UqIA32qyc/T3ROmHY9HEs/SGDDTjogU4N1OsIGudqRliEKtK85RBd9p
         r0yD6XvQsb7lpi64Edb4DRIAs9I6LaNy43ha4bAvyauws8qXFBGtRo+ARGgzKzmafScE
         Q351fvhsngD/hygdNIu8Nw2yi23VG4UQ3lwtLhelm65y2RD8Qa/6ZO/pVB9GPQt6/Pe/
         rRTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447234; x=1798052034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ky4/+G1jI4GCVMXk8qGuRt2WKcCf8V0QRnP7qTO7K+s=;
        b=KBUPRVMxyEBCWOQmJVgBU7nRuiEhraMCjZTg9IHMVDW0wPfMHL4jf13k6L7yw0V4FU
         qn5Aw+RNNSG9IlMzIVmbDeNMklmGDXEVgiHkwI5jdD9XLfpsych6A3mF9rPRyC7Z51tc
         VulNdMJATyhu0W9Wcf9zHAWc2bY6ziSPVJXDAqamiA4YaLc6mSwgddr19JVpm0OG0Iv7
         re7fYcrHobjOeQUdECt5Q6zVolzMBn0UagU1SnehpEoKOvEabNZHot6/j7r/h9bfSVDl
         z05rPMxgltKS+9pbmD/fApBHUyYlaSuuY+cMQotb0aDoelM6HjTtHXpRWmk8/VJ/DxcQ
         //CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447234; x=1798052034;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ky4/+G1jI4GCVMXk8qGuRt2WKcCf8V0QRnP7qTO7K+s=;
        b=AYCuuJkEy0DenK3yKbZq2A/8MlxCDPUkQIHz3JMAx6lA7qziKPlgjegtEFnSYWYWI8
         W740J6bRrgP4JWkdy4LoZP5WKUn44+T+KrXUwx2dbeToC3gNg040eXzQc9XRrqw11Zc5
         mFOkc235oD+Bo/rgTB97y5qSCINUSCVWOC8TxiwMqyP9WvmxCXwiT7quM1AhzLYhmS+X
         CJCaqX/5ki6gm20563qDieywxkQW3dprUHdt80vCUFu7tIsA3lljxdJLDHhdRdm9LlMk
         xSxTWFWJ1ifYfE++ZpBUKDJB4bropnRFFVj/X2M0trGyb3bGgMNgKyixGp/LC1Li+8y3
         IAdw==
X-Forwarded-Encrypted: i=1; AL+hErEvVM1Nip4idHpuopAeE5QqpvYlm0Bo0mVjxUSzW/rse3QL96nt29PudVO2Kl00HpkF0Rn1T1mzyLi/Ve3a@vger.kernel.org
X-Gm-Message-State: AB4q+uF11QOsa5bCki/SbNClh4UL4jRtJXB1eFsmxDGuIFHhq4hA7XCM
	kMcOybgU57a5p5n8knVl/fptdDRPPgQTVjlomRSfWl+lCzIweyP3q4GrbwOIRnLnsjQwbHuuGfp
	4kYoVKHxUZ/jsiipLKvjFtAEAI+tq1KI=
X-Gm-Gg: AZFdTZcoB5Cb4XN7A+zsMlnhRWn54vpCfSg3WT4fZiJf9GjTUGzXPiqdD7h3KXxoXmd
	XfWAGK2iXLTj3G0BbfxB9RwgKdr5lGTXBkmcQNFrd3QEdSXj/RDHdFlq81L/tugKHA4WpPA7nTc
	U+tcR5g4MnAEfs77LSqgy5vGrilVAu1IqFiyhs0njkwlSjQ7saJaDSbxdC5i2iI9nPo2jzK+qsk
	8FnBoL1u27ZPsqTNKKCST2y2xTPihW1J09f4+wm9iD+Bxzm9PpyjR8nt+9pimLRkXJFh5Qbx/OS
	P3Qb53/xIr0jLUGIk3NUPK4C9XqFEa5WPAZ17p03AVD/1MRUEVIo4W+VebONpOk4KdwCjNPO55l
	ZmqocHBWhR01B4Ba893DiBfTN6fmNqpptsEdClklUjtP7s98lwPX5eUqhCQsBZ1aFu4y1CQQNRN
	uYfHxqyYLscRVuCBY=
X-Received: by 2002:a17:902:ec86:b0:2ef:c13f:5e78 with SMTP id
 d9443c01a7336-2f51f32f0aemr53794885ad.4.1797447234336; Wed, 16 Dec 2026
 10:53:54 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com>
 <20261216-b4-msm-gmem-base-a7xx-v2-2-2e079d2b7264@gmail.com> <CACSVV03WotXsHoFieX2+D1r1D0G78ZZDL0o2kPgqDA7_QbAwsA@mail.gmail.com>
In-Reply-To: <CACSVV03WotXsHoFieX2+D1r1D0G78ZZDL0o2kPgqDA7_QbAwsA@mail.gmail.com>
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 16 Dec 2026 13:53:42 -0500
X-Gm-Features: Aa3M54pNrf2uFf-TuGvWgck7cA_jdR7F6kEb-Szxx0DLGNIyr5S5nkNE0soQYuI
Message-ID: <CACu1E7F2ALMU99THg_Z77jSibLXgf9tcg=RPJFH8tRHFHyWrfQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2
To: rob.clark@oss.qualcomm.com
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>, 
	Akhil P Oommen <akhilpo@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Marijn Suijten <marijn.suijten@somainline.org>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, linux-arm-msm@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:20=E2=80=AFPM Rob Clark <rob.clark@oss.qualcomm.c=
om> wrote:
>
> On Wed, Dec 16, 2026 at 9:57=E2=80=AFAM Connor Abbott <cwabbott0@gmail.co=
m> wrote:
> >
> > We can't fix the existing MSM_PARAM_GMEM_BASE since old userspace
> > accidentally relies on us returning the wrong value on some a7xx GPUs.
> > Instead we have to create a new parameter and migrate everything over t=
o
> > it. However we can fix MSM_PARAM_GMEM_BASE to use the single source of
> > truth for GPUs where Mesa doesn't rely on it being broken.
> >
> > Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
> > ---
> >  drivers/gpu/drm/msm/adreno/adreno_gpu.c | 15 +++++++++++++--
> >  include/uapi/drm/msm_drm.h              |  1 +
> >  2 files changed, 14 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/=
msm/adreno/adreno_gpu.c
> > index 2c0f4d4dad91..9e31cb88f2b9 100644
> > --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> > +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> > @@ -383,12 +383,23 @@ int adreno_get_param(struct msm_gpu *gpu, struct =
msm_context *ctx,
> >                 *value =3D adreno_gpu->gmem;
> >                 return 0;
> >         case MSM_PARAM_GMEM_BASE:
> > +               /*
> > +                * This is wrong! However it is kept for backwards
> > +                * compatibility with (broken) old userspace. Older Mes=
a relies
> > +                * on this being 0 for ADRENO_6XX_GEN3 up to A7xx, but =
the
> > +                * actual value is non-zero for some A7xx. It still rel=
ies on
> > +                * it being correct up on A6XX_GEN1 through A6XX_GEN2, =
so still
> > +                * return the correct value there.
> > +                */
> >                 if (adreno_gpu->info->family >=3D ADRENO_8XX_GEN1)
> > -                       *value =3D SZ_64M;
> > +                       *value =3D adreno_gpu->gmem_base;
> >                 else if (adreno_gpu->info->family >=3D ADRENO_6XX_GEN3)
> >                         *value =3D 0;
> >                 else
> > -                       *value =3D 0x100000;
> > +                       *value =3D adreno_gpu->gmem_base;
> > +               return 0;
> > +       case MSM_PARAM_GMEM_BASE_V2:
> > +               *value =3D adreno_gpu->gmem_base;
> >                 return 0;
> >         case MSM_PARAM_CHIP_ID:
> >                 *value =3D adreno_gpu->chip_id;
> > diff --git a/include/uapi/drm/msm_drm.h b/include/uapi/drm/msm_drm.h
> > index 3d363f12f66a..d48db0f5085b 100644
> > --- a/include/uapi/drm/msm_drm.h
> > +++ b/include/uapi/drm/msm_drm.h
> > @@ -118,6 +118,7 @@ struct drm_msm_timespec {
> >   */
> >  #define MSM_PARAM_EN_VM_BIND 0x16  /* WO, once */
> >  #define MSM_PARAM_AQE       0x17  /* RO */
> > +#define MSM_PARAM_GMEM_BASE_V2 0x18 /* RO */
>
> So, the primary important thing for uabi is the abi part.. meaning it
> isn't unpossible to rename things (with or without backwards compat
> #define) if that makes things clearer.  Like SAMPLER_BASE vs UCHE_BASE
> or something along those lines.
>
> BR,
> -R

Hmm, we already made it return the correct value on A8xx (where it was
safe to change it) so I don't think we could call it SAMPLER_BASE
anymore. Maybe UCHE_BASE_LEGACY?

Connor

>
> >
> >  /* For backwards compat.  The original support for preemption was base=
d on
> >   * a single ring per priority level so # of priority levels equals the=
 #
> >
> > --
> > 2.55.0
> >
