Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860982;
	b=i/BgzkWcM7nFaKrJNcCd8sFYTeGpj7Uda79RV4IsYqQA0ufLlMc6jTjWeOgX32e+Tyev
	 0eIuvxOOYMDyeIBGI1fupkTPyAQyhJxf9fuc5u8I/jobJydvIYnS7V2Z4HDwtAF0wdr9n
	 L2xY9ASSou74owkkI4+1lexicVrlMAMIsaQeLW7C+PT0YTX1nZALFdi3WeqdkwSJmeDqa
	 pWn6VSf0VR+brrVQnM8zE0z5C7BzffMI5505pnS3MyIH8eV8EY5jWV7HZtY2HVWz+p0zr
	 JpLGL6w5yWTOS1c01p6jDMi/g1Al/2B37AosslOIOUgORXLlaE41Dymjl7tnUxfuO0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860982;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XZGJcDHy9jryV0Js91CRsBrV57Z+azwqJr2K0KKGL6I=;
	b=R/PTP66UITjpK7IgHhL76bdT5u7e4CKC0qF7Bz4hAzsOVdae+rTc0S54wm1bplL7sxR9
	 +7cRQ2Vq+fWsCZKBTwoL+HZo9xu2Y36JXmQkW2UT9jW1UYY8m3fYXB1R65/y1o1FO6TDE
	 qL0sUErUHxGTtbBQhYyYMbp/WM5ilkL0KyrLCkhvWfTDEv792wGx5eTl0EPhJINYf6K+x
	 jXXQGU8dSz3UwakBoxlYZcCwmngcZRuS5U2PFPPKqAs3NgmNLp07Etfo2GiwWuYf/oY8m
	 dvew9swJYpArGb6bWbY0QG3Pcp9g5USh1FUOrQ2x7CFky7ZAOcJ3xXfB1EVm+2ZsjaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQdXzvCQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="R1SuRX/b";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E12A606A333
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E12A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQdXzvCQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1SuRX/b
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV5NR3464416
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:49:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XZGJcDHy9jryV0Js91CRsBrV57Z+azwqJr2K0KKGL6I=; b=DQdXzvCQcWEef8JS
	M+/rEHRXydhs9hRssw6Lc++PdyQVXufKFkeCCSYVaj338mrOkvqoxIezzV5D2ezY
	Xny67xuLenN2DjlqWUH+NY5HzOkdI6QGE5BxrHsa+uSLj6wEyzffTaHLq1mERWRy
	RlHaoaQ9Jx83svMbhkqKQo7IUW1585+TuO8l1b8M9oqbz7RlyNEp/Wm89jv/vxeC
	uatybrzQG946Du5tEyQQxC3KoIpso9ghLw6Oij9mzLw11n6zbZt7tGge+cYo03JG
	04KVOCqmhBV9b7iQi8vqkG2Ol6gxbZayRhJwawH1/Y41FNtIo2x/jZv/hdWei9cM
	b4L6eA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wygg0p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:49:40 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9531089004bso31428485a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:49:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860980; x=1798465780; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZGJcDHy9jryV0Js91CRsBrV57Z+azwqJr2K0KKGL6I=;
        b=R1SuRX/bB872MtFT6Y5PwmuxO0GWomxM7OqXt2vovoiKGEw39nV/kA/hbT/50JfcRE
         DEg49/U7eBRZm1u3Z6/jOVubthK90YXTDMffhfuNuzX/rTNa/aqVKWKtxCbPsDTes1FW
         NhSKwgq4gfrrWv9/3fIgt2p66Gl/xWAuduS7eBjhCZE6wJIgAoARpjO3KsUnONf5ms2S
         W1K4VUoMA8vM9xE5O/ErO7yb9L87xXkHh9R6vL/s6WcWHAf12BqMnJtbcy2LP6AcI8Ov
         20LnblJSMdi3g7raVJuxungSuPz7OL5BWPFJQqhmREi+dTmQYlzwIbqjFy3HicsotfkL
         t8mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860980; x=1798465780;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XZGJcDHy9jryV0Js91CRsBrV57Z+azwqJr2K0KKGL6I=;
        b=hP7iyv2zgZ98w3UdS76HAZnOKKmTPn5yW6K8Z46wNqE5LFBt7BcmPw5tsZcRK910Zt
         8exye4rE9q76Kvv47/evwKwWsXcEYf+uzW/0NCcMeIOl5dpzqwrTf+4w3eWL9VQ1HYsy
         j+i5bXnYtoTjjJjmsfwYiDean8O033014VNnNGaYBQWfuaKOY0+9kgspQoOBk9E+jlF4
         pQdbTrDqA89hrYbAWlOhcVwZ6hxtt5ILhsXZgeuZbL4l/yWW87Y+enf72VaFM/6uUXfl
         xGsgMnYVX+yEP9LvgrV7vi3zin2G6qY/Xr4F/Ehc5u7n2o/BMPI/lSvytmpug801UL00
         aMAw==
