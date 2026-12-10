Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914814;
	b=Qkip8/UOoWhxEMUXVybZPoQidfS6Wa/OTwjSnZUsKYAn/eaEUiRW6Or8k8kiRbX6PsUg
	 GAh2LtSjDgKzPywtY5vabsXY9Oa2Jq+FubCh2nCFrKoYditdVXqiN3o9voHeRQqzLCtuf
	 ZkDHCTiSKQ5V3s9f/leyAPtG1S4oVO3B/tQwfhR3ORfjMIkN0e9x2fembzUiVoLiAoYPA
	 DDxJe5giGlCzbz3MXOEy3ZR7dibtPLlY51Q0yXlkn2jPzKB4DK8/fICssOKPyXa9gBdrU
	 ezGKaibxEiPRDDiDjS+ndd2d/46W5bJFiDhCIMC9+lfYEWR6WB2CCTcxX8Flk/60gng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914814;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k9wnY9P+DJ8NEzrNxFFI2aQiYjDlOzrJEYzL4h/PsVI=;
	b=MjNzF/WWkq8QJoeSf9a9KDfbydhFDdxHdi0u8T2eRjUNswwB2dAzaXj/XUiKE0XbQFE0
	 sRNs1yWN9rqTv/gJCguiLWaqNwrVy0XXPzNDg9roMaB0yQgDYOVT61TmEalxJ5pQdRP5R
	 8tpiwLX1cn0e9vYJ2btN7RKE4Kx0AWYZrUX/yXz6bnIbTSArPt3qRr4pRqQvwqhKYuyaj
	 nXQZ5pJKwLxPUQGKG3pD6CBqokEI3LmJ2yulQtGS1Eyzm7jqH358YaIFMUF94u1hs0i1I
	 sYs9dFEsohXXBRjqA7CLPX/n3c01IpNck1ZBUdeQgmBADAIsufY4lMiA33xkqQHB02w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7YdrlWv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b4z+h5lv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF1060A380D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF1060A380D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7YdrlWv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b4z+h5lv
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADMRUb3749396
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:00:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=k9wnY9P+DJ8NEzrNxFFI2aQiYjDlOzrJEYzL4h/PsVI=; b=p7
	YdrlWv91QrpzXxjVPLORiGwGVoff4aki3Qe8B90au1yecbVCJsAYkWSlGPGq5KuF
	JnFFQJYX43/zeHf05EbhrDK89tMPSFf56TJhHzDAwIaIAucCT//WZUyAV6ahH5GX
	hiImkSWWpn0RmVdiYgJZd8ZZnslWFpy0o6k891F0I8RLplsYmYTpQOVvrSS8fGj9
	2qSyA++AeJotCKaNhVzmAYmlmJEikijjfcuEbppUcnUdgl1w8rl4THHcfDWXzBtw
	R0MzDDd8fNSqParmMqgnYWvoMGUYp/DBvIVKSdmQiuM7VE09J0t4WyoBGQJXgds5
	JYzfSKl1jHaa2OjWZs5A==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnphq3j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:00:12 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-861598e3f88so828447a34.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:00:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796914812; cv=none;
        d=google.com; s=arc-20260327;
        b=D8WHZtHz7g0qqXHE517W9XF6vz1raKOya6+JtqSdPPKdRr5Y6jQKd2f7G6fyqNDz2u
         ITw/fnWTJkFkwZQitc/h8OxHC5SR26O7WPhCTiadUkXGZ5fCpczA6t62Alxy5YMxT73k
         KIynj76HMmw9VMWiq6jUGlh9C/tr1WXDwqOil+X65PixydWbr7f1fvC3b6jqm0ukvCVz
         OmPX4IBfuWJuHYEitgq8FajimhFbNpKVZo8EU1q/0qN2iQkI0pDKJoXjCSoVH8gW48xR
         glNhjkY86Mxn0VJLyzOpu+duZLMjRKRv7A7IYQe9GXwSNyJNF9TD6WXXKtAfj5Li0Q7h
         mWtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=k9wnY9P+DJ8NEzrNxFFI2aQiYjDlOzrJEYzL4h/PsVI=;
        fh=uxBbg2LpB1NVwBhFD2VBJiEx+im1A6PbT5rgC9HNv7c=;
        b=isX5gYQ33kf9nDNgp6Kg43L5EEKhTrIYJAfh8HDw0cBvjDHWdHp2CggBB9UTmTPiNz
         iWhAFInDc/s1oB9HtrT93xkO9kPyJWnmt244WcG6koMPNsTFEoRyPf2XKUlN0nM4Wxk5
         LsCAgNFmGpxlXdDtcch4amIAX2KWy1VGVPF517Kfin6k1KA4k+VYpUmGHm0Le6cZ+zml
         ionQi2alRKyWwKP96o7I2grmuTvoaW7hJRpcjhJ8p+plMCTPlc/bn89nR7BODyNoaESd
         SDZRd0TWh3zpkRZD1/j9Ce0bLPtO1niVAWl4i9CsnWUi4hIh0AGPsRzQS9RNp9+dMikJ
         OYww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796914812; x=1797519612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=k9wnY9P+DJ8NEzrNxFFI2aQiYjDlOzrJEYzL4h/PsVI=;
        b=b4z+h5lvuDg+ylwltIwj24aBjByIzdTXGG3x3V0Vpo7E6n/eTx6JEiX9Yr/Rg4PKLL
         O2EPjCMB3pwSH+vEruPS/jIT1wACf2lHPVpP7y9zfN1XG7k7z9iRtrThBNxN6OLA6+Lb
         l9FBK69PhaZG419XXKn2aWUxpQk+hNwWLqbsb9vijbw1BBtNnRMq8TyagC8NE6X2T18A
         PJZP6Ls0Fk1KQylheBd5SNW6aamru8Zri0tq5oj8nOu60uE5ZfjJL/RyWzz0Q0Ji/xpx
         qVFzAKgWhqwS2WaFWE50h7LmBV+GLwtOoact2Pu0i59FX/GTvJgt9KYxUx98uJAtRX6h
         ZHbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914812; x=1797519612;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k9wnY9P+DJ8NEzrNxFFI2aQiYjDlOzrJEYzL4h/PsVI=;
        b=BWOG6ez9ZfFGB0zWmDaqYOM72a2ztXMqUzkNHOQdsYoXJ7L2sQYr2EDamH9PASQkG7
         U8sOVJNedHB+Laj1XJvhPrUov3V4aE0Dx7JnkpLcQPfG9161kWkil6AjKPyMuAQaQFWq
         Qd+bgikHT+KqgUtQg9Sxu3ujCAHsZgSnXk9kGkAesw9GUQV8rqD5wUnTkpEh+8uLB0sz
         0w0f425LmhNUPuC1r0XoxfcNFBDTkbfwyKo9obwcd6o24xzOPq8HLI2R0320Fg6oHuFR
         mz4DCgV9H2PsCRM1nhDatAH6CIIAuJsfRXWD8vICnWAF0FWEofh4d0+JQabmm6VgiZnm
         amtQ==
