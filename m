Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796552888;
	b=qD2INGabGW8PWIOjcj8E/3QcdlYRhj/Xy23ZsFfygwfCQtva2Sqlu0eEN5+FrEu4qSsE
	 7LbPYeToYGw/0RrzkuaSVN7YQzvbI6qDphgruID4sf18VmKh2sY5StDKlkblEHZWYnGiJ
	 mgVCKx6bFNK8Dg/K9EMefjs/I3zs26Eis2yWHGeMx74PW97+NVYphQofdRNv4k7wxv9IV
	 V2Mjm5fDmseBcs95HsFuZAYa/ndFxdS+Hc32gveGLknmFA7qvSshrc9hT1nWDFfLdcM5w
	 t0nQtQlsWSfQZGIL2Hi7kLPCXYyHir3XxcnFnrf6ZrIUnXSMbCspstTKfIf3YGkU4YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552888;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aAYExVLpLaR8GHNs/esQPp7vochUI0HgPTHlHGqhf/s=;
	b=jv8xrHM6GnExTV/CVl3tji0U4IJLeouBLUzFLltGgccjxqm+/kUKO8kxcNlDloACJIxE
	 UWKABDE5bv8LDPpc9lAe5aAOp6YZjiRYsDdZGOPvxQInGU0zPBbmCI6AWo2bktPbYNJsg
	 njdeHMmK486F8/TUqFrqO2yVNeT5+VJnTw4K0A2SlSS4xGGmkqmlaW8gJ/kCbADcXjB9A
	 IYUbKKA1fZRjI9bBaAzNgO6bO7OYELIcXPX3GxvGarzeJWCdElcVya1pXzCz8SOV5G0He
	 QRkAkI4WCHf59JxORU/yxbNsl8ta/BrLO7ymHhniplj1daaI3E3yJaJFPZdxLL1vr8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VejPkxsu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="I/l9sL2e";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C0B606A326
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 10:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2C0B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VejPkxsu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I/l9sL2e
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AMPJM1939106
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 10:28:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=aAYExVLpLaR8GHNs/esQPp7v
	ochUI0HgPTHlHGqhf/s=; b=VejPkxsu5WHqA6xmL+O/tTEywQgZDxXaDj1zvxeb
	EhFgw8lRpOJTo5PS25MfDCZ0QmKZmhF0DGeLsZgUNKoO6nI0UcovyYYjz5m+9rsp
	TlX3FY8o0KBC/k5NW34JSq6SX38usrVidCUNAXN7bCGl/8Smjxp40mWrl1KthQWo
	qgkHrQ6S6xT/YIQBY17ixhpLFyqPqA0NKnFkc1pE32tDZnkNbOAGg4xrmSJbA3M1
	HJnJmFL3olG0pTYZsiyUvQx8MP8cbeRVXfIrVpDhA3ba1hJjhgggxmDvco1wggO2
	1Hnt4XVcEVDRHfBlULQ7rO0yeU9slkzah3hGwBwnDSQGdA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr38n4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 10:28:06 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93909014c85so432645785a.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 02:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796552886; x=1797157686; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aAYExVLpLaR8GHNs/esQPp7vochUI0HgPTHlHGqhf/s=;
        b=I/l9sL2ebgG1GdqdHuSgp/JVATzkyjEfCeKWFTNcymvCS/CFoD9XiSR6IRK5R9z8Vz
         vfTLNuEb8PlGkR20zRgF6K3KkVF7/ac4NbI6j/6ECsURxwidIUAm9lmfI2yMYXbDWWe/
         J08c1uYsa2GoI86rGcjKsM1x3jhPYPPc+KJmPI5mKfA8isYnSjLwXHOe0aFZBFItZ39s
         nxta12aSdqQuA3Cr6cmSfk5SGriBNc5g7D8/88GVkvMztJWtXzCSbYqbf+Y5p69ZTXLw
         txz4NAIUlT9Er6U5izPQQRt1p39DSgc25Lrf/PwSc3lpftbnZB3ffgETeHRrBL4Khz0u
         QzPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796552886; x=1797157686;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aAYExVLpLaR8GHNs/esQPp7vochUI0HgPTHlHGqhf/s=;
        b=ZrnkXzSVi0jFUYD1ZCtF7nII1/Q3O8ei9g7q+MQqQxsyz9lC4fg61l12ADfV0BvpOK
         O0leWF5QQ9YiVtBSikSLlE4k0byail9+flP3l76Q5+S/ffY0vqO/4Q8OBTSmNSEg0ZX0
         ztSLWj5bwIXPgYfyWNlMq8/R6Ktd5bKrCPnUVVJqmwO2MI+RfYNQDLMLMBImo10Iwjwp
         yKK7LcFHup+ufXNAWp6o5dgyzCdxlTYw1ccM+kfIqLD3zEW6/bPF6KTE32sPvBvvLOz9
         7Q3e7bElCsYYhuYtj67WQC9ZPmp7jhVlsa+UqYpFQ9yiUBjn8chQ8Aq3kYcnY9xWPfJK
         iKeg==
X-Forwarded-Encrypted: i=1; AL+hErEzFGvpgs2463L8P6CpNdU2/0RqxVEIuZMA+24vWcm6tCa0l0+CFty0ydlzH8JHoGpE2qdjFmA5eFiOD6Z2@vger.kernel.org
X-Gm-Message-State: APuU4Z85Wokm1i2cRION8mlywuNn5m4ZqUgeTNe1Jq5xAO2qo3xm1EjS
	VzlvdKmf7xDZh5IIEsv+PcZw7EnJEStY5i7hZhybwTYVE8dmU5egN20UJr9luizltyV5Zt0So8O
	5z0HJi7Hc6FV0VyoHQ/C4veblzT+3Jwu2xUu9qS0AZsWg+3KtMhg4HH6oRVyrPfiwphHl
