Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032285;
	b=bLH+wOQkqJ8xs0ovAkKzI0EN8j80BtEmKWLft8Wk3SokQNrZEcpCoOiLwNSU7YFR29KQ
	 WloZ16F+8EbATdDZwUltzYVlYON0d1Uy3Awc8TBKDzlOWCHHlUJurAQovwU8pAJGD8z8R
	 pXCCxXJsI8aNh3VRtHW0m1BN2Lf+srhlCTg/uRV47StNcBvCOdPz+sQ/jPu4Ioblfj25t
	 0ZVP/7ynxOBcHHPdWmHHYbhiyg/36JxekiaPs8Bwy75rEfqMdkoB2zB/tPaB2IqEd3dWh
	 iZb3l24Dtlf/0UtdZrOc1S7ViQ7KEao1DL/e22kPDiSkdr3cqBdaNmEQgqDbBg4+TBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=;
	b=CXaUON6oWaAis/XqZMv2TbexrkJAWhLGWQJD6wJYm4rgJlflTvrVtov1yvpG9C8bBpj0
	 +ltpUDc0kFz17ZAhhJj96eibxPGi7fiuxg7Six7P91w1+TKgBsrYsndQj4K1ArbOPXtIk
	 S0e13wyw8V7Xx2IlKNJkemMmcgSG+gGuo8ExJrim/ldgC2cpdztjT/5CxOMzxk8D9RFMJ
	 yJ0NJxfKUAGxIocVBRzXqLnClD06tZ7Nj0wT5iXvc4cdWHeYZ+jN7QNbj5Ee9IjBGRs7r
	 /F4JVRgEdg7zUlTRQSN5qsQC+mgNL6g+QgnV2fNLWW87tdw7nU6W1jXtRGdnKFX2ZLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aQE4kYiz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="S7aj/qw9";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACECE606A32A
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACECE606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aQE4kYiz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S7aj/qw9
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V2Mj3018036
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=; b=aQE4kYizhQ/qPdf8
	vDBUYQHdKJu8D/ciuAACBQkyA/L5vf1DxX15RgKb3yyGC7fp694pvxabuZMXAO9J
	DuBUZiReeVl0zuDYLhy0UbjxI29qkRYMd3sq91dKGdll9wEvvnJwxQz+/kTSbKPy
	n1WzNnF8ZF15ePiLp4CrDacGr+hKq5NrKKiEIq5kgGrA6QtdefeK8ZtDKF/MhAdx
	+SO73VhMFpdm+/pmBzz6rIloTipm3edCUEbhtuT6RsAr9AW8UM8F/ZjSS/w0/5tX
	qQbMuBJ/PZPf9mIMB1gd6DNh//EZ7riLs2eCGEelp4/xgbg9OpqKbnnqcwk5012X
	Ycok5g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qph21v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:23 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5360b8cf8f5so22398801cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032283; x=1796637083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=;
        b=S7aj/qw9g0ScJW3qNBan4IJJWY/9yof6w2X4RKsdKaXl95Lfxnfvw1aCVM7LADSCGu
         ItBs6f2METZiiuYjfWhK1sk1Whjzc4XmzjMu7WGVanjI3y11DrvQ8NpOJ81uBXSu6fU2
         GMwPNuKjmjL+r4y/9I+3m/bn6+Q1WGP/xZATaGdjI3v9W+uj6hzviPRLmjx06JhXBF5W
         DWpeftqkgFXWC06iouno/4MyohK/OehZoSvCrTQZBlR+2AoNlK1r3J4bRDfoeiMP39m6
         Kvy2iqMZIuubze7KFxi+3J8K1svBXpMT61holPYxRRlpDhkTyt0gQFiwqOXEmJDlmrGz
         s2Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032283; x=1796637083;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=;
        b=kPnq0OAECWPIUpI0hO3M1jaco6fT/0Drs8wCNi1w4oUGVDfAGgBC4OxcrrOrVKFIHG
         F2dNDcrr6SJL6NaqjMSRoKBoVq4nWudw2tabVaUyyX5SY/FZw0AGu7uASNyMGoTpTPws
         4I/UE7X423UJKllQaFtrJqzaGlxupzQNZ87Ss1g1cz7T/551MXM+rpwJlebdXkn+dKan
         IuUSLJMeIduDaJ3VbpksjdKi3Oc/phaFxGM6XWc+eAipUJGhBPJsMexSpP6gPVKgfV0U
         I7UIQKdu3ApWkjU3qGL8FTnta2of9gzauellealEbilO+xLoxqs/fK0Th4es8qP1Jpm1
         nPrQ==
