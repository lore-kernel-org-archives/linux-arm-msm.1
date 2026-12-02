Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214534;
	b=rSVNl7xltFMqRKTGIfGXfWqpCPew+9ipKbKZO2u72TPRd8ix5USJra0PyNYxG68sFZTK
	 dV0UTlNNODZ5gSmD+s1gG/0J/gWUmSFyVaY948H9JOpARK/XELyGQC6H53c4KAyWI4mAd
	 BGSTZsbZsoE4W7+pVOAN86ikSiVD9DtahWkGlS9QeQz7lVcGIwzOy+wBJnNcxoYeqH5ET
	 6IQOxVlG9gx0YLRx9RsxhHiG5ZD2X2lEv4yh7yat64U9en/MDUNysJv5tkK6go8n07wRb
	 fq1K4fRmHkK5WAnZyclYCbM6Zdz2lVoxrUDxpW0jMMcjSBlvHYyvMyQsePkhx29+IjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214534;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4pgZCjzUcukp9wlpoBadxjHnVT+piyjbISKO9B1iYlw=;
	b=yWbzPG2vdz//MTfhoaz96K2TEHX73IpfqN3SC7RenlGdChzEE70OPCuncBad5B2yFbKK
	 UcxMTwdZeZTtQDwl9xhBkJ7QI9XWOexZv7TkeqPrCC40HQtmpfSL+1s8MQn9sxTihsUKV
	 8KUgfnF8RKGxOGj/vZFf2rnXjJLI4A309bFQbhEHTkhLy8pCiM1BC7LQGzhsHA0xi8ecf
	 wVn7zGjN9X9sGQ5mXLjPN2xD0mwpXpy5hUKCJQVv2Hxi9UjPKDp+IMSxIM5aahYvYUqYX
	 xb/X/Ov6+dlCEJF5Re6e0PRS7szG5eIvMgIFT1068hNBhsLLyjGxkRlJR6ygveSuesg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dm0J+yA+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V5AgX/vL";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE95606A322
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 12:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DE95606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dm0J+yA+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V5AgX/vL
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2CKn3C018888
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 12:28:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4pgZCjzUcukp9wlpoBadxjHnVT+piyjbISKO9B1iYlw=; b=Dm0J+yA+ZuX/S2vT
	MwUUkUzQrcH/zq30bu8T1+uRdrmTIglspc0AeTImwHUisWnSKV5CUPTZsybjerru
	GSG2kJsDlwKO6DM7Ofz4u40PLYgX3fTlx1DhNRDXJQbVGEPdS/yZ2zBcbQYF2+0u
	z8TR8uSxewEPwfjpkfdhA91WvAeSwXXwYeuBpQrg6xZ6NPn3v3FFe+Uqk15Vp/+u
	M5+8bwhXUTBKbhFEW2o4uyaIgNk6IhVCSHxOo7w0joW7MoVxTXMzItdewxPeKpQY
	iUpDgklcxQFqVPXDsX55tvKRey4dapMw6MuftFdcWl88txpBJIaG11UQWt023MwF
	BPuSQA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0bgn7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 12:28:52 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93edac5877bso189619585a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 04:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796214531; x=1796819331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4pgZCjzUcukp9wlpoBadxjHnVT+piyjbISKO9B1iYlw=;
        b=V5AgX/vLAEp4KJnJ2yvnaRt+cu9jToxoY/WmNSR5e+ovRNhS74tUqYyy2QlWICKjVs
         EzdngbF9D7tigF/1Dnzq/WgOgh9F2OpzIOmYkuOib6YqnGXz6sqWsGYb1TiqpRZSlFfD
         DVM12J0WKhFbH9kDB6HwHShAvmtksCJwEG1QkegyEI5pbiV/r1jElmbkP9TsCaMrUyZI
         ro/DVn9j6u3sWI3yTi2QJZap+rmkUM7dgFjajCM9L0i9QN87nUdHHrZ+fDZjQgsIy0Dt
         1VOc34due3MmP9nloyFT3pw5e70z00fO4FsEEnyhRtD1S5Ti0WIKSENGzfVLk5wUELiq
         hhrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214531; x=1796819331;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4pgZCjzUcukp9wlpoBadxjHnVT+piyjbISKO9B1iYlw=;
        b=Gj3PhTkf1+dy3AWQWS0K74zRjS4sruA6AJ4tHTuvsfaD9a6xMXZ/FRpCHQnZ0vlKtB
         Wnircs1hakyiqqmTG4rDb+vkOJOeH67Jfs7spPPmw66UrL3VZc6Pl6szFevUpGVMJZK0
         K84QqyeIvGwkKqM59XX01+2Rpeiku7Z8uRMuKtZ16NhtG0cMBWR+XjMBR8lpr/w0EeOV
         fT9dPtpQyl9lXZduM1MWlf7Q6LvDeWp7LP7ARZK+tT+quZTbRLgMBZD12g/cgqObCQf4
         efVukFWMQ5C8FEVuA/d53SaowopVZJWdw+7KayqcittVDf04wfk4Wn4tpGKQMUlo3j/t
         uTUg==