X-Forwarded-Encrypted: i=1; AL+hErH1LFaA3OB0R+csJlpMPJZzQ9LlPvTcVvCLZdPvToCkO7tHLtY4czJF0PyW/0wTrrOnf8dZ2aWlzY+Fr1Wj@vger.kernel.org
X-Gm-Message-State: AB4q+uE3Dq0H6qybI4JUWxodNJ9a0FBqOu27J3b3rXniGIhoPqPvU1sA
	M800cfc6utx+KjBbZkOFY4dmtrl+elkvzhEu+S1aKYxsavPQxZZo4Pmm0uTqWk4U4M8t8mdPEjX
	H8oHviUxc1Z24KKma4IhOczOArCxALQXQNauuNNnL4fl+zxT+5IQFjoNrOzdNWJ/l3MkpKi0koo
	at
X-Gm-Gg: AZFdTZdt974dHXWambvufwUb07z/5r8fXUpkywgXnr9/cbO5KeF7ZcguK11TVnMeuoi
	5NkQnrrfu/Jt+gxwawW0nv9FCzmrZFg8JukUtriTBcx0jXIs4jBgoRdwuH/x3UFveLlISPRZ9V8
	UTn9+QwnoPg6J6/Fnx/BbFHBvP9/EkiJZqZJ73GLejjuPAHeucCs59msqhFzHOlbpoc55X492Yy
	o9uaQiaAHJFNocFDI83/h6ooRefIWCHHpT5kn8WzGjZymMVG5bJt6Ex1h2sHCTB89liwqYjuBfr
	8b/Vo/ULktNDGqX7myzQRbZBPIqgW51N+ORIIleATpj37VcAzcIWW54GapidDMSqBbdPClDwr9F
	n6KQzUcEo0G02mm4wK6+vfsAt9KSa6+vLkE3jObw/Apbj1GNgCO8VAGmZGc1eQEhFYMwbBJ9MB3
	mWC+ECoho4mqR1DLECxsDLXK/hAHIcMVoe26e0+ndgR1ksioxUxlmMQ5+9Fiq3B7OnNXaPFWw3
X-Received: by 2002:a05:620a:28d4:b0:953:7f8f:94c6 with SMTP id af79cd13be357-955a15b8af8mr1605885a.13.1797860980157;
        Mon, 21 Dec 2026 05:49:40 -0800 (PST)
X-Received: by 2002:a05:620a:28d4:b0:953:7f8f:94c6 with SMTP id af79cd13be357-955a15b8af8mr1596885a.13.1797860979609;
        Mon, 21 Dec 2026 05:49:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9e5cfcsm1507163e87.45.2026.12.21.05.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:49:35 -0800 (PST)
Date: Mon, 21 Dec 2026 15:49:34 +0200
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
Message-ID: <m72q4tni424tkaxn53jqlhoq4kjgb5pwfpn575pkgpsm5v3kek@xvbktg2xca22>
References: <20261008-lm_fixes_final-v4-0-fa986071c3c1@oss.qualcomm.com>
 <396781e8-8115-4524-87a8-ec989330ce4f@oss.qualcomm.com>
 <a768dfee-fcd9-4c67-892b-19c4f73817ad@oss.qualcomm.com>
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
In-Reply-To: <a768dfee-fcd9-4c67-892b-19c4f73817ad@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX9upk0ThlenJe
 heUWIy3Vd9e5MUnM/Td0ZdEexM5sBsXImiFhIy/Xsh70b4AOkI0ExcexZpJ6iTb6r26iw4dxRq6
 0wJX7CXfCVj7LbGtt+DD5EH2qWwqsqE=
X-Proofpoint-GUID: XnfS5Art9e_v_Ydyjv_N7vBE6It9xePz
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b292e74 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=NcXz-rt_BGNGW2XZFg0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX9PPIHerP9MIb
 lRmDbwwLfS+y9170qkq7AfWQKMJKT80+KGLSKG24IonmOQ3biLwYD/1wXQ8UdXsgOPlN2fQy0uC
 ArTj59fTlJ5r3eIXLjByjwTuJejA/2nU+ruUbDlx4j+/UYcFFmK68CncL+3a0tkrFJXD8klvjEj
 GelfDgkJ6HiixFPaaNBxhCCEFnWf93ZvYBSGs7V1T2B3xl+fLR+gMX6bQM9BuPIFGgLD0/nLVvG
 zQGYnFD2VgD446Jd2bPJbJfWkERnL2xau5C8VEGnpJ4XN5H6G1AGkXO7HVJyDQ1qgmW/GeWMdsu
 eScj6/freL1tAnLrRBPj8pYoWSaUobJY3x+UVivDhbIQRiXSPv/IPQIdbLtgTMW/KMyQuf8VWNO
 HXI00ZWN7qn0AOJfPmOsK9iHYWyhgin13dTNVuXpeR+UHROcs8u8HFVc7g5ixdcDKWPofJwUSfO
 WhTDAg+8D8WwMLQ1AAQ==
X-Proofpoint-ORIG-GUID: XnfS5Art9e_v_Ydyjv_N7vBE6It9xePz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210032

