Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845440;
	b=42ldrf1Ja9b16j94hDwvxORO8LlRbblCjm5lorOgJPfaZoXmNqFv6K83cgVelarPEUMt
	 8bF+hndKQISkXFmvg+ywIkE3eqkYilH7LcCwP4t0SNmwQwO38sGdLLmtn6hSVcyfVMBW9
	 hNIL50HWhNskRNPrAn9UL236vt84yPsgXG08ZMvZISFBpwmZNnCtAjUL0bdNBGEXiL0fq
	 XX9ECN4oAan+mKAvUnQ4KVTspTaiYg/kuK65O6CBRQIVJW8Ef/s5bN5814X56vy+Xnpsh
	 81A0SyliySf/mZBfS+LTFC6gUdWcnhFS+TNiDsZrru+AIQLS3FZzhTH2UMIjGDrMWJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
	b=28f2wue8VKzIMoOa9ZOxaBFnxQhSIDsdA2ctzbF2SF9GrgIEDxlouH1LSe8K2OyIwigF
	 NyedKS6zMmb2ZPOg4eBGW0ADjiYE4bV9oFuvqH7aqgTB0W+QclR/e+oP1P235uIChy+qz
	 4pMGf0ZqYJi5LbeIg+YegMSIGgVtpK9uEAo30pS3zINb6RYLJj27bXy419qwjOO2UUJY2
	 M2ZF3oH5ME0s5R+aZvTYd07WNmau3phxHymeN037W5O3Z7QLdcVVc+su4G+HHt3f009qH
	 QA6sHqyrzcr0NeM1T1gb77JLIf9NcPw0Ey2w38mLgGDNL1R3UIUPVXI9eIBYsQ/zUyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dgu35qfy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=At2bJCWF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14641606A33B
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14641606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dgu35qfy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=At2bJCWF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pewq2961617
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:30:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=; b=Dgu35qfy7ttNDoNJ
	i4SwIkC4gLCSdJby3AzNgVrMzYQ+Es82uVRFpGFiO1/i3b7eVRujneCuK6m0I1SM
	+0KBfmJJsI/fxXZ2AcMcqASyZsFvcGk+YBjfsknvsYOw0Ii+bKZUSLU+SMqB1nYl
	oGJzlh3uLU7RGUtY/LN9zlZH7DHqFgq7ghdsXokAtX6G84oXWRmvn2FwiEq+rBkb
	Nsgw4Xkd5eqwZxLZTfDJp9cAjlvdARryaM21frtBAWSfK296xPKWvycsrFzl+qKu
	AIZ72Q6kCf4qcEm39vVCdaU1V10GHTQ7AkmHu8DWuho+Pb+dBNeHVIoh+lSPF5Cb
	DaoTpA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hwp05-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:30:38 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9248fd176c4so2416316d6.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845438; x=1798450238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
        b=At2bJCWFoqytQXW0DYwitCmPkZZUGo933ERtxgnC/jiORjx66GJXIJPfpRbU+nyADe
         RPOYs76GBsHvDwwwXDx8XWiPKxtzTx5zSIalgiypWu3vmwSge10KyC5yIEF7r7pFIMmm
         SexQBeej67+ijF71MivF8JWQLs0Vas/g8SEhGSUixW0KfpSzDb7aAwwzbV5qetjUmYw+
         O9tNG7ioKKpi7waY4hGE/9COpkmkvuY9qaiQtWujKaIVHu1JVld+3M3NlrEPf8WzWnIz
         qDwlQJVZn+kWo3QdN0vsRTLK3Z1m+ziU89AqR8HVXZV6EjHXb5XRnhypBXv0moi35ucq
         9FNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845438; x=1798450238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
        b=RoIVmn+IPUvMJMqpwS9/srWXFLAFwXjI8IjU6ERIE69tBZMtbQxoqueAHMXflydCew
         a1cc1UjC8vk72qwSLXe0xBEWlVI2fndmXk7H9CFKQrzYojsZ3zyVdg6ZQdFtOPWvFLOq
         9+B6jcAJeja0t4hul3qiiTRjm03DGMoGcVMjWaCTP2BgQHaIpHIDpuR04ccTehoRzizC
         RDJ+HLAAUYpkqKb21ImA8rQUERXGd87xXebynAz1CFLf/S9/so6aJXhmyJomPNHEmig/
         eiB6WVu2LYXONEl8dv305S0K+FEeGwZ2E9fTtzJOdoHjyc//FR6Qn463OwrTFejIL3HI
         suEg==
