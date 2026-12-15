Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341861;
	b=ssBoDqkLmG2zEL02wSxDDlV9stJm2i8/pcMgZ8ML0KGCaay/84C/P+4HWFsFZyqYu8Z8
	 B71VOcyIcCWTCtS1XGPF08VKJEYgA01XudCWIxjmzNCg+ihdzknrHZCTJb8nVoItwekCg
	 U4/D7R7RRYs/sWG24GoArsTX8l0hfQtGJ9J0HladKn4dt9yUhSHo5OdjIkeVNZyeiMbiG
	 r4k2RmxPrxQRMelpjV+/2YQG2G9iyp16ATnT/ZTg7dqYFihEBwitKeVonkIN7AwaBkdK7
	 efCzgyIC/Mechbb7u3JzLU7b3u2FvCkrIlYphtZYvoWAyvCZVHLMZfHI+nGYBKT66kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+eOjIB4bpxmxLbSfLdN98z8BvY8V+Ubz5lt/moXQPSw=;
	b=GKjRhUSlQJm22OWJYEZfnu28A5jNVgRlwe8HV4tK9yCaqIDeoevS+5zPT0GKDHBgrVT1
	 e7yDrI5hLXOla6k7ejyWDRLk5EIgW/vB4JlGn9v/uCKkuBblbTBvJxHGWhwnC/lT1Q1HF
	 GE78ucsQh/6SRaXY56WfyQ+PGCmePaPYPRWD5WM/BeT5QVr0FF7MLuMiJP+wwrToaMEZe
	 5+9h+63LYDnuvM8xxaHtJk2eD4dsNaD31h/aW/RPAtDg956aWxmjQY5eygYWT5zqPLKBt
	 74kqhMpcGfDCXn43D370Dx2FlomNAa/v8L+4QpnnR5oDCdLTIREREpFVvhPVJrYTK1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JupE3IY2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N6EITr73;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33DE3606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33DE3606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JupE3IY2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N6EITr73
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD18j31238284
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:37:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+eOjIB4bpxmxLbSfLdN98z8BvY8V+Ubz5lt/moXQPSw=; b=JupE3IY2Uw3TLQBA
	AYPwfhJZVjWL/lGlhCvFefanh36iWcbmunI33p5ZDstsJTgZI6tAtSpeHP1W2ADn
	DJmHU70h4OHm1Vo+1Gni2gST9H/rD+6XmZmlQhV04ezYLv8bVic/+MMwfz8sggvr
	RyoR2pMN6u5tEPFSJkPrnM6JvAtT6CAosKKOPu1IpNqzYVx4oZDgzaHVLAIos/IT
	fly0Zk4UShEZi7lxpnPP2TsK2bf4lbz3wmyDuA7dSMKx4LuwyJo+DJa46sbmJKIL
	SqG7rxppejlN3uhQtnn3yKNMhvRCE4xy5B8jKLV8aoOPPsgT2vipoi1PeAj7F9aB
	+Qwmwg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mj5m4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:37:39 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f04d6b4736so29710e0c.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341859; x=1797946659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+eOjIB4bpxmxLbSfLdN98z8BvY8V+Ubz5lt/moXQPSw=;
        b=N6EITr73JGPmvB71UruZEQELS1zSQTgvnfscykJqdAnE7eGL4ZqkD9h860gh5LoQKP
         SKvlQVn09jNdErDNfYJC39Ld+DR/7CP4qvs+zG8U7hqHUr1YsrBWNNlijy788iaepsfk
         UACEepSJQ9o0Zr1NiFGBOB6X3kg/s0rTfToDufjkIXalXP5ICuJEqJzV759Uvo7dFIwE
         FBNhAH36laNX0UAIlfdWoU8IWWeg6i45oSpuMwgaWW605ZhQc1N3bs27f3I+z4XMnt1C
         0k3tQxiE468Ms1zyHEg8CydHJdJl+wFK3LLCLg8lungo1S3COFPi1mNAWU9qc4dr/g9g
         Uqog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341859; x=1797946659;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+eOjIB4bpxmxLbSfLdN98z8BvY8V+Ubz5lt/moXQPSw=;
        b=oHip4udR2eIDN3DNbJG8bkskUTCdwydditevwTAgzm+pYvBNI0/5LNbkJMy6anrLlk
         +igdn/xwFZZ+Ll3TK4U1If1VbZ1ff2WUc3W3CaI83aLfPK84Iq0sDk1NjH+T+PaVJ8Qw
         rm0MXGPXdmdAidG7lhuUDmpekTb61UIbx2jDt9O162oLkFaAWd9uFVZ3/Tb4yZtmz5a5
         p7AtlF4P+9H6Di1ibtuKeeToxbutlRgEHJ0pRg/rbNwB59uotnc8VaQwWK0Tt+cKT67h
         /SBDj0Cx8OrbFqH1NVR6gdhZZdMnuEIcRsApiL4YHHwHPYX9Hxlzu05YZb3kl6FM0cDx
         Qc0w==
