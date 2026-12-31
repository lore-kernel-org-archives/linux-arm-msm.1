Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798735108;
	b=zhR3UDLsDCkuQYu5lcxBDXLpgfCPldkHp5Bq5fqcr5kZSIj6BZpXZ1453j9uSphGmbs2
	 AMIWW5tVKj4ZKeHPnlKFdAg3Mqsb8BcS5EU9rn/dSaYzVjWtDiOvjxWY+KJ11hcWyAekE
	 sDrRBU1OUASCt0RzWPnMvoZ0gHiY0OSTkGQpEA3vZOLamXwQDaR5lR726eZPkxfSHFP6m
	 zD9YNBzWt+eThhBl10+uInVax/AGGQeUNNIyEnLfPqjGHru3/D7M3i7/nsqxkbRapqd3V
	 FzFCgjPz4TIxcQDe3Gd2U+SxGuelC9NRpMvsSt46mLYgl74uK0kH2S1nFouddkRGEtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735108;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=D7ugIaGP2aWQdjpULdzJZwR8t/DUtPoj23qhgT/Qpa8=;
	b=gIhHhBII3gwa04TIVRqQCgC4sv8wRr69HQ+Lyjv3C3vraum48eIy96Cm+9r3K5o9e9Rw
	 RBE40irxaTrSXREssHBMZ+AHQTbaPLFyWUQ+u14aiMAnuZNEf9AyPI0zOtJLzfcbh9qrm
	 3jYjzDA7fwvz9pUOOKPAANfKOM54ks0re1fBQJa6YRf1RuabD57y0e+yqxca9xkF1c7MB
	 tc/WO7CLnzK9dtHPXg5qkfi6U5f4JzPD/nC0E19pxhcYqmkohNxT/0ldmsStA/azRQidN
	 c2DjHH+8kaAXOxQsE3juHP3QuI9pBD12AMbrCJz92K0pcsNL0bT+J4uptyl82GFb/kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GL8n4a74;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jK1t1qhw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 869FA606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 16:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 869FA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GL8n4a74;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jK1t1qhw
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVG1j7G1453932
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 16:38:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=D7ugIaGP2aWQdjpULdzJZwR8
	t/DUtPoj23qhgT/Qpa8=; b=GL8n4a74Tu2izvdsEJGXLzfatRDlg3HS76wIUkTv
	LZX6gz669Vy30jVyu9OWMpxPXbjNCv6t3odJfAllBFEBIXIBFgp95kUxxkPgCy6w
	CBX/Jf/QnPzpGEKET1CBAZXkZk7KLSCCh94tvmoXKxBw2m+tFhLPt/n7qCIrmVed
	dQ8wOH7w5DvHkZ58OvflPtMlASuMyYB6Q+ElCRg99uBJD/sWusgKb9aBbcBA/ZlB
	8/Z8miE62V/ZvirYbGcM+9++2SOkFJ56kgxTa+Ll0zFCr2NI+GLgyV9IYoAM0x/I
	xycBJEEPgp60k+en7jwdgXmfkfeOdOb4NrbII2fa04aCyA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bxad05-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 16:38:26 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9545d18b186so77279385a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 08:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798735106; x=1799339906; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D7ugIaGP2aWQdjpULdzJZwR8t/DUtPoj23qhgT/Qpa8=;
        b=jK1t1qhwsg6ogrgOBn9FMJ2v3jyl/Xd9/KOkOWh4/RceK5yOfvWH/gTF/9m2r75V7p
         bjjCUxpVl0msMhieeauUZNIXx/2PaVu+xWaFFwlt3YCiEOtzvX9PJ6NWzk4nWkEWUUSs
         ZeKiukhRLlnmUueYDPDBflOipxag0nP3PPvIYqpHy7Gewfirb8h0c5Y2QLFfNwPV4bx1
         cw6RTA9MhAMRdZxZiD8ufxPTPsGfFkn9Muj0FJ8o14XX0txmnRvzc/IbRbR0ynGuWSh9
         OC1vxiCvekevIeL5rph3N7PJiVxaiEEyaN8njBmg8zem+phW53w7IEaQ1n3StaCzeFFr
         xe9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798735106; x=1799339906;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7ugIaGP2aWQdjpULdzJZwR8t/DUtPoj23qhgT/Qpa8=;
        b=MNOINWoP5MGSE/glXQYLMzAvPXx0ip09T7Eh0Fbb7Yro979PX+2fN0ZnqBv5GnmpDt
         HqipQSx7sHZQ7avhqdbV5Zkxo6ZSQnwpJ4+8wxQuaxVfkmm4VuKpi1y0PgHaT68u6XFb
         YdEuDJDmueDk0KrxiZ7iPQBrK17DKyft+VYI2lVE9mc/J4sfEYieHGHOd6shjvN02M4O
         nZWsgNjh1DeJK7+shvW0JJGLmpfw+Qvort1SU14B444vomtHiGMe9NJgzK8ZdGZjK2u7
         9yj5aUV/bbYyzsuugEdw0FFioAXGjUsCMiybfWsaZ3tAHHIB1ZlewmGyufhHngXyCsEZ
         LQcw==
