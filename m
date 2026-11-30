Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032348;
	b=Z+T8XozmFetHsmL1XNN8pVuMMWt+rNQ9imig7U0nKPB1oH3RmDJw4YTxnZCMRKDTiL6r
	 KS6rEPsSNFJ07DLUN+Ap3h8TLyUGeExApgIqf5c2zei052Q9HV4rD+ClzPC2zTeSosI7c
	 5FPbSovVIGLGLZM6OHdk8mG6ARCs2+WN34QPBtYI3BjNgy27Hw71/dzhlyOLdBn4HGaKC
	 hMW6qgMsEZCPd/3oYDKFKxLkzHt+6MY7wzVmuktH7NF0NWzBykUmGduAqRziWMIcUEkUa
	 zji7ml0ZxwIlFrCzkJzWr7obLFjNVPb72gV13dv2ACP2CPfAdQF9NywKUK07YtcVRDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=;
	b=1Kbm7WaqfQBEgFVKPWpJeiioWs1C92EeKxaFi5S/CCtZFxDXY8f2gRiR5LTyq8WxW8qq
	 VZH2XV3y8JWhMc7F64gXSWtMKOmdQUFLZEZNnbaRIOAmCWrKBpJ7jtdR0ZWTWTqJl2sY+
	 Gums9by7qfREBLPiPIUyhxjI6Xu25/m4N7aPODLvu8rqM5kljKm0nu8XA2jMQcAs27H2l
	 sMUiIzw7Fg/U9ZLbeHLnxRyPa+kw6aCo9YOTgvlErhT5pcAyOGEWACN7ejXWLHFQSBBG0
	 i7SRbVJ05bdE6I/VdDqLYsAC+jLIrP8z82iQz6I3iDm6EDwIgELRBl06vW8cy02Mo/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STRgnqsi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ig9/qqD4";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D257B606A33E
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D257B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STRgnqsi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ig9/qqD4
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VP7w1359262
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:52:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=; b=STRgnqsi0MwS+WvE
	A2Cy+yhKIQ8rB62F8ZwHgub58tfL85Im8WMHRJ03+m+23DMfULLA/4U2VsexF0M7
	3MxVQSbGm91IAzaqVtZM7+bfXf/0cknlrfCxWx63ctDbEwMRas2gsGeBcxdUBV8A
	xUqoGnWLfD5DHK3sE8zrjR5a/bGxcMk+lT2/ZXhkcWmIIb1KNhh0/Oh1XGDUq65S
	mJ/0j6aU5BRmOKEkA/V8t8Omeon22MX2d7bJ17/y7vmHmJZKoFSQa3a6Ch28UyOI
	E7LVWSKJWK5WyRSdWR/1nCV5TTO1q3zjco8Ve1fQdd/s+1O9yjy4KeJbd6hMUSyX
	e71D8A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89dkyf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:52:27 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso23362711cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032346; x=1796637146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=;
        b=Ig9/qqD4dZ9fFdDJTLnlQOFDIKY95hHIn42TKBkkRYh+rm1G+QQZGcaWovA95rSy23
         VTN5mjwUTQMZ0mHHrDag/0cWB7JgGzRIVe+O00HPE7KV0KtjDsUiBZ9zrCjmgIdhC96v
         IsO5h4bWI3IQROA/8dq0C2P0uEzsdfVxBAVGEZ+63gd3UgTPlAWLLkJfAWVHmymwu9td
         agH4nofzUz4tiFzJqSuJZBt+1cP2MSkjrMdcpq52kgYFCCh5kIR6e6CmDsCcT3tNl8l/
         sXdMAwfiY07FadaOjvyQjwngX6d63AXxxxgzvklYcg/a3nmuKCZL1V2Tw0qrtxQBj/9g
         JBdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032346; x=1796637146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=;
        b=jBN2f0R+01/YU1tIKWkbUpcGJc6ze+TxXdLt1rCPVSgHS2mCH/yTI6EwEMOEwPqb9O
         Dx/+FQgxPtNn8rWxRtfcrFg0kJFyY4zDP7rdVTXSP4A0VEOj+fikVAocZApC+9uiPsNX
         XkOo9IJzrJugeqzHRAJOgM6kA+vrSYxWBXY5fomLQFsQVBb8IgtnZ7YpNrhvE7Hx5CFW
         bRQneCPpLrv7OwH0hXHJBirf4+WYrKEZ15gNcYN3e4cF3iYN6kP1qi62qVozc0ExuMoU
         UCS9iJqu9mouNMKUk8cItRUzAocee57VTmNt7rPXmUoEY/1SQHseaS1V63LkE+Ei4a45
         bkRg==
