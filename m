Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985813;
	b=Ze0pVFpJ0bFl8VAC2qzd2DyE+GKUUsxsdBROh5pwMwsHF/dUIwBnRmJmGUas/BoF6KQi
	 tywlXDAcHpHsbTFPZynOWDneCpP8nX+n6eE9LfmgX21VYkZWmBrtl2Pcrh3HVpj8EQ2I+
	 iu2GLc96tctWE4fAh0QPgICWBnLSszhl0j+e+iXVGeym14s2pAi/agNm7w5l67zFk51KD
	 2Gzm3eVRhoWHMBbM/uVYKyyzKHJ+ubqJN85tT9EsUptuyNKhhtsvcox0n++5AWcEzTRNR
	 9pxQJrBQPneQ5nf8QKISPRKFTSso4nL0NuoaHdrYCgEki56R/YNs0gSjPaSJ9u7309g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985813;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C3wxyGKZ32OTOMDxbsJg/AOVi+mgJMmzO58aMSU67sY=;
	b=FjM3kf5WOmBQ2WgGcDESXnkM+Y75moOG0l6b0iPm5s3WXqpQ1kSlEwQ7yIKEsTkk5FyL
	 pEfk2X+O8zYHT5z/iGqSvZp1HCCY2gsc4CWFIaz/vvM9eOUDp2DxAFE/WUKsvOr9De2cg
	 rNuvC9eC37tnFLCo8fJbSBz+qOgfKqIpCW9Tx6TymvcXAIwS+Is9ukpg7z2PpjQZyXxfo
	 DcVpn6msajBYNoowKBj15Aey2KjjnYA2jDxeagnJ/2BiAO3jXr0pcXQuFMIcECldoZ4LV
	 kaBfQhxBfN4Afa9ncgIJKpGSG5bHzQp6GfD3Kv7Qxc0MNzK2DbVtb9txLiQzQJG5/Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GBVHcV3v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=djRU07d9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E80F606A334
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E80F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GBVHcV3v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=djRU07d9
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pZOD2956647
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:43:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C3wxyGKZ32OTOMDxbsJg/AOVi+mgJMmzO58aMSU67sY=; b=GBVHcV3vmXSfuAgy
	QR9d2+i7YV39FdepCBpyl1IapMa2N/R3TR31URCvAEW7pKf9jKXbOKrwia4n6F2Q
	P5TJMV0mi/5/yDePvQ88pcUOtC7+Qr0wokGuIIRYDrNFvt+5Mcc2Y4e8fpoasYmR
	FO22Q3+slAyCVCqTB7//r7TqgTbE53ZEL89cPSc/aQ74IKolgox7+XHIAlgxO4qF
	66xCr0LrJBINxMc65iJIcJto2gNch/53uv4ZK3EnappQiVci2nMBJbWPpJWlAEt1
	kla05j9zlv4AVZLEFF0Xw+u94Vld5+X3N3eIxmOPBkVXJpODan+C8GmnyAyT1iL+
	MwijRA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2mja-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:43:32 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5476f5bd009so2990081cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985811; x=1797590611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C3wxyGKZ32OTOMDxbsJg/AOVi+mgJMmzO58aMSU67sY=;
        b=djRU07d9PX1t0CQOdDpn/LLqi1NI6e3UCsfIZVFQXl1KEP5wozrXh8Z7IdXVfgZMva
         LYQy0BJqCKZ8OT4Pk9plqzAxgJBu5D3OtpIrBvVbVJ7CglRpYQ576GJRL9uB8vz1FvjF
         qUcb550W/KZTP9KDMOCtKqjQyUDWgQg8yR6DRtRKEk3prDEmE5215KNK28vlqy3SBxXn
         vYJIZaL1ONBFSrbjzMIo4kCsacbecSDioO40dWFqUFhbt9yrWtoci8GOJzC3qgnU7uYf
         Hp+5iSSzVPj9S9wegpAr5B8eCRH4+E4VAIfqOEEAqvf7dBMeZjHnBR36iXGSFtVauaTs
         6FcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985811; x=1797590611;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C3wxyGKZ32OTOMDxbsJg/AOVi+mgJMmzO58aMSU67sY=;
        b=kw2xcMfegYfzNXUoeI3xiNvjM+9kZG3VjeJUj3j88Vt4tJOE5QmHA0409q8DyUOY93
         7lX7XzmVApElVrQhAFN5M+SUxX0RaLl8FFHsfuIGQhHmUUvvEaVwTuG0BMH0vY5T/cJw
         zK1ptVjsmAtaCIv8fOAfAwLZJg7Yo+EBV1S6CjRTSTsUdavsyY+iTGaOFpBUi4pmCimn
         006qMZEXMdtevvgYRMabmgeP3GcdH3oFGV1SLvBFVp+3UcJnoAdHsZIoxRFAcvqJeOfo
         hhplR/x92mWbq0Ciax28nhJoM+df0PcaQHhdG7VtR3C+5ycEpVWsAb5hepljSoAx6sTY
         Hpyg==
