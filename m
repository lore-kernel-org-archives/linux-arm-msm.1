Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582366;
	b=3MquOTJ0nkzK+O2bb7IWblCN9HN0ZbBIPHSIHdb2eDJO0ljc52Kl8bNErJJyF0X85+E9
	 l3HOWjhaqgchOjxmtTt8mhPH1uVVeTVkhiSsX0/OzVpvTSWYVF026jPeXLK+zwtmDQUzG
	 hylMwxPy8X5GKlZZH7wVRvBHHSaHFpPGluL5lBJDr6H4cMee0xKvwkcbCDmlmCFzoN6pb
	 DKlrF3noVrrG/zPArDhv5cfdpmdier5zgN5FpJSO2iKuiCCP+zMFuv2tEoMaYo4mhe+xC
	 wVXvTFpcYAX3f4vpzH8coZLsu9k/yqM3uIz3j7Iaj074pz2zkaifcC4NLYtip6fDkOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582366;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8U7sijvimKSZNuYE3loLXi5r56GmCyY3Pooeuco2u4E=;
	b=VEQ6ln5oIW6ANziq1065BkYdChmz73loVo1vnrC8cKM+ykYKXJimckn/FJ/I3uM5bThx
	 kSc9BQ3d7Egu761uaIi/0DjQF3yR1R0fVaAxJxmS0BeFMhLH+3RICHxHIwQzAlacAcFIi
	 fdlYmhHMIOwAPY6LseusnrgxoUQFPuXGS6yUnxqKPF2LNonR4aF6nwcx2lanz8T1hj3uq
	 tkKgnmxkqobHaKi+h0ildkV2GRxtUle5WqTkea+EUIxAhnSUZxj10Zvgah5ZThEooIi87
	 0KOYvltwlYQmD+Vd9mxK0T3j2XXYH7AP+6CvXnK0SEfEcO3b8c5Enx7p0WlebWhC8fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AQoYqcaL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Sl+/a9Bz";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCB2606A334
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CCB2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AQoYqcaL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sl+/a9Bz
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q4Uu3189068
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:26:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8U7sijvimKSZNuYE3loLXi5r
	56GmCyY3Pooeuco2u4E=; b=AQoYqcaLsiYLuS1wXSQ7Q39Gfzpe/3x2ULEJpsqh
	GzVOxBWs09OBKVlY+SGptEhFFvdIsG7qjdDVvx5sM0qit6pDD+LIvK71nMcGS2/9
	qz42v2oEZCsjM3CgdGmYcRZhiorGjdDQ0Cnga++VOVSHn2WmyL10rBjw19ZqhD38
	Wv9qZz+MXfkbl5FWFc5F1db5fZa4/31uB/skFFmJwX1XbztdX4lMAcBPEJhqoFFf
	bzYE8Nr6PahBzAwve+lmnTxVoBD/bqNhSilzoRVJbs2oaUTMbvgpnjjGsoeSo0Iw
	Qcf71BmDTJYQlQ+0wFBbspLoPOQf3B2VMd8Sl7ACRriiLA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313946-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:26:04 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f3969a2a7so296412185a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 00:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582364; x=1798187164; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8U7sijvimKSZNuYE3loLXi5r56GmCyY3Pooeuco2u4E=;
        b=Sl+/a9BzT7K5S5IUAv5PxKSA1wB2RiWH6krOwe6bJe0xHozt5sXcCKOEGx3IzGcuoy
         nbju6t2JnKg7V/QVAyMlpiK48W1M6uYWJQp0j91owwadT/bl9lrbZHscFKK7+eJCIvSo
         L/IXrfzUgvBnS15HCJjXebXisyQZyisIn08IRpAMxeFNFJareKdFE73GDnh2sTvXLNNZ
         eRPV5PNa1RNFF1BFIPZ9SqrUjNPuPCL1fatu3wEJ/HPPTvglM17dq6YN+4BuQbKyvyT6
         7V6w9hKyQT/gQtYGk+IcuThj9Nf2A8gkQyMIevORrMdTtHOxooOYJDSVsMJmV9c8yDPr
         deNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582364; x=1798187164;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8U7sijvimKSZNuYE3loLXi5r56GmCyY3Pooeuco2u4E=;
        b=Wx0wWoJkGMzA7UzfRgRMiNSPX+av6zM7HqX8wGwAQMWPKJxmtasAcQqkRl5c48em1j
         NdBnRm/dMIB2ia4hpb9vG8f1rrIKCHAhoPeeG1eLNWsJa7jFpqvjtwImzx/SMM23l01f
         VaAWEZpyyWVhZRjewBbWmTtrt9LIH2Iy+X18Ah2mTwFZjvc4WhL1B2jyAXHQXZp2MVwA
         Y12Tf7xdiedKTYa6HtFBnpaik9FB3LBcMW8kGFisaDyCi92kT8eFUgGzO81mIPR7gDIG
         oW4SUTwjh1xuv3o9xNo6IoN1EzfiAvkXUJrUDUBEclFhxJw8PRAw4CCbFjIxD8fe/X2q
         3rPw==