X-Gm-Message-State: APuU4Z8ypEXcHCdmsGeN0napzBQZRUzCM8DpFFbfMJYxNOdGo6EysoUT
	+b8Geft+ZcajsCDx7zGYLAspNW5CznF+jx30GPy1GLd27l/OyQh+jbFpm/E0I1o/C5ZdAuvrQf6
	DhzxupTrglbXpzMztLkUNNSR4Ysuv1MN2N+THSLvszwCbH0aY1F397WTlCNq3oMs2sQ/E
X-Gm-Gg: AZFdTZdWey80TCwtDKqdaab84CeVuKYc+cIWlZDWKi6VLoee0/SZq3gH/0Iz6tIiWz0
	scLpOHIWu5qfgdoeGhPULbuHJ2voePDtltYuS9sP7cZc8hK4K+sKdqZsfguWJan0D6ZTZf75hNE
	vl/74UngFxRNxWARpQoFttc7eiT0z6oRtIn2hpkzjUokTpfQOLJMgWmbGmchou4IEQXHkjeEHe9
	FF+vIZLZUzSLA1ieX0K5C2iMIqduUQj4Il5cI0zSquUppssupOPDp2P/DUB9blDS9hcOOU4I6MT
	9hMqhUGXF6TP9eBNuRcAt/WaMzmQRkptXj4R0h6ClnRADlPZ5OK4l3gHgoxcSicIuk6f7TRbBnq
	i+yyQhCMre4Ny3JvcF9DA4T0tDg8VgBkLRBqsV04QMLKI03i0USeidncNo+pKsJCrwW6veQ==
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr7097826985a.6.1796214531468;
        Wed, 02 Dec 2026 04:28:51 -0800 (PST)
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr7097822785a.6.1796214530992;
        Wed, 02 Dec 2026 04:28:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdf022sm1322536066b.67.2026.12.02.04.28.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:28:50 -0800 (PST)
Message-ID: <833f725f-d4f9-43a3-ae27-7b54620ee522@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:28:48 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: Add X1P64100 dtsi with fused-off cores
 removed
To: Dale Whinham <daleyo@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261121-sp11-x1p-10core-v1-1-5fed8ce846c7@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261121-sp11-x1p-10core-v1-1-5fed8ce846c7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfX1nqrk+bB7czG
 NGYskSmrwDA19oWN+5DAII8zRcAv91HPPSl4KdeqNFsXgzs0ydQNcGshqlRfAyl734uj4XuHYPl
 eEO1h88aetj9KP1MrVwuZ0rSa7fYjXXcmXR6N38kjeeiLrtYrqyMnLe9Z+5LLLXABvMF1DcX+8F
 ruL0eggZRUaxEY5YtLml18phcZzdAnsHzuo6mtOgDPETpHER9zsW3AUr1sapD6ub6xh/3k6ayXX
 oe5vc4pmpAF3byjvWr9gaCge1dYd6yvyaPO0NDCemKWUwHx4DyuND/VqsqMtKr7v8AQfTXiAf9L
 xKNCizz51D6Qou38JWZpxCgknETQYtPwDJYe6rSbjuFM6uS6jy2DS/QlaD9fGsNyDBS+ihP0jPw
 sHng2gK3JFfefT7aRybJDChWi/XliqTOekCvThSTxNtXckkWqZsdQzotrnBaPPaGSmpEhhPwPHa
 /ZsOijVR2nFCYHLPHXw==
X-Proofpoint-GUID: LP2oAR1-dhGU0zAQy8GMGYMb_UuaKUEI
X-Proofpoint-ORIG-GUID: LP2oAR1-dhGU0zAQy8GMGYMb_UuaKUEI
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b100f04 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=4QxeJVu0BzjhmkE5e1wA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfX0ducjwfk0KxQ
 bqrhxG7hrXgOOEwXbatDZRO1YPwvnmpPa9w56LSGfAlsujTrg1oeWiJH2AyXLjgi78xwy5H0o+x
 U5fBNADkonZ/CZSeiYz0agWgiIPRsRA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020049

On 11/21/26 1:36 AM, Dale Whinham wrote:
> X1P64100 is a 10-core binning of hamoa: the last core of clusters 1 and
> 2 (MPIDR 0x10300 and 0x20300) is fused off. The Surface Pro 11 LCD MADT
> marks these two GICC entries as disabled, and booting them via PSCI
> fails:
> 
>   psci: failed to boot CPU7 (-22)
>   psci: failed to boot CPU11 (-22)

I wonder if it's always these specific cores that will
be fused off.. I would hope so..


> +++ b/arch/arm64/boot/dts/qcom/x1p64100.dtsi
> @@ -0,0 +1,20 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026 Dale Whinham <daleyo@gmail.com>
> + */
> +
> +/* X1P64100 is a binned hamoa with the last core of clusters 1 and 2 fused off */
> +#include "hamoa.dtsi"
> +
> +/delete-node/ &cpu7;
> +/delete-node/ &cpu11;
> +/delete-node/ &cpu_pd7;
> +/delete-node/ &cpu_pd11;
> +
> +&{/cpus/cpu-map/cluster1} {

Please always add labels to any nodes you need to edit
> +	/delete-node/ core3;

In this case you can add a label here, like cpu_map_cpu11

Konrad
