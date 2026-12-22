Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797933257;
	b=okqwWXPPWubFaLj9ygeTKx0GVSCS09vxLcHzuFePUXYlfTRd0ssBfKYlufV7qEuiDGlq
	 9efzmCKIwZy821usO+GNwcU7sjpCf660wIs6NwIZvgjAm6UDag4/JUtUoeNK6GpyQWMqM
	 YTOgA+mXHBQYdt+cEKoJQx3w24k11pIy+l6DnJskNU9u+EynnNCrXJc5ZOktZrboHHvHA
	 R2GhrUdcthrPWwiFselot9QSIxdtenLGtDjnf/kJzaxZpa7MrN7Gs7nU6gY4LEivqfNrJ
	 xEazybzlBGPnKxaRk7RFylrcwtWjBF2Na1TUKEVtlrhSagBcca2+lX7wGj9CURIFmyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WvQIwO4AtiulxaEV27PfBCwnMF3N7PKLPP/gLSeqOEQ=;
	b=VfE2bODhcJjGdUsWfyk9pP+iO9PZwQh26FGLSr0ri0EgP0wUa6MWNMilHJMemHfbDltf
	 NnJzy4h56liT5PD4KPwd8t6WBnbRwuOaNmULAyR2+pAoD9Ak8Sc20YZTa2RQqfEP0BIBn
	 ZJ9VGRZXHDH+BOMJSwoIKT7jNk3B4fJlTrJJ2AgGSI+BlnHpyqbgnbRX4vxbbVCxCicdG
	 IfEuhG9h9qhuK1ccOSEY5UeZBR4Ld+97GrX3WZJpFx9BgQzBqwSjRjpgSp+C+gx5mEERd
	 5avQw1B6473PxkddpZ5qpzONBPMKA3Hh0aoqVfhAiIQYUThXqU3ppyashodsg2EQH0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DvkgXpNt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yp0dOVZg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A6F606A333
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 09:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A6F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DvkgXpNt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yp0dOVZg
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9C4ql2794329
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 09:54:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WvQIwO4AtiulxaEV27PfBCwnMF3N7PKLPP/gLSeqOEQ=; b=DvkgXpNtMfNiDqbm
	WRQ+IOJ1Wcu4TMiEOWcVu3gidBJWd5GtM5i7CQ5fvrm7kBVc9Ie/PVLnejZ1cknt
	dWTVLAYvDTlsmPvXGwCe68b835Vl7jb909316vmgIr7N5Da4C8/K4yPvzZQnQzrK
	HeR1MUf2+EJWZi9ZUWFU5kodNS6jJAZwetKxoCktMnb1tNKKFa9jFK9f7zR71Gko
	tkM2VY/v6vwiyPCJ64HOeGCiSTYdMeMOVbho3SXVj2DLMJrGewRHjlU8cbfR0R9g
	ofWR3L8nnESmznsTZC+MzuPgV38YXx9a1DBAF2A2CYe3Qb496ms7Y4LMV7U91lhG
	W70K3Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqaw6je97-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 09:54:16 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-952cd9b0194so115840485a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 01:54:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797933255; cv=none;
        d=google.com; s=arc-20260327;
        b=IWGh3vy1+n/clPksAcvVpX6PrUpA7FF3PDLQRbypIXkIU09JoWH1po8YqdsM4+Juuf
         17ejNwRHnY1JWFBcT+VXvJwAc9ljbuD+Pg876b/M4R88+fKZ6OCk8LYw0YwOr0+Z3Kk7
         cEzXpwheK3keQOWOEakHqt2V/IGiqB7HjQD8ctPkXHmdCNTPBgDkU2/iazVs5bZSYBaV
         vu7yeqXIf6OA1G9fxRUGMulFGvY5K290CHNYj6sT6Jq/+4HOZTxSRkTIb287henT9x6C
         GbUmqY+5FqZOQNiVVvPdfPAlf1fUUySCtvGVE7sSys0BP0EfDmAp4oDhQv6Ppp4dvT5o
         Ip8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WvQIwO4AtiulxaEV27PfBCwnMF3N7PKLPP/gLSeqOEQ=;
        fh=6OIY+6gA7nf5zwi8bnlWr/pzFIbiAk7H3chDnMu3HIg=;
        b=fwWeulb09FAn4s5GZv8un4GjtA5xknNlEchbf8nqP+Fy3whPxjr5AA8LjShuXODCF3
         aqXWEEDjmSzW4BjNScG0pi2F29F/0vN6zI0tAdJ3aWXMQlxNO0uc/Y4GZIiIN+rLit3d
         ifF0DL5CkpAYeaT+u1r3mHNscPZlgy/4KUc3SP5oHgQQ/gpciMgGXeHApVQxkFaPJ4XZ
         Cycw+17M0AMN/aqj42j0zOr3cFhfmZY1+qXmxrKgUE2hNoAWVKSWgEVFGHwZwLTqahVg
         9sGoWQSuoPctpFQsvXupLZdKXn4PMyWDJoehoRzk7m9ye3TTuHLhacT40+7D5Qaueiy4
         qfSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797933255; x=1798538055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WvQIwO4AtiulxaEV27PfBCwnMF3N7PKLPP/gLSeqOEQ=;
        b=Yp0dOVZgnbC9/zRKXw3IdMxClVEuEA81iMJ74BIKkeedSK89wvRrqyykTRlF35sLq7
         F0wUoHT6QucFeQL2a338DvNEnRNK9mSaKVDOOq8cG6kyelTStYARO9BE/7WmlfyvEB/9
         XWQm2plmWUI/T/OZ7iJ1gHZh4EnqtKgQDN99OLYV8PwSdopn9BzjVIBuQ9c+BDuyjRwN
         Gf429cGqrXg+ev2ieB60jiL+n9CzJIzKDOHLj4xBcf3a4m52ybwqPna6MMtTMo5BfFQQ
         8ygGsdXSwlLJOW0LO6HznPpIYS4PJuCUltmjlmeNB5n45jd63vLkn7La8a1VXsmQmq8h
         qspg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933255; x=1798538055;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WvQIwO4AtiulxaEV27PfBCwnMF3N7PKLPP/gLSeqOEQ=;
        b=a94cyKdzsI4Fcr+DHUdyASiAuTzuPe/k6reYX20/Z1l4QAzsaimjuTfkmYA9YwKQAN
         qrXl7e0bQvHLmInMisSD3ZI9l17qwTt1iiWXeABjbWuVYDZfuKpF9Wa1B1BHvgfIWIAh
         o9ovc5ip8BxwuoT1kBLNzwHn2/fttDOPVUaA/qXw1cs6O12QKOxh2GFaBy0OMxd7HA95
         LT+0pT2TntwDhLnCei/nw38H7ceNZRX3S7DtjvoB1JtcUlBoODMeG9XQMDam6djJnPcG
         S4ZdOlqERygVyD9sV2jU3SDOfCwiSZs5wnliL2+XCzM4tXd7yxfDgft+rliVHucFSavR
         HDLA==
