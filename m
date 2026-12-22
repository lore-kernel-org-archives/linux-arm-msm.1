Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957364;
	b=WUbgXtRepYVqh4hLn/gLZvFcY8rv7JZ2UZ5hmpJZaR0oxb8AtNIqoj0oiAPgfd4SRNrN
	 ZAPdE8DQ6ObXJJHLmiPHpzS89HEVttG/zvQpd6/aApP3aKRjhL5Nr0cwKzFCTkY7rUWqE
	 MKnMgd81HgKujuW+lHv0v4K8KDPApwyR4A2AgWi+szChqhNRc0L++eR2u876TIpFAJZRg
	 B6FV3s+nkQU1dLbZIFVgDEpgauABnzCiaI00L2uIsSZh3FZpK1tTJrKgPIJ1mUKap262A
	 EwxeGixLqnMteidGQ1kVYVvXOuU0OtcKX+rcuhdFPO+CFmp0W7Cg+mN6OJT3493MKvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957364;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y6cdlKLsEegPBO+fD53rgECqK+2jwnl4uGi9BFKKtyI=;
	b=OKUh6uEJZzIKAH73gyScGuEl8rIhZMGDCRQwS8LPPGX6C8ww5UWMyNQPwl9uNLY6kmXQ
	 fyI8JUDi14Fo30/ua1sgwsksdZwTiVclPC/2wit2PFCAB+jJwUdIdMwMBISq41GnaEgTD
	 I6FQ8fVS6mc6wbLB0w+UpxjJJ96FEs2+pSvjcmtm9w0DdfCUKOUUEUPsU1n5Pqc6hgzbt
	 HgpKISRjHystlwf35p/IBd1X5DsZtCgdhDx39E/DkI92+N8cT9P4JPvCcPYdKMvPqbjMY
	 7N2JKl9irp6gD/uWvv8zezQL7gba7JIM18RO4zD6esm4+JjeCm9uC+6NAD0u4jmy4Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMnunJw4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iHGigiHk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6171D606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6171D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMnunJw4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iHGigiHk
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELSLZ3955857
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:35:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y6cdlKLsEegPBO+fD53rgECqK+2jwnl4uGi9BFKKtyI=; b=iMnunJw4Ty4frJr8
	G7ILXIheQT8IDYcxAr6eTE3ajnYG92XtMAe5Pwtxeypu/LcvZeuCEK3KhijwA77c
	acnByp6VHDD9IlGmZ7oriBmJp7j5nAYDm8E8gmgLqLX7eSIyJIE8If84ifkpigkM
	K0NP081+TcpnmRWJweI7EnP978wS0XEURbTT0Hr61oaL9A3WBGUlXyHChsSt3fpl
	CmfUx/i4wHeXAaCKmczj6VyeukDYhCuwfOE1GxmhKINsPkO5j0QTQXNoHxh8T60Y
	tFE3WfBwfafWOfOPWmRgznyLhoQKBqmJEDZyzsgNaIdOQARXUZt9GFGkdJeOuVA0
	BfRLUQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbugbk77-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:35:58 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f76729f505so10585925ad.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 08:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797957358; x=1798562158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y6cdlKLsEegPBO+fD53rgECqK+2jwnl4uGi9BFKKtyI=;
        b=iHGigiHkMpcFdzCDSNuqQCW9aUl+W3igZoVikpb0qNaBMcUZxl02RwjRuhDVgtKrph
         8pGabQE5PIyxzOz7iwRePavuLXYZrzv5KyAkOV+kelCkSr0SeFBkxBCf7P6P8QeBgEm7
         vZ3RlU9VVwyQHjnuojUX5DT8p11U7KBC3WyTMy/RnZriKYM5QuhsIaT4eAlLwEAQDXz6
         g9Zkt6MMt5NnmSSDX3rlCqrsJZ3FPseuumoYugP9cWRlK42x1zDtpfY+bT7QrC3swR7F
         b2h5oAS7yorIPVzynYwGg8WbmSli75ZUYJoOtdqcGK5no7ZQMqjMmwXoNnDpuZfYJgJv
         8UOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957358; x=1798562158;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6cdlKLsEegPBO+fD53rgECqK+2jwnl4uGi9BFKKtyI=;
        b=Is8NisR7FOcoLyJDaGnz9s0K7N1kppeMlxxqZG0p7uK+RvLz/h6u+pF587TJXNHhTI
         r0P23fdJZRGm8004I7We3u0LLbx/qMamduXEu9j6T8Uti4ug6yechfdkEPn/Bb4ZLim6
         eiMEVGZPe+sR2rPwMBMBmqSs/fmj4kOye/KnIXehq6iUuWu5lv76I1rmPpHU1krqKvX2
         iULmNNKmlaptAIolKwXY1I8Q9+DdirBzLa/5VR5ztfdkmPHECOQnB3B69GFIbvlNZ83x
         Z0Y8TkShnBxCzFELfi0Dkjx/2Ko/wOO69TWoJTPS7y4X5egA08TiR0dgx/pPeXAKahnP
         cs6g==
X-Forwarded-Encrypted: i=1; AL+hErGbDJ3IkN8E0Q4Ey+nPO4KPAXeBLewqVyhGLXqo4pVUyVCJLf9trceQK4SGGbhlWMTL3mF+psXt8oFFAWIR@vger.kernel.org
X-Gm-Message-State: AB4q+uFjcZYPIcWbUH/gWd4xjrPQaH7gmuOaZhAlsDycmqBqdri4TdOn
	iY7nxjV+zz64GBOMWLvjPxkAT3PA4bP25f1UmrBhYPCRucDdzcuVFsZMC3IWHezFIFPBCW4MDh+
	nBx0Zsv46976B/BGh/1V0BNBVnPkkKjETVtWGJKacKJDrq9U00oe2VMI3Lb6U9xbbyEPq
