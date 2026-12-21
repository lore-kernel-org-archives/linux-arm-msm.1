Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857347;
	b=ojxcoxLHDRuaI5Tb1EdYWFvDZmKHCi5Dj0OD7rouUiwfLyZmLQlFp9PpLBfpW+7f6TON
	 1eb+HvOhmoCSkb3LjmP3UmBaNIGBh4QqcYPAhNWdIC5OIJvLTEOSp3pG3wLVud+iXK7Dw
	 4yd6sxuzwnMoWp7IaKTBa/GwUMDPiFc2unJGNVLhTZdPSHufSbnvFl1oiPR82QgoV9Qte
	 i9fq3D2s5YG1wdRzW6PzSK91MzDXoLD9NZ5X3T7jIyVrjVWzI7r8NjaCmdlkfWLmC6QYO
	 OZJ81jcPuAH/ejBvGHsu3/JxiXH/EBUWHNm21iiPQ055G65HiCJrGM1p3BD5dPqvQxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xtaAg/TqZIgNjvV+NiheyFmPsCpb7RW84pEJmD4LYBc=;
	b=HfeQ2dNE2E3c8Im9vOtcYXew70i69hGYD4onQXEZm+7GVRFdbIW9Sevhj8HCoxJ+7NuA
	 zCh8frJDd6cmwh/h3pz/8rKvq6hhxjevOHJW1LFta/chj358wJiSwKviu1fXDfjqPT27M
	 6D12Zw/Q60adlSbIvb8TXuehL5QVFI0UbxfEJaIIJd+pgECPXb+DX+ftzLF9/0HQOMkbM
	 oa3FbyhOa9JDcdgHyyHnjGv25CUEoC4QM0RxKKbCpMQqv+bvXFVSp/2jpxa/lMjhV3OBY
	 Iqiov2eTuL0DdATW/z+o5qz322BSY6cFAepK6EB/Y9tjJoc3jvas46AeXae8z8lcUQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yn+MMDSO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OpR95lxb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7480606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7480606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yn+MMDSO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OpR95lxb
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV6gZ2925644
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:49:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xtaAg/TqZIgNjvV+NiheyFmPsCpb7RW84pEJmD4LYBc=; b=Yn+MMDSOt5bYClp8
	r8d2cx8O8XN+ERcPlTHvU33lGsyNPVE6Yvxns1chQ1AhEVTpfcxbo+WMvF/OD5b7
	O/CZJaFRtEWeo7vlZ+G0dLv2ManwndIHgK2ifIW2OMQdfde8KKlphM4xOMxus87e
	9hMHsVceoGQ92YJkvf5UV7+fxRZWkopIJ4/dKMzCvVccDk5Cb9wagXTUc+WqH6sE
	7sU9Ev2YY4kn4NyKpW1F2LTkFg5jcHg8RgltKJ5U72H35mnqtps5Yss8IHrmMUKj
	ToB/Z04EMXYUOMdlMlS5u5NuieS83K5j/4iytH51TOae3jne2psCMXRv/thUgTJt
	FpxENw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3js7g7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:49:06 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9537116a6dfso42398985a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797857345; x=1798462145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xtaAg/TqZIgNjvV+NiheyFmPsCpb7RW84pEJmD4LYBc=;
        b=OpR95lxb/GX4AZfbtXs3w6M559HD5cmeGcdqw8SvUZiYz53+As/ifu8O7Ym8heVqPk
         zFIE1w8qHymMLFoFkoZNH+VJQX1L/h1CviqoSDw3BxGvZjok93NlXFB+RahjN7E96S9N
         lH2kShiq7m8SyW/zNKDe9pXHpTVcNzBj0ZAhbIKff07yzcuLEV1Wh1eQvmqQCuUBI+KV
         CAzpYo0vmCsxsD9ldNa7oc7OOtkt+/YcN/yK4gZqCMN1tIxkO9uWJetA75AO+XEJvxcE
         zH5yPL59NM1MkjxPcvhzK/PE/K8m4/gMJjAX4ZsdRX72Mq6f50VjKa+ndvKGRcv81Ce4
         hXDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857345; x=1798462145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xtaAg/TqZIgNjvV+NiheyFmPsCpb7RW84pEJmD4LYBc=;
        b=Mm1wtM2fOKytIJhgDl6olAEwsy4oZqBufdi8bDERjsfrcqAdKljdo9cqjjXu+7uFg4
         MDMmA7pzpxjGi0P0wslsev0Om4wxVXlrWt83mWmcrmlq7DC/6CmAsdRgommbMCz0DZkk
         ZrXprKXSIle7726OuQBqRWLKmRZPffeIxkOviAIlFNKQJPQS8uurMSk7nb3omePoRuMg
         4T6iIaQs1IvDxC8tWw3AZy/5AA8HuG7fe43DJvPqu5a4wiCS0yxzA9HUodT54nHlnEWf
         CYpvovRwd8SsVP7BNwE1CDbIST2d4V8whIoB+OoeDg1Spf+OFwBZH7PcFqqGklnsMGQV
         AimQ==
