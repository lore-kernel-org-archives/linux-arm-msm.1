Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326603;
	b=iADPPOjoHJ/0HGjItsMDQZ4CRpPX2DEjPRqHSjH5FRlz+rigOZoR1Y/steFuxnApjyJi
	 Sn5bgkOXv0L16evCZoD8RHsz4PUydZWeP0svQmyWcBBz8BU45KZQ4yS+TdJI3fGLEaF/k
	 KBn+6zSAywbLpJ6c0AyIoQFp8l+ThOwCGUR9wsl6d2eS33MrJO2pxaT/Oe5UeOyAqHRvd
	 MX9d+kGas1qGEmS++n6uGcDvlMPsnUQyzManDsytpNtup7BuvhaGNmishAYbRPGhhQHKU
	 D/s/4WTuHo2cQYhVEtdlIFDa7EFo/Y2eFJFMHb5+1qzAqwUYC50H7+ThIy0+Y+dvGeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=;
	b=ol/qbOybf7a56rni+bcYVQur7UcIOzxyTu7XbYsnTAL6sedHqWoGG/cKq4G1z33vZv3P
	 cZApAymcmDE9lRFR46yFyRC+GB/VIcdxaxD485616XJ9jxNlW3zb8lXFzEF3fcNG+nMI2
	 cFpwt3vpkxpUqRtHBARVghRFvm567Yo2BgQfv4xGB7V46tL+5r6POLG3038bmtu/wy1Hf
	 LUef4zUlNemjSf1idqP/2gGt9aXzi3OihWnLtnu2t/8pnEFGYKQ2H9DhiOD+NVe2HE9KO
	 sw/s+AN00GGLffxMXpdskvqmE4T6y6wq6S9y/p4OxuGk0eVT2zUSjyEo2RqCEpe/2Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGpKj+lo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Hv/pub8L";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC13606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC13606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGpKj+lo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hv/pub8L
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8xDha2170013
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:23:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=; b=KGpKj+loEElJQSeD
	W0WyPJ6UK/kc3/KSy1Xd0IgY7HV+5L4NN6D8bkdk7CgY4e/06Pwri8kWZdLL0/2W
	PO1nEwrEdlKBi1wnxGGK0KRGAzMOGb0+i1BUmmJIpi9imonZmnhCre8QglySjfR7
	YGc/zxqimMFuse/67bGskhaq1X4KDyHfVY7pCKe9VcGCF/x5YU4tbZfS5kmbXAM6
	l3sQkpYw4A7IyIM84ciMH+wrItXICw9NdhePv/s5Q2i3mffIwq7TeG5mO20h4h92
	qLiwlisD3Y+uPYerI8KBTuCW9/hQ6dRdqqr6EgYPY6hydQikRWr1eb4TgFFzV1p2
	R/AUfQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja9gqs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:23:22 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so685661cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326601; x=1797931401; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=;
        b=Hv/pub8LVTAkKq7D7F74B7J5FSbIM8ZWNmiWzIs/xJwUlSgw66GMJBRdbRSZc4uFKu
         Bb1cqFyLOCM0Lqc8Vxgk+RRCNvvCN/Yq7SLVEEm8T0pu1RPU8uN5i9D8s1VDkC97U8Mv
         W1a4PST3i1X4yjkVxKfSC7ZahZbFWE8pktHMYmq3yMKPdtchW7lrSemzbktna1F22zRz
         UpnqvVGN+oHLKXpxE+JlJQXYIqMM8N4VuqPPzYiVqhR7Ooat/gQErKv9jq+ptmPtNalY
         VEAle3wGASG6aEDa4DugCwHIL2iLppuefurMHjaH6JD3EHpUyoHX02MfqhPxUKAY1caw
         44hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326601; x=1797931401;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=;
        b=J6fmCc/POQ25q23SARPsUtlI2T49pxS0iAFwDoYTzIlPlaTarLujuCc2yUGcxi+0Rm
         JZRorq6ssCLw8AOlTsQx65p/cElezmCysOKP6bgoyfUF1sy2IeTTdYzCVN47UoyBLw3Q
         xvimqC5O7Os/823xOniahd52tnMav2tmv7wuM2wJJrUuRGHdfaU6HfqGT1b1ltE7v+rI
         B15SEHKSRFmNAfDy/uFsMomuAvm646GVjvFcdcd3B1f3pT/vRf/2XeqYQrcc99uBKc01
         wMgn2W+x5JDgE/9mFuJX2IaP57zxlkDizw/zwNRzqQCw0zPaRMzWlLdW25u/mncjVRQF
         1vsw==
