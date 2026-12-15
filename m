Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349361;
	b=Ew7eW7bwogpzdQfsf5lxg/xAAUL0NtRG4ObmNqoC0+2wO2Em0ZtAeNZRpF4FY6dM+Nv4
	 mcCcXKIke1uIRWDI79Y1tuTiWzcEvtyAepKDvpn6HQi2e9V5SyIwe01d30DZBqXDu1zGj
	 ZRxqVckkMNpkCCUC+4k8lxoKOKv8epqyck1lyRwSeBkf7UbpswK1a2TyBc752Pf1dwkgK
	 JNG9ozL0zKpFGLoNHOI8jjSwDfAUTHG00TGvRQPP7AeHgkJ+3MR75Obr4Lo2cKV/ZrFR+
	 AFH2kz3vTvzhUt+EKFCAAjknjeXLmWr3dorEbJISTWVRVog6NbLl+xHLlgGgg1R1Rqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
	b=bY8yD646YYqSjgx+xSJWRtp9X9VUbpk/9zCA6oICIA2HTT7jvlB+e3uUQ5e79HGxTnof
	 7MlqkVrNRvf2v1v+eltV69mJyXKMei83TN2tZutOpt/6+ni+pktcDv5aQKbawCpFJRst6
	 4xGOKrbMGKlmcm6gMAu9tDF3BDswkOqkr3sNCvDi/eeb0v4hsMBGUsgY0StGDNZOkqX8v
	 hJR4mcO0t29+5vk73PHeH2jLnj93GCSnvp24jKzs7pdK9SZlN6KOMK3ZvVD9VOTyAKjhA
	 znDO0vQ44e8WGU094uVwGo7M9DjHunCYeywD/rkmBnW0O1qHeFsnedinDKWaB4UxFbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J31iz1hI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cpohncGD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA90B606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA90B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J31iz1hI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cpohncGD
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1a8q1263518
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:42:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=; b=J31iz1hItGzccXpO
	oF27UsPerLzqS6I6S2KgqifM3Yd96IRdeG1VoN35XKt32fEjidzUAfjR4tJRpEsf
	r9/FyYA+CZ5tkC1uoLIEIZQCsuK1fl0MpL51xz0PSDhvSkZOtrLecvtEJpWhGZT/
	J3pfJPRStNgO5mLIUQ6ak6TV/BMoxKGIJTgPWithUzfx+VuROrg006ckaYQhydSJ
	WZ2dITu23kZF4IdDT6IAdXAadMn7Ckr2bKCqnpiFZzX/uiqBiLqD0uMGP3C4NNLC
	l5bI0ilTPoyq3K7bL9jXvc/OsWghCumC9ZRERlt1kL/H7yxfQn9R6aiOGqCNOMsi
	EY999w==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf3kb3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:42:39 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc781089b9so13099137.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797349359; x=1797954159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
        b=cpohncGDnw+FNkC8Hlx1ungwL+CdvfQ85p8OJavt5dUDTYZ/TZnBGVkQBOQeyS89UD
         ilpOo3rfP5C1GtjXdMZdu6NYbQaDYQyUYizF6sHXhXT4wSTnDCaiYXRw8U9UF+pMQszM
         Cp/iLGRjeISAQVQITj/IF2POoiHuWUOp9ksnwCFdlSb4L/kakr/6DM/hd3vL/TDDAfLx
         thReHf1T+eoC/ZDdIAfdM8ule1k7jl8OzOyxZ+K88ll1uWllDc5i6dK1pBP5K+4MHiYL
         8Uick3Mzo4sENprSoynKTTOr+4JvIG3SQPlnNjOqB7COrKLbw7HLD9K2FOQO0Y55U5bz
         cEtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349359; x=1797954159;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
        b=mn/WswM5BvqfaKYN/Vy6LghNozu7CsbhHzsogP57UxNsuEFaDb4mu++fybO1fXdg8y
         Eq7l9LeM5ktcRovbypfdaqshJ1SNglO2901cRcLiYMUlX5t8OY/LC7IDbdorfg2d6PhD
         KWfspaadEShQq1jdVKrDs2qnNUKKvRKvw/Q+YiZ7rsWBWouCeMIkhqPZ7VhNzMn2t1EV
         lMLV2UWrkNoAjT6avR05zljtB/rCjKNt+OB8b16J4gMH3Ii18lHCcii9y7BDc9EwgliP
         HFFvDNzeTHiCrg75QXQuGzmcWB18squXw8YKlG7e8gnIJwx5aX7wDeILtMuEpg0ir835
         3pmA==
