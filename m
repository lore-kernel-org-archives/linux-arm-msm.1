Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844515;
	b=HuzCs47H1trZMeThS9wX+gOXF/ehzOnV/wCRRJ5/esS/YdjFt57WDC6GCZECPzqK7gqm
	 xx1D6/bcyzCl6YZBa0goISBP/kRIWQnYLamdGWcBNtaVMfdkqI0MOFXXDpcelDC9wIv14
	 W4eMEk6hl8RrnDw4HXIj+Pip8j7Nz8OmU+ornVx+rV5vQtRJ5QjwKTLEvyt1cSpxiY+pv
	 4y1JP9yw52/HE5tcGXzNWZDEnAXvjkdzCPFhGiQBs9tX57/ltDnn6Ib/fT89DVOOXzspN
	 0x32SqocLd2MFm0nVu+/aP52wdAx6XSI8TjoyiNi8RUKPf5TPGEzBuATVToo8AMH3uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=;
	b=f4BB8OGNTU6y3J9HnpCAuwFk7YMYaaLwR/FDZ/5PHGEg5YsxfVangB1QRq0y/qCwidYR
	 FIZapNJt8Xx1yqS3UCKQue9pE4wc/N6Ntw1ziu0V4y7avP5MKPg6tFOBRHs+9GVguwnmL
	 fZJ27Ez7NUx4ej6ZWfv9MZNMSA7NtKurj49eOgpyeR7ewhjT8A+p7j9uMJk/acL03nLIF
	 ET2A8awcCYix/KYRKyZzdQatQvy/ED76kiasu0IQBDIU2R1eOAdLPz682fhZoAQDEW/tm
	 8Y1Vk8N4i/PWgSBwjB6GR+GtMeN4Hfts4yppG9vjkvI1t8ziC4nQB+2uuvJHbPYSckg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="eLY9UU/X";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EmCZQjIa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301B5606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 301B5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eLY9UU/X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EmCZQjIa
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7p5WX2421057
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:15:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=; b=eLY9UU/XxcCharKn
	NJJCwLUZFNg+zcc0kt6YZukjW7FRklZZFr6E0055By3zGMNFTB+mvH1vxmGJDzox
	53JBBiJdSFmY3LbuaMTH3RqQlwpTie0nsCDdF1QxdegGlOJXQxz+bt4dZa3sE205
	snWe1c13LH4Ymd25wJsNycuvgtJ3LqMSeVDNFWbiJHiqmeVQRw5Ecg2kjwnw6HRU
	MPCy7pbmcHSDC+SEre5W6TBexJvpz0QSCrwHEzBvCzmJ/HQUHGwsir6xMrLZAyEc
	8oHotLqN1JGkrpH+iW+mq5OzZxtZiRDX8n0YbpL+pUZGXYdgmRwutXcN09yzyspB
	to4WMA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrhqp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:15:14 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92494a6bb50so1419096d6.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844513; x=1798449313; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=;
        b=EmCZQjIa99nBA7z03/SGLxboFTLKvZSvTI7YPxakGr9JwqNUmNt6SFr0D01kV9+PF7
         WMe+iKhcT3RI4QrCY1LxSmWvZjDXTe0jiLL0saEnwOU3riSqlGAecnLBrBoGG9ZuDVyJ
         c6JZ/sD0gn5C/HR29jmoqm6AiTG0GmsdNk9nUOCc2X3QxtSJ1H4sYaYRvO82Xr3EjzYw
         QYOL7U1+fTvZVwm516E5dLsOG2Tw5fT6ZmB7xVJagu5Jg6X608bR9EaU9LSYMQJU8yZV
         8HVEBz7h9z7V7GHOQjGZpPP4H9DXTYMpeWSmJbE0RtkN4GJG2m7xYDP5NfWCyeieSnED
         34Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844513; x=1798449313;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=;
        b=TZngYmsED/sh9X87Pxg8nSBsTl0P2Jeai88TNQtAvy9rlr1D4dLDOrEaBHzP64/qSr
         N9yS/9pFk2ykkOHj5GGd3csm/BGSatFGoAH3uA6g+WGL/bsqA6dm4s4EtYKBv7n26KQS
         3Fvc4Y5M4Zjn9qb4LejNtl5HeNILCOL7vuBh8UfYgpV0m+vOX1/k/2663ap4sSpkCZ3r
         Mvo+BqT7W7gUVmdpj4OJuLH3DSKdmHKquXDyufgxUyL/m+gqvZl1SCvpYptrZHrLrWV+
         7OKlBsiwWaLzkk+qHqIE4Nwgg9EumxJg52tTGVEvQ6Eth3NiPn9mTh8seXJYSC6Fl16e
         Jh0A==
