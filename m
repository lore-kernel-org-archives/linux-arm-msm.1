Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988255;
	b=cjLfGtrkHh1EWCvwjwzX9C+W5tHy4Ffd2Hcf+p5t+yWN2rSVUx2aofxj+kOFIR6HLfUb
	 5d+t2Jot2uT/4Fco2UysSP1ULa2ow9jXOsbqqeAaogn5sNZ5dY2R3wBCJMRqOk0o2ats7
	 vxGyfj3n5AKa7xhBJM14qLhsJxNekSwcJ0/dx+O2HoX3Xe+uduc34tfnqbQ1chUD/2V6O
	 3QjDYW9p6mkGVMzKwZdiFZmVyTjM8e4dQoLfO0XVVfnSbe0BdV3DCzejt1ecHQ2IqMl9o
	 EHl0Rc8vJBgzO8Mli72XF4JAHttHt9rZ758dO9ndm2Hc6gVCVTCZ1v5lR48Y955DEQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988255;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NFaCaE40doOEgZ0AKoO+BYnTsl2b7yCa48RoF3H2Zw4=;
	b=E5Als5H7R6FlV1uGdRdJ0yB2jDEBCsmX+17/la/3IBCCbJWsmGy+MzuPpnYSOsG4BnYY
	 jTU4SiyBrxIETu3YLjYFqrJIX12kMZj5CDsMQQlwrHo3PR4aZgBr23MtqCEZhELjX17fj
	 NONGkf+ORgWWoJRw5pzEiRnk3XvhZMM/Bb9UtbM6wOImg1i9xcslkxh8V6ppDb3PKbEqH
	 f6r7vrGc17Lztub6NMDK5ro4GKs6uDtxn43Tz4EEuLMKp5NIUjzywvyUihbG19MrusU3M
	 O8WJUNe63nEXM2VAxItwsVWSw6HfL4r87+Sqf+NMLywI7A9C7bm6JrGG0a17xuPJ6kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZNomY67L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SNrV26VX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0AA606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E0AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZNomY67L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SNrV26VX
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5vS1483852
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:24:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NFaCaE40doOEgZ0AKoO+BYnTsl2b7yCa48RoF3H2Zw4=; b=ZNomY67LAVf88NQP
	gDyV9/5Qy2DgPR/HKvo5tu7MZyiMsHqrvzLYFk8zWiHgDPEXlwSOQFqmJhA9iRWD
	5Er/SMOqpZMERLOyt14PSA4Y5T+E+S6mpjcl7b00SHZljsxBGZJfCEw+3fhbptIx
	fPGJafYcJGIxtNoUrmZNJpQXMdgSyrIKQqTGDLv7gCEoadxesLzKafVsQ8uFFGqr
	OKAzfC2GyztoTpjIdXEix9Jy6R3p7aeJ8b5+QxANKAE0a0TZPO9CBp2sW/BYn7dL
	NT02jMTQIL/SOiCS7hdLtBbHDll4ZjjDw4DW5aPIAfPBS3okmF/rncXh/vDoH5YD
	vuFnKA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukh2hy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:24:14 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-550b1b21674so2275331cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 03:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796988253; x=1797593053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NFaCaE40doOEgZ0AKoO+BYnTsl2b7yCa48RoF3H2Zw4=;
        b=SNrV26VX4zxL0hKCrDwu3qozrfHaPRxa0Uym4G2J+jXOV0oky823HTD/M5oUbwxquY
         rqYvGoEDnumn4xH5qMO0D7VY0FK/zNa8bhetQy4qFwNuZsskwQS4LY85pyPzPJvkMzHT
         zIn/efav6afuvbwwnn8ggx9wMWNQTKpZVIWloDw7OTXr4s18+bHapTRlGma9t9hDy1lw
         ecOVObTWDEiReV7De+7tu2tIFmE5zJPseYKOUz3VAGDgYACiQ+xH4G+dvWhxP+cPTFJ2
         oVhAq+AqV6jPyeLNo49LcPwT4hPhczAcXFqjNLqlPOs7LQdPc4ONv+BnpMbHCJ7Ze6oK
         s/Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988253; x=1797593053;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NFaCaE40doOEgZ0AKoO+BYnTsl2b7yCa48RoF3H2Zw4=;
        b=YWIx4G3mk/2ybkXXLyBtAqWAIoLt0j0AnK/4eB1juCD+3IGMmNdhIJYJQe5jV9PNbP
         XT+2E5SBFvuYhiIeVfKAjzQGWJ6JD46JPcbU8+273CwLwtLTQbFZJdiJf8///Xh2IDS2
         bZifGPDW42UJC8YWAcOOTN9lPoDx4WFqKC/8miY+T/fUCsvCw3Cb2efC+EAgYerPUjv7
         kSCQM5+T3Hdxh0hKGYyT7a9NrJMLaG71RrJ92c2a2HLAGTMgLdmhppBjF+oXaUq28iNh
         r/1JJZZbaxRt2rBf/fYLcM7yYurNqJB8SNFVwSsdRVqt+7hi8E9B9AgaWrdbTSnSkDBr
         Je1Q==
X-Forwarded-Encrypted: i=1; AL+hErE80p8u2CBIFAq6ELeGl1bWosHNFDWl/rDZo3DlCCA1EtV4StyuTo5JIdKeZpV0lYTfW2PiXvJew/T1pm8n@vger.kernel.org
X-Gm-Message-State: APuU4Z8QNqkpdMbGObDEQyfwMqfgy8llIICaTH/H+Tqb4HcKmUo3pSP0
	kmRGF4whoH0ZLC0K+Vu3A1kgY8DQmIcMhYb6klfHcKtBu3kp2kA0OXRXgV34vAVVcoCdgSjt9gU
	/Uo4dS1vgBuAwF4Kdt6bCrTpc6KLTKVWhbEIYCnxxV5Lc/vxVHOI+b0oM3wctcqVkR2Nj
