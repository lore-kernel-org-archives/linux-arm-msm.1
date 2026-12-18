Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602112;
	b=gcqGzdIj6w2IXo2bIzN1PZ4/dDy0gXTyNXGC29Lh85UzFL6ztkEAcWAe5I+HiouR9Wl6
	 1syXs8U68janMmUh78V2MFM3dngsag/2JKseT1Xz8nWB0MGAQIUdp7Lx/+mQGa1pGxOTE
	 WrAlqFqRjyum3/OH1gXWA+xvOKQQoyhJR2T7g5YWWXpqw1D7WYfcoe61+AzdI09rxPOR3
	 gBr1eJi46VBPGWVOm8gqLM/tx2Os2u5G1uy9VI/3c8KnP+CuFEdZPQ/GnedJDVikEBH7D
	 6f4lZwx66UEWPInfbN8wXjrH0qshaO6OZ6X+5AKQioCOJxfP9jEeacx9U+TqmP4VC+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602112;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J+NIRGlcAbYO0d+9ZnqjcqNoZHy3edVvCW0h1c74HlA=;
	b=M0X1o8QuHaOJh+d6fajr90Bg4LzMrYnofOLMX59f8CvX3bMbOS13PcA7q1qCrowodtUI
	 cuOHocfyiwQRDZLwuWEjiw/LURTZvE5PVyRObi+5APh7xGlCZHE55/mS/3c3GgaeNYEVP
	 ZmklyZarYJy9B38PvVFV6QtcVIGKQI55tX/cxQ/Jr11uwa4gGfKE6MWJoI3PP+fzX2xeU
	 h4wM1HZcLdlYSmGWVifZgmzeaGLHXFthl3uLmyTVcmtG+S+zzhieyxZ4kHrrbBm+E8IM+
	 qCKfl9Yia1K0OAf//54OFiQydUZ4gitJfaeOxXPcOlRkDyTLedgpbxU8UIrnmfeG5cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="iMqNyS/0";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M6iwZpBe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 398CE606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 398CE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMqNyS/0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M6iwZpBe
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfqgM2454433
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:55:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J+NIRGlcAbYO0d+9ZnqjcqNoZHy3edVvCW0h1c74HlA=; b=iMqNyS/0uFjXNHBW
	pfjcIWpEsbrwTNgFjpAk9McpebFMwJbrSwBk1JPAK7lSaa8FI1JZZpOsk1suhxbq
	44u1mJ+ohWcrWcNXu386yIaiHFiu+A30AVXswtzi7YVNik7evO1K8EB7RGaL+WPC
	mx4vG4/n86wxS3e22BDFjjTvLGrm+58U4Xh8sfw91hcVpJHVPkzs93gQMwojEN9v
	SfF/Pq+uinn0j9pzItp/A+MMn0KImMmpIGaVyNb6LDx35/9ztLW8CejhSJBpxQDf
	m4/rdizT82HNdI42Fh6GyNzuO3i/P59BFvYG0HU2U1VNg/JQzlsUezK7Qyng8SXv
	ydxXRg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1tt7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:55:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94fb7740639so26937685a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:55:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602110; x=1798206910; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J+NIRGlcAbYO0d+9ZnqjcqNoZHy3edVvCW0h1c74HlA=;
        b=M6iwZpBeQpbPXGJhAsr+mexOR4pdxFKWiBZ614TMglB/z0CpzZk9BVl32S3G2JL9mg
         JGGXFOORBoYv4tUlM+JrLRbaglvuNfl3a08UkJtG/U9C16XCnwsMkpb6LaV8ntQigsxq
         FZA7lOtLmXKO51+P3xi/1oCtdmWgeZ2GqxHWAw8EFeeTnSg9ikUU2t3XWU9JWzJAskm+
         UoK9sr6BMeYGQueI4l1rDcD/EQqkaPnZCzTh1OZEsWIP/bHwKd3bJyzHpLUI8kN9daXM
         rjoDh9Ihx6dNN2Wu8rvxqSFurCw5729CXKlZR1UF2CVze26Yy4ivB9Y4SfSUguoFZ3xw
         nJVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602110; x=1798206910;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J+NIRGlcAbYO0d+9ZnqjcqNoZHy3edVvCW0h1c74HlA=;
        b=N7VK7jfRuNPneQNgokB2YjpENzSJW/93yeLN5ksiTgCoEOAXbFEi2yk4RVSKnkFefU
         j24y3J6WDClLSqXp1Pr1O3lfO/cSlWBrkCbNYEk1IPaEPt6HhQI/mo/oteon/ePSczpn
         kiCTZJvGpKcaYVIIw4s4ZrGgr5fzR5XtDEpLHbWqekjtzj9HMCNEf93jgSp0T6xRRkuM
         GRjChicWfq9xg9I1FjO5mN7+Q+HzfqI94wvWTz10EHINJcZdVKK2vUlNy+OIzlstzBBF
         YYCa6AzF0PSsy5fM5Ht5YXZcZgSmHbcpBsDnuItUKFFGiuOqGA417Gwr/a9ra8fA8arV
         GMJQ==
