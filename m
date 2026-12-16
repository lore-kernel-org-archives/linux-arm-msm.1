Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797426659;
	b=HIJkkKJKb6gDAg090sFq18UvRpWf5KAmJ0DQiWpR0b2bNrW4HU1LyEK82uHp0qp5ebG2
	 aXglsgfpL681B530qI1nXw1wPJPiONVDRPbNjPx4xtuBaby4rO7sb9iZV5xHPYO2rnCI8
	 slKK9VCT3cYZiGTsdVLe9an/zuRvHV+l9cHGmorPs6tJm4Yohb+92u7GwWvepHmVFoMm8
	 zTOVXpZDj6L5EYaLj99Cy77qdZi1BUAotFzMKSCZGHFXMz0a257bp1BLnlGRe0t1aU5Ez
	 BQQF3JcrH6NhFDUFQUE8QP6Pyow3Dc8VIVkAOUT4xr/A83U/uyMlcp8pRNu57AN2uCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426659;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eBKZeFwBXuHLiEaOOmjJrhE1WTa4hvSO96NW4jHZCOI=;
	b=m8SZA1b+m8MMZxfzT5FGibpnYJguDk5LJuWiFdNah7sILdQ77hNuwypLBSSoEFCQlR5I
	 XgMR+IqJq/bAmjb80HT+X9e+37X5sSqRyJUBiMDPK3c3eVFrHr4hLtevHelVQQwGJsl58
	 Uo2HAV/DXbkOimcUbdZ28smZDw51CLeViHKjrwZvQaEaY2cStj/l9gPNnso/it4KLTS7r
	 7kpuMXymomGoCuINaMfd5AtOVnTc+XvuGiaqfOJrRQ5lIRil/f3CtX5ww34um41qD5Qw0
	 Uar3IHqMXXuaObAMTmFbmjraZNVtfG24lbZ6tF6GbQSi+SH85iOHVwfQN9exdS5ys0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YG499ABx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCV1BpRL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B45606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YG499ABx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCV1BpRL
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbFPR3909904
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:10:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=eBKZeFwBXuHLiEaOOmjJrhE1WTa4hvSO96NW4jHZCOI=; b=YG
	499ABxMIgaMacCrve+L2yse1shr0Oz8k8lBNSSyj+EfP0fstyZr6fCR8t6r6qe8w
	dchm+j4vvBNNXTJs9V/85kZ8HhM/jmkiXMl4TKYAUgZAE+sxbiQuJGTYvG5sy8Oi
	r8NcR8wOTb3v5FWVy7zgQeZfguoIrPoRP1NmaODFyvWnpquTBPcXyFMs5x8pq3B8
	9na1uN68WsyUNsBCDZQeG1DAzkDuX1IcPbRe3o2wf9huTPuSVaKRWSpRjDomFh6/
	lnlhLxtfPIaRBY09bzJSpp1ZsAfoMOT3uuOxSZIBFzkRdESgyGxNar19THe3b6Ls
	0DZLZxEVm6j9V5++JoyA==
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2uj9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:10:58 +0000 (GMT)
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-4ab90cdf747so2427936fac.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:10:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797426657; cv=none;
        d=google.com; s=arc-20260327;
        b=lWnOsta1mLal5Onau+nNOwzW6v6O81F2voAw/49PEVJKFBEgEaaHmW9tkkHYAKeYE4
         D4u9RwYLY3wMeZm6NaNhXY4jjdqtD98cMfLouVkSDvrGK1cX5OT9MU8u4B1rI4Gqvz+u
         R3l/Ky4ZFmb3MEVXxmRnIA+VI30teWzPQpYgDwoK4NrolQw9Guq9LeWUnbZUB5GGfd/t
         CQf7Wdq3w60huVchN5YRMZpNxCateM55UHvPDxHbRDZIUHnJWRIpEER/LzNUnTxNRI4i
         7XOHepzH8v9eFETCht1uhxrAuEhgtEKeZIpwGTCPrxndbYxC+nMpsz+N7z3pLzBqcN62
         wfAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=eBKZeFwBXuHLiEaOOmjJrhE1WTa4hvSO96NW4jHZCOI=;
        fh=l3UR8WX93L616dIxG3JiBpK0HkCpYmb+IUV1TaHsvIY=;
        b=BO3+CXkPB3TTTj9pQZ4TOtkrhXGKkHdgSd99ICAE7EIxO15ij95hIrgs9JJFJni56+
         un7t7DQC5UbfgcLhjdBa7U4h6RFbvfwMr91VmNRfc8YdwtTYyhcR/1kfoM/pgrWt1NRo
         GM3DTZZSy6JuyLvoxKafS2zdl9963WDUmvFkchSlSGWVeAY/Bv/q2lWzDDMOVVREpZSC
         RhiiR4p8Q3FN9qQwufAVeMe0wyrnDKkd6DWjhFEAND3/8aplaSK06wbiGg4DZCIK/fgz
         z6gsl0YkNw2vAmuBsNT8Jy+UQxbwFAHMgURw4y1FeCrVrwxBIj+CxUnY75zxJj8J2z6R
         Bcug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797426657; x=1798031457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eBKZeFwBXuHLiEaOOmjJrhE1WTa4hvSO96NW4jHZCOI=;
        b=iCV1BpRLeBhmRVHVbyIoOQfscn6hHmLW0UYKz2B5mxyf3r7gvUC/Qzn5wJQ7+T/wWL
         Kyogz2fvXHS62204uxeJciwUcCqNw2MhjwK5syKd4VUGApIj7BL6Gw+2OCJMiBVbtpZe
         lhuA23NVpyVdHAzJSZjVcdmNLi3dwyLJZmxHAZz+AmggReulxPpIcERKkVFQC4hfeCa5
         0Gin+zE979P9yN8D4a4TwjKMiTpW70jfHS18JIEBCPci3wYyUSr6V6in60E9Zv7O9I74
         K02Qltx55qzEbseavBCQFlglccHnPoY8OsgIZbFdXQZdCGFjvWLJ3O3a6u3IYkqnwB5f
         GjKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426657; x=1798031457;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eBKZeFwBXuHLiEaOOmjJrhE1WTa4hvSO96NW4jHZCOI=;
        b=lCvc4uZy4dJkV0IfnzdLjUo36CcfhDhFEOPvV6Y5x2yF7LW1wSq2X2NWDmlQCgrdWs
         gENTYd0Ia+2AJHTT/npTHI9xF33G9aZ17mSk3nD/s7c49n2B3kRnTXd3GtvUzqMhZVpR
         bPfJpHAUvC6TbUP78wnks1lPr0sEAjZahxkJ9x+7xyaMDzOpwc+AQB6AYHPqoB52CdrK
         WgSC6X428RHX+WxACprfAFXZkD2tiWaetQlS0Wh/TPeyiOwxotUyl6NuUiXtHOUiQ1O2
         C8Nr8HB5E/SXNv9shWykq3kKnEO7t5AjB1I1AQDKYE0Jmrm+dvdtuirshfPipm7SqKwk
         n9fQ==
