Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644711;
	b=VGctDAnhv7+TIgXMBRe0DAQNjvnpgSc0YbtEU3MvQgCUOQMvPoHpncntnasUbXpZmODu
	 w8QSoHrrF9qEQ2ktL3+oPOm7GuRpp77DKkdymodll0z04c/EbRCH6SeHtTpZEfcFOYOYP
	 8pvscPuxAme8/FoS8/ka0FOukt85Ng20rKYpwhRbiocNcM2jbVLh/PFQTpF21V/lEM0Vo
	 uKt/CHXXH4EZKgq5QY59NezlOo49HZaKfjE1vpI0J/F4QLiWl3YXawV2zu+rlEZ335L+e
	 36TIz3NSUBRBMtQmYp96RukibmPU47FnccNEf4GdRSI3UQnyzdVeJN9PtVQj0q0P/+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CItouOWh+qOMemCoF5jripb9r2oAsqaY3s1+b0QiaOg=;
	b=RZCcOJk4Qnz2p4F60K4c0CW63a8xlsaTNpMaM2UAcUq1IZRMITN4/zZqUYWauBtexSN5
	 Fe98+qxvJnXkzjfTsgtmai2LkgXBm2vtfVxhDyeH7RvqaTiWcm4fDA1OOf4vS7Cm7FVkN
	 C4tKKoiZQxuCa0ihmXS73NEVx4/MGS/rd15hursecV88FmF8XMTWssDYKm31zzv0TVxO1
	 YY2G4Q4HSlc5sRrpANTX+OtT+jeL8GZc9OaVN4Oi/As195jCscIrwx2Par14jsubWtJm+
	 GMjr12XVb0AWWw69fgVs87WDjVcSSvk5mE5KLKPVgxGZ7982ARetPndg8qxnR22pinA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SUIaB54U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="kH6Y3/YQ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F3E606C640
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 11:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F3E606C640
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SUIaB54U;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kH6Y3/YQ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AjPD13090600
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 11:58:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CItouOWh+qOMemCoF5jripb9r2oAsqaY3s1+b0QiaOg=; b=SUIaB54Uf6YBZ8GM
	Fdaf0eN+Quc9H+7I3fln3oiDot9CU9J0aQnpZgQXL8UhV0uWwDmwzxQx/XYi+4jP
	tysvYgOk4l7QoL50RAePr7TseR49fhT+s5BOV0CfRgeIxvIdivO9AHyHed/lOv7L
	/O4MBKRlIivhVarTigCU5VUUBqJHdcc8WvDt1gZqpDJfC7X+ocqhCooVaq/4lwjs
	FoEhc4oQoMlA9muHE2ikTgbjzBybVr/h7N4+8ILbv841HCahpCvr6/zl/pQoGlTy
	dyvzrFBEQrdW3zyZwNQIAUya90gpFEXZg3P7amzye+Sx44fsHz4XRAnU07feaZ8y
	IzNp7A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayg90r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 11:58:29 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55cbd8c22b1so6558151cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 03:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796644709; x=1797249509; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CItouOWh+qOMemCoF5jripb9r2oAsqaY3s1+b0QiaOg=;
        b=kH6Y3/YQg4X+GAJdbVYVPd2KR4YoKJX+V+Ljd+msx7Vt8XLKK2G4Feio9HxqSgfQ9X
         2RSqo3ijSvcTcgrYnh7P8IkvygBNu1kBcVKR2+qsghcS/LgBYzmtPMRbC765NQjLhLnl
         jkuYa6mPFuYE34pgwUsklyT+q3fyOg/FMnLZ930YjvckrIGTBXgsO1B2VW/FjwWfWwKX
         Q3poGAeQm0yI3lwRZXp+JfmDOo0DvpFOLVqNHmDwYGFG40jgKT/o85nYQgjDuFr82gHg
         F8nyyUysn7k2njbKRcovVa4bc2j1Ca0HEY8pLIWUUS5hlZs6/uZ/XZneHjVXRJ+ai/bI
         LmfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644709; x=1797249509;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CItouOWh+qOMemCoF5jripb9r2oAsqaY3s1+b0QiaOg=;
        b=vSlNFik5uGGLVU1Msk8J9SpDELYMKWdRBD/iYvqs62TUvFrVuOT3L0UHX4okpcdrRe
         T/WrqO9IRNpF1C8JsqSrNLQGZaPsm0FuEz8m/1GD6j7cTA+s0u+XRLpXkgpS0JGqE7rj
         V4BPNkJcOuj2gTKYFkJWlEsoMP0vUvYnP/5toqaoVqUrgacej+3bReZ2oxWXCW2cLdoS
         k8R3on6TdySdYRAt+Edz5kAxOo6n0EvKMUo3DAvD+FSzXIZ9e7gIR43dYqqTut2aWTJA
         KWMZO8gdOKJVjY15Vx9/bCLV2JN9oVo/3IH8ODr8KmccomN4XlKIeMINU7Rms3q/Gbfz
         Ihfw==
X-Forwarded-Encrypted: i=1; AL+hErGFrkVfd66gjcciEitWqwvjfjClKSQxxg4kR4kazlWNSGkeYvHOKA/zGQX5Y0wVD8uTw4SUfJOSXeeVG0Pt@vger.kernel.org
X-Gm-Message-State: APuU4Z8TVXVi0TO8AAVNH3XbGcoLSSwKGzsj2jVSfbX6LOWhyQGAQRG6
	3rkyvXw9u54t31PIsMkqjEPG15N6KDb1artKosvqJti5++yAEc8eQAu7OzGC8wZrXbXXaSMEpNj
	RWpmoIHselnGmilg9pVqE9FGu04s36sT8HJo/wpLLjRV+rAtsfrZ+l2wNjr4SrFthE3bz
