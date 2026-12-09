Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825866;
	b=ozU0CG+jRc03/J+oUeEHj4qQiAljwsPYLpmXeqkcpF0pNVeVpGzdx1Dckh48aJ+eU12c
	 EIBq7JPKtw6zfnReMtobPugGsP1nvHFbuYZlPV3f5Y2Tkc58EYZszsj0aw2o0CspVDxFq
	 wEEW2IHZQ+uGKj4k6QBWdlYdnsuulxQ/8xrGr4EJcHxKmvIr2zHv5R2yVAaunpMZhB9y3
	 edoCjaxcOrim6dO7cZKNbV5UhaEdtPRgSe5YEHs8LyZ9nC0bOOTMxabyrJuZCnAZEEWbN
	 wOHB8Oqo3VvDMDd8eKt1d2KA2h+dXqBghU6S6LoezDUz+SHL6N++GeemJcruSFnMxLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825866;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
	b=IFYVHBaVq+t29SYvoe6QFvTefgTEqJnL8KbQcepm2KG5obUlwV1uNT6jHvfAabrOEt+G
	 fLv50aPpkDWYQbevPJwqcfPksn+mYWDRJAAJ9KEt0Rkd5UC0Btgsr6XgklkKdN1+hhFYx
	 xM8JzFfymnUNdaNC0YpJoteWzKFNxlWsxamxPjuN6YNj/d6uCTNl1U98kU5vj3eCDrCAh
	 ZpHmr9D6VQUemLKaV7I5Nx5GMdEB8o9pAhn93thESrUDj5GlXPOxqDhWprPl0ra/owUZa
	 0YZVTFbtsSd+2aYSx6ZILtidP4zpkDAnTaYDj/x8dzDbvSYFPF6ko2ansPKC+ci6cFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XreYaFUo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkB45cax;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA12606A33A
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA12606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XreYaFUo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkB45cax
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASMtl1498667
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:17:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=; b=XreYaFUoZo2nTUE2
	X6CQhW3Na7l42QQBltiyUlmLJP1lsnfoJyHeGTmkgo4Aw6KPAyNZ5hjJY/cxyL4S
	zSWPo/tvl2DddmRInwBb2ELOTO3N+525GRjTthxlAYKDwm7FE0zu84IPa/VDrh2a
	KDoewPdrwY69BtX+d/vyCvew0WD7L5665nLBHfn32WDV9IvoApIPgSWjJPMV6pFu
	NJVwf9lgi/WakASlyW+lhq0vxyqAl9mw4+mQKyA76mN7nWR5hNqDN0cu6nRsHvi4
	4ke6vv3GWco2v3qR7k5AQy5BLLd+C+y2mbFJE6eeYA80KJJVTDJd00D6VKJMzeUc
	IVkH9w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1c2hf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:17:45 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495a4540f2so13682985a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825864; x=1797430664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
        b=PkB45caxPY+bALIZ3uEALEqWyexUPjg5dkF1zVJZ7DZJE29PJ+EOhBg+QXYEV+CLoM
         XAC9JmjrT7+opjXE27jHZIjUQkxQSymfcA1DyecUz/exyJAwaVgSn8+1+eOABqI4AG8Y
         7pdR3DPVQ98bxqeSmmQOLkaq1B3TLI5hAx/xywYnBI9SwtC/mcxlV3tMbWwmeP0sNfsW
         wHJIiBbiLKVDbXN6A8S2Lr6e+1ZkK/AffEZr6cGSq5wgDNLHnYLcVwaLixg11GblvMe1
         CQWnnABeGj2qd0Pb9dKmS/XVahfK7coVNs4xsZ7x2CAxNoWp48FoWQVS31kHJGn1xf7c
         PzYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825864; x=1797430664;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
        b=jxpYubcJO1LJRHKVJ7ZnuJr4RnM2KqfUmDGl/f/ahO4uijVzRXQp7Yp+l6dKYd0VOM
         FGjWNiPS7TXdW8ztIEnYqdRSG9JvioQZgNU3dV65b4T3wJl1vciYUScNOZeEys8bv18S
         L05XfK8b+oxo3zpr7474k1oWCdbFe1cU1A1+GfQ60M0BP1fjX0d8+A7fpu1QAAW0M/1q
         fc8fxRzizzv104w7/fwfmEuvMI4v237kCwbWUFpxiAmZWGfWOvgLpxXirLAKNSfAUoR3
         tzZCJXGO3MCcNf4KIUoJEQRb2vJMZY7FSuQ31H8l+lc0CZlcdBMAE+9YJMU2vJ1nTT1p
         +Gog==
X-Gm-Message-State: APuU4Z/CJkIiWCdI90qytVxqXM3kCSHkGW4l19D6tLyXNc+aBS4GBqhr
	jayM4GZzL1XfpBH4QKUEpwK85xikaVi4PSuKxElTY9PHZu3JhEgCPPfqqMV9Tes1LgZLFqHHtzj
	UXEtcS2Co7rLkNVnreySdzvoGCh/nVGsjraurqyWSz1s4DPmurCuAMfGQ3t3XcLbgvWE1
