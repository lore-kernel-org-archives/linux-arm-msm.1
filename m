Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300533;
	b=vGjXzN7IsS0Trgk4MrQ2WKl8n5ug3KLNgffD5EMirvlYwUDjrlcncssO9G2sb7MA/qd5
	 rY1qyHdBQXP3w9I7d9O2M4zHQ1kijlWGE7SRFf3aG8hNHu9+unDS0VKRv4lHLtaMWvWkx
	 1ZKBjT3xLA7gz55pUpaqo42CWEeF4UDBqkcqBLczjIvccn+KFcc5YuMt+l+4bfY9iKNKy
	 U4SkmXW3PC6N1qIsRyLqMNC0PiF6cNEwEN57tM0d7mNw6Qrycg6ZlJnc1UhDD56ql/wGK
	 y6Wzkp/v0aFmjS1p6BQsnMaSXW4mnDh8jWO3HpCIds+ar1z/S2khMr90up8xhcgP4tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gnyJNNIxLjMffirRYfd/t/HcqzP4UPvUPs/mOguAtCQ=;
	b=BeusdPNOffDFjuFrs19LuevnU/Lldn6Uy62h42Q1DsjyXc6+7+4x63YiG0myiMps0CbU
	 tYUOJkqv/ro/hE51DMBLpxq2FAE6CBjK9XSdAxMMlDTl3XSADBZfa50YTYNDe4VmrX1sJ
	 FsY6Y2rLg5AVbnShlnUCmJW/cN8//YAjmfadXBZh6ivqdyA9eLchwFY0U5CGyULdHLX6L
	 5pqbRbZ6cvEAfmnQ3t2/Xpag8E/hqLwa1t0D/Za5lM3At12Sx9FSg4N/MI6dI+DGo7NkI
	 Tph3x9nfjgB+V5hToS4hR6Ly8yhW8E42vrhmohB05aFu1p0dgEFH/3UNA5G6MMYl5aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z23HgXv3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YLt7XBRX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1CD606A338
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D1CD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z23HgXv3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YLt7XBRX
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG4xr3603550
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 12:22:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gnyJNNIxLjMffirRYfd/t/HcqzP4UPvUPs/mOguAtCQ=; b=Z23HgXv3jozj6AnP
	n26Ka+Ola2EGrlnfzSdF9eZvY49UOE+MyXt8d+DtWIjMnq9gUM1M5QAbqV8g0D3e
	9r3dkY/ZUPkwWfoUnsSJwMxrAYuI5CcQ72JIhXRSqZuTz0y5P2JiodgrZH1UiMCc
	FtZzti7zSnoXWJco+nKlmNJTR65CoP3n5HPBh/JVMfr685uZxhbEwmni/qQt5bYT
	uF0ivc3S/PXnmO3selovYu+jKPnmNt+5fAYe0JuGzR6gBAb0xNFo0IVf5pEN7DPI
	nS7k1NKTX/VfQy9ogjnRY80Y5MWz6vgZ9EjGVuWN+iYtR+Wl9Y1B8GAp7IBoPkdt
	JjP2ew==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c997h8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:22:11 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949664eec1fso202992685a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300531; x=1796905331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gnyJNNIxLjMffirRYfd/t/HcqzP4UPvUPs/mOguAtCQ=;
        b=YLt7XBRXHKhVFOXqkFBSIyDhUGRWJx2qWwrb5HPJtKgY9PlANHws52zcG8/Z1+Urgo
         UhEvnS+8eb8b7k81OB7SHbmQyD1vmqcUR/dvqqqtN4g/rSzyxhxitC55wRqH1Uv9O+qb
         aynR+BoV/GLpKhPJGVnXOBfQ0M8NJO5qiyRHdGoU94rR3HehpcSPoP07jjr4QXSDfVjw
         +YgLsWzi/yZLGlp5TCMe+Iky0NPA3VowRcualOenBGxVDP3WaCnIeIB8ctduv7SHyJnO
         2zGqOWjvQ/R3G1Ejr8EdEnk/CPWfQahA+ham/5xkATYina0TxgtT6lLYZ5XrKbLQ42P+
         Yyww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300531; x=1796905331;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnyJNNIxLjMffirRYfd/t/HcqzP4UPvUPs/mOguAtCQ=;
        b=Ul6wgy6ZbdC1LUl0YUf14sN2h7Xw3xapgTXlOVwQH96jy2/Mya72V1iJZ5p447GRIY
         pIwcnP9QU5zaXo+MYPYJ2D1ul+H9ls1Wbi7vbw2X6Lvb7/O8rYN9NT1kc1rdEGwZVKxM
         kzEnoLxMujyrk2++18ZoGXdQGJwHf7ikfarK5gBel4Bp6VGUDVpNtc5Gw/iMfIuI5eCh
         7zrMIWgRvMakUcgMbKTFsrq89MA8/MPEjJbN7wePtEQPoSB8X8m/UcRJEt8Y1VKQZEw9
         98J+XUcPY+tad4x5cUKVoHuL1B6Mhx6AqIaTRQbeVZLlEWRTTtkI/UJkCJiuwKYKKCtD
         EboA==
