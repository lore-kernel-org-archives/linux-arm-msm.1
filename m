Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387685;
	b=QmHmjSYAM9WuTzVjXxBfDIxpF0+2bDI4nY8o3smh38OndQMIo6Y+Yr3Y6A+4OYvi6b7W
	 4dvRjNaRZ9q+tTf63RuYBxFCPwy9GLPbCMZLHM5h7+MDang0zvrjjaxjWtrqWSE5zWjzv
	 O+bzAaId5mMR3iC7duZLLKDDJuQ391UylZiunStL8ZsCPp70MmC2+pa9zAVwqC0i0f4X2
	 j96xLaAbAWA6exfoZL9+fupE3DSZwUVmMeWWwXo4afgdqWAuF/l8LJBXbWyYROReZEbm6
	 wp8XGl2CZay0WUcnMSJ0NPEAOESuEjpNsJsAyjxlmW0YLQT47t08ES7qXxAW/invz5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387685;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a5tx2lShPP2wsTa1tHvglhJRwEUVOzr19372InCeUU0=;
	b=l+2HTuWhTXMT0M9yv5S7bO4oy33voI+1llnWdn5EDmEVCF9DZw4Xg9Z9D4tMhHiMQj5U
	 wvGH1l05VwJ4VNK5cfUuR/YaYJoDye6Q2jEqEJqWS7VVjWQe638bOz4/ejqZPuB72JjY5
	 Q1D2pko2n4RCZ9tTc/W01VKxG/aom/ACtPWUrJofmzzA7TjBq8kaCPmohCy7vjOpolxiN
	 v2Rv9Hcmcd1Wu9F4Tm8Nh1l/Aljkc0MZjFih0cMdhC8iFW2u94qyamrNYjFEAI7x8GL0q
	 LfEQI7M49sDm0OCrtzIVqFw5BdVvVmAYIej5KIFrFoRlcyxi2tEByDfY6eflYotYdlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VCEHKuJ1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NsacfFlM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE8A606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VCEHKuJ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NsacfFlM
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bDOY2548832
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:21:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=a5tx2lShPP2wsTa1tHvglhJR
	wEUVOzr19372InCeUU0=; b=VCEHKuJ1lhNVaEeH6TkeUbyjvmSQC9hUxBg5kX75
	uMADoM3csUIxW4VpWfHD7pv3zbdW531GVh8lCtXRavgza5GQaHx5hDr0wcFHFd9l
	bQgK8oT8VXziUp2YcsVEL1tF3PbVZ2GVnQdkaIBx7uxhZ4zD8KgoWcgxC9kx3BPD
	rsBM/lLjc3uzUNwJ6onwPSPH1VW/Y11bLgHoeupIujSq1+WPyg6d4XKviWLV0scK
	Ws04SBbylCjrMnmoO1mIByUIQLCVcw73JqE7rdvgQF7Gp/tYCIyOElXX9jAyea2r
	03zhPdrgeJW6mw/qjICxeG0PxYuR9c5Cw0v6p5E7X/fRfg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh08f7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:21:23 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1383723dfddso1596752c88.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797387683; x=1797992483; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a5tx2lShPP2wsTa1tHvglhJRwEUVOzr19372InCeUU0=;
        b=NsacfFlMuHgXZxkXIeysVQwoImQUWQegIuMh6FUoQseqf1xfQBr8gqUgxCMqsEKaFy
         uog+cXJULZE8CmP9c6JXacSm1NSPRt0jAJmhkWtVclqulv0byptwJyuyelTBZPeo5NF0
         FahpStdBENpsC4jU1a8oRw9MBdGg8uj9mH01gX2oIbOklUdgc3k2oGbsecFv/WpwcbGD
         sTR/9xB3aMFG8e+s8iEYS6lMmCgw4wC4m2SyVsiZZWTc30wT7L65nc0T+S5CnfU0KVKi
         vSCSxfsNIxqBC6fKUjq5D/sDA9Rj1sYUDInYVUnpcT9D/J3G+I8Ev2mY6IqOI9gxBzVM
         CkZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387683; x=1797992483;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a5tx2lShPP2wsTa1tHvglhJRwEUVOzr19372InCeUU0=;
        b=bhmwkP1tEiLAEtvxW/vTUOi+1SIik82wRDywK2ah+2O9ke8+lD6tRl0c03U+HkDRgQ
         leyqX3C1XcFie6KXRqPDbit6XX6G+sQcX5IANAAWoh+iJiAHuKgJiDaVzPj+L99+Abjn
         a1dRNLjJA9Uz1VSsnAuxPZlfadZ1lwi5YW75P/9g6468cSTycf9laxCUrCxYlWx1cxPn
         ORnX7RGoZMib0ufdwK7MWvG8MrUuedPcHK3/oSucnIv9BHXsU9wz8BHGh3lYXZucpOQX
         W0wBMhpDBo6SBZ5A3PP8gktMRVBBU05pj3GAJ4jDCziJE89wzkGip1OZ8pUn353V+rb4
         C0CA==
