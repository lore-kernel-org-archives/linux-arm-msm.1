Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032217;
	b=UNsPvwI6jVOwFLu8qMyuINoVy1jN+qlNyHA3rMSTTdFHIIvatL577V7zpROtpQjQfNXG
	 Ttqg1J5c45rLzJQ/EqRONG6doYRV5oBnWdwIfIT6RxQJ8gKHeXk3naUIRPp3Q3BmFhCM/
	 AAFKVVig/tCOU/iLtD25LpS3JiTwzXGRUEAShpVM8I35TiJsdMivwWNcyhK/cHBgnvP6g
	 Kc0Yoaq5jEzzItdp3jmEcYf3AviT29fNj841J9S/1OpNJ/U2n/x3vXQv5u1McuzkIm7t8
	 4F1Pz1AlL+11gp2Enq2IrvztwyMum/ZGwQsPQfHPS1rRQEsY09vdBaIwlZbwkcWm5Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=;
	b=NW1aF7CIgM35/RA+DE5h0EWRq4g0hS3OVoLJF/+Nvfaax1tqxQNknXgmJhG+oitdGDYz
	 Twsehv6+Yw5r1myB5Zg0FVuKUEmcP2mcTmJw81Mn1b5k0jZFdObfB1Gh59KjUL3AfOTn1
	 nvvn5RPPE2ZnK2EJYQn0IO8Avt3sgvyEYEVzJmU66e8n4PNs4i3YZxrDVCPsYtNxA6GAK
	 WfoRxzPR/XEQxpdTzkIUANrSqWAX0l2OM+szb88kr0Yq9vZx9cpjet5Kd2BHGid283ilM
	 Wwm4iQD0pa1ZIlzlP+B+9TvK5pOONywiR8SWA9yt7Mc2cYZ8ToM6IofLTfi3CPzZXtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q4R8wtGI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CL+AJn3+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C961606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C961606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q4R8wtGI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CL+AJn3+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V2NU3018017
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:50:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=; b=Q4R8wtGIt1qYrtZd
	IUw1BXcWLZXz9XixFaLeNoXZQCjq68171H8wZD0hTyoEYywAgKFWKVshd1s5J/+J
	3vZD4JJhAF4phIAuqJU4HnsocgNqeloA5uNWorbqzHld3BPCtf66dUkJFRof57Ap
	xG5BSQ4KTZjpT1LW7jxesCJ/KFb5miMC01LX06T4KMpNH41002ilbW0D0YdbuW4C
	llL+boznebQ0j8P1MC2s6xhzC1wgL31SlGFi4xNm2Z/+oviunGgUS3w7ZWgrC3Ti
	WHjkn4CZ6qAvme6HLdsN8uqiNRDFoMgE2W+sr3ZjMqe5CDzZKeJyg2+DkPDP5ROj
	DUiPOg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qph1ua-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:50:15 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92108bbec59so12090596d6.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032215; x=1796637015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=;
        b=CL+AJn3++6SwYpXhwuzOE/wpv0UtRFhr4GVQ08CvXDMDvIt0jSCXfDjhjF4aHYRyC5
         KCkjzhKpi7QFXMF4uiRdiEy2AID6IFRsLEEKUR1X6yAko/jvEasY/SyloMMJusbuc0eP
         agOA9yLZhk+ExOXxwUsyCQuv2oWiHTTB10e48LtaGJ5zRG2gcHOIbovybloHh+EgRKic
         jfVEpFHCGpI2S12l+3GuqmA1EFqttcbEr+N1c1k0NqA2TgPpNivBx3Y56J/ywvipEi/D
         9I3mjFXSH/PA/YwOWUaBbTCg18y8CxoP7El4RyxT+Y71Fx8bNY3G45402jQhJMjvWAk8
         voEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032215; x=1796637015;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=;
        b=sJGeTL1epXIoV+9q3u8jbaJt/P7jvMLQdVekVyRZ7bTkkLr9xvhLLiBBjMjtb8cgCC
         UyohjfL5vXRDzDOzCTN0xnUm2tjDZf+QwBr/zDxtQLj9FH0wqqOQ3F/tvbndarAIERDe
         LWvGlytc18bKwA1B3qhoUyS2vyYIlGhueUYeg9tkURuGSYfYYZwWnnFqh4PyyJ8VTKIh
         /25D3GxQ/EsXvcnPoJQ5YSkK/78d0WGnhKNmWi6/tUDETydykip8H5iZ4qrXdcc3uJ9d
         GXvRFKL+7BLkEQS54CADptJpP2XYQbWTscQDJHxREhd0+g1U+pyEUO5RG98fljln/fE2
         DoIw==
