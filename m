Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798734854;
	b=aq2mXQvwkdCNFEiu3wRvMuC6Dyjf1SvldJkmpPcI6JagCv0etLglhUk7EQIJnraoi75T
	 6YywjU3MJTjpchCQ8xcT3Kd7me13wmw5It0dWUOsho3uDlLKz7oH8ywZRvv9CcKTEzmkX
	 5NvjEAiOw1wM1kKGk30b78H7Uccjlyg+DfWnhrRct0YqywTU+pgm1j9O3G1PSQIsIZDJk
	 x0bjDQT9FojNkmm/E6YnDUA1jIB8stWpprd0yS9eScDS2/FpObhNlbnbsY1FZ+sgLAT+8
	 s5RFtqYXzHmEOiL7qo8yOJOQoeXPlNTC6RVe+sTtDE52qF7k01n9zmcH5V6asvYxt2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JBFMtiy8YbmQjo8Zm4DLv6ozFMLQAhuTQZFNFdKjeX4=;
	b=MIcfcAe6qH7yUYDE+TibDy83tlhupUqjDGOTplOD+R7tvfGBvZexoCGccZdbZerTWHXD
	 LnJkettgxWoPGtd+txgBU+Bz1xebVySGrCuaLME7Vw5Fxck4t9YjirH3hhAERLG3it6zL
	 lb5BM+rkcmWSVySUoQFEguM06UyWmc7kSAGZExuYS0ZW+VFLciWlTTVU06kLzGRLBKMfE
	 OCqlgpa2xiOzwJEJ4rArCoPt/8hVhlWGL8uAxRBqLZ5sfNSq56mrOp4igds+934NqCbC+
	 FlanK+0uTNQEzjMD2Jc06o70VE5Ukx0M5SDZP7Ducyw9IkBcrioMjJTLmJyHYBQHioQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HDpZRMUf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K6DuvGIm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707EC606A683
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 16:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 707EC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HDpZRMUf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K6DuvGIm
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVG1uQ52420210
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 16:34:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=JBFMtiy8YbmQjo8Zm4DLv6oz
	FMLQAhuTQZFNFdKjeX4=; b=HDpZRMUf0M5hJdhi2syu6mc1v8zt1FQqrQROnou/
	0U8VFHu0HUTm4wYPOmSyVFLR7FpbBeMURYgCn8zIFhAMBS2pmik0Ro6EbNI0E6sU
	XzCMEWFVnaHUG0aNj3/c6u4006unUKA5pwtMfaWMbE0UWuzj9A5Il6xpk5UtGm2s
	E5rf5mubgDmzp2lcpgjkitqnC3gR69B7h/KqNs94S5hXi0GErCJC3bzShz5WSdq/
	sSxcny3qq3BSC9k4F5CP0/ED0SuNEXhZ4L2XV7AzTAAvqn9hkccClyIkeMRBvj55
	ITpQjBSRcnYiXzYbSCqOIr0pKUAqhq7p9MRB3Bo3jD6xOw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m3bd1q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 16:34:12 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e09c4d687so1105821485a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 08:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798734851; x=1799339651; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JBFMtiy8YbmQjo8Zm4DLv6ozFMLQAhuTQZFNFdKjeX4=;
        b=K6DuvGImun8h357hIuHle5YquNXhewdTIeHuJGMt3nKDToo0xDabXXFvfxQ252jKyL
         DdAlBCaVAQi0808xm3L2R5b0eXot6AIis6KBoppfHZZ2vs2W60yT9dWzinJgqRY0GVQH
         cBvA5HoLX002c+PMQAk8aroAOn8pl4ANj7EIXnbD/DkigTDK5x2g1OqpSA5EHt4+AsoG
         8Mojb2m9sJ+TLYZDPEiO8KBlQPHGTWt/kAAnrt7dprMKwenPMC0SyH08HIBK1CwxHvvA
         vGy842atee7FeTnpc0xohU/j9L8D/g34zrpBtApXQ2GS3TQm8XOpY6LLULEnzEV85Cqr
         uYXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798734851; x=1799339651;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JBFMtiy8YbmQjo8Zm4DLv6ozFMLQAhuTQZFNFdKjeX4=;
        b=d/mzfD0Uax3vxyWR4mt8KeT4z+FPbmaHbMfgxzgvE0KbGtmZUCCpqYXTK763+trkbs
         vU3Oyp/FRa7Qz+wMF6wQhpfBcCrXbJGMFH9vQMPlKf1aF/o+7cZwZFeGX14hwI8BlwED
         /jGerCYkdOqmAe3QKvaLsouDEAc5jMIfG60Nht17QCdJBO7uSsSjrL7FKbtf2nhdPaG3
         jZuiX4HNiR3dPbG6eZEYD0pclIL2SdqnnWS/HdKI0pYxSAbHJCM6rBMs+baeWAYTDbM6
         QYpzFyqMgfDvJtjewbZoJk9Wq0+weTIMnZ/JUiNf76nKFppVXFD04sL6ymWpAfYSHsTh
         3u0w==