X-Forwarded-Encrypted: i=1; AL+hErGzAY/HND60oAyGypdV8Z1hhzrad9peM5liUoTlHgn310BlD2YXLWM/LHPFXcQPxwJKH1LULzjC1KxaDLFl@vger.kernel.org
X-Gm-Message-State: AB4q+uHR5iV3Ofux/0Hd6Ub7ONu/Er5uTKIeNVnvmBOmwscEfzqyP2X/
	yRVKLaqv4G7OI0hVDmn2jsDAkb3q82xmaz4Yo18NK7zyNoGosV0g2AK67sLXEEeHSb8SrR7iPpN
	6n8DidLnZOO/yBvc7X8n+WeopIJ8Nk9YksacIIqOkxr9u/P+d+4W+0+fxjsSYZ5VR/YTN
X-Gm-Gg: AZFdTZdy5mtAkj/XynX8+DrrJmQvxPID6LYvk9BljXbJAbgUEBTO+/kJM0iJRCuxVCn
	hDCfjGJSo5uvuoI80AKaNl+osz4x6pHwaBTLeLWFYAnt2NZ8/7hC5mXjgBiRmh17GJwLZo9k/V6
	/RVaPM0U5WZqAMM5HaiHA/+WQjiUgvWCrqKp+/1q5vzZ9kKZTmeZyy6noodt8hrQDi60dt574v/
	sx4aM/AeBUtXngYjlJegGkJsXxkPEYNw2UHdtBrnLySDT/Hx8f0ONX5ADlkk5RJB56DoIDbqbtP
	moGN33//gS/wp2HSGtJZn6et05dUKNI+PWHDMM/v8EXavNMUv2R5DOQVRGZ38+WIysHo+CsPFpa
	JoghH2Nia4NcMc4SCYyQjAmFkIm9wH2Csn7r5YWq2L94cGAPlnZTMQlrNLz8cp4AnsnpGhpI=
X-Received: by 2002:a05:6102:a1db:20b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dbbf2e1b4bmr535498137.2.1797341859335;
        Tue, 15 Dec 2026 05:37:39 -0800 (PST)
X-Received: by 2002:a05:6102:a1db:20b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dbbf2e1b4bmr535491137.2.1797341858853;
        Tue, 15 Dec 2026 05:37:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b2b8sm485130e87.73.2026.12.15.05.37.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:37:38 -0800 (PST)
Message-ID: <10b1d1d1-60e1-4c84-bed0-b3162418e394@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:37:36 +0100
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
Subject: Re: [PATCH v3 1/2] mmc: sdhci-msm: Disable clocks before dropping the
 performance vote
To: shyckless@gmail.com, ulfh@kernel.org, adrian.hunter@intel.com
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-mmc@vger.kernel.org, andersson@kernel.org
References: <20261215-sdhci-msm-v3-0-f29a635ae302@gmail.com>
 <20261215-sdhci-msm-v3-1-f29a635ae302@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-sdhci-msm-v3-1-f29a635ae302@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: mFrv9HTf9JLQentCSnVEbpm1WwZiyiL4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX7xWMQjNgtUXF
 AU1c0LHJ4apMtn4g8h0xktllpggJqXt3lrScPRkvZhh11sDknLsxe4SIA9+nonqBmPouFaCqM1j
 gkacfbLVvSnjYkzXbfhL7Xhts/ENn5ozK5g+80N/kyRsMm5BU2yCnmeX3NFu+6u+GB3yDmJLcYF
 FCh34ay+6XhgrHUo7z9bOXWJtdHYWd2spA9UuODL44OVX3VYWN5W6pl0/xFjrAPgADeSVogYLhY
 k3n50cWaAfA8vslpq4pMPJMupG8doyPtEN7yVtAKcIW9V+R0s+S1YJ8fnZnob0yzEDBhW/+JF3y
 4uq0YBpPm2Lcak1MT+hbvYp4pbOyLds0AkKAQn1vAhjFhMoAuJxXF65swrgX/JN9C6TFpI/zflv
 5Twb87hfvb9fiP06RP5z9IN7AadRvDab2WC9zewvQ2RIAjVFCvXTgJG15zbYlmjB4/LyoMQ53vD
 qcBrEPeWKXGcQ6mcbew==
X-Proofpoint-ORIG-GUID: mFrv9HTf9JLQentCSnVEbpm1WwZiyiL4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX96U85IjyNtof
 5CaD+C/A/ZpiiYW/IZZnOpAgOb2ipys70qBWSmMBAKcb9GDfRzMSQ7+4YpyQgVK4lYdHN5Ml4Ns
 BUVlKSXkZptWZiFyqdGmMu3Se0XARLE=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2142a3 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=CLz0VULpiewQhH2b5VAA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150054

On 12/15/26 12:10 PM, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> sdhci_msm_runtime_suspend() calls dev_pm_opp_set_rate(dev, 0) and then
> disables the bulk clocks. Despite its name, dev_pm_opp_set_rate() with a
> rate of 0 does not touch the clock. It only drops the performance vote,
> so the core clock keeps running without the vote until it is disabled.
> 
> Disable the clocks first and then drop the vote. Use
> dev_pm_opp_set_opp(dev, NULL) for that, because it does the same and
> makes clear that only the vote is dropped.
> 
> Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
