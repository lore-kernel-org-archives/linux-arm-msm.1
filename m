Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504791;
	b=NVysGx88XQiYv7Wff8hMg1OGJ7gTTa54Ik/Okzit+BbHyEO6fN6M/gyMLS6p8hDGEBVa
	 12MBsbRI/JBDuxVW1dUeqdgoMIWr3gWmW5nVsi6g4vwGuz2yppN2bCpIs8D5PMtOWYFac
	 C3VrlEhhhBaB6tqeTXWbKOtzqM6RFLmtTf/kfswkUVJUxiSviDp/QFsVl/dX3yDidkoxI
	 mn3Y6IDtiFsf5meOW2t9ZeKVRDfsrE+u5130ob0PlWJSqpSsN184qbWiMtIMhj3Oj5XLX
	 1+/K3bs6qGIZFrvJQxOUfB9S2kt0SCwrGXrdW+5IIQ5WOyy9C/APZADXzAEIzaNN3ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=anXKbIc2sL3nhj3SwJBld32tS5DrHcec5H7YHf6aJQY=;
	b=fiaIZbqcaAvLQ/3oQQFQdKuDnMJBm4dLP3PgarH4IlInqTm5r9NM9EalN1HoZBZKoek2
	 dO3B+qLGeUKhWNHtolHmPHGqZD22q9URDm6Hf4bVQmiq7wQm0TNRTIFVkIVh72QueIL7N
	 fj/FeMmpS7cmHRTpVcNaFRmXDX2KWC3IeFxzEQ47ZBA9a7d6FnV2P5GookgPKsZb1gbGh
	 N+VUA0+b8DRKuMJKDNdThSfgoDTlJdQCQQh+TgwiYYFa+WmvYPKPIPrVonCoeGl62UquG
	 /RGtpgAb5RtYdDYPHqh/UAFCmDTBt6OuEu7HMRG1DyNffCWJCb7NBfEU7untwTexPEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ki6PDFyN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X9IIpHvt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2281606A32E
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2281606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ki6PDFyN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X9IIpHvt
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoer11855889
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:53:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	anXKbIc2sL3nhj3SwJBld32tS5DrHcec5H7YHf6aJQY=; b=Ki6PDFyNkWF0LLb6
	fD2ugdOsOW9puUdQbZ/nxnd9G5cFOrSLcsHkF+MsbCguCxGwbADZpaKT75zIWOaz
	ko4MFZxov1GMERR4150qkVGZi38fjtVtpVnKPLaKrneY1GEYU7Eh7m65GPraHNJg
	tiANYt0TL9zu5xfqtzvhh3vhvFNempWANozoiLohL/qWm/2NxOw8THy57cZaSjbI
	nG9dhRUkdwAHEfsgrUDp2JPIHRAqQ6/4gtG7nrZzJVuyAyYODLNkqTRSL2CiQGB1
	SONmYX8CKZEiDc/x4r0ymNygrH2gw3vlvUwF7wxVUF4uuVg6XHaXDaZtLRDEscn+
	cwDMmw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxs89p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:53:09 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so1255901cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504789; x=1798109589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=anXKbIc2sL3nhj3SwJBld32tS5DrHcec5H7YHf6aJQY=;
        b=X9IIpHvtwfg2fxplHLM+cLyWL+g8nAOzVyt0erGLslTOiLBv3d6eIKwZsoz8Zd7MJn
         QN20rlaSsbDp3ICNSsZ8vKFDsVVc0kY4Kf5TaW7G9MkPGMc2uOe4ow5Jr710FqRaZGpI
         Lr+N69xGA/y1edXV4B68GNxQmXAgB/n+P/YPbRgr5C0jbNjOQZJvrzzYz3Pfx8PdV1v6
         mzFoIVgvIPAX/3AT9CbOmS7Y1wkdAUfIDrDrwqojoHf+biwwqBMEEUAp3nyjQU346pbT
         ji7sNlhc+rHMm0rRSXMVA/OboGYxs1ZzIG6fuNYwdrPpu+618ufuoKw2w/S8vMflQHVG
         1g9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504789; x=1798109589;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=anXKbIc2sL3nhj3SwJBld32tS5DrHcec5H7YHf6aJQY=;
        b=yoMtfBlW08mrpmWBHhsG3oKFQSOhwsG1FQqk5YitZcLL5za74T0JYrwbusDhXfZlDS
         B7jAaXJ9Qs8E6oXz6Vz4ekldP1epg9vZ5W3qCy6qi/Lo7Ajx5l7pyXyqVZT9IgJ46Pl3
         iji2SwXjpRe+NWti1bzY4xib7vkTVECTaLMUGA6Lb9Pm7uPmdb6dDnn/HELC0oEoVb+S
         Qkamm9SnwaA01X4DCsBHRLe1prIdYaI/w/W1vCxe56N4IGXvEn3DkjIMJz6GXAj7vTcN
         oDKyyWqZz2uIX4Qd3wgLf6NXkok5c9uccoEAqOxlywHpDTq/Ba/ouzIfnACBH2B/dniw
         tyoQ==