X-Forwarded-Encrypted: i=1; AL+hErHJHaJJKLbLkl4hlZZhYWM9z/lkvtmvJFfhIWFi8sSHK2PRkrsXNaIILJ+o3HowTWLR0gDGNFYWdTAbXFBg@vger.kernel.org
X-Gm-Message-State: AB4q+uG+xCfpRblmuGNQCCwl9E/vov5GDFHkSc8mpqdFjiWoQt7nf47g
	s/ICbEtf4rfrbRORbDmTWZUliPLZUtU3RogtGpzrkCwv3j/0Jn+/d6ZT/VleozEaYTpZH1KqL4P
	WiVRzJ2BwMNI7miqA2eFUJZ7YmwXslUAV5fj3rBFNyiPqLBQUTfG9UGzTu2qANHi7UcfJc2g0Vs
	MpLiBjl4RtRC/JwIszcBLSzv4r4Hw+rGiNm9zdN1adbms=
X-Gm-Gg: AZFdTZe0D+nz3VdvqG2FLLBCDk+NwFPirtESjNGJJaJa0XiiBib8XRxlqFQOqPcqvlW
	jhJd/QFSHSp/8FvgIok+AoEcoYDG3/8MgpKpBNaVyOFP13LF58v7uQ7bKtsV+k0bjzY5PJ7Uknk
	cE4FLOesJkeasVCzEtWFFPDKlLer9CL0P1bqgwOSuMBNCH4/CK+1wZOVW9CKDUuLpRvktdum2dR
	L2EYBC5+CN6cyMVqE/ay/A/J3E3zwLG
X-Received: by 2002:a05:6871:341b:b0:4ad:5c5e:5e79 with SMTP id 586e51a60fabf-5092234f80bmr1580617fac.17.1797426657315;
        Wed, 16 Dec 2026 05:10:57 -0800 (PST)
