Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387559;
	b=ArGdf+muPa9SflAOFvGTazP7rc+p/BtlAik6MaUDCoqTOilVZzClbPFQvGOP0lsUXpQF
	 iih2LGKn0Xp+h2k9eFh6+X85u63QBhXG6J5eEeC+bjrW9YrG26AB1TsEogyzP2X0ppq4H
	 ubKrAmzWWOu/i8wv++aga8XMvmBqxzVhpi/7XWH06+L9iZ6b33vQd4lD96A2++dmBc92X
	 9wpc5RL60MqcOeT8Tp8VG/bu5GOFTEnZ/c89rGP44oioPhUVWCG95oDR5A0U0lc2Og1H6
	 K9Bck5TBzHvabmOhs6uBUGdPoYAgdHvasZHjgu0TGiDvxsSyVX2nDO/58CqKMbQYTnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387559;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ya48ocQmU/OgE0/JjO2X3qJQfwDdOrNGe8esPlaqy84=;
	b=gRnqX18h69Co98LpsVGlWR1jmIIBuKlHQh8Jab9j8J2GgR7DD6MT3y3LFqt6GC+tD4lo
	 UGQfloKafQPFDSbuExGbO8iNVKKZBwSOJi4lzvxhedDM5EMtYyiVh4c1bwY5IKTUuAWCD
	 wE5uFJCeo5WtfQ0ZVzYhbdpNRHY5FSEvlYiqT5vCfYAdPEb67LtsK4EWAkJDC0FJmpSX4
	 xJHu0eUAxIHDopv72cl8GLMm6If75a649Orqm8u3xnRoqDBrSSXKEUklqBS5pc8WGf+76
	 cwMKMVwgJkhMQ75Iqaah2TeJPox4NAs8PRFUWFnuexsJ8JDyIxHKTOcbuLv6TitNnXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PxfeQP44;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WVZaDmMD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D681A606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D681A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PxfeQP44;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WVZaDmMD
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bB5O056174
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:19:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ya48ocQmU/OgE0/JjO2X3qJQ
	fwDdOrNGe8esPlaqy84=; b=PxfeQP44aYqHCQ0T20nZ85f0bfmQitztHb52+QeM
	VNWL/OsorwjJZ1dIdM8mNHiK1fHlROWbfVEGjItM2lAAPVEQcXqCUp2K7AN05ACL
	fGwXy1fcEJzUN5/kMQW4001H1LoFOn2j2eS45EkhNBvl0jEglQ9YknDxZKu9kT2r
	E+GkrMnnjb0u+No3UAErp1w2jmZCCaF5ybQye2D0p97IwJtw3IxM1Yve2sx9chII
	lXQpy7YvEt95kypbYQmIuTOU69vNKbgQzwU4cdNrjwyDMhQCyfF4r3e7a2C8h7AY
	UrDksFyKV1tg01gAJbVlrX1VsvLJ1nB2MZ8QTM50S4bl5g==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp59951-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:19:18 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869865a304so23390eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797387557; x=1797992357; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ya48ocQmU/OgE0/JjO2X3qJQfwDdOrNGe8esPlaqy84=;
        b=WVZaDmMDoZEvnfYFJoMdoB5zxzIUc3xRVoUVnzFrRVMJtLDWrseYvuUnF7HdQBMGNo
         1HoNW9gUa5VWalj/EA0jaIkolglZAsBUB53fmiLI89zcwAp1vY5DF/XTH046rNZ+noIg
         Ali/YfNOdn8BERb0y6za1ZN4aWLte07CvBkCIhqqimGO3HGf6yHRKJlDwgMjFOFVCLQp
         sZhUJ2BBr/6nZTQ6va/GfVx5Kmbt+A0p0wYeXjULjoTNDW5G6hm+N1/2q+Lu7hV3OfSf
         r2Y8CTdKUvybmLikr1LCWXYMH02q77n2Xf1795tznyVOyLZbbv6sEOzFjL0hK9dsMUtY
         kAIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387557; x=1797992357;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ya48ocQmU/OgE0/JjO2X3qJQfwDdOrNGe8esPlaqy84=;
        b=RFpVKRJdFYI4kjpdEPzVRFpdW9YhSpoLFm8AeJ3vZpWHx0xK+yzfs7V5J/RHLZNF31
         7E6y3+guP/xkwKI2tvyJtF0n0rGfu44hCDAWLzX4mhJiWkGC/PaYXmTh3P7rI9oUBwKr
         0q7n5vNUmnrdB3mbElbkr5DNnumDSjVzMdG+erTBQ0zwfmqnD9cLflnFxzDvOjyZXtG5
         kAyHL4QAph2wzToUwc33V3i9q/sIZ7fNkDHwAWdOykMH3d7yrS/HuWLLrSQw4RSIC8r4
         PzprItkNtkoT/1e33ugicoe/iVREHyv8vR3RkjwiFt6CkgBHH0z+ujASfgMdTx1sM+yb
         GSfA==
