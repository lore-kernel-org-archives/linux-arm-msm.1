Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992558;
	b=LFYiqtEYkGY9/QlyHSfzvi01BHULqTCRF+ALT/4820ajjFF5a8SiCg3qhvjoUsNu2CsE
	 Yha9iHFQMSNtkh6+Z7KwyFOQkEUNLRiRzikJOIW1Ni3M4VOZ42cIftTNdUVtSViIZoKG1
	 2RYmiE+gjz7etEoQyQbtrd6QEm+hOa4gEtTGv/TqCBq5CAdX1f+Oojngx1dDLi7gnxACo
	 w5u2EJvdMv7GutKpttTD9hQ5f1+191s3pgS+pwSczh6TdkPPyVJ4aQoy6JocpenaTcpgW
	 CVhh2f2zkFaJZDcPRai/xZQ8izkfiHGMeriNbqascdnbrElANME56Vsps6gf9WxHBvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tCmdU21iw8EfoDAB5HcF2nraQA4Flvl5L8rJDpqIdNI=;
	b=EcEGSmBSYYvKrrqGMYDKp2QbCmzTlsDJCgpYOZrFJUpt0XjOAeqkU1DQDbQpbiiVzB2R
	 UW1T3GjmEVH4lD11Q5E0mYpCDqgM7+kI9hrgW67PD05LHg0CASU7OeP98LLEUZDdrKDvy
	 B+5u22+vUcpu702lE6hhrVz0H4frvbPqb+lJKNgJ49z0mhErOvTTv3+h6TQjMMJJjSZc9
	 pGNFm0wRpW3uHJB4yQeoZ1twd1Prrn8xPRG9uiyHIQxqcKoVUeu0WSjbklA3s19pgRQXr
	 3HmLjN5RmdfokSN3QJnTuNh2mFQr885piBmIyrOyR3eYNXn5fuxKycBMc+26d9U2c4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h9q7F3m4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7s3kNxr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B912B60A5BC2
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B912B60A5BC2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h9q7F3m4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7s3kNxr
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pA5k074106
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:35:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tCmdU21iw8EfoDAB5HcF2nraQA4Flvl5L8rJDpqIdNI=; b=h9q7F3m4+pfc6kxw
	I6tRjxias5DBy6Dunb4Rf1br8Wsyt+Yb0g630J1wqQPDxupF6Kk7gbrx3OKm8xKP
	RiQVXbZ93HzMkY1NWEYsDnisvp8t6pWa+10MQzaACASkD7NPT778hD9Wk2I4GpBb
	blQfS/fJA41CONtAuErhp0Q3pnlrI2iKI28/MnYa/5PjyX6fyt9RGI/OG0sEw/IC
	4PBGbKkpFUk60tCoCy7doswOhWadECya+wA0WFCo+LEFZZsGT/vbFgqF1Vd+Hmtj
	9k4en++R0PUDQ12+9PWcw975rf9fpU0TpnMpsQCjijWIoEn9msN5tsqcniRVihLj
	e0W/2w==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt919rr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:35:55 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9906ce36960so12290241.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 04:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992555; x=1797597355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tCmdU21iw8EfoDAB5HcF2nraQA4Flvl5L8rJDpqIdNI=;
        b=X7s3kNxrsI2Cg4vIRn81EDU9S2kFu89ACzQ9Scp4xfizegdgvLKhWTRWV2R9kCq/tN
         d1VCFWMzbJ6YPwktpPDV+e65+Ulo2iW9sS2Iabf54a1cIn4IhwIc6iGeZRQqWhuNraiy
         AylLHcf8abDkY1fiMEnpKLJL9TZkxqSlR9gPLVaj1q+KnHvYVjLsG1DCoaaaeVLSExV0
         Z7yI4bkY+YuHsbENYPvcE1A3MPHvJMBxIxoaUS9xFZ/UkuLafEv8AB7qHrgAuQpJXsBd
         wgYjWElUmHU1glRaWsbME7wBIlde9NuwBYN7BQhXBt/4xs5jmV6UEVewbSIMOXQh6mve
         H5jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992555; x=1797597355;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tCmdU21iw8EfoDAB5HcF2nraQA4Flvl5L8rJDpqIdNI=;
        b=XVKvKKfE48LR0Guq79ACb1TDas0uaXWmuRCqVHoqO9L8t8UkUUjdn0nA2fri6UWXXG
         o43LVIFiD/zOBn/1dfXJCZcv9bUpmENcwes1UVn3qsPaHP2sjTNVYv+pPyec5DZc8axO
         ne3sR3SPssRLdfo+GiTEQc+Rtpjl5ufwu9kLirBuFJxbpfExAPTPOrP/2umSHy+9zpbc
         ig5CNDUWoe2NoNFa24LNmWd5I/y9vUZDq/DIH6O9JD9YqTV+0bLXeNk+tUpmlQkrbHJe
         2nTIQT2Rni0nRFTn5WABffK5hnp36f53dqZtISnZBdtTC17AZDCzilBePyzAk+fku7B5
         C05A==
