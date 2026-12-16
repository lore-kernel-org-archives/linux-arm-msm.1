Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421520;
	b=k/05sMs2P8ourxGd7Wqq5lhrujhLqh4++ofcZ0T9cp1S8JMPWY7JpthVs3U6/sjlUl5T
	 TIcNWOGOHwqq3UwmHVn/k/MdvUu1eIQxWICadNO71680zpqD6Zje6taaMT8j2ihg0le/v
	 3DMciBEPV55EPRQa4te0GGdTIm7yCXviS1d5K1+hE8zaFvelleThkOe6ppJHKKVyIl4r5
	 kGl9BVfWh4VOwW/lGEkmPomokBLELMuQweYD3cy/rlVFtoKDT3fRBXyKPVz2TkAnATwhK
	 LcYLrJaYNybT5m2H06CJobrmzHvDKwTOqD6Q3kCECUUEDr0DiyIS8yaLT/AWQF01i+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421520;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jn3nNobr7vvzO5fgLj3FxFOFDFZ3t5kmxArXb3kC/4U=;
	b=RYkKK7KOaeHl4x4f/ejLa2ksOICYcOYnvLd5oseVv0H0TVdEEj0UgJ04IdAKiLQwS1/k
	 Kc+iOGeZI0mvJvh36rEd9ZawYLGndV/VyHVkHk49c4PtzYaYfHlFIofQNB2xGFOufsThj
	 LmpweN/3nj9qgCVKVW/Wm3DdFbdGwqPH3TxQgaFPTicobDP3rXtpZ5GTVAFCQvJ/GeKyW
	 NXFOHUAJ1XpfqrAgtou1Rb6cHgDjrqZbKJGlFuCUK0b55WDkJmypRfeACAeLJJWkMLLol
	 AH+tQmUrVwmQ+KcvoYk/zXWKOe8xVNF2w6VrvA+bBhGFbDf3xtsJIIX0Q+CnlhjdLyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L6TFe5IE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yq+7tRDd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47B7606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C47B7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L6TFe5IE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yq+7tRDd
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbGTA089101
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:45:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jn3nNobr7vvzO5fgLj3FxFOFDFZ3t5kmxArXb3kC/4U=; b=L6TFe5IEip6I5gvA
	52kZQfD5C0wQr1Jc77ZhnGQj1T0PlWBp7p/R0IPdO59vY2tr1fR7b/Cs/n7RmF1Y
	Lfy0xyemWTDAKEF6T03k2+8tmu4yopNszrwzwQGts4mBM5YbjqrfglIUF6pitOQd
	065xx8nX1yuEPhNEOXs/8VfeLzaCnPHysn6S+6pkV6tBT1dncxFlC68QPXfxW3aL
	W1IMAHR6o+2BDL4mzYkMmZRt+ExZRZtvZTPAvjCeRMDj/7phugrrbosgdT+avhkf
	g4tceygFwA/ZohuR9PnnD40FHglUnnJP9gqfFdD9limhtPlkuGnzUzBxMAfJxNgv
	TuUxXQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2fcx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:45:18 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ece5baa1eso2598341cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421517; x=1798026317; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jn3nNobr7vvzO5fgLj3FxFOFDFZ3t5kmxArXb3kC/4U=;
        b=Yq+7tRDdfzN/IO0+03KWjoc2QMWFh2ZE2EBA3d7R2/vVy7xbUTdnZY6mXoDXToHqiL
         LTTDS66b2Rt64d5Fk5YdcHXFliH+7F0v4uPcaNQ/XK3/r3CWlvGWLLhCMvTQL5niJBhv
         f6BWChR1fG7te4dYGPA/ckOZyS/6hy131avWULHLaVXT8cTOTVniJYL9bZaIBcKILs4T
         Jrl/ju+B/qDErLOMyCHXOpNvWRJ1b2kXU2IUGtn/PkQbdj8xxwlzfIgpuWQhsxsYc02R
         myhPSNA/Z3VFRTuXYMis2hqT7f6pCMTLUWPCro60UTnKTZE1CiS0auXGBztaDgmrMvyh
         c5hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421517; x=1798026317;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jn3nNobr7vvzO5fgLj3FxFOFDFZ3t5kmxArXb3kC/4U=;
        b=HPfD2H6VAyZBDKitEuAJeFFlCSNFnBCGsyG72ahOC5QpG1UaIEwl5q5pzRZP2gfYrE
         suUYHFU9deR2XvbIlGATvpRSoEgByH8AoIwq5eJmepZ2QptX5VFejcBgUrnCJySioYyN
         9MmjdzgRZIsWbKzL+zR/YFgfNz+kfNceriD/EPiyKA8enlSXE+Yb+r1w7TqVTEYCJqjU
         gi+alQSO9JNUBmgR8YLKyf5xj8Gwin2nCrRlRUKnE+RUjI333QJiWmtjMPjJpKAc30fN
         i0ss2FtF6v4toxWz2ofG/F6ztx4tnkJ/sMMtogJdUvgt8UFzOr4Wbx7ReyB6cmAKI1Bn
         H+mQ==
X-Forwarded-Encrypted: i=1; AL+hErHFW8hrWzrg6q/JFceJ0/wYe1YNFsEuvtq62WmRgEwTxQ+jbKjwQxUreyxs9/ge0HoRfGGxWtej6681JCb4@vger.kernel.org
X-Gm-Message-State: AB4q+uFxjRubkx23wwH+k9W0M74STrUSz5UjYD1qXX0XGHCbYZcOPswC
	ikEzZHuwGwwXUUxfcZdpjGhJ5p/CPlJ/3iF7c9EC+RxPbWbr39TBZeBhcHJBctRjOE6cwSvUGUW
	wgp/+bJApYmw7kAVKRusndVrOMrpq/kCcqC2dwr87oYd22OVMlNZGuGOSzsAHsnLKwl4o