X-Received: by 2002:a05:6871:341b:b0:4ad:5c5e:5e79 with SMTP id
 586e51a60fabf-5092234f80bmr1580591fac.17.1797426656836; Wed, 16 Dec 2026
 05:10:56 -0800 (PST)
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
 <20261215223743.233144-2-robin.clark@oss.qualcomm.com> <8e6efc73-9f17-455c-9323-df8823199e2f@amd.com>
In-Reply-To: <8e6efc73-9f17-455c-9323-df8823199e2f@amd.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 05:10:45 -0800
X-Gm-Features: Aa3M54pWl1-QjMu3o_GlV4nwWIbMkr4RZOVY6HMCnWqGVEBijVYq1x2XsVrogS0
Message-ID: <CACSVV00fhY5S0xgk4cp++FcRP4L6X9aa1cLeewh-yMfcb1mgyw@mail.gmail.com>
Subject: Re: [PATCH 1/7] dma-buf/dma-fence: Add cleanup helper
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        freedreno@lists.freedesktop.org, Jiwoo Kim <arpe1618@gmail.com>,
        Connor Abbott <cwabbott0@gmail.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        "open list:DMA BUFFER SHARING FRAMEWORK" <linux-media@vger.kernel.org>,
        "moderated list:DMA BUFFER SHARING FRAMEWORK" <linaro-mm-sig@lists.linaro.org>,
        open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: w15eh9LQ5zXq_OoYKfahxDdl2FJUGvZx
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b228de2 cx=c_pps
 a=nSjmGuzVYOmhOUYzIAhsAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=KYGn5dTgTlxWiKzkOHAA:9 a=QEXdDO2ut3YA:10 a=1zu1i0D7hVQfj8NKfPKu:22
X-Proofpoint-ORIG-GUID: w15eh9LQ5zXq_OoYKfahxDdl2FJUGvZx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfXyOGXvOKEd0YL
 z0tTVM47YdK+wqT7hqx0OXh8MehE30FjKZtBcO2LN/anQyoWUgN+YAIXAbn++Vr3Yl981KTCro8
 D/R7cJDYWrjqBgwikNA+RwEwRK+zCqs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX5LxP+k9KweNO
 44fPRtkIzCSTsGC7Fzw4TvPXgxYCzqwAjUWa8+LuQnYNMuqQFd2ucfz1TEYxT5X+ifpodfv9jhU
 mkoZGWG3gImhAZS9tXH7j/X1jyh9JBa1l535KehhOUvxuwYCLusJPnXPG9KZ4NrH6O+ccUWEsZS
 iIuCf832xJiHwYDR60bVQKRCL6IYQnlS0fgSQ3CqerfHP7Nc3d78phGzb0Bq/lgmzYwuZHc6kUc
 CfuXOP7STr5tJaYRBYsy5pZQ9efXj5zV2+n+zV1ji4bcZIRNf+CztrQ/Hos1X3W1Dyd78rwapdd
 /GqJZq3T8pGcEYhOxmFduwnOXpwsbyxMbCI8/m+IqXup/L7syY8iMXvEKVlfQBDu3CA6T/fsHTV
 epZpeSEiNeLnp6C/ZWo7giu7zlN0H66sKRFMfd2gnTOlShTM8R6Uplw8kf23oWhimacG3PErxdi
 ITf6pYOM1xZ1mNlhsUg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160052

On Wed, Dec 16, 2026 at 1:57=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/15/26 23:37, Rob Clark wrote:
> > Make error handling vs refcnting paths easier by allowing a dma_fence t=
o
> > be annotated with __free(dma_fence).
> >
> > Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
>
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com>
>
> Feel free to merge through drm-misc-next.

Thanks, I'd kinda like to land it via msm-next/fixes because of the
patches that depend on it

BR,
-R

> Thanks,
> Christian.
>
> > ---
> >  include/linux/dma-fence.h | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/include/linux/dma-fence.h b/include/linux/dma-fence.h
> > index dd07d128adc3..93c04555495c 100644
> > --- a/include/linux/dma-fence.h
> > +++ b/include/linux/dma-fence.h
> > @@ -311,6 +311,8 @@ static inline void dma_fence_put(struct dma_fence *=
fence)
> >               kref_put(&fence->refcount, dma_fence_release);
> >  }
> >
> > +DEFINE_FREE(dma_fence, struct dma_fence *, if (!IS_ERR_OR_NULL(_T)) dm=
a_fence_put(_T))
> > +
> >  /**
> >   * dma_fence_get - increases refcount of the fence
> >   * @fence: fence to increase refcount of
>
