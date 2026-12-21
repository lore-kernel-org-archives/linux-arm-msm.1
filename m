Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861561;
	b=SCpyVLntkszyc7n2uu0hiVGVf+BlRDye1l37BIALy/2ygh231U8PXN/XNVvBcV5+FCuw
	 vzsUkouHmoQtnQVtzW5/kCCllmu6CFUeNJ1Pyfaw3CM6j8IinhWTUnPGvEwUEvuXvX0F8
	 4wvk54/ViZp11o0XKnkiFTkECnLgmoNABYKV6viNnBoFulbY606w4mdV9gd782XC0mE3O
	 KBUFHQPnokyQuXugSaOjkXxF0+etF3yv6RKi/9r85VubrZJNTIJdkvljkSSVt/38pEZ/Q
	 T5a2MrmlBuwZ5WHHQvs3uokaA+sQr/tmrPsp9EmlxcFjb1JCH3SPtayPilNnZg8b0Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yZE/Ksx9XzM3wwseACDtSQsEeboiUl4jk/Tc8+CxL7A=;
	b=sAU2Tjxr2YBDawN4Hi+gewK2hzI5UHdvcdX3XYkWFjPfQTcPt54I7M/4TAeaQoRL6iJb
	 a1vapwkgYjz4gwcyPxVej5goE9ONZ+D2pFBMxgG9XEtTUhugp64Cn99apPaqGexF6ELxn
	 asr3GhrQx2p9gdR9t5+WsL8TMLQcvy6d/73PBuKbybrwvOZRyFXD8tSTfyQH1MfmsDE8b
	 lCCl1gBO61feYvdvI1jv5KE1fStntWzEy/Atv9Ig49svnmlxj+Fo3Wv55T/7LfCSfbOMT
	 +cm8P0vcQtInRkX+k6+i0F5urCd5jx7RfqrOHJxa5OhGBUDYm5KxbpiQCVutAhoWnCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fqpyb4Sp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F74Jp1EM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B85606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B85606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fqpyb4Sp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F74Jp1EM
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV5u81886760
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:59:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yZE/Ksx9XzM3wwseACDtSQsEeboiUl4jk/Tc8+CxL7A=; b=Fqpyb4Sp91PfQFW3
	seBU0Q4Enkh84r95wopEILx53VsoRPzHuuTNX7sMpl0c7xif3DNQWIvEU1ZF0nPS
	t5Hyru+XRkse5fQCWQh6FD0JK9rP6fVpoSXWg3S5FI6iiHvASVmg3kJSIveZ+H3R
	A3zDzYfaZ2KfgI07nJG0Rb5fmlNKnaqNWVa87Ga2aMEpnIy4ilFZkp72L/6qrK8s
	LOYKYQeQzZ9xJOF+qQ20wDkE9JF/TgmmSKY3B0Tze+mHb7PRziQzQ9pVRXTqzFWF
	dkM8leeTvze0tKLDmAde1tOAe6dJulPGe/mRLuAFWlWB3CPhdDLi5Ru8MijnxRsN
	i8bQ1Q==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgx6s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:59:19 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-55bf11583d9so130359b6e.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861559; x=1798466359; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yZE/Ksx9XzM3wwseACDtSQsEeboiUl4jk/Tc8+CxL7A=;
        b=F74Jp1EMbedE5pMFOB9ULeo7rGZW1iA5BZ3Ebm1gqJVV8g2uhx/mY2rDmTsW1c1RRg
         JMec19uIESNQapo0bxwT/IRTLhslHisgJ6uFq1zz8SNSFHl6Ye/BSOilj1wKh57kbp96
         9IhhTEfwijDHZssuK/1n/q3yXVJilSxIT9aYppbglnBSeCABr0BYFsxO48dHOky5JnZl
         qXgGGlDdKiLjEyvEZEkdw30OPn1loNaR/GczYPk9gn8NB8v3Vr+1iKx3UP0M0l7ZohQp
         D/lxaqRcFDwqWqRZu84RDGvMnqGFpeuQiJ5OPZbHfx2rRT5C4dy/H07MsqBxydoSjkFF
         gU1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861559; x=1798466359;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yZE/Ksx9XzM3wwseACDtSQsEeboiUl4jk/Tc8+CxL7A=;
        b=HnSIuQl0y2Q2GPhKsT3JH/P7wENimz4SwyNlGDLOwmG8zZj2tJwNcMOP/25aDhxJfD
         NqZjAf0OrFI+4zGPIjKm3SRuYfjWMviMvzuleuDgsG8jLfkhVIDi2Lm8fbqykudc2zJu
         lb8biHoXGFpM0E2xK6tGpelMEDbkMNeL1yfnVDaFBSeqwH9JTd1efJ2txeHKoHbbv1pB
         OVUs/bxqaHkhYRG58IcR0p9FdzRzBPa51Ge7oETmSOQ7gaMa64v1Ad/THKfF1tgDPpqg
         QUapVK9lYBuOIFUaDJwrEWNVz8LiMj3MCRw3yjbPnDt/p25YLrJr4P2F58BJHRptZU6E
         RG5w==
