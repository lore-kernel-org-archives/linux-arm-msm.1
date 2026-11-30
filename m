Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032175;
	b=Xat4sM/+qM7KPePSWyZqI9CpsvXnPHuIk1XOd3WkCWn4mM5S3irBvAFuyEGBeA+G1CqO
	 7w5uZ1qvP/bnqgO0VXsRWdg8zX2shT2FaOuZ4i+izliWx13+9NjTy3y2RTIsKYjN7FZyn
	 KUxhjbi9sM4VmeSfdVnVdbaC6921Uw1DpostYKsKGUrbvDV0ARcbR9JHFh16i7jBLOvEH
	 uhXn7K+9ZPXbyEViVwLvqZoEPe34Wqb2bEDmSwvfBbHM9k86/lL7p4rThOLYnrXnsYF+J
	 3Zb+Vwh+zMg22wKhDErF4Hz3BL2e4yKnvlLT//Kz3sLQQgRCoausWqjfHvMDuhpHJaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032175;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=;
	b=0NyHHOL1F+5y4bIbb+zSQX/ldT7fTl1j7Uvlj+3RkjuxM2D+rout8+WZ/7D5y4n5Xx9L
	 FvK+eebNqYl+IJOAfOGg/OJuDu1d1bY7z+FDH4xLbr9ILa6d26lyCysMbAgoJlLPAQy4d
	 kOSWfLszsHZZquJenzDbIquoUkdG2mu5dBp3FZcR800c+nqvKkZ8F90o+kK0VSXUM+D5N
	 xJCW/2uMzMSBqvSwSwwCv+nqQ+Q5bEYh+hRhVO+3ZinJYNSbKgWum0l9aG361sHxvwVHG
	 0QwOmkvRHz+V62838hCTonylPbC6JHj38Lt/uJ6KxN0/s3s+EjH5z2L5+A6okRjioOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dgjFil+0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WW81R0al;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B046606A680
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B046606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dgjFil+0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WW81R0al
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V2Cf3018018
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=; b=dgjFil+05vMTqy3j
	8PLcGOHhmmYdlNwC6VusTIDdmdAG8qDxuA3Kh9fIs+E1RCA+/1qrrBQIie2MRZ2s
	E+xRC42wiE95NW+9p8UYnXTv4lB/gjOEcS62hFcJ8g7gDWl8AuGq3FQjBIn7pdfk
	hZ/9jvUDImM6Y++KnlpVVtskziEifIh7dpaZNePQG93Ok7p/o6zdmNGU5tEt2pCe
	I95PTuBs2+GJTaT5UyqWuvL3FVbxnbcsrejeXFs2py1JruGNdeWLryrJdyKQceKE
	4BW8U2DFCQ1WnfSUiSZn1MUB2EktzpCcEvgcd3KW3RhQynZ/zHIt4G8ooaK6F18G
	VlH95A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qph1pg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:34 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-530cd3dff25so24932501cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032173; x=1796636973; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=;
        b=WW81R0alViZJPT5cTwbIA/m/oRtYqi/7oxNkXHdsuNuXNIh2zzuX3hCIy4DW51g+Yh
         eSCKOpZY2P3rqKrhiqRN5kHkR1SO7XgTo3xKkgM9t46mSgW/PQLufxf/VxlQmrM9/hXP
         hiJ7cnwdcxTci93W8SOMtnsuVl59TFhVfTyEV8iqYfIA4Tn7rvIdCvu/X7u6v49pc3V8
         L/f8I9+MHsbTtrpdpEy0C718jB+dzed2cfxGsTfylH6gvch3VdsUolxjNp1I/NCPmR+A
         ZeXGWD+k3abbOpFVnQc8RdYwQXp4VimzOzLXSNAMkjsDopswyNtqMyckmUMWgYklRN1t
         y7Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032173; x=1796636973;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=;
        b=Xn55+hia1iHZbz/JlswqidtWVDj/cVJiP6jl1JdUEvOTGC4yojDhSVwZNbw2KK9kQB
         f6v1U2Kvsq/A8HebVamRlbWCB1XN8sFLlnSZlhYcdWTS2Pr0UVv6IE1uq7RAVpERVHLt
         aNeEG50D0u0ahpC5y6dA0lVVoCo4bGrLZeQ0wsAOOSgjc55Vzd2w3XXNEXZ4lrtYalc0
         kMX7QjOlzHbaiRPdGYGPJMVTpb+vUzzhJNUVeCFpXHno1dZb82Z1VTEXWu+VzDMn24AA
         KvKmPc6i9cGIIt+7Rg1uAb3i1xeoGlyY5Wq24nubXxefq1kdIDE8+gIrfvM9xWhuv85c
         40bw==