X-Forwarded-Encrypted: i=1; AL+hErH8CRc3W0UNZae+xa83Ms4rbLDxPVmeuKmaTO6R/e2fYrX3A2fmqmk2FZfFwn4IOeiQiIzbqser6iW12QDr@vger.kernel.org
X-Gm-Message-State: AB4q+uHX51w9/p4iz94wAF+zK72y0oN3QTh9F+5MznAPOk3dLcJlBS9A
	iYi4+bQLmOk5osviC6AqmTf+DXUKws415SpXwpOqhNzS0S826vebnPoxqmmTSGIZCo3DEgqjdYO
	xsXtr8Vii3kKIvIbyQTykTUo4x29mveDhc9ROBwzYzEcUu5aYy9Y0K7UElpE1ib0FQpe6
X-Gm-Gg: AZFdTZew6dNzCh6pSalev640h74kKxlkS4oyd7VsbSbnoPJEPnWZZuHOzbbKfRL0Ldp
	UKge71AyD/DARL6wleBbRpGfezVwozK7u12dgho/00MKPq1jdtdtjhd2MdGBUiBwvjdvTw6nnxh
	/jv1VQS/rgH/bIV50h/4cytBqgt0tzsyO8RIFgQiJI7YAKyw/o8XFhoi6P7Ek0ghvsjAhh+zQo9
	zseBN8iFagai9Y2WeKqUo3kJUcA8W1NIH5RKHJoczRPQDGLApjZ0KV1CyiD4djTXIVOjdBl7DqA
	vT8Ip2bj7Xezg6N11ze3PNBmkOi5nyRvL4fJCEIKi3eoQQiltf00OXU3JpjO21toXwje2N7ROaw
	SOWdmnfA1BpY3Z+NU/hsMRzEG+D+qZ/D7QqA04P0a0py9p2e86E9HHnV3Mq1CaS8JgfF+mAo+en
	t8tWKKtEzGbUc3xLvOd6xY2PJ4Msqaz0fxHzvHcCKjCxDutLOvvgKQhBZGQBJh6W89etb14/Ki
X-Received: by 2002:a05:620a:4552:b0:94c:a370:37db with SMTP id af79cd13be357-9562e0f21famr5744717885a.58.1798734851465;
        Thu, 31 Dec 2026 08:34:11 -0800 (PST)
X-Received: by 2002:a05:620a:4552:b0:94c:a370:37db with SMTP id af79cd13be357-9562e0f21famr5744712385a.58.1798734850941;
        Thu, 31 Dec 2026 08:34:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d1efaf93sm3937984e87.61.2026.12.31.08.34.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:34:09 -0800 (PST)
Date: Thu, 31 Dec 2026 18:34:08 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Jun Nie <jun.nie@linaro.org>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/8] drm/msm/dpu: support mapping framebuffer to 2
 physical WB
Message-ID: <hnydm3flunqrcx53f4uspxjwavin7g4rirm7jlrhbs4tinwzxg@f3um4okvky5i>
References: <20261112-cwb-upstream-v1-0-a6a88d928aa4@linaro.org>
 <20261112-cwb-upstream-v1-3-a6a88d928aa4@linaro.org>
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
In-Reply-To: <20261112-cwb-upstream-v1-3-a6a88d928aa4@linaro.org>
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b368404 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=KKAkSRfTAAAA:8
 a=9BFp1FM76i3VqIGqsSoA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2NSBTYWx0ZWRfXxD0bAY0QW6zz
 WdrX8y/LhRloAw8USWgopVA1ngGlN07TIuVMHMYcFlJjaFaMiAKLuJsKhs8iIh+Z/hFY1X9Ps9A
 FEa+yyCDP1x5FH+/SyXzStlAS7bS7hU=
X-Proofpoint-ORIG-GUID: Y0bMR6bsZ9JctBz1k9eKoMCEbHMXemD2
X-Proofpoint-GUID: Y0bMR6bsZ9JctBz1k9eKoMCEbHMXemD2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2NSBTYWx0ZWRfX6NPXVMw9LwGD
 amsKA3CUS+dsXvW2dhET80rzMaWq7pmg3JHLSudwyyh1oL8Dv1tVV5iMGsgUcMTivImSUzsiwzZ
 IKmoKZ0FdGVmdBdFLER+B2SF1NTtIDe8D1C+VmHSPAoMcPrlhw1lwGPFxKLlibHU98E2amk/co0
 0diBgMWQmAHNxjqVbResKMgfPsOwS5tiJvFeBXpxrgm3gSXtobGDiICdRPnK5akCfN0EdhXPeK9
 MKOGkZEaWp2iAmdy9mzzm60sDrK5iH6Y87NX8rK8SEZvMitlyI5OLB94QtQ6u7DXPmQ3/PGAL5e
 pBru3NVC/sDk/p3EaFAn6mNuP1NI4SZyo4HgdqGvcdeV6g8ZcOpY7czho8RkTK9I1T1+nZaRpQJ
 7ky3MDoFSNup5/L7P3r8LEt+0puzA4iqIITUbaWHM/NMptYg1VFfIUUnUbN2u/UHCrk6ojBiMCS
 m7mraSYgY4a4Dcy7h9A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_05,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310065

