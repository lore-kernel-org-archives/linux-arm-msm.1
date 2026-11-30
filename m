Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032159;
	b=BiPUFj0hYMTZknX9SBF5cEs7Fqo5ie3PJc227baLkU/UDnsu916qZgQAlmL0NHlll/Yr
	 bb/kHVxZjuPT3ZZLIw84s/gl3qebc5HOUE/X2Cd6PTJhhNFFld0G/Z7VEFJInD6vkBxAa
	 ZYZJaXnNS/n+GJLDGlryRSkyGBOE95YCr418lNNaJuKNwRQJndKzDA17rqvnrYxOqzTQk
	 UONmmByswDwCqCX0PF6rssAeYASVCZe2etALGR5ydszmd/UUi6hpbtmfBHjfpTAuXHv+Q
	 uS1BYtioZ6lr/6cGtsMWmVGcyDguVaaPl+DC6rx2gzzAdiq8jxrAysWDQ38zRgXR/aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=;
	b=HZrV4WIxSPMLAO3ckdoI5S1fXQ9QvgFXivfEyZefZQRNF6ajt6Tg5ynVbKCwta02+8+j
	 2gLOMkgPc9Bh0kI4wxbyoN7X7qX+yksVlf6jEtYmsV+gguKWVxBmQDXeKDZ+l2ToYdst8
	 +KFf6KB1skewMvogvJ3Iyxx78/+GaWNA3U2s8RmddAXx15KxJYdPYaBSCXLble26JY4XG
	 zKzf0usYLdQrreqTmytXtv+6IkYRt3kLhLRwPontztglF3UxuG8YLOQrjRT2Xg/VqVz/i
	 drjOFLsG79x/neX5iYdTRqyOT5UmR+4pEOk10Xk3aEljqodti2h8jxMA8KOivVgzVNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IMtTuz0P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b3FbhVkI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B02606A32A
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B02606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IMtTuz0P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b3FbhVkI
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Ur1O2612615
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=; b=IMtTuz0PuZC1KaNm
	8lOf0zX6y/JWH90j5uuKqElfr0bgKQsZ9wBsNmmujd8oPXUGBnt+PZ+9w/+0MA3l
	FKCtil5DK/FLKyawDMoOZvzJ8BLPPGU9nT1Rlf/vq1EWFFuaGZrWHECwr6rliZVO
	Y87mreHpPhdfMJ1dLDf7Db3FdDBiyKlh3VHHVx454jjr02Q3w1+wYJR9RwrxKS8w
	MLrTtCmttKxHOggUE4mGMk7YAgzJn+mT/kmBjua9rAdnwEqUVlgtReDPHYe4txc6
	FZB9VmFwfLkTGPx35yA4DgjwHNhBn0KT8xMqqlQ+rI9zuyqNBiHg6WAMGa6UFfqV
	NH9esw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qus2bp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:18 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949d87937d8so46797385a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032158; x=1796636958; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=;
        b=b3FbhVkIeS3SmFEJxjeSdlxTjMz4AC2JQhTlsysYczkV8hHmrp6eKstje7uygsQ41W
         2L2ncYtAHphQmPnzv9XjeQYr0LDAwCSz/V8iX3ReZm8Iy4ZeYJU1JecIdtQufptp3mWt
         DukGE0IplMhlbiDRk5Oz4sFmC7nCAkeaLwGn7VYNrtwt7CGTf6J5nd1kGRTz3GPH6r47
         rRlmxaMPDJWNljX6woV8n6Vqy8ftiRPeU42K4guogZImIyIXQ/wMD66hj1j7N14ypiYJ
         lQLooBaS+iYOm/lGArU/HXEhveFhwlo2MBmq+C3lhivMuwPfXXlNDFDdYQlJyjF07Wn6
         bnvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032158; x=1796636958;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=;
        b=C530Xum+ZOU1lQtRQobAUWASrkJCrS7qSEdMty9ACCgRxe20Qx8ylODKNOj+YP6DqP
         LcQ7cc6R6xTH08AX1DdLPUnckfOtDIJrayzZkttbwSEd7MSC4DY0X5lxy4R0h66J4/za
         fPv9gvem369pVVw+knrlyUgDfLXsPFrlQn4kWo/oudvl2ohoVkYtA/XkqQKt7dOxY09S
         dhazXKcrFWLtn3ye6QXtEo3r5bj9Nnwfnxpo5TABG9UHDDJf/reg6L5aWTv/VtYU1TNo
         9pkWfdIW5SQdE+q0dlNqaFL/oBuRjEf8218PaV3+ExhmhIff3X1jEOG4tIYVv05gKRcY
         dlYA==