X-Forwarded-Encrypted: i=1; AL+hErECRMRwj4BuS3/GYnIggT/WwqRIi68dmbxkLmJhDHr7Rvmnk3yvCCvrB3mTeZCpYykS3yUGm9gBFAALcKiw@vger.kernel.org
X-Gm-Message-State: AB4q+uFCbJSH8WOPMEGbCezOa9zee4CuEOMmj0dwafw4q7I/p9gL0vQ1
	Mn6Cxgj7umkCHLEprPoG0Ju1m98CA62G4jD6x920TTCnWAVij5WzbPLb5/SLqehtgkaweFfq5jp
	vfnduUrBoSM37e4WZSSJMgRa/aISltkGErazQ2ATTFs5w/H1p2U2SXmuFmrszhGiJNqalOtjG9X
	ty
X-Gm-Gg: AZFdTZc21Qs5y/9iXNFD+T1DGovh+OjkLvz9pLLaypm8Dl3Qqv1+T/lWyiu7gZmF0n0
	ueEt83ejlZp91XB+Ii5uM6DHRvJQocRb9YmnmDHGtHHTyBH+sTTxPRQKgFe5yq9dcicRV01QXvP
	qyautcGSlQnq+d5pd/HH3ywcv/oetVvXtd4WH8og6lTQt4lgotflDYU/7c05UI+sHksTEWmm/qH
	I4rmCfrTWVSE9aWRoXDrAe3yALWkdnp9ZwKmu9Pn4DAusE0O2MbPUjaJglboiTduNqZVm0Uh1dv
	uIKlFuNT/3s57wqvHeU7BhNjutccyujWkREZWYuGeVzuK/p3Q+kiZh13afMUW1yAkJR6ndPZRWi
	jnhqOfeyyHQEViFieYUWQkrWcAkB32ZjAJCzGvoEQ2cO8Uez+GhXIRcJpBNLHFJJ0wiE/v6TaWB
	4=
X-Received: by 2002:a05:620a:a214:b0:949:b8b0:1b11 with SMTP id af79cd13be357-94f126ca18fmr751403385a.44.1797582363560;
        Fri, 18 Dec 2026 00:26:03 -0800 (PST)
X-Received: by 2002:a05:620a:a214:b0:949:b8b0:1b11 with SMTP id af79cd13be357-94f126ca18fmr751398985a.44.1797582362816;
        Fri, 18 Dec 2026 00:26:02 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0ebf1df6sm8976396f8f.56.2026.12.18.00.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:26:02 -0800 (PST)
Date: Fri, 18 Dec 2026 10:26:00 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 1/5] iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
 SDM845 and SM8150
Message-ID: <2bheqahdj6libs43vgdbh5jiwn2hxjhbaggytceaahr7ujforx@ugvsinyphbov>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXxGhCKlFxaYnA
 m8oSfuyKZGs+4U7CE5J9oo4/MY1X24xVqcQwK5xrKp0mFRH7b8LqSc6gViSqxYw8HqgGFTPmJgp
 I+kOkg9/medNqhcb/IvLwpiXWU3aXjQ=
X-Proofpoint-GUID: IVuCDSHFNB1RnU8h4d5tLcaDgGlD0Jl7
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b24ee1c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=ziSroituFVS_UdLWyC0A:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX/YaSobMXG1x2
 DcMD7+kG2evBNcPlnEo6WXdcWpxsAu603fcZk0SxjF+DCs5ovULOSIBBV4dQNAxkDsm0FJA6XwM
 OGOHwt59HCDSCC/pSbVRvaGUh2YZFS2pgA+nyfUJBVr2xE4s6xE8b3zamviPF3Nx8P+hmXKvVbv
 vu77WG6BQ5v8a1iRyHUE9RkRwdm76L4o0BSJfwJxm+mXqjrR/W9mTC0fskjxcdZxnTTeGbxIP2j
 aQAinB1eMvXslMoU/GsIEgCbbiOrc8KZr0SpwFERjMQQ23DAlilod8YdwQpSd35Otp0d8kKcmpf
 UceUMEE9rLFe7/iVUYsMl6bZFFqthxoMahdQkdJ0RP374pQD1GMkwEqso5e7ApXs7xa2MdVHkyu
 li+8bfPqG00qt444WGrwCOqQMhozSI2FPupvBSIiaOjjB77onZBbYg80jKfRhYSIjb+r2+Ne89A
 QlNOBJVPGT56ugEMsjQ==
X-Proofpoint-ORIG-GUID: IVuCDSHFNB1RnU8h4d5tLcaDgGlD0Jl7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033

On 26-12-17 21:45:29, Dmitry Baryshkov wrote:
> On SDM845 and SM8150 the SLPI picks the SMMU stream of a fastrpc session
> from address bits 32-33, like the other DSPs, but unlike them it doesn't
> strip those bits from the address it emits. The fastrpc driver maps the
> session buffers below 4G and hands them to the DSP with the session ID
> in bits 32 and up, so the SMMU looks them up at an address that has no
> mapping, and every access from a translated SLPI session faults.
> 
> Give the domains of those streams an IOVA offset matching the bits the
> SLPI leaves in place, and apply it whenever the page tables are used.
> The DMA API keeps allocating ordinary IOVAs, while the mappings land at
> the addresses the SLPI actually emits.
> 
> SC8180X uses the SM8150 SLPI streams but strips the bits, so it keeps
> the plain SMMU-500 data.
> 
> Fixes: 81729330a70a ("arm64: dts: qcom: sm8150: Add fastrpc nodes")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
