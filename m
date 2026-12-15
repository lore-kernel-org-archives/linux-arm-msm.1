Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344532;
	b=uJh8zZtSgzGC4C/xefpJyzqbG6VkzSpw8TLhE1lDLI48H48AgOp7wgih8l3DJXJlScNE
	 KawQSFcqWF9X1dOKhW6CUwAjglscz3+WtNuASJpamfHQ0ye0VVXKHv28Li3Y3h3VQNZJa
	 SSY8SnS5lQxk+9xOLOmTxzbYSans5PBTBSqJWrPhRc5k6vhJHyOo6oV1dx6kf4WYO4gN5
	 fVIcj81pEHuL2LIbRiqF1PwqSAFC2buL6QjA909KVAv/xGK5zfclT7DuHilAtvf2IhXNY
	 6qN5aq7cWPvfm9C7a/5yb/BoUrhrAJLG0uTPmSOOz5TIJLqKtjqPgc8qa1MqnMja3Vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344532;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uAehpa1QpboR46Ep+wFns2Ohtcl/U0IXU+l7SK/VZkg=;
	b=0wnzMdYIonGTkMwsQ3X/uFJ2+ls+9geL9ZPTzbCBEiMBkXN6vKNQDGXRVEphdVVRr9vq
	 SD8Nh6x6ekRLvwR3RGWLTLDYR/4eXbFDgzyHTFXuFV/U7YjAbK2rwgSKX9bE7ZMw5IMy+
	 y7CyuDu2b8EXTEcqiACzbUfmYxCoskvp8ryS3U1fmj5uVOLMeKc0LS/AZjamNHuxOkUDc
	 mAihVeZ7oWBXG4IUrXNAsjv8/11YE0ySIHUyp5XNDUv1V7h9/6zBCo6t7w/3/yblx8Lb7
	 /CSBUSeQZJCk0zknVs01/7Hdz9lbk/l77C1ysQmrPHPIFw/mUhC8aUVdN47GZzriGtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zrt2T711;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ThUec7Bi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6A0606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F6A0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zrt2T711;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ThUec7Bi
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1td13493819
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:22:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=uAehpa1QpboR46Ep+wFns2Ohtcl/U0IXU+l7SK/VZkg=; b=Zr
	t2T7111L4VxPmXR+GIS9ALl6lCHNxPVQiytxQtz2qj21PSPmG+kySz3wxeO/pNdf
	xXsSmNWA6mi8nbbYeoNF6jxCbCWgODoqrqBprunKZqAKnVN6kcJzU/JGzvOVAChM
	6ob05dsrehtndmCZ/VZnd21xFP52ZjShe0rXmNVqSeF9NJ5zgUKQx4C+xgKWLN4v
	VfB/VERtfN/IutNq7bBS1nqBidHsb2B/XftRR4d8kF3I+cp6ztysFGuD4xWcsT5q
	1BPzNHSGQwynzZ1VPV3zb3o143kLlWUkd8qaUFTyYv24SW46d4Alv5MNLPwV6DK6
	+9OGtdyuH6A7/qizI53A==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaauft-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:22:11 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8615cc92488so724270a34.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:22:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344530; cv=none;
        d=google.com; s=arc-20260327;
        b=iRKFCEKgdrBRfQ8dyCuUS1Pvgy7E6PIODTboGrkYn77Yu+cLWHI2tW9Znhv4fxpyJG
         brKZmkIrJja7OLMl1uWGXHm4pNmia1vXlfUrq54yH4qLC0eS1goqnTihiqUKEiicAe4Y
         ExTtbFJRVUKW2h3AqEU/LE7QFCIczlQrf6fG7wropy6xRUsA3MWTkHQMIqrErMlVcEyi
         4GR2V1UL3KsaTUwMkE/telCjGpArcGacHsAvL7BaMKK6/dE2BwuigbzWxYO1NAKymMxi
         hh9Qwek0e561QVYdijc4DQrgIzM1sEYxI2XUCLS7RzLDTJXnNwfka3zkD1oFKp/AxycI
         KV7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=uAehpa1QpboR46Ep+wFns2Ohtcl/U0IXU+l7SK/VZkg=;
        fh=XCRE3UH9fKUGBKI5o3Qz+4UAZZvEUiMMoU/LTRhoGjg=;
        b=DHDeiiGhTjuJNCxBUrp5QVgdOTkfn4bzYLQclN5g7nOMFgWJ0oc4qfHIBI6pj//RPs
         MBsBfMmhWUiVOE17gjOFctukBgKX4/rbll/UHEdd0oibdOQykKIgvXLsormUIcXgp3n2
         R/pS2JUtEX2abt4G5Zhh6aswpmeiCluF+KMU0N3FMo+3kRGZPopTxnDGyIQPOlXlTznM
         ups6DGpBdTeDAbMt+YE8S0Fp3qzr+8E4niASMMWuMn4RyZJx+5zpOUn+A0+iC6aNl+Og
         JKrdogF4zL71Pkx2gmBHncf3kN8w5xYKdXn2HxMbPSg2XZVvuZlKN9viWmuYxxmbJhDG
         sP/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797344530; x=1797949330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uAehpa1QpboR46Ep+wFns2Ohtcl/U0IXU+l7SK/VZkg=;
        b=ThUec7BiV0h5veJMomF8zoH1TJp05saWzqvb9GWEBOy3U4GDFMnao07nmVDf4YvXgG
         O+8SLkfrWDgNfHY9cJsOfs4uUf3ZlWtnAp5bACcSFsZzpvDjpzbAmtoSj0aNt/3hDiMR
         FJ7pJ4e4A+AnhzZMAJ55bonWudstCDrr9aNa6wZEHgkrDNLe/Ybw+1HPEBKFn3Tvpp3J
         jrlF2IXreSN2o9gHPKLFxo6zSpb3pdNvFGHAFwZ3XK77Xf9kFhKZKn9YkQeBmbR/VI5C
         8b9+rMBDlaMBr5+7Szkd6ojTCdsOQkyo6c9rCnBuHjlADpwuLWDbmmHRyRWF7Nx7PWNt
         ljkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344530; x=1797949330;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uAehpa1QpboR46Ep+wFns2Ohtcl/U0IXU+l7SK/VZkg=;
        b=0YIMJRoySNK0UEqy4/1Fey+RdaqPIsOMvYd+ZF550vEbHigAywtl935FOh23Or8jNA
         QJ01neQ6S7TP5+eJiqYOzkM4OCsu1pfEf30YV6F3vKB081fAAjm8mbvzd1xEM39wQLys
         xERC44pNQq0+TFU+msZnLocCdRN3mxGibQYAUwAp+1uggxm6rvPNRh0uxCver6s+5Eb3
         CkpltAF8m/QONNokvBt9NFGAcXxxV1WmKplTr3OFdirvmN0GVHIsGClK3K2mko4ydyiH
         NiR/1Rb1+TDQJXEfxSY+y02KGnT0uS6OXWU5I7JBTXUhSCwzDZ/7K7AXvaC8ckRiIblC
         l+rw==
