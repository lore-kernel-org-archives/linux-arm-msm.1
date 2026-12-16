Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432235;
	b=S+Y2dLF9njd/FyUbr0SM0/3xiLpNWkOX0FVCSly5izKlEgmMcHnohz23aTnFvp+CO85u
	 52SNR4w7hMarA2Tkq8J0Tx8KDktT8lKbBXW6p7g0B6X5k9YW4UAfgH2BlEdal3A8thYlr
	 m2x/TWOGKkEStUavDy0sdFZ4JpWXNpbtbZTPIlU54/SN72Bmv/uRBORhLQN0HdrOI6W08
	 YAQvhXLRzRimHIR1zzOAeTTwV1muAzUTR8+ZvUngAH1CLRzqmgV/W8SeiPbAeT2IzNuVg
	 mBg/zIkSLzGffp+o6syfxImMTbVYyTUbZVliJ5XOBT1Aglb3NB9e9S71Ybutj0nhP8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432235;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AiSlxPMexY3aK8wbLNeneWYdQ+yvUziZveDxvH5/Jfs=;
	b=w1AZRy0/WgUFaUL9AOPH+1APOYFFtiZ9GRv9rcwwgY3V8EBnIHAbxV597ids/Mn+lImP
	 hBkUs4nswMQh+qHnzyqmUeRLsdHkClMtRP+ffsksCVun4lxPnpkqS688IYfv6gLj5gJiv
	 YZlfpZkH/UKD49/1/GiIGJnUspTSnaxkth8upgOulVO5EwtPir+TqpdbZvfTlBibJbKPH
	 4TqIuzR1fyOpqN1aSjdoP0HVLhjLAJ3WE4mP3qE0fSR7szLiBKAUkF3t9CTQxH2TK1S/O
	 6A9Ev9sPR7pdxImw4KNHv3E8FCYHdWMpqB7ILbdJGuVx5zjFSxEosE3DdEv4/Bcntfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UMoyH4tA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KWzYAd76;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E766606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E766606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UMoyH4tA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KWzYAd76
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbg88900168
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:43:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AiSlxPMexY3aK8wbLNeneWYdQ+yvUziZveDxvH5/Jfs=; b=UMoyH4tAC8DajK0y
	zDutlMyGP1V0F2CnYJdEh1Eb51dB+vZIor7FMnm81GhdyvOoRbWmWCOkGjxS/lpX
	xM7emHrL9dOLYPaxM1EfxsVQ1j1Spe/uUm4klykuSKLvbfYyd6aQQ0x9DglCaYIH
	gmlSvi7Jhq70fLy22uYhW8wHs4FGc9ud4rTtHnMEHErM6cPOrwh+aCbOMh18bNvG
	uWcCGJdcP+7z6TsU+ew/MDNqpEYl6ALHKrikIzPJ5lB5+e6Opz5cM1Fy3/DWZrF2
	9mI0wrPy904oWMCWx2TY1kRPwj3WWEtRW+MGFTZGx6SNqfm2hZsr4M49zyJxacnU
	WpiBcg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1taef-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:43:54 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f17b5dea10so130122e0c.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 06:43:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797432233; x=1798037033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AiSlxPMexY3aK8wbLNeneWYdQ+yvUziZveDxvH5/Jfs=;
        b=KWzYAd768NnlDPHzUPjdRRTFU0HwC6Dtx6fajz9/aTq9Jj+GbRRRh+TfPeMD1Rcica
         PIfPIQzhSzWGYae+cI+wtpgY0Oy0cRAWXJYnUgM1+gk10x+2LqWpTCq6wToYy+bO9acD
         R7aX5YxMRPoX7WUNlEYw1Y0t3jFs+DVXMHHmJ8hgFPfhNhU6/kJtB2wzolN/6LjXAbWP
         Jm9yQ2BEAnZIJ3nyYXPQ8gZKYBlc/YwhZXA8QQ1xHIp/NOP2BnjboD/3AbeoXymHIdSn
         +XJRSogo7KKrvvXD1BDcWp8VZjtM+WBu8rSIaRCtHHtrR593QGholYow5YcxZ7x7m+v6
         Kr2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432233; x=1798037033;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AiSlxPMexY3aK8wbLNeneWYdQ+yvUziZveDxvH5/Jfs=;
        b=R7WgA7GqloPTDg2TVmsOWKGosinm1Kw140ELHydQd5WmB7gn7uv5EetvLVBHLCo5Tr
         hKYQoStSCza7tJhHQ4S215MTTwxaAo/3IEuJwAMWF9FCVnaJwl/gh+MUhbXCUufTHeFG
         Bc9+f5PnxOR709Ki+3xhbGNvD7p9FqpZLa0a4dZtMWT/1BYjCzFgl3wYyteyvAvJSetf
         FMYPLc95Qvv8lMFGb3QITneQspFRXouQ7bCj5ajo+K6ztp0KZp+rDx8vULXACM+n0sg4
         IqpE1pdmHKarCZC2DxUxJrNJx3bIRIbDlWroj/+wzHJ3TEBCj7U9paw295Cq/HQxDnxx
         fpCA==
