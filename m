Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844164;
	b=rrVKmJiNia3XHdrq1rP6adONtwE5umsaWP2jnfdFcEVxeqL8irVF/0U9F7Ne/IQgzHde
	 I1lTabsvSfi6oCL+cJv5GoZ7KuAVE86GoSzqWB1Og92vP/DRLBeVeqSvekpK1EJTpPclw
	 l4OHRGVfWeK6EN+U9fF7xJV6mtO+KlysrjtSpIakrXufShBnTmQua/gqDNvgOOtVyW5Nx
	 a8HBgwsLr8oDm5hbvVumYfFDoHlMqjy0mAued8Pjv/cqvesTe5S/dfTuQDdRNxHVwBGl0
	 MJ+LvuaPArT/P7LKXzf86tgJf7qaWpvLFJ6vPzpGTGeASrX69CoD04sXt+Q7XZsHGcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844164;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
	b=PLI79j3WJgW/ESXk2Qz0RO7L5irGSudk3VHXfOeDZRKYS3jAN+bJVyKuNdqpCv7zPNS7
	 D77G8hTmuqyXOjxiONBdPZ3luWkjGqR4h1SMVHBKcxBkrPY/edxAY3KXonwMvG9hBRlOh
	 3xXEQFZK257nBsaGBuhmt34OMpS6BvBap/M+M1o/6ONs+zQkIw2Cbo8Dcb0eQNShRoIjc
	 3GI2QDBRWJ76RLdu1f/MH3Dx3K1T53uJXT+k7kuQd6U2BB3mvBS1FMU7vzVT/PCSdbG2n
	 OcypMS5Yu/+ftj91DsvjKqiQd/IXTqCIVoC9ah6ox7tANSuCsCTuwJbUapLKD8lHenw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ADvooeaI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqtgWMEd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50B9606A339
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B50B9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ADvooeaI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqtgWMEd
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pg4G2961660
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:09:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=; b=ADvooeaIWAIgOsOm
	C5yJppd5HWqlwrxvkVr2ylIHOjW7pa7MjMTUjE++3juP67fR3YbugDJ9Xrgmcrgi
	gOgIJ2vZdOazQ4LcHbb2jX2dUQTNgW3PgAZHX5tyfnkj8/2ke6THJFklB2gYVDMo
	D6mXWRZpnAuUqNtghRjV8MEPagzjhGARyVmsYIy9wxPDfng7X7q2P/rVyZsdvgHL
	TamBnxFqmYmpwvSzN4Q2vnAVX1/sH9+85xZHTDTovrNEs1qbxsLIBIKsYFhLzcnO
	u60dxCChtty8+QhlzA71EZrvaWXaUMO8rzvlT/XnHLHGVIDYZRSVUV36Ih9g1NPb
	NGWoBw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hwkj3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:09:22 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5606ff1e0dcso3737311cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844162; x=1798448962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
        b=kqtgWMEds4IsStQT3SMoZUjffmiZGJYFcSsWg42vx/DD4L1Uwh0EPTlA3Ie6x13dl6
         owR306bejx06D5dfWQDw/3+OvanfFrM4/5C5smVCp+QlLa4R5jan14QZiLA82I93y9J+
         S6kC+iJGgFCkCoixvXrlQ7LbfIwy7s7+pUWQRHnsFlgXDc1D+x550ONHGmj31b+J5UZZ
         byu//bGw6mJhTWhu/oYdex/xzY/tiWd0V6jEu9YN9HjyPEkgSI34V/6apfSL7g9HHFPY
         b6k2zhF1YZmDa1bYmWX7ml0M5n4VuDfHoZ4A5ggIKgMAiUfyVJ+YAbj1XVK3ma69rXfk
         4Uag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844162; x=1798448962;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
        b=UYy3qa/OryNk5bS8L01Xm92w6u6090s4f6TYPHKTsYTDKWVpsCi2ZLsm63pkFbc5E2
         1zcgGPzsKUIUtaEZzcVtuaWlSSU8p6+v9UZ4YlaahKC3Urio1vnZ/lUtGDo9tDyAwBnA
         ZxfYOOde8xekTc0CWnWqAuE5fT7OMvogj+JKqr5zR7toZeNTUfhUIux9RIrdRbW/Ig0l
         qgAmOGl0yy+tdu3UHHcluIcwAvw/gYL4Bcv0VQ6vDx9Djr0rw36rNJDiDP1CDCtpVWNT
         +b6aX9HqZ27Y2NNWWaZWJtDgdbPZnb3k2B5UzSu9kzWOXQMyHGvEJjdKyJhnF83SciEv
         MSyQ==
