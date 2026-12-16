Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423084;
	b=Mp79PtKmwb3WPgnoHCHuaGn6NXggejufZa5V86MWUrW+vDzsfDafXsIpdautPb5xeuT4
	 ZVWW1Y05+vmsZFOQtahrVuJN6lA6p767O3XQYYVOaqamSP+Qvt1zjxnzpIKbfKlnPWWVW
	 dmOt5ZVVwN+wH1eLgSK5GkSpbU6d7E3Gu5eXCruS6ylrF0LSCqFcA75Iz4TNz/Ez56P7d
	 LJzZa2vlldF5GX8d4uXQyPg2ssLCq5+xpXiJqsA6tHOAGi0IL179HMxQVD5sC+ajnPTWJ
	 mA8SneWVh7xGwajKIaoAwV+VpCcItmT9WykxaWLUkWeWOY142DjRcYnTMjmxfe1AH1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423084;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pWf46EtI998DIfJk6yGYGhPXnUAS+z9+y+ng3PEPXck=;
	b=V7ND8k8HwonrPvHBQuwOcZGAwQwmVH03ajGh0R4YC5P0EwMQCS9AtndQEBQKEvyIuspv
	 jR6AlV5r6XevM44x1DTPuAo0Cxhd0D4+Gb4YlJcMrsnZgYa9Cnwqg7Xa+RtK/N0YPYQ9R
	 m55FkW51VGXUOYWem8xWBs1bQCO/LFvJvVIE+F+AWdZTj+AaCixcvJB9R4r2ZFF32YGlr
	 LNKiZU9HMpJ2wuVvn24eBNP/TWOTtBjVhBJ+wRwE9T9S1vHT/m43czEJs+u7w5n5UVhP3
	 CXVnV2x5GJZJqNAw8cGx2+tgWdQZdG1hqBhSc3GLwSMa/j0dgVdCsLUvGijkmfZiOgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MY2wTcb1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iyc8x3js;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E750606A327
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E750606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MY2wTcb1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iyc8x3js
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbF943909892
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:11:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pWf46EtI998DIfJk6yGYGhPXnUAS+z9+y+ng3PEPXck=; b=MY2wTcb1WblRu+0+
	CLKIN55PgAgAeqhQsUnFkKxll3q4D5lozZBZAX7pnODhucgwsWoYYrljLR57MtMv
	6aRBRZ3tYovRVp69PetGalTAlaJ/CBkLsKr5dQ5Hr2wVhBKkifu12C0FNkJW7rzR
	bzLkQ86qg0w6p6kW1lmK6QvYe6RH6sssO0S/x9shbNPDCwiviscV1P6sNYzHF6WN
	WK/3dgstXJ0vzDd1QouX/WBO+k319vFwwPsNvgGEMmqPtrpTP5NfynEOAk04MEJf
	jjDLYT4rbLAbtjDieiuuqMiL0SgtAHJl+m12jbFyt+2FPseR9xA+MtrNbp/fgmrl
	oO0oCw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2mbd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:11:23 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a18a302385so57241.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423082; x=1798027882; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pWf46EtI998DIfJk6yGYGhPXnUAS+z9+y+ng3PEPXck=;
        b=Iyc8x3jsGYPhlD7mPZp8+YGyoFykhEeZVNqTfFSVCpDWXaYvHFHPWT9zHnov1dyZPu
         hVIxsuMY8o97dMTWdtrdLCQbRGFLEI92Elesc8nkN9i8vHN09JVYpdnkLJN9EjPsKFWT
         EJn9gnBxs3yp1yfYPhAboBiMGs79v5ZHfPZRcVxtdDZULgo8bFI10eqA2HauZU9M5xDO
         bkLrtuV2kOEwNYGK6sW9iP61Se2BefNwbTjclUEe/4e9hxkQ6j8TaaPEBu5xBPrUU8LQ
         nOTV7gEZR1dQY3A9Oopxl0KATyfY+NCGRbL//9qVw/TlpL1IrBZjqHtaPD58SHg+2aUE
         5cQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423082; x=1798027882;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pWf46EtI998DIfJk6yGYGhPXnUAS+z9+y+ng3PEPXck=;
        b=eukfnXtTnNoog68p2HIXHlgiEcEcjg0yYWh6y0rP3+7vb3HdJaA3/VRX+lvx+FG5gT
         0DssSJK/FuoKBcwi/Ee4MIKW5GnbuhcBk5YmG1chURyO9NbZnCdm38PiY5i3TLsPgK9B
         u8oRPMSND6gD25LIr/W1JNIl0UP00s0tInlXGh3OXD1PJMlB2QDABoFGfPOWtjDwa4bv
         E/xnNbstTXbBOFcg/pkBVhj9DLVxvza+S7J769QeCzetk+MDA8WekYSsKiEoDsiz1Eia
         wP2/j51qwq6Er+ODAMxa1fNffZkjyPRSZMcDLAqU/huALKYwnC5iGvnQdewvb+9RtPa6
         t27A==
