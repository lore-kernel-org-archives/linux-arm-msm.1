Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253098;
	b=k3UXIhEJVQj3czKKtVcsLoNteD0v2at0dkJ5IK2NU54gbJ4z5Z+3X8kt/rP6fH/yE+c0
	 HLlQwmhKyPkinSdc92mlxmBAp53s+Xg5Uaafr7kRKiNhGQ3Ok2MePznkfrbFlwjYmdYUR
	 2yDrjOTA3pRo2yAPOh5kJTT+3rpOOKnglOPq1/fXmCpeo91k41os4DiMqzpckHq3oKiiX
	 WB42yJS6F+RCsZW4v3nSh2oT17iAKr4WkRzTsGeVupr1QXiw5HR+aLPLT1WbR+B+32Pqd
	 tWJpeFM042bm5Up4WKIMCxNfSpzIAOmMz/3WuQvBgyly3+ssp7rnfg9fLgD3R7AmVVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253098;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IVO5nypTdPNGNv/ZdII7r4Vgbi37SO8G4t8qQh4mW5U=;
	b=UUGlD8iwojvf3LjjQOGztFWt6Eyg16l1kTwUnltivw4/Qdjb3QGI4AI0qwXWwrYbSN2Q
	 bS5QkQoMd6pRDFSNHkg0tcFk0lIvUVnD3EJZ0jThsvQ4FG99a3VrJo95Ok+ysNhv8O0Xx
	 f/1ow2m1mottHDV/10NnRuDAgVdHGAypODABJ1nzkTGkmPKUfBinURIzJIc3eeMCpbLhr
	 y2MMOdO6ZJ1qVS77k25F7Y02dvcGQ2SXeBkZyTUaewpx7l1YnrY9WBfeCtJVH5+JbPMCw
	 ufTXdB+8UgYyPAXH91PzMS+w/py1F277e3DDaowp2AmSRHxVff/8SPxN+iarQY8Z9vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PJxRJvC1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPXTb4z4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2291F606A331
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2291F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PJxRJvC1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPXTb4z4
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKoC3927294
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:58:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IVO5nypTdPNGNv/ZdII7r4Vg
	bi37SO8G4t8qQh4mW5U=; b=PJxRJvC1u1Y9n6tMPZbCKcKB1uWTBrCr3MsFAE79
	r6Ir7YdQobTaWDawE5BPoLPWJRJX0thXjwH7+/3d8M9rJbvSL/QXPilNG4lxZvcJ
	nvijWNVWKAoMOf1hBG2nTdySGl9x88ctiNm/z0AZkP/KCXo3fpcNuLI/UgPkRKFr
	goN7Yrtn9If+HSORC3o0exm3ZBcXxLsIQyOvtknw4TEb6SB0QG8H4vlAXpErGJlS
	dD7/vgE37axc/r5JQ26I2b0XCOX7RMo3SdNCcOEjJYyywv5ks2j8iFPOgcfAQo9c
	dyyCsyP3Aen4yOgULmjEBmJaQn2FU97crrOYhGG52w47jA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcgj46-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:58:17 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc36b97a77so504042137.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253096; x=1797857896; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IVO5nypTdPNGNv/ZdII7r4Vgbi37SO8G4t8qQh4mW5U=;
        b=fPXTb4z4bxmngtlV2rETwQqE4AioQPu6gbpua6gHomQ7QSeZmVEN1cMgNqc9RogZBU
         0zzuoK9/ziilg5OpXScdlgGESGkvelUvTl8b4qSBmgAC4gZtefA2m+Webji+fDi1jFOA
         8yvWvJfnNuOwUlVZ1LXwh0yPHWNSUKYRL05L2WqKsbkPxkjsVlrE3DrVS92RynfdjKAC
         5s8kVUMndmAkXNFnMwbqOznOL6XW206SDggktg/ZlCZVdxUTK0QaC5hrs+nhb3Lsvp5u
         870rPnwWjfqoeZIuh1njzcQeom438TJRkNnsUis0sLhVCkeqvC9FmXZ+ulO4ck3uzrWn
         3c2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253096; x=1797857896;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IVO5nypTdPNGNv/ZdII7r4Vgbi37SO8G4t8qQh4mW5U=;
        b=jnodqWpItadg6+6VFNEEo9Ny/OESDN9MV4FEkFOrXu11uvuxQD953w1epaTR1t5Evc
         DDAWmmaiC4PlskhlxnuNC5NxLhmm4N7N3avx3mF9HBh40nVBiZpqWOiKuWC8ysPFsoyu
         Lcm/0nG5RKVpt1VFONEL5ET6mu91cu8bTkLvM9edUTwLShTYoyroTw8vMWefVJUxneX6
         lV5Bc3Ix79T1FiCJa/LQ3f22ZzODA79I930dCyrPWO5tH7pvvVDb2+fnvpw9lDF6X1vU
         wQtKUuJKGZhpo86IdmUAZ2U+D7M086Bcc92pVXfhfSoabTHv5q1PlC8Lnvi6+EB1GEuA
         vRSA==
