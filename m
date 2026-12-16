Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419371;
	b=XUhbWlu14D0ZR5c3EUMgiv4sRlSX6ptClb+R5+c8PldZWG5ukfPKmII8ey8uw+jghSaO
	 9+cFRpbbH2ofo73p981DVa0xw2rAVW+JTFhzfkp4161DQoKJsDHKFoP+mS/Va6Yme8CZD
	 wzI2cR4lTgODZPyojoYjXrzoX04XSDVCDCNDvYTELXDe5ucfrmS/n3WcpZU7yPDSbvhT2
	 +Av8Sz7fhrapV0jwv+kSkRBzX2zp62VruDzhU6es3NHilbKNJubD+o/JQcdt4ZyTiByHA
	 ixjmeuDSamWPYl0NVM3VfOYFErhw3pvRIODDHHX4hjfa3EZMedoAVI33FPOcPeHN9MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419371;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xokIggeUdnLxpi9Mbehcl4FuuntdUrl0wKrVE0d7rKM=;
	b=qHEEz6Mario1uvvldyJEzfLNf2teqYZFk2jC9ngMX0p0acjv/ORE6p5XSuluXNkSFet4
	 ZPMPkP0f4LqPJZ9HQc5htTLa7oWXAwmTTniFFgevafsv4rsDsOvl391h3YL4N3fBgkWgN
	 l/Pxwn3I9Z4i3/qI0dVaZIoleT1au7l1lUMgCDOZSGK56su+0FLXUjOn2MUeP4Qw4rUyI
	 ntoZdVf5TFF8tYvAgCxBdXnEqn8m7PykMloawL/pbmWskskfc9Umj93NlwY1BsIHBv1KG
	 ZZWk3f4tqMSBeRfr/r2iUSz3ojyFY6Zhx0j8GeB5kDecygsaVAOSgJ5LXrXc7pFP2Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ia3bMn6J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icW88FUF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0D0606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F0D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ia3bMn6J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icW88FUF
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9XFoU2646073
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:09:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xokIggeUdnLxpi9Mbehcl4FuuntdUrl0wKrVE0d7rKM=; b=Ia3bMn6JqDSi2MVp
	axOe8KkxLsukCBDdBR7VpHJAXkz9tasg2l9a7LzfpwLhzg0bCY14uVnBmw6+JtIr
	I6y/GkN5KbKYo5lWRNicW3wpTzKVLlnyyLPAqX3/GQQalHmXvwKDqiqMUfbve6Xl
	N3zDMqqPjl1mkR7BP1tZ1rXW9qbKHRUjzYRBMKLwVWkgc5nanM9lVogo/g1Q8CHR
	Mn8Kq45frvAGpuJ1mF8Ug2OJbYApinJRxQKmKZ2vb1raAX1as+ZQ26BQZzVrCC1v
	UPF7hZe6I3sI0UiOpM6VZLU5A2oC9Le3ssz3YkoyD8WD2dRfEfY2NL5cC97m+HAH
	wahYfQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46ghxq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:09:29 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53635fe2335so3355451cf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419367; x=1798024167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xokIggeUdnLxpi9Mbehcl4FuuntdUrl0wKrVE0d7rKM=;
        b=icW88FUFVFyhzLfmqS3Aaz1tFpTCGNQFT3FaPYIf4AgkzHSzFZ7t7oI03HlDvClzlc
         UQOReyptjgst9iwCG8fd5bzLyQRxx1pMs5sdSkNBEYPt7BSv6gkMxhHcazWLR0yUSoVC
         1x0ycA0nUuZiASCgVYVH7ZqQIjvIzN1X8bSQyo9HH4OsJvza/WRIsxLTY8YGr7BmcMbb
         L/LyNpKe8CrCmOY+NAWVQRMDyJJ52t6pi89v6V6b50ufM9zQzI839Tcfn42dMh2aq5O3
         m4Gnm5Kvo4rRxhgt7W1TI8dzNFt9Ch5vVIccgzACUeo/anqwInfyM9lMW4sHl+PMHVXX
         hB2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419367; x=1798024167;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xokIggeUdnLxpi9Mbehcl4FuuntdUrl0wKrVE0d7rKM=;
        b=Sb1VgrMxkGIDLY8qybJfZzfpq9gSCnTPyWrKStXYKV+Hcgwm3Yh5Qw7bTznruYUolB
         yLWpS8xGKnopgtZzUZ7h5c3KniqEB/HL3klhxmpL6g/fpByXQynqDO98HgNAQGna22qc
         eAYhdmfEddR7NfXmDYMFSVgNnZ3IT4SHYMLRSDRjUdGuonZaz853+4bOGhwP/gwd+wtX
         EzMarBgLZMRvMJzNhFE4ENEtQoJfO40F+hstGSm38c2RpBG7kV0EB6I+vaW6r0GMutGb
         q3Cvy5dV721JgpML1iCSz5RaFj7FEnJwdwNCfcmQZiGG//Ts+A071nPf6aB72bVdtLQs
         fcrQ==