X-Forwarded-Encrypted: i=1; AL+hErF0UlZbqecdRX5imP0sJW+Q8A/rxp2pMCirBFqPdxlHdaY1vjkQuiQ5TDTYEn5D3TZLMYsrfSxpKztmibYz@vger.kernel.org
X-Gm-Message-State: AB4q+uFKmnSDq5Xe9R5BkgWWXxb7cdnNy2Hqh7GB24RL04T8Q1wfVrRo
	RgDl1QyClrH0KvQgebRMIFnPedzORAq9sWAd+GT38lITs0ix7fT/NCOlu1zT+2oyk2/oFucyA4Y
	owN8NU0iErxuRJcZBBYlhDzj1xq7deaa5aik9W/nS2x5+Xn25PIRQ66CciFyBtXxfzY5/
X-Gm-Gg: AZFdTZfFDJKxEwWErpQWqAQawcNDaCmKunwZgFKv5s1a/yP6L7rkZXOoGBGtgAqL+TK
	ucHZIXea/s2LClrxkj7b78ok3lq8syhKzBJhVOqVbv5BBW0uywd6zf7I4xTsC7NkXJnLOaL7BU+
	I+Ig1ZfnGWpzYs7wS59D2TdVpNFQPkY0Xv5xnHY9HDj7A3eLaC5YRFw470nGd0If6t43LMgKqYZ
	15WbczPwOBpKE1DYb8qzMNxeDtHOLsYJNXsjSTY1kfv4hW6dkrTEGLWu0dmGknU+MzLFZmWHJM0
	DmhFCblZJX5U7bIhcMHGcfgcxF8h35K+QxczLfmk0fE+DDogcsg8aWI8ADgJcwWMilEEJYYf54O
	LmIhXV4vYe0PR/59VfUynPGtW8BPGstzEWwSq0qg8JtgCF4SOfVA85kIEbfjWj6WioK1CvtJHIq
	805taZ0CKLSuC0WRusa6y+nmYi8ls+rY2+HB++tDM=
X-Received: by 2002:a05:7300:3b24:b0:389:e910:b742 with SMTP id 5a478bee46e88-38a57807183mr809999eec.32.1797387557323;
        Tue, 15 Dec 2026 18:19:17 -0800 (PST)
X-Received: by 2002:a05:7300:3b24:b0:389:e910:b742 with SMTP id 5a478bee46e88-38a57807183mr809959eec.32.1797387556726;
        Tue, 15 Dec 2026 18:19:16 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3cf81sm8229673eec.20.2026.12.15.18.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:19:16 -0800 (PST)
Date: Wed, 16 Dec 2026 10:19:06 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Antonino Maniscalco <antomani103@gmail.com>,
        Sharat Masetty <smasetty@codeaurora.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
        stable@vger.kernel.org
