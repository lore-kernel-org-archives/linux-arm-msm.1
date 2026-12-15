Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320824;
	b=3TxKRiTLgt4qHLImahuLiejpfGOkU/KkF7vp8X9NBKO8ajN8opvWKY9t7S7PE4OxiY72
	 TWu86795JQPwaNg1mjLNmANckXYueLf7zpwYF2fPnaKOEeKpm2SahDNr+xvzCXhK/o1Eg
	 MYYjay9pNqflIY5vNYSn1xoEvCDfPuCc7EfXf/pKhSZ6CZlgezFZbhNSCCC1+vv+GVpQI
	 /n0NBCA/7TId1U+4pvzqrrrQOwsR7tIJ3A3s3Z6XQrhHamSGQxsOgxA/p6T5F3R3yKtob
	 NzUy3EhhRKbqaOBKWuUMmzC1AWyJOwV5SS5n+zhagXLhgJQ+1ci3ahcfncQMpI414kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Nsd2b2NpETyS0Mb6kC6yPmxecw6Z5ygoaZ9ZJXAPm18=;
	b=19dsZopyy7Axc8YKNB1L8Tzqn4aL5ne0hS13eXfpwbWIPPXdLAWBTBEjT3jVNzDRPuyy
	 niQO7/jugPOF0tzZspl6vB98aivjYFBam/mMmrVWso9XdtwjzrIC5X26FANbqnNqCIL3T
	 5EtrU4B6fxA/o9Lg/2LQkaNTTAp9Lvdu7JrUno2/qbb2F5iZTCUdzKfr8KfO1n6Vx5v8f
	 JoJUcKUHC4Qd6uZXWro8+aL1CWPPY8tezogUEtqnYKW0IRFiMZ7HYiGvB9LcDcaCUA1jG
	 rKHnQqNhseTRz1hboJoaG4ZpMhHsZI3wxcskue0itgtRM9DTJ2ko9LnF8RJGlIDwYLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OQh1pXfZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="EEzX5/RU";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18FE5606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18FE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OQh1pXfZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EEzX5/RU
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4ts0X1465320
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:47:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Nsd2b2NpETyS0Mb6kC6yPmxecw6Z5ygoaZ9ZJXAPm18=; b=OQh1pXfZewBQXI0d
	fPR9YcyDUvxR4y4w316e4em6BJFDy63pKNVSX0ICn8l9i4OarJ+jyHx+Z181OdFm
	sWGrQiX++J/jdaefl9xbQSd/hiJkYh+9GqqCqDj2teWo7vCcX9v1jkU9pZ3b3Viw
	deYvq4QdS+BHsF3nkljg12bacLd0U/zz5bM1hZRtkcDmPZYIbx72G4RVKNdWm7jV
	UjbFyMGF+2BOYguFEKpXmiglniQ7P6XCUwCaUsw17rq1PyNJ/G94BVnTSwfziozq
	cCHO7tGR0NTVbOxEnQgZKue/ysIcp5Qyu3IE8aBKzam71lcd8lwoDb5Ziq4Qvb+j
	DYoOXQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40k04-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:47:03 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b58410c467so632210a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320823; x=1797925623; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsd2b2NpETyS0Mb6kC6yPmxecw6Z5ygoaZ9ZJXAPm18=;
        b=EEzX5/RUui3JcnU/syOBc9PUcRhzX2bSlD9Ed/Ipykw8iXncN1kInln0PUQQIFdnsZ
         hZZvds9MgqiEPkhb0UwJlwlWz9UAEp0KNUgEFJcHTigP4flDhaXcS5nF8+6CdCcZoNjY
         cP5jbhB60jJT2WVXuPyMk3Ab7NcKXEraIV6HB87IZZ+HwX4qsa2yr/iyXof2JnpdUWAM
         fqlEIp42LBYYezsFm3Jf3PU4KHQa68VQxLnxaugLCSgpQTUqyRDFhTPOgFBOQyJl+b2c
         1ZZ9U7dBGGL+ee0HWvfBGoE4faDo3lEmqs0RaShFEzhpKQBM0D1bky3rHJMdiaM12zbj
         tW/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320823; x=1797925623;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsd2b2NpETyS0Mb6kC6yPmxecw6Z5ygoaZ9ZJXAPm18=;
        b=LbSoYi2AqF+JoLCxOSSgI88uPLooaiAzcSDetOaYvDfrG8E2towegJIgCam02c1rwe
         pOLONrrEAFJ+nCUj2bAFlhl16k42AwhrkWuL0oduOSDSisuisnSAs3oPnDcAmDzILGuZ
         QEUNDUoOM2VRR/0gYQxo6MzL0st40yDZGmPCEXwtSCVAgbpWEMALr3fTPwkJNI64DF2r
         Fp/vblgUUs6jl9n6XVpm8uWye9XNseWqaPHG7YjjbyQZO2IsuLTBvlhSTIS9Xl0vfZbG
         Be7d+r7+ofUwLVsgwbLnyTdYktNBLxWmTvCGcoVNBQz69CjWjVup2oTdL40De52nO9qq
         bGHA==
