Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556061;
	b=BUhkB4BaS0SDxbHXsw2Q9vRta5QE31BJmpSNZ5p58ZuJ6GQLq7GANy7nQ8a85Pac9Bow
	 ptRa3Fe/vr6EoVTBjrTiQW/IuFxZLlDGkNxLhXpMjmZvIj4z0NwkANZPbRlrAS6fHJTi9
	 RDHFZ9p52td3huhhj6uAE0DfgJPbQgacUzq5cXvD/qj+mBeRQn1CDArmgm5VcMeWybj1a
	 bBDQS2Dz8btRuAtlIt58tLeOtBNNMkvhD9WtXDESwzIkyeUHtTbojjdlQlVemut06SKxW
	 1qNB70ibol4TnMsW54dJh/dD1n9saKDbOhTNx3Ldds9wzn3Ylccsmw+rAmCKfQqddGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556061;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+YZeQAC0NVNWovddawwewapL46k2aw2LR+W71iNWLTg=;
	b=QC7MRn1Tann6oP+o3t68z1kSU5Cn973FWQ9m43wEydMVo656Ws41PzwPvWhh4LCBzu2D
	 AICw797na4+HPALA+JGcLY5g+IriFOgoAUC5j6knPwmGIvKj1PgCrf7iRya6NP051keK8
	 k0trQCP3h6Y1drcmP7Hld2l2+eF3lzFljgP5c4n0SGoeIYRIzu8g9UkzH2RtIxEwYaIhE
	 RzyC6ZxBJAzoqM1BTDc0a/019dtpuI5kpCPrE/5sJ4wx7bSCOZsr8fQxV6R9XRQc7/nP+
	 iOjCcweHEecose7TWYLq6+wVk85s5DPrLqO1fzYUhTeSs9yhQ7YTmnZsVjamoD61lXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LbqYhZw6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=biHxtiTa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D5C606A321
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 11:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D5C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LbqYhZw6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=biHxtiTa
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AL6B4346677
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 11:21:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+YZeQAC0NVNWovddawwewapL
	46k2aw2LR+W71iNWLTg=; b=LbqYhZw6WEGSxbWC55/DTZGTSfCjGWHJwtdw4vFH
	s6zpI+WxXJSYajI8jVt72ljvkO0jereusqTPuBoPy4+byATMv56w/JHVbCF/b7E6
	6dSM3hhin0WgbmAawmVKYlKf+Xb8pHJybU6xe6ivzHt1S/hcRElHJLoa2tttiOzb
	FW9bN3NEtJjumShe4ZF9b3UQmQTxXTL7VsBLq4hFxq+jiAyp+6EPfyzVN4zShxj5
	jzrqgAtuaRNT+FxssdCllv6OLn3naoNEI3Fprm0XFPw6mMpZCLKDVrGKdQ1vyjkL
	A8XAOD2Hi5NLwQB8snziI/T9w2yFcFlPi12qO+sDhCRzww==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc3dtg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 11:21:00 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844cb60so442970985a.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 03:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796556060; x=1797160860; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+YZeQAC0NVNWovddawwewapL46k2aw2LR+W71iNWLTg=;
        b=biHxtiTa7wRxOEWtBF2vBf6W6MA4RBNEfPl+D1dHfXyEH8eo3Asx7E3NuM6p6nK8Ji
         kB+xxydZHytR4qJjmp32cSei44AFwMWen52XhE+lXKm8sswxPemGQCRhMvNNz5shBLDp
         ihMQ/rAinvGbjoTp7+D4Ot2T64+vfvSPqcsoS+fhAY0368ODc2ThGCFe5CsNcFjyGZ3j
         q8CJ5V6RlcmftmJdfcjLwxIwbsulaOycoe3jPrGj7wq8FLm289kzPKN1eKigYkTVFMJo
         3+qWaMs/4pCCYxLy6vp7/uN5hn7MnpNpGjh8bs3+oskQaGrbxV3gpErOmjJlTHjW0fU3
         0G5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556060; x=1797160860;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+YZeQAC0NVNWovddawwewapL46k2aw2LR+W71iNWLTg=;
        b=KFyQtgVKmMT1gS9goJ00EiVNtupAUcVFpmm/nZ6aPvvEDF7gsxwHdIJeJEzbrvjLHR
         +h6WQQ+w7enKjpR8h3Dfr8VO3SPn+95fC53JnheI48Gk8XW1fGeVhPnzW8wCK0KzdLph
         60v2/NiKmJpJ8DiUlepB9KuVQA6CboyEmsuS9i+LUX9NOtRsoiO7n4Mc19pu+zGBkx4D
         gQOSg55wqLLIFocdMV64vgj0+rKW6kWtic3FHU+RZqv5OsKFE+pOYycU/eVA8PDRRuDI
         OIy/ye4ntRd5tDuCav7yFcP8ensnbK8nB9NDrTAidwjobD+STogrAW77eVEqb02G6K9N
         Ikrw==
X-Forwarded-Encrypted: i=1; AL+hErEdG/3b0gKcl8bEfQPntvviDA7ybTE3kG2V+zEGYiJ4kDSbJjIYgG1Oh4AdlTFAQ4QRuSQMrkOZPXIgm5+G@vger.kernel.org
X-Gm-Message-State: APuU4Z+kAykcBO3HkgrAT4uAD5Q8bUMGOuNptJob5DlkCMM8TH+XLeKs
	Y8oSoe0LLF/Nhb3SVRLi3yJxg0tPKI0qDMfd+AYz2NdWHlaYvrkreMljuidf4ji1CC+mByI0P1D
	bfyixERgZRuWL6kt5Lmb3WGdrQHUARYHzajkmdNoN8kYfaMecPKOvT9CdiIB2enDQUgN6
