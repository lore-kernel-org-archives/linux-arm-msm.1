Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551827;
	b=i6UP19OgB7VglaMn1/H0uvbL/BmBoZU7b8PW307P/KIuM7BGId/E+7vY+LT13CNcisgN
	 agSgQtwU21PIBTWPwTA4mbT4dNdUUd4p+iFG5NX1Pp+PtbkmIToB82IX5gBszwgOUerTG
	 zPb2BP57Tse8XrAg39hy1Xd2RoLAaP1dcVrMQFvFzu0vU6+jSLJMOUfw0UGO47vfBO12/
	 FdbhmbX4YXSIkWFK2sYvktRcn35pwVHTPjlj+seXf82RblxKV/GK+z2VwFZB/8cjknw8p
	 vNUYgB78xCzy102K6ej6raiK3xazxqzeFaQcTLfpaOt6TJ72iZIMZVfcRVsrQsTHcNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551827;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cPhl35MOwxYvA1RQlbaeZX9kSWdm/YmfILaFCLxHtNE=;
	b=j/L9jOqdxdvb3NDwFWebE627gIrVHv/rySzoUOwD9go3jAXmkWoysWADnUp+WMIhXyvR
	 Bcx9kjS5o/untfJmiC/T3bQmRaTyCD7N/y7ucnEEHZtPS65Ti/5ekAbaLHXJ1M/lWRvus
	 oJOE08ZU2OLOCI2+h5QK+tM4ADaWrM5BHmeNh+NpDsze1c15lvdVW8pD/pemIRA1OvzJ4
	 G2ilSExAsrf3VnwM6UMnvs55fND4cPM/GfNebuc4p/bMiHAe6iR8jkR45f3pX6nLm3rN8
	 g8yW6NdC3+hwFAZpH9p+K8LIvdhvmMz+ni0Ph4Dy4P02JPVM+qnKDVFjLR+TRD0lU0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cPt9pshR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NQZh9rwd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35411606A321
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 10:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35411606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cPt9pshR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NQZh9rwd
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66aBmI3982833
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 10:10:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=cPhl35MOwxYvA1RQlbaeZX9k
	SWdm/YmfILaFCLxHtNE=; b=cPt9pshRAlNkWwVoD3q/OqPp+COat5+1yrrlqQLU
	X/XW5UkFBbuQLt8OVXzHFCrWmlVu2Ynyr3SF4T4BF+NfWlXVFiGEasrBUCC1kFpV
	hVzN0FCoL9XoyfiTD9t/pHexxA5jSOUL+Clvlt7C0titQSxygaOlQLA+uj50n4Xa
	PbxMTkyFFeE2bpYyZ8FTIXOHdOvHdPnbl1g1W1aXBA9T1liihdbM5jRZyd9von2r
	PNlRPw/nELaQfYJOa+p7245jI80jJKulRJTPlIvZBmhm3kcdIgcY6vYaQ1Kv4loF
	OD6tNc1l6zYe4CBF33YGu/daFyY8/sBZ+4Kmq323FwOR/g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk539bh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 10:10:25 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a934be4c7so87823885a.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 02:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551825; x=1797156625; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cPhl35MOwxYvA1RQlbaeZX9kSWdm/YmfILaFCLxHtNE=;
        b=NQZh9rwdVXQHOu1Dxhpj0s21gb03CIar/8507GG+T8TZHEdwt0DUXtQp0uLTz5zop6
         QH2ZbtHBKc8RnQPBI7dRDHljQw38MrsHJeYxPEZo2zMhjqoCCmx9YC5cPNn0S2g9yhJj
         UZkmxdFXkPgTB6iT7yZyQFaTo+F9Z2SliyA8R/OzgSRV3mlWevZv1MjiVDEcFt9m/5XW
         TNmNQvFOVh/0xmfVjgGqLSfuuRFE7hfsGkhUWf4sH9rrBf50iDNgRzeEaQU0myK60ZWf
         vBL5tZhzC0G4Ldv30vT6x+Zm9rE4RC9Bbn71+D41EUAUzPm8z5gBnE1ehla7xcFhqvNR
         mIIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551825; x=1797156625;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPhl35MOwxYvA1RQlbaeZX9kSWdm/YmfILaFCLxHtNE=;
        b=YV3uy8MoDy4S3u2cjK0q6R58uCvH/wWaGeBrlwzt9r4pnmmt/qm1nBn0BK6KoOXB1X
         uXvlEPe7U96juxQwskpZCIHJe0VpZVzXj3O0hz+xYKD3+gi1ytU22QTIHkSuumgjExiv
         4NBEhp4eUnTdWr9sIgzcvIJkuBBlYXCiLFSmapcwv6fGZQEwHrRFkdAAY7Ua1In0GhpH
         9mdL/BCT9QhwWJVDtY36kuoYp3kh537YkYA93/S/6MEKOERFg2CEcO4ZqiDzwVhxLqFU
         FK+5wvz+1H2Yq/mTMrV38yAy2Sk4+bjSbxzTWFywPVaS7agh6F08N/OGmLljdgd/w26c
         x+uQ==