X-Forwarded-Encrypted: i=1; AL+hErGRFwoSxJV676S5sWG6sMVPQzDy8uj3+aR2yVX8UilgfcAD4vbUacpZ1S0GPtWFHDYmlEUbsDYRgOU0UrTZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGccsy5HBWiTfURG1oYJXTvDCNW9fpazilRgfTUWU48LGRk0oAw
	16NrASZJdaaOlRIAhn300c+fS+okCEpqyMUv7pLbCPn39lzxh8OHIW2eAXVORre7c169v5/U74k
	j97M49oCfXBwNmrL3oPKLczLA0wavqYAdj37RjxqNXcMFx33tvNSKrAj4rM9JLHTmnQwD82v4Xr
	H8
X-Gm-Gg: AZFdTZcRwbsNKBtwqqZP6eeqBjzQvoSzcJMe+Vsw30iaDJEaARjmAMFTbUnhA4Ej66G
	TvWUX+//xoLluYOcHSjwm9y2nKFrAQCOhZygib+LNnh14Rt3g1ZEBFhJqimH0M6pqx0ue3xMwUC
	T8RVpv2inOEi2PS39RiKz6F8URp7944AF8ZYfNdOaNKoU1s9AFH92ybNU+a6YXixeir3kYsHXmq
	7SFz67D0A4HBJ7JvSn7SVkA6LxUOTukXlAYJjakzCOAKHNThZG1+/GLEp6cenaSTSCePE7TQOjx
	Qw87lSf9jlC1hN5MV5il/4N8b9vV73oZp6+2jBKPeIoXz61/Vj5gXRJcissndW/Vt8dZgkpsHAj
	Fx3mHEWwBMlCzzlcclWShisOnqv3ev4gtSK7fwbEmKO8ZZp5KNYWn49IHJLcjk76wwmLKhc9HE7
	bgGMs5pHRH8Icf
X-Received: by 2002:a17:90b:398f:b0:3b4:f260:72d8 with SMTP id 98e67ed59e1d1-3b8ea028d45mr7600136a91.58.1797320822788;
        Mon, 14 Dec 2026 23:47:02 -0800 (PST)
X-Received: by 2002:a17:90b:398f:b0:3b4:f260:72d8 with SMTP id 98e67ed59e1d1-3b8ea028d45mr7600115a91.58.1797320822304;
        Mon, 14 Dec 2026 23:47:02 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm1103317b3a.39.2026.12.14.23.46.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:47:01 -0800 (PST)
Message-ID: <66c513df-afa3-439a-9d99-531f363cf660@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:16:57 +0530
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
Subject: Re: [PATCH 09/14] arm64: dts: qcom: milos: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-10-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-10-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b20f077 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: 2PBTfIAGNVxE5iLt00IpvS2HUAF3t3jO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXzR0vRtDWzhar
 1ShX8x+UYsvSY6iFFHcdvTxuRo7Mv7Ho17ZnW2m9YvLFZrnodPsnAMqHRKIhSkEUHmkBby/VkRY
 PJlNbSEzFLXGVERMKlr0aHgMlT4xdxX9Y6yEIFgecy2whSI2NxJYJ4JJciOG22YvYmQoLtxKqQ4
 JoC5myABS4QhO/F6gpyTn1DGNkvecFtZGfsF1ePVqu6iwKxkJC3Ilr0qw+1bBDi8bkyYllSHJtQ
 s/X6C/yQP9YqJDj65P6ULG3W4XUiaXhsUXs5bDBEp9lLRLsuObZYUisDYkNvSKk1dWPw2l8lgE1
 lFdtWomNgtQv4kzsI/eLNHA8AEZ7kRDRFrTRrImIp9aIVwRfnOiuGN173slxYexnsGRQ65WT1n+
 5+mUn8ZbIcZSkfUTdsiL6QQ2VbbSXnTDkPe7CDq9he2TZS+WZsZMmP+OJRGCgp2DT421jP4fztl
 bWkj4tsrGB9jUy8PiuA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXzkCSkSPnulao
 JiqfZfYDPdTS3CskCQWuqhbvpeRYzXmovBhl5gHjiL65DRDEeW6XNrHjYZNvkolqoLzUE6zZkHh
 /2QArhhTdBFzYu9vXmQegRSnFwelUNs=
X-Proofpoint-GUID: 2PBTfIAGNVxE5iLt00IpvS2HUAF3t3jO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: a6a2c01db720 ("arm64: dts: qcom: milos: Add fastrpc nodes")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