X-Forwarded-Encrypted: i=1; AL+hErEjPq6ouIA2+u5wc5S9sYiTOUssBnyDiRC5D4D/7Mjf27lgpy2v/fgRXx5MKBRSsIkzKUPYdabNNjAjwZNE@vger.kernel.org
X-Gm-Message-State: AB4q+uHD6+VkWKQvQ4YguDvP9/22ZKVW+LzwQACNx2mIrdZcPEdgxWdZ
	qM7ohYHf9S/YXlzn4sVj/zprBl0eJM42ITcwS8BzEtZwpP4KTmstVkHqWMPA5P29HFRljzN8Xh3
	m7qoSzIvkfDM8TC+wFBImAxh62VKbuP4UB9gjd48ZQJ+/mEni2JeZO+BPjUBa93smXtum
X-Gm-Gg: AZFdTZd3S1hAfMXjaVSZN8u2FhI/0vxcgmXmqpNJKXWNfcWXgy3BJT7Kqvw2+6swLiK
	0iGSWlyDI2NzrrkD7wjBA+42h177Dpq1Dai0/hCSSvszoVD+SHsNwoPGGVbhMgRKo+NjxL1XkjS
	rwsG+XpLuMxerFKWZE3Gc5e8/WYnOgz8oomEWoBRzSsSGkFX8cTprNoRBPKLQnJ7ZMYx4xYyffw
	VLmkZfEnwVjdZeNsD1HRqKODriWlXU9lSxXTvwUPC1xkMJtPJIAU/l+U5EtldJwvk9I0FLdN+H+
	7725vXJWOFlE0N4b8CGmIaSLzPtc/QUYUN5/1TRVJKgHEmzL/plaqWog2tNbTk7DdklG0c/y60s
	xn/BtFWPIFm5ye8FWmzbK0tDTSAsUTcPp8/7KnPE3wsXfua1PtNgRaE5SdD9If00YhX+DtE0sQP
	bCJS+u2bDMkMHF2UaWLm6QdI2LLN17yYeWzSXLv7Dm
X-Received: by 2002:a05:7300:3b03:b0:386:b0f2:fb1a with SMTP id 5a478bee46e88-38a57699e93mr700388eec.18.1797387683259;
        Tue, 15 Dec 2026 18:21:23 -0800 (PST)
X-Received: by 2002:a05:7300:3b03:b0:386:b0f2:fb1a with SMTP id 5a478bee46e88-38a57699e93mr700326eec.18.1797387682511;
        Tue, 15 Dec 2026 18:21:22 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm6222820eec.24.2026.12.15.18.21.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:21:22 -0800 (PST)
Date: Wed, 16 Dec 2026 10:21:12 +0800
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
Subject: Re: [PATCH v2 5/6] drm/msm/a6xx: clear the GMU TCM retention on
 destroy
