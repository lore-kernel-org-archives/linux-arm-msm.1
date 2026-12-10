Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916256;
	b=O2fj20pxSHU/PdUn/NpcrL7WCUC454SyLtm7PNoH+0pBCyMXRweoYaPXoVkVo5vYSnWc
	 GhDDciwTbUvgaNBcDHoTYIIom66iYs6qqIjvUlEiPgndo3EuqWLej52AB42QrBs05wm8o
	 29Pj0mVQm3S/EbdgC1QaVtrX3mmBTrG+/gii0Rr9Yxc6U6PcNcjDZIT002KDET83lZ86N
	 /cfJjGucmpSuDdu4NY+wconwzG7PuACAhqEFRxvF1SrWoKbuc7TotYb2n6eqKk3uMFmBo
	 leHVd3ijY1wv9RWS9QNgRKGp7vzK+uOVwRWARJXALcY7dB9QpFEgQqrXOZqVrXQLDxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=;
	b=1QiY2y7TzGEFomKFuUrdAtB9Ho72WM50Gtuv1xDZL1V/RM3XVvgp82FOuUiUr658vXL1
	 aKvnPsh355aA4OC3UhU8GvTLT8aVh02boI0nngLl1H9FJxfgewlqshhfv0O21PvbUpLtS
	 P8TGQGl0uMnNRLeUV8QmgtF9tsgvd/AWBN+acYeRjZPVSqqnp06z8f627vUadeGuhgYin
	 IcfS6SGC8RmvbFxQ9Hu4W9GPC1lQGGoZAcqrsoM+qamalc/CrMYFq3gG5nshznyFmNh1F
	 RT5WGA2tIo8GX0lMJau/0a9LIY6OjDzQwne4Zi5t2QVu7JbZ2maibpqVzRjHP2Ae8iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JHzOwueR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RSN7qgVp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEF0606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFEF0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JHzOwueR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RSN7qgVp
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUaH62509639
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:24:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=; b=JHzOwueRmmOj3SBJ
	FFe98GnGPi86MM9M2RS3KpoNEyZWJULVWxfE785beXSreiwPIWRxp65mpv27aHX9
	eKy5dQ569vuWVjdCdc2ACFVSWlF7M4xDU7Z4CAtt/AlQoEDwqQK7gTFnCs05537/
	dzcu9TKCiADu4zWhCaax+SNgFVGEgdPTjPdTadQSDD8V7SzoHzeHEmPC6Z4dPTMJ
	fX9utaw97llN+9IwK+nC54gS6dNC54+s4l0+Tfs0G9YrqE0Q3SIix5MRw2d5XYyY
	voLCu/QKwh7C9hCuFyhCpQyACn0OiM6x1E1r/VyYuK+5S64gyZlEM+O2S+Y/IiYD
	AR4sDw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1egfst-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:24:14 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a82728c30so44936385a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916254; x=1797521054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=;
        b=RSN7qgVp4pai8dbUHKeaL2+Lz2W1KSNclsvbUYUfu1G8x+cN4UYPZIIL/9Sxo3n2vZ
         Mipv7yfNq3PW2Y6VyYyWsjBuNLs4UpxmTOAcyG6RosNfnGhmlettdmIi1/YpdqB+dCxk
         eZk4LCxMDsvnX/4Nov3OrJyO2kcWDWBJTMD9A7t/6r5Amel391/UMDRY1tZsGMlIWL96
         XjgRgZ+9B8Ghpz0r5KVC6d0n+LONnup5tEuEzsbc8pkUhjgf4PshscbW75q/GH3uTQ1L
         qng5ODIemRGhQn0z4HbDR3Gt+UzrKqZcMzAx+I/ERooCVvS9CMqLrHdu8V3R2CzaokSj
         Opag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916254; x=1797521054;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=;
        b=Y5I44zbXMctD69I8DkIS0uRa9U6Hf5Q0hrnKV02d6Hg/JkiY/QY2DUHkV6YT0kuqMK
         WkVDSr4AZvwV+yr/68PuCmc3AYlT0sY6AfRKKE2859tbCUHTaxBlPWjgX6Lf5fTnkQlB
         RveC5p2RQiDa7qaTXAX32bxly4yLOU8/ePzXfAHfelHnuC+RrlncqV99Lhg8oK+VlCKN
         fvFxsHYpJKw4xu1diRQu8O+Qoq56nBDFQlOp7Td53/VP25QNP9jxURC9k2hw8a8W8MnZ
         rSHTol6Poo8n2UWtfgX814dRJBKTbzzvVpQwb29D0AARUJeYUlNywRLoBV1vUTlt4hNr
         9X1w==