X-Forwarded-Encrypted: i=1; AL+hErF8+AFjEB+xmIqbh9+fEfxi8Tq+CgnnXvndLmXfotpGK0iHFV3pfSKIBZuPdy/4YOLQkqTzoF33OVE4lo0g@vger.kernel.org
X-Gm-Message-State: AB4q+uGoFTaOZIa6MJi40Te7CDMjkMAwIekAsoLlIAuyAiWvf7eVxZDm
	Bij6RHYQIuT+QcbGJ4Tsfg5Z/ljnnDGMt64KmNc+oVKuSV2Dx9YbL4MyGC7eDqA6kImPtCJmFG0
	IwvCprfMfkesuva4EjWLHSkQq++myH22d2O5M0TyvGkaavrXB7hzwqjKeInMnLDlmfstLIJpq8M
	2k9aaSKp9v23hFU7f7KeNzphfv5FXEUpVhY9ziIvQM2rk=
X-Gm-Gg: AZFdTZcPuPsqzps6N1zddcvqnIyer+HuegdefaM3H6WUEPC+H3GElEPAvH0EOxs2u97
	12N+TNGIK/jsxqTtJ47JGKDEixBTHyN5mXp0FW617nkFaY7XB/3SgiGQpWiFGg073P3JWUqgfYC
	aA/E6xq6A0kPg4Z0SydJzf7L5siMC+3jXCIBTbOrg1VF0rNm4l/8Y2xcTu7pbNqgDDPkwuiQI6G
	UdxyQ30TrFSNl6tlD3C1cCPeUjG30LtgCJWEUr+2RANf1Bt6btYEvvZQ3lOyaqSFxNMM2You9lb
	ykXgiEAoNAnndtD45iRqBrtpEDIY2AR+aR5WE04=