X-Gm-Message-State: AB4q+uFplUcOkbVh/PUW+lp34CD4fQLlV2k6ELE98X09qA1CGa5fKfGS
	x03LnQH6f/tM+olHDUtwTTeePyCPnV899WTJeTaaauYi00L+KBFdC8PTuQVNzWV2kv543wlJ0SL
	038gMn+KXwjfw+aAxggQsCX7pJEGgV7obNCVE1957/ErS+FkXFFJsdUyLcixWyNqywyTU
X-Gm-Gg: AZFdTZehk+RbeFg7SAN5nw4WfiefvYN/pV35MkFGOJ6SYgFuYMHsX3ihc0BGrbHuWmw
	X5iEv/+oNbs5fITs5qZ9jMDZ+D+WG8kAfMvCPNomNwp7bjV2vo2I14qbxRMOfsNbWtaURfVbM4i
	3B9SlYCZm8kjl42ihA6ABZjdQCJPyIkIqQM2idWWdAFKBNx8Hc+pPzxsDH/lxkhaQDg62vi9Q13
	lKF2XFZyJTMOfvjmmeu4Hq1N8l1+m7Rq+IUsmh6BwGXlfFdGZ0lG4q1oMT1yJPXLpWgVukm+w3P
	vpSQ7HmzuX1z2OiGkTZlzWMn943unK9aG0FyQvMIhKEBgHEtl6Zy7Yey5GGThLkfhgCrOieC89H
	xbL6t50ek9Ko+0JEaEwlBDibrglpxTn3THT3rI1btl8nGe9tVQFYxI5M74Waq1+R8FpymqYM=
X-Received: by 2002:a05:6102:818d:10b0:7db:bbe5:8ec0 with SMTP id ada2fe7eead31-7dbbf31d6famr1102411137.3.1797349358859;
        Tue, 15 Dec 2026 07:42:38 -0800 (PST)
X-Received: by 2002:a05:6102:818d:10b0:7db:bbe5:8ec0 with SMTP id ada2fe7eead31-7dbbf31d6famr1102364137.3.1797349358136;
        Tue, 15 Dec 2026 07:42:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650e85sm794696a12.6.2026.12.15.07.42.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:42:37 -0800 (PST)
Message-ID: <33c75507-a34c-445e-ac41-5159305151cb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:42:31 +0100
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
Subject: Re: [PATCH v2 16/17] arm64: dts: qcom: maili: Add GPU cooling
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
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
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b215fef cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=3W1yRxDTcY_M_aWfLUwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: x2qwJnFwOF68hTMU7pEtgdUFToD-kI4n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX5F/UdeCOPXFS
 vEo54JSQJcCdKs31H8CsxT85gVX36AuSuTH1arjylEYKq+7md3XzGn3L2ejrlQ3agq4q5d7QWFG
 Lj1pyUuTKsBZPw1aRZw83PgS+sFVaArTXIwwF2rHccTMWKNuhHQ7txri0NzlkLMNGswRc7Awj+z
 GkR77QKxnFbbyZSyb8AQ9ahz8oc6F8HSgIfXJerG5KHPEVdlr+KOQt2wP+hNvp8Iz9uhX+VbtNF
 9Gx/jikCgzxNPe6R++Lg2M9EJjvmXqgTOYe+cwf4fAzh8/j1mQ6xVRupFjjEDZ0wMpJGiig7T2c
 ViCU6Zd5zNWfp5XHCPZoUI55MGpDmGNsLcRtlvBWYI1QzUHnqEJvMqcLSlh4POiCivDJI2A4j+R
 oxs/l7pwno1/Pt8tz7x99ARKP3jjJuOMWgj4J8IkNR3B1oKXCwudISF+m+jifcPmehU2kCqPYW+
 0VBgN48WaqX9KT90bOg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX85vqGHCVXZYv
 qbggja7aDMiCEQWcmu7h8hLHwba1rDudJ1hewbFjb2XpybIp11k7xpNh3OeatvaDZ0CEVtqAP3h
 Gmpkei1AC/vq8cl3rBQzyT4hsCT1CpU=
X-Proofpoint-ORIG-GUID: x2qwJnFwOF68hTMU7pEtgdUFToD-kI4n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150062

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Haritha S K <haritha.k@oss.qualcomm.com>
> 
> Unlike the CPU, the GPU does not throttle its speed
> automatically when it reaches high temperatures.
> 
> Set up GPU cooling by throttling the GPU speed
> when reaching 105°C.
> 
> Introduce a passive polling delay to ensure more than one "passive"
> thermal point is considered when throttling the GPU thermal zones.
> 
> Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
