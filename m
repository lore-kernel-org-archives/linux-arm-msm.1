Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845114;
	b=c12eMaMEWxDh/j3XEvOrNgYpBiSwYnJqMD2PL3+Etw0lm3axmHeerw4wibcUdFlAHJa3
	 qtk9A0oQp/9SreGaI7YJyShWHJ9UHBD5l8vRB+wjCIt5yaLweOZO+giUBdblK/6RaukOi
	 wZVFIB6cd4dMT1jGTwi+Yb3W+VrzTx85gOfjEwajEssnA0avsfuCfCSlhY9GOOKEj14f/
	 NOrgStS+Loj8WVRQI/isq0vuOVJE7nf1NLSPjUET2jDYUzXpFHuZuM6uVbOMPOjagpWYp
	 6lKKfmZNDj1L9zU66dIzBnZWIfhBSq3oufEVs+TvYirSCVyY4sPX324lE73YTASaELw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845114;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=;
	b=Hfasf3bwbGOiGPsIeZFGMlQNAVev0PSvsSq772crsBmTh4EW9vh9RiY2e9x84UcmJcfl
	 S6/wBITJ08t39sn1VYzO6a0jo6kTeXG9fQi4P0F52rbs1Hl0gObKnrH5DBvqbS7hwUKVU
	 biJ5bVTYYjqxPngKJpSoBOdANMBeNFgjcTyvlxuu8rG5cb3WZl5PSV0BjxJMyW2pimLiH
	 i+RZG99y5xi27pWtMpWHajEABDoQRybvrgXCLttb8pf3IItc574ucTlP1BDach6e9xLPa
	 3Y/Ad7SpFcBmNZ+Ms2uoR8SgicRmb5O8hvf448t5sVYu+Fa79X5eWilKr5MiYzh4f3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TQsLnjc6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8xZOHGA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524BB606A33C
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 524BB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TQsLnjc6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8xZOHGA
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7p5Yb2421057
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:25:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=; b=TQsLnjc6AUTW0MNl
	LMAshnuypUGChTAGod7MhMxrTnV2wbOcgnxnlw6T2elj/jBC4bHmP0onD4XcJ1Nh
	DJ3IMnlZWrG+ixZAoJhGd97xcJ1UoIIlL1tyXTAD2cmIZUcNU5AYU3Aja3x+1u0t
	dl5sE09K7khA0xWzgdJ61o0FqVtcypk2XokR7hapdEjYxbHaFH4du9wwpSgrEP1r
	jDNCJnRtsQzeaZUJJtSyXcZFJonLbzgjnpWzfZt0BUjQemyHw0x9vZ3docJc7dDu
	uYQmQTInuY3S261NIYqyKSR0Gd2cC8+3vCdlUzomtM066rwaGpVtNyNGjp00uOs4
	j/xH1w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrjwf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:25:13 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5608667b2e2so710781cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845113; x=1798449913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=;
        b=c8xZOHGA8F6Zyjw4uqBjf/MlKUOS8eH8DtKkSxHakQM6N0u+D1NZTDXXvY805i6upi
         MfwrGy1tNCjNaEjzX83VFP2QBxP7xBuPVBgrVX9lzy0SAPj6ebmBXiz47c5yefHQdxWq
         gxxOIFP3yw5+9X5m6MH4vigsFbC7WRy4o/ZhLDb1Xpv6MlInLK+JjqPB6Fo200JZxpdy
         5g5vgakNaTf5fMwbQFDB9B5t1JbRlIp9tVMs4n0d/8sO/k/bGsC/H7Ai/XBI+sFLrVSd
         icGwnhsWgRTdEFm2Q5I8SUxUoyULI0/FZZl2+covq21DkSzOsw4k81NZxT2fMXOYQRVS
         2xIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845113; x=1798449913;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=;
        b=R8yVrDSidVmf7CHehP6WHZ0rdP9B33W/nHinAP+AAdbMeZBSgwxiQksob2DNdUNsFN
         DDXFx9MWZ/4muXcZiE3x9c8t4Vt/1cwK6RFAL0pkUw7mhJrnW4PzlV6iqVKcexUEFMlC
         WsCThw5lU666ixNyK5dGjwaEYn2gOg4Etiw/yJPi8NfwZTZmZ5dcX8ApWtUSbpV5MCLd
         QlYrcJwPJ5Hj6/UpWPO3eSJ9L4OAjf8zObu72Zj6wzEc98AqZcltH3eslNYnMpivC3TY
         cccDF9D67lqOI+kaIAoH6hSfmqWXOCmsqij958TqrLiWwbHxK14i6twEgjyg09tLKnzC
         lE3A==
