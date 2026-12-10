Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913813;
	b=peV1F1vAhDUis1kieNqsnOt6ILpUxDUYwJxR3Eoy7FXiL/C61qTpd6pLcpZ+BvyyGh+L
	 jexogTianxWOWaIOMhdrAHdGCPSxt+6gmmXdczmFuSB6BM3oQwJvQIAQsFeext6ByLr9K
	 0NrMS7bB1dyNX01BofWSKwKGjM6KTKZ3QDxpza2PO4mlevAylAgDEh33TADo2pVXbw/EO
	 C5aBh+kPmsquw9Q3lyuRgWnNkEUMVeA1oZ26dZwRc2zUNzb+yP8bGZUXVP13jErsEO1wz
	 ujDLprHgwKJNgdnjzng+OgV3+2GCcESNoxqRHRWUtoKJ1oZyKqqN28yalrBzsmuu+Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913813;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yX/QT/k4oG6se1SoqKfFBJ4ABJsmLdATQLQ8MUkTGXc=;
	b=RMjcbDny6Jqn72+BN1rH1dmLTkPYWtORtr0POI6XjAgQCmBPYZJNMnSfu4cv12PEk/4y
	 7ruI+5AluIYjDKICYcqxmyGwRnvaf/Y372QRtlXnsQO6T5jrx4EkjEPzxwJTIpiT7qKDQ
	 u/NQwiAv+yfDz2DkFDMyL/hJj0YKLtk9BlC9Ok3Dkwzay1yg6Jgez+QJW/m9P0PBlKsYG
	 vjjDMEKhPFG21CjufmsPmL0bHS3cjliHO2eJB4gGxVQZY7rGI/525Oj46PwXCEBqxpNhK
	 rLkyIUGtW5znGsc/Dm6HJC+PI57mSD+RWROju2k9QlEorgobvTqVzBW3Zz74C3u2dCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lm1S6x3Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TvA+1nfz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE4F606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE4F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lm1S6x3Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TvA+1nfz
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJOum2667847
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:43:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=yX/QT/k4oG6se1SoqKfFBJ4ABJsmLdATQLQ8MUkTGXc=; b=Lm
	1S6x3QyaMbtGG48L4fgaxz8ACW1P5zpQqq57papVZct9sZravyneQaQAq/8EeIam
	qL5DLfBojxUCvojgcfN2gAhDXtuWq+k/mQxavEzQVHvnJURygpam13olwnC2AC1E
	1SkUWHrbnr/JcY7fH0h2jp/M7lE1xzRcolCP/Cqb6IUz5sdztT4SU3FHx+9vyqSe
	XfXm9YPmajTC7PN8ZghpUxYRmlCPOBSqySTylBXzB18+LkKIr64lBREyE9K74qAZ
	rmoKBFxkxk6LJWDHidASvyytcAdBZXmkVEECNVSaORRDGuZM/WZq3bCMIjOfQf3W
	GfpKcSP4yE/AIohi/gVQ==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s0xuw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:43:31 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4e937c5bd4fso1784933b6e.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:43:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796913811; cv=none;
        d=google.com; s=arc-20260327;
        b=IcCt6S7s4lhOcQgwZdy+RGR4cuyHTidSYrq9zXIUpcuqiR07hwR+Svam1sqOlv09Oa
         u3vljrHPIZuqNrNfyUOPTTzb6DFt/i2uHeSrlE3YUoQAcNhfcV2cithOzi75bnTb40L8
         UzXefIfiEk00Ua4g11HmOTdZsfwHyZ5XE8U8SUUIins36T4sxdi+JPwzO6AVeJ6wAt+A
         gFXfW1sTyrw6i6q5+9pyIXgQ0o/KLVCl6msA8yq50ikwJJUiDnNO6pkXpPf2MJTab3CP
         Y+a6Mz3kryABPYKhHz1X9YFMW6Ku7zxKnec0pAKcJU1OxIU42JZCZ69jbtqzEPeKN0lN
         GEjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=yX/QT/k4oG6se1SoqKfFBJ4ABJsmLdATQLQ8MUkTGXc=;
        fh=Ey5R6C11GfFxdNTPnYWGwX9ytSD12b0csCfgXSIZNSs=;
        b=MM+9W0irrLXJlvt1lJReBtvMcyWdd5wM2E0oSWorscnjQDR/vRQ3Ce8clpe3y2Ygdw
         +I32qOOUiF2hJ/RK+/A+s5XoIDpiWDuT5yNH+HQsqI1eLT+GpnlB3kmrzTijUePjHjwH
         3ecTOXU2FiBFwD1k/IRbuVsOtJSZVvrnFTtLDlCgLIlut+vof0y2mCIufYewGdkm0LBm
         LQyrnQU9Z+D2hyI8CoKKnBQ+ALhIiTqjTvEUPFkJWE1NPvlfaxfe9UVYZXqTEcNXYA+n
         FUZ0v09Va4pqvXUXxFezB5/Mq5xZZetX4tuZvv6ZezwoQb1JjhN8pp1UBkqIkHz0N/Yl
         HVCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796913811; x=1797518611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yX/QT/k4oG6se1SoqKfFBJ4ABJsmLdATQLQ8MUkTGXc=;
        b=TvA+1nfz4c0QihL0cirW7s13i6TBMHNX3JLqfyADLeI0jnfSGLXpZNdirb+VOdyCPf
         g6tFOp2qYk/RMfIGzDbYiDyIcCVyJbli0d2qnlTSSUr4JSmQFQDZrws1qBNwEADufpEJ
         Gq0qgSgFcSZp2mnMHZzIy3mIP/YFxTDjrYLanDVIfZhnxzXnbRtM3gN4mTmEiUifFjnE
         8rozxQFkiSSPh0FMTBImmmGq/r5ny2jmZWRVWKb1acBzQf4UDSwshqdD/MLMMhjlMLyC
         F+lSllyvS2rSHz8+0Oiev43hF/URp04sk2k/ah4eto76jTizJv3PN8qQCcgjM3E9HE7h
         KepQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913811; x=1797518611;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yX/QT/k4oG6se1SoqKfFBJ4ABJsmLdATQLQ8MUkTGXc=;
        b=v8p7JIcy4Oh5UqNQhjVgabvaYRHZYc/IJDB514zb3oTFSivkfbCqDQPd3614pdLojR
         OB0LirOj6jnzXffLr8EpYG3OvatOM89YtfcUtM/UgSFH/mvYM93AkemCTMGgsDoI0xv3
         OGynUrKJxWbtmsv3SdBIxHddczT1GyQAw5rrz+hU2XgO/R51W8pN8jDejOMzSPT5M+Od
         kV6/9+foWE+bhGTRUbHQ7tn9Fm1XGKpPG1wyMYlL9c/G2cVDcOBN4JP/zI8lXHin6KHV
         Rbs/T4yTdg9kboiAoYjyJ2JcOjLgin4ZwR9FeUCbMhC8WXTdc5ntCwPUCGQqZv0+ywqZ
         YClw==