X-Forwarded-Encrypted: i=1; AL+hErFbg14Blq9DmHOAPsq+Uv2xxCQ6xLK4IfkoQF3hr19jz9WyqNTq+SrPkncam2sgnBG0RqWvYhOYaLBRJsdi@vger.kernel.org
X-Gm-Message-State: APuU4Z/dL9ZpoR1UzrRAkPdqtLa6vXQ7MTP9zv1cpW1ObWFqERk7dwSU
	OzzSHg5eaKYurvHF+7KJ2RAL4svJTk+J64PHXtJDzZiAWzzal7aJ0tQoD4FSXd+lukLB53tjUUg
	19Ho4gRkFhccyHzye4Y1A3YiBsLTHH4cL7xxM0q3+TIKI0PreVvNsVF/dar0HriVzKAdw
X-Gm-Gg: AZFdTZe+BYvB82zrvHkSASYFQ70wPiOVGEIBqSipnrtX8tkPtyAWcsvZjyAVFNpfBbA
	IyvNExomG0eHCK4ADU5WgGN2lDv7kJNR/hWALgIAyJsCoaxvRBORFMcOHHZn8BaRc/03mw0qB60
	fYcvqDP+O9lhKliEDLIlTy/Z32BELrFkKl6HIXJ/ymKpcswtet4FJHfKtO2QrG+ZMV8HPkCjBKK
	IXlC4u/RYq8Iktn6QaXjAj+xoqPVSzGsvqWLuxFqYlfzYe16iwzcnguRPIQ+tpOOmDgXH5jtzn+
	X4wSKFnckZGySA4Zq55RWJAPHGTV5D3o45jIpSwmZhWgZugYJENvzCR/ZmVwFg/bCnpI0nL44XH
	NE0Juf6pjyhkNHyIUVL4yPNZ0pb8z+jnKVTDfO3IcnxDlSKiTUimRUdEoqunv5XuFD+rfzqk=
X-Received: by 2002:a05:6214:226b:b0:921:320c:bdf0 with SMTP id 6a1803df08f44-92134b88e8emr784986626d6.5.1796032214974;
        Mon, 30 Nov 2026 01:50:14 -0800 (PST)
X-Received: by 2002:a05:6214:226b:b0:921:320c:bdf0 with SMTP id 6a1803df08f44-92134b88e8emr784986346d6.5.1796032214589;
        Mon, 30 Nov 2026 01:50:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba371072f6sm14317513a12.28.2026.11.30.01.50.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:50:13 -0800 (PST)
Message-ID: <7cc58e6b-4628-48c4-a72d-845bbb272f18@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:50:11 +0100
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
Subject: Re: [PATCH RESEND v4 12/20] arm64: dts: qcom: sm8450: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-12-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-12-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: isJFN1RYMJfXoCDnABkHXhpe568sh0Hu
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d46d7 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=tqgAClBdF32E8GTgv3IA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX0lBWUR3nemiT
 ec5cD1/fndFmwEd5ifc1hJch/YkIjvFolaXIILcJd6gHBg78o3O4t7AyLApRr2ktx//AGYk7SwG
 Zr4+vY17ZofJIQ6gF9CgoqPc6NI1JVM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX0lHlWQSkRez4
 Qu1MT51s/m/jDbbw2H0n4fLWKmqfDchoAf6tI78FTmKwxZzFBvOHhKd6yHmAnn1oF/J+nmL9nQ4
 4drcVgMKHuPXexmz5LdylPkGnk3MelaOH/oyOM4N5DMbGfhXQHaEVz/ySp2yy4xPF1Z0NcV3PgU
 C6ywQsjkVVoKqwXJx/GIqSQpkL9O5YNguNTOk+q0OlrOF0cEeMd+MFl0jIuqE99BY9d5Z58OZb6
 5S/8tcyMe0cR8V1Fu95RgQ2h2eUwC2FtzgL1Ucc0tbDQ2WdOgg9a6LLbrm64EKh/CVUiTEVLU1q
 30YasshpWyhmBslwYIGlrAspq6ZrKqV3kjjzTXhmy4aqAYyyOul/YUS19mrdrPhXb+a/9pRnckB
 xuiPYRsC7CHcJPp6JAOLbcqHE9VB/3aXWmwIc/M3qyxu4Y00t3h3hjVG/AVHVG39MMAYKQcpFmW
 7GKlohfeJo+MtWQUPdw==
X-Proofpoint-GUID: isJFN1RYMJfXoCDnABkHXhpe568sh0Hu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8450 the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