X-Forwarded-Encrypted: i=1; AL+hErEPNsB1PdWU9FP9iIAIyzpfVhoK8GuVip/tJjlnieByyHBxmlAoSS1Rcc+Oune70euWlpT6JLdxIFgQRx/B@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ware4XageFOsAMf0ha39IIjZNkxV2BcZ9OcyWaz7vLGc4D903
	uSV5BL90ooBjhMxNqe5pVdTBn06evXbb2Xtg21H8fGU2DWhgY3Sh3hVgjhYdPHaaFyfvofj/ngE
	aBJoMzMeH+BOU6qjb1v+P93OIBpDJ93RI5TCUdfvPcXN8HlukCVSIknZVnJ532JqsFlty
X-Gm-Gg: AZFdTZfpDkpAFS9dE8teZXsVJJkvJXjxZCWDdKgWUp5tOvKyPunVJQSVTjgnreVyHe1
	3XRrMS4Dr1tGpuyIMWArGEZj0SeVSCAJJnBTe3l353tpcOcYZJG1fonz1Gdb24H/DUtcmCUKsOu
	KNqXmgjH3tNNG6piht+KI97kauV/3fIFfyeL2MLeFkyxnKCpmlobPphfj2v+FYcuHWLqxLsmkob
	7kRelGTtwj+SsMksnqWgnEJ0On/iG5g1IKk5RMzqIaoulYPLIzmBb3Xadvs1m8pZwVOl3k8XgyR
	yzfLlGt3Aw9WOGSONLarIobV0nlWxfj4LeGpES3vvgvhzFt01WL5rpDHVRL7VR9HCeI2DCPHb7c
	DGFbjq2Mm8A42jC5aSoYNi0lvKk502o9gJZdUAIgzuksNHlDAPFkODKLwliTz+thRobRG4Fs=
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30376291cf.5.1797326600838;
        Tue, 15 Dec 2026 01:23:20 -0800 (PST)
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30375781cf.5.1797326600227;
        Tue, 15 Dec 2026 01:23:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892d14sm36801866b.55.2026.12.15.01.23.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:23:19 -0800 (PST)
Message-ID: <f955a731-45e4-4bb8-8fb3-2ec5b04e676a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:23:17 +0100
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
Subject: Re: [PATCH 06/10] arm64: dts: qcom: sdm845-xiaomi-beryllium: Enable
 fuel gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-6-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-6-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX5Usub5ReTiPS
 ncDqsZYnCE803vj2qjYKj3H5ZYcqGy1VMiB929i73HSbOgv5aOhCIfegkbpqOC+IwMfqNVpnnPg
 e9PYWpyQiETNtsNqNw3rhk1QGS2djQo=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b21070a cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=69U_lPUpYA5-crLnOr4A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: hdq70zeoVacr4rFClMhCqjYpPbv6GRzm
X-Proofpoint-GUID: hdq70zeoVacr4rFClMhCqjYpPbv6GRzm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX6GpPj+D5Xgtm
 /9yGU5LSz8UiMyzFqCZ9bCe4kl3Fow6w/D8iANwckKRcZ1Jl1wsjPY7vNHDuBNjysz+eb0yUbzM
 n8Oq1aSlBnOsdsHf4qSSY1gmNUta18ysmwZyaw4h9bH+90PA3YTocri7LGXlvv6i1paCHMMTHCm
 t9dMNgThD45tp1xnD7PF9fvCDAd6UJdeRXl+HIw5UZf16uvuBqDSkWkykDjZc4hZX5KbaAGc1NU
 7yIun+mzjebKsStZUfa4PJfO3TvC2mlhYTbBDicLM/xbV89Sw3/dPWEnqH9W5zF+bQZpztAo1Gl
 HDDl0iMZmcXTb/NNNCujc20XKsxEaN19g0HSO42FO8I7++VuDNwDsZ6damQHKBx9Kb6UPSjC55u
 4ZLsB3t0ZE4cCwlfCCT9NyIdQev1ywW1CV4tProOsWZxMpGf3L78qHxLuYh53A8u7vCXid4fZ6H
 mTfm/7aLRtZ4Fw0Folg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on Xiaomi Pocophone F1 (beryllium),
> configure parallel SMB current sensing, and populate charge termination
> current and JEITA temperature ranges in the simple-battery node.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
