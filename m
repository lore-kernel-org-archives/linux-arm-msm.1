Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796553118;
	b=SYe6TQi9ibor9ClfoJLqaIJZwET7dmOnyR1s7Rucj/sRiMzt5qt493EZGWag7FD1pIly
	 O+X1+02WP/maUi7NQWHbEXEw8dDHrx5A92t3i2SBaUXbZMcmO45HOCsoH/klbGjv5bGTl
	 cCyEjP6gMKIRGnHTFIQWKXi1tqNXuuZozPYEAxuvyp9YLMnr2uuXtCdzy0uInk+eMQXZ0
	 dM5Hbd9RW0Zd1iyBK13FqqcEuDhTzEwSe0F00NfygUHearb/FsiHnPEwTUEczxvwIMrbf
	 UGpg6cJ62bbOnztglN2ylVfeQ67vo93Dnn5QSGj4kbmOdtCHBMj243GlzR+YvpgHv7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796553118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RD/eTJN7pW/gno8yumPbDrqDlCAO8eFvlrtr/9fFW50=;
	b=iCDZ0A70OWYDUnqQ5YLXyWm+Kqx7+VBbpp4yZl6Hdy4BZFC0uAQ9nIaHHZQMHF0J9RbO
	 wrKVPzGAzXQx8tJ0FuL/pj4uUifzInjPRg5Ypj/mGCvN62cDQRs3S1P18zL1asdKxYySO
	 R2XSWmt81X66erNwQ7rAtoQLtZ+lAoItcYjq7GOpYLidBAPS9bH2fOTqFgUjV8geAMXLF
	 k8WVDWifcIB1UhAm4qcVgNmZfhsIHl9JgWCtKI2LVrumo+Imig9u0WqNsSUaQ8GkrpDMA
	 jcYNPHIVWt27jQU9Co6banSkeRvZ+Ig94N5YWCRZZ7/evomyqLq4AGNYdn1XCWZS7rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="i/NYEfAm";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MbVYIlRF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1B9606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 10:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A1B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i/NYEfAm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MbVYIlRF
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AKs7t251692
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 10:31:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=RD/eTJN7pW/gno8yumPbDrqD
	lCAO8eFvlrtr/9fFW50=; b=i/NYEfAmaSM2FDE9SwND5a3VpAruqMBbyTJDa4pC
	/KM9TB3FRYPo3s2/rjLCt+TewBKTetZxiZq8TsANBAP5NLN2Pg5fKifJwMH+BJC/
	tIT6z/hr2a+llFYl9SuHiXEjxodA4NdBpCNQHOQ4y5th0BzHcQx5EYBUxm83mNVF
	AdpdQO88kmdUAfCF6aXOqi/Hy9XkQlgW93W0kvvEkhylRHg/4kFszPJT8yoQxHyg
	BGVrtjyNv6+owxlcqeVLPbccKdP95/bJu5U9Y0bbexJyNR0P0/V0a12JaohwrIGy
	T8eC2ObK2UtHZF0RiED/zNLk/IE9oyu9cKbM4DvnX3oljQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk53a92-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 10:31:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a934be4c7so89054085a.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 02:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796553116; x=1797157916; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RD/eTJN7pW/gno8yumPbDrqDlCAO8eFvlrtr/9fFW50=;
        b=MbVYIlRFcGJBYkaFw32KY6xuPulXjB8HhyPAArqs/8M11CKedE99+hwee8jNpAmOXz
         bdOjJ3bIGHbjqwv0URFp7eIkKvWaUwdvznOvfkJ9qogU/DaIiNHzJugUqIfNrPEFwcg5
         /LvbI4bIahCJ0KDKHX8g6nylpwe5kJkjHz/IkHk2e5Qw9LCs7F/qQLysEq9oGrnTQwvI
         D2HvNQs11Mk3bGH+X+/lLEORw88iqeWY8+DFs2NSKGGjDyqOs+lPqC7sdQE1sw8FEjOU
         9IvJphBCvmMkXdHJkSiHZ2SBC1Anj9dmaYWu/Edox7S0G6IOGyWXcIyzY5zOAz26JDwl
         qmDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796553116; x=1797157916;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RD/eTJN7pW/gno8yumPbDrqDlCAO8eFvlrtr/9fFW50=;
        b=c0HYuJf+w7LTeTGnH2n/VRAtSN9JrSEVZnB9KMGdNiWT/CxcKs6ZwzazK6ZqHt7Rpo
         YQnLuQfooWNR9b4ZBhqSwzzGLAOSVF2c4lTmkhAVtI2ES8MhhuHPXKXhEkEGHnCbTbxK
         SIgnmh30s8jtDzO2fhTTINoNDN8xAon/zzxc0kpNjsPH6pcrrVG86DeQyPo2FMPeobZQ
         zkWK9fXu8gIMhTbsCW5h/WV0oX/DIPT4NI2fDSIkVQCe75+oZ8cBUPqUM0n++KfrrtVJ
         pibDIz1xih3Ym3HZkx/MKQ1ATnhe/gzPhtFFt8Xc1cWgRLZ3wl6bReSVRTJoSrtCimhf
         qbKQ==