X-Gm-Gg: AZFdTZf6IIgSGdXQPTdgktAe4ZRZGHKtkQ/vXoOrLWpr2E+q+okbEulO81rN0sYH+Lo
	k6ZbBsbpcocE+Hr4bqUbBTtNaa/QZX8OPQs+xuTGz5FQEgv7EfayMJKJlBBetLpsJev61p5EgrO
	WfbFne7T1l5UK73rTwUDaAh/bti3F2uigTkBi51C1EaJtImVjg/8zTpfQlLPFNz51WAR9q0/w3q
	u2WlYafLZDRZ0gUWsPnVZeVbcV8sU+F6oCFINTk0ybCmegjd8ubyuDAc0BT4nN2WNA7YchslFmt
	LOuOu20HoeAdTD4yw7WCgCQwi6XNKCVfExh4o3X0DEzHkK9uX9H+YhNWQfbv5cegtoK90dLpNZw
	fjSNz+KMnqYiD5KhH2mBBkgF21T8ICX0YiHYxEiXfz0mFlF25IZBnvX7/ToGfmc6FRp4KpqcKtW
	5ZR/0694Jhnft85iotrA==
X-Received: by 2002:a17:903:2301:b0:2f7:41d6:23a6 with SMTP id d9443c01a7336-2f772327f91mr23798095ad.41.1797957357593;
        Tue, 22 Dec 2026 08:35:57 -0800 (PST)
X-Received: by 2002:a17:903:2301:b0:2f7:41d6:23a6 with SMTP id d9443c01a7336-2f772327f91mr23797905ad.41.1797957357068;
        Tue, 22 Dec 2026 08:35:57 -0800 (PST)
Received: from [192.168.1.9] ([106.222.231.138])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21297asm18555445ad.18.2026.12.22.08.35.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 08:35:56 -0800 (PST)
Message-ID: <b36c252d-69a4-42e7-8495-b3bba46ebc58@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:05:50 +0530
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
Subject: Re: [PATCH v8 1/3] dt-bindings: i3c: Add support for Qualcomm I3C
 controller
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
        Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, mukesh.savaliya@oss.qualcomm.com,
        linux-i3c@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
 <20261221-i3c-qcom-geni-sdr-mode-support-v8-1-592e26a7bb26@oss.qualcomm.com>
 <20261222-glittering-chinchilla-from-eldorado-6e5c27@quoll>
Content-Language: en-US
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
In-Reply-To: <20261222-glittering-chinchilla-from-eldorado-6e5c27@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: MNainSV14v8Mr11o-58Z0QUZs1JE5Jfw
X-Proofpoint-ORIG-GUID: MNainSV14v8Mr11o-58Z0QUZs1JE5Jfw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MCBTYWx0ZWRfXwU3Svv1ROPcK
 hp3wZWVPGew8An/eEBXzACPM+UGLtSqXo2JDaIvAXJwIjx5nqIvCnHJlo/rXxf8SCpMa0nrhbY+
 oTVcAxgRhf8nRC9U5D+j0L/0knIV1hc=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2aa6ee cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=c3rLT8g5qVy6DGLczvto+A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=4MzuqnXuDWUKXF-DoV8A:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MCBTYWx0ZWRfX79fdOO6FT22a
 XBjjEcUZkjDEEQulyeSmelDPaBLMEZKyEFPlRDYc7TvkPN5qWxixhrH4NlxSVdMg5LZMYoAivNI
 zxVO17nIAIjmYXZezZRXaxW1wYe9htacRep/p34K7GTl/PRv+QRlqfiAtdbEUWvJ31vuiVBAqqw
 ux0TvPA7ju7RX40ZKl4e75aJVE3B+FUhAF/2spNKIFf4vTB9Nfym6ZwK5WZztTWxCi2ONta5g22
 ZvytY99X97/fR5Y2MbsYAtxRv7d6olhAb5ttsbiKtjpIkmlw6eOo9hTp4EaPi3FNHgnwGntkzVb
 /2yLDCBCH3N2Cy5DBGceHR9FYd5/3qVv4hfP+1XjAOCTZCkIOb4PCRJ7V3aHvv0q9QApjQ58G/l
 ri6AYbm1v9A3Hkfu3INwo3Kox73ftUuso/+1QwwJTMtTQo3LZsndzzCWfnWxOhb6jM2ew224hop
 3daSDc4a8PXKvG1f+ug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220050



On 12/22/2026 1:36 PM, Krzysztof Kozlowski wrote:
> On Mon, Dec 21, 2026 at 06:49:29PM +0530, Viken Dadhaniya wrote:
>> +properties:
>> +  compatible:
>> +    const: qcom,geni-i3c
>> +
>> +  reg:
>> +    items:
>> +      - description: SE (Serial Engine) register address space
>> +      - description: IBI controller (IBI_C) register address space
>> +
>> +  clocks:
>> +    maxItems: 1
>> +
>> +  interrupts-extended:
> 
> I don't get why correct binding is being changed that way.
> 
> Best regards,
> Krzysztof
> 

IBI_C initialization is required by QUPv3 GENI firmware for the I3C
address phase, including standalone SDR transfers. Without it, SDR does
not work.

Earlier revisions described these resources but did not initialize IBI_C;
v8 fixes that. interrupts-extended is needed because the SE IRQ uses GIC
while the IBI_C manager IRQ uses PDC.

Thanks,
Viken
