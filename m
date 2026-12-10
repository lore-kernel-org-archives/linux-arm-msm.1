Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916817;
	b=F1F2heSIHy0R45/+NFrHq8QsOxZCem9UJ4iyj28B42yJsA7JqSO73Mw9NIWac4GqYtOy
	 PRqel9owXmmUtC37t0mSLUzAzjqdHUfSGflLOJiowp2Zh1OsyJCPIzbFHaJ7jCzaTBXWy
	 ZcOb6gF2+O1gzShk1pcfXGn2dhi0+vomXu4XTSp1GJuX0NplbfeYE4EsOSuXU0igSCiSF
	 K5h3+HvaTz0imgfFLHkYWPxtm3lcrim81KMA0X7vlo5C2MhObg84w++JrARk1eDjzI0nV
	 GeIkJr90Pe4bYLeuBFWxZ4BJdfCGPWprCNH/2dZ2mkVsFjBJ0W/eDc2tfzmzCs77gmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916817;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=reBZHxhqgd0+Je0EdDaozF8oPLwlgJAo6u02XvyJ5Qc=;
	b=Wuyw6ZbARAozf55CAn6H1YWyQH+n43LlAOHOFGXk8wtUd0CY45gDc+oueCSgFxpTfTmN
	 WmtXqXDSf7Lb+aDS+heWydfkMbAErfvu+DSXO3X7ScYUu3Xskn/KI+SLkQ7J9f9PMem/k
	 mGSG9be0hdimznKOdWRZU3qgtQJmiKPtEqkgsknt5x4W83nh0zSHVlNfDcVos5xDR235k
	 /UPkWd/et7XScrm53HvXhX14oj3GTn2bMMZCS8KNvioZWT+hff0S8sUCLEXNZReUkP4FA
	 iltN4tBqfkSzRjH/FEy/qQ0cNcGloPUoFx6lqdRd0TQWp4LJA9+N6XU+35ozIL/+y/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gwoFhePS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKMirKvd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F18E606A33E
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F18E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gwoFhePS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKMirKvd
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACc6Qg3900661
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:33:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	reBZHxhqgd0+Je0EdDaozF8oPLwlgJAo6u02XvyJ5Qc=; b=gwoFhePS/dMIZP+9
	vPYmmcjxbgcZr3oFCsGur3BWrMy+OHdM7pdqpSAEWuSXagXJPzU19wCpz7FgRfkO
	Fg9lYgWNt9mmbA+xTXbkyoOqmCRcSrE9wQzs7yo2vdpzGAuGxOvqh4ulccow6f7N
	xrl/Ftfq7e23iG9ywgJxDGo3/2cqVww5oO/+MZxLlUpWCyPgEzW81FdfSN8DJMkS
	TJ6weLPlNLAXZU09Fp4gz2johSo7Ppx4ji4wYbTTB+nMUm6T1+R39QO50rLEKXGr
	23yNU9Z0IFtuXbsbJgr70HWr5dBipxStMG0lmM7LCzpp/rJe/iUE2Ze8yDlovSC2
	gwN+aA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjhvxm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:33:36 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f01b01499bso43673e0c.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916815; x=1797521615; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reBZHxhqgd0+Je0EdDaozF8oPLwlgJAo6u02XvyJ5Qc=;
        b=iKMirKvdNwTEF6XFs8/Exbqf6QzAi67I2i8XvFjTNa4bhxKCrlM1b0uHrk4YQ0flh5
         K1qpgTQ2VYmHl4J/aZxI+AmFOR9TwgwyjfmJpsGfFd55QrcHPU2QBn2PrQGqigN7Modj
         schPiaZm2NC1KTo1SMVKXu4YQYIgCcETUOCPoFHotU7C2tv3V71dPuLidGgzOA6rhvyN
         8Qy48COkfDI2pSaK8chtPC8m4MGJrcVL/tiZ5i/F9xot6TBsCGpOKYaXR0mZTzLztMeU
         2AxHIIjrj4kiyxROJF7uHlJfi/C7Dk874AkQKaLM65XB9XhF/Sk0ym0OvqZg4h7WBRO4
         wE1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916815; x=1797521615;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=reBZHxhqgd0+Je0EdDaozF8oPLwlgJAo6u02XvyJ5Qc=;
        b=KyyqYFWPtATOWfBVXoqcrkRLakQ1giF1dxDMDPu5Shuc4KWEx/5GCDQpysfZ6MxHbJ
         WF6lbxMcLua2jUBFso3DT4bbfbhGf6oQk9W0OAFaQOc2T0yzNDip9g+TtCqfKXlmv9Fi
         XZ4grgNJ0DFWhzmy5pfMwiqLxhzVyZeKwKden6rVSWYcmGkHg+BJ0v6EScUoobU90zFj
         ZMNRDRi3rnKZ1ksHQmcf2GIAnScIhBp4xRP85V7HC3l0jAf0FAvn79/i0mBxINBq39YZ
         /Kf1FssCH9ntLgYd/IrZTP1ljG+ydfOlg0PzHjQVbmLUHNXdHLJIe7PEPp9TTqok5eR4
         zh+Q==