X-Forwarded-Encrypted: i=1; AL+hErGW5ubNJxaxX/tPYs7o/pYbfenYsEOvchinMGkSIiQTujvfrt79t/hpC6+f4QKectPoQyQiTbyAGMaFyG1w@vger.kernel.org
X-Gm-Message-State: APuU4Z+7akGM/IAbRW4HaqfJV6oBRUCyxfkPwhiPI85dAP1TWwaXp7/v
	2Wu6ZIOKxciX25faZ49PjoiSe+bLRTP2DN98rkJQpygvesa0QodB7pQIQGo/tp0JvUHMuQQqDlg
	NyBLKZ6vkMF19q+By/3rnsMAt1cfJGFlPrwDG/h4SEPOSpOmiaAEwRkHRZR8bJ7BY2gXn
X-Gm-Gg: AZFdTZeHQJsymiYkyNGIKuDNdlUh/ukRQGDbMOVr/Vk3Ej54KROYlzPCgXLzxnuqOGG
	biW1lEm8c1V5Y0QIvZe9hz6OHnmI8YrMxPl0mJIlboYppzpvJpiFznY0OvyuXUAMMCimhkCY4fy
	Ib/O2gQFlo1Fy1QniHvFE0hh+NJdYIgH7zbVqFTNDF6mmzdtNBkDwyTAaSlEHRG4kwXFXGGsOsW
	7P/V5yNnZ+y7kmKNH+trqd7XzmsDwnb7EAECUz4gQ7RD0BE7EGdi5pRS1ey028hoYO3iTRKyNaw
	wEgasxlHvQB5BKfTkOIirHSPPSWPIKAfVCqI+ssvRMmt/qn2Ymp/TdkW4bnclTosWJSnMNfsHff
	j+TMmwof4kA0U2xN5NDJn7Yaag+/L6QAlPYvakbW37OWtooP5HOuHtbFLkfsG2ZzIcTevwl+md8
	SXcT571QaZSj9597whFa6H6XvB/CfSy1HzNXY+VvUNoZkhAEW6uc6UbscIF+Zz
X-Received: by 2002:a05:620a:26a4:b0:939:2d77:d6a8 with SMTP id af79cd13be357-94a827da5a0mr1101362185a.34.1796551824598;
        Sun, 06 Dec 2026 02:10:24 -0800 (PST)
X-Received: by 2002:a05:620a:26a4:b0:939:2d77:d6a8 with SMTP id af79cd13be357-94a827da5a0mr1101357685a.34.1796551823958;
        Sun, 06 Dec 2026 02:10:23 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c391b01c3dsm1043042e87.36.2026.12.06.02.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:10:22 -0800 (PST)
Date: Sun, 6 Dec 2026 12:10:19 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH v4 07/10] drm/msm: mdss: Add support for MDSS on Nord
Message-ID: <km7wcono2bzc5r5o374pjq3nbyyhykt3vkbltfnnx54uxwnhaw@mkbjszmddbey>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-7-a899d23af07a@oss.qualcomm.com>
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
In-Reply-To: <20261203-nord-drv-dt-v4-7-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX0LzhGlojH2Y6
 IPPmmtUmLZPSJGKs0iclQv06qcXjOw6eo+/zu6JdETyV+JcHeO9B0fATXQXemv68tPgrp1HeXwG
 JBSDriIvq+8ifMhSiGsg0B1QGSWpDs4=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b153491 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=q1PPgigc7BF8OTyXO64A:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: BqUmZpFKxVTHcsQ2dlc8g_ZzsxccN8_q
X-Proofpoint-ORIG-GUID: BqUmZpFKxVTHcsQ2dlc8g_ZzsxccN8_q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXxvS/1z9dWrro
 VJOTGAuWbY59dQgRWiTPq1BhCSYFb6w3FeNjGwgrmEWNlSFu7aU+sMasnD2IRYDoHmR7qwBr6kl
 yYcLOHR9xDcQwyNENjWJhaJxgGH5G+SzLRndCRvkDRX0GBQ2cFp3+Zc68LRb67yFNw3QUrH90Y3
 7Gv98HzkdV24N/Xd5NqhhZ6ZzTM3KLaDUC21gGtrRU1TFpL1ymq62Qm9aP+Nf1vVgbg1hyhL+CU
 UIFsajPZzgLTtbVZRoPy7dwjpAxAXsvw6T7RXwxvRHCil5dPqX+a49Atk4a9NjEvD+B/K/K3OjD
 vjfq3CuPTgcX78OmwSjcmnjS7GT9BYITuf5uX4nBp0zbkATXwnW6Qfl6SGvt3ynRuC3uUeXDJ3D
 r7o5ZdqT3D2cUeBD3bDcGecTLlDEbwwgg0Cj5jzZb23OYVF1Cwb8OfMoanWH5A6dHQktc8WhF+C
 9SKM/w0l5UbIV8N4HZg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033

On Thu, Dec 03, 2026 at 04:06:17PM +0530, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Add Mobile Display Subsystem (MDSS) support for the Nord
> platform.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/msm_mdss.c | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