X-Forwarded-Encrypted: i=1; AL+hErH7iv//wFHCHe1+T44/oclI3hHw9ImrxMvRwUFryJCgyPDowGm1F8ofbwtvILB890pfpk/8HPyEKO4P64FR@vger.kernel.org
X-Gm-Message-State: APuU4Z/FwyKNheeJWqoTe6tvQoOvOsDZNwn7pwZISqPTzRLPFszsVvuM
	jNX8EOoR13o6ELBtk5smy2Wsw3k7O6/CJ4IdligJLSY0hJbsiJ8Ffy/7Zp8/eJYMLwx0OfpabVR
	VlQuqh4OsjjH2uFWTGCiC+A7XXVYQGsJfPM7NxesAD4HmLq/j96F5BND+PiIy/XHgGlJC
X-Gm-Gg: AZFdTZf2e58NEpaBmr1x4Dqdn0CSRgcr2cW+fEpyXx/x+iu61JUr1cFeRQfN0W2oUF2
	fBfNvfIuIOoqi7VvXGOZL+9UnNdck/QwcCUTuYNty+PKWhsTUWbw07CExCZoKLDZLsQ3RaVYW1n
	9zIqRWRW3vVg/OBbuv3ZY0OGY6tExSAOZB+YjjLiUqzMBl4ZX5UA7VOK6JVm+N43IMYsMIBzCT7
	08gfGhvUrqtwQu/ulR9e9bwbLaBOyNnfnqtaXHiBq8PM5j/Nq8lIHCm6uxaW+soWL5rOP/h5EKX
	lHZnuuS+MNmFz5BzRVBBkDLuRHeilWk4Ffpno2GCOgA7/kic6z9TYaF+9lZRKfISKXrEqRa/tB6
	yqorBbVtY1M7fbB7Clo4c2iYDWk6rfyhOKCmj85+Ija5M3DpakX+KNs4PyfiNYjK1EN11Xa4=
X-Received: by 2002:a05:622a:ab01:10b0:55c:ce7f:400d with SMTP id d75a77b69052e-55d769e9f70mr554658471cf.3.1796032283058;
        Mon, 30 Nov 2026 01:51:23 -0800 (PST)
X-Received: by 2002:a05:622a:ab01:10b0:55c:ce7f:400d with SMTP id d75a77b69052e-55d769e9f70mr554658261cf.3.1796032282655;
        Mon, 30 Nov 2026 01:51:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.51.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:21 -0800 (PST)
Message-ID: <5f304030-1904-4618-92e3-72bcd00167d1@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:19 +0100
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
Subject: Re: [PATCH RESEND v4 16/20] arm64: dts: qcom: kaanapali: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-16-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-16-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Bkv-4snnlFqtAQkFC9Yjq9s802QF7I4o
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d471b cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Ft5VuHfyEHqlg6qq-A0A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX8G9r9ZBFBrhs
 5PGB3D9GcLxlUrmbI2fpDLfzHBwEY9xtlgYYEjW0ccqE1CEW0h6xHXFdU6Du+cTLdW49davkJE/
 Z8SdxN1rCEVqf88u+RnZoMOfBJLOz3c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX097QYvyCXQlK
 NoVDY7YFdi5FTsMAhAHeJk/b1VPfm6eZEqVejg8YMsNW0u6GVPUbaVCxk+FokP+9bSteyApPJLo
 7RqRQri8fPSyro8LXqMQ6aD5juOjq8Et9rORSXkFRAHI7f5BogAu1HaDr02nu0BN3ulAEg8/inH
 V7gIhObK+gCiw96XxyvOxlcNQGVFBe1cL5RBy1M3PDgg45AJJVnMfmCCu2WvZNXb1hk1RWre7md
 RstmgXG8k9udUvj/V1jpbLK3juhf2GP2lSTnf0r7lWFpWK/NK1tS7GXhGDBKFI8Fhs54DrgpCjb
 KXeJXtWLvBFV/CsziluEUsMT4KPKnG5C97F3VwpgDNeMBPdCq51Bz8MVVKC1jC12BnKiQmHhglG
 6gcMF7abQoAdnX52KzQZC6qd46nJrzhWlK7ou7wR3CA2LZIlk6E3bnPpRCeWLSM5hOEtGcs3W1a
 VcbqLxJPjgQ9DcCjOFw==
X-Proofpoint-GUID: Bkv-4snnlFqtAQkFC9Yjq9s802QF7I4o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Kaanapali the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
