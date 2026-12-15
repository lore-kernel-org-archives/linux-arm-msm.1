Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346635;
	b=GnvH4lF8H48L+nKteCZ59wWjO9HYFKz++7Y3/4PpkdgHmqCDXswCBnt+UYGPkx3oSc86
	 mJxenE6pQ2nCrwB8BpHCt/adt0NtaPl34he/cRbC+/60OMxsiSpJEHV3hfQ6iMu9S6/0b
	 3bU4j0QurMXSid2Cj1Qg3x+kDJQA+y4rN45Bul9MrulBW2RACNm22pFF/Cxkz+ec9pL/Q
	 g2C6pJAkVgNK3ptLp9QPsYKe5lB6k76SSkjysSInJ7AfiyA+ZZhsacJUiJ5mWYmV+OiNv
	 QQBBHT47y8YOaCuzfzIVAkp/BD/rD4VcWPr+0l8wXRjQw2MGxe23VOxoYbW15mMUpPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9Lee/hSAfavKEZVTKl+wY6Kizsv3YbUwjBDOgWzhiog=;
	b=iwoJatfMNa1sO6DMfGhbiWUier0iGgWcWr20QMr5jjLfua26CV1F7VEsWnJt9vpwn5P1
	 LGWliUofQNJYSBbPGmpHMiWkqDawbyzHGzBxjhFq3Rzf+h0HNvDyQTeaw6rvGcjeYLZDH
	 yIKD6UXMe7n65cFxneleHAMxQNhlulPpw47qm8eToVKQTmsAVtlsBaOkAE2pFCNxOibMn
	 ziN1/rYlK4HkIm/GTQ6ZDu4THTmlLm3IMDY31qB5GU+O81Kq9kKyyDqdd4cBLOA6vjjGs
	 o/lWYvUHjl6YJ78I5R0LmgccRrkMdH6LBDQ9+fEKjW2KxPCcSYkhnQOfEUCVbHbkW0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ltw8I9Iv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F6UVRx5Z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCDD606A683
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DCDD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ltw8I9Iv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F6UVRx5Z
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1oIK469203
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:57:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9Lee/hSAfavKEZVTKl+wY6Kizsv3YbUwjBDOgWzhiog=; b=ltw8I9IvKvtnF9GM
	7LfdkZhk4MNJYuQFHPTQJrH91arjIoglEMxOYwSpbu3L2lbx4IiTS0Wd9xr3B/1W
	zxsYeVEWb1ZATkXdaFNHln/N5FxUrtSyP2jcKyDHVB0FjC4ZyWG7afSFQhkkK6uY
	08fMpjo7Nt8hU0X5pTDyZ2JNOkUK6R1uTI7a1yZPZ/Yj6Nl44yzhzNGQXv7SCiLF
	RojLRBQFft28cxI6pa5rtb8EYV28pkEgB3eVUzWRU2kkhKAoivEjO0vANB4aNi5a
	/mHHoQQzrTTTBQtqcsdqpWmwCWpCMxBpLzTWbdDQow2CxY5cGOQBkPsMfV+4EEcg
	u/K6QQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgsxta-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:57:13 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53635fe2335so1579291cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797346632; x=1797951432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Lee/hSAfavKEZVTKl+wY6Kizsv3YbUwjBDOgWzhiog=;
        b=F6UVRx5ZB+GR56ASwrPQ1sqxl8+vOxr9PybM0VAWnJY0IecEgTJR83BA0svLLf1UF2
         JGINGY8lzarFIUqwLy8K4w8GebvC5mn5w1jBFwKHG81j+7JcXgOOJP4zLWB2YpxibABt
         qAcqcbcBPxpwOJ1MZ9X1SEDmVuUEPzY7KyhbKKhaXi5iduD+2+/8JuGzlSqdUC1fUM3m
         80adDfbIomOLwy7GHUL/YiHo2RnQ5ZcLyRG63QdhZzgMvziOj0Y0PWeYnipjP3lzOayB
         Lnkfnc9TtBIrEjn8lRGxPgR4XhSjpXHDDAVMywOTiWsEbn7sY8l3dxr81mPwC7u3QAc/
         n0dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346632; x=1797951432;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Lee/hSAfavKEZVTKl+wY6Kizsv3YbUwjBDOgWzhiog=;
        b=RnhQL6QkydeERp1+JNHslEdvCW80H60mhInKDzcw+NW5t/K2Iizgy8lj6R9YnMq6Ks
         1xEGCkPmQWdIEE+W92QNkJe/qHTY+OoiohY+sgWyCS+o/oFV5XXu62Jk8qvi55nHpahO
         d5WCFcn7hPx+W2t/Aq6tR6E/qFUGS6CoIun4d2Hv8ULRRrB68D/EJYZSNu72wvKTWqJD
         ZznRjdduwpSA/jbXEPKiqyQvULcA2Ya7ptwsDC5yIvbzK5soVc1/SDmGqvfRjPPfBs+C
         LfHuSgVvtdVMkPoq5LwyKrzCJDqI4f92PCnLUWTm7php3O7Slswt44OUAm0LQkXVGDLM
         dNMg==