X-Forwarded-Encrypted: i=1; AL+hErGdHdJUito2cjHZhtIxsD1smnAX8lHPeYlIumt/t/SONvFW9/TD9mJSLDQGtTdyWsKV46b2R0/mI6uts2n9@vger.kernel.org
X-Gm-Message-State: AB4q+uHe6DfJOP724W6B56IjCjmICTQvInB8Rx8EnQfgQ4n8cCWDgKFP
	7auiJiPGgKumnrOxYt36yZspYsCg1/QiAIxWFaLiUfEZMvjjHNT+1Ic9DEXRcBTu+Pmas/fgmfP
	05vEOJqJYazzlPHuxIr3u2Dw3rgoKgTF9Ct/HYZUlVKoimhnOeXwdV8KebuPM1MVFCtlO
X-Gm-Gg: AZFdTZfroEMMh3aW2QPmbYteD5tPDhwlc6p94Va9395zR/Mw7KyJOZvC9Be1wBzZ16R
	TbH2m+LEcX/PlMzy/o555fGU3DR9MXKqO0wHxRrVlcTLn/Hltg1dIZgzRLbkO2xKbuFmYSijtq/
	PX4hMI0BO6ODRe/FWyNZgF6hDk4WZMdp5jG4bKAlVm9napfe6Vj+7PHHj8t/XWVM+2ozAP+jKk3
	2nGGDV9aLBTGLO1j+48JdG9ZZO1qPOQNPljsi1XyCbyi1uUYAUDhsosO4s4lRMja3pEqWjlcil5
	h3P7niMwd5YUozx6z7Tf+dfYVbMM6XwO3+7ioKp3YbnwY9NIlJ0/VKlF1raNty5KL4Du4v54omB
	EP8LpS4MfAF/oKI14Wr+QJsRFeaZLYMTOqqeTqz1DcRqT13RMqAcDEOu7Kt4BTHGBXDlND9fLzL
	yMLGmYYg==
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr27547861cf.0.1797504788885;
        Thu, 17 Dec 2026 02:53:08 -0800 (PST)
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr27547291cf.0.1797504788165;
        Thu, 17 Dec 2026 02:53:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef6cbfsm158341366b.80.2026.12.17.02.53.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:53:07 -0800 (PST)
Message-ID: <8b5d530d-8600-4fa8-a1ed-56c48fd231fc@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:53:05 +0100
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
Subject: Re: [BUG] arm64: SMCCC v1.1 register clobbering on Qualcomm Glymur
To: Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>
Cc: Troels Vognbjerg <hekatombe@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <CAPMyOuAcfkwkmUfBui8V52ySTkmC_xFxGWpum7D_c=6c_TtMpQ@mail.gmail.com>
 <ayKphRtVkbZn13tj@J2N7QTR9R3.cambridge.arm.com>
 <864icduley.wl-maz@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <864icduley.wl-maz@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23bf15 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=7CQSdrXTAAAA:8 a=ki0bxtpz4DEw9ZCaJPAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: jTNtrjDN1PevCY2X1JPTmhavoPJcQkAM
