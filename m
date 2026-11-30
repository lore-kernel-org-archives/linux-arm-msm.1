Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027396;
	b=dNSEZjAd0FNLlSmBHDYVt3SstVWjEMw9/TEzTs/Se1bx7kf/4sx3Gm/imDbdJ4Jf2c7V
	 aTWmBQLDAnoAYozJKvkXCfuNkcTxlTOcAbf5b0OdmhkRjN1Xh3eYaF+Fl5HD5P/m4I9MN
	 s/7IHb25UWRN6YfxY5SvNQy/z05pP8xsO5owAPHIv3Uhs/w/73RfRlk17y+9ufO4c9wsM
	 c+VbMDKRs1XpCykRBLtKJ9PAhGoMr0CRz5QX04pZfU/5SiwTB2/oHhF5BWsAMDXAmKyTV
	 S6KTV8Zvb4zP2qsxTf3lIAj7dRCyjT1BylX57K7lm5PSfkyNobHL5lWPevn+7yB6aJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027396;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ysDah6TnaAqYwWS3z454+PmSf+arV50PPrBOzjkTI3c=;
	b=A6pOhBU6Jd52ks2rZRjqEtWYjik28PM73cdKKoTFV4BPQnf9PY0BsakVo0W/ThDNQ+vw
	 pB49rZMWHpzHTNgxvHyM4v9onjUzWT/6dYNBuYpN/1TnAIGllFjuHwE1VjJACZEZKIC9r
	 J6ATSv6f/6LHmL24+aIrJOn8ELk339E9l2eOlKCKPAT1si4oy3aWW6IGgWOfIUklXQ4ZS
	 F29DJwSKDFblbZpRloCQEM6nOu8xSiAtJqEG8P33G1b8GHyB4TIbuc5tFu3Dl2kedTo2D
	 cUPdFqcy1QAJaWFnnggTu/dPrtApaXsA1IZVBHHiRNEtwO5PhEY0F2F+TAbcKM+G2ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="RX/mZjp2";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kuPoLfeQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C13606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C13606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RX/mZjp2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kuPoLfeQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GiNO2450076
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:29:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ysDah6TnaAqYwWS3z454+PmSf+arV50PPrBOzjkTI3c=; b=RX/mZjp2rNG3e3sT
	fTANgrWoEcNEByLd8D2PcH6yvCJxLLZCyxtdSMjJ6UmceMZxeBMaxhJ3SUV4KvSe
	6IgR7B+Vp9C6BF6G2NNyOlERycv8m5vyOiTuPqnni10auQbUQRW62c9o03WlNl4s
	P4+xDxSikuMARWcAc90svQXxBzlXKUtP1ELjKiYMxfEt/J5ZWFaEImK4jUWr1K/f
	7TRgm9bM3M5rpuZxCwDi7spw4GIecqaAmhcw/SOTUr266uNwy1+5tomABD/z0IcO
	x1UuoHqsMUfT6ptLMmddTDjkBsJNQ2d9O2Zw/kt3o/Y8FwxFYmQ+fhOztByagtAe
	oezeGg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpgp6r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:29:54 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc6fc65ebso10750961cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027394; x=1796632194; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ysDah6TnaAqYwWS3z454+PmSf+arV50PPrBOzjkTI3c=;
        b=kuPoLfeQS05yu38Q2Ytk9HZ/YC5a3WqHUAp9oDuYro0GVf/4ik8tB1tcNQ7KSSy+i9
         6NtDNNAM3HoEQ0kRjMWCkvJSrAdZRDUCNLC34DadGt7pujDYZbfNKiN9d2QiQEYWQu7P
         /l8B3soZhQolHMsQ0TfntT8UINWLYsyk+COdmIOG4mKxxshvZTtuh2vs6r+Yh4nhSqlO
         AWL9HWjwcqhp/LoTsInnDcX6FpGkN5fQ76+eEkW4qERiRGdJfxb0OoR789KU/LWO1ag2
         mnA7Sdt2LjoLPiThnD/sUVsSWf//D2ISrNPcMj1MCKKCWgwgRVs2Hbv5mz/cXInj0iUR
         2zEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027394; x=1796632194;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ysDah6TnaAqYwWS3z454+PmSf+arV50PPrBOzjkTI3c=;
        b=UI1dw+iiDfgaoFCJlzJOrn+Y3Sjthxbl0bFUtROkrBTyzqNIn5LMl0L1hFEfXa1Kz8
         wiwZLyfGfWptq/sxI20tcmkbI2+30i9/28MoB0Upqa80rvgcbHYEVA1mTpy4OPEqrQ2y
         FqAERENmLtGTX9ek0Or8nUEyCVv1EAaR4CQuFNhk9tbdtjbnMXNhYKBmtXJ27c+5JVqY
         8u4bXBbuzKIQS6YNLW6vEzr/A6P2IG4R/+Fq6CoOi6QOjK+pYklQbkN7Q/5YCxz3RjtK
         UiKflBc1pqAiRRsKO5oLhp/mkWXbMkZ5D9699ovAATeURHuyfVp0D5dK4Z7FAWglICR5
         okpA==
