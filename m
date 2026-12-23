Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998175;
	b=WyDr4VNTS6B8eGcHMDRb5QbGrVK2HVM6BUmFePGNSfuJjFmMngeES9j7SxsmyVUIBP8L
	 jVVGsoofZCZ4vnRB2zmK2rfRvnqGTCbsCS7d9jiZ0qkAd7aYcbPXsPUm/T3JH/g5E5W4O
	 YfGckhynKDvTh2YKZz5oOZsuZ+vaoLI2MNcM/zhOeXPaTDWTABF2/OaOZsxYXgcO3iDs9
	 cUFc1naH40Nsv9GT7X9L810t0dUP/YZ+tSTHYTPuTy6Bl3xKgRI8q1eD1wOT/M7ZxENda
	 T5Koz3eVroSxl4DQIWz6uFauwBk9Oe4sPOOlYGqMH4d1g+wCKRbiJR9tuxvXcAl9WLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998175;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S6kVwgH9F2qntm9Yy7v/J0ddHqPn+9nMs5rpB3eAnUg=;
	b=2eNeGGsnXdIfdrUO6I44YIgVEdwvwT+UK6Xkbz0CTf7P5lFv+AWk5HAVIbIY8gcqlREh
	 gsj5T4mKDZ7GbexV0+X0viwU5oKRzX1XXjGodyNHMMMFWdGMXrPWOu5EXH5uTA29iBpu6
	 xM5imsrfUdMdfxuTheLISMwQ7J+QOQePyMr7qjRyXcioBU/gV46vp9S0qWcGkRFrObjfb
	 0YbXOkpI73cYbs4GR+A7wqpGkgeMq/P3+blfFH2OtUiQDl6G9HUwepPa8C5Zn99sUS+cH
	 ymZujrIhYoWlRfULuvFxPfxDGfTigU7A07aIswe0UP2TEZaMMzWKyyOtoXlXCA/NdcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="IOip/aYk";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FcWhgyks;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1576606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1576606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IOip/aYk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FcWhgyks
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0kR1C4056897
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:56:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S6kVwgH9F2qntm9Yy7v/J0ddHqPn+9nMs5rpB3eAnUg=; b=IOip/aYk1fCbKQa9
	j2P7FdKpUOasbu6BKHo1B3r1tJ7X9K76asA5efF1LXJzbOXS2Fa3uQ77qFW3BSTS
	p2ZcZyCaNFnMIaYRuA4ELYqFA5asDkR+7xdjX949hzhuL58nse0DF9cYRqNJaI/I
	I2CwBKyVoQJ8NwdTjHrrFKxT9gLFSMxccf2UsQNLtlCNd3k+AQ818sBOVxDtxSLo
	QSDllpkQVz2LwZrrrX0ho//N6DdEOl/cwrddF32mu/8J2mgqGR9xP8LM/UYM3Tfe
	RyuJg1Tdi4cnxO1rISj4oMPje0eeP5Nma/5WajmeWAXLuCZno+nI7Ix6fi5SjEJg
	wwW91Q==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr30b3y0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:56:13 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so1137365a12.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 19:56:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797998173; x=1798602973; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S6kVwgH9F2qntm9Yy7v/J0ddHqPn+9nMs5rpB3eAnUg=;
        b=FcWhgyksl+PrMJYOfvm/guHYbjXTWETJY/9R5bnrt/9GLy9VqFeSbM48M1oc5eqpIx
         RUrCN9hLEu1ON5QId1mKa7iTt9PI8ZFKYXMf+0n/srzGC6pd3oQo95oNT68uKbQzPYtZ
         KNqQIZhf2wvH2YIDmHBd5SmWfKitBKZzLa65LnUtgkYPnJPRCP17f/GlppK0qkaJVHy6
         xdGsMzRITJXhVB3cCVgGfQxw2WVUMnpyJW4q0K2omN/hZb7z1JZFUNCo4CXhhKG0wVDy
         OdDS1C/iKU6gmxpx5lfn34oc+nMpTu1E8un4uLQUcWbzs4Ab1tXkPq+bAb5R9DHFM4EA
         UkHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998173; x=1798602973;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S6kVwgH9F2qntm9Yy7v/J0ddHqPn+9nMs5rpB3eAnUg=;
        b=AeKajniXwOjfODDh+aslB435Qd6D3eoZd+cJ9TMC4LLIZZULxfWMa4xV+Jtb8PUYiO
         Xp51UrIaAv9/uAYVv6jlQCNOW9eiJbS+f9sIt3vw4WzdW6AvMcMwzDyzrTcUdH5V34CR
         hXBD3BBfFl/dLJA3LojpyY3Uue4amwYPrTcNbiBPFZu2kUj4GppNGKa/8f0DWoEkbkZm
         k9T1c3Fr8YzHnqtA+FdPmOJ4tYkmrQT76c9xPXL4LyamoeLo/kpr+0tlOM1rMNOp2ybc
         Vxza4YpmfpJS4nFuvAcRrab5MoF4GOdZsCinp+g9Ug3kisqNoaZacvFS1fFdGfnLa/+D
         vFIg==
