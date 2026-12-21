Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845092;
	b=nbxuwfG/oDSHb834ZjofkV5U3jvTEnuW89GzXe1bW+ZDrcg+wEWsrmArAbxM5Hpqde4O
	 9PGEaiKF3fbbT6l6VVc4z8GavdZxVP4PYDur5F+IWS11x3OcLe1iEm651fTd4cKgNBQ4V
	 4afTKHucdXbuBj/V/mLbLMj+WSWPpHFoW5TZxYX3gWCTUpA4EltSbuOECpTJSxPmgBhy3
	 YQ+HNde++b08O+sKpnwcs8jbozNXxSs+gs6Zk40GADzq0s9RtuwB1gvZw9hjSIfyo0tJ0
	 sCNxP9WvkIBKA1r0a0TYB3XrUak5orQBs46gFdFuUcGf5/GFfAMEtec5W/RCzia7QJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845092;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
	b=Vgn+bD1B/c59fHT1e17xCTvK/uB/dR1zC1E0ISFPh9S9OX/BIcWbrT4HB+IAriqKQqmx
	 eEJS5kAkqN65pviKk4ehlJOGTiAFYiBWmLMkpv+rrUeqdrp4KUIPp95SRo63PWSM8vQn+
	 Ip1jOWGhbxzhikcvzSGdKctOyVq5S2T+pG97FptyywoqkWukDnqXv+othEu63PolO5y2e
	 FZmehAgjd08N4eRS3ocBOnck+LUhoXHEjWDvvildpKnOhYBGFzPUxMoLwCJgUmGWwdD5v
	 mdnxtQylvnVi6WiqXHoJdoIsVwOUC41qtlcw/fQefRzh34bDxirIU3FJEJKyC5St8tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KbyxxhI/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UEBjgTnA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA143606A337
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA143606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KbyxxhI/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UEBjgTnA
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pBjR1846826
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:24:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=; b=KbyxxhI/1NXvghG/
	UZY6us0sRAPL2+pLW3OsVPwUrfaT4OlvF4Zf2756wRzo1HWxNbL+fjAREsCrn8FK
	xqjvUgicwSedk7IikVvUqkF42MoyqDWM8O9b2w7/r7dWUdMVQuj0LjGTGQP0AYMU
	um84IDIcoxBBm3R9NugncRwA+zSHMxthlMMYbZbYJanF5B+jCDHlm7vfx0v1qqEH
	bkqE6fXTJQ/lk0HOYOyB1Vx4TPSHBkPzCo9HfT/lwTeYPXdGCHw1gNfH/q3QxEUc
	7RwQYhiTm7TTiqFUndizilLVcCXwlh+Xbwgrg5/YmiU59RGz1JN5U4azHzgted+C
	Al7E3g==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8jsh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:24:51 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92479c6cd5eso7912506d6.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845090; x=1798449890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
        b=UEBjgTnARw6R66/0IifQlqIMBgufkkEJdlqBUmJf7LBQg7QaVg1swo9AQxX35dI+fV
         hBLl8Cs5f4qJO4UhwviGjYXFBUCToTJZkzKwurKXQJJ6jQM35xj6077hymhCxXfuWZvj
         OqIvQ10QBAD/HpE6dfZC9H/7HiMo+lv17JsB/2sHdNd6Of0VoL+zSSWsRWxD3gwtm+Bh
         K+Sx/em8w3uDP98wYw/Dnn0qUZEBLMXQWloornBlwU+dMbySOUswwf1CNKkk3X1N3/pL
         kK1SAnDGGBfKM2xaMuLwgmgoJuDXoSlFVsH2gRPWSX9wfBBjrBSDPkDQFKCDX+2ATBvi
         FH6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845090; x=1798449890;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
        b=ZNsPZqRMLBfsLIBqwJmS5NOvXQC24FeQVl4b0TSXz9cuP67NssaY6uce0iYMfZVShZ
         aDOC24gtCHxF4uBwp+VVNOeR+SrsuXwWFI3tpN5JrjcF23kkoecOqLD0F+pK3oHsx4If
         zBUMYgbdBmy6kmKIq5IUQ7H4XnxrjiCAbwo+igB3VMxQiEsD/0jBKcEKnqYiyGKoCy1s
         lj55LoLD7tkEFQGHf13PouiFjYjrIm+7PKvKq/zw8z5OIRVNa6AIzV5T0tzRUhCSm1IC
         VQxUAQYEgB93lQu7uY55eFoDPLdyDYzNLF61lTPhvbZLJdgMjTnaNU0RYfkYBkGBs0n0
         lVjw==
X-Gm-Message-State: AB4q+uEtqiYoUNx5f9CaZMhRESDqjPhCrZpcq0owasWcDuSogpo8po/4
	S/h4Tu4dP5qjvJ55je9Q9sGaIbfAXTYGYSesKcYPJxVTaP9NmCLvEbnA3yhZ/NVKt9QFDgRL+gR
	NX06TZThvDzx1PY8FgwJHsn0ZX5wvXZ+ULxEDPnIOYV6Vc5PT7Pun1iec3Pwlma0u5sGn