X-Gm-Message-State: AB4q+uFfjzArEoVmrMFt/TA36kJg5dH+VATvFeiX3oljXhgbDeMa/7mB
	Jsg5wXxy+eBykL+9sLfKXzyJ9BDqC/5Hzub3x0ZHV6Ei0fhkWyb6uGKCjgu4k5zgCa7jjS++Dmy
	1qOUFEOP1+twSYBt1QjNkoOy+6rZl5+Lf1Xua0iibS5gfuR0RZavkbeBVMo+Ey2K7mmvt
X-Gm-Gg: AZFdTZev/GOALgZjcXC2ie8z9K9KJFGPG7QkccCPUMJqIsRDbriZUAJztLgc4pVF7+0
	lf6o5a7SYpyOuejB7fvMpZIn5hpQkUtNNdbKDkGTkV6Es+qYWRllJ2dq3nbaakntjYLLarDWBPO
	0ATuuPqM7wRamp7vF3/6Fuxy2M8xzjZVOua9tXojpShiX/M3nE8igIWZjp+4CPI6ASkOq+Im9qu
	DqPUXfPjKdwlbenp76CQCmXtTC9aQBMS3dxjjMVoBygGzh8Z4IrIJ1XX4g6Qlo/vDkkt+1XVWXH
	WV1N+3ryfz4RrKfu8hMbfYm1kCn4SgO9Kw25wMFcR22Ckm5appUFuzRq88r1PaJQYBZJtUVXn0T
	IKMKbt0xbTGBxuMujaREpGt9QDZvi8MTalAXIAyTg/odWTQXAeIupKkVmTHOB7P9leFdtImGj6V
	s6dpO2RA==
X-Received: by 2002:a05:622a:578a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5606a3cb5e3mr148599881cf.0.1797845438034;
        Mon, 21 Dec 2026 01:30:38 -0800 (PST)
X-Received: by 2002:a05:622a:578a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5606a3cb5e3mr148599411cf.0.1797845437401;
        Mon, 21 Dec 2026 01:30:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca64dsm157774266b.15.2026.12.21.01.30.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:30:36 -0800 (PST)
Message-ID: <c0919ae2-934f-4463-b11e-19135b4b2a0f@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:30:32 +0100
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
Subject: Re: [PATCH v16 67/70] arm64: dts: qcom: sdm630: add the L2 SAWs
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
 <20261219-cpr3-gfx-v16-67-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-67-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 7gkDZ1lK4xvjVQ4I-D_if4ef0btyClSs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX7PZ6O4FQSonw
 Nhu0ykC0bqcDcHLabMu12Rp4rdRkNV8X/3CXVOt8sgreB1tpvUT+9hr1ydh4lH18lYjYA3xt0Ic
 CzIrGCbsqlpS7d85cMMcaFpVY2o/ymE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX3wO4JlohVQCz
 kCrZByAVU1wEVv8kBc+sIrTddoOviVarjMXkGHiFXnzp1es5je1aq2qxWce/ao6VcU1iZYPjmZz
 AWc1ODkEjrDAeUoraQWGuwawf6X6+dZ8NGNjI+PB5x6Mxm6qNEh6E4jT8gEeXaAOwzHsGnyrOBL
 oHViQ++iKVwYALRwpJYXI8yBO+ENm6gnzc4RDIpbQ/cSGIJVZbJV8os1lVqwU50UAVXCZTffzkN
 X72tPYsdrHjxTVG9q0NBCTlkGFS2QFcCaQ8U1VsiMqDKFP/2BGqAo5QACfiXiclJ+vFaMXMlAVy
 lGUM19rek1mIqRAWNEvNniWfpUoJJdN8pn+NJ0ZkQnaDVgG1ltdpAET4Csb4jRl25xHSR0dJTTw
 K5y1f6mGoB6gnXUSMTTdv0J2lBo7ND7UDKJ2UwKYqskmhkCWaaBkm+D2HbzQEmWX33Ekz7Swevc
 lGkrRni4u16usuorhWQ==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28f1be cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=ve0KNXPnF9S20QlUtVcA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: 7gkDZ1lK4xvjVQ4I-D_if4ef0btyClSs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The OSM drives the cluster voltage through the L2 SAWs, which have to be
> configured for AVS. Without them programmed, the clusters never leave
> 300 MHz once the OSM is enabled.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