X-Forwarded-Encrypted: i=1; AL+hErH6IXnvKZduYkl4GTsiYn5aZ75LF/wEOx6uATsak1sYmAvQwNHQEt2Umpi7TV6IwRzGikVxwdrBkfASgQJr@vger.kernel.org
X-Gm-Message-State: APuU4Z8Bn+Zk7+GqvML/XsSZ38JrK5c2No1IYxikd2gu284B7qG+b03/
	4nKth6OgB3xZzCvGqdCezius3pwn5jMj0epiuiOMMDinKhnIMfLF84dFoIubt2NOEzrKVpYg7CE
	HKNj1lKLwDO+AuUQiSPxvNcr2VmAOlmuxipC5xadWt6ntro0TMc0ScnnJtsC+xIzL357YH1q7Gd
	1NC/eFTIrlcnX5kx6g5Lc12lGgnK7GIYK0C3mjWCLTIrKMi+3rPLdk/A==
X-Gm-Gg: AZFdTZf6xXU15lzjSR9ZyiekzsZhrIV1Fc/yAWQBkX1c2mTOccJuFtGo+d698qhst7u
	pX4qhBRRUbsbzcHqdDZZZIokco7EDOstxtOY3fhIzGi6M9uOPvi+EaFtzXb0s2b8J+7C2rIPUln
	FqooCxH8cfc23U832ziitvkFy9uW4qdQday3IGuqvJj4tlrWuYIfjcmKt89TRoNGdh+gsEEv8K9
	Yito5/fg6E4LceUnJlS1w==
X-Received: by 2002:a05:6808:3a0b:b0:57e:6453:87cc with SMTP id 5614622812f47-57f93fc05dbmr5356689b6e.66.1796913810943;
        Thu, 10 Dec 2026 06:43:30 -0800 (PST)
X-Received: by 2002:a05:6808:3a0b:b0:57e:6453:87cc with SMTP id
 5614622812f47-57f93fc05dbmr5356665b6e.66.1796913810483; Thu, 10 Dec 2026
 06:43:30 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209222850.1572823-1-robin.clark@oss.qualcomm.com> <a859d3dd-ec00-498c-846f-0b4fc885e6b4@amd.com>