X-Received: by 2002:a05:620a:17a4:b0:939:6dea:4f1b with SMTP id af79cd13be357-9562c9bdd9cmr217888185a.49.1797933255359;
        Tue, 22 Dec 2026 01:54:15 -0800 (PST)
X-Received: by 2002:a05:620a:17a4:b0:939:6dea:4f1b with SMTP id
 af79cd13be357-9562c9bdd9cmr217885185a.49.1797933254862; Tue, 22 Dec 2026
 01:54:14 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-fix-camss-height-clamping-v1-1-08f4bd28eec4@oss.qualcomm.com>
 <7a3f240a-2cdd-4f65-80dd-1d532ba51f4e@oss.qualcomm.com>
In-Reply-To: <7a3f240a-2cdd-4f65-80dd-1d532ba51f4e@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 10:54:04 +0100
X-Gm-Features: Aa3M54qaSFlgnJtDdd0YuSRwlRxfWP_-AZRQSLE9oO0BdZ8OmjfdUBXH4opo9ew
Message-ID: <CAFEp6-0LW3rMubDxn3BCr+3OCYEyu8ew0rn7B78qkvegwGTayw@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Fix frame height clamping for
 line-based video nodes
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=SPbXx+vH c=1 sm=1 tr=0 ts=6b2a48c8 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=yi-ThM2nqcnrYOoldvEA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfX/PorlHtV5eyJ
 GwT7KD/FYCLJS/AhakC97bNnSEDfAXAJQ6oaB25K8G4woQkoUeaVZXPgT17rjtIhcLXybv1nd9m
 pr+0XiJDGN3k9w6NwZcDyzmYmklJEMk=
X-Proofpoint-ORIG-GUID: 8HyCN7sHRzRnnzWX80oFJ-tgOXFhEvOs
X-Proofpoint-GUID: 8HyCN7sHRzRnnzWX80oFJ-tgOXFhEvOs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfX/ZG2vFDDInLe
 4gsR1n6qlYcYyblmmCjlxpkzlqxLe+rC8LHbZ6XTdtyi911bkz0t0qOYbtDfqKGs3twCEPLkayA
 Xei+cSTTydW9xZ71kOH2mL3sJQWphyvt1wl8/36gg30zNs0G8n5fK76tDRyNdI4SCTW7UEPF7eK
 V5D+3tq3lV24QPJS43YRoYFl/R1zAlhICDR4nnELXJrdBrFdRrjxXeM6bGaxKbmMmGbsiWEsout
 +DiE00hqwmhmqQq2ELOnVeKZCjqwofKyMtPd0B4WFYieUEW15T+M5Y3ZxK7lv8CJRaaOBfDwXFX
 Hr3S8ULBr/y8TIS4EnQZtEvEXoDKILdRK+VCZCGaGRKLIRGURVIlzYeo6kSSOScOIVSnZPe+G56
 oJGEsOEm3iECdOXM9mEDFK51ZZd6DU2tlFvTxY4k7AMhwligHZIsriEEYB7A4o5wATyD7yrCEc2
 ns19R+f7Gv4ladJ53hw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220023

Hi Vijay,