X-Forwarded-Encrypted: i=1; AL+hErF6Rymq9NRWIQVF1cxcGXhiJBwvqaWMKCyVZ2M8CUtxcPgOd8m1rMhUqYEJx/wrgiaCSs5oPaXg0RVBhfGi@vger.kernel.org
X-Gm-Message-State: AB4q+uEqbYjz/qTUqDU7Jb+mpYe24M30+YjMGXKwwbPbORdMPzYxNcOY
	XKXYZvuN3eQ0DrKYYaE8sJra9I07U+z0PG/SrhL9d8twNxc1k11Pz1LrqzACelsDSV3TtmR8R1a
	5cs/R9rNrEWi6sLu8GYsqs2Hq0oh7nxypauLhXxYLgl5uaQHCmHeZhAZtwJFagOzZQm2K
X-Gm-Gg: AZFdTZf/VU8OZM6b1snZtWAwlqxW9NP9bXhlWa1hdoUpj/pnNtjNI1Mlpe5DI+D6nWX
	hZeWxZVE5bDyYq8NSHjGRotjk1Fz4tlhZTkvxelAbCV9vT81LyZVo4Gmyw4wRnKBkzq+4h4DyRi
	vf+R3LpkJL6EmvjqbSFsh6w4dNi6xc5nkoggj051Nkk6QdeWGImCNREGnVTEgWgKPeQYysY5kxP
	Tt6LnvagxyMdl938WzpSd6vsXRZnD35nsmRxzrxoEgnxysIZS/XIJ1IQdmgftgFChMfaJRq6QIm
	RdjsK3GH9dZg5mPx8ZtV4lK5XgeIyHuMewRq1eAHzJrIzq5Dc9cVZrCH40IUvFyNiJveGwpD9g0
	Lo2/WUA25NSlH9rbJGIH1ANBsklfBEZ/ffu2wUWphcMHAP6veg02U+w0X7pHVSFRv/6DbMhZoOz
	zZzB0pxmMdBBSJNzyNBDCd5+EzknDo5Cdv4kGPUOq4Y6ge1+FdUTaYgkokMlFnaeSTpyKrlSSl
X-Received: by 2002:a05:620a:2a05:b0:949:f8bf:b6e9 with SMTP id af79cd13be357-955a225818emr682285a.25.1797861143641;
        Mon, 21 Dec 2026 05:52:23 -0800 (PST)
X-Received: by 2002:a05:620a:2a05:b0:949:f8bf:b6e9 with SMTP id af79cd13be357-955a225818emr641285a.25.1797861138719;
        Mon, 21 Dec 2026 05:52:18 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a85bsm1446561e87.72.2026.12.21.05.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:52:17 -0800 (PST)
Date: Mon, 21 Dec 2026 15:52:15 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Xilin Wu <sophon@radxa.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/6] drm/msm/dpu: rework layer mixer allocation and
 mode limits