X-Gm-Gg: AZFdTZeqYlCs1Dt/r66vhAd4y/3AuqTp/ZaHHxJUjCHEjpzuXcfNuUdE5KraUNN+eV6
	ogKERTKvvZRasRpHwTNFPrzLweUoGl7tEAuJ6Szxujw9tVTEs/UPvhUW0Gc+JT8QA+NGf3ESl8q
	pFrkJa4Op2NII2iEL/sGb3BuqLz1TLWFenXI6JmgU2dGyUgoMzPORg2PSfb8rP0BTBz0XBblSCO
	AmMUh1FtsgcwZ1sVRVtjYCabqkgx7oqn1Pg8JauLCEeCwVpQEbImcbPeKfpNYnWWKRYWSb7n2mF
	SyjbDJdABNCRuaOyp7c4jyzXNQlIxfz60e0I9pLxPHqD5c4L328JKfHxPAlYqvnAFmycT45fScN
	oe0VE2t2M4OVUqyqDNnCzfUYY72jX5qKgLEQX15hiYjfGRyaptPqZNF1levvrbRJeyfJl2FrIZb
	XDnGuAOhlf+OTco83vRN38Xo6s5AEneTr1G45etNN910CNQfK9mYCsZ6AirB1o
X-Received: by 2002:a05:620a:468d:b0:949:7b15:95c9 with SMTP id af79cd13be357-94a82dd939fmr1133403685a.39.1796552886000;
        Sun, 06 Dec 2026 02:28:06 -0800 (PST)
X-Received: by 2002:a05:620a:468d:b0:949:7b15:95c9 with SMTP id af79cd13be357-94a82dd939fmr1133400785a.39.1796552885496;
        Sun, 06 Dec 2026 02:28:05 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b02561aab5sm954611fa.19.2026.12.06.02.28.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:28:02 -0800 (PST)
Date: Sun, 6 Dec 2026 12:28:00 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Michael Srba <Michael.Srba@seznam.cz>, dri-devel@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] drm/mipi-dsi: add multi-message batch transfer
 support
Message-ID: <gkeiv4bjhikjv7yivlwbhm3hzhl7oc22nsa34narb3zq3vlwwg@6hcaanxhizuc>
References: <20261129130026.581466-1-vlwwwwww@gmail.com>
 <20261129130026.581466-2-vlwwwwww@gmail.com>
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
In-Reply-To: <20261129130026.581466-2-vlwwwwww@gmail.com>
X-Proofpoint-ORIG-GUID: 00DlTmVYlMqcvDhTG00kClUSWs-7biRh
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b1538b6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=RPW_Jz2yqdamE6R7XVgA:9 a=CjuIK1q_8ugA:10 a=ZXulRonScM0A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX0bxSHZIe4VrZ
 KKkaZxsl0mINStw3tJe2wiOMaXblCVy8E/qPsg5RdvXEu+xclxh/UJpnpG6KYOiHl5OirkIj6zu
 63fD/e8jl50CeU7fvF88vURXzTsK5uX7+v+M1OCyEH8AKDAt/HO0/QoygPkFt5QFTEH2RK3FnMC
 uRNq3fWXwYTnApXPgvFLKOubL1c7sBY8dDWDCOJRHXxzaD/DazaOati5VHVj4eJ32k0+qTsNRzl
 Yp2PqIdfsLHnQtfadYgxfg9eEufoB5cZ0719kO67y6+Hpi7trBkb7fskaTVwvrY3ruGk13ScnO9
 xtSR6gm4zx8LJxN+uf0V7PostMzxGvbtJKuvcPiEGwG4/K6xjYRTrLsNwlmVCwxGUTAyvKadrXZ
 GeWkR3OopkiQon/YiVpD+UOELBuRi+pcG/QDau9svHuvz51jADzqg5Wuuld38PCKw31DyubB3Ne
 Pai0UcvkCvTQfijvo7w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX3cXDIIWwDljJ
 aLVHU7jbl9PMTcKKoNQ5htCGQwSDkLk5aA7axISmbQcwlW/jY49STVXphJPCwPYoGVFnjtMFfKV
 MZltDkJsechrMKPfswkes6IQoEUoIs0=
X-Proofpoint-GUID: 00DlTmVYlMqcvDhTG00kClUSWs-7biRh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060034

On Sun, Nov 29, 2026 at 04:00:22PM +0300, Vladimir Bely wrote:
> Add an optional .transfer_batch() callback to struct mipi_dsi_host_ops
> and a mipi_dsi_dcs_write_batch() helper (analogous to i2c_transfer() and
> spi_sync_transfer()) so panel drivers can submit a sequence of DCS
> commands together.
> 
> When a DSI host implements .transfer_batch(), its hardware can pack
> multiple command packets into a single DMA transfer and transmit them
> atomically within one blanking interval.  Hosts that do not implement
> .transfer_batch() fall back transparently to sequential .transfer()
> calls.
> 
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---
>  drivers/gpu/drm/drm_mipi_dsi.c | 98 ++++++++++++++++++++++++++++++++++
>  include/drm/drm_mipi_dsi.h     | 21 ++++++++
>  2 files changed, 119 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