On Mon, Dec 21, 2026 at 9:55=E2=80=AFPM Vijay Kumar Tumati
<vijay.tumati@oss.qualcomm.com> wrote:
>
> Hi Loic,
>
> On 12/21/2026 7:41 AM, Loic Poulain wrote:
> > __video_try_fmt() unconditionally clamps the requested frame height to
> > CAMSS_FRAME_MAX_HEIGHT_RDI (8191), while for line-based (PIX) video
> > nodes the plane sizeimage is capped to CAMSS_FRAME_MAX_HEIGHT_PIX (4096=
)
> > lines.
> >
> > A line-based node can therefore accept a height of up to 8191 lines
> > with buffers only sized for 4096 lines. As pix_mp->height is later used
> > to program the VFE write master, the hardware can DMA past the end of
> > the buffer and corrupt memory.
> >
> > Compute the maximum height once, based on the node type, and use it for
> > both the height and the sizeimage clamping.
> >
> > Fixes: 7b4aff6f8104 ("media: camss: vfe: Support for frame padding")
> > Cc: stable@vger.kernel.org
> > Link: https://sashiko.dev/#/bug/linux-3a25c105-f8a3-4839-9583-7899449ac=
f5a
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >   drivers/media/platform/qcom/camss/camss-video.c | 8 +++++---
> >   1 file changed, 5 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/=
media/platform/qcom/camss/camss-video.c
> > index 678d1cae8dae..02f339ace4a3 100644
> > --- a/drivers/media/platform/qcom/camss/camss-video.c
> > +++ b/drivers/media/platform/qcom/camss/camss-video.c
> > @@ -476,6 +476,8 @@ static int video_g_fmt(struct file *file, void *fh,=
 struct v4l2_format *f)
> >   static int __video_try_fmt(struct camss_video *video, struct v4l2_for=
mat *f)
> >   {
> >       unsigned int alignment =3D video->bpl_alignment;
> > +     u32 max_height =3D video->line_based ? CAMSS_FRAME_MAX_HEIGHT_PIX=
 :
> > +                                          CAMSS_FRAME_MAX_HEIGHT_RDI;
> >       struct v4l2_pix_format_mplane *pix_mp;
> >       const struct camss_format_info *fi;
> >       struct v4l2_plane_pix_format *p;
> > @@ -494,7 +496,7 @@ static int __video_try_fmt(struct camss_video *vide=
o, struct v4l2_format *f)
> >                                                 1, 65528);
> >                       sizeimage[i] =3D clamp_t(u32, p->sizeimage,
> >                                              bytesperline[i],
> > -                                            bytesperline[i] * CAMSS_FR=
AME_MAX_HEIGHT_PIX);
> > +                                            bytesperline[i] * max_heig=
ht);
> >               }
> >
> >       for (j =3D 0; j < video->nformats; j++)
> > @@ -515,7 +517,7 @@ static int __video_try_fmt(struct camss_video *vide=
o, struct v4l2_format *f)
> >
> >       pix_mp->pixelformat =3D fi->pixelformat;
> >       pix_mp->width =3D clamp_t(u32, width, 1, CAMSS_FRAME_MAX_WIDTH);
> > -     pix_mp->height =3D clamp_t(u32, height, 1, CAMSS_FRAME_MAX_HEIGHT=
_RDI);
> > +     pix_mp->height =3D clamp_t(u32, height, 1, max_height);
> >       pix_mp->num_planes =3D fi->planes;
> >       for (i =3D 0; i < pix_mp->num_planes; i++) {
> >               bpl =3D pix_mp->width / fi->hsub[i].numerator *
> > @@ -541,7 +543,7 @@ static int __video_try_fmt(struct camss_video *vide=
o, struct v4l2_format *f)
> >                                                 1, 65528);
> >                       p->sizeimage =3D clamp_t(u32, p->sizeimage,
> >                                              p->bytesperline,
> > -                                            p->bytesperline * CAMSS_FR=
AME_MAX_HEIGHT_PIX);
> > +                                            p->bytesperline * max_heig=
ht);
> Is my understanding correct that pix_mp->height represents the image
> height (i.e, number of Y rows only, in NV21 for ex)? If yes, this image
> size clamping based on that looks incorrect, if this is a V4L2 memory
> plane consisting of all the image planes (Y and VU)? Do we need to do
> the clamping based on fi->vsub as well, like this function is doing
> above? Btw, this seems to have existed before as well but we could
> consider fixing this, if we intend to fix the buffer overrun fully.

Yes, at the moment, clamping is incorrect for semi-planar formats. I
think if we want to go further, there is some cleanup to do in that
function, will do for V2.

Thanks,
Loic

> >                       lines =3D p->sizeimage / p->bytesperline;
> >
> >                       if (p->bytesperline < bytesperline[i])
> >
> > ---
> > base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
> > change-id: 20261221-fix-camss-height-clamping-4f1dadacb4fe
> >
> > Best regards,
> > --
> > Loic Poulain <loic.poulain@oss.qualcomm.com>
>
> Thanks,
> Vijay.
>