X-Gm-Message-State: AB4q+uEyXxhjBil3QfdzA5H23DeewU5ZE6dhODQQ3lDUa4+KX9D8MPRc
	zUIAmRLuJRF7jcCT9Q7m6JnokIHLdApR25SLuWSkOFhyKJGi+wWA2B3uwKwnvrBVdRn1ygfwvET
	Ybmk7JBd2wzfx638IveRhFaBW0wXqtYLFc/d0u6rFcxg90Dyf+QEZcK0TsUg0ngrXR9no
X-Gm-Gg: AZFdTZdHnF8Luh05+ta80b7nZCttiuzEW5yRsuJHNCTThPPt4l/FBjUraiPIrSfWj1o
	O4L+uB7wrm5aqsLV1KS3VkFy2hyuGSw13bpPBHRNcH3b1V/LQ8R/lU2SFKanithMVteFeg8Fsgj
	i1jKfF5If2dmSYYyi45ctFHVZckOd91vMx0kRT5IXxOFb8LJEMI4lQrSTHkhTLxOPKuUsC0kUk1
	6eP1DDbuwrh5wXbpWMPqEEF+Ilkk3XzZgf+vMxku44uCusTWojn2ZFaCe8jVYL+XPKaF9ePqo1A
	9Xad6dLZ7VfPPGvlE5foIWiTnkreqjOjjtK8eCKvKIRtLXTURkNRS2n/jieMC1Bj5PTp/GG1mSk
	YGgUcZqxUMh33sUtfhQqwP81MtAZAr5f59dhEr1BaLrqTfMb3kXpJkM0k9GCRk/+c5XpZ1F+PZd
	BXg9cr4w==
X-Received: by 2002:a05:622a:8d11:b0:535:f9db:3b86 with SMTP id d75a77b69052e-5603dca0055mr44264161cf.3.1797419367513;
        Wed, 16 Dec 2026 03:09:27 -0800 (PST)
X-Received: by 2002:a05:622a:8d11:b0:535:f9db:3b86 with SMTP id d75a77b69052e-5603dca0055mr44263651cf.3.1797419366930;
        Wed, 16 Dec 2026 03:09:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cadeb9sm70004966b.7.2026.12.16.03.09.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:09:26 -0800 (PST)
Message-ID: <15135a4e-a749-459c-b672-16d4dde58022@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:09:23 +0100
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
Subject: Re: [PATCH v3] arm64: dts: qcom: msm8937: add interconnect nodes and
 wire consumers
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261216-msm8937-interconnect-v3-1-ad2442f59496@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8937-interconnect-v3-1-ad2442f59496@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b227169 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=tYIdm_N-uYlyOThF76cA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: OkZ4vsXzFftQzjv6o01-dNNYCCcDRenp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfXxSsI95ULK2AY
 9+d+K4cxHDxZfJjeKwLubpQ1PNIt6VbuPhFQLGyNi3HIZsnoe2U1BAjRelpK0MNx0emw6SyV7IY
 NYW53O54QK5R3bcAcrFOCZHxnW7l72E=
X-Proofpoint-ORIG-GUID: OkZ4vsXzFftQzjv6o01-dNNYCCcDRenp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX96egZzMm6YGG
 mWbelJ9dEG2kufeqsXw8MyC0p05UO2PNgWMxdXFnjlIqp/kG6RPQl3kHkfJXgCPHCi9qSvJehmT
 GN+aefifChcAgq37mUALz1lDHxz/rxecHGxLixYFlHGO9RZRPXyz2XaLq651Xinx+ckKyqYSo4C
 hTuSHsS9o0LQvFmnNWTDgDcm+es2ciXbSnDE/sNQomPPWHPbM5XyjIBtWBkJtju57EWCb1wimvw
 wzAtlD3L8L0dY7+8psCIJgrTX2mGFAPtkALT5cZLSGoe6wA86/WX1RJx3zoUd/O2Ev0Qg0di0um
 roxjnFC4kevuZn7kQr9gat8cMlfHbDDJSf8o4IrU3T3JHd7uz+4/JBRaaK8LNTI10fDilHKJFla
 L2E+bcBLhPUVVFiCIfzuyOsrJfYN0W7cPOAeMB1DqOUYwM7xas51mggbjxD1i2fwhYaKYlih90C
 iZh7G4H6dqzywLVPnXg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160044

On 12/16/26 12:06 PM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add the MSM8937 BIMC, PCNOC, and SNOC (including snoc_mm) interconnect
> provider nodes with #interconnect-cells = <2> and RPM tag support, wire
> the interconnect paths for CPU0-7, MDSS, GPU, SDHC1/2, and the BLSP1/2
> UART, I2C, and SPI controllers, and populate opp-peak-kBps bandwidth
> votes in cpu_opp_table_c0, cpu_opp_table_c1, and gpu_opp_table using
> the MSM8937 BIMC/DDR and GPU bus-scaling tables.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