X-Forwarded-Encrypted: i=1; AL+hErFIk2ycAJRkgAfXdG8LvaCc8OiaIYiYkzQnUn/zeyOSzqy5Wlpf+y/VPrbgylrhvkBAa++bdiLH+NYjwtoC@vger.kernel.org
X-Gm-Message-State: APuU4Z/BDYvthGr4lg5jQsDVzql776MOEazk4b7Yvwi32SVsg/5C+2/X
	de34wu0ptSQdqZ8f5O8UbT9McD/ifgtLJ/WsWnOxSmsWU/YN3yd4+a7qRWs1YHkD0yJsOzde+68
	82oRylfQ8A/I5kI75fbylqc4SNbKPll0M3UAQM/jRHiJ3GAmqjmCl5LUtGzlGkzImpTe5
X-Gm-Gg: AZFdTZfWnGune3OpeA2rXZxXvcb47AXpDsf/xLQYeNUTOK1PV7487zMBay8rGmjyC0M
	mULJpttub2RRNKgXM9HGPhOq1cgTtBjCrJeSJIcEZ/Yn8HU9EDWHwV0QJhg+3hs+FsdglHZCnPp
	zsPbkU9Ad+2uZTmXUmpJ5DyA1JdBzs43Gusbgem97FuaodbXVDjC8yUxxtBqw2wDZ63aJEVJLNR
	fk2Ns+xJ3Hxd/OyG4wCJChOngAmdu2K+Twc+MozTnOy4Gkq0cMC2P4UTZbw2ASb58o4ctbgOn/H
	TyO7PIPsC/v5U8lxJ7RVKnp6BjHfhqQiZsy0F0fb5WzRNPxzFuur1xmub5tthm0tjaP04hWtKPt
	flkeS0w8Xv3Q7glsK6iyAxav4xMOgUw5QUXxnM6Mg7Ar1HyzpbKIPCRqlF9QrhfB/bcxDYLU=
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr744907885a.2.1796916254059;
        Thu, 10 Dec 2026 07:24:14 -0800 (PST)
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr744904485a.2.1796916253622;
        Thu, 10 Dec 2026 07:24:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c104504beasm235937a12.23.2026.12.10.07.24.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:24:12 -0800 (PST)
Message-ID: <95035737-29e3-451e-9a6f-18528724fb52@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:24:07 +0100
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
Subject: Re: [PATCH v10 1/2] arm64: dts: qcom: sdm845-google: Group
 touchscreen pins, add mode-switch pin
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Henrik Rydberg <rydberg@bitmath.org>,
        Konrad Dybcio
 <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Rob Herring <robh@kernel.org>
Cc: Petr Hodina <petr.hodina@protonmail.com>, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com, phone-devel@vger.kernel.org,
        Marco Mattiolo <marco.mattiolo@hotmail.it>
References: <20261210-stmfts5-v10-0-e3b112c55617@ixit.cz>
 <20261210-stmfts5-v10-1-e3b112c55617@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-stmfts5-v10-1-e3b112c55617@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1ac41e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=iClDic_369za7VNx7J0A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX4DlBtKLlADFm
 5DxU23ddeCyA3aDfS9RBlSa/kSG9J8qsag+Zl1jqDAE6vNDtcwodPJoX+1ZAiDRwNIQeif66jyC
 eyFs920ZTHzKmZBxxLDVE2DfvT/1RK8=
X-Proofpoint-ORIG-GUID: C_tzWMoIP6THPLHerQtkl3xPPJs_uiwh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX2wPj8b+nY6tb
 wJ3/xMQputReCsicZWEEwPyli592XPfRGFcRsawcRxhoVKzR550zt3YdWwcm0Wt+gqUGc9vl1Li
 NihuL695RbM6SACE62eLKDvebV4AVicxLtKlusg8HKB0FExalyFBuk+96riD1H/ajpZ+mhlgd82
 h22ckxyTToAjZplATlW9SCzmqmkeGWPgCMl9j1w4QUDE+rD+nzQ7L+Ol9TjG3ZSH0AD6kCJIJ49
 55hBz+xOeqDtHavqnbv73iMKZJxtT1johx/XPQNk5Ndo+nn0DfqspZ+TC+SyxSRtxlhCR9xSga9
 DghRqKO7SdT+kzkwi70kD9cEPEFbMquHkVRUNgv1UT0j0BCsOeR4FlfDsUyV0MrX+9qQZcpXioF
 klqgiTD7FLNs50/CB59bvJTa42Dzx6Ab8CpOXHRz24fMEEChYFe8uz1Sx9QMxkBBxzzQPNCvGxU
 mZDKyb86gADLn+DTqcg==
X-Proofpoint-GUID: C_tzWMoIP6THPLHerQtkl3xPPJs_uiwh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/10/26 12:07 AM, David Heidelberg via B4 Relay wrote:
> From: Marco Mattiolo <marco.mattiolo@hotmail.it>
> 
> Pixel 3 and Pixel 3 XL use different touchscreen controllers on the same
> pins: reset on gpio99, interrupt on gpio125, and the AP/SLPI I2C bus
> switch on gpio136. Move the reset and interrupt pin configuration into a
> single touchscreen-default-state, add the switch pin to it, and use the
> grouped state on blueline.
> 
> Suggested-by: David Heidelberg <david@ixit.cz>
> Signed-off-by: Marco Mattiolo <marco.mattiolo@hotmail.it>
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
