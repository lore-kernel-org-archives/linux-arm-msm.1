Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796912650;
	b=iCF8Vm0n3wReEadSsn/zAEMKme/VZaf5v2DuzlwDEPkQNRphIKgLFiq9Hs4LctnxTvjz
	 BNnBvrGb1hpPj7NdB694s1Pg0UXcHDUZgwnUdbmLNwBBolhvdaGXb8cWiqY2GR0m/JMxL
	 3cc+AgUDs4JNJ/XVLuK5bB1D9mgwZgFG7L92UAS1dqVfNeS8+XYfC1iS6YOaXssQPbEMi
	 9YJh2Q+rqPurYZWJmmkYGOXxtY4SuJvRmKPI/TmecXmOuzhEV5+xRaIeeVTwUPKuW+9tK
	 4mFtPvMes5hNBLVA5ru7oSyf/Fy+QojUMp7LKkiNdJCPcFtfWrv4mKTnJm1Yh0eTIhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912650;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WvmRvbywmf5+2lZeUWR2xdEhohrP64A9ZLhaau3lPUk=;
	b=xDozBB5BDiJwVObB+U1aW2I4L6Nf5DEfLh3JD1gcFqfn3KzkRS6AmgKzMaarIR1K0UJM
	 kuZNIWtdhkF9Fr4BcFAcXlOkmIOJUTSc63yHLjwRxNP6V54OErZV6XGo4qhwboiqzPK2w
	 bXDNMdeTtLQwtFVEvp8Y2YX7FGu19QsGp/j2x2mqMMZe34rRZLfwjvwVGew5W8RLP9DTT
	 3wDkr+eOyRm4mTZEFPIbTU+PisgAt3ZGSm1hM9q4sOl4lvybxEk+zCc1D0AWvUS50IgTa
	 J9iuvYz1vkBD9wq/tqOYJ30rTZrS0PuEwKrefRqMmhKIwrtb1ejemfJIApWfjBVMk/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iDH+dQdI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jmYvRO0T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39702606A325
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39702606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iDH+dQdI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jmYvRO0T
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUZkK2509570
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:24:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=WvmRvbywmf5+2lZeUWR2xdEhohrP64A9ZLhaau3lPUk=; b=iD
	H+dQdI3Jmm0KMKros6gbZheK8HieZZIE35WGNZyx1/RguBTW51SVb0jcNRkSP0rz
	hq2Dd5RI7T88am85FzMx6eVWt39rggaI18gGaDSKzMM1bCqYWQHm95stTj4lv6DV
	KQ6NrKIxPEMB+BCaAO9BI/ZRW3fiewx5HZkVL5n1IWUvGmSr6VDRhnhOdMMxbEAw
	53Lg5VbBhbRNIyRH8rr0jiluiDBRwhbqTFUaI6cbV2quetMDhMBu/2q89/SSvaPC
	GEbRmh8Shyw6uycAeZ35KObTawUWJbssEj6WxlI/1pcPthuFj6gBqjwIfpCL6485
	Az+W0ATtmBbZyBEZ936A==
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1eg6av-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:24:09 +0000 (GMT)
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-46617932071so1129995fac.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:24:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796912648; cv=none;
        d=google.com; s=arc-20260327;
        b=FIoO4U9s9AlITG/bnCBr0rBMccNQR+gktV1uJaC2a8K+KUjbf8g76UBLsvkHGKjMeZ
         /qctHc5qzyPr/bbSTMqfp+sj1oV8daqCH9k3Cw/yVG5ZxrR4koTqvmk1KkfBr6v0PITz
         MpYsQJddErQ/I7O7FCECvvtWb/WV/pGRJGhlZE8vDO5lVPchIki125bGPd0nVNwlJJPa
         z+lt9vYnMfuUQ/pDFwAsR2pFH4IeDuoGT0+uvWtyVjR53IxDZcUGZXpEUhOrQz57PcSu
         lHwViE66slBza/IkAhIhwesqMsu1yx579Tbr5sJ0a4XHrF6U1knP+wh9GJ1T6/AM4BSE
         QpfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=WvmRvbywmf5+2lZeUWR2xdEhohrP64A9ZLhaau3lPUk=;
        fh=y+MLVmiwx+hequjgbwekoxfuxXaU2XHcq2+BU1tSy68=;
        b=IFACkdvtPO6jceq83dy9CIZBkmAAHLGhxPAgKk+noYy1PRfnZ2t0d2vmZRK854ooYl
         nj0Y2vIRhAoEkr/KQpJ+ak2XYBzxir6rFv/2R+oPejxkv6qeErGDPDQKgvdQuOZIl9gX
         7P5Pbt8GFKvrDKfPyh3S0VuXCiCPp+igwp2yPeisczl2ONtr0U9u2k8f9wc/q75fwwly
         tI+H3LDj6QXKuMYfLpcWcKjDk7bVYWbHCdWHW5VpiPxO7g+u6T9buHYqEqyMRb5Kcymp
         UHm34RXSmnNa6eTbmm/tyzp7oAwnICmoHi8coF15xdUPxyss1AlvU5iT4OSuL+h6NEak
         ylLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796912648; x=1797517448; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WvmRvbywmf5+2lZeUWR2xdEhohrP64A9ZLhaau3lPUk=;
        b=jmYvRO0TV+974sKsjrx+9KWhX0wozAZIrD8aeQi7aI6p7CmFmYcI3xBq4qJYbLAqd3
         HMblonna8MLf5+ZVzgk7cp+MlCTbSEwwAvFSLtoxK/PQwZTfpcyNjcS6hHjbnLr7Cbyn
         rGjcub8h9Zf3Sp/rlOKBQE0cBBewJlPqUPufzGSdWqcHdv0rINld2dJJMI39I2TOO7M9
         vR5tYpnvt08HCXHfMeIXO8BYTkygHoA2SuJFkTdVcNel2L9Vuuq+ECMLenL0BdLe2TDX
         j3Rabok9ly0Z2B+sOF0Yb9Z2CuLKLkXLazmTNtDJyWv8dpLjCtaKNFfwhDnu0nkiyoSe
         zBlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912648; x=1797517448;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WvmRvbywmf5+2lZeUWR2xdEhohrP64A9ZLhaau3lPUk=;
        b=fUF8Zq4oyxBVNfO0Sb9+u1qegVoL7Qe+nkJeAdvGINUAKg2ncKHkDYUJORweXhyIlh
         ZwzNkNtI8+Bk3N//qJUQAlj50Dyz6iAZjfcnKJ/hI9jTlD5IFpTbAzwK1RL7bMPx0S7h
         dRwxDJfj9qHmg/WALjkrYW2Nlxr1HoIrhyt0PUT+MWkjcMub8UjIMaj8v/VM0d44zQkC
         Igm3JVTgtvJxC1lYu9FfYWR09hjZNm+PrdKzsYoTNx9XLLP+Guw2A93MU2owVA1rL1mm
         81Pd9sLZ+OvUMH96WkV/n3DxjwJxVE8uq+bkO1HLxL2NbjCNkM4BV9+JK0+IXjg/SOet
         /v7g==