X-Gm-Message-State: AB4q+uHAK5C+e3XmnqmXM0x3GNZEEr4b4q5hQsKhKJ9NKjxgTgjSIa2K
	Awt5WVYKOoKyh2p1BeWHxgkvv2KT61pG04EpY6EOKGxhY6cmGDalHDt9ETDBqIzNo00i4UGi2xD
	gxGnSVIHM1TFVkQHiVP5uhAar6vTRNAfu4zVLiamv32bKOKljl4WSXHEPnVBR+kV2hB7G
X-Gm-Gg: AZFdTZew4nt2Cb5JiXcfpIURYnkVZUxQ8j9zpv9y6BIwau9+8enQpNZ5KKOw3OoUmuk
	4jVCpChf4y5j91na0cLWLZ1ephR+5UdHQYaOrSvceg4SM2VTpIhhrHGjXyNXdutHK/hIBscW4rn
	2HLTUDBq6QgCDtMjQJKuKBXZS3t5WR3P3kNdDRiK/KwizTk3CCZZcM6RKhT8sEhdQ9gJO/UFe3m
	L3EwBJ08joQxgRejIbxhW0AJj1W/q1Aoe2/jD4xWtEkf/iQVBzrPnxr6/fP1Jo51nQtpaA0SnC1
	IYvTwZqPESc3zYmRTUi8lLvJMXFz5wFqYGvj2+CLDj2nK6ykmSFHvcpEkYZDvsreronaniNZ6f2
	G8lJ3lQZmbX/JNrvfy1OlK7lH5Rr/Mu2s4yo9/PK6zxcIjdvXS092MjSX7bYYrmKM9XJRY/k=
X-Received: by 2002:a05:622a:a909:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-5603018877emr42666621cf.1.1797346632471;
        Tue, 15 Dec 2026 06:57:12 -0800 (PST)
X-Received: by 2002:a05:622a:a909:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-5603018877emr42666161cf.1.1797346631807;
        Tue, 15 Dec 2026 06:57:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657367282sm70741766b.8.2026.12.15.06.57.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:57:11 -0800 (PST)
Message-ID: <f2475507-82ad-4ea7-a653-42012cee0add@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:57:06 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 04/17] drm/msm/a6xx: Reject malformed GBX RPMH tables
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-4-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-4-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: D-Cx43AZvlyFyQp_wDH2hyT6TBiNcT7c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX+5XH/YTXDuVQ
 Hc++v6WQ7/XgKaW911DlJAxyhLUzU60Q9DmUvb9q+8pyAQmSfT1cIHKBRMrFir2Yl4scJ3QF4pQ
 2kqOHQy8Lb7OYE1Ltj7LBNbsBTbpoo0=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b215549 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=D2fHGdhFf6W2W7X0VRwA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX6/ARHcakn77a
 H6Jrv+K0Pu9ie6PkzGBWtiXzNxJdzBkGr6PxWPQ3Fx28hJRYynGO1deL4MGj5ij6tsvvEZY9iKR
 CcD0eHnBFPESA9/J/KusndM5+CMweyS54AkKixT5KPxs6xS5q6GOi0UJJU4wye8I0fi2skQ2JCx
 HiMiPukFb+DNFlE2l+dhoYccEhox/2IOc0leQ1zZ7F76HTBkHaLaRybw/RkfKHiPvK+YRISjjtl
 VxbYmGYS3ucdyHhuSSEdNn5fgQHTQtgAaXrK8JVT5MbFx1MMn+AycnIR3R12WgN/N4C8RP47j1W
 8Q22xIWnHFZU1H5nfx3WnfLyl7KAiKFXic7sBJ2waN8BjxUFztZ0Q2FUPno59mLwv94b5/La4pF
 EXugA78nCSL9C9cVuZLHmkzgW4I2JMJU9nGfw2gn9PVIAE1ylaEHpNgkykKL0BN+dfiq6Qn+xw+
 pQPp6t3sDz7ZobCIhaw==
X-Proofpoint-ORIG-GUID: D-Cx43AZvlyFyQp_wDH2hyT6TBiNcT7c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150059

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> An error reading gbx.lvl currently disables BX voting silently which can
> lead to hard to root cause issues. So, skip BX voting only in case of
> -ENODEV. Log and propagate all other errors.
> 
> Fixes: 020b8eaa1db8 ("drm/msm/a6xx: Add BX rail support to GMU dependency votes")
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