X-Forwarded-Encrypted: i=1; AL+hErG+msc9T9BQrTnnHTvvATPSn9ArwAfvbddENETUGhAOXptB6tII9D5OIriavSQYXKCMZdCgslruGvnTfqDo@vger.kernel.org
X-Gm-Message-State: APuU4Z9cvQ38GD2Ima/TC6nI7LUNVGmJFkoBfmXxKGyXzhGe6OFc2xYj
	mKKciH53/McZjHFVZ3wAq5oW+flfDHHo/vYcssFwPJGvJc//ooGFGo5yGWqUMsd+hhueAcL/YB5
	hbKBrStaFET1DoBPPWNrK1PCV9+l5AY/Jm2dpxhHs4EzNHztW/R5CVEhFBxpFHV/E6z+i
X-Gm-Gg: AZFdTZdEUxg8Ee+q1TXdJfMuMMWmCehzz8/PQovRYYVvTeCMifYy56qJCEYxQydj4TW
	uJ2fiZbYYuDGsJhk4qwpEfsOCB7rWPcs4NRsJzuOg8Z3v5L8MAWmeSIhRdDhZvOeXQLq2fK1QgM
	ZEIAOHJIVvtFztWmZI9RcQIvrx+U8W8naLx9cKUyZxC8Mxf78AGVqWV5kaxO2FD6rZW4FQ7SCDr
	Tb9bx9Y6czHMf1c3VCx/lEnr+kJWSQjadl6K4dIXXci9SmHR2c72Hjo2V4m8EfbbPQtbqRcyhl8
	77vfya3PH5v28K9M5TF0YSlHiyIsUsX5KP4qsCPW/YAOAUHL685+7kalt50de68GUHy6gYUC0uC
	HtkjlEwAzelgR23uccRCoZmvsgvLmo48eycqYuVJDJVGAr/3GgsGB/99XhaiKnU5Mu4XEJys=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr9242751cf.1.1796985811448;
        Fri, 11 Dec 2026 02:43:31 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr9242461cf.1.1796985811034;
        Fri, 11 Dec 2026 02:43:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950644sm64957566b.17.2026.12.11.02.43.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:43:30 -0800 (PST)
Message-ID: <39f3ec5b-6dcf-41b9-8462-fc28e777ae8e@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:43:28 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add Motorola Moto G5S (montana)
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261210-b4-montana-dts-v1-0-8a6069e1070b@proton.me>
 <20261210-b4-montana-dts-v1-2-8a6069e1070b@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-b4-montana-dts-v1-2-8a6069e1070b@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX5dpfd9n8qOM1
 NzGPxI01AzJNHpLeAy6V676Z6l98SygRzKcgnzyztWS/RoxifbaANi3ypiPUIFIuZiShpaETtqd
 narhTaexTo+3wptdJNh+MFxCnNhqJhwu7IX1wt7wcM/xqOm9/GvLlma1YplS6mUZf5d0sEtgxBJ
 Od55UaWJxIjWLfuWo1X4bbJL14ardt9MH1/3JaQlolbJC4fTCKnUif1atG2mx183T9xD3qA5Zvj
 7S2ZRNvWN82/P1DrFkBKDqNEzFLeQ918s7S3PRQeBiiaPH6/N/E/g3+kFmIoBmn7fN4c+S7QCL0
 pOb6QjImQYiCKPNkKypEx6lTQF8mVSeT5VulQZ0MLzZvF5O4LRhihpY28xvMwJd5ZaO16j9vzaE
 04G6rwyJ/Y/HgGvK1WWbfqoI5k4nkBFaB6LHyBY6eGn+ULH0pmF7/EQwmJ8e9GqBsBvi91ImQpH
 HwtgT+2RzOwbDnuxAZA==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bd3d4 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=A5ikR8fBS28KTWeZ3P4A:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: Ihtk1rBZppGllvZ8Q7326SPv1kLa89HQ
X-Proofpoint-GUID: Ihtk1rBZppGllvZ8Q7326SPv1kLa89HQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfXw0NxF71oU91B
 BogfEzoQdCR1Lp1eGOdHfamhj+nBcF+FjBPnP9nTTQqWyZFN8B5eT6/elprrUaXEaj15k3QZO1o
 Oc946yCc/EReDkED950DvJqMcKea5UI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

On 12/10/26 3:53 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add a minimal devicetree for the Moto G5S (montana), based on
> MSM8937. Enable the PM8937 regulators, eMMC and microSD, the
> USB peripheral controller, WLAN (WCNSS), NFC, the touch screen,
> the proximity/light sensor and volume keys.

[...]


> +		framebuffer0: framebuffer@90001000 {
> +			compatible = "simple-framebuffer";
> +			reg = <0x0 0x90001000 0x0 (1080 * 1920 * 3)>;

Let's drop reg and use memory-region (you'll also need to remove
the @unit-address from the node)

[...]

> +	vph_pwr: vph-pwr-regulator {
> +		compatible = "regulator-fixed";

Please make this match the other regulator node - rename to
`regulator-vph-pwr`

[...]

> +&tlmm {
> +	gpio-reserved-ranges = <0 4>;

Do we know what they're for? Usually that's fingerprint scanner SPI
connection - if so, please add a comment (see e.g. glymur.dtsi for
inspiration)

> +
> +	gpio_keys_default: gpio-keys-default-state {
> +		pins = "gpio91";

Please sort the TLMM subnodes by pin index

[...]

> +&usb {
> +	dr_mode = "peripheral";
> +	extcon = <&usb_id>;

Does USB work without extcon? Can you try defining a
gpio-usb-b-connector in its place?

Konrad