X-Forwarded-Encrypted: i=1; AL+hErHClgWUOffYZWoBUob3BGR0DFd4p/ozeygFKC+PQW3V8/aD29Ec4CEhfUqT/+8Um/qzKZw2EUYjY/dNePM5@vger.kernel.org
X-Gm-Message-State: APuU4Z/SIvSOZaTavlutjnhrgv0T1ilRHpUIgCTivq/5uAvCzU/U0lVp
	rGx1b6mjgRoU8fbVw0jOxJkAT6Y/eJ0hb1VtDM+zOK/po4/l6VSmXOVpiLspUdiYbrXwfNccdFN
	dCs6jCN4HokUW/WvTMdqGIRUdbyyIZgC/6WdJOKrdYJxphCvw/uq5BGz5TIVdBHWARLiA+PGOIW
	gf
X-Gm-Gg: AZFdTZcsPj1/8iXsZNEuKlkUcf7GB59mDuMMfdWLOOF6lHmqT182eSfl5aacg4uWbTj
	xWGTVT0LY+73+QB7gPdmSncthGKvG7z8bd3VFDk8lba/60IPAftOE4TkEqh/w5D+b4j8+FR3FXZ
	BPK4VH2L2MpdI9AkfHf+U889l87J8NtO2s3C7QzG16Xt++NYH6l3A/xuKf2ivS91ZNGNeM9AVV9
	WCkgjDyOwfgX1Asdd+o41Y/7lqXKWKhnjZ3Py2sWk02i7IdoWuOXpZawSDblKVHQZraIliwgFdF
	4bCwwWuoZN0cWULNZ6xkvKx3kuBpdRTP5ZdyYhT89m3XT2SWe6bmzY9/o/c9KXeabnyU7gKV8OW
	UbptQR68hhd8l+jkjX+SxAekjlK5uuu+5cdQtPlWoaWgmzZH4wJn25QYcDLHJotOThyl8shRDxh
	T3+bko0bjdrQWnDjmPQhwOe+UqNTwIMXW26aBQS53WxFjSIMVPfGzkBpym5Pxi
X-Received: by 2002:a05:620a:3944:b0:949:7427:5e7c with SMTP id af79cd13be357-94a82e1811bmr1053818085a.81.1796553116017;
        Sun, 06 Dec 2026 02:31:56 -0800 (PST)
X-Received: by 2002:a05:620a:3944:b0:949:7427:5e7c with SMTP id af79cd13be357-94a82e1811bmr1053815485a.81.1796553115548;
        Sun, 06 Dec 2026 02:31:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ffb49sm26402411fa.40.2026.12.06.02.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:31:54 -0800 (PST)
Date: Sun, 6 Dec 2026 12:31:52 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
Subject: Re: [PATCH] drm/msm/snapshot: Do not keep an error pointer as the
 atomic state
Message-ID: <3wsstsz2kct3c3s23ndfumwfimtrhev7un44amnnk4gktnjlcd@hlkbbanvi7c4>
References: <20261127093052.1338722-1-a.s.protopopov@gmail.com>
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
In-Reply-To: <20261127093052.1338722-1-a.s.protopopov@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfXxWTQ5cZ1uXEQ
 MYwHCLvSQgJ6S2ohQIJ4jVz89Wgc+FJShtu2Pzcnzyrwy8B2G4SY3Yj4q+3LZASZZ0bPMhXQHIi
 lDpt0gcn7derpfotTH/qAtX39FbO/bY=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b15399d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=bSuD58uzutuf4MaA:21 a=xqWC_Br6kY4A:10
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=9zHriXUgrAVd39IroYcA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 6atbLUGnuZNhzdQtwR2QXmzllK5OGiU7
X-Proofpoint-ORIG-GUID: 6atbLUGnuZNhzdQtwR2QXmzllK5OGiU7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX7DcKTLyZ/iPv
 XOj7+DeVyTzNXQI+mMqgqbE0RGpRq5P5LVUjDqeKyWieKQVfXzC1dnFilrQcOjnMR7BDwpUYI0v
 wBpJpLI8EzVTbbQnBSSCnXec8amV2bhjdzjXRUM6PYWh4zrBpSrtIriE02IkO/A6wyH9hMT7rQ0
 Z8PxP8tVy6G8OI6DZd1eOvOHZOsIVfHAsP7ACVAWFb4VsQ6hGKlmhI7zuUx5JsIEXDbuPrFbBVT
 o8O8eutln5jNb2ZK4WB+5mjlNLRiQAxdKB7IIFCO2gKsskQ1xao9O1SrjYITUxxQTi7RrX2Y75U
 3rTjS174gfUYy3bPkV5M4MVN3nTjtlj5rju6cwk9eyzc/yLLCwxZMsEKF/+DH3QZJ9Io6qTGK17
 t8svvV5u1iQUMHRTwFbken7vC0fNVXO+AovsvlhyfTlinDLdNVvcmYNGwVZv11KFu3FWUm2CIxK
 yTKUSCDGh8PFcRYoEFw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060034

On Fri, Nov 27, 2026 at 09:30:50AM +0000, Anton Protopopov wrote:
> The drm_atomic_helper_duplicate_state() function returns ERR_PTR(-ENOMEM)
> when it fails to allocate.  msm_disp_capture_atomic_state() stores the
> result in the disp_state->atomic_state variable without a check.
> Later msm_disp_state_print() passes it to drm_atomic_print_new_state()
> and msm_disp_state_free() to drm_atomic_commit_put(). Both dereference
> the error pointer.
> 
> Store the state only if the call succeeds. The snapshot then has no
> atomic state, which both users already handle.
> 
> Fixes: 98659487b845 ("drm/msm: add support to take dpu snapshot")
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> ---
> 
> (Just accidentally bumped into this, while working on BPF stuff...)
> 
>  drivers/gpu/drm/msm/disp/msm_disp_snapshot_util.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
