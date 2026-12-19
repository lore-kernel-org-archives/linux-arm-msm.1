Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679154;
	b=KIVExzFqJdv98gWsSf+d+qFOv87nxbXFd6NssPP3JW1IOfhqutZSNhnxzHD7RJ9lD0xE
	 81kfIgflpzNoUkB3esr8ZC/UGdgJ7u+psIZzvi1xWkCQaJq8YB2whpFHndkT1und19c4q
	 aaUwq93Tbi8MZZe3H7owApj6ycGkfiD/0Y32nOwhJOpimZLwb5D+Lkw2o5WZ3r6vJ098N
	 P22ptWLdXq6zYhrZV95OlEOlgm3WjO2iro7s+ZJ1yCOAUoWe6ay/8RemTvtWvsmwdOROi
	 0WGaydyvaKb80QiuYXmHqE595C/Qs++5vHZcbYusKkC7OLLYkso6F7YnjVQvLM2iGag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
	b=3nliNDKL/ApF2MCNQzSHRWHywlLn3Xm33PAY7P5g83R809YPTEiAqSTzbiUi3n2sXnEO
	 nmEoZsa7dEW+x7t4qc1bO8hOqV1h1FoHiU18h722a/+cI1hLzNrsm3cVGgubwuytHOPf9
	 IhGm0qan6Qo6U5Wea10Wnp4pXIGp1IJNk6QWbHWd/fDOO74VoaEwW5eOiryQxfcmb7X16
	 lOJGdJAsAR9jv5uvcnnSDFodxWHipVhmP7th6e9+wF045bQZ68Zn6rDePXveYkKUKmE+u
	 31+qLaKZwkhZKb5SgKQUIb/qmbiQBMt8G4tGGKyXDe93Z1xgC9t1QgcOh3WrOaTRlxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STXh0im+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3mg7f4T;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 227B3606A32F
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 227B3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STXh0im+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3mg7f4T
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tt3s3611368
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:19:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8zdYCNymRG8+csWuN/eiLPDS
	YNhymLaA5GxguSDXOMQ=; b=STXh0im+q1Ix2wdWKNcWXr5OMDTk7FEnVytRlABd
	VEyFEURDJL5TdRHnv2XlUBihYIGYyI7jaiXtwEDylhYnlhPgWQ+wY0bHhetf01r4
	gPqcXVbGyIIGGGXyrjiRMqhw4wAhiN9GeXAYkRMMB48WZIJ3jBAbXN8ZzsVbz8YU
	XAAKnLnEnVDazKYGM4HnriaaQyiOqfHieeK9mjZZhZy0B4VmTwTmWfFe+XDyLXCA
	GowS2RMWG5Ig86DrQ+qzNdrQki8YLe+b2dOArkGb4vIXt2EfhHqceCi4ViRMxuF7
	BDQ4Mw2P4zrQ0h0CsPI1OXFPz9fd/5tTFh+msfCCJFK0Rw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8grmb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:19:13 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9496ff065bcso442689985a.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679152; x=1798283952; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
        b=N3mg7f4TB88Cr6Z7RZUv9EeE+U6hLiJX5x4oZDU2VdU/p4XyREMeAfQedGtCMHkdhX
         Ojp5an6DPMsWY6ZiEL5OzcTaKIXwwlOgCz9O7Vr8H4RUlgWnWsmVAT9Kg80U6wTS1S+G
         6VAKcaMWwF62H5KhglzcwFB4VQMgaG02HPX26KS+XTUTJT0Pr1YCKYCOMkvQw+bSiEUT
         W/W+WuNgpjEnA2jc5G05zBlBrFXUDeHdRECZ+Vo9yuNpwjCtOEKOy/lxidyAdikrQs8y
         vFSc5virL3lAvI9fYPT8pKWtKgWTwbja9CBclvmPkDe1Ma3nQZZlT678xlLPSss8PQNk
         E+BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679152; x=1798283952;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
        b=R5LevsIS88JZMe9T0fx+w6HBvZKYI1AhhvHv7umXMULbZ7T2UWwFpGExBxc7aDYNCA
         dpAIJPX5rD5O7VTordYb43PBJHgEYYhnKrmJPU8gK3387yTXkzDMsMoolJldsyTRgxW6
         98UAoX/iJoxC0vMNc3gHfoojrFNXXhbeF3c8UAmghPKJ3wu8OcOxAkX1ADDuPsgBx+US
         +o6BeOdjdHUAfOB//+oS/V8MyensBQBhLVLACu3WNK216oK1BkrrksICtpJxWGvxcPcY
         2EHiPMw9f0AWGQs00a43+knBz7gDgxKtgXFPhPCNDgRF9gYEFdTSwhWeetRj7MvjGGrv
         ASIA==