X-Forwarded-Encrypted: i=1; AL+hErH1GIa0rh/RfzCnYMnK/dF+qRJKWXXiAUEEsmHfSU1eTjTy+gT+d/ag22YjYuhhhuVED2xnLcF5soF62gr9@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZiY5hY6EJG7zbocL9BTy2gOz82L706mHllfrLcpMpstlbdGQD
	jFm+RYinZPooi45qq5JFjp/VBGnZ/A7QlJNqVQ4cSiLc1G3Qf+Mw4iPNbylxd8JzD83P4GUGc7q
	DVuquTgeaw3MTFzlIYThwgE2dWu+BfxzgPQXF0cYoabqCybsT3KsP69UfvExDqFvxzkDv+iEWNr
	tf9d2zMPhNhgXjrJz+dtf/8eOIVY15ipLWnPI7m0N1tMtLDvi6nPY=
X-Gm-Gg: AZFdTZdo8vtDDSOe/GFO82u2+BkxrKHQ/FoBFsLTRfyG9vj0Fut2QLRuYPtrtaem1jl
	n2ZsxnVRMse9XO/hsEwVmY/tY+YIWIHAOnVw+/iG5SNq0hKC+h8FRVA7fyCMI4fJ16hV1OEmReL
	LcH9i1J27L6dPUkEhz/I0/kexXdnQT2GBJRX+3RqTGivr2048GAvWr05nG/q8fxqnmQ6Bi94luZ
	mGc6vPh1ldkmWl6avhupw==
X-Received: by 2002:a05:6830:2308:b0:85a:e0c5:dc91 with SMTP id 46e09a7af769-8643c3f4d4dmr5182574a34.16.1796914811393;
        Thu, 10 Dec 2026 07:00:11 -0800 (PST)
X-Received: by 2002:a05:6830:2308:b0:85a:e0c5:dc91 with SMTP id
 46e09a7af769-8643c3f4d4dmr5182533a34.16.1796914810770; Thu, 10 Dec 2026
 07:00:10 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209222850.1572823-1-robin.clark@oss.qualcomm.com>
 <a859d3dd-ec00-498c-846f-0b4fc885e6b4@amd.com> <CACSVV012tWQYXbzUfv=j3Ad+mDi7o7GuDka0p-595q7OMyiDJA@mail.gmail.com>
 <87089573-c633-42cd-80ad-bd6251d23cf7@amd.com>