X-Gm-Message-State: AB4q+uFmHReHeuI2pXs/TtlN4M9bB3bSuid8p9CGpMWi7Ox6SlGMqxzX
	YTh4ARZGH1XBzQ3MkPz2gtF9ZdRXoJXOOXhdUQN57b7Lf1QzurJ1/rQ14z+HAnOYvwkyyGEEgOF
	Hwi9KLiHNr8uabi0/ptG636jmJ9k/wVMgapt44Z4AGW6VqQdLDijtAs0AM1qs7V7SdQM4
X-Gm-Gg: AZFdTZeYm/blM0eLhXXCfkc64BpR0e33WEIH+Vq15I6vvSe/5dQAUOaOaKkw1uwaekT
	RE2/JGGEIFGerFLtt3v65zn6NXmaqWUbb30ISOOxfADuxSPc/DlWS6eb+9qQrWccvMVJ5jNR+AG
	XckyVXnGICSLFv6cd7IawL81Lh4AGTY5eg0BghMhsu66QUlnWcci237lfQ+iqsfxN3zdnKCkAla
	i4r4VqAk//W2qnfjTgTv3X57WRBM8bGaJeZlPV9pIkgPADySBAaqXzE7TlARQcevif+tBkrw3Bg
	q+M21ayyPBljTKW64iWl8albGbeG56x6iNg9ovFNp/71uz7hSBu5fz/nUMwlv7NKRsW3KJS+qP4
	T5LaSJx8Cmgd+NWNSY1jeGC1O3UMc43EgYTXrPSZlSL+tI8YxJArIz+94lMxMr9IBJ2XUAPYtfE
	0cpVmgZQ==
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123433371cf.0.1797844161728;
        Mon, 21 Dec 2026 01:09:21 -0800 (PST)
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123432831cf.0.1797844161120;
        Mon, 21 Dec 2026 01:09:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm159221366b.1.2026.12.21.01.09.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:09:20 -0800 (PST)
Message-ID: <6ee4d8fe-b45e-44c1-83d3-98859ba63ead@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:09:14 +0100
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
Subject: Re: [PATCH v16 55/70] arm64: dts: qcom: msm8996pro: read the GPU
 speed bin from its own fuse
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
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
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-55-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-55-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: lsP3avFGS6iZknTRQjKGCoGEEiVcaS2H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX7vrY1QVLrwQp
 x40VY7WOaNckl+mVGN9c6N7UiMy17aY/TDPf5Qskqz4QXL7q9bX6d5JixmIVP2Z9QMBFKhBSTe4
 XUCRag3QHiyc13o6re31TxbJNLOYYJg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX2XRhCR4uf1qf
 l00apxf1HXE6WZdq4IFj1kngot8F+pC11CjGnKhP6md4dv1RbMXu/rlKwr+8OoN5TgbnbP6Dm0j
 23vIEcq3vcZRcM5a7whtEHJV5I57p50rhbA9/u8NBEzdhfhi+QcSmIbqRL51uQsZzyH3yysIZIg
 V1TVL0Yq8KSbBnKs1HSC0Y08ufHjq5uNeEBipQpN/uV/5dyn4dwkK5h5P6jMjTO4ZakYWtp1ZlQ
 9IoB319dhjSHMvqLW2Y9lp9m3Dd5UjHwPcLrLSTcUevgdSvMXmRha/z5WQbHstKGq5hfOvPtdxc
 O9XmSqe6XsUlxHZt6j8n3mIXJHiRq38DwyXatvOtioZUDZS8Fo4XfIgKLzQtM4LGmGSRSnClpZd
 k7g8NV9zyHz+HGi0Uy3sADeuuiqtk+o8FSpsX8mRYDThb7+PhPRnjPtMvSlI2/elKtG+Zn0gXRo
 DXN2vFSjc16WmNq7spw==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28ecc2 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=ZBW92e6TXgLlkU1uR4kA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: lsP3avFGS6iZknTRQjKGCoGEEiVcaS2H
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The MSM8996 Pro GPU OPP table is filtered by the speed bin read from
> the MSM8996 GPU fuse at 0x133, but MSM8996 Pro fuses the GPU speed bin
> separately, in bits 4 and 5 of 0x13f, which is where the vendor kernel
> reads it from. The value at 0x133 is the CPU speed bin, so a part whose
> CPU and GPU bins differ gets the wrong set of GPU frequencies.
> 
> Describe the MSM8996 Pro GPU speed bin fuse and use it for the GPU.
> 
> Fixes: 1ae55caf9e93 ("arm64: dts: qcom: msm8996pro: expand Adreno OPP table")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