X-Forwarded-Encrypted: i=1; AL+hErGzXuXyPvhQo4YhxU2ohefhqrEuUPKKQCZXYvKVZ1cOsFgtdgAvGPOIBnHYtfw0HkJxJIy/ua63Jbg6nUxT@vger.kernel.org
X-Gm-Message-State: AB4q+uFVSYJsDSYN+tu5tnFKJWu5U0orhiF77caZG8k3I21wGgO4Z7vS
	M0bhXO1R6rlf4wjCjnrB9+rinz8sN8D2x8ahVDVTpfR16s0sgtcBqg9A97LFbAcaObJBEbT+G0l
	WwjPWSjPe2FXNF0kK8FXGarfVydoNzrEpkRowoLd+kC4UkCGDO4NbyVgbe8/M2ODwAg28
X-Gm-Gg: AZFdTZeUfx61yu25aQXlFdjaEcLQbhXHGHlNHZyEa7ugt1AEYyqtrBATkDbFODmU/zQ
	Bb5dzx5gIXUhN4vtPmkGttnPaWYZP8iySXBoi4wsr7C+Y1/9JdBwnZFlUfrzTkHT7PmwwDFFJBO
	z8PEB5AL+tnSpbOXjQDz4OsGyjmiLnRrbUBd3tn3umcNlBJ4F1fSMLUEIEFxviY7rngy3tsIrzF
	MAxSslayKZlekNRtQFIs8Zy0x2gy92+fDKmqyL59oQVpx05qJqy3Sy8Ozz57y9CvqRVt4J41bxM
	1PHOIHkbNiI2XYZNFm/VT6DZZ/zzX2mR4LlHMJbc1OP3P0JgBpLZP4iyw+lJefyg7vMdgCj5T67
	DSAXpLb2UQDfZMtoPVRv480wICvyJSUzj8Hcys4Tuj3gJEjIAB6gUktomVrWkURVul45f0Jcsvo
	tN3dGVSg7Umm31FcqseRGVNqNwJpIuan6qjaoc+fwxGJShOwHC4M/+fgDj4kbtNDv5KFoh5qYh
X-Received: by 2002:a05:620a:d96:b0:952:6c2b:c95e with SMTP id af79cd13be357-9562b36a4f0mr5435990285a.53.1798735105627;
        Thu, 31 Dec 2026 08:38:25 -0800 (PST)
X-Received: by 2002:a05:620a:d96:b0:952:6c2b:c95e with SMTP id af79cd13be357-9562b36a4f0mr5435984885a.53.1798735105136;
        Thu, 31 Dec 2026 08:38:25 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c42e1ac8e1sm58922971fa.26.2026.12.31.08.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:38:23 -0800 (PST)
Date: Thu, 31 Dec 2026 18:38:22 +0200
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
Subject: Re: [PATCH 4/8] drm/msm/dpu: expand CWB to 4 pipes
Message-ID: <72x2vygd46oejriojnob3lscohcsx5xcac3xexe7poq6bsildt@ae6qdkcpiql5>
References: <20261112-cwb-upstream-v1-0-a6a88d928aa4@linaro.org>
 <20261112-cwb-upstream-v1-4-a6a88d928aa4@linaro.org>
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
In-Reply-To: <20261112-cwb-upstream-v1-4-a6a88d928aa4@linaro.org>
X-Proofpoint-GUID: DE4tqME2BIQz8gcAv97eNMunW6hnKp35
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2NiBTYWx0ZWRfXyS1J5gu/Qc/O
 vxX5WfIbzY7/w0fcJLbUMcx+nioa2HwRp5lSCWvcpBazxJ50qjp6bNtFgtJx5vZk0fgpbZOERxO
 EW5anqrsKikFHb2YIu3uv9acYFXSdNlX2esFtub9o7FCa6Hx9aqL2fxtYC9uSGQt82zbc/b4Ojp
 wn7wbgzUGnBqeG6oDZfy5c1z7BA/sso4jGZPDgVBZueE6D0BMJufucxrcqUGSkuorv44Zskyyt7
 Sy4irMxiurrIuUP9PaD+Fp7Ux2vz0Hgpynmed1nqaYPU0S4vEcvfPR1RBMDFR8biDFTd1nEG5dd
 cxpHPC1PrIOZFuWpTtcbD2s+c8t5VgA6zBJ44kBRF+xkzXqOFi1Nwl/avFyZuNwzGHiOZd0VusJ
 tgh1PjqfAw4l12ESsQz7JiIMPkQCorFgEcThvwd7hBy35y1jdOCF++PL2mcBGRrDHlfRjCTq9md
 04y778dVgNyYVtE1BFQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2NiBTYWx0ZWRfXwrnFbGm4Sco5
 Mm316DDqsPVULE8jtZgu2B2HWGQrOVHaei/Tu5W0X1YfshfkHZkANTNTpycbZ05yUU+wwQOJfdN
 ykVR07zoGmwCnbLo+fkXXW/IScudyPI=