X-Forwarded-Encrypted: i=1; AL+hErEbreXGyv2QBIzZ+DdGrtqzlcQADSAgxpHC9OF1AMpbrlhX4VZ0WssdB1PFlqLvyfPPOhxqFwW2eqp02Jvf@vger.kernel.org
X-Gm-Message-State: APuU4Z+p3IBN7hbwCDVZzDLXjRkx3aNDrQX5vZBMpXtRxnvqUWekvi4V
	3f/vApJZNiIdP+hMpWTiazt5DEJSgUJJFvTIA8iE0P4winTrk2hagr6NtDAp8hSzw2Q4GLAiPV6
	34G5QDoABBVBMTM28v1wllukWvmgQrL/Rz3pYKk4HvpuvBpvM37vSVVi/jptHS9+xegFX
X-Gm-Gg: AZFdTZd8PKD6nz0ULXU6DyzKjlwT+X7pJPS8+sjQddjGfGYqVjyk3b5XuQckvNXtB54
	y+ofNWM7F0ucTYdgO2f9KSsSzIZUg9FuTcoGAO3trW+S02pA0EOGIAmPHNmXmVQUja7socigR47
	EtjEgnAobMyclwSqPf1JLWiWf8yNKB//mV06xU82ECK+1FuJ8ksIBy/Y/U389D2LlADjNelj9/3
	oZq1jZR6zoUU4jNlTkzFAUfiRBedwzWBT5+CzwP851LXbkyftb3VON17MnPjIVdKHox90yqR9tD
	xfFhHbej54eiVvs62PSdzJn8Edaq8G8ijVsaabRjwt+oNmthvt2Odt2hkkSA3hFVBcU5NirW3vw
	stSe8EmQc5f4dxaETb/RoxhU8PCjQlnS6ZTu/GR2z+ZuvkukZou6dGvY3i7uMSa6EdmcHJy0=
X-Received: by 2002:a05:620a:a8cc:10b0:939:8148:1e3d with SMTP id af79cd13be357-949ba891b7emr5366363585a.2.1796032157892;
        Mon, 30 Nov 2026 01:49:17 -0800 (PST)
X-Received: by 2002:a05:620a:a8cc:10b0:939:8148:1e3d with SMTP id af79cd13be357-949ba891b7emr5366360085a.2.1796032157376;
        Mon, 30 Nov 2026 01:49:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:16 -0800 (PST)
Message-ID: <1d0a932f-8f7c-4b45-961a-49fcd6ffa5ad@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:15 +0100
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
Subject: Re: [PATCH RESEND v4 05/20] arm64: dts: qcom: monaco: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-5-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-5-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: glbQgnizrPEFhlAqChhPvRpng9om7FKs
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d469e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=qhVLKEijZB0Jjr3FI-kA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX6J43Laf+yIV4
 AiIbY6QZ9yxpugmjDWnuEWshVsMhH/dUbEkSkTb6nVIkS/2eOwwCejVa1NFDDOpZbf38t+GCxTC
 XMbblNYTIc2+iOIlwxN7hN4WcnEukQFnC523zVe1ryrAWMM+ousQfi+n2XYL5Z98gEp9piEig6E
 vlDGoqQqMuZJVgr/cYBUIqC0tPLQviG+rysZvEpd2+0NVOupYuyI7WRDMfC33Viuv+KC3pRjOMN
 l1X7iJu8yRMJkSfMw8f68faNMMWb7fJwQbkORHuIPWfTZc2erjn/XaY0U/YY8zMd13WslcWHNk9
 O+pTp/u6WZfUSJzMAn7xFfdJDHOj5abHW4+vhyQBbXWjRTENoeKnLUyBiYp80kTQ3fu5HadgDtG
 qhN3eiAiAKSTwumJ2ql7UQfy9bivUuCVSh4dsLCNYaSBjqOxbOS0hj1/EphcNYuGUbwgE10Pi4o
 Ggdr3TXnOGYhHslY83A==
X-Proofpoint-ORIG-GUID: glbQgnizrPEFhlAqChhPvRpng9om7FKs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXyZlQYCvv1SGL
 kAvspjxJPsMHhgFEaM3QjRKcAv6OZrjhviwXOnhzCFnbcReERA3+j99f7+MyFmp2yb9OcXStthJ
 srBfYN8uuOrXjEPfefuQHWgGOcu+vZE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Monaco platforms, the Adreno SMMU requires a bandwidth vote on
> the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
> are accessible. Without this vote, the SMMU may become unreachable,
> leading to intermittent probe failures and runtime issues.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
