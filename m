Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231046;
	b=QeXWxpgcobnc2f+rw9KF0fK/iwYRNJ1+R511J1TW5QZ7DqHUnMpA552u1hFyD7VqPw3M
	 Y8wp9LakxsAjD3II0zHlXffI2zbGfvWX8Ky05xPHM86b5EkKpOlxNCWAZL1UehbKLm+wB
	 qcFteNGyfQzTF2YW9cslHzdCF20wx7AgvMHC2ij+jPvCbS7e8Y+541mdNV6jGezEgOaZA
	 g2AHqwmIAX8I1xMmb8eOe8z6cxLtMvsKhhGPrz8OBwCd97jtSDJDqpxOx0qlNylcSm/JT
	 tGG10BT1g+xItKHLQudFsbBa9iRm6R1fY0BsbBcFeupaFJ1WzNjDlwsHwSK3pJ5OTjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231046;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ISb0KYnXqDPiNtxxWic38TnllHHuCL5e6VQCSeMU460=;
	b=LqphI/jJIWqaj8jaU9HVPB00yXxCfhMT3NTqDTE2dZLKmqYuU/86k0i9humSOkD3l30i
	 5GkqO6R8j2MzkiShJTA3bbd6fOtIl5FC1NrlvXAm17YhMezpLaROF02YiGNW6pK3rCxi2
	 +My1qSMKNHHLZNjoKFgY1ZJZcJRquGBqlct3TFfQvS1CdAJe22YZrSA9mnqwq/2JqnonU
	 LjkkMOiHVtQO7yTk7Op456JKNPqunbsgSC4ncAVQmFvMxcJ8DcHlbiUxCbenb0rL0j70U
	 L5wjLVXJFCTPzl9wcRecwV0yaugO2KTlJbQGkG1UGGGO8bmd6qVnAM7rplQO3eQGPfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NJ/D/075";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iN+ATPO6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA76606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 17:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NJ/D/075;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iN+ATPO6
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2GwLlX2051412
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 17:04:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ISb0KYnXqDPiNtxxWic38TnllHHuCL5e6VQCSeMU460=; b=NJ/D/075ZMCp2SEh
	Ii5eijDIRttf/gQIWJn0agxDHOYGpZ3XyziBVv4YiJdJ8zK31Y9zalIDXumgDBzc
	vMGH4X1qnIulrhEKJ5skBBLu5dPukufeGRzCoRXi2VXgYF1PaLCBuijkQJT8oqAY
	TxaelzxhxjHn8YHrxwMCjGTQyjYOK0Y73hOmGZcJlfiRouzeUJWvxTP6udpF7Km2
	ZOY1D6RVQecMHR9PmrXxkXJwN+4Y8UWfLrMxhjy1XEwzgBIkveOwIW3M9tG7b6U5
	KjFeZ9hoD5o+gp4NqC/Do+KPdTerBpbwQAXDlRtf9/IDYTzYD98x06tR74MEaO3p
	2oNbUA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr70f4t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 17:04:04 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5edc82ecc78so664207e0c.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 09:04:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796231044; x=1796835844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISb0KYnXqDPiNtxxWic38TnllHHuCL5e6VQCSeMU460=;
        b=iN+ATPO6g8Iy4/MG6U2Bs2USxlOO2jQi0DkygVUjl7cYi7OZBbfL4deQeX3hVVjgIk
         8iKJVPr9SW+xJEgOcdYp4lBqWf7wmQug1ucQsxK05b3tV19icv6Uyz9djHuLEbJo7ldg
         srkabvsa8TJaduKZsaGDoxrjq7m00QixEJlN9kf6Ls+sdjBGKO71/t5Bkls+i5bQj+C9
         895d1rjZHmNb6ZB/e6cace5B0/6sPQaygHxtJr9CnggjBzY+7gEQ7DpKioCu0oGJOidY
         BMR2bENyXzthefKRDUcdQK/Vz8IYS+ttXs1XTWi/n8nzrlu8PMbX3ZD+3LpAfaFNYW8Z
         fY8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796231044; x=1796835844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ISb0KYnXqDPiNtxxWic38TnllHHuCL5e6VQCSeMU460=;
        b=fg0rycsHnJiLe4d9zxfliljrKncsUH5l6TSOH50zD2HdAJTD8q0T+T1gyuiCuAuqsH
         bSkoLMRO4uSibzrKqFlZP8mY/AqCOJFjpCiRH7GHZpMSWOhrBj6SA/Zn8R/04Gj5C4FG
         N3yw9557mk6+oB3ahYXExpXVIJnPayAyHJuvo0/U/s/J9N90RdjaH86+dobGmIr2cXwx
         HjKfzo0uBCX2X9WA2Vx1vqvkTYiG9v67FvdGTu0uvPe4byhmtasEcuThcZWbP2zMA0w5
         W9uN/29ucr2//n7l1qfBZ8VegtRfcRGXK/hYbTsWXzNNEI+A/UOf/8eLEWaP/EjaHLwS
         3nrQ==
