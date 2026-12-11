Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797017444;
	b=RWsCVPyyunmMGN/5SANr91uPe86HwRJCBPGopIQSNh0fXMWiLex/N28P4mnxtpVIBupa
	 mfe3SEyiqZo3XqcQLARTv5slltNEffc743v/+AgxtZjLgwo6bp9gY2lBbeqmDyXINS5ZX
	 CjlrP43ootTRUK1VALNDp3OOii6gAllnqJiHiTHCsB5TVPoDzQ5du/sWN52BxbpNtDiDo
	 +Ia51ULZG2ikA3tyRiDf9bMfdfrQ8d0LyQCDtJtoJQe1p1QsTtdDFqmPe/hNdHCXmJMKt
	 4oMJq5FggYhTcEYb44a6SG7DxKFllJCJiVDgAtV5YnWNZKfVpXwiG2AOZg09lhPcobw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017444;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5zl52JgEZyc9WL4zpwgdX1UWgsjm80JPLyb7dMa2JhE=;
	b=PAniJQ+HnOJB8FUyIpg1Diur26kI/chNRTYm1Z8e5LMp43DJbrlien3OJvGWXplOAzJ6
	 LND6/5gCl+16DPm2wxXG2ahElWc+RVPgbt5YD++pvqEkUqjrZ80N1c3CqY8uzy87Tpo4R
	 jvmYCtUwSASDbNtH+bvHPQzFgkJ9HT0Z693UNMq8TUITPcfAdKAYVXsBAIWtKhmC7sDCZ
	 p2QOiOhF3BzvDVZV67znSlY/Kjv8yQGjO6hL5PcB10CXZftefMkYxoKP6DDC5LwVNCQgm
	 8/6FoVwWU07A06rCCVslD7VbgvbuHeOLynwo44gxqaV9EwZuohj6cTe7/rLvYKNPptA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fauKsIoJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Zh/UEcsv";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381DE606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 19:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 381DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fauKsIoJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zh/UEcsv
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4RID2013810
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 19:30:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=5zl52JgEZyc9WL4zpwgdX1UWgsjm80JPLyb7dMa2JhE=; b=fa
	uKsIoJuhhT+Hn5xfEoakcUBymhffJwfBwm4vTPt5j9/rxQYDfC9rO8hsHU6FMc/N
	KdqX7Aeer+4OXze2Gs343iFtXCgZiCcPk26Rl2XGgyxmFw0KUP9jho9aeiYkUBMd
	NiMaPrTJcQMm1sqrY8GMVzm1vr51XOXqFTKKvBAIVsl+rWNf7DSkXMqMMGE9orDh
	7cWshH3VQXANa/cAxhLioEtoRREIDr2nNx8FAsjWn4YWeQi1WjTYHL0yaemGfdM7
	Q1Nq6HDKPa6hZD7c9ssiSbRwj+CfWN+AYY4UvB9/odTaXgRM7acGufTx4jrUi9pG
	TaKaG3DXn4wBZCJRv5Dg==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8nrj17-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 19:30:43 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-863a494dddaso1279413a34.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:30:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797017442; cv=none;
        d=google.com; s=arc-20260327;
        b=MRG9sq+l6OPsUvXuIlwjjypNzlDPbdFJ3VlO7R7///Uq9vndybGYbaWspete+yjrO9
         +JyvjQ4W5rgsZciwopF35TrEERyQqC0hg1tU7ncN8YlfXA4m8daSaKFXy2tuSgNXf6fC
         a6SL/3UEHC4Jy9wiKDFMAA3AEwISb5dX23qc8OBS4fkDM8wRjUiO3USCUHTWBa1Hzg+/
         TPcVwzApaaj17Kjo0fD5VJLZ/QoykFfVLIAPclGjD6aHYGpZ4dXLfnxl/dnXe+frXjDG
         KHlWs2fc1xKtcfXFgWkqAbAmmSUru1Qgkjjd7SfWx5ONShHloYzqmdgzHdWpzt5eu1UH
         IAZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=5zl52JgEZyc9WL4zpwgdX1UWgsjm80JPLyb7dMa2JhE=;
        fh=Ga8NqYOardWkHkl5bChx2u0lEjX0p1PcaNAFyYmumfk=;
        b=As6krO5E9SxmDKT6bclCP57Fx8hcKHjxJLKtcO9Bp6FK7TyJklgeDnLxdSWP47H7iC
         g3aTrnL6V15s2uDQ8aHmmM8jApv74njybOeWYftajtq7lFBo8D3Xi7mBMzbb7pLeEQGs
         Y7SVs1k8QS9tarmwbq6MFz6EoXFxXB+ZnTwmeQ2YtTbNeVfBSVzq3D+idbCaGrq4MAh4
         q0uYs32WFiRN7RVoecR2A6+inCQ7QATkjmeKzgjuSPj8uw/Ljl1wYkv1Ip35weKUGno6
         SdjN6rIR5jZOz+BK8swL5dquBOqH/hvJFzQ20SPlB7Umzi03da+OCgyeVRf54MPrB5TU
         uSDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797017442; x=1797622242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5zl52JgEZyc9WL4zpwgdX1UWgsjm80JPLyb7dMa2JhE=;
        b=Zh/UEcsv/FcVtlg5KXye+o44yzagTBn6SNCsX1iwo7jB3oDtPlUbAuvDGUvlL5GhJF
         zpncZkoNS2CckRRxZCQ7IU/tSwd+6ZxIGFHhy9UU8FRTYP7kzMqmW3LugHYqHht/yFlh
         8JTM+zkc2yaw1LwCs/taF8grH0tcFfrL7OTwAfKG4LHxPAbyHP0/ip0gjTVP0WefBcdg
         MuqcyQTe3VFuBZ98UOZbAcHaL1U6daf6Vo3rO85RSa3nQUlMWTz1JWKDuArl94Gy2cQ7
         IE2yi5rZkf+mn4RSjNzxT23/n+w1air8Zo24L8iTNwTttiVSBI7tFZYF8CFqStN7pW+v
         fW3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017442; x=1797622242;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5zl52JgEZyc9WL4zpwgdX1UWgsjm80JPLyb7dMa2JhE=;
        b=uKKN7Ptqr3l5CS1Raroe0xBDWMSBRnpJ1vf3EgsIDjwiG8jpnpZhD1Isk4vcN4DT2f
         Qgmn4JctjrUexNVq2LjM1MJ1kwDxdMoLXGkoxPGKmuZUz08sHJrO2JoOjMpfQ5cUA5fy
         j76s8Q4GkMkHe46gHvQcqBqyM5rtU3qy/tJiE3XGtZ1VJJ30gzOPAULkUgbPTqbGT726
         dFLE+/4437NQo6uM/0lpRNN95fYVZdv+8pBjMUOixSW+9WHDpw5N6h86pjiMnXuwlcVq
         xIm7x/ImKkGkqHhMrheS9XG8upwgeuSNofajg3KhpaBlUlqdtksjZptWvEZ6Wrdytg88
         C9XA==