In-Reply-To: <a859d3dd-ec00-498c-846f-0b4fc885e6b4@amd.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 06:43:19 -0800
X-Gm-Features: Aa3M54o_D8xV3T4_-IchlLjA7s65SYqr4cqq9vPDDoc15v7YfV47lb3Kf5M6GkI
Message-ID: <CACSVV012tWQYXbzUfv=j3Ad+mDi7o7GuDka0p-595q7OMyiDJA@mail.gmail.com>
Subject: Re: [PATCH] drm/gem: Add some cleanup
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>,
        open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfXw8aNSYVM4IYT
 sovYYmHgzgCVMi54paffxc9YoejmjVr0JS4TfeOaxufufoiCbZTBt5pKwxYgqy4zNp176mbBwd1
 sC3RfQNxHV515RPaeKrXBrOHVQVgTtb4yYibHn5zZ3aD6au27y9ljeZjgVlWyV2/Hj2CXUcPe6C
 Jv8zh+hlma+aCwoMrQAG5q1xRgLNIWP3bNq0rQBrrvhBBD8lF9HNJZL12NjhtLuRFaB4baV0u7Q
 yhZyc31/ABJrzCfFV7IEWS95X8L17M5K/AFGF0UifQ8mLvvfsa7OY8j0E8x0eB7EXBv18cp0320
 uwcbOwWVDH6iFT4q9NwSRDt1uhS67tm1h4tOGGSL1/0LWp5R6v54vZg0IrPnVC4BjPVqB0pWtiJ
 JZ7aMI70b4olWf5A1z8rA8yi4uPhWYytpTV7BzLAhCR9JDgyZvB6JjkAxu/ckcrR1s7pPf1H2ak
 4f+6o4YSQNkkqGJxMLg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfXx5UI/ACFQp0z
 IMNLibGQdHANthLZRIteajkhnumn4HGWVVxd/8qFfXZOldGtgbA6gbUBkrohJQy0Y0iixQmCjy6
 7TNcpoF7Ai3P2Q6cn0bs4OQ7RRw39Ks=
X-Proofpoint-ORIG-GUID: KHhCyixF2RUtF3FfnBKyXUz2lKj02EGf
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1aba93 cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=VZt09e6tDj3jojEnxFsA:9 a=QEXdDO2ut3YA:10 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-GUID: KHhCyixF2RUtF3FfnBKyXUz2lKj02EGf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100058

On Thu, Dec 10, 2026 at 2:50=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/9/26 23:28, Rob Clark wrote:
> > This lets you do things like:
> >
> >       struct drm_gem_object *obj __free(gem_put) =3D
> >               drm_gem_object_lookup(file, handle);
> >
> > or:
> >
> >       guard(gem_ref)(obj);
> >
> > And get automagic drm_gem_object_put()s, to simplify error unwinding,
> > and such.
> >
> > Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> > ---
> >  include/drm/drm_gem.h | 4 ++++
> >  1 file changed, 4 insertions(+)
> >
> > diff --git a/include/drm/drm_gem.h b/include/drm/drm_gem.h
> > index ed329408acbe..93da7144d158 100644
> > --- a/include/drm/drm_gem.h
> > +++ b/include/drm/drm_gem.h
> > @@ -34,6 +34,7 @@
> >   * OTHER DEALINGS IN THE SOFTWARE.
> >   */
> >
> > +#include <linux/cleanup.h>
> >  #include <linux/kref.h>
> >  #include <linux/dma-buf.h>
> >  #include <linux/dma-resv.h>
> > @@ -586,6 +587,9 @@ drm_gem_object_put(struct drm_gem_object *obj)
> >               __drm_gem_object_put(obj);
> >  }
> >
> > +DEFINE_FREE(gem_put, struct drm_gem_object *, if (_T) drm_gem_object_p=
ut(_T))
>
> The if (_T) is unnecessary I think, drm_gem_object_put() is NULL save.
>
> Apart from that a few uses in the DRM subsystem code base together with t=
he next macros would be nice to have I think.

Yeah, I should convert core over to use these.. before I do that, does
anyone have strong opinions about namespacing (ie.
guard(gem_ref)(..)/__free(gem_put) vs adding drm_ prefixes?  These
expand to static-inline fxns so symbols should not leak outside of
drm.

BR,
-R

> Regards,
> Christian.
>
> > +DEFINE_LOCK_GUARD_1(gem_ref, struct drm_gem_object, drm_gem_object_get=
(_T->lock), drm_gem_object_put(_T->lock))
> > +
> >  int drm_gem_handle_create(struct drm_file *file_priv,
> >                         struct drm_gem_object *obj,
> >                         u32 *handlep);
>