X-Forwarded-Encrypted: i=1; AL+hErG/vlBqOb9FeJCYAUbJllz/ECZr/E6SzYHWpMi3054TNoLJl7FWpYluWFUqFEUhqcgseQyuQOALjHDtO2Ny@vger.kernel.org
X-Gm-Message-State: APuU4Z/lWNYC7XR9touOKcCn2DzFykEVXCi902oEPOY2pqa8DUKXbOvY
	BnsjFdL3lVuXS3ywgWmOJKSn2w3jqnr48LAnpYCUBGd/NrWrrEzZ9S4tbiXAsBdmBKpc5KOGlsE
	m9Wtlr7mhMwTh7NEOcHDKQZsDcGEOT05nutEc2jeITRkU+TNaJAmyO097KWIIw1Zq4q8spn2hXd
	pC
X-Gm-Gg: AZFdTZc0KnQprPW1aDccJQQhqoeAFHIidQcF1dKLtwjIKdqYc4sa7exSYNIzrnzC+mL
	fRBUfY6qXXefroGm85MFJ48f/YLDsVxUCaPfK4Z3rMAXUklOKIaXpyAaHBnXoQIFfXCKUb0yrwy
	ZHzMwR2yAX4+tMY0osqIBCR1nsEd5D+6u2Aozf/Oh2ugadS/e9dBUldHMy+F8Y/pq2e7N2BOs/Y
	8vtef2I7UkI6THxoYTgQmHrBj/XGK/RHOkdbPYW7PGMdQJKBjENjw0UDBo7Ow5HUtPwN1Lrw2li
	ANYr1S0pAKcZdkINOq/PafOsHYUsLby0w2VZEjbinTGoDmNxh0X7yB0ZfpUxx+5XA1lkEh3qPgo
	ehsBMcRTFUwlPtcfpuCsOWT+H059qu0Y2vrZtjROMhHR2G2rj2XYTYawdGJOXdei6tp9LFA==
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr30740169e0c.1.1796231043991;
        Wed, 02 Dec 2026 09:04:03 -0800 (PST)
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr30740107e0c.1.1796231043445;
        Wed, 02 Dec 2026 09:04:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc316bsm1360372966b.56.2026.12.02.09.04.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 09:04:02 -0800 (PST)
Message-ID: <d997ad8a-8376-4e5d-a5f8-63891d74aa85@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 18:04:00 +0100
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
Subject: Re: [PATCH RFC v3 1/3] arm64: dts: qcom: nord: Add display subsystem
 nodes
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261029034728.633495-1-shengchao.guo@oss.qualcomm.com>
 <20261029034728.633495-2-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029034728.633495-2-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NyBTYWx0ZWRfXy4xK2+7dFODM
 EYmfh4ZqbnrNLXFomWxREUCWedXBB/n1MEVgljiVvRF3I1NLbWc7VB1PMH1pbxLl4Z2BJvYw9cy
 4Ufq2qhq0F0UKoTMRGYnl/THsc23QJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NyBTYWx0ZWRfX6UaOBqJ/+QJ9
 D1A5sSxiJ1yCfK9SXzWTaqVK8XWFVicU3fy1RZAZNGHwIqOkt0vP+ToJ3gzGK0nHVtJetZ4Gu2v
 nXqQg1Kug2qPCaie20eBgkMgGBnOajGh2qvfiqHQxerRVT/ofPMld9DQgK/nisEOMEiO6QLu6fY
 R03+Br5FQdp9w6JdXzY1AxfV4rNRGT/M3tbkb5Ctet6pUW0v2+7Dh+Ze+sVoZN56ax1idifKsdM
 7pykikhHR2lSXLr5x2G3iM3ioeIq6RbZnZ5knSt3M5HKO0uWgr54tJDtR2x6jvY+H0bgcwbriF1
 J8wDv6IGz6YVm2gndoUWj2GYs5KDc23ot5wAkYg3XbgbW/ec4PAdCmVqj7mRbS3CtrQPthgp5cI
 XZSfb9w8J1aiO7vs/9Wttqq8661cgnGptrEKyJEiP6Zji3r6uUtPn2EJQFvqCFjfqrxTezNMNfv
 6R9oNc7LwYwRrC4tWQQ==
X-Proofpoint-ORIG-GUID: PhT8olq5CEdNtFA3pO7lEHnVcZ4Bphk5
X-Proofpoint-GUID: PhT8olq5CEdNtFA3pO7lEHnVcZ4Bphk5
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b104f84 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=wBgLaYitJ5aJLftVSKgA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020067

On 10/29/26 4:47 AM, Shawn Guo wrote:
> From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
> 
> Add the MDSS, DPU, DP controller and eDP PHY nodes for the Qualcomm Nord
> SoC. Nord has two independent display subsystems, MDSS0 at 0xae00000 and
> MDSS1 at 0x8c00000, each with two DP controllers and two eDP PHYs. Nord
> is DP-only, so no DSI nodes are added. Wire the DP PHY outputs into the
> dispcc0 and dispcc1 clock inputs, which were previously stubbed with
> zeroes, and add the eDP0-3 hot-plug-detect pinctrl states.
> 
> Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> Tested-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