X-Gm-Message-State: APuU4Z/kCboLnpTv1yiYiJaARAa+yrueBoEOHi1kiyB5A1t9FJFcnwTm
	V3CIWOEmkAicqkHKN9+i5QmPeCVv9ZanOoFT61E/2XgzS6iTvoVwapZuCCLhdBSKf5TSFVYVLD4
	gAYcle1/K5ZIkkiKGWKTeYhGNOAB46nVF2CCn/ppkSzIhMuu36+NEHNo4hyTBrkwvnSUH
X-Gm-Gg: AZFdTZf4/b6Jt6myEkPQfSo/dHZQEr3SoQAzTc7C8bPjRoQmkKHFUZjwHpVpTjY8CHE
	aoXHjjCy8yfKRJvCEI+/2wsEO0kq17NzWH1yBJHy6bAoAnFnMR/FfMU+jV26h9AyqenIVLMYckA
	6aDoaXyFhLiUmqRPmiX1LHRsgX2bGR0N2L4oq2OjI1mdANFR9vNWlVQ5uoD0uVVXZeEUx0tXS9V
	hL7WB+AlxvdgK9JVIJKLm+ysE1GV/w5eziRABnfKPGq8BwBwZsXgQHf6BSylULd7jBF0oCMBAlC
	oGQZh3fX9d+kldwVPTViGuTCarZcAgSGcA+InHFz4L7cS7aSKJMM+n3wlG9ZiDHToY0zGimi2fi
	C3ugYLpJtHOdHDALDbivyRQlWpSKGBUVRxA5OklB2ovZbuODs/XrH2Ye1ZNXV433pG2xv1N0=
X-Received: by 2002:a05:622a:ea0b:10b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55d76ad4456mr574965251cf.5.1796027394013;
        Mon, 30 Nov 2026 00:29:54 -0800 (PST)
X-Received: by 2002:a05:622a:ea0b:10b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55d76ad4456mr574964961cf.5.1796027393602;
        Mon, 30 Nov 2026 00:29:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afed607sm1122695066b.77.2026.11.30.00.29.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:29:52 -0800 (PST)
Message-ID: <7845a147-a666-4c50-a58d-da39c3bd46a0@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:29:49 +0100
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
Subject: Re: [PATCH 7/9] drm/msm/a6xx: map the GMU rscc and PDC regions
 against the GPU device
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
        lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com,
        sean@poorly.run, marijn.suijten@somainline.org, airlied@gmail.com,
        simona@ffwll.ch, quic_kalyant@quicinc.com, quic_vpolimer@quicinc.com,
        quic_khsieh@quicinc.com, jordan@cosmicpenguin.net,
        konradybcio@kernel.org, akhilpo@oss.qualcomm.com,
        antomani103@gmail.com, smasetty@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
        stable@vger.kernel.org
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
 <20261130-dpu_unbind_rebind_display-v1-7-c335387de1bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-7-c335387de1bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: SYLWbntrjRaGiy9AgiTVkL9cNKX0CI8H
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d3402 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=cI1_8yXEIzFkfU_PD-IA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX0jZg+McEUTEy
 CybWnsrtR7ySv+/X+4xKIP865hspMsRDfG1VH+Nb5H6PD5q+GBrBMmamW/ihGNKyLzJB0Aa+NOX
 O2oDO0Yrq3zWfNZjP0gLAgy3t1njoes=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfXzkUP9mq7vgAq
 zYhU/ekLbtYaV3DslMEL8JcIW2+bzOo4oz3LxL6u9yVRkX1eq5pq4yNsul62eLU7uH9QgDgwe8p
 tsPgwpf8B4wmeUBNSIhuTkFuM9B6C05fSbnazHLyWwl0uCtBdn24vqUGeJaVbAP69QGllK89swT
 EDf0F9rx3VeJdmKJRJL7hg+tKdF0lJtMfqEhaWaS4NmT33m8QKGLu65QKpAVQSFeR2a/9CvEpcg
 6X1qbcOCb6r0uKkn+Xl0UOXZeiftBMUllb4NErRMuG7AhvqJns1Ort0B7Pr8PHfYlcjDPWoFgjp
 8lv/te/HMDODutYytplYRnONNLnJmpgJck9W2flQYfe3wGsYNyyXe6J0+Ud6sznUZ6oblP5KYaa
 lf/iP0NwUL342cE4rn6OEI2G+3ShTLRAfD7udTjAP4oRF5ZybKZ1aSQ9kTyAsxec3n4XjkWtnir
 1pVMsvIcZ59+Mu+yvkA==
X-Proofpoint-GUID: SYLWbntrjRaGiy9AgiTVkL9cNKX0CI8H
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300033

On 11/30/26 7:55 AM, Yuanjie Yang wrote:
> Commit 188db3d7fe66 ("drm/msm/a6xx: Rebase GMU register offsets") maps
> the rscc, gmu_pdc and gmu_pdc_seq regions with
> devm_platform_ioremap_resource_byname() on the GMU device. That device
> has no driver, so its devres are never released and the regions cannot
> be requested again on the next bind:
> 
>   3d6a000.gmu: error -EBUSY: can't request region for resource
>   [mem 0x03d50000-0x03d5ffff]
>   msm_dpu ae01000.display-controller: failed to bind 3d00000.gpu (...): -19

msm-next currently carries a patch to bind a driver to the GMU

Konrad