X-Forwarded-Encrypted: i=1; AL+hErEHw160NRRM1T4j4kEOsGbA/ql1FbJ5LPRAwrUSTeEqNcgPWwd1wdJ0gZUCv141poGWPfobbweTxjcXNYFb@vger.kernel.org
X-Gm-Message-State: APuU4Z+kPo4RrcujwhEKZ7mIgX+svdw88I5OW1jt2e0hKR4l3QqVJ5H6
	5iel0KIXpU0hSxUXSH37dtqFHINzptnax1GAsySHYEPIl0e/tQQUW1j48YOUYLmt4wLB8sXETkK
	E1nowfih0jSoBRFkFHPCNnyfawa+M6lTcBpyfeYDMQ9pRlu1xBXRJQVoVCwF3kyfKa24DHd+fx3
	qLnvaTWMmBGf48OLBpkXYKhNxwUgjOKkP+1BbP1gwfLdI=
X-Gm-Gg: AZFdTZf48ztA3UCG9uAUmupMVqyLOgvUcDQOQvSS/73dbkbIvB4CrSD67LeHBAw8Gj8
	mLg2rVyb2ZRUX1Wc3Rt7aOzDt15IP7oQXiKJBcLU20Ay0SWdsYUSpRqNPmw6LJv+q+KR+uKB9lr
	G4UhJAEG8Q3472sJ702T56hfIWTbXTqQe6uEPA2/+DXdM8PnsVzchLPfRk9gRvGoYQwVGBMEnk4
	rLyK7fD+wfUYqoGK7gihw==
