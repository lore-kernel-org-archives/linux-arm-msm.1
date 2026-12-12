Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117512;
	b=geEsIZX4TvNvgxDzAem7gzKGHeKRWih5tmaxT3tRbtpXJrfLaBUmBdH+XF+qTF3IrqeO
	 4CT9Yhi9xkkMVt+tE/gBgvNlmKobVMrivtmoIPiWvPXBwdlFmQ8IGM5EczEuMrzAYOAQA
	 b3ZlXKvU5ne1NeSd0FAqREuHxwZ8jZ3SwTXnbYeN/yywxixs/qcGfHCgn384r+94moBcx
	 o3DySM3bCBrt2rG5G3+ymvQ4dhP+wORGFw8H0r2Nocn8B19QEjiOE/cTfU2Et3bqQFjsY
	 03jZSJkCwIJxKcPTAhDqCMUt3rhI6+QIJjVK4hEE7X1wYVITNSga0H90w2ywiaFAGaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DaUi1gGE1awzRykKElcj/SQO2Q5y1IaO55cYHJtEY+0=;
	b=xemrsPXPctt8aPKanT2nucriCxIOjAYKDDvFvtt39WvzO4S2jQZBajd4yg3LF7m4G7rW
	 v08mwghSpp2BKay5tZkIwNbA78wP2tfXIpGXYeQx/aQtKWstiUv6Nkh2fDtSIjBvqYEBU
	 ESvmK1mC5eHNttpMpRySBJWBZbcojt5Aed3Vg6rTpCikBx2ZAjlFkuLGFf4C7kMKwnd43
	 Du3o6r9VpolqehWXssge49lS6QKZJ2oW/J2E3QtzxyJHdp4T7QdwjgRzIFv7Ze/CnJgup
	 s7BRBTy+mLk3n8VsoZ2jBKr1z+7MxBdef1KAsPBXjrmiJ+7ywBrS4hXMKYvbWEPQ0kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WV78fjzw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CMUwo3g3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D02606A325
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D02606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WV78fjzw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CMUwo3g3
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIajIu1647896
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DaUi1gGE1awzRykKElcj/SQO2Q5y1IaO55cYHJtEY+0=; b=WV78fjzwFvzAupzH
	/bnkTM4OaECsUKsF5EUmNFZHpalf7KhYOvtufiCKZr/F1yPjnihrJfzMYDDmGwoD
	m+Z83S1GnyPd/uhhonXT0yqX4X+XyhkiWsEJonhSdTv2rybOgkKnCII0zwPYVOke
	550NNL6BuQ4xJKyXIK2LQ1WK8CpAR35vKRnQ3Z5D9M9drIdGgmc8haAwZ5/JftzF
	pXFvIDmZbnwEEsoY7FTR2NF6lWdXRPSmbrq3lqxOibmBRb0+x73KrACL7wMtmdDc
	xWBShI5+cU3A//InMlgCqIqEge8OPQiQvcp+lciW2ICMCElj3hsrg/XcXHknt1/F
	1DT+qA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk61kpf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:31 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5364f562140so36111771cf.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117511; x=1797722311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DaUi1gGE1awzRykKElcj/SQO2Q5y1IaO55cYHJtEY+0=;
        b=CMUwo3g34rFJDh2y2cfAX1GfwuSz8kWc+Ubyr1K5/Q9vphQTwqCw7xXOE/4RPLHyVP
         UDEhSjQCvfm4xCcXsYlNKgSFYJvbdJn70UlStR5WTAriK658VuCRqb39l3hYbHyXPWxj
         QfmcM2Da7bJYhSoAOPtM2RitP7wlDbhfRZRh+J4rtw8Wd9YnWyerI366bh8DfVjjgZOK
         OA98TgJ9/4QlGFUHq+yzX9CYhwqCLmRk+LHQ5UORsP2iosor+avvN+DLRuTfeA1evfZu
         LkgbX0G60TgiGlI2sr/SFHJewu12Ac7N96A5Gaw/b0TaNpzBpZAyVlX9R1pxfU7KOjhp
         PeSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117511; x=1797722311;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DaUi1gGE1awzRykKElcj/SQO2Q5y1IaO55cYHJtEY+0=;
        b=v9/L/SAwZoEtzAK4Vl0AW5hMYC+HQxCHpmKYITjJAuvxpsasUPbjA7BijuBrN1ZjUR
         CBxMS4otbSgUNHrAK9kckXieJ3Y8PRtrbJpHL4zlw+KNqkgto9R2eDTd4mLWBFS2z8cI
         7klqKDJ8Eq6ONn8w3dNUub3Gy4YWDAYnQmW7g/83o0mbyrnZRi92bdyi8eTkHECvOJSS
         NafpPrFxSvSDIK/8a83bs69KxxHCMOsWTa4j7DMbJJnaTZzEaq0RM92huA6z+6A4sOV7
         WumecSyxHdyzuDulbRonSRigs8v7GIyFF321GNvLQLSRFppGkHAry1v00IWOk1BVMaEz
         YO3A==