X-Gm-Gg: AZFdTZd3/CpTgVCkn/SoW3/3cbzDD5lhe2onOFd26OmHWnMvAbJ0O5DuCMduuk4hQmY
	2YY5C7m+UhWbTomKBN0a2VUWwOrqrC4eg3Q89Xg5nWQ0DAd7xTdAV7hDpsTre2ga73TpVD+T6VC
	z15Gn04gN1/gr94HFz3gFJ4hvGguwJd3zB2gmKBNyGAlgKwxGQm4c1V0GKtDJpjcI87OpsDYEOS
	KgBj95lyr6uW4XEc8gNDUcAI1NQI6Eq/nz4VIPlneH/USeXxyw7OGGNrtrnYEosaojoOF47nBg9
	5MefCEReOSx9imH62BsHHT6LWE8F6//2CZs1wwdT0920/qEqdHsnx3nsj3gsArVn177SYgGYY6f
	b0kemXOl4gnbZQkFVJmvRLlfCPRl+b3Pq8nzNCxMkwB10gDp90ABErWGDSqI+bvwqc3Wghg==
X-Received: by 2002:ac8:750c:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e45ebb3a4mr121214891cf.0.1796644709265;
        Mon, 07 Dec 2026 03:58:29 -0800 (PST)
X-Received: by 2002:ac8:750c:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e45ebb3a4mr121214701cf.0.1796644708834;
        Mon, 07 Dec 2026 03:58:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe4570sm3101565a12.20.2026.12.07.03.58.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:58:27 -0800 (PST)
Message-ID: <3bd9d837-8648-4b0a-be11-9e5e36327e7e@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:58:23 +0100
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
Subject: Re: [PATCH v6 0/2] arm64: dts: qcom: Add HP OmniBook X 16-cp1
To: Jeff Roach <jeff.roach0@gmail.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261203192550.1426401-1-jeff.roach0@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203192550.1426401-1-jeff.roach0@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfXyAoXtvbgpsRP
 8Y/Y8H4Z9w15EIlpClzm6FyQkOQO6F/1PMPQLbeSePvpKCVaZIeZo82x0FAc5QgaemsmhkD1C82
 eSUWKDAhhHs6zHvHHk0TKlZ7IJje9Wkvwp+AXEazqYWXAUQJyJhJEf4/rE1+O50As+NZrB4JPSq
 JVDnNEEnMz8AqHV9wZI7Wvu/fWembIvdX/93ISpGOMI/mO6Sasm+pveGKWCP7pc1xuUzHuWpQW4
 rGEpPqSz2vtUs+sqA+pIL4fGgO7QxZfquBQbK68oQdCS21+zi1TwOuppqz1sOfj3z1qtTkCc9t1
 HK6nD82nqsFG9z/BnX/uPC9JmapsWOfnAUWHY4l7SammO7U1GH/+GT/M9ufLbZiY5yGSVj9jYtf
 r0Y0qvW6pkiz0E99Qv8Ehd7fpMp+XCSF4SUFlSQJJVJ3+ky3Jb9GXfdhIZDQgIMX2MeQvh546qW
 IoCVjov1R2VxrslbZIA==
X-Proofpoint-GUID: Xyx5em4jJ9ik0co7Xa8DHMtsZiHGeP2e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX0EK2CG2jqcH+
 hRRDZ+8bu6VEfvC2CRCAZAQtDw83wdAHoYKtWht1bFnrPllkg8VfNwLRHoYSfSuI2yYfh/P4c7/
 qKfjczbg6k1Zr3IYt8B6HEHKrQFPOBg=
X-Proofpoint-ORIG-GUID: Xyx5em4jJ9ik0co7Xa8DHMtsZiHGeP2e
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b169f65 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=IppSGYRw90OrKKQOemgA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070036

On 12/3/26 8:25 PM, Jeff Roach wrote:
> This adds a device tree for the HP OmniBook X 16-cp1 (board 8F46), a 16"
> laptop with the 12-core Snapdragon X2 Elite (Mahua).
> 
> Tested with Ubuntu's 7.3-based linux-qcom-x1e
> kernel. Everything listed in patch 2 works there, including suspend
> (s2idle).
> 
> Notes:
> - DisplayPort at HBR2 needs "phy: qualcomm: qmp-combo: update DP PHY PLL
>   programming on Glymur" v6 [1] (tested with v5). Without it the stream
>   runs at half rate and the monitor shows no picture. With it, about 1 in
>   4 plug-ins still gives no picture; replugging fixes it.
> - The GPU is enabled as in mahua.dtsi. Tested with the msm driver
>   patch from "drm/msm: Mahua GPU support" [2].
> - Audio needs a topology and UCM config for the "HP-OmniBook-X16" model,
>   which are not upstream yet. The headphone jack (SDCA) is not described.
> 
> This series was written with the help of an AI coding assistant
> (Claude): the device tree started from glymur-hp-elitebook-x-g2q.dts and
> the laptop's ACPI tables. I went through the regulators against the
> ACPI power votes for v3. I reviewed it and tested it on the laptop.
> 
> Earlier bring-up report: [3]
> 
> Changes in v6:
> - Drop the data-lanes override and the mode-switch/orientation-switch
>   deletes from usb_2_qmpphy, plain status = "okay" is enough. Tested:
>   USB-A still runs at 5 Gbps, also after replug and suspend (Konrad)
> - Keep dr_mode = "host" on &usb_2, nothing sets a USB role on the USB-A
>   port (not tested without it)

Could you please test it given the line above you mentioned you have
a way to do so?

Konrad