X-Forwarded-Encrypted: i=1; AL+hErF+bbtlgYdySkeHTWroq5iae4d3VgfTu4l2MxbjPJJGREiRYvAXoFwX7HH+z3io7x5VyPfTYiFcN6o8/xjM@vger.kernel.org
X-Gm-Message-State: AB4q+uEGB49yyuYN4dmYee3QThfQMKe+bUszIPyRCfeR38sr3Zy8ROsW
	bFzAabf1mPzapjudzX1PFJ/Frix4NGeCuk84Cs5p1dylnQH8sgrjWjPxrnvB7O2KxpMZKPIabT7
	DPGfaOlVcnrYebni+7gS52/Y76/8X4uPwXnH7xaUG+Ufj6K2DbIEAJEcRJLFNWi0bBWne
X-Gm-Gg: AZFdTZeByu0xddbPXNB6Dm+yeORtoGap1WlDNC5HLV0MTnXV/Z9C+67krA+kZUjoXDa
	sccxx5XF//ICYPjaMPohT9x8zjXRcuBJhLZlGPgcLgMvC0OxVe8zJY2eYeVy/nHyYewrQg9Olcb
	5xBEy5HT4TYVMQ2R/3Zn3wel1QBQXSUJ4LkdInrsnkiNJq9YPyDUDLES6LQnEyvICRZewtdRcrO
	zwOd+CYRdbSfJf6uqOMydUELjnKW9poVewyN2daSYO0i6pqC092wYlicx3rHwhuaKwZIZwvBVA8
	Og3wd9Xr1NBOvpHLSu9QA1CdQyM00W2W52T6N00YygETAZCLNAIe+IDn0aamwpSURI0CiazT8yE
	j6RetMHiIbjv5UvPTPTH1xLzrMxSVVx09c7uxZdD0WLV/Q8x6XNSsJEo3vJ/RsPmr9GdDh8yGpV
	MtX37A8Q==
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr850280185a.3.1797602110158;
        Fri, 18 Dec 2026 05:55:10 -0800 (PST)
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr850273985a.3.1797602109565;
        Fri, 18 Dec 2026 05:55:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567895047bsm244788466b.51.2026.12.18.05.55.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:55:08 -0800 (PST)
Message-ID: <81e29cf7-0272-4f6d-a268-d6ee1e94026b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:55:06 +0100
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: ipq5018: fix clock assignments
 of the MDIO controllers
To: george.moussalem@outlook.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jie Luo <jie.luo@oss.qualcomm.com>
Cc: =?UTF-8?Q?Dav=C3=AD=C3=B0_Steinn_Geirsson?= <david@dsg.is>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261208-ipq5018-mdio-swap-v2-0-04e695bff013@outlook.com>
 <20261208-ipq5018-mdio-swap-v2-1-04e695bff013@outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-ipq5018-mdio-swap-v2-1-04e695bff013@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: emSmXUESNxnOKc4oBwDIYhaIOZ5qGTG4
X-Proofpoint-ORIG-GUID: emSmXUESNxnOKc4oBwDIYhaIOZ5qGTG4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX9CDbUNs835Jr
 rNRIdpEkzzkf2XkZBY8f01/2DEYN35jSPVDY0M48gYD3y9VA2u9yBVSCBsE1O0IN7NysSSA1dr0
 GFK3u+0JHynMlyVVviFksAfD/2HDr81cp25xsR+zGZQIpwENw8aGGklFzvoYJiT1T+e7MOVrvxH
 3h11lYQhRlq7YoFLcUA6PbehtBRMCn3Ge2/Ymd1EDhiL6pYJzWHchAw46gruhVApqnKHlZ4zKJ4
 E6OMZ96Xp5FmG1ZL4Yp3Vx8qVtjHCABRMiqexbUEwfadbm0/8f5Il0o0zj2IiBqqRiOvquFvdfh
 ZmLa+KVeuVFNU4GaVaNmKRs9oF00Fhj8+6UxyMJOiS4bseKmxSx8NHvjJhOBxrTDZfPnmU/upXk
 gF0DfP1abX6PyM9nqoi36PKHU5cuXYQxWzudi5U+3g/7lR0PuKs10pxUwvTdlhGzQE3Pb3IFXR0
 LkPnS5HIcpWp4I0mcYA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX2cFUp71N6Dy2
 n8EK8VRnnUNlYOaHpxJaVN6ixlQNHyrlu7QzzOKuPEYFxx/GQyZJN+NE0hy9PaAf4b9jCZCnMgY
 77ztcItbMkbRs5hJ02bStNXhVdTuH9M=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b253b3e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=UqCG9HQmAAAA:8 a=EUspDBNiAAAA:8 a=RMXTyvHSxde-cw4D0A4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180055

On 12/8/26 5:58 AM, George Moussalem via B4 Relay wrote:
> From: George Moussalem <george.moussalem@outlook.com>
> 
> The clock assignments for the MDIO0 and MDIO1 controllers are swapped on
> IPQ5018. Fix this by swapping the assignments.
> 
> Fixes: 1e2261a669a9 ("arm64: dts: qcom: ipq5018: Add MDIO buses")
> Signed-off-by: Davíð Steinn Geirsson <david@dsg.is>
> Signed-off-by: George Moussalem <george.moussalem@outlook.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