X-Gm-Gg: AZFdTZfH3ko+iLYE6r6/P8HK93ld6CY7UrT/A8WLPlqkwYzUEmu/Y7oEM99472h339J
	eH7ocGZa7EnK7xFE8lSDbZVFA6S43Xm43YCn3/dnv5kBRIC60GIsh6kro/qNU50RD9Jz7AV8sXv
	Qap+tBTQl78G06jEMUDvVbSWletPxRAEc6btjx2iiV+eWuccr4QGuoUs8VAZ21nL3hlUkTYOG1z
	U5PjBMIy8CyLlGlhnIa4kZwV2m4XQvKZkzmEXsQRnX0ZiGeJay6KKEj/bXbhAwYNHaM43m/Eh4s
	4+6ouhkxFQ9khhcqlKiHTxdvc3FQ9INso+9wOlKohVq8wVNdk4B9dyH/QQtSm4y29RXlHOgosur
	mTXW1aCQCWf5pZQ4Rts7X84lfAga3xJ7BMPRfwVcalXGeCpJRL96VXgRqZGnikpBaDB0/7jET3v
	gXhPwStgdkELi/xz/HotyP6HpWz9a5NIJotUevu5MHJjs2Dn9iHvVTHgaVsXj4
X-Received: by 2002:a05:620a:261d:b0:949:7058:dbcb with SMTP id af79cd13be357-94a7228f934mr1674794585a.14.1796556059599;
        Sun, 06 Dec 2026 03:20:59 -0800 (PST)
X-Received: by 2002:a05:620a:261d:b0:949:7058:dbcb with SMTP id af79cd13be357-94a7228f934mr1674792785a.14.1796556059134;
        Sun, 06 Dec 2026 03:20:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037deb88sm26877741fa.36.2026.12.06.03.20.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:20:56 -0800 (PST)
Date: Sun, 6 Dec 2026 13:20:55 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Burke Cates <burke.cates@gmail.com>
Cc: robin.clark@oss.qualcomm.com, Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Xilin Wu <sophon@radxa.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Message-ID: <5q53k4tfz6c3mk5sn3yx4euv6eprp42olmv4cnwgw3n4v2dnke@toqmayttlpke>
References: <20261104072048.3486286-1-burke.cates@gmail.com>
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
In-Reply-To: <20261104072048.3486286-1-burke.cates@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNiBTYWx0ZWRfX3FeL3Ty2NRW4
 CteRAu1sg94R+Z1v7DoYz6TDHpmU5QbsHtHbO6f9F6wM9Q2EHcITQhHRUjO6jmoqJtZ0gsjHHsU
 aprSkfF2mGeX3tMcO+tWWhqogg3lOTo=
X-Proofpoint-ORIG-GUID: UYlnrnyEpGl8uzg3N2hgzb9HoLBWmr7j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNiBTYWx0ZWRfXxgXbTiXs11yr
 +8upE/gz/MrFR4ajscerxqc89ksGJ92gnlcMtcsNyUY6HNiX2mdcAa6ugy8+Cn57fR6FFusWdmW
 MgD3wjivWBEjOoYLy/ZPWI2V9M+xLPgojvHIt8uvZqTO1SxpSSFbPlaeEKyG5VY6JHvltno9QyL
 08cLlIMY4yYXiSpVZgSD9aVwCekXGGty7qefe6PxQLei607Wl1+O7fBO8tVbPdLSgrBC1ojndx8
 CcLYgSXz7Ycsl9w1X+f4GENAoAIsxJMvuHd58cbqwbJ/EDZ9jiw7G6tiSulQAeej09C7WzdfUF7
 h3AQlzHNDOZ/F14eCBqPTJ8HoC7U+vNup2IK0Jk4WdNWHhTLiHV7kyWr9HeRe5/vidGBjdAbLHT
 uZJu+Ekb6ebOnF18mK9vKjfAxCOcw/t2Ukombyw26TFj9LsDVhAEE2wSwpamp0NSXDkVcIQPnaS
 3vs7W4Tb5C8R5bh3ufQ==
X-Proofpoint-GUID: UYlnrnyEpGl8uzg3N2hgzb9HoLBWmr7j
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b15451c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=xoDiPwRwF060LkpGa4EA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060036

On Tue, Nov 03, 2026 at 11:20:48PM -0800, Burke Cates wrote:
> Commit 1bda647ce61b ("drm/msm/dp: move link-level teardown from
> display_disable to display_unprepare") moved msm_dp_ctrl_off_link() and
> the PHY exit into msm_dp_display_unprepare(). Unlike
> msm_dp_display_disable(), that function does not check power_on.
> 
> When link training fails, msm_dp_ctrl_on_link() has already turned the
> link clocks and the PHY off, and .atomic_enable() returns with power_on
> still false. The next disable now runs msm_dp_ctrl_off_link() anyway,
> which writes REG_DP_MAINLINK_CTRL and pulses DP_SW_RESET with the link
> clocks off. On an ASUS Zenbook A16 (Glymur, eDP) the SoC then resets.
> 
> Skip the link teardown when power_on is false, as before that commit,
> but still drop the runtime PM reference.
> 
> Tested on the A16 by forcing link training to fail and then blanking
> the display: the SoC reset 2/2 times without this patch and 0/3 with
> it.
> 
> Fixes: 1bda647ce61b ("drm/msm/dp: move link-level teardown from display_disable to display_unprepare")
> Signed-off-by: Burke Cates <burke.cates@gmail.com>
> ---

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
