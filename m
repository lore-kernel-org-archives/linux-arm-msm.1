Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551861;
	b=oUr+nLuvx3MexyPS1eufbEMgOwILk0tO6fZNmjK6te951z4ZUFdkE9AKSGO3CwKbxFrn
	 apz8mquoLL+Wz4ZpxbLJaofQdLsnjGtkHUhY0gLcP2MHTQYDqqbUfXUQxP3P4D5ta4FgE
	 1u3/liSXl0G4EMBxV1M/tCbrZWgBV7VNc5E/kVRc0sT+ESD5PQ1sc+4lY7U0hZdlO9RGH
	 0RbWmdsy7KQTYQCo0ouJvnu6Aj1Z19nMFAkTFxHs3P6dMofFLXxY+XBDtAaRIBmpQmf7x
	 Lgm9zrX6+sGbdHBo4yqj4Ufw2ck2Ob58XcWJ3Hd8BWBEFHVsky/xrIBCR9F9CNd/ecA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mDF3CKoP623bYAW2w0hflHZiwca00YCK+7Dk+MVVcqs=;
	b=xQQ7t7Iet5FAZTOmAhVrU5VCxJknIxvk4fkNxc/rbq4E8R+It+ySPzQlwjwkQ2GsPBoR
	 nJ2yH/LtRqqhLZ3ZhRtfGD/HX828tKvsm/puXm7+s2orMk9cg3gUgORPbuVkmiJW44/nf
	 SSn4VD8/M5Z/bdi+2kfvFhtWzC2is6iid4nbPTLRK1k9bCMXvKREDduIQX4WgTGuHwkWX
	 IsAkY/9uWzMU4LAjjH3xyPrFZ1zM2itlSLUGPxw6lROOchP4+zO3qAiRkn8dbcZWAtUbY
	 u/VOPLxwQyZ5FtvAwnTRZtoLWILo/XK3cdmBpr95PFPT/5mtn0G4kHvtS9+S9JDb5CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=in19SQRt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="I1/LYYZN";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D97E606A322
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 10:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D97E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=in19SQRt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I1/LYYZN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66aRSw3530072
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 10:11:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=mDF3CKoP623bYAW2w0hflHZi
	wca00YCK+7Dk+MVVcqs=; b=in19SQRtiwmZgf+9qFS2LLrY2Fg5zrqe7+1+FijN
	9ULevhUbn/Ntslr5u9BDHKlbHRdfbbVFRKewyPYgWgwJCbWFPGNerpW9m93QIOAL
	LocAMGNBjWYOeIwrse77zVvmz4cj4DxtpR4IoVK4wBu83nsl1B8kdtQEz7Z3HBde
	xD0LlnPntXQ7R8mSFv87X11vTE1sU6F6hon49lIhAnherluqfGmUeH8D5gUdbd1o
	t5d4J70Yg+NS7RVr8GtQLnq5ZL1F7E6qRGO2zmgFc5H4R2bwEq1FBQV3nCIie1ZU
	7qkP1Gl/YIFgSzMwr5TCyeWzp/WoRouoHmUU9+W2tqsw7A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj38be-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 10:10:59 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536720195ebso44908461cf.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 02:10:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551859; x=1797156659; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mDF3CKoP623bYAW2w0hflHZiwca00YCK+7Dk+MVVcqs=;
        b=I1/LYYZNTrmRUBtgTej0xdRjF8ehkK9uoBiN0ZSkqr02L8mFqJnq/bj94xMYYrdimo
         UQgrotd7K24Rk6gI3LBQlJ0iebvnJFd6kEvH3k5+zmSS1NVyaf4mnxfrY2gpmkj2HBj6
         I64CWnAg1qKIp9Vt6nKcQ28mZ5N7ncPSjSorua3jfGkDl1e2JGQtFa0jaWNoLiIPqCdt
         etBpWrygVCI+PcQ6otVUhz4mcolM9STGVEhGXzveh4hm89inQu1H52k5R95IAel2yBw7
         p8RxRCznNZiWDpfTbMGiiNDInL3wFEanQWIkiT5PqL+CV0lENwr8O9EW1AUtjcX35XAC
         d4JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551859; x=1797156659;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mDF3CKoP623bYAW2w0hflHZiwca00YCK+7Dk+MVVcqs=;
        b=cqfM9klsUQWi3CSOW4/BH1KJ5xZe066/XCB0ETsFuI52Mf5DS+y0mWQyjPAFcwNGTG
         vV2FaWfI5wHlcwsJyVGEEF0fxvOV+oP8UDCZJBlSxbvvlMf/8DVvukXzQ06Mi76MWQe2
         2crM5PgjyZ3FQvHbBy0TVsFG1E6r28F66oRb3X66sD0fVynaUlYueEEMyHRPtVGHk5Bp
         huoyZkvm9TMhZToH0Vf7+TstTX9a1jHK4VskF9gSVBwSEk9xptnVl2cpZKVricOC1DQS
         tdQxhqXUDzjQIXaEPjyzOiTnk/aHkiW+1x65uib9VqfLxoXnTpgUAUukV/4fFPPgZCG6
         H6LQ==