X-Gm-Message-State: AB4q+uGrqcFUyDYe55CBeNeS/5ID8tvCs+jjMxpUThu6dxCvEoUSS152
	Cw60UiQ02gN4m18uWEWAOlCiyxOiM6eW2zAQcSREv9HSGSmqZORLhqoDv393jMKfls+GmIL+y/t
	tzG4jppIg4IM89quCL/XwgXV1KgBdQWHUnAGSdGtOOSdrqwK3cjhUIngE00MBhGIxuceo
X-Gm-Gg: AZFdTZfMEZ+Zo3hXe6PN8mQTj9jG4yczbvZaJkh5e0ycnQ2LDjiOq4ozG7U5ObZg39g
	uVfir7ypghjvi+mBt9B2ZvqCEYumAXkKs2nstVqk5S+hqhDa3Qd32w0v037Ux1gOXCeiK9UV0d2
	QrFlO16420/t+5ZY0jvCrXxcrZ8KTZetN80STfPF2W77EhECT6uRep7bT/BJ4evC/S1EzMWHY+I
	cZNQs4EV2frYeziG7Oc8egy14/kU4pAb3bF0g8/OXwecwtEfZeKwbWkyHOCGxxvhNOSuW9hfZ0N
	pt+id29vDTfQ59VcvwiPfcnTwRza7oefmVcp9wsO1t6LVAoOg6eREjb86A2XMC5M6+RiTnLitky
	l2So9vDfwSsH4JNt5skZoThV8cSWafYfV9WFtHJMlUn+Xief7iuDgfOIrOx/ycF9qw/bp3BeIzb
	hVcQJsRQ==
X-Received: by 2002:ac8:74d7:0:b0:560:7938:dd65 with SMTP id d75a77b69052e-5607938de3amr67165171cf.1.1797845112738;
        Mon, 21 Dec 2026 01:25:12 -0800 (PST)
X-Received: by 2002:ac8:74d7:0:b0:560:7938:dd65 with SMTP id d75a77b69052e-5607938de3amr67164691cf.1.1797845112130;
        Mon, 21 Dec 2026 01:25:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca754sm159966166b.20.2026.12.21.01.25.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:25:11 -0800 (PST)
Message-ID: <1c9c0474-806d-4d08-ac75-a54fc7f4f836@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:25:05 +0100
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
Subject: Re: [PATCH v16 61/70] arm64: dts: qcom: msm8996: add CPU cooling maps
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
 <20261219-cpr3-gfx-v16-61-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-61-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: X0pHN80r4BJZtWaaFmHUPDDHHRxc1huw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX9O6DwZrZ7SE1
 BF73Q3gQ0ff04Cyk2X4mRxd6H2ABhrddBaiQVjWKToZ4jf7Xr4AFuKTUG4VIt6+IYwTZbFXrvRP
 yMcz7rD4UbQerak6Y9lOTvJ+RBU9wyA=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28f079 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=6OmU5rNc_FhLBafAFuYA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: X0pHN80r4BJZtWaaFmHUPDDHHRxc1huw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXxt9mmQRS+LPd
 E+ltFAmGw+sEPTOfHeTd+mv2kXGHzlUwF1907SdaNgMOoESJooLXu7VEMU0fystX7IkWuDYSQfd
 WKVAxbsRGdxIiNIQvSw43rm/Y0YcQ2r6jCuqHVMFjfdqA+NVTdtACZ1eJ/DA0ISaagN/iRnplc1
 7AVidWGB+kySF/2Z6sMz1O/RTf7Gav7r8vkTCl4Zf7hiJrPltZGY+0K9KWcxZZupNfGsAChq3e1
 tPmf30NGJIcS8fH8GlynOo2IJi+lyUZEZ0EPb0jwzCDu28CE/4gBMPCAcwRGy+L8vpCmA2QAC85
 h1o7AxEQH8quHfVKDi7oTc9YJ3eRufZjchRuRsEhCKsIcrpSRaW5k6NZb+e4aza6/VL3CCAct5T
 qQXWLGD37g7zq9c/NhZ2sk4FHkfH6frwfJE7EIMjyf6cyuDM4zUg7VHBw40m5MNhlCCGna3biCN
 eN1L5xn1o5C0iFWXqxw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The CPU thermal zones have passive trips but no cooling devices, so
> nothing slows the CPUs down and a sustained load on all cores runs the
> SoC into the critical trip and a thermal shutdown.
> 
> Add cooling maps throttling the cluster of each zone at its passive trip.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