X-Gm-Message-State: AB4q+uHKHZYy6OhKYx5bdqTvZ+d9mExkh8Wk1sXOtG3xsU6K3Lm79C7K
	eGE5Az02TWxsSEVe2rEIQcPHe07i3iqrcjiybCGu2SG559Ama/kj/hncJTEwQx+NMxKJq6qznlB
	2fIqqOi7p8gU+6+DD74L755lWFkA1YaBXPoDR6zEhIDMPvXXR6ndhUeNTXBQxo/Ri5PL9
X-Gm-Gg: AZFdTZcqEm+afbmcIVP0S359vrQ2RHWV1HnewnmB/Q1tjXZcLUpLBSvIptq4DZvbfCj
	3uvxuce7Z19taA44MWbP8ZPmknRDJyJv5LciFArXGN+jBjcm/ICxCuGACtRj02J/6XfTm3wByU+
	TB0D0LL6yHjQArZpExc6V5mSjibdGbvDGWnJs6AzicPnnrIKqXWdCuIGeFLY1IgTDHPwr93lntY
	7TIo/x9atf9CpCpzvbsItM8ikcX36ha4qTPipy9hawxPY/IaTxtGIUeUBvEA1+ziB2DoyJVZh3/
	jwQ855jnSdPmRF9YzdMxKHmzSBwthIkJSdFFl2rO4MV4Xs0JGWDbarTWEnQ8wJW9DxDzUdIAJOq
	zmqqB+W8rC4DHQ6CdFm0BOKNpE8Up5zGomsCR9n3lSKIHpVyX468jfkGENdXY4WbHOvKLcYlOIO
	1fvmcyJA==
X-Received: by 2002:ad4:5f89:0:b0:924:9470:5929 with SMTP id 6a1803df08f44-92494705a5emr35480036d6.0.1797844513458;
        Mon, 21 Dec 2026 01:15:13 -0800 (PST)
X-Received: by 2002:ad4:5f89:0:b0:924:9470:5929 with SMTP id 6a1803df08f44-92494705a5emr35479026d6.0.1797844512725;
        Mon, 21 Dec 2026 01:15:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm764591a12.16.2026.12.21.01.15.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:15:10 -0800 (PST)
Message-ID: <85434ac2-1f64-4539-a7ba-a1ffee82d2d1@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:15:04 +0100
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
Subject: Re: [PATCH v16 57/70] arm64: dts: qcom: sdm660: use the SDM660 GPU
 bandwidth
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
 <20261219-cpr3-gfx-v16-57-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-57-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: SwuAdrQYo1GHG-pi6XK5nshlP8sEy_nZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXxOMPd/3nSJG6
 2QAbCKGGg/HFEp8g0p39dyhTcDw3bPHaceTKTbyoxSv3Czsh0zHSDqcpeTA7yEEPzvdsy4pdDEU
 kh8IZWiBguegBC3tVHOsgYThdTaLJC8=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28ee22 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=MOXV3xAwKPKYcOz0CJwA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: SwuAdrQYo1GHG-pi6XK5nshlP8sEy_nZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXxDGfXhorQ0C0
 c6lI1IRt5licGN267Y/Gg2DyykaWoJrUkAl2BqOUE78LhnASlvzcwu3gvRT3HiHcKkMdh+Bb9qN
 rRsMAb5xg4l/3bxx4cuAQkB7ZBEiN0ucUmzUnln8YpkFPtpHI/4xgzbYZqh/9FarrcJ4qb9vjew
 eC3eUEsdBk8/2YYFDS8L87+DDbek+kGL2ezBU5D8NiIRTYAqEF8IzFLVUaOS2HDfLkNWKqYWlil
 SJ4xTZgW693pCXXYAZ3kFdhjXjvDbc2ZoIEv5LTMIwWQwjR0xo3qeC/8OGhuILEG2E0gubCysEV
 A8aanCypzculMMDZbGueAQ6lOc2iZzuBFVs5wGfkpEBUuJPLlQjWg7YFmLE131rBLWbfwPwor6l
 yJ7GBZBd3SF5Q8l5RTFnW5qhhLsgqghuO2pyC71LY4ox1k0s2xafJ6rkLMLppzdt3OCHHodTrSU
 afuDXaNCAIuaQuFN/mQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210025

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The SDM660 GPU OPP table carries the DDR bandwidth of the SDM630 GPU,
> which sits on a slower bus table: at 266 and 160 MHz the vendor kernel
> votes 2.2 and 1.6 GB/s, but the table asks for 1.6 and 1.2 GB/s. The
> commented-out levels above them carry the SDM630 values too, up to
> 5.4 GB/s where the vendor top level votes 7.2 GB/s.
> 
> Use the bus-max of each level from the vendor SDM660 table, for the
> commented-out levels too.
> 
> Fixes: 05aa0eb325c9 ("arm64: dts: qcom: sdm660: Make the DTS an overlay on top of 630")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