On Mon, Dec 21, 2026 at 05:35:33PM +0530, Jayant Shekhar wrote:
> 
> On 11-10-2026 01:22, Mahadevan P wrote:
> > On 10/8/2026 10:53 PM, Mahadevan P wrote:
> > 
> > > Currently, the DPU driver bases LM reservation off of the maximum
> > > supported width for the layer mixer and an arbitrary MAX_HDISPLAY_SPLIT.
> > > However, these limits are not hardware limits meaning that a single LM
> > > can support higher resolutions.
> > > 
> > > Switch to basing LM reservation off of PINGPONG and DSC encoder hardware
> > > limits.
> > > 
> > > This revision also adds clock-based mixer selection and a source-pipe
> > > width guard for mixers without source split.
> > Hi Dmitry,
> > 
> > I missed the ongoing quad-pipe changes (https://lore.kernel.org/all/20261003-dpu-quad-pipe-fixed-v1-0-6a6a00917b71@oss.qualcomm.com/#t)
> > when preparing this v4.
> > I’ll rework my changes on top of your series, check the topology
> > interactions, and resend an updated version.
> > 
> > Thanks, Mahadevan
> > > 
> 
> Hi Mahadevan, Dmitry,
> 
> I think the LM refactor series should go in first, since it removes
> max_mixer_width.
>  The quad-pipe series currently uses max_mixer_width to calculate num_mixers
> and num_dsc. That logic should be updated on top of the LM refactor series,
> with the topology interactions checked.

I'm fine either way, but for this series I haven't seen an explanation,
why v3 caused a regression for Xilin Wu and if it's fixed in this
iteration.

> 
> Thanks, Jayant
> 
> 
> > > Assisted-by: LLM
> > > Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> > > ---
> > > Changes in v4:
> > > - Rebased on msm-next, resolving conflicts.
> > > - Added clock-based mixer selection and reused the helper in mode
> > >    validation.
> > > - Added a source-pipe width guard for mixers without source split.
> > > - Extended the catalog cleanup to newer platforms.
> > > - Link to v3: https://lore.kernel.org/r/20260112-max-mixer-width-v3-0-f98063ea21f5@oss.qualcomm.com
> > > 
> > > Changes in v3:
> > > - Rebased on msm-next, fixing conflicts
> > > - Updated commit messages to describe the actual issue.
> > > - Link to v2: https://lore.kernel.org/r/20260103-max-mixer-width-v2-0-ef5d3d246709@oss.qualcomm.com
> > > 
> > > Changes in v2:
> > > - Dropped PP and DSC encoder width drop the catalog, they are now
> > >    determined in the code by using the DPU programming
> > > - Corrected DSC encoder width for DPUs < 8.x (2048 vs 2560)
> > > - Link to v1: https://lore.kernel.org/r/20250514-max-mixer-width-v1-0-c8ba0d9bb858@oss.qualcomm.com
> > > 
> > > ---
> > > Jessica Zhang (3):
> > >        drm/msm/dpu: check mode against PINGPONG or DSC max width
> > >        drm/msm/dpu: filter writeback modes using writeback maxlinewidth
> > >        drm/msm/dpu: remove max_mixer_width from catalog
> > > 
> > > Mahadevan P (3):
> > >        drm/msm/dpu: split modes a single layer mixer cannot clock
> > >        drm/msm/dpu: do not assume a merged datapath when validating
> > > mode clock
> > >        drm/msm/dpu: limit the mode width to a pipe if the LM has no
> > > source split
> > > 
> > >   .../drm/msm/disp/dpu1/catalog/dpu_10_0_sm8650.h    |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_10_2_milos.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h    |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_12_2_glymur.h    |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_13_0_kaanapali.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_1_14_msm8937.h   |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_1_15_msm8917.h   |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_1_16_msm8953.h   |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_1_7_msm8996.h    |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_3_0_msm8998.h    |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_3_2_sdm660.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_3_3_sdm630.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_4_0_sdm845.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_0_sm8150.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_5_1_sc8180x.h    |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_2_sm7150.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_3_sm6150.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_4_sm6125.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_0_sm8250.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_2_sc7180.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_3_sm6115.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_4_sm6350.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_6_5_qcm2290.h    |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_9_sm6375.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_7_0_sm8350.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_7_2_sc7280.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_8_0_sc8280xp.h   |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_8_1_sm8450.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_8_4_sa8775p.h    |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_9_0_sm8550.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_9_1_sar2130p.h   |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_9_2_x1e80100.h   |  1 -
> > >   drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c           | 82
> > > +++++++++++++++++++---
> > >   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |  9 ++-
> > >   drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c      |  9 +--
> > >   36 files changed, 79 insertions(+), 54 deletions(-)
> > > ---
> > > base-commit: aac26bee2287c88af5be5a5ff96d783b19a28790
> > > change-id: 20261008-lm_fixes_final-9b9a8d0d9835
> > > 
> > > Best regards,

-- 
With best wishes
Dmitry