On Thu, Nov 12, 2026 at 03:52:04PM +0800, Jun Nie wrote:
> Only single WB interface is supported in writeback use case currently.
> Dual WB interfaces are required in quad-pipe topology. Map framebuffer
> to 2 physical WBs in low level, with master physical encoder to handle
> high level communication.
> 
> Signed-off-by: Jun Nie <jun.nie@linaro.org>
> ---
>  .../gpu/drm/msm/disp/dpu1/dpu_encoder_phys_wb.c    | 29 ++++++++++++++++++----
>  1 file changed, 24 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_wb.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_wb.c
> index 22433bfbea1e..7d3528907670 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_wb.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_wb.c
> @@ -188,9 +188,18 @@ static void dpu_encoder_phys_wb_setup_fb(struct dpu_encoder_phys *phys_enc,
>  		cdp_usage = DPU_PERF_CDP_USAGE_NRT;
>  
>  	wb_cfg->intf_mode = phys_enc->intf_mode;
> -	wb_cfg->roi.x1 = 0;
> -	wb_cfg->roi.x2 = phys_enc->cached_mode.hdisplay;
> +
> +	if (phys_enc->split_role == ENC_ROLE_SLAVE)
> +		wb_cfg->roi.x1 = phys_enc->cached_mode.hdisplay / 2;
> +	else
> +		wb_cfg->roi.x1 = 0;
>  	wb_cfg->roi.y1 = 0;
> +
> +	if (phys_enc->split_role == ENC_ROLE_MASTER)
> +		wb_cfg->roi.x2 = phys_enc->cached_mode.hdisplay / 2;
> +	else
> +		wb_cfg->roi.x2 = phys_enc->cached_mode.hdisplay;
> +

Merge these two ifs into a single one (covering all three cases).

>  	wb_cfg->roi.y2 = phys_enc->cached_mode.vdisplay;
>  
>  	if (hw_wb->ops.setup_roi)
> @@ -206,6 +215,9 @@ static void dpu_encoder_phys_wb_setup_fb(struct dpu_encoder_phys *phys_enc,
>  				     perf->cdp_cfg[cdp_usage].wr_enable);
>  	}
>  
> +	if (phys_enc->split_role == ENC_ROLE_SLAVE)
> +		wb_cfg->dest.plane_addr[0] +=
> +			phys_enc->cached_mode.hdisplay * format->bpp / 2;

+= pitch / 2?

>  	if (hw_wb->ops.setup_outaddress)
>  		hw_wb->ops.setup_outaddress(hw_wb, wb_cfg);
>  }
> @@ -369,7 +381,12 @@ static void dpu_encoder_phys_wb_done_irq(void *arg)
>  	atomic_add_unless(&phys_enc->pending_kickoff_cnt, -1, 0);
>  	spin_unlock_irqrestore(phys_enc->enc_spinlock, lock_flags);
>  
> -	if (wb_enc->wb_conn)
> +	/*
> +	 * For writeback with dual HW WB, only master WB is needed to handle
> +	 * high level task.
> +	 */

What if the master has finished writing, but the slave is still writing?

> +	if (wb_enc->wb_conn &&
> +	    phys_enc->split_role != ENC_ROLE_SLAVE)
>  		drm_writeback_signal_completion(wb_enc->wb_conn, 0);
>  
>  	/* Signal any waiting atomic commit thread */
> @@ -430,7 +447,8 @@ static void _dpu_encoder_phys_wb_handle_wbdone_timeout(
>  	/* request a ctl reset before the next kickoff */
>  	phys_enc->enable_state = DPU_ENC_ERR_NEEDS_HW_RESET;
>  
> -	if (wb_enc->wb_conn)
> +	if (wb_enc->wb_conn &&
> +	    phys_enc->split_role != ENC_ROLE_SLAVE)
>  		drm_writeback_signal_completion(wb_enc->wb_conn, 0);
>  
>  	dpu_encoder_frame_done_callback(phys_enc->parent, phys_enc, frame_event);
> @@ -484,7 +502,8 @@ static void dpu_encoder_phys_wb_prepare_for_kickoff(
>  	drm_conn = &wb_enc->wb_conn->base;
>  	state = drm_conn->state;
>  
> -	if (wb_enc->wb_conn && wb_enc->wb_job)
> +	if (wb_enc->wb_conn && wb_enc->wb_job &&
> +	    phys_enc->split_role != ENC_ROLE_SLAVE)
>  		drm_writeback_queue_job(wb_enc->wb_conn, state);
>  
>  	dpu_encoder_phys_wb_setup(phys_enc);
> 
> -- 
> 2.53.0
> 

-- 
With best wishes
Dmitry