X-Gm-Message-State: AB4q+uGoVmsuqp4lSQAvabzV8Lc1K+yYUEeOgoWY0E9KUZCx4O2JMT+q
	R9pbN+rEMFSpEPgSbynn98BhF/njXL4IcddfJNGBEpEUbCqLg1lcFdB3VmkmdRC1rYPHSFEayER
	Ajr5fjTjuI+ZuPxzegblXF9Ml0gGLvN3o/uiFWPT9ghLaDPRuc59kJyYCy/GroOBRZ4wz
X-Gm-Gg: AZFdTZcm8ZeEmr46QutyyQyPr1FFG39NFLbhKqIuYDa0MPlIvd8Uw3PEq+GZp5RzxzB
	9STPQMPFM39DlRaW+kYw0yQ40yVzxnG0KtHpnUSGHznuXwd4zYK94Eve5oeAS232RueNoLIXrtp
	QgZvn5RvU0s2m+2WOsukq3+0vuus/cMwm1RXkeGrOyy5/J0nQ9mLl0o1SBFEBzw7OshTTHGGddY
	JLXpVAG6ygelQy26vIjwy3JnZwxQDvu2KNXOILYEvUEqQlpiH5sEEKa1iksoZH4AXCAbqttgCx3
	OgTytsUurfo6GcJbI3v9rOpqa93FLPHByEe99BJT5tSwZC19mt/T8fmOM+FDD0sI37tr1pujTXM
	55uiFm0EqHm9npJKFQHaBJJGrPB52b9xcEt/NwYo838dGj8t5widBGGiTj5T7uF+OX+vb3mU=
X-Received: by 2002:a05:6122:4a51:10b0:5f0:4d5a:2e67 with SMTP id 71dfb90a1353d-5f0566b1bb4mr3175835e0c.5.1796916815658;
        Thu, 10 Dec 2026 07:33:35 -0800 (PST)
X-Received: by 2002:a05:6122:4a51:10b0:5f0:4d5a:2e67 with SMTP id 71dfb90a1353d-5f0566b1bb4mr3175781e0c.5.1796916815078;
        Thu, 10 Dec 2026 07:33:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c11437sm201182066b.53.2026.12.10.07.33.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:33:34 -0800 (PST)
Message-ID: <0ab6d8fd-4282-4224-bed2-2b63e3f974ad@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:33:30 +0100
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
Subject: Re: [PATCH v3 4/7] soc: qcom: pd-mapper: Add SM7125 support
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroksm@mail.ru>,
        Vitalii Skorkin <nikroks@mainlining.org>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-4-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-4-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ELJAsovuXYgMaayZ2y99qfsLMc5iHWZf
X-Proofpoint-ORIG-GUID: ELJAsovuXYgMaayZ2y99qfsLMc5iHWZf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX5129WgsWYed4
 YKWNoCny0LYAKs8o+IycSLxxqLaO9rfcQn1xD7cWH/0/s192PdJunV3yA92gm16SlEmnSUNFd2C
 J1yBgjRqzh/rnAQyBz2PGURcjppXHcY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXzNiHByQfN5Eo
 ANM1NWkHW1apvcE1pTY94UexSWpRaVxWNcn56mDowUs+y+UyeZiFjVAb2RAzBeNyaPjFKzVhZIK
 Oln4V3zaJk0YFBUmMFmNLRHC8tXVd6koL6+cNAO8fUVGJO609B9Mk/jNrwLb5v1lTT/7dQK2L8t
 ZrfPobGGRtVOiK0VN0ESB0T62cpyvEL61XNh+IMP3pb41xFnYVGTyDRBnNnG9XM3J7U7TJOM/yA
 ub1UYww2w+hJfCeNxKdX83y2AaA7joCEMtdejSX6NaqEQn4FB6Hwg35TLTRgj7uY5uWaxLTrf/c
 kSCSEzbQQstMiAFl15+BsTGGcAgQ5pMtRXO5yVF/NxTGzrXNGhMI73YpZDMNEkbwTwmNKlCbzSj
 PKGui6Gyxlmon2kUaQez3QIzy63phRme4Oimzo/wg6tQK6C9N0FQL2VbBZN7TKJbFP2ZhbI4nA1
 rBGkIbIBeqintoeMdpQ==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1ac650 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=RgBw9RmQAAAA:8 a=OuZLqq7tAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=umpqHTVMvhUjaaF0bewA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroksm@mail.ru>
> 
> SM7125 uses the same protection domains as SC7180. Add it to the list of
> supported platforms.
> 
> Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