X-Proofpoint-ORIG-GUID: DE4tqME2BIQz8gcAv97eNMunW6hnKp35
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b368502 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=KKAkSRfTAAAA:8
 a=crh1OhNK5hPhdXUNsSIA:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_05,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310066

On Thu, Nov 12, 2026 at 03:52:05PM +0800, Jun Nie wrote:
> Only 2 CWB is supported in topology currently. Expand to 4 CWB
> with dedicated CWB counter to support quad-pipe use case.
> 
> Signed-off-by: Jun Nie <jun.nie@linaro.org>
> ---
>  drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c    | 4 +++-
>  drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 2 +-
>  drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c      | 7 ++++++-
>  drivers/gpu/drm/msm/disp/dpu1/dpu_rm.h      | 1 +
>  4 files changed, 11 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> index 09563a766390..7ac2cdbce8de 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> @@ -1423,7 +1423,6 @@ static struct msm_display_topology dpu_crtc_get_topology(
>  
>  	if (topology.num_intf == 2) {
>  		if (dpu_use_virtual_planes && caps->has_3d_merge &&
> -		    !topology.cwb_enabled &&
>  		    (mode->hdisplay > 2 * caps->max_mixer_width ||
>  		     mode_rate > 2 * dpu_kms->perf.max_core_clk_rate))
>  			topology.num_lm = 4;
> @@ -1443,6 +1442,9 @@ static struct msm_display_topology dpu_crtc_get_topology(
>  	if (dsc)
>  		topology.num_dsc = topology.num_lm;
>  
> +	if (topology.cwb_enabled)
> +		topology.num_cwb = topology.num_lm;
> +
>  	if (crtc_state->ctm || crtc_state->gamma_lut)
>  		topology.num_dspp = topology.num_lm;
>  
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> index d455845ba14b..11eae4b19684 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> @@ -56,7 +56,7 @@
>  	(MAX_H_TILES_PER_DISPLAY * NUM_PHYS_ENCODER_TYPES)
>  
>  #define MAX_CHANNELS_PER_ENC 4
> -#define MAX_CWB_PER_ENC 2
> +#define MAX_CWB_PER_ENC MAX_CHANNELS_PER_ENC

Can it be dropped completely?

>  
>  #define IDLE_SHORT_TIMEOUT	1
>  
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
> index 4ada16cf8610..9519cc59e9f3 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
> @@ -240,12 +240,17 @@ static int _dpu_rm_reserve_cwb_mux_and_pingpongs(struct dpu_rm *rm,
>  						 uint32_t crtc_id,
>  						 struct msm_display_topology *topology)
>  {
> -	int num_cwb_mux = topology->num_lm, cwb_mux_count = 0;
> +	int num_cwb_mux = topology->num_cwb, cwb_mux_count = 0;
>  	int cwb_pp_start_idx = PINGPONG_CWB_0 - PINGPONG_0;
>  	int cwb_pp_idx[MAX_BLOCKS];
>  	int cwb_mux_idx[MAX_BLOCKS];
>  	int cwb_mux_idx_start = 0;
>  
> +	if (!topology->num_cwb) {
> +		DPU_ERROR("invalid number of cwb: %d\n", topology->num_cwb);

Why do you need to read the known value?

> +		return -EINVAL;
> +	}

Separate change. Or rather why do we need this check?

> +
>  	/*
>  	 * Reserve additional dedicated CWB PINGPONG blocks and muxes for each
>  	 * mixer
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.h
> index ccd64404f12d..9b2ea51608de 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.h
> @@ -62,6 +62,7 @@ struct msm_display_topology {
>  	u32 num_intf;
>  	u32 num_dspp;
>  	u32 num_dsc;
> +	u32 num_cwb;
>  	int num_cdm;
>  	bool cwb_enabled;
>  };
> 
> -- 
> 2.53.0
> 

-- 
With best wishes
Dmitry