Subject: Re: [PATCH v2 4/6] drm/msm/a6xx: free the preemption and
 pwrup_reglist buffers on destroy
Message-ID: <ayH1GrUIoTm8thzn@YUANJIEY2.ap.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-4-c54133fdf882@oss.qualcomm.com>
 <e362c7df-0622-48ce-b830-1f897ce38e86@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e362c7df-0622-48ce-b830-1f897ce38e86@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwOCBTYWx0ZWRfX9ruZv/51XPAj
 7G3zHFzB2psv2dMbGBZ0eBZN3nCn+KyzPZIbw1UI1SOAbfVEWZiL58JVdJgKI/yOK7r2Yt6jDPp
 t8LttiPMYHk/rGUR7/ctQQB/QC0KCjA=
X-Proofpoint-GUID: JPPIbz1Y0hJsNb011rKWGIgPz-B6rWpx
X-Proofpoint-ORIG-GUID: JPPIbz1Y0hJsNb011rKWGIgPz-B6rWpx
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b21f526 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NUwog3nIsQywJ4i4n-QA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwOCBTYWx0ZWRfX+awbEyyQcb7L
 Rr2zvZTYCYNVu/Gn3fXpn5CET7oEUrPO5HyHN0WcNy3E5RsYyMHsN5pZPXi0Ic6e28Upactz1AX
 MhSEk/mJHVaOdwJJvR5l7ZAtwq5llkrRMw5UoGGbzTLfZVTqoVKEohJ2bMrmYm3ea+VqETUWXTt
 SH6le3vCsf9Dsrg5cKUHQGY0R+hDRfHYW6qfJlYvVBE/29COCDtU1+GIMQgH3JRJ31+L9Ub2FmE
 e2h12Igz+PY7QHM5sMDTkKYiuwDavGqVRRvpHvgVo9rAnhR/WpuEYP4ixZ0Wc41mERLtdHfrCDo
 cpGshrhhoSKUBrPmOuP8P+0HeupGyKLHJSW7SZM8RapLYh86QFcHnI+Bf9WNuCHEpKfMejm8GsA
 +2lQ5hIrZBGfiUBiEmqhX6SqZqdoiMrPGzaqCfvsk+wpB2bg7DLWVzO1Z4tjNx/gJ+Zd5Widxpl
 f1uXCvlf2p5Pu+GWuKg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160008

On Tue, Dec 15, 2026 at 01:13:09PM +0100, Konrad Dybcio wrote:
> On 12/15/26 9:19 AM, Yuanjie Yang wrote:
> > a6xx_destroy() never calls a6xx_preempt_fini(), which only frees
> > preempt_bo[] anyway, and never frees pwrup_reglist_bo. The leaked BOs
> > keep gpu->vm alive, so its SMMU context bank is never released and the
> > next bind of the GPU fails:
> > 
> >   failed to bind 3d00000.gpu (ops a3xx_ops [msm]): -28
> > 
> > Free all the preemption BOs in a6xx_preempt_fini() and call it, plus
> > the pwrup_reglist_bo release, from a6xx_destroy(). Allocate
> > pwrup_reglist_bo only once, as a6xx_ucode_load() runs on every
> > adreno_load_gpu() and would orphan the previous BO after a failed
> > hw_init.
> 
> Can we cleanup as we fail instead of a "if (maybe someone allocated
> at some point)"?

OK, will fix.


> > Also shut down the preemption watchdog timer, which would
> > otherwise fire on the freed a6xx_gpu if a preemption is in flight at
> > unbind. Do it first in a6xx_destroy(), so that the timer cannot trigger
> > a recovery that would use the BOs freed right after.
> > 
> > Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
> > Fixes: 50117cad0c50 ("drm/msm/a6xx: Use posamble to reset counters on preemption")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> > ---
> 
> Sashiko is concerned about a possible race
will check this race, and add new fix.


Thanks,
Yuanjie

> Konrad