X-Forwarded-Encrypted: i=1; AL+hErHMJzjKQFPRZ5PhoFHIYU4+xf/hqq/NzeGk+QbzU3LmypgDfh95B/RPT6z7rFvaqXsk9vZqR/ia8RKiRUuk@vger.kernel.org
X-Gm-Message-State: APuU4Z/y8Jy82kwQXdugQCY7kRPs7Juvkf9tLgv/ozH3VmXFjHoR+bNj
	rLbqk76z9m38GkdRPX8AG4ZluKwI9JcKvE847+fcDc395SNDXiU9mCIbZ4j47194zfLNVm62rDv
	eayBZZWtPXzpOy+5yKI58fiVhwxg9RHC17ry1ofc0RCyDn5hzOJHcuIGKkR1laWrdbZwgqvSHmx
	dK6Gri5Ic7eosRVgFrRUnSfGtiKTEN3nCzhJ2SSkkvO1Y=
X-Gm-Gg: AZFdTZfop9gIiHrF8l0EJkgWEvgcQh2BZbFcpCH1ZhjH5td8ijczju18N3JqZfJscAy
	JG4SI0TBSz3m5Z4TGXH6UU9FWef4SrQXpsETMuhm/a3LY5IJTuzI5how30WZnrUrZaTUudfm46k
	WlADLPStQYHm9QOfilMWdXD28CeWjbasIAGBOaIhm9Vtmvd5BJ1tiuo9b2jsgmfBvUhmSc/BBXc
	VV15qr15QbFScm/QBhkZQ==
X-Received: by 2002:a4a:ee06:0:b0:713:da3b:938f with SMTP id 006d021491bc7-71dfa1ed47cmr1886991eaf.50.1797344530236;
        Tue, 15 Dec 2026 06:22:10 -0800 (PST)
X-Received: by 2002:a4a:ee06:0:b0:713:da3b:938f with SMTP id
 006d021491bc7-71dfa1ed47cmr1886963eaf.50.1797344529770; Tue, 15 Dec 2026
 06:22:09 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
 <20261214201546.1569466-8-robin.clark@oss.qualcomm.com> <c34914fe-3fdc-47d5-bc0a-10592da4d6c0@amd.com>