X-Forwarded-Encrypted: i=1; AL+hErGFr9Nx68us+pfj5iBh39bNHMshPOQRyD9xyWwDCcl0Xrr+cB+y0ajfe6bQvCyMA+HObNz5puaSk4b4LwGv@vger.kernel.org
X-Gm-Message-State: AB4q+uG+6Ew4fuZTt1jZXKiSKcipnRxComxrFG2Zyp+dxfPX84Qlq+E6
	a8GrjEZiSjBrKkxL4neqI37k7yKP9w3E+aEdAOppab0pI/pFmVtcmMJQaiwkSMduo+aImV8mqp/
	3lwcd9Pus1a/P2hm36wX4lJTLc+5CLSirkWh5zgDmNjPfwSuQ4HXKyrLcSfFvnok4CT1k
X-Gm-Gg: AZFdTZdWV3ffVQlTgdvK851oqTRFRQHtR7bltr0MFE9lZLPCBen5ReyUtMwU/5CQtUW
	/vs9E0VOxI/EBZBjsiYkoZ3Myo/YJtsUQvMy3mINQRsS4h2nV46nfYRPEcK8G6KvGr5GK20aWgI
	/hywU+zYehGyBoiDVZpdvhttHD3Ze0sqHVw4a5LXpIMpuEfDk0MRg14UkN2iFls40QEhRp8AGJ5
	Hv9d7fFejEvqn5hp0qXfI5LJ6DbhSOgm26JECLzh8eBVOOiM/qw2tCBzCVT0YhRkMwCmmxW6TG9
	6eZ5KbxtcxFULqF2YlSkDrGz58derq956Pc0v6GIUVkuEGWIZvSlTPqwWaRJMCzULyO55/HjGax
	5o2W2WnMH2en2jdF2BiTYDrVrD/MnOw180XAqYvNRfJOXm9b2PZw3BHou5bVWudzablTKuBnOLs
	kYQLlx+6Lqq+aVSJ+LbbGgQQRLnytWvOHD3iQZau6xYCnHiOd4JUbYTIkA5R3oeiiiXNEZ4hgz
X-Received: by 2002:a05:620a:4483:b0:94b:a2e:7d6f with SMTP id af79cd13be357-951dc72b461mr242061585a.13.1797679152464;
        Sat, 19 Dec 2026 03:19:12 -0800 (PST)
X-Received: by 2002:a05:620a:4483:b0:94b:a2e:7d6f with SMTP id af79cd13be357-951dc72b461mr242056285a.13.1797679151923;
        Sat, 19 Dec 2026 03:19:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d6842sm313327e87.6.2026.12.19.03.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:19:10 -0800 (PST)
Date: Sat, 19 Dec 2026 13:19:08 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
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
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
Message-ID: <chshojjdefsvvgy46inisjodfermv6giyb4pcs5wsy7v7ormx6@bjrej37zexvf>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
 <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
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
In-Reply-To: <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: Nzwc-MmzOpgAjUT4rzi22d3TyJw9V1lb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX7ta2o2hTOnyi
 +nIotHyoIs/2KW71TH/Vbn0r99Gb3o4TIeVTSr0PdAIaZLigzYziCWRzGYOccV2BOz8XOQJkHbh
 0odxb8jzOREql09ybalkhyyT+es018Q=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b266831 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=b6oOg5BEd1VyfTopL0gA:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: Nzwc-MmzOpgAjUT4rzi22d3TyJw9V1lb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXx6g5WpYB9NAY
 SvUvYzEqit2NbiTmOTso+UmLySZhnbsej3mR5udbb4FVGrBu4e+2hHPecDx15YulG/K/zvyKPhx
 qBwuYIKtzpQIyx3l/9s28e1ORTaZOj9gLMPKGgWg3txz/SCnRVTDnOlWHzZ8qR3X9qjQSRYa0BJ
 RtLBxQEK9tYsW23hsqrQigyBrR4MEU+oMxbIGNW5N6j2YwfQ4pwzlfvNoQqUf0T1pRQs/pZNGmj
 K+MoZJanD0mrpuT3zHl+1JWaosJHN5d+E6X4NKS7yJjT2CZ1PKvcuhL+3mfestvBiYj87Xzyyve
 SCOyRCtGYxvlyfC30fEHZA0X1J0MrYoqoTcmi02F7Wewlw06140bZ5FpYRqapo8KUG6RQz4gCcz
 IYqFe4LR/Z/dt6y851sxztObasJnvb7P4CZIKuFwhfDu38KiyGYmI/5i0u7tQYk9omTMv2jbkFv
 CWKzKT1THmXjm3npGtw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

On Sat, Dec 19, 2026 at 11:52:18AM +0100, Konrad Dybcio wrote:
> On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > 
> > Drivers can read the SoC ID from SMEM, but not its version, even though
> > some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1
> 
> I believe 3.0 is pre-relase and we can drop this

I didn't really care about v1/v2, but I don't remember if v3.0 was
something used in wild or not.

-- 
With best wishes
Dmitry