X-Forwarded-Encrypted: i=1; AL+hErFuTOK2LyCC5PaM70U5mVvZAlPTuqtM4+LONXYV5sKCPoB8mLDgay6xcUGETQB7AiFVQiSZJ76p50tYkYLK@vger.kernel.org
X-Gm-Message-State: APuU4Z+mvYCc5h1mAOeNGzLXqG2PSNYqMzwGCfXx8Q1tiSWAfh6EsbOq
	Rdp3GqEhpNZYDlDfuVMnism+LGJBWhaeIWvs1KpgdhTzTcp3Vt1dNjIZbqxfrLvK4Hyhd96l04+
	ZBxDtJodu+EdG8yaLz6vlCwo7Mo5s8dtiAPf/uyooYHiRBtZx9EF23BMEGkICfHi8Vq0SdisQNH
	5lBu/JIpqhRzBUWWQN3uUt55Mf+dWez0zsBV54U3s1l4soOacxgec=
X-Gm-Gg: AZFdTZfS1Jgzv4jqwjIZ+aFvqQLEsm/8oGtGK+m8rXZWkMt/GWvEUtRQ2A5BmPEOu7P
	zFQG4d6l9Gp2atNfWmbvF+C0mK6+yuoN8HrMaMcjkdqF0kuDKo68vrRhKDE6jbe4FOTPc899Lv2
	o4euXSC9NBbxNfsPUlI1XCPAycaOI2QUYyXVXQP9kVTOC1OGezcVn46zoY7T7xYOLsTMYroalmJ
	qAMYb/N/gatO1cL3fPhdg==