X-Proofpoint-GUID: jTNtrjDN1PevCY2X1JPTmhavoPJcQkAM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXxzSZfv6Xeu8Q
 NMDa0sgZXh5DXBjFqMHP6/0RM8+W1MJ1XnlrcM8pFS2glmCRctZMKUTVad00vI2qC9EDf5MtUu5
 GDEDrimB5l8N07iIR3Wpjb1KP+uIw992XgDsVgVRyMwNscMkYfmwHwf7eY7w+mWmBcEWeJbOJqE
 VxfhGENiFulR7hZUHc+MAvvD8v3E7veplw1on3B8vVDGq6eqb99Sf+M+5s81j1wPp22x6G8p515
 A8MNVIHZShVr0E9EKiUxNSK1Okfc+/ZG0pzrrM16iuVNWDhcjyRH5Y6+iraKpezy2PmwLaZ96oY
 mmMUx8y2O5nXLIhexs8WDeQwTmGv7RpmKC/AcQsxKG2IuDcPUHKBZXhPvdHoILRsb+Tcy5ZTV2H
 pvMuFm4sK6BPhDQZPOiWIa9/3z25+/bpzOIqHwJrwx3WEYVTpGolZzjTCTUq8TkMp9b3/zFH4Fu
 hHlgsYTOtxNVrceOJbg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXxfnaLN81OW+L
 2UK2aH0OB0qLX+x0CtRBakf0gHA3WewvN7FZkXhPdyTPeayqnaQXPIY5fIMu6rGM0D05uQTREhW
 1z8nem9+Kx97nJHLRZtZl7YyiJQCrMU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170042

On 12/16/26 7:31 PM, Marc Zyngier wrote:
> On Wed, 16 Dec 2026 15:08:53 +0000,
> Mark Rutland <mark.rutland@arm.com> wrote:
>>
>> On Sun, Dec 13, 2026 at 12:55:32PM +0100, Troels Vognbjerg wrote:
>>> Hi,
>>
>> Hi,
>>
>>> While testing a KASAN-enabled kernel on ASUS Zenbook A14 (UX3407NA,
>>> Qualcomm Glymur, BIOS 316), I encountered an early boot panic in
>>> arm_smccc_hypervisor_has_uuid().
>>> As far as I can tell this is caused by Glymur firmware clobbering the
>>> x4 register during the SMC call.
>>> Changing arm_smccc_hypervisor_has_uuid to explicitly declare x4–x17
>>> as potentially clobbered by the SMC call made the kernel bootable again.
>>> However the system still struggles with odd lockups and spontaneous resets
>>> that I haven't been able to pin down the reason for.
>>>
>>> The panic message:
>>> [    0.000000] KernelAddressSanitizer initialized (generic)
>>> [    0.000000] psci: probing for conduit method from DT.
>>> [    0.000000] psci: PSCIv1.1 detected in firmware.
>>> [    0.000000] psci: Using standard PSCI v0.2 function IDs
>>> [    0.000000] psci: MIGRATE_INFO_TYPE not supported.
>>> [    0.000000] psci: SMC Calling Convention v1.1
>>
>> Given FW rports it implements SMCCCv1.1, this is a clear FW bug, and
>> presumably it might be clobbering registers across other SMCCC calls.
>>
>> From SMCCCv1.1 onwards, registers r4 to r17 must be preserved unless
>> they contain results. The SMCCC spec is pretty clear about that. See
>> section 2.6 ("SMC32/HVC32 argument passing"), and section 2.7
>> ("SMC64/HVC64 argument pass") in DEN0028:
>>
>>   https://support.arm.com/documentation/den0028/hb/
>>
>> Is there any way to report this bug to Qualcomm?
> 
> The Cc list has at 3 QC employees...
> 
> FWIW, the QN10 (same SoC, same manufacturer) seems to suffer from
> something similar, as enabling KASAN results in a non-booting machine
> (I don't have a serial console on this box, unfortunately, so no way
> to capture a ).
> 
> Also, given that this stuff relies on firmware interfaces for power
> management, random clobbering of registers is likely to be fatal.

I tried getting some eyes on this. Let's see.

Konrad