X-Forwarded-Encrypted: i=1; AL+hErE/8WZuBkN/AmEN/b7LRgxnETu4V0Z6xqEglBmLjxSEutnlPdaaRlzx/+rXAHeLJsqT83lb9ns2DSaqtoR8@vger.kernel.org
X-Gm-Message-State: AB4q+uHpR13yDCnKhB1imcolI3ZUxaYm8U9/6JsbGZNevB7lAGVVqgSl
	2eqlZtt6Y9H2hipjwlASBTxp7kKi5DyvbM7MU2O9nFmkwRu9rLHrq9hvJk9Sr6Rb/6oqE/XINrC
	Ja3F62yE5giNUVCOptmguCtOBX67VkwuF2oEfUv/HFqpp4WnAsZ3jQ40YbQkg4EFc2KJ3
X-Gm-Gg: AZFdTZfP0uikHBm14xGCW5QGhMVSA3gpMCqIYRRkfouwQOP77ofQh0egYpd8BLhiaYZ
	J5DX2dehOb/tuixaY4x63dH4sL4cNXPmPnHGg/PqwFSMynHj3O1cc6PTc/joqg5IzLXw/7dOjfe
	YQ3yvxQKPUPVVppkv2QSFbG1T/pSwenCsEGSyjyskqFoJV5JMy6RUHV5vRw6m4YFrM8Y00syYhW
	52qDEmTyFO/N1DogUuFAMbsjN8Enua9STPQTmS2tiCn8oiTn+nRfPIJCzOhdYCLGsl+gB7Xk69F
	TBO3R94+O5YXbO3TpaS24+q/5glpH3xREPgpnTZHwOsAIJ5peCj15Kbu/LirdbfLVg4c8hzaEHD
	eOU0WLKf4jmrofXMU09GDFxLIj1S4cyPLKLGc41XqshUeb4Bhg5C89c92ypu9plpKU+GRf7Aqll
	Q3rzb9/g==
X-Received: by 2002:a05:6122:6c19:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f1ab4014c5mr1343851e0c.2.1797423082330;
        Wed, 16 Dec 2026 04:11:22 -0800 (PST)
X-Received: by 2002:a05:6122:6c19:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f1ab4014c5mr1343833e0c.2.1797423081823;
        Wed, 16 Dec 2026 04:11:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cad1e1sm73569566b.5.2026.12.16.04.11.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:11:20 -0800 (PST)
Message-ID: <7bb6883c-4ebf-4487-95c2-56474a87cd61@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:11:19 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: msm8937: Add MPSS remoteproc node
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212-msm8937-mpss-v2-1-f9bff8b76f5f@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261212-msm8937-mpss-v2-1-f9bff8b76f5f@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: YG1bizAPe1r5JLjCXJHxrmZ31zfVsTRp
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b227feb cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=2W-51tZ6_LMShuiSeSoA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: YG1bizAPe1r5JLjCXJHxrmZ31zfVsTRp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfXxvan2wP6JnHl
 wmEsds2+0opYvkyY/n2PUv1A6ZTOqyPAZiExvFcHls6QDNYNiLXqY8v8X8yFPZOWbrfa3l3IK4k
 S94m6w4JzwSyO3wpS1rEwYRO2DAP3TY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX9gcOUd5CV96S
 K2u0IBv2Q85hfPaDidw2TeyQNRtESWmAo62fPuEIixpR51AT5N4aLKh0B+bVaVO7OH+Fas/IP8H
 0UErOjF9wb6JVz1h9f6dKJSZOXiB5ajvy33nHPT9Y3jkhC2VCS1jxlPmCAnVHq92l8N8fE9ZcC8
 xsKYW6rQYyRDzJhNtvQALhfseLi83nduwul16/99kQaGYptVSfXeWSN9JSavFVHkVAf7Zz8XUd2
 MhFcqeloXY+Xg8rtKa3XZrna8wsOAojAu4PHg2I1ebiRYjokJzYtfoEZqRcBI2D2AyVE8FYmOlM
 bjqdJrKpv5fQTrK07W6lPhEd9ygwaNooQ4HMmNHLFqtBhbALJvwEI8yQzpdVl71d5YLEBQC9C/E
 /Eiqosnxt2tg+JsDv0+bWyvl0Bxe6tQQ5Ksm2M9culwlmJJY1rMBgHdg0xYMy5hWrGhjRgTDHiO
 TgbrxRwXJLKLlZ7JJPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160048

On 12/12/26 8:13 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add the MPSS remoteproc node with its BAM-DMUX child, SMD edge, and
> reserved-memory placeholder to msm8937.dtsi.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

[...]


> +		mpss: remoteproc@4080000 {
> +			compatible = "qcom,msm8937-mss-pil";
> +			reg = <0x04080000 0x100>,

sz=0x4040

> +			      <0x04020000 0x040>;

sz=0x10000

Sashiko points out the current sizes cause an OOB access in
the driver

Konrad