X-Gm-Message-State: AB4q+uHOgQExS82HFQV5O0+zWyVSAh9+ULcKbPVQ/8P6tFEqq34+W5UT
	ul3CsgGf6UIXVGANSMCs/fv7aBvgBnM/h3tPRzwf9ASYDNklSy+TaJot+6cQyKii702UYXGHw+v
	ltVKCbJxhR9g51Rf0BYqLWQcQ1K5al11k5lgx6m5B1O4B4hxsOJsnnFATFvzTptV3qRdg
X-Gm-Gg: AZFdTZdwgrkeh+pA4mLQhfe8TgB2hIX0T2aOQkkxP1n2BNDZdQ9O9tMTbVVqPSPqOcY
	0tcY8o9hV8CeL4ocw4a9CRZgY+WwHZFBfxQfg4CUZSoPVZgeZ929Qz1D5jP9szDnBogue0rphrY
	Gdkk+l2+VORk7uEa2HJHTlA4hDPDIkMj+yUnoth9hjUyDA1VnDVYpLazFHYjR/6E1u357+qY7N7
	RL60clH0nJGNi9bPdXVmkrMjV+7ovpFXSCOIGxnLXuYvqiUXf4jz1ZbROS8aRtFH1565oiTCsoP
	errxF53kyVleOS8fQeYEj1AfTDbxjqcFLZDvLkpsXkmS61h7ZAdrApOkI8rlOmjhulzXxVLKG4s
	TwC6+oNyWkS1PyWuAIWFaV/BQEs4OU2uqgPHDBXBGgvE0r2EOXCNcEjMw21IOpRmkcxWzS6ldpJ
	jdF1ZkpZoR2hRBow==
X-Received: by 2002:a05:6a20:2588:b0:424:d0bf:e039 with SMTP id adf61e73a8af0-430dabf252amr4506792637.1.1797998173204;
        Tue, 22 Dec 2026 19:56:13 -0800 (PST)
X-Received: by 2002:a05:6a20:2588:b0:424:d0bf:e039 with SMTP id adf61e73a8af0-430dabf252amr4506771637.1.1797998172603;
        Tue, 22 Dec 2026 19:56:12 -0800 (PST)
Received: from [10.217.198.242] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d363218sm10413366a12.29.2026.12.22.19.56.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 19:56:12 -0800 (PST)
Message-ID: <ba9f4238-efd0-4b03-89d6-5f45e49ba8af@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 09:26:08 +0530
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
Subject: Re: [PATCH] soc: qcom: qcom_stats: Add support for ADSP subsystem
 stats
To: Navya Malempati <navya.malempati@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
References: <20261218-adsp_stats-v1-1-3f90e6a748c2@oss.qualcomm.com>
Content-Language: en-US
From: Maulik Shah <maulik.shah@oss.qualcomm.com>
In-Reply-To: <20261218-adsp_stats-v1-1-3f90e6a748c2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: GHr31_mfdtp7aE8cQY7lUlSUpMvqe15x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxMyBTYWx0ZWRfX+Ho5VDGxKGXo
 kSrvDpm5dv01zvWrIofDqcoX85Rc+82e3+wjWgRTiHsfVc0I2O0ANj+sHLlA8kkhVqEOxUZ9pzT
 LB+bkDPq0ZlH4ouGsbjVOllwkg895+s=
X-Proofpoint-GUID: GHr31_mfdtp7aE8cQY7lUlSUpMvqe15x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxMyBTYWx0ZWRfX7RXDhZL8S5Fs
 cT3sRFHtIL+ryN1MwMk5wvnhNxO2n27dx+xFdTgPpaYqGbiOGgC+XwyulHQq1KMHiomP8gXgGtY
 gARTpjR2+NMqQ/bq4Th6MwUk6W0nSjczyH45PKVsiY5/yd91yxvy1chOjwefVIJAdikQllLVZSD
 a2CzcjouSWJ2SVH3V6tq5A1XjeGMeJSR9b43JN54yKiuuPdFZ5dvOcAx0rBeaaC20QgkyN3stqn
 TuWNgYZOR+5nCiL42qXMeBspMMKHMHjuDdtixMu/VHw+rVV36CvNeLmP7r2yCUEhAgOOaRih0Si
 KWIiHJCkCmUXxPPoIVGxS3Ynt7ZkT5IyqHniYkqkdrL5II04WagNLG17CgPnUimGotnMTMuPYSe
 O3gRVUX6swnrAqlCNjZjsKK9x0jwYHsFTv0loFnk2bvhRrWedN9EWUgIALrPxP98adEChE3JBh7
 G1xUCFHb6WUEaIXh9yg==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2b465d cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=HvL8Vqlzbe6voYlLDcoA:9 a=PRpDppDLrCsA:10
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_01,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230013



On 18-12-2026 23:52, Navya Malempati wrote:
> Add SMEM items for two ADSP subsystems stats which are present in Nord
> SoC. 

Two new ADSP subsystem (ADSP1 and ADSP2) getting added via [1].

Something like below in commit message is better to explain why this change is being added, 

Nord SoC have total three ADSP subsystems. Each with different processor ID/PID in SMEM.
Current qcom_stats supports reading only adsp (adsp0) low power stat.

Add support to read adsp1 and adsp2 stat from SMEM.

[1] https://lore.kernel.org/linux-arm-msm/20261221131007.639348-1-shengchao.guo@oss.qualcomm.com/ 

Thanks,
Maulik

> This enables display of LPM stats for these subsystems.
>
> Signed-off-by: Navya Malempati <navya.malempati@oss.qualcomm.com>