X-Received: by 2002:a05:6830:b14:b0:863:2172:f909 with SMTP id 46e09a7af769-8646c4d31abmr161255a34.8.1797017442460;
        Fri, 11 Dec 2026 11:30:42 -0800 (PST)
X-Received: by 2002:a05:6830:b14:b0:863:2172:f909 with SMTP id
 46e09a7af769-8646c4d31abmr161219a34.8.1797017442029; Fri, 11 Dec 2026
 11:30:42 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
 <20261210234218.19900-8-robin.clark@oss.qualcomm.com> <179701409081.429129.9574095716960453780.b4-review@b4>
In-Reply-To: <179701409081.429129.9574095716960453780.b4-review@b4>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:30:30 -0800
X-Gm-Features: Aa3M54pJPuig7Gi1j1w8t4aAgP97dVlZQz6DZvi7Z0WvdcPvLcPKm8gvKFtZZY0
Message-ID: <CACSVV03_8kzmOPwzETsuCdf6hJW3tPLaDv_toYz6ffU73uuA3Q@mail.gmail.com>
Subject: Re: [PATCH v3 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
To: Daniel Almeida <daniel.almeida@kernel.org>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfX1bBp4VG6tx7I
 CNEpo+bhTRGv8SmAYbKqOjyFBD9OJJ+gP0w2Do9QoNg1Et/Jbz/fQd+BIbF9ZYRhekF2lNnqza8
 IrwBJyXlEjGnOhME5Uz/vVyRywWroQA=
X-Authority-Analysis: v=2.4 cv=L5+I0OT8 c=1 sm=1 tr=0 ts=6b1c4f63 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=zz7IP2W6e504lQ5nlzsA:9 a=QEXdDO2ut3YA:10 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-GUID: toDPei-GDvy5rspFAJVNPG-sB-o7C8tg
X-Proofpoint-ORIG-GUID: toDPei-GDvy5rspFAJVNPG-sB-o7C8tg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfXy9tKW5HNUIea
 4boQAR8U9fteCEV6e1HVd7E/fE5ylGchh6sfNwcR8EOfvW4mY/jzpkoCbBuA4jQ2BSGeh0e6RZ5
 d8CxPnBJ26+6mAJZpVAXVTtOYmY71TGbsOUKVjh42Y15K4Y+jC4PbB4ZNWdqKOiJLeYF4qGjTR8
 qOPwuq0zzhYeS70WFbHwNgvGanS/LqLMFQ/UnRNVB1b58ia374o7YCzK80hDQLY6lDFdIJb8yp+
 IngPKQ7sgs9/LvhuLdGPP0QgUvXd9IbVCNX3wP/86XWiQS8H2R9L/Tc3jLX/5nZfWwIYFqUfhJn
 MGxK2xw1kx+Xz8hH5hzydgBKfUkOfd0aXMlfJg9IvNPwoH9LP2+Z9KVzSCSyCoVLEPU0kgu0XxN
 JKypQo1sO0fbqn5KgvRV4iQ9U8Yp20RG20pxTeQlpGj9gD4WDUU9DYf4itMyH4hl4+LfDyc+zI0
 jEBiGEK/B6Cia4n+IOw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110077

On Fri, Dec 11, 2026 at 10:35=E2=80=AFAM Daniel Almeida
<daniel.almeida@kernel.org> wrote:
>
> On Thu, 10 Dec 2026 15:42:14 -0800, Rob Clark <robin.clark@oss.qualcomm.c=
om> wrote:
> > diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
> > index 30b0c7a5f7279..aed0b3cfdb63f 100644
> > --- a/drivers/gpu/drm/drm_prime.c
> > +++ b/drivers/gpu/drm/drm_prime.c
> > @@ -347,14 +343,10 @@ int drm_gem_prime_fd_to_handle(struct drm_device =
*dev,
> >        * to detach.. which seems ok..
> >        */
> >       drm_gem_handle_delete(file_priv, *handle);
>
> The bot seems to be correct here.

Yeah, I've got a v3 (not sent yet) that deals with this.. but
re-arranges this fxn a bit more (splitting out a helper for the
prime.lock part).

BR,
-R