X-Forwarded-Encrypted: i=1; AL+hErH2+8VQlj97MlYBH9M4uOktLFRN1OMISN+/5BTnJCK7WtxpP+OCcLdmfbADIt7vmEVjt5erJ2ogwSZpnQ0T@vger.kernel.org
X-Gm-Message-State: APuU4Z+UaD+RXfBtvR+kZ9YDqrvtZPRgL9VTNn3lGaZb84JFYEpBH2Tv
	e//qIbJxDXvXp3QQEVbwMINekEIAPobDQLnHxRB13SRHekmn0j4TT9nY1I7ZiFRu4VjTH+OJu1m
	r/zcbAVvzwHOQ358v/dWxBhcNWq/72wKm5cofmp9SQdzNga/Aqc2HuP8ke8cXMnDd5Fm4
X-Gm-Gg: AZFdTZcTRJC7kRvkKxJ+YIp487BEB5CbwBAbCOx0JBe3nsxVuN0gN1uKMNglIcRx8Kw
	w5JAe5Bgt4Ww9JdwVqKE8feO5q4qelC/KKa4dUww87msEdoc/fRMe1W+6IigL1m36ouw2aAvtO3
	Y0cNDGmFS60mG+QR3D/hmqJpJXu/vdam301/dV+zWxG93l11KwQgZ0w8/IG/F48s9QETmpAYwOD
	pmo5LU0aFMT1WSRAKxCslL6yObKpfOHJmCYgDxPA267wv9O+546CPRPxXj0H5eGIZgVmg2iDdiY
	ExDlDJ6DNo+dLmpBq+3zy/7PxaF6w5KcHY7Vry2dSrewVyxdQYr0PiERukPVaHm84691iNwzmSU
	yxULpX6AhQ50B16vNysYDGcaIqx4a9Gw8bz003KRolE5D11NC/GTs04jGwdkNJ/E2260dLeWw//
	ymJalRudYQvgIRXWAGCsqVeaaLiFCPFHs0UIR5pycghmes7xrQAIWELkQmkjav
X-Received: by 2002:ac8:5752:0:b0:55b:a8ca:b468 with SMTP id d75a77b69052e-55e38d66470mr102837021cf.52.1796551859340;
        Sun, 06 Dec 2026 02:10:59 -0800 (PST)
X-Received: by 2002:ac8:5752:0:b0:55b:a8ca:b468 with SMTP id d75a77b69052e-55e38d66470mr102836811cf.52.1796551858911;
        Sun, 06 Dec 2026 02:10:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c39dac32f5sm45640e87.3.2026.12.06.02.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:10:57 -0800 (PST)
Date: Sun, 6 Dec 2026 12:10:55 +0200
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
Subject: Re: [PATCH v4 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
Message-ID: <qz5ku4sw6tqmqigwcwohk7roajrcwbugo33eummvno2r4tnts7@aap5czd2um6p>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-8-a899d23af07a@oss.qualcomm.com>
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
In-Reply-To: <20261203-nord-drv-dt-v4-8-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX6e1u2mgsxbcR
 6jE4ZuembSmW7suTuiO09mmBv6hWFuxMEm4tGfQrLnBz/xjTa4Ux9ycxfLgtXdCQMVXERogwgPi
 xfVJpGbLXMkwwZtZCw8gm5+kAh6fSfc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXzI1XG0hrXGGA
 /+MOu2aQk5bNcQ0KD71Ztz5ZOaqeloIbhAsnK+c9y12dbsmuiv3H5faJx7SU7TXFUPR9/sQ1/KS
 VeQQWOFCrzMw2QmeAtMMNR+jcUOHMTfhwsivbMQSMQgYgrvKieGRpIDpEkOsN9/WrUJwjlRZORO
 AECyDnb5bYw4y36m/rUSgHIzo7z9sjBVCViRoAWVIFN2jXLMkvL5qsLhbRkKpl/Rh9JyGkWLf4d
 qzJSqBjgu6H85bdFSmscyNZPoV5crknT4FjG6niYm7zPTAtfOg7Cp0NMbqYHLCvYzywYly9Yqjr
 1E67GJZK9CWrBYsl7FdhTZhhBfnazFtOB5VSiR3OTNXP+haiKl/FM33eW0cvNFKg24PqHA9j60K
 BngG17phHyUsD6ho+U3G6ttELOabFWw9CYYfKZPBdEaUCdQgFMmehEgzBUF5XTPTwqSUTOdl9SW
 1SvRas19DltqaZZDX9A==
X-Proofpoint-ORIG-GUID: 4VTb3Ng1cdxLhVwvUC0KFDHAziJtKv41
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b1534b4 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=mroxFQsm661iMlEVpzsA:9 a=CjuIK1q_8ugA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: 4VTb3Ng1cdxLhVwvUC0KFDHAziJtKv41
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033

On Thu, Dec 03, 2026 at 04:06:18PM +0530, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Nord has two MDSS instances, each with two DP controllers. The IO
> start addresses for the first MDSS instance's DP controllers are
> already covered by the existing SA8775P descriptor table. Add the
> IO start addresses for the second MDSS instance's DP controller.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_display.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
> index bc646d172abe..8b1b01af11cf 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -108,6 +108,8 @@ static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
>  	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
>  	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
>  	{ .io_start = 0x2215c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
> +	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
> +	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },

Keep it sorted, please.

>  	{}
>  };
>  
> 
> -- 
> 2.34.1
> 

-- 
With best wishes
Dmitry