Message-ID: <ayH1mHYTE0CXrmJ6@YUANJIEY2.ap.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-5-c54133fdf882@oss.qualcomm.com>
 <155ec48e-0b6a-498e-ae7e-5740910767fb@oss.qualcomm.com>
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
In-Reply-To: <155ec48e-0b6a-498e-ae7e-5740910767fb@oss.qualcomm.com>
X-Proofpoint-GUID: 62t39GyrdJcGD_Q4ytDMllT4QQUQxdVC
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b21f5a3 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pkDwUD0b_EcSOFUrwfwA:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: 62t39GyrdJcGD_Q4ytDMllT4QQUQxdVC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwOSBTYWx0ZWRfX46SPeepdHuPN
 pHr5h/t3KkQEsYDbggLR+3tNoCL2PxDI0aYCXGZ/ZtHiUtoBpvsm8yuTPMYMwq4s3XkT8kXfabm
 8rL6W8xpHN7z6mG07Dg+NtU1v246hjU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwOSBTYWx0ZWRfX+4uV6YzotDxK
 iMhxvYCu4fo1sPjl1yM846bgQtV632yRhqmWvaWWwMQOxOwFviGbIzQ6tJa5wWyu5yiv8s8j+fX
 v6Cc1glOJgMnVtKeSNv8m0FG28RhEdF2dZAn/Wynxsr/aN8gVVZT8OO+vH7V3ZLveAZ1llnRpTU
 QUC/KGwJ1qlzYbeSPsQrzfCvwAU5qJctSIN0KZNAXCHkzkAk11IB+5CLqwc1C8qbN8pQdTaAhrQ
 lDW35z2txC4qV735GwsxRCU3QVRD1Bk3s5tU6r+D+vMtRxanONNpl5MqKBvMvC+MwKPlSFt0v28
 zhuG8Pcbn194bt0c1B7YOFmkhRbjGtCB1KJYFZETNjuFHNX4f7kBQuOtNjLRccedRqYs7qcgmOw
 T8F9W/mTNc6lfSssWEp5FpGZefEjW2UCezRzkIsEJaMGyxMBEd0mKau5aIBLhoFFAwe2ugo8ohq
 jFwJUYatMgPfkOzdk6A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160009

On Tue, Dec 15, 2026 at 01:17:07PM +0100, Konrad Dybcio wrote:
> On 12/15/26 9:19 AM, Yuanjie Yang wrote:
> > On a7xx/a8xx a6xx_gmu_resume() warm boots the GMU when
> > CX_MISC_TCM_RET_CNTL reads back 1. The flag survives a GPU unbind/bind
> > as long as CX stays powered, but a warm boot skips a6xx_gmu_fw_load()
> > while the icache/dcache/dummy buffers of the new instance are empty, so
> > the first GPU open after a rebind fails:
> > 
> >   *ERROR* GMU firmware initialization timed out
> >   *ERROR* Couldn't power up the GPU: -110
> > 
> > Clear CX_MISC_TCM_RET_CNTL when the GMU is destroyed, so that the next
> > instance starts with a cold boot like after power-on.
> > 
> > Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> > ---
> >  drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 16 ++++++++++++++++
> >  1 file changed, 16 insertions(+)
> > 
> > diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> > index 48f61b62b58a..90d4bd72f9ad 100644
> > --- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> > +++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> > @@ -2182,6 +2182,22 @@ static void a6xx_gmu_destroy(struct a6xx_gpu *a6xx_gpu)
> >  
> >  	mutex_unlock(&gmu->lock);
> >  
> > +	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu)) {
> > +		int ret = pm_runtime_resume_and_get(gmu->dev);
> > +
> > +		if (!ret) {
> > +			ret = clk_bulk_prepare_enable(gmu->nr_clocks, gmu->clocks);
> > +			if (!ret) {
> > +				a6xx_cx_misc_write(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL, 0);
> 
> This differs between gens:
> 
>         /* Turn on TCM (Tightly Coupled Memory) retention */
>         if (adreno_is_a7xx(adreno_gpu))
>                 a6xx_cx_misc_write(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL, 1);
>         else if (!adreno_is_a8xx(adreno_gpu))
>                 gmu_write(gmu, REG_A6XX_GMU_GENERAL_7, 1);

Ack, will fix.

Thanks,
Yuanjie


> 
> Konrad