Message-ID: <kbkhvvgmaruqouskodznwu64nyxhavwx3wjjfakpzglujotrn7@bkhh2uwjgm5k>
References: <20261008-lm_fixes_final-v4-0-fa986071c3c1@oss.qualcomm.com>
 <396781e8-8115-4524-87a8-ec989330ce4f@oss.qualcomm.com>
 <a768dfee-fcd9-4c67-892b-19c4f73817ad@oss.qualcomm.com>
 <m72q4tni424tkaxn53jqlhoq4kjgb5pwfpn575pkgpsm5v3kek@xvbktg2xca22>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <m72q4tni424tkaxn53jqlhoq4kjgb5pwfpn575pkgpsm5v3kek@xvbktg2xca22>
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b2930b7 cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=eXM-KH-EJ40_54MY0-cA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-ORIG-GUID: B-VPFiIe22vmHs91uchBKbwsGpcdETbg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX7AOHMSieEeKr
 N98rf7CgL1j+3tkbGtip/D5NnT9zdYkY3q6LvCdRkuB96NF1s45lzDS4wT3TAH/pPPNMkSnQ5eI
 08YPNsAGYR2s6Ox4SNClMjBbQFCSo1cq+zUV6AnxahmLGzl6UJ9vNWH+m5PPULc53lxIH/Ymib5
 SZBd8IM0dY4tEav/G++n+gTiR6vq3RBWnlcw6o3EiE7QwjJVpBkrkPQnYtoge/WWKe4d1AUo/Ea
 b7XWxkp9g1vCkHbR/YdQMKeh9J+9ywc/4Wz+bZc8naQhDkuk7zAK74nG8+arNOYY64gEG8VBT7m
 Ax2BRsW36aUg2V9sSKq61bNK7SRDCm1Egur5Br7UCDOE50qZ7vEHJJHf1l6g15oPmxYtRQ1VBml
 zVq4yC2cXOtZGmfTCB+nHThds+5RY1r8gtSWXC/NizKFFJBpL5tbrSirTBXC2rCqX75ZxyuqGq3
 WrZBBrYDt6JfHDxnSKA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXzaIFxqNol191
 BY8uM5mAspmZqaPBCjIomaTGt9NdjnzpG1PLlcCvcIG7+TsapJ7N4Dzb0AwoRpC1MeM6VqLo4Zc
 bt0FjA4C0Z1X0DrEcrAxnvVOZX1PJXA=
X-Proofpoint-GUID: B-VPFiIe22vmHs91uchBKbwsGpcdETbg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033

On Mon, Dec 21, 2026 at 03:49:39PM +0200, Dmitry Baryshkov wrote:
> On Mon, Dec 21, 2026 at 05:35:33PM +0530, Jayant Shekhar wrote:
> > 
> > On 11-10-2026 01:22, Mahadevan P wrote:
> > > On 10/8/2026 10:53 PM, Mahadevan P wrote:
> > > 
> > > > Currently, the DPU driver bases LM reservation off of the maximum
> > > > supported width for the layer mixer and an arbitrary MAX_HDISPLAY_SPLIT.
> > > > However, these limits are not hardware limits meaning that a single LM
> > > > can support higher resolutions.
> > > > 
> > > > Switch to basing LM reservation off of PINGPONG and DSC encoder hardware
> > > > limits.
> > > > 
> > > > This revision also adds clock-based mixer selection and a source-pipe
> > > > width guard for mixers without source split.
> > > Hi Dmitry,
> > > 
> > > I missed the ongoing quad-pipe changes (https://lore.kernel.org/all/20261003-dpu-quad-pipe-fixed-v1-0-6a6a00917b71@oss.qualcomm.com/#t)
> > > when preparing this v4.
> > > I’ll rework my changes on top of your series, check the topology
> > > interactions, and resend an updated version.
> > > 
> > > Thanks, Mahadevan
> > > > 
> > 
> > Hi Mahadevan, Dmitry,
> > 
> > I think the LM refactor series should go in first, since it removes
> > max_mixer_width.
> >  The quad-pipe series currently uses max_mixer_width to calculate num_mixers
> > and num_dsc. That logic should be updated on top of the LM refactor series,
> > with the topology interactions checked.
> 
> I'm fine either way, but for this series I haven't seen an explanation,
> why v3 caused a regression for Xilin Wu and if it's fixed in this
> iteration.

And I was wrong, the explanation was there, I just forgot it. Sorry
about it.

Anyway, this series still had other valid review comments which should
be addressed first.

-- 
With best wishes
Dmitry