X-Gm-Message-State: AB4q+uE+w5RiZJ3d8Pzi3zLXviEM7DRvHwcYIp8V4TyAr6OK34i04bLD
	FdhkOAE3qN2/3jAxf/7pHFbLWvkJq+VM4TjdD7Qhz3ztXiBBGXDsnoNEk3NbrMs74kwQhCoDoy3
	/IGMllZSeCTF58HolSf7ZxPABSLEV93D5ZbJ5HmcBNsij4DIG8DHz6SnTF8IfrxBOX4Ur
X-Gm-Gg: AZFdTZc8lJWNOP5kWd8aqhsUGQqLzYbxLbcH7ksLsUWLsB8ltWKTQsvGGIfLsQEwfb/
	NTNo/K1WMgzABGneTEdkAzEkJOD8eeE49wLK1VD4Z0ckA8gTGi248Zn3ZT0Kg/BYPaoP0EfxPp8
	Zmd3bpU22AJyGw4bQRLSFrlufH4Wp5jLV6q10iuG1ug9PuxyRCSjmjG+rznWdn+nnrnCFirvPQp
	By5jSfoYWejDQU0aar4HDGtJ5J3bAw6X8qigw3O+Al0e4RUI6PTrDLao4YOAIHmDF34XDikTaxV
	And5+O+SGwAIj12nnY8cIJml9XSMgB7yFy8of4SKkTd/srrrVRUxorBlXebFnDBvzTGiDrT5QPM
	kPjN3HsqMqLHv4ppkj7QlUjyVRAT8fHm8Sz+AeLqhb8aDedVjDC/X+N0fqSonaBT1h5aAF3jAdY
	Bks9Efcg==
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr1805174e0c.5.1797432233394;
        Wed, 16 Dec 2026 06:43:53 -0800 (PST)
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr1805161e0c.5.1797432232930;
        Wed, 16 Dec 2026 06:43:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90741sm86383466b.29.2026.12.16.06.43.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:43:52 -0800 (PST)
Message-ID: <b36e498a-2f2e-4add-8c8a-d8f0ad8bd55b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:43:50 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: Add OnePlus Pad 3
To: gollusciolorenzo@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-arm64-dts-sm8750-oneplus-erhai-v2-0-e905e28a1857@gmail.com>
 <20261207-arm64-dts-sm8750-oneplus-erhai-v2-2-e905e28a1857@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-arm64-dts-sm8750-oneplus-erhai-v2-2-e905e28a1857@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX/0eqxZBpk7OV
 L3OubTbfmbEUBPVC2NiAZviTsyXBILZCScQ4653Uqq6rJCtr3Bkejzr4yKIUVZmzMXcnyuThPje
 yyMB/AN9s5ZrNZ+rUX+3ZzN801jtE/H/CxhVG5GUjOp2nrXXRueunVa1MiV9miZ/pvMkG8NHUJz
 DzwWoD3ku+kC5uh7I5BliQkWReuyfn3yGTrGmtfCL3k7P06tL77hO1Eq/tHn8XycbqMVj4qfjJP
 McTHSEQl8ltK0L6IzCKIPpuJyG3Q5dnnZRAt6hQaHOHJJQwXctOzpy10CNRGfrx6p6UvrQRiE/U
 hDSfiClUJaSd/8wQFlIObiI59LLOrNUCK0VttFmEDQmZ2rImpETKlDTO5T1dUj9OmggqwuiOBFt
 /TNYD5zP4xukdsQuf6cWk5cm6EzRjSZCU5Lvlq3Wa5+SLRlRwLqSytIGYy7CvT1gNfvmserrs4p
 4vV95fFIi+BOzjE3hAw==
X-Proofpoint-ORIG-GUID: 3JxKXr1aD1nSLzXzSUoJE9SEX-1PjR8I
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX2vD+wSgWEeXo
 I3VlcvNcyMJvZWkbVDp7b7KDXZjGbKLy3EbwPy8aaeih7M1Ay+4rG+VjEf97NtSOowsxZfW70Vr
 CnJ/lo8vqsYMKBodB9WPTl9Vnt1+DzQ=
X-Proofpoint-GUID: 3JxKXr1aD1nSLzXzSUoJE9SEX-1PjR8I
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22a3aa cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=aND_8AOnDNulRheZ-esA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160058

On 12/7/26 12:07 AM, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> Add initial Devicetree support for the OnePlus Pad 3 (codename erhai),
> a tablet based on the Qualcomm Snapdragon 8 Elite (SM8750) SoC.

[...]

> +&tlmm {
> +	gpio-reserved-ranges = <36 4>, <74 1>;

Do we know what they correspond do? It's commongly NFC eSE, FP
scanner etc. If you do, please add a comment like the one in
glymur-crd.dtsi

Otherwise this looks good in general

Konrad