X-Received: by 2002:a05:6870:5b95:b0:494:7af4:954b with SMTP id 586e51a60fabf-4f514a64378mr4950728fac.19.1796912648233;
        Thu, 10 Dec 2026 06:24:08 -0800 (PST)
X-Received: by 2002:a05:6870:5b95:b0:494:7af4:954b with SMTP id
 586e51a60fabf-4f514a64378mr4950717fac.19.1796912647864; Thu, 10 Dec 2026
 06:24:07 -0800 (PST)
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
Date: Thu, 10 Dec 2026 06:23:56 -0800
X-Gm-Features: Aa3M54rTBt2e1w5EoKaqNF20GzS92a7MV2p0vgvYB9kAUWG442VhHri4fFhamig
Message-ID: <CACSVV010qEzskfYv_aAcEmfTwHe2mpJWvibs1psd-+W5PH09vA@mail.gmail.com>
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
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1ab609 cx=c_pps
 a=nSjmGuzVYOmhOUYzIAhsAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=VZt09e6tDj3jojEnxFsA:9 a=QEXdDO2ut3YA:10 a=1zu1i0D7hVQfj8NKfPKu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX9UuQFinNJKcA
 yGNPdr4Gfr7NyoZK8hIRPyoVGyiYyqES3sZMEewcnxpvTvEdd9m9JGM4ih0Hu4vzV6VN2Ez1eyW
 EtjpanXsrMv8zPgzALXd6NyiQIocs+s=
X-Proofpoint-ORIG-GUID: 4X9Yo2L0B7QjSMLSr2amAFydIjylPhj1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX0hZYoNgjuzm3
 hz2kK//YlG7NoFiKS+7YadnIu37YAzo5po4DMl+HduJWu7MGHCInEExklv9v2a/sDBA2NNlbdRz
 GoZ7tKgI+jr60zmpB844KXdBd2yqu8S2lMrkOf4s6qVmB/8UbFFuIBiHfQ3rY8chx510gel7k2z
 ArLjT/WFSfkwEeQvhpmA7+0jdznCPCcBpR2FehVxKEPz84pcuIPZGAMom63JeuRzhapET5XBvaN
 lR7NsKT/VpZPS2XVLCTl1Q/jgQs5ojmgYswH+hqhktw61Zdsc9fqE1RQAGRNNhjh1NSZKqgCNfo
 9VxCuVyY05tLflB2abUdwJ+p+i+oRZIyswD1Cx+zXuglvwnKx4B+oF/wWSOIwGRKAsyaF/dUPU4
 tfSSzJX+wscGmfQ1wRsDA8LzrynHZAKmK6vjldKVVsokussvj5a/fFF8i0CR3IgDbOp/ZnoPtNT
 s0g2kjx0VI+Cr0cSqNA==
X-Proofpoint-GUID: 4X9Yo2L0B7QjSMLSr2amAFydIjylPhj1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100057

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

Fwiw, the extra NULL check is recommended in cleanup.h fwiw,
apparently it helps the compiler in some cases.  But as sashiko
pointed out (and fixed in v2) it needs to be if (!IS_ERR_OR_NULL(_T))

BR,
-R

> Apart from that a few uses in the DRM subsystem code base together with t=
he next macros would be nice to have I think.
>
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