X-Gm-Gg: AZFdTZeQklAF4S2vzvCcW1mQJ8Q7WJ91/sfEXHvCYI5k6ZmOzM4MPBe+Z1nUp18YEzm
	bVYD2xLJ/LrXEPzsHeMDL7ZiFXteRfkRt/Aq4Yk0WlfwHTJdoBS/UAOB3TBCdT+rLcNIuUzzHtc
	fCd3C3vA78ZIoU8Js7ARo/DY57Y9Sh/YSoujOdBUZ1qpbS5u1ejozdSnPF7RjkvQS46HRRe/sx3
	oxiKym7T7WPzFngAObNSUlfe1guVUlnkARE7l4of2HRhQP5fNndUwBcrS8yee5lfIVMMt2Zmfq/
	tP+HkgmbRDu5IKewPlxJEZIfl5CIPR/hBaWEuyxjb5PyPEjLMfn1yqAaA9uP7cpp8tnW7WzmbT5
	kOUtZHI71ksnn9f7QFpa4AxYewGMJ0u1kXQrah1vswXVlfQ0lNbGYh+4voo8sCirb3FSoQg==
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr213751485a.2.1796825863747;
        Wed, 09 Dec 2026 06:17:43 -0800 (PST)
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr213741085a.2.1796825863013;
        Wed, 09 Dec 2026 06:17:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66643cb3sm753076a12.19.2026.12.09.06.17.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:17:42 -0800 (PST)
Message-ID: <c582ba72-ba2d-42ff-b490-14307bf7ef9b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:17:37 +0100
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
Subject: Re: [PATCH v4 12/12] arm64: dts: qcom: Add Samsung Galaxy XR
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
 <20261130-halliday-dts-v4-12-8bd36ef89b74@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-halliday-dts-v4-12-8bd36ef89b74@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: v8LkvEhGBykl7VeVf7KLOUuOPT1EF7hf
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b196309 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=G_JuVXCT-qYIM7piWUEA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX4ZskZdFv0BId
 O+s0My7NGy29E/Y0rFmscmxYhaamLLAVlhwMSjBiLxuuG0a9+Fou7Ap8hsGiw8+AhZ3em2tCCt9
 PttPxnrYA1tT200DZRPsndSC1dphvFWk66NUd95EU9h8EfR8dPKU4MILqTykc1AbW9EWd5Pc053
 lapUiWo7BdWTYtAjKAX+l5O5kGADgD42/gVdkoEjtmey7V8Wfu8Jp4DR4y6R2skRyV1C0iwpTCT
 EUnHfvKMY/A59DTgWv/xGBy4STVekPdb8L2Wr0PTgC5veiE/FOn3gXaD49FjHN0ZHDqRDKTa6xH
 AQd3A+YhleLG22RGfcIEgJPD83EdiBSqpD9lofQ0siMM4ttYGB1PtPQjbxBS24Xx6W0Oh1P4HfT
 g5BVm6gPQ78d0u83iUKx2B4GGNqSBfrT4yXnJGr0MzScH+5Mwt2U915tIGwRD5wt9Ts9v4ZJrE3
 xrp8NmCtzAAkifF6Nmw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfXx7Ip3b5LgnGc
 iSV3/M1+KnREbaqmrXXbq8A/YyhYcaV/wuvjaXeSmuHrj7X6IMaWPXdz1qJYX0LbfkEi6WtKbsp
 CRpHdp5vR6li7iiYUnOrJyTf6oqw3Wc=
X-Proofpoint-GUID: v8LkvEhGBykl7VeVf7KLOUuOPT1EF7hf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090053

On 11/30/26 2:46 PM, Stanislav Aleksandrov wrote:
> Add the device tree for the Samsung Galaxy XR headset, which is based on
> the Qualcomm Halliday SoC (SXR2250P).
> 
> Supported so far: the PMICs and their regulators, the power and volume
> down keys, USB in high-speed peripheral mode and UFS storage.
> 
> The vendor firmware has separate device trees for rev22 and rev25.
> They differ in hardware that is not described here yet: the display
> panels, their supplies and the DMIC drive strength. So the two .dts
> files only set the compatible for now, and the rest is in
> halliday-samsung-xrvst2.dtsi.
> 
> Tested on a headset with board id 24, which gets rev22. The rev25 one
> is not tested on hardware.
> 
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
> ---
> +++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts
> @@ -0,0 +1,12 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
> + */
> +
> +/dts-v1/;
> +
> +#include "halliday-samsung-xrvst2.dtsi"
> +
> +/ {
> +	compatible = "samsung,xrvst2-rev22", "samsung,xrvst2", "qcom,halliday";

In case you need to resend for other reasons, 'model' is usually
kept together with compatible in the ultimate .dts file, as a
convention. Perhaps sticking a "(rev 22)" at the end could be
useful, up to you

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