X-Forwarded-Encrypted: i=1; AL+hErELiDD7+wfY2vmQBzBru5EOwjfri2MEPk2pVJ5H/6/rw28NeYJvfTwSU+0yCraRs1jVnCzntU4JaVRP3Knl@vger.kernel.org
X-Gm-Message-State: AB4q+uHdFHPnvPmq/9qIw65kliCTUGJk48Sdhei13JUJrMEGvJHbyvBY
	BdhzaQDOx5GT5evCnN+4hkSotlOapW3ffjC9WLBnhmCv5WnpGKnH6WDwupZ9bVd/poz2Mj3T+S1
	/R14inKVJHVPFNXQJ4b/Ic1wWbZEk0dO2sfOFObNntx4Js+iWUxybVckMQuTI4xN7Vgtx6LvWx+
	LD
X-Gm-Gg: AZFdTZc6fLv57ouSpdvOIV9OS1TQ8I3GwZwrWsVI/FWOHTohWfu8R0NCeOeUBa86YOR
	oKktL2jsbPpfnrXwAkxYShdfx13Re3xLdo/pguiyVbQ68WUoOoTAVzaXjFoxviJGCfgSYWckUZp
	GQYiS/Gc7kJHY7C5OmMFhubUWb4MFkIdBGHyPnXZ1mF3xMyWsN/UhL2sKGzbAMGoNIOKS0ge3Zd
	/5QxVFQZ9qXW9ePNDi9QMt6haC8B20alVkbZxKT24n4Ne5ofIinVvz7AEuyGbaCfUilVMZA4gcO
	NvXfUH0zCIpA4fzVfV6JmYYJq92qqpKvRqPcT26VK2Pc4o3oWol1QsmYU8BIrWA+J3IxNRJfTvr
	Epd3jnOrZhTNC6LJqnP1Rm/O+f/wI6mx8Q4uTWzUZe9wDYe67maDLc4xtSEM6wRgIOxPiRni2F+
	oq05mRPA==
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id af79cd13be357-951df04c60dmr1180840685a.6.1797857344839;
        Mon, 21 Dec 2026 04:49:04 -0800 (PST)
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id af79cd13be357-951df04c60dmr1180833485a.6.1797857344223;
        Mon, 21 Dec 2026 04:49:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca777sm171862966b.17.2026.12.21.04.49.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:49:03 -0800 (PST)
Message-ID: <0d50b692-b558-414b-90bd-c91538eb6302@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:49:00 +0100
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
Subject: Re: [PATCH 1/3] arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234:
 Enable UFS
To: takanashi-tetsuya <isenasakujp@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219223238.1640076-1-isenasakujp@gmail.com>
 <20261219223238.1640076-2-isenasakujp@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219223238.1640076-2-isenasakujp@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: aKur85vSjsQPhxuvHKWx2UfmK_vbzLdZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX0ebypy38MZq/
 dEnHlKox8Gxaj+S0mPvZ3CAEIpySl785tpryr8OspuHH2oWrcDN2dC7oPpKhecOr8t1e7cJSCmj
 CZeagGZ/K1+pIsIAp3TJ86QLYTFVZMs=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b292042 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=TEyR6e_Qo5Gj9iczsxYA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: aKur85vSjsQPhxuvHKWx2UfmK_vbzLdZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX00zTtNPeIvho
 uIs9Oa8RhZmk/R+iUNQAW5eYOTuI7roumoYYDKcfM/5Vav+7SGVv4HdL30RZ5hmTatu4BlW663G
 MagKXceXVeL4TyvmtF4UHISRTa+IGn/qDmkc/OGf1RY6ytWIbuyOyOLJlE+m5p2UJvFhLy6+yIx
 6OG0+OvYnhfx5eVfDpZrr5MY23YBOXYtlIHXlvO4ou9voaCbTH5QdhVv7BaOjY6RxNzuAkUvL7D
 j4xvYwcO/4j6tgRmDgRWrTCq/3yAI0ahakI2YlqYYlc+s7nSBtJtl9dIuHLZBDSnsyYTaaezsyq
 UNrin5+c5IrBMUeMmK9K7INYykFgDQWABYU3v2ljc+el94rSUjSMB9JeZIe/uOAl3xgTA2hicX9
 oBQUuC6bvWp+o2jm3h242bNZXN7Pp/U1bHzpG5iodxNEaklJ6sRQj6ueSodSfsjjyhRFW9V51YL
 rfTgN2CocAU6SntixdQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210031

On 12/19/26 11:32 PM, takanashi-tetsuya wrote:
> Enable the UFS host and PHY so that Linux can access the internal
> storage of the Xperia 1 V. Connect the active-low reset to GPIO 210
> and describe the supplies, including L3G for the reference clock as
> on the SM8550 QRD.
> 
> The Sony device tree on the XQ-DQ72 limits both RX and TX to HS-G4.
> Use the common gear limit to match that configuration.
> 
> OpenAI Codex helped port the DTS changes and draft this message.

This paragraph should go under the --- line, so that it's not
part of the git log

for the change:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