X-Forwarded-Encrypted: i=1; AL+hErEVTkASidagOKdYB19tocpKlAQaB+qPvB1YR97Oct3dsSX3DBL+oP1MLoMgBr7gI2+QnreamrHU2HJeqpdv@vger.kernel.org
X-Gm-Message-State: AB4q+uHzMOM0MgTJa4at+Ta8BSMg7pwr09t4lITMXgnyC3RfbmO9Y2vd
	3agA+JyB5DIjY+nbjuRPMeg0VMA9Wzava0siYd9K0tGgxuQTt36ntkiK/vOur8k0svJyi7RL97M
	AXR/k0g1EUSDI1FCGFNhB266CGTC6OESiIm9CzmOpA3FRsiMqScj574HgOmPTybkgDsTc
X-Gm-Gg: AZFdTZcIfcryWykKqIbPIGtx8igB3Qf8UyRILW9wKelzNJPoyLb4ONWzGdUUUCCpDit
	A+NuumRKGKFGwDbPMMPW79r2wLf4MJkmMpKZn3Ru5c/GH0QPoNmM6OoSq8gAmdS1IpRBZV+a2Dx
	0uvZ00TjgRfsXjZTuiJ2zgUswN4g38ylx2X115Xv/ZnItDCayVxfv/Zp+v1xd9DuC/zguGz/A/4
	NYV1kkTIZmWpJQjf0hJu6VulhUOTI6Si6er360gl/1MV83vTBu0mTJ9bt+SY3SGUBrQrWgV0Kwr
	vKCnfppMwRZm3H41wBSuHd31Z3vipT6npG4v4FKWRbnJ+X5L04ZEPqfo1YxG5FulKJZ820h+fSt
	iKDOuZL0917UulFaKpY5+Qm3csPl99w32ETIuFP3Cea60EsV9QoBHtdDLGGgnQb9A6RbFRj0c
X-Received: by 2002:a05:6102:148f:b0:7db:85fe:4435 with SMTP id ada2fe7eead31-7db8e17f96dmr2873911137.33.1797253096190;
        Mon, 14 Dec 2026 04:58:16 -0800 (PST)
X-Received: by 2002:a05:6102:148f:b0:7db:85fe:4435 with SMTP id ada2fe7eead31-7db8e17f96dmr2873895137.33.1797253095525;
        Mon, 14 Dec 2026 04:58:15 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d73add5sm10439682f8f.57.2026.12.14.04.58.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:58:14 -0800 (PST)
Date: Mon, 14 Dec 2026 14:58:12 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wangao Wang <wangao.wang@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/5] arm64: dts: qcom: maili: add iris video codec node
Message-ID: <6skysjznevmbextzvjcastjy5sl666lgtmujsr7uoi7mv7jxwl@qoog2rvdwtt5>
References: <20261119-add_iris_for_maili-v3-0-d47d047a3f7c@oss.qualcomm.com>
 <20261119-add_iris_for_maili-v3-4-d47d047a3f7c@oss.qualcomm.com>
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
In-Reply-To: <20261119-add_iris_for_maili-v3-4-d47d047a3f7c@oss.qualcomm.com>
X-Proofpoint-GUID: 6OMoEU5mJCH4tVdkv0MwzS9fV4gf64pg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX1JfU6Q5jlOvU
 J9gpI3RqBl6X3h6NDu9k5NtdFGqDiSgZn9T/bZC8RMTIkDW8OslJAlMmKAsP/umy0F0bgRLsMZf
 pY+dshuO9L2To3fX3J44YSXEiglU0Noq8zaTuTrhp3toOUDxitsx9+9o2y3I0E9z9KDfBahDEYB
 PYy71jnOJFcfn2FT/WUhq5OGGBA3ORBOlZGxzsyz7UlpapnmJKDcOK6O9ASGhbDH37lX1d45C0k
 APB9MlG07yC8bA+L26YpuGs0x0m2J1FqNk7DTIqAdqxMGzhgOiUHO7cQo7u5ThDExEWY9r5Se8Y
 xJ5BJr9PQ2M74RbncNhatsTWjoa87ZdKGU+CV6htCzIxs0e04xuob9yQDLcVKtmtTh8jP64OQlY
 Kv7ahGx8jbqltGtsU5z8w43GIh2GTTOFzq46LhaNgEm3+iLXEPAPun32xYfPpUfbUUBHj2mn+l6
 88BiquLSo8c9TtsJGMw==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fe7e9 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=PZS3lQ95PdVc4097KfsA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: 6OMoEU5mJCH4tVdkv0MwzS9fV4gf64pg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX6t2QKu6ROR+A
 3wOpDp5oObWN0oyYiKgdhkvMsRXYnLlsmBEvCcVqbLCAlnKKN153tZLiB1HJdmuErvwaRHAleNa
 it8CTFBdHTi9d79Luq3QH1aysLd16yo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140051

On 26-11-19 13:13:27, Wangao Wang wrote:
> Add the iris video codec device node for the maili SoC, describing the
> register space, interrupt, five power domains, eight clocks, two
> interconnect paths for CPU config and video memory bandwidth, IOMMU
> Mappings, and the operating point table covering 240 MHz to 1000 MHz.
> 
> Signed-off-by: Wangao Wang <wangao.wang@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