X-Gm-Gg: AZFdTZc/jgIX5fSNnLjlVhggWxXBIDW4xfNuFVRPFOqyKYSBjApgOyJhEPbqAb21zqP
	yGd6kZGHqKPpg6iS7fzfMKyn/ae6G7GdKhiiDcYIAhmiV7vNxcOTbVPD2pRPtZFuI5wJ+1n0m/6
	J5GH7Eja0FJoKNjeVa1iIWWPtklLVMlpdEYjX9Iu/x7tlkiUcSi70iiIhRZBQZ4OlrflRH36Mga
	2hc+FOzdUvDdGvX7DtMpX1rCCN3X77AMSwYtbCA60X0etft1K4ZJE4i3xCIo5sCsQJ6681qXTq8
	PKRZHBqbMimOWTcecANEei3f12oZI0pLNoI1ZnetpG2/I6aAazX0UL1sYYVs5NC2anqgetK/Fed
	7ZzwJ1FLSG/J1ldJkQSoknFTy3a8wWvkolCCU6CZIrUX7ka0MWqwqJER5T4fS05WJNMC4Qlc=
X-Received: by 2002:a05:622a:681a:10b0:55d:36b1:9291 with SMTP id d75a77b69052e-55e98f760b1mr39299791cf.0.1796988253205;
        Fri, 11 Dec 2026 03:24:13 -0800 (PST)
X-Received: by 2002:a05:622a:681a:10b0:55d:36b1:9291 with SMTP id d75a77b69052e-55e98f760b1mr39299491cf.0.1796988252726;
        Fri, 11 Dec 2026 03:24:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aae9e9sm67891466b.57.2026.12.11.03.24.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:24:11 -0800 (PST)
Message-ID: <86e0a74e-4c04-4685-8d87-42742560ba4d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:24:10 +0100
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
Subject: Re: qcom_smbx: APSD reruns keep the charger type detection from
 finishing
To: Andrey Derkach <gabin278@gmail.com>,
        Casey Connolly <casey.connolly@linaro.org>,
        Sebastian Reichel <sre@kernel.org>
Cc: David Heidelberg <david@ixit.cz>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261211003057.668785-1-gabin278@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211003057.668785-1-gabin278@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: JnZjXpPNUuxHyCvrEqCwpM4sqGOHd3sp
X-Proofpoint-ORIG-GUID: JnZjXpPNUuxHyCvrEqCwpM4sqGOHd3sp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfXz0N2UNs7jSoG
 fH06/IX/HS+q0v98TTNLm6McVfW1Lc900q37+G0C/f1AfF+5iYTfWwSvovcfd83OvUoRAuz2qr3
 O9jkQo3tCN3PBKBArS29vQoKKWYMKsXhNpRM+1+4/JSDUTqQewlibZi2cHNDBGxrkkK53e1YU/j
 0q5qrQnecDKMNGCrAnNkwC3hw3CB7V0Dxqj1zTuOVhm7qfhFKwH9O0TiEAQwQahmhg8H4cgzpQU
 A3LMA4IXx3QnN57ybCOih2aGhxphCZdF6x3I/tZqu6hiWSzVNH3sYzguJAAGc5Uu7Ojm6bx9Bax
 Knx1kPDGP/aoJao9/nhPOBDd7ANXvBn3uC/knt0TPxNzhB8fY2xTkE60MmknjPu8grQBMDRX800
 ztpnnDcgsQz9yl6pjzs8TFBH+sX0EybjKsjJ2aGgcjUHZAEEdQbJuDxFfhK7kIM5NIu4hdo3/6c
 MYGbSxzg+upM+tJ8viw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfXxzU0qUwzSiM4
 oJJH7kGsoObfvZGa5Oom5J2IUHNlu8sT81Je5PHtJpCJfxQ80KUZvnsXQyOdq105nE/w/2r0/xf
 BClMjekJ+0rlAgu8iDNCGx1QoELs4xw=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bdd5e cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=ykuZrFIUkL6_njbmE3AA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110045

On 12/11/26 1:30 AM, Andrey Derkach wrote:
> Hi,
> 
> On a PM660 (Xiaomi Mi 9 SE, SDM712) connected to a PC, qcom_smbx can
> rerun APSD every 1.3 s indefinitely: usb_type returns -EAGAIN and the
> input current limit is never set from the charger type.
> 
> When smb_status_change_work() finds APSD not done (three reads 100 ms
> apart), it sets APSD_RERUN_BIT and schedules itself again a second
> later, rerunning each time. A rerun starts the detection over, and on a
> PC port the detection takes about 1.4 s, longer than the 1.3 s between
> two reruns. So once the work runs while a detection is under way, the
> detection never finishes. I logged one rerun every 1.34 s with
> APSD_STATUS at 0x00, and usb_type still returned -EAGAIN 20 minutes
> after boot.
> 
> I hit it while testing David's PM660 Type-C RFC [1]. TCPM's port reset
> at registration opens CC for about a second, the PM660 starts its
> detection over when CC comes back (APSD_START_ON_CC is set here), and
> in my setup the charger probed in that window: it takes the Type-C
> port's power supply as its supplier, so it probes after the port. Any
> run of the status work during a detection should do the same.

Please keep such reports as replies to a specific patchset in that
case

Konrad
