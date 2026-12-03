Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301427;
	b=OZAVygbnqeGBs26Nn0ZPTAWTpZbhyei8ARlZsiGdrHQVl7U7hlR1hYE3SfFheTafpFDG
	 0V76Lh5PufiYOloSsuqcKeMthdAVO/cz0TCl4hqOmQQ4tsLysXHYUxPW0ure8X29NWJ0K
	 Nh6W9XIhlG1lnwXel2+2TUgc8nvHoMK1sK5WCFsPx8KU+hHtr2P1DiwMubyUe6JDRIdN1
	 GPFIX2Y+xgf7rx3WfCJZIfHFG54ZHthViSABQP7dLt5WyiM9yZJHXuhk3LVgvBpWXqJJr
	 GDCvfmqcuWoY+SCApDnUQEQtTFDV9UPQZ2MyLboYooPwkRPu9694kP5GwZEOLVBqiqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301427;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KFAj8nDJ0TMPORC4j7hz/7WSgnR+3O22VMLTYvHM6CY=;
	b=jInhLgowypg/nwusiINk/dWSEWAB3puqMhvEVnsPsr7s17z997GBE65b2LOH+6fIfshy
	 flY6wWnl7z2sRajOwTDiSwk7ihCpE+Z2Bi6fSE5ftzCzMJTBI1dDBkz1lR6zZ0Vx875OY
	 pXMhsYyNp5CS+wDhggxJ3qTxGuo5UmdYJRLN5gAZE2lMKekLorn6nXDQELx+43cCtStwq
	 5EzspEz27PWntL2EZk2FMOFHcD+GmTYvLQzXruk/7/V9opANx0h9UVWrcjYOHaQW+j9OB
	 nk8yn9M4TDC94c6tQYu/K7zwozH4VIiWREyX/ar51yFFiKik0WmVEIUHvC+HwteY/xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SPCHnF+m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EcqDW0WO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D45C606A334
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D45C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SPCHnF+m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EcqDW0WO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG7EP1873630
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 12:37:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KFAj8nDJ0TMPORC4j7hz/7WSgnR+3O22VMLTYvHM6CY=; b=SPCHnF+mYYJSzR0A
	HJO6EXsZGVGNuC3wHYwbQPuKul3FWVqEhVZrhYbx2Ce3RDGQ1azsk/dXiOvWqSZY
	Ms8JJjD2wr0yNKLeZqNqD8tGixPNJ1PcVqRbWvic3D6pH15tiYnHFZ3k6e5JUvim
	XCbF8L3aAYweUbjCENF00flHTnj+HnEBcGCtewpZj37O4PEav90dAYffs1UOBj9X
	Z6XPPh1PSvtnpfLuLlYpRkuzDgxcaCfnFHfcYUR9ft+TZTpwuOVPGkR3oJqLThCc
	ERsHTLANatXvZvxS2glzqf6KeZYgSKB/lPtOlHvzFwqVeyWA2142VkpiVcle00X9
	LtRZWA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f29fdw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:37:06 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495a4540f2so112066585a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796301425; x=1796906225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KFAj8nDJ0TMPORC4j7hz/7WSgnR+3O22VMLTYvHM6CY=;
        b=EcqDW0WOV7d4Y9MbZMCxt9ZrWFUMcGTIWF0UfIpzVsZiPGir/2M2UnoB5sgv+eG8ih
         MYzRlfVU8Vpohr1A2Jt8/tAuLdisgW+wozJ8zEIFFj0wd9px/lI+sW0AO73BzLj8lT3c
         vKy+OYypyhGM6/+fkCBA89S3wf9ulsAZRAgTFugR3nrI66vOkb6272d47aQjYAnhH7vU
         w5l5cMcaxQoDhxj7w7EkwymzlaU73LGMfygEWc9QhlxzBqvFpHa85FwPxvCRAla0B+pA
         d+2s5Em9DR32rbE4Qa/pXOiBAa56fD5xdQqP6AOdy+eAbfbUcZPdbm0IGw+pQXFJIa4L
         lvIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301425; x=1796906225;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KFAj8nDJ0TMPORC4j7hz/7WSgnR+3O22VMLTYvHM6CY=;
        b=wQTRqwnQyDKoPY0FpYPSFVCo1jETiJYXWrlStMfcRmd34UV+iVKGax0J05+NTMsHuu
         +RUiOYGEKjAmCOTUjMHEaGlkhdd0s51bn6ccpROFXu83T2vJLgecnW8foxKSt0T8G1T2
         W3B4EcUrIh4+FV22UQrS8ONDlrv3QFv8Rm8GBnTg8HEyLGNOW4aXE/+HooakNwLoCUid
         NSBAQQWdrxojWNYhpy4lu5lmjuEaDsclf37XXHOBkjMUbvaLHUaSdPb3Q4bybN6vRkoW
         fysqiBh0zZfdePlgK9v5rjoxWeozjeYeOLF0mwPB79jjnMXZtM0UJEYUmjGXZUnHtvm6
         npjA==