In-Reply-To: <c34914fe-3fdc-47d5-bc0a-10592da4d6c0@amd.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 06:21:58 -0800
X-Gm-Features: Aa3M54qvKIAyJqDH_dKSMpWHQPj8zT-eVH87OKefmPgNtQqn5R8HoIqq6TgrZcU
Message-ID: <CACSVV02fhJ7ZnZfiGXv2SVOgX3sihWAxd3KupgJNNq7Ed1kyog@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        open list <linux-kernel@vger.kernel.org>,
        "open list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b" <linux-media@vger.kernel.org>,
        "moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b" <linaro-mm-sig@lists.linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NyBTYWx0ZWRfX1XwE0gR9aHzG
 zzH7lG7FWNatvmd7l8jTu7W7rD/Bre42wCH+xj9Ipy3xav0KtG+lUPU2hDEqXspRrhHrz75wHiB
 yosq8dr4InLk9EZDtWX1I3uT3rw54Vk=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b214d13 cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=o6jUfncv-RF5gkFFKYIA:9 a=QEXdDO2ut3YA:10 a=eYe2g0i6gJ5uXG_o6N4q:22
X-Proofpoint-ORIG-GUID: iJ99dwpcZ-e9JQzuP-IIdmcIhbOXacfy
X-Proofpoint-GUID: iJ99dwpcZ-e9JQzuP-IIdmcIhbOXacfy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NyBTYWx0ZWRfX7qJfr5Uk7asx
 1bkGD/VknqrVkCi1Yl+v59XFrPMRBGkf37svJsDZBH62WjlSIIrmbBZuntNXwJLMUpB447+5jYz
 zqfiQu0R0a/J/AiKJuUB5DGFCncWu9JLNvTu+2MHFr/qLj8WC/62mk1waQMC0A4FVHZwnw5120n
 ynFpOSLOk15roOwAWGSlzR5LHnJQe8s7n8Rev5fX+SkmZ15OBkKbI5yWxqhSV3mLHV29SqsqgRz
 9m+3GCpTQs01eG5yqkd48fPIDmF9b4R1iF/T6wl8QSRsgYmEkc8Vzv+tg2w1q2Wf2ximws2wQUV
 VfsfNzp5493NL9pzFY6XbmmCFaHtceGoqcnFAKFKuMLTBMZgLL+vsjua8sV5VYYB1rNU1eUc7CL
 EEpc4/r+1t+MXPRceYRQ+aFAZFdCnoAor066h54PgcqyjyEphbLpfJ7YrK/xxQaS6TmHke4rwvJ
 JZDe7iulPIdwVqdwi5A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150057