X-Gm-Gg: AZFdTZfcITwpM48w32nqRZeZ0fQ11V7g7Xn/NgiH3K1NFwBMJntu3X+2kgRAjPqkQ0U
	ibf3scmq4Mw2RUk8UjCVEXb6DLIzIjKmoGP1doH+GDD5CSuQwRyX5ZZ3bOWXrraOTh5YvN0dfXK
	QoY4KRlZFW3GJTRBp2VRzjFx7Tg1hT9zIMscDdwbKRTl6Vm+IQ6D4zjjv6mjd1hFUp9gKo/IiI5
	GHUI21n74HQS4Ei3j+wqFVmILgQTMNCjaszg9pKqCJ5+KSTWsDdbHYmPKq2IV9QRLDOcKodI/qm
	+VTxExDCee/K3IR5KG4K4n/sNRBq09nXM4MqpypbdqnBpSKkXaH+lasSTZ1dPix6PKqLW9KWKAR
	QfoHFpkwWmLh9l+/qTxnI2ClLAjHnZ58FYS4K+ew/2fmwTXguT49QH/AwSQk54bkHKp6DOceSDL
	jL5VMzSQ==
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr126086761cf.3.1797845090079;
        Mon, 21 Dec 2026 01:24:50 -0800 (PST)
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr126086131cf.3.1797845089405;
        Mon, 21 Dec 2026 01:24:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm159421666b.54.2026.12.21.01.24.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:24:48 -0800 (PST)
Message-ID: <73a81b6c-0ae6-488d-87a1-ec78caf744bb@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:24:43 +0100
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
Subject: Re: [PATCH v16 60/70] arm64: dts: qcom: msm8996: scale the CPU rail
 through the CPR3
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
 <20261219-cpr3-gfx-v16-60-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-60-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXxic+JYHXbhUq
 O0w0TAjhs3mMPvzjZzbaD+oyLuhEPByLpEex0zjah/U2F4h6jkpFuHUNtlyMbeuPCvIHl07yY4k
 KYqLEkRwggF+ErnbVuC4Ztn4T2U6jQg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX7CG8ajwAoYlv
 D1cCoEH1cUM9DfzzcZF/WWIsPc6yD49Km7SMPCIE1RPcxckT+4XoXoNX8OD+/Ih4xF4qIsZgnGY
 1hhm7S1QPCNAbPHuUtEGfA529GTPQ1+E9XK+mql6T59QLaQtDmDmU9MysUhxFjzse0eNSuHaI3o
 xBKYFZASUw1l3B6q45lZq30tVQOr9bmpoJwEzwdF7vwtC0nFobc8WlAFC1KS8a1HFaGuJEe11wX
 VogYrm+oeOCsPxJTBV8s9/pP+ov3V9Z2kANlFtQYbL8JWfrba2CAKh3MtSLxDjMAedPDe+ZGa/l
 tsalcw+87myMGdHf/zBz/5b7Rk96NzKwBjorREZqTte8iqYlo5z581GHtMQhumOBoUggLU/Wrtw
 f+8hFSMbOc+mzEWeJ17aFZkqDEQQn0mCnzwfXRi5oZgFmUxgs+2QKprLZpmAk2qa8Yl//jq9Jm1
 UBdPFu8Fpdgi8hRimtA==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28f063 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=zaS6FyYYpdT9UCeoIB8A:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: ToPZj4PrWuYpcWl_e6WUfgxyN_Eqb4MT
X-Proofpoint-GUID: ToPZj4PrWuYpcWl_e6WUfgxyN_Eqb4MT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The CPU rail stays at a fixed voltage whatever the CPU and fabric rates.
> Several boards also pin VDD_APCC, the SAW-controlled PM8994 S11, to a
> single voltage, db820c at 980 mV and the OnePlus 3 at 1140 mV, and the
> MTP and the IFC6640 do not describe it at all.

[...]

> @@ -816,6 +869,316 @@ cpr_gfx_offset_voltage4: gfx-offset-voltage4@207 {
>  				reg = <0x207 0x1>;
>  				bits = <2 4>;
>  			};
> +
> +			cpr_hmss_fuse_revision: hmss-fuse-revision@13e {
> +				reg = <0x13e 0x1>;
> +				bits = <3 3>;
> +			};
> +
> +			cpr_hmss_partial_binning: hmss-partial-binning@13e {
> +				reg = <0x13e 0x2>;
> +				bits = <7 5>;
> +			};
> +
> +			cpr_hmss_redundant: hmss-redundant@24f {
> +				reg = <0x24f 0x1>;
> +				bits = <5 3>;
> +			};
> +
> +			cpr_hmss_aging_quot_diff: hmss-aging-quot-diff@221 {
> +				reg = <0x221 0x2>;
> +				bits = <6 6>;

This will need some sorting

Konrad