X-Forwarded-Encrypted: i=1; AL+hErFe9D3Jau+0BKcdUAqUBp//zHZ7VhsWFk/QeKoEn+Ts3iqXNELSrGvUGVuUIB06MTOiA+vW0yf0WsfOUm/w@vger.kernel.org
X-Gm-Message-State: APuU4Z9+Drg3AGrEL/wyNRtUyPbNret5XQXhqkscJCykugkzTRK+sjA8
	DhdKfYpF8v0r1Bu/cXTuu10tkwrclERTP6idbw7OSpSCSpTzbfQ65RmBpDMUlGkbL+WUxEztl7a
	RcwGOFS0d6GWZ/uO+DPx1Ab+KaELbkk4J++S5/MmQFmlxdywKYb86cOkOVxm0z9J66J+7
X-Gm-Gg: AZFdTZc55Ldnd3p8c3oXDjqI+H9HC9i4W6s3XDi4whqwxEhN6B8jcGVL61KQ5S4oIQq
	tkIRMknzywqTC0i2Uf0ISLEe76iv/YZXkervCz7WZyWkjrBZ0+YUjcxmAIpO2bkgVgbwBPv3EHt
	aqa9A7P97mvls48SqG2KvWBG/MwHBvbZx5x5H8sLtVSsDWNpUqscf6ebGVYC9pFUDjg6SIPuXCr
	XwdtuGAIPX8nRgHmKS1A6YT5ai2pBkKTjB2OhfjKnzzg2Vvwbq2LttxyeBnPACdttNNF5gMLfUu
	sMIJFkiKh//OSxEwTMoyhwycQ2QZ6o3kagwyZhCT7s7x8eKi2ln7toUpCVcb5qZqosHwW5pHTS8
	jJQWz6nq/znp2BUigic5b7iHvNHCw4OYaS1VtNQdq3GRDNH+taiXAaYGdKiQF0yVH996bQT0=
X-Received: by 2002:ac8:6ec1:0:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55d768c9f37mr618782351cf.2.1796032173492;
        Mon, 30 Nov 2026 01:49:33 -0800 (PST)
X-Received: by 2002:ac8:6ec1:0:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55d768c9f37mr618781971cf.2.1796032172982;
        Mon, 30 Nov 2026 01:49:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:32 -0800 (PST)
Message-ID: <45f18994-fa80-4ff0-a54a-0bf8e32e676e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:30 +0100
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
Subject: Re: [PATCH RESEND v4 07/20] arm64: dts: qcom: sm8150: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-7-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-7-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: DwsKRfJxco3nqdlqxIYAXHImPbK98I66
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d46ae cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=eTvmNgPZDR2eqZchzDIA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX55gwC76UP389
 WBth897uFuNlqire6txWbgG7bUjWpb4EmiOnI2wLH/Gn3BGvQ3+mKYcBY7/rlrj7StAviJf1B2i
 zmqKso/eUoas9ezg0wIgmRHqe4OaqEY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXzOD7OmIOyUpQ
 3czrb7j2seemhcI3WYFWFSVuPfdkZll/vBFXlhU+CB/WERucD1sOpZWndkuyiM1kUiQQgtRk5b0
 umSsM1HTZY0gsIsFgvEuXHM2dHk4czNO+4o2y1/hKuT9M0KNFxC0hDAF0ZasEgVUuQxJZZbfR5O
 m4NP5sof7ZY+jSijvLzHPc46eWk0nRy4gFo6LkbTdmgxiIlCaNhfC1VM1DdP6gzVdpnTv7t+Xb1
 cavUFquk/7kdJQJbS3Z0C1mQT38BaZt2ApIx3sbcGVE3tasXE3cUUisQ/xdnV2DfYxRll/zsJhQ
 bdRDfVWbR+iy7AORex/95yZyPx4AXj8quWVcZD79dtET6yaUAin0sZ3pStroC4RkJCZBI738yEb
 7ATh1y0hsPm0MgTrE0QW6UpTSnZ4I0NFrjF1H0zpmICefyiA/DoElJwdzrmNEdKao4pwW+kxn4C
 5Lbji0bi2ihtQuMjrVg==
X-Proofpoint-GUID: DwsKRfJxco3nqdlqxIYAXHImPbK98I66
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8150 the Adreno SMMU GPU TCU is a separate hardware block with a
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