X-Forwarded-Encrypted: i=1; AL+hErGcQqOjHPNXoGEpDPxeE6YtCQlK2XR3LvKzMGBRpPUSrAO/o/jvUr6xehkiZ5aTYlsNW6LPtTvZsqh1tSlc@vger.kernel.org
X-Gm-Message-State: APuU4Z8orgoVfAkj8+x0vOmDhnl5w3CJI+TlHoGB66XI4a1+FUvGPMy3
	mdtYr4ch+rS+q4adI52hGSmPplnILn3TXAXRGgILHKEDxEQJIIoI8Oy9X45np81SFB1LztrUNN8
	2jpp/z/zdtjnFOaasPdqXqhh7KKrmTXaxHVtR8IDlNr7yVb+vhxtStUIccuTwcwb5Xscx
X-Gm-Gg: AZFdTZd4vS5QCH/fI9GNlrXXcnYwX+zZ7Yo4PaWKvgVchaej1OrcQ1TLLD7jVxMOFS6
	FrJJF7D545RfQM10SqigHiY2DEySyYRV4uyhytryku7VckYD1luipRBH9YhbzfRCiRNgQOBoheD
	zYZj4khVp/7n5krowQzpitQGYdtvv0qCFLVQDSu6l3ZDEoDEnN9GsXqZgdHpLExEL02Z5dxR8zR
	yZGLZ0ndOCKLLZq8VoJm+ErZd3RUTRvDSqI3fbzBnxGa8V4f06OB+t5Ve4DWVSyAWK9mQO8z/K5
	hDJs9DAxmHPjCVtO/ScW6DWWOpw/SF7bxbBN80Yhpc6P50tG8VDNLvehvigKEFX25ZACnECt+mD
	xttWOCbn47JvyGv8s/RYwjgdQcOMj/KgJx7C5xBfPPQvv1yX8pbLtDK/zIYieBmTx9M+olA==
X-Received: by 2002:a05:620a:6126:b0:94a:5788:e842 with SMTP id af79cd13be357-94a7455c1e1mr240492485a.1.1796300530588;
        Thu, 03 Dec 2026 04:22:10 -0800 (PST)
X-Received: by 2002:a05:620a:6126:b0:94a:5788:e842 with SMTP id af79cd13be357-94a7455c1e1mr240486985a.1.1796300530082;
        Thu, 03 Dec 2026 04:22:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370cc257sm16346323a12.13.2026.12.03.04.22.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:22:09 -0800 (PST)
Message-ID: <a180b505-4af0-4dd0-95b9-959266e0d8f9@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:22:06 +0100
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
Subject: Re: [PATCH v5 2/2] arm64: dts: qcom: shikra-iqs-evk: Add CC
 orientation-gpios for usb1 port
To: Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261126104201.1613183-1-akash.kumar@oss.qualcomm.com>
 <20261126104201.1613183-3-akash.kumar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126104201.1613183-3-akash.kumar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b115ef3 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=_FkR5APwJVU4maYg3-wA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: wa1euc-3aAepZ8Aw1KY4nrJkeCBRpw41
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX8TW5LCIQ1DGd
 JL0jiMMxl2N2F5r5cEUgCgACI50i16KQ+6D780fwg99Wr7tAR3qiQXZQB0RYisbVHxcdjbY0ZSi
 CK8d3BdoAmB4RJr2vB+XROO4Y3oz6J4bXLHUjBbUACIMHyRZquDYp7jHGNhV4zGU2B07qkozZnA
 +uVDx8VYdnogMj5ggrUqPYeS5MrbjxtMkmYpS34jaSxYOFvkvxcdWuWMdj1AUzHjkU7mSgPAokW
 PDSb1hwNJaYDqLvlLSr/57Z1G1o3e34+tQ5KBjykW+fKe0uORfCJfhkgrs8UZ/QY1n840ZPfRsk
 Cug7nvWZOkcrDwqc0T8/+VzVCqFFlSvU1rg4aJDURUgous8cQYOJFzgsyMe71Oftyv6Juc+e5j2
 vY96PYO2D5B0a7ZNMk6cvRiL/8s4l02gDiUaFduUojJlk0YgGmxXZYnelHhBzDRnm5p20Rzw/KZ
 tisEFWVNWfNVB/bgDmA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX0HRs6u0iDASa
 T3wMlhBK/6xwJYpuqAXbhbBSEM9N70gYDZPMJ0OPhNpAwFOHJuvqRIqee8ptYySlBzGlQ1+Ft7C
 xb845tATGY0jAZCYf6iUboC5evEm9+k=
X-Proofpoint-GUID: wa1euc-3aAepZ8Aw1KY4nrJkeCBRpw41
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

On 11/26/26 11:42 AM, Akash Kumar wrote:
> The CYPD6229 PD controller has no HPI register exposing CC polarity,
> so the usb1 (usb_1/QMP-SS-connected) Type-C port on IQS has no way to
> report orientation through typec_set_orientation() from UCSI status
> alone. Since this is the SuperSpeed-capable port, correct orientation
> reporting matters for lane polarity, so IQS wires a board-level
> CC-sense line for it to TLMM GPIO90.
> 
> CQM and CQS get CC orientation from their TPMS instead, so they don't
> need this property.
> 
> Add orientation-gpios to the typec@40 node, using the ucsi_ccg
> CC-orientation-sensing support added by:
> https://lore.kernel.org/all/20261124-ucsi-ccg-cc-orientation-v3-0-73cd114e5393@oss.qualcomm.com/
> 
> typec@40 has two connectors on IQS; the orientation-gpios list is
> ordered by connector reg, so the entry for connector@0 (usb0,
> HS-only) is left as <0> since that port has no sense line wired.
> 
> Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
> ---

You shouldn't be immediately fixing a preceding patch

Konrad