X-Gm-Message-State: APuU4Z89DS403ERv0fB6/A2FeHw1XU9iEtShFLKv/MKe5qZU5ENIHoJy
	ANn61IxXoRolJJ5Rfxl05NU+nhtAhq+asfXhNytbYVImqpIhGkwAVPUHi8diPiuowm4EnNxdzud
	abS3v7n1RLId4aTiFEcuLD6fwKeFFvpqvlJvMlGE0iyF5gHnntVmkUgnI8WvfZ2ENMPf4
X-Gm-Gg: AZFdTZc/fjodYeefFxdwKQGGRRhpVVAA1cXbFOpdMEV/XZsGdZQz5ACN3ZJvfGAQBDD
	sdK0xGJMJR7Af5DRYkhtOTg51Bb+iERoOYhujodMBXbHcxM75M05DmbEtt/y9kN7bcDdLPylD2b
	noBX75cMTP6zsdEJHIZ83rLXZomwWHj6+uK7fBUBuQTF8YpE2p0Z5NueUTwh4eLXIVefej/Yf5o
	EJ0spu+CgbqhfqaVrABIIZXqs187V9nHyjXtYGDCWAV35RzvuBM1yROr71r/C9LJc9Ypq6HI9VG
	NATcRv5haEtMJZ14GWKcb2A+jQq14Wf4UnR1M5uPXukp91NF3T3938KBUvqL1TVJIHtBydj43FJ
	3V7DhoUqBt7K+VgsKLZ+teP4mi8Fwy/8suF4vWxTgwKAq0NlolpGyrZ/BHL74oW0UBf59Fg==
X-Received: by 2002:a05:620a:318a:b0:949:7a4f:1604 with SMTP id af79cd13be357-94a747037acmr313603085a.5.1796301425270;
        Thu, 03 Dec 2026 04:37:05 -0800 (PST)
X-Received: by 2002:a05:620a:318a:b0:949:7a4f:1604 with SMTP id af79cd13be357-94a747037acmr313596885a.5.1796301424776;
        Thu, 03 Dec 2026 04:37:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae67bd3sm1444823066b.27.2026.12.03.04.37.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:37:04 -0800 (PST)
Message-ID: <d7ac05c5-2dfd-4181-8872-182a910ad368@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:37:01 +0100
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
Subject: Re: [PATCH net-next v2 2/3] net: ipa: add IPA v4.1 register
 definitions
To: robertijtsma@gmail.com, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Alex Elder <elder@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
 <20261126-qcom-ipa-sc8180x-v2-2-89eba621da95@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-qcom-ipa-sc8180x-v2-2-89eba621da95@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MCBTYWx0ZWRfXz7WRWdKInJQl
 I4zmz1kz5utCWTqHaUf1zPFRHU9D4Zd3QCSEyK2ZWvEmKDgLcQX/y9V5MQry5BoexrlHtBAVVGu
 dLl7I7JUF30L1c4crLkyEiaNju8yyfyquC0F7lH/4wQvWobdBC64wwSUz74rm2iubse+C8dOrkh
 /RQCLLDSdsckQPxOGzu+Nmo+IObwCI1AFQXJpF/uYO95Jez2LEoroBXEB1UH1EEzkC9R+Yfcp2E
 nm8+J3vtPtWKeq3lO9Hl6C+LtJ4rWDwCM6yVDXiCcpuMsj8Cf2cMySn8mii4rgE1ZxWRZnIhTaK
 Zq1MOYKnhiBqSmToWZWvJmUFmE9ZjmQDKvTyXQw2UnxcqfJc9NSIzBP/gn8wqN/npQZOWVVDjWK
 QotFGTcaWBr3Za4gxnDAeSQ9ymqKofzwmx9+q76g2ypOLQ0uNuIx2Qu50Bn1gU1etEybXkSKYUN
 5wX2snTpsAPRkX9dHxA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MCBTYWx0ZWRfX3ZfmjDj1om+1
 SQURv35/Nm/TQp3ueUneS8RpXHRoBDcky79cSFi95FHJC6vUhSVXyoxqpftvkRdo94edhTUN6hi
 yIwYK/mvpicfxffRrfsDhO4tMj1DqBo=
X-Proofpoint-ORIG-GUID: nhRpTqnCEiFMfqu-YBNBZjpB6YcLLfal
X-Proofpoint-GUID: nhRpTqnCEiFMfqu-YBNBZjpB6YcLLfal
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b116272 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=CJwFIsqYXYCRT-2xNzIA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030050

On 11/26/26 9:14 AM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the IPA v4.1 register table (ipa_regs_v4_1) and map IPA_VERSION_4_1
> to gsi_regs_v4_0 so SC8180X IPA v4.1 hardware can be driven by the
> Qualcomm IPA driver.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

FWIW I am by no means an expert, but I threw a clanker at this and the
downstream kernel source and it was happy.

Konrad