X-Forwarded-Encrypted: i=1; AL+hErFe7c6sRdUebN80ix7dYY5ZrDWCszIGeYL9W1n8Wm34y5K+8bLE5CefO8hs+XR8xeLRhEjOf/eHtuFPWls2@vger.kernel.org
X-Gm-Message-State: APuU4Z+Pv4I2rTq6/QaiVPxSNE/hcEWrF9mDWAtwq/e/mOu/R/yDxq1q
	diunOYm1MyiBCL5Y+6znghkshhsVRNhgptwwyDizbrhryBEjJYvbRggr7e+IEYyjeRAYqdQj32W
	2wUSjUuXockwyxPZrDpH/MpW4JVXqsLcgeDzLv+9rwf4J5XFx/BawSLLvH1myMdw9ZYpX
X-Gm-Gg: AZFdTZfaLUCwesWxeyS69URBB1BjWKEqNdxC3y18bEAGSzcQ9K+GfoefbBfeHXM7XrW
	uno8+pU0VSCSEwxF6G5kSM5PdmwMskueVPT2lvZio+DRThYt8FxLj7C331brbbIpFe/e+U+2vNG
	MpzbVhvEXSfNr6OQR5RgZZgBkB+hOgIBohx0/IqavognOYIHwWAUxwanxPWf1yjkPgH1YhytpM8
	I2qeBLn/8DDIKwKF43R38Ba0bmbWr31xGcqcglmedvQV8q8VyCr6FbJehgAOaKYcQjWL+lWb2xq
	kR/Akrpl0WGR4NaRImjnef4fHcKrYAIGbIxybQOyWZUq7imIV5dnknMY23cu66wzvjZolPPet7t
	PJk4FrX3g6Bb3s5Ww+DW8O4hQ273ounxo4F7qLv51MpUBr1cLmPI6K0DNe+XeDRWJUwV3JWQ=
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586508681cf.2.1796032346160;
        Mon, 30 Nov 2026 01:52:26 -0800 (PST)
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586508341cf.2.1796032345775;
        Mon, 30 Nov 2026 01:52:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeca720sm1130736666b.53.2026.11.30.01.52.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:52:25 -0800 (PST)
Message-ID: <31d3d138-f9f8-4289-aeea-e36adf2c2572@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:52:22 +0100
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
Subject: Re: [PATCH v2] iommu/arm-smmu-qcom: Add Kaanapali MDSS to the client
 match table
To: venkat.yadlapati@yahoo.com, Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261123-molokai-smmu-v2-1-b269afb64de1@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261123-molokai-smmu-v2-1-b269afb64de1@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: _sQqfQHArbKWBvwHhrvVyU5O7MU6Q4CU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXzFS8+PSGQgeO
 RaWy4kwpN/fujKBpn4JBEK50+ICk+wQ/eaIzMzRZRTHHMelm2VKTBpKZ7PMFjd7TOfb1x8kym0i
 rYG5rJK55Hs7jfUbyM93AGyyT/2pnd4=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d475b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=CjxXgO3LAAAA:8 a=EUspDBNiAAAA:8 a=ErhbRJfSu3SVNpJovMIA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXwENQhv11TRh9
 DpDL+KNvNl7byDtrHYxanc+35y2aBrDfPM8hTQ771NacPb1aApcCShqrDkCciL4BtjqEF0qq58Z
 KsN293GCxdRrzmERQQlNER/0BbrL1hijtzZgHVF29px42W5/RpnOhl345+Tr1/BrMyVcZfuq67p
 RW9cP0RTF36UJI1Cqst6cYGolSBpGTguC7Ag0Pf6Cltb9j6KtvlcITlEUtF9IyhS8B78ls6S4Kp
 wLdOmczzL+vk2yDrvJoicNv7GLzbposfw+OPCeezufFJhvs57HactdOrNvIM+6WviQjqV6dbnzq
 Y4mk15syUrTZ/G5wNzbkPBoxSvznQJX6zhppqGcN93fFh4p2VsbnrbX6HgWOYKQFTr8a8b8tKol
 yo8TfKzzsDzo3BdzDRdsKOSn/xj2B5cSyHZRener6ZjKZmN0bUPzDpb7xQx5nVf11h5p4nBG8do
 cvlGBuQ8YwmKthEwATA==
X-Proofpoint-GUID: _sQqfQHArbKWBvwHhrvVyU5O7MU6Q4CU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300039

On 11/22/26 8:20 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The display subsystem on Kaanapali scans out the bootloader's splash
> screen through the application SMMU. Use an identity domain for it like
> on the other Qualcomm platforms, so the handover to the display driver
> does not cause faults.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