X-Gm-Gg: AZFdTZewUyS9VW4/A0zHIQMrJKHxbAdqJXUVFmkUXXXKv+L8vqeoZ6xosqkPwJlUWbR
	U7KBC8Iau/GBcT/lZRSquWatsvDIbfDX6jqOqe37kSNRGltdDrDfhqJ7zhJCYd+JXWlBD1+u2Hr
	P4DdE52zPMKUnveFtZYU2Z8MTeJlhd6lXSSRK4avy0gjxbL+INyPHWsHoaOb164Q31P5LREnCyt
	t14Wlbq2JhDtqTbXNvvETVLhFMC142BsZsnJCCHu7qgOUiwm8uABDn4tzDFlm8wB+IeK58MQNEA
	t8jVkoXxtgiu9ctf/xTDGHPRA7Y+kfZkjJY318hR8fEO3SttYtTYU8NZOO3Mgh8Kel14F4aNbVj
	lG5m7xt4RHd2qlJHlpXtnAQxB1gVvJ+DVXja15tqg2HBfxozhdvqg4GF1rrGcmkDy+ZGEvVY7/j
	XtwV6zRw==
X-Received: by 2002:a05:622a:8d11:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5603dcf1f8amr44547701cf.1.1797421517057;
        Wed, 16 Dec 2026 03:45:17 -0800 (PST)
X-Received: by 2002:a05:622a:8d11:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5603dcf1f8amr44547241cf.1.1797421516497;
        Wed, 16 Dec 2026 03:45:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm1655590a12.20.2026.12.16.03.45.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:45:15 -0800 (PST)
Message-ID: <78cc439d-f264-4c12-842a-ee415e246e53@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:45:12 +0100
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
Subject: Re: [PATCH v2 06/10] media: qcom: cam-icc: add the SC7280 data
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
        bod@kernel.org, linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-7-atanas.filipov@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261204075339.4077387-7-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2279ce cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=avqripbPL9JD1tTPbDYA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 8Wcv68_I4hdtH__MHlS5ez9e39-aoC9d
X-Proofpoint-GUID: 8Wcv68_I4hdtH__MHlS5ez9e39-aoC9d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX6DTXOWDCRXky
 YmM0GUD03/7t/G8Bua62HyStrMRJbPjFlpTJzcmpTwiY+V1ErqaImPXz9woAqMhcLGD4H5clCh7
 dcvDWWmAY82m077b6/1kvyaN/CVThgg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX6hx6HqHT1Lwg
 GpnZYBK+xvIE192we8D36qiZMbJJ9nu82PWRVgmI7Y2EG985hw2BmMx398QXK+ujio+vVXnrBw4
 OQu0Al04SAyyXS2KtMEavXU3eeLyT15lL7jSk0LNKZNQRzgcJBoO1sQHbdvciHRAsmHkY9HdDmK
 9qsUIta80h1sftUPmYHTmDm8F74LPhDIju6T0n7XSUR2IhHQmaIrek8etniZ0JUBUjs9MFUJ6Wb
 EVlu/zqwApsWDI+p5YJbj0+e0vPfb/kQRvQGYX+0/maTmyeZ65d2iMOcS/++4kzp3ZnxW3VEiWG
 6hb4XIWKzwKK2NLq3rClzTRdFYQvqa/RD++1Ta93YBDZZ1TKILUNjvDzp01lZl53COLKjw10CMm
 ST8kLUczIaGb7FfiskcDk5Qonl+BsqZiF/B/bRiJlk1eFcRBViRU1I1y03FRzL89SHNc+0SOXB0
 ActUed+xP6CBVXffFMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046

On 12/4/26 8:53 AM, Atanas Filipov wrote:
> Add the SC7280 camera NoC nodes, CX rail, static QoS settings and
> error interrupt sources. The port list, the rail levels and the QoS
> values are taken from the downstream camera driver of this SoC.
> 
> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
> ---

[...]

> +++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
> @@ -0,0 +1,134 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include <linux/array_size.h>
> +#include <linux/bits.h>
> +#include <linux/pm_domain.h>
> +
> +#include <dt-bindings/interconnect/qcom,sc7280-cam-icc.h>
> +
> +#include "qcom-cam-icc-core.h"
> +
> +#define SC7280_NRT_NIU_2		0x2600
> +#define SC7280_NRT_NIU_1		0x2a00
> +#define SC7280_NRT_NIU_0		0x2e00
> +#define SC7280_IFE_NIU_2		0x3600
> +#define SC7280_IFE_NIU_0		0x3a00
> +#define SC7280_CDM_NIU			0x4200
> +#define SC7280_IFE_NIU_0_QOSGEN		0x4700
> +#define SC7280_IFE_NIU_2_QOSGEN		0x4800
> +#define SC7280_ERL			0x4f00
> +#define SC7280_IFE_NIU_1_QOSGEN		0x5180
> +#define SC7280_IFE_NIU_1		0x5400

These are file-private, so perhaps REG_xx instead of SC7280_xx

[...]
> +static const struct qcom_cam_icc_sbm sc7280_sbm = {
> +	.enable_reg = 0x2240,

Downstream documents them: SBM_FAULTINEN0_LOW

> +	.status_reg = 0x2248,

SBM_FAULTINSTATUS0_LOW

> +	.clear_reg = 0x2280,

SBM_FLAGOUTCLR0_LOW


> +	.clear_val = 0x2,

= BIT(1), please

Konrad