On Tue, Dec 15, 2026 at 1:46=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
>
>
> On 12/14/26 21:15, Rob Clark wrote:
> > Re-work drm_gem_prime_fd_to_handle() to utilize cleanup helpers.  Part
> > of the function is split out into a helper called under scoped_guard of
> > the prime.lock to keep things tidy.
> >
> > Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> > ---
> >  drivers/gpu/drm/drm_prime.c | 95 +++++++++++++++++--------------------
> >  1 file changed, 44 insertions(+), 51 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
> > index aee587c78ce2..2ef041129337 100644
> > --- a/drivers/gpu/drm/drm_prime.c
> > +++ b/drivers/gpu/drm/drm_prime.c
> > @@ -275,6 +275,34 @@ void drm_gem_dmabuf_release(struct dma_buf *dma_bu=
f)
> >  }
> >  EXPORT_SYMBOL(drm_gem_dmabuf_release);
> >
> > +static int dmabuf_to_handle_locked(struct drm_device *dev, struct drm_=
file *file_priv,
>
> Please no dmabuf_ name prefix even if it is just a static function.
>
> I'm also wondering why this gets its own function?

Split out just to avoid indenting everything in the scoped_guard()..
but I could do that instead if preferred.  Otherwise, open to
suggestions on the name, it isn't the best name but I had to pick
something.

BR,
-R

> Regards,
> Christian.
>
> > +                                struct dma_buf *dma_buf, uint32_t *han=
dle)
> > +{
> > +     struct drm_gem_object *obj __free(drm_gem_put) =3D NULL;
> > +
> > +     WARN_ON(!mutex_is_locked(&file_priv->prime.lock));
> > +
> > +     mutex_lock(&dev->object_name_lock);
> > +     if (dev->driver->gem_prime_import)
> > +             obj =3D dev->driver->gem_prime_import(dev, dma_buf);
> > +     else
> > +             obj =3D drm_gem_prime_import(dev, dma_buf);
> > +     if (IS_ERR(obj)) {
> > +             mutex_unlock(&dev->object_name_lock);
> > +             return PTR_ERR(obj);
> > +     }
> > +
> > +     if (obj->dma_buf) {
> > +             WARN_ON(obj->dma_buf !=3D dma_buf);
> > +     } else {
> > +             obj->dma_buf =3D dma_buf;
> > +             get_dma_buf(dma_buf);
> > +     }
> > +
> > +     /* _handle_create_tail unconditionally unlocks dev->object_name_l=
ock. */
> > +     return drm_gem_handle_create_tail(file_priv, obj, handle);
> > +}
> > +
> >  /**
> >   * drm_gem_prime_fd_to_handle - PRIME import function for GEM drivers
> >   * @dev: drm_device to import into
> > @@ -293,68 +321,33 @@ int drm_gem_prime_fd_to_handle(struct drm_device =
*dev,
> >                              struct drm_file *file_priv, int prime_fd,
> >                              uint32_t *handle)
> >  {
> > -     struct dma_buf *dma_buf;
> > -     struct drm_gem_object *obj;
> >       int ret;
> >
> > -     dma_buf =3D dma_buf_get(prime_fd);
> > +     struct dma_buf *dma_buf __free(dma_buf) =3D dma_buf_get(prime_fd)=
;
> >       if (IS_ERR(dma_buf))
> >               return PTR_ERR(dma_buf);
> >
> > -     mutex_lock(&file_priv->prime.lock);
> > +     scoped_guard(mutex, &file_priv->prime.lock) {
> > +             ret =3D drm_prime_lookup_buf_handle(&file_priv->prime,
> > +                                               dma_buf, handle);
> > +             if (ret =3D=3D 0)
> > +                     return ret;
> >
> > -     ret =3D drm_prime_lookup_buf_handle(&file_priv->prime,
> > -                     dma_buf, handle);
> > -     if (ret =3D=3D 0)
> > -             goto out_put;
> > +             /* never seen this one, need to import */
> > +             ret =3D dmabuf_to_handle_locked(dev, file_priv, dma_buf, =
handle);
> > +             if (ret)
> > +                     return ret;
> >
> > -     /* never seen this one, need to import */
> > -     mutex_lock(&dev->object_name_lock);
> > -     if (dev->driver->gem_prime_import)
> > -             obj =3D dev->driver->gem_prime_import(dev, dma_buf);
> > -     else
> > -             obj =3D drm_gem_prime_import(dev, dma_buf);
> > -     if (IS_ERR(obj)) {
> > -             ret =3D PTR_ERR(obj);
> > -             goto out_unlock;
> > +             ret =3D drm_prime_add_buf_handle(&file_priv->prime, dma_b=
uf, *handle);
> >       }
> >
> > -     if (obj->dma_buf) {
> > -             WARN_ON(obj->dma_buf !=3D dma_buf);
> > -     } else {
> > -             obj->dma_buf =3D dma_buf;
> > -             get_dma_buf(dma_buf);
> > +     if (ret) {
> > +             /* hmm, if driver attached, we are relying on the free-ob=
ject path
> > +              * to detach.. which seems ok..
> > +              */
> > +             drm_gem_handle_delete(file_priv, *handle);
> >       }
> >
> > -     /* _handle_create_tail unconditionally unlocks dev->object_name_l=
ock. */
> > -     ret =3D drm_gem_handle_create_tail(file_priv, obj, handle);
> > -     drm_gem_object_put(obj);
> > -     if (ret)
> > -             goto out_put;
> > -
> > -     ret =3D drm_prime_add_buf_handle(&file_priv->prime,
> > -                     dma_buf, *handle);
> > -     mutex_unlock(&file_priv->prime.lock);
> > -     if (ret)
> > -             goto fail;
> > -
> > -     dma_buf_put(dma_buf);
> > -
> > -     return 0;
> > -
> > -fail:
> > -     /* hmm, if driver attached, we are relying on the free-object pat=
h
> > -      * to detach.. which seems ok..
> > -      */
> > -     drm_gem_handle_delete(file_priv, *handle);
> > -     dma_buf_put(dma_buf);
> > -     return ret;
> > -
> > -out_unlock:
> > -     mutex_unlock(&dev->object_name_lock);
> > -out_put:
> > -     mutex_unlock(&file_priv->prime.lock);
> > -     dma_buf_put(dma_buf);
> >       return ret;
> >  }
> >  EXPORT_SYMBOL(drm_gem_prime_fd_to_handle);
>