In-Reply-To: <87089573-c633-42cd-80ad-bd6251d23cf7@amd.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 06:59:58 -0800
X-Gm-Features: Aa3M54rtjiI0WDrrqOthsgOtYxMHnBJEVK3OMPwZ4TNJy_mQeQyfvono2ys-tZw
Message-ID: <CACSVV00FaqEfeqN=uOu6thJ5uDkqMaYZC3d++r29aaid=vpdjw@mail.gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfXxb2XxKU43XkM
 QOfkiCLXmJkGhqZW6S60SggdecN+l1JOYvnjp+CNTvEZ7Z1X9vm+SFdhD6G31blwMeN283kqfvt
 7MuGcdnNupJZPKkmsv6tgFRif3HUFxA3c7yKrs/xxdFxeKf4b+9hAr4GlkrpKcivIl1d53h1uNV
 IdW7MCSOPTjcycDOmLNh8BO/OXkrVciwlLRSOqyB0dy3z2g4iB0I6sn82KffQTe5tu6vdBsD7lt
 WdV/f1eLcNbBJvT5FX9CZOtrJDL1WKkjKzbeiEMXbr0HRafukKStRx8mxrN7cjYSlNTeyjieYEy
 s8ze70vLLwFY5rTmJjQ2DA+xxE74YVKiSgVXOzpO2MRDAboArVyu8Ng6CwjKRCz1RxrJGcBjsJP
 Vuym+W30PITF7/K7qf+zfjHHcidVloY7Q94yzbpApizlVGlnBMqAI/dOFcM092Nfbjpb2waO78o
 MGlROsFfO+yKe+wG/Rg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfXxWPa7FLgCWU3
 KBAT7ByvFfyWE9zsDnt+ZR9yRsBC6rk4Gv5RbJvm/U7GN6cTFJPa4YelHfAdBxzuEhFCcqRZ/I1
 ZE3q5iE8/Msb7yzIabm9RygBJruqPAg=
X-Proofpoint-ORIG-GUID: UrIsf09Cx6vZelSCmQ1HgMwEDB53Lm-f
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1abe7c cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=7C4XNceDggglpQHx_6QA:9 a=QEXdDO2ut3YA:10 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-GUID: UrIsf09Cx6vZelSCmQ1HgMwEDB53Lm-f
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100059

On Thu, Dec 10, 2026 at 6:48=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/10/26 15:43, Rob Clark wrote:
> > On Thu, Dec 10, 2026 at 2:50=E2=80=AFAM Christian K=C3=B6nig
> > <christian.koenig@amd.com> wrote:
> >>
> >> On 12/9/26 23:28, Rob Clark wrote:
> >>> This lets you do things like:
> >>>
> >>>       struct drm_gem_object *obj __free(gem_put) =3D
> >>>               drm_gem_object_lookup(file, handle);
> >>>
> >>> or:
> >>>
> >>>       guard(gem_ref)(obj);
> >>>
> >>> And get automagic drm_gem_object_put()s, to simplify error unwinding,
> >>> and such.
> >>>
> >>> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> >>> ---
> >>>  include/drm/drm_gem.h | 4 ++++
> >>>  1 file changed, 4 insertions(+)
> >>>
> >>> diff --git a/include/drm/drm_gem.h b/include/drm/drm_gem.h
> >>> index ed329408acbe..93da7144d158 100644
> >>> --- a/include/drm/drm_gem.h
> >>> +++ b/include/drm/drm_gem.h
> >>> @@ -34,6 +34,7 @@
> >>>   * OTHER DEALINGS IN THE SOFTWARE.
> >>>   */
> >>>
> >>> +#include <linux/cleanup.h>
> >>>  #include <linux/kref.h>
> >>>  #include <linux/dma-buf.h>
> >>>  #include <linux/dma-resv.h>
> >>> @@ -586,6 +587,9 @@ drm_gem_object_put(struct drm_gem_object *obj)
> >>>               __drm_gem_object_put(obj);
> >>>  }
> >>>
> >>> +DEFINE_FREE(gem_put, struct drm_gem_object *, if (_T) drm_gem_object=
_put(_T))
> >>
> >> The if (_T) is unnecessary I think, drm_gem_object_put() is NULL save.
> >>
> >> Apart from that a few uses in the DRM subsystem code base together wit=
h the next macros would be nice to have I think.
> >
> > Yeah, I should convert core over to use these.. before I do that, does
> > anyone have strong opinions about namespacing (ie.
> > guard(gem_ref)(..)/__free(gem_put) vs adding drm_ prefixes?  These
> > expand to static-inline fxns so symbols should not leak outside of
> > drm.
>
> I think I would prefer drm_gem_* just for consistency, but not a hard opi=
nion if there is a good argument for a different naming.

Mostly just avoiding drm_really_long_names_lol ;-)

but adding drm_ isn't making it that much longer, so ig I'll go with that

BR,
-R

> Christian.
>
> >
> > BR,
> > -R
> >
> >> Regards,
> >> Christian.
> >>
> >>> +DEFINE_LOCK_GUARD_1(gem_ref, struct drm_gem_object, drm_gem_object_g=
et(_T->lock), drm_gem_object_put(_T->lock))
> >>> +
> >>>  int drm_gem_handle_create(struct drm_file *file_priv,
> >>>                         struct drm_gem_object *obj,
> >>>                         u32 *handlep);
> >>
>