X-Forwarded-Encrypted: i=1; AL+hErHSaAu1y4/TIgMsQvJqXv8awmNQ2bEn2k4T16SSE627YwXo4DIAORnq5WN60sVyYISIoEQzugO2SjOYT9h3@vger.kernel.org
X-Gm-Message-State: APuU4Z+pVbxlUoFA6JlRM6jySu0WC8B2S8GwsNVySaqVxXBizxFkHEOW
	r311tdWiSv+53mzYbITn0ajSVm2DdrVgJF7kXUncyhnvkpE0Ze82Kk9vd7mF9sqSllzVqwYRaox
	gYgNdHIDucNr9s4akMOGegwhrw75Fx01+FmihDWvSdKEO/3ckoB03TZJiuAFQEsEeL8v1
X-Gm-Gg: AZFdTZcgVZiNzqDZjno6GJF843vwnwTRRPD8AUxIgwkZeKsMJiSpzpVWDnJpm93q+fZ
	abr/EoocGYLJr6EurCCprwCzhuuaw+c0zDmr/Bi8tu43kDjxw6JyCkq6JEK1rKQ1BprnwNWR1io
	KBLzvug7ANXGoEyNyYbIWYAtddtVIRwTUdEYxhdPKYgCYe2W2erKeP5VuIf1Pc8EphZKtJhxmye
	UoIk0DChufcqlH8Iy7nvQpP97sLJQ9ce5p5C90g4Kw9bcT875/IjcsyjEOdRApt+k9Qlqlrxgll
	1DM/W2chAUvLJYZE0fq8lTW7zBS7mF0JKfuly0Oe8oKb8Dvoj7ulVYAeGtAsLm2TM+jG994lPK4
	zlC3X9wEzYmITgNyGSh3KT7kC5viwywMu1UGxwLBqTqJGwBJwffbi3081FVFydZlXKf9fTHjaoX
	vPqDwbY/8y2lgXUok4ZZdAqEj6qBBDWjpNI5f4lpQ0sOuI141pmBu7izievkCHIw==
X-Received: by 2002:a05:622a:488b:b0:55e:6256:245f with SMTP id d75a77b69052e-55ea6b1e119mr57365671cf.16.1797117510763;
        Sat, 12 Dec 2026 15:18:30 -0800 (PST)
X-Received: by 2002:a05:622a:488b:b0:55e:6256:245f with SMTP id d75a77b69052e-55ea6b1e119mr57365451cf.16.1797117510339;
        Sat, 12 Dec 2026 15:18:30 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:27 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: freedreno@lists.freedesktop.org, Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>
Subject: Re: [PATCH] drm/msm/dpu: reject undersized gamma LUT blobs
Date: Sun, 13 Dec 2026 01:17:45 +0200
Message-ID: <179711279337.3092400.5107651368602824248.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261013020425.408928-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261013020425.408928-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX/pKje0DOOkUN
 4vbpq6JVfXezAoCb3iOfLqb6GfBtOg1XKJutzfY122toPBKi7GM3f09z2AeDEnRqfjZo//dmcd3
 1RSxoLSejPGWCT/8lP75NHLBmld6aBODkgcECfJQXR1my+lEE1dj1uwy1Zv3OLp52+MGagxL2rK
 bvIpWLcK+ECgartwqS0HZDVP/mvnOsYtDufQxCGcfUV/97s7HzD4kdKladB0/iAUh0zQ42oB14y
 okiXlIyyVj++0KmHHpC15OMc1+m0dF9AQewQ0XxUGzdCjXRZCiJvysQ8zRfx5yTFtuYct0I02kU
 xmG/cdsBzyf6y3xY1LEOv9rcih0pj2jFEERmfEPMA7YqZFyZIGJTzolfLymqpYy0tGBBW1M0EMU
 cu6iLhk3gMiF4MQ9roYbrKDLJ91vlCpmRlXgwmoSf/EflYnutRkA0/242AyTRlU2mcUTyGUm5Jm
 ePSe5OQFTgDXUKVqH6Q==
X-Proofpoint-GUID: n6YX9pJcP2htE1OK4P9RjfThDu9qGkOg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXzED3d3oKW3aL
 PTi1p4wLBEJbTq66ffC6hmBRlURlMzqfNGV1akFbKEtTQLt2b/Oi1d7xYuRbLkKrGPqllALk9jT
 6wq21vbHPwAeT8yunmwEsJJfEOJ/6GE=
X-Proofpoint-ORIG-GUID: n6YX9pJcP2htE1OK4P9RjfThDu9qGkOg
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1dd647 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=e5mUnYsNAAAA:8
 a=uC4CzbnySB_1YLyXgv4A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120092

On Tue, 13 Oct 2026 10:04:25 +0800, Qianhui Xu wrote:
> _dpu_crtc_get_gc_lut() packs DPU_GAMMA_LUT_SIZE entries of the
> user-provided LUT unconditionally:
> 
> 	for (i = 0; i < PGC_TBL_LEN; i++) {
> 		val_even = drm_color_lut_extract(lut[i * 2].green, 10);
> 		...
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dpu: reject undersized gamma LUT blobs
      https://gitlab.freedesktop.org/lumag/msm/-/commit/85ed774d54ab

Best regards,
-- 
With best wishes
Dmitry