X-Forwarded-Encrypted: i=1; AL+hErGEEU7QPTVVS4+dwn9a+Po4zd4EJ8Ct5YqVshX6JZ9ltGIMOFrUDfCzvgM7dYh5A8WEhqeukXr+JQx6J90c@vger.kernel.org
X-Gm-Message-State: AB4q+uGOmGJY0rSV2AtueTws2wIYI0MzNRAhW7iQ1DPzIlVyWflwdOD0
	b1cRgrHPuzJWfHJChedm2M668s6QVvxJpsyjF/hg5gW2RIbXu376SBSyWCYUdR0tkE4XOtQ8r7O
	2aKqtnnmT5fjdaZIpvqEoSUpVEIaKGEU0IV/aXpisvHzVZKDVGYwVfGRpOGqgCbe4X16N
X-Gm-Gg: AZFdTZdwi+bBMviscI9UOpF17qSC+T7PB6WlbQp7/MvSins5dGP/Sylx/DBGgl3RSs/
	vMe+qoWP24ZxsPCNhAkBEV1+qJbzYXOpLswBCl0iSQXyfG6IMequrP0/A9c4T4ZWr7LUMY/j3DZ
	2alZBqnZpFkKCl29XsdR9+d5miapazDqOdXvhXTnGr8inLiGLpN9T6XtvkKPhq3MRc8mmLtbGox
	RKtwudKseAVCf0sqY8M+0K+GdlpMseLPisq48zOai1D7TnjE4Gan6fxwGAlv8N3A45wYML1ZYp+
	t+QNVmHXcm6NGpomGiPXrd1xxesMfr335Lq18EoWu4HKDCNYiB/qNHsbdFRZvlYBGfQBDBkp5r9
	iig0XXS7r4ZZLOnPH4rbfBIgASxRqTfG9EKmobnho8JsVkjwIjH5S90X4lU5O7VbqeJWnHBs=
X-Received: by 2002:a05:6123:55b:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f0674991e1mr1869645e0c.1.1796992554838;
        Fri, 11 Dec 2026 04:35:54 -0800 (PST)
X-Received: by 2002:a05:6123:55b:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f0674991e1mr1869620e0c.1.1796992554324;
        Fri, 11 Dec 2026 04:35:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d099319asm75448466b.36.2026.12.11.04.35.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:35:53 -0800 (PST)
Message-ID: <dfc66bd7-8ff5-4275-a7f0-b18c216c2849@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:35:49 +0100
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
Subject: Re: [PATCH v5 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
To: Nabige Aala <nabige.aala@oss.qualcomm.com>, Vinod Koul
 <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
 <20261211-nord-drv-dt-v5-6-e33a86730caa@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-6-e33a86730caa@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX6STy5fVXo2lC
 t/rdnONzNmEfgt/csOy8iAQnJ+qowNhAbFvh6DAJsffB2KrujPooksC1GstM3tMUpHKaNjqFFGV
 BFEiuwoEAl2x2UtK7XxNhSfURWMADiA=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bee2b cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=JevJ3npCLOtk--tvg54A:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: A2q1bP6tE8SDVlwBCb1EK-TFr0a024ts
X-Proofpoint-ORIG-GUID: A2q1bP6tE8SDVlwBCb1EK-TFr0a024ts
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfXyNVx44ADEhZw
 6Ef/l4UWSVnZldWNmBTIP78cD+j67U3eC+oEn8Hhpbe8GOusAUbSgfkgPU+f6h6uC2bCaeAlXu9
 9jmBQXSIysX1xAQM1xSYgC8kqm4B1uISJG3+rYYjoWAPBnUquHCN4Sl3Uhh76zl3vyzxN6kEfg7
 Xl31BeVMTBfAfm+U/81tmpUZlHtcjZfjx6sfOu4Nr6FBainjlI8lj4Mr7vZlym4t0/ldZWU8Ssn
 wL2w4HJeCturOs5Y75X5TmeGVQUv7i5IjD5PXmlqTLg5yKOrnOoyyz6UJUaXcSFTFLcPqNqIJpG
 qRwg6mv44JHkwzlR4vUhRLj5zlhBUNYNhvDzCZ/x66hiAxFJMUG0Jibh6O68CnhosS4MsD4hqLW
 +yUlJD40u8xT3szHgl2aIUbhIY9yWkw4ekgp7WV9VfYJHZQ+lZesvVrwodVk6pzKZ3f1f6dSJ7Y
 qC5P75O5WpQpgUhDHVw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110050

On 12/11/26 11:53 AM, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Add the DPU catalog entry for the Qualcomm Nord SoC (MDSS 12.1, DPU
> 1499A). Nord is DP-only with no DSI, and provides 8 DSPP blocks, 2
> writeback blocks, 8 interfaces and 2 DP controllers.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---

[...]

LLM found some mismatches:

> +static const struct dpu_wb_cfg nord_wb[] = {
> +	{
> +		.name = "wb_1", .id = WB_1,
> +		.base = 0x64800, .len = 0x2c8,

The base should be 0x64000

[...]


> +		.name = "intf_9", .id = INTF_9,
> +		.base = 0x3d000, .len = 0x4bc,
> +		.type = INTF_DP,
> +		.controller_id = MSM_DP_CONTROLLER_1,
> +		.prog_fetch_lines_worst_case = 24,
> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 5),
> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 6),
> +	}, {
> +		.name = "intf_10", .id = INTF_10,
> +		.base = 0x3e000, .len = 0x4bc,
> +		.type = INTF_DP,
> +		.controller_id = MSM_DP_CONTROLLER_1,
> +		.prog_fetch_lines_worst_case = 24,
> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 2),
> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 3),

The interrupt register for therse 2 should be MDP_SSPP_TOP0_INTR(not 2)
the bit positions match

Konrad
