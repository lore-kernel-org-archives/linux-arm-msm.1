Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347920;
	b=Biq8iIQb6QeW4dLaejlTaLJWxMXkGIUGJDKf5vlKTJqOKqi4D5nIcfHyvN+yDlkTmawv
	 0nxqO3uHku7V0469fKiAA2JyQ6xaYZHLsVGnF3/TqOBV3coWQC1hkCI7o5Odv+KOoAwc4
	 91w05+NP/EIdaD1vzQfD7PYFtWITrUOPydUNspSkN9xkNymiopHpXYavhhQszddwD02ti
	 sy274o5FTOdU4FxmlO2Ol//6sq8kficWVseZUq+fHKtSPeG844g52jkjRqXRJNVcSBhch
	 72Sp1TQFGceUc856QbHZD2/XWRX5m5D/YsxNDl0DhxMqPsSE6Y/fQNAjgNW3DVhIxfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347920;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PqbckTJEYvPZhdpeWYJjcYVo5yGfCBylO8zkK5xuqXU=;
	b=cfe3R78VPEk2XBPfInpeizjs+aGDkNBKJX64kYPOz3zXGFV0c7D+MsZn9QaGSJh8S2cD
	 2dDownT2X1HJn8LSe4EWPIpEdaXGqKR7oKBRom8RGI34+J+lCtf6J5kgwfXXPeJQo4G1u
	 6WMy6vBndjmwn8qL5oNev2T2gEdhtxjnWEYJXMDrbDKQUReRHo8o5Qcz4fF5LHqIhAoVr
	 Ux0/1XavDYfe8MQ63XvVzs/ISBaJTi1d+GADTj/KC2Rg/uOv4FVXVjUQY3Qezrcd0m1wc
	 rDSS0MhdBR9UaZXivP6clt0x4/5aWWxuofF/0mJ1+wXUKKEePmfOBFmGziVtcDXvjaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="mr39ML/X";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OShhJNF0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A35A60A5BC6
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A35A60A5BC6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mr39ML/X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OShhJNF0
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD24Zt2573052
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:18:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PqbckTJEYvPZhdpeWYJjcYVo5yGfCBylO8zkK5xuqXU=; b=mr39ML/XSHDQMhSf
	eADw0O44OH1/su86ZY2BNhXrNBNIkj2xUaAZZif/9K/vdDl5Z3SHzdT68J2yKqpP
	96RM2dvJmojB2WbVTHr13H90FxdmP+DR8uphCym7nrl1oOUGnI/6XpfbUJVmpqp1
	Um+VuNlD+Q+9+hHF470lYnKVGRX+7E3z7GNaqvOJc9VUvU2djhpMezcLsBHHuGCV
	b5X/4n/sMQ0Or7Ep9zLEdpSEIXpl1YVzi/5JxToUlj2O8iDpsQJwmenz5omR+a9D
	RDZ2gRWT+lGJ9VbkQG1IPwgkypXNU1qrPw2cgpRpc74uhm7QiLpD53ibgSRSF3oH
	nJpOSg==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy42ksk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:18:39 +0000 (GMT)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71dfcd9fa83so71440eaf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347918; x=1797952718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PqbckTJEYvPZhdpeWYJjcYVo5yGfCBylO8zkK5xuqXU=;
        b=OShhJNF02m73R9UXx8Si15GdGXlKRxeq32trSnsuMdQv9AclBDIzoMq+DczcM2z7Ko
         K0RGgCEURVFAVfRmti8KNSg3gmQgrUMa3K2bb8+BousWoY+H/l0KrBb4jzPN/3iarG1Y
         MTMHe9qvYHMy4MtkaQG5rFRl7yN4ZyGnkjgphx9FW/GXTPvx6N8W6vB/RaAxlgeT4uhf
         UaJwKxuU2Cq/xbI2qX+GY/5UwIQes9ZA8UYJ5xMXu9Ug+mGaoEhb/AwXN5ezwAMoTMJm
         sg2Ei8399RUOOcqs+h3DgicdUfhUrlifUuI8GRVDewG+xgt2ANAmUp3VxRJZwnaRdqry
         41LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347918; x=1797952718;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PqbckTJEYvPZhdpeWYJjcYVo5yGfCBylO8zkK5xuqXU=;
        b=r8fuN/PYItFfHsU7VUiTngfyiPlQfpMLfc76NjGfwmcCC8Q/A2yN2yx7j2rTnYQBNF
         wj8yjcOjfSfSnun0MvOZMdgFznVJYIA2grNam97t4dDYXsc+BuErP5EXVcBfoc40CiKL
         1xBFyyC4SFL/4dqnjTYYoBR9HDgqspLeg7XbUA6ModXUFM1UBnxPZjLEOFoseSDudwJ/
         vf783EmC5E4//Bm48tc2x93bBD2ZO9Z5Fl984PDhJpfYErxRLCML17HwtfEwyFQKAeph
         xlERmjACY3vJzS+w5AIsPMe6XDFFizH2eT39plKzweIYuzSeNixAgZo2TQjBOE0efMG8
         8DFg==
X-Gm-Message-State: AB4q+uEPTEanhLyIh9AV2g0UCJ7abdB/t6bA92+UBafuU8t0qPCiWtAc
	NKiwNWTPylio8E+N90PAuCjH1zWJFCH5bldWwcAuu8jKniF7VJHNnb8GSphmyJrQLvDcjgshFCk
	0+R7CTMoFH8B9Wch319ACLF7O/qLr04xHPsaJXcjAfUlmJEVqTGIkQCA7B4vZZ1mxEnLi
X-Gm-Gg: AZFdTZeIaRN+eyiXmHmc29QPAwOoBVyJCpfvRShEmh4fbKW3ZQ8A+QdlRyrjsx3xlqv
	6y/2yv2pWtyzOgPSHRyeeJMwxpUJGcC1eRI7f32EAs+QRYy5YU3slDJ7nMHwGsKC852EgrLsitD
	NQa9KNITQ/K7oFSYwTyGSSnYWA5vRmK2U5lzlwbltZP/IvunPrno20XYeSN6SQt5GuqV1kNSkDe
	02rFozy2nbJX6Lo79+z+wrl92IKu2+HeweKWb85jD0522OpnzuFwoDXDXNiMsX64v4TQ52CiKYZ
	Xuj1UIxWma0MkFXWCyWNULIe32n3179sB15T9HYhJZO5++q/LdV35NHBuUOStro7YGhdeoF1EJk
	uKJQeHPW05cFMjdRNKR/wi/ucIIHlDUhBHw0CKCAVpgkxF2DEHTEB4ahbw6G+yGzHVs1mjV8=
X-Received: by 2002:a05:6820:a1c8:b0:71a:ee8a:5d26 with SMTP id 006d021491bc7-71c52873cfdmr16434161eaf.0.1797347918266;
        Tue, 15 Dec 2026 07:18:38 -0800 (PST)
X-Received: by 2002:a05:6820:a1c8:b0:71a:ee8a:5d26 with SMTP id 006d021491bc7-71c52873cfdmr16434095eaf.0.1797347917621;
        Tue, 15 Dec 2026 07:18:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578919fasm72347066b.51.2026.12.15.07.18.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:18:36 -0800 (PST)
Message-ID: <3be6b24d-2711-416b-a378-d87bc023fedb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:18:31 +0100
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
Subject: Re: [PATCH v2 02/17] clk: qcom: Add Hawi GXCLKCTL support
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b215a4f cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Ga9M1qVIIShf2dQ37SIA:9 a=QEXdDO2ut3YA:10
 a=rBiNkAWo9uy_4UTK5NWh:22
X-Proofpoint-ORIG-GUID: UjbK-ZDJgdk1Ro3NarFXRSCIhkz4SSCY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX6o+QHyR4qfl3
 jpJ3war/OFvZXYNqKU95Cr1xdy32Zf9SryLjSYujTDba/Y/IBuMJEvrUPFIV1gb2UbKeH7EplYj
 ZwkxDBjPvop9dKgVAUdtV5IaR9N7S3odYW52GCDyHDMm1AWCP2XIjHUXb2MDTYGgNNz35yelxMC
 AKhrEjmTpcjAScAzwDBY1UaDqNLrFXi7G/oWimeqzNCER5X1CkpLRXwKLIoDR6FnFn02L2VnvG/
 3IffFE1DZGT8egLQiPWQ59iIeuQhV7m14t1V1b1nwrseRn2EbaHZsBQHvRlWaJw/11rbcG613jN
 QUeiqDoE91LW9bIqZgYe+5vL3XDBw0Ne0f0FGLVqq/qhpS6cM4ZhfRqSRsiVIhgJmvFV1wtreYV
 GXwvr1uwNMr/fo/btReYQ64bVsJYOqYGgBNeIObdtaPpKbKh9M9oRG0nlKNEnSwh0qr87Xnrt5Q
 /TS480BZtwQO10USNiA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX8iE9k6Uy+hnR
 fJUepX0heHzkY1EDX+gAj/hrU1R9+gltWlmZZ3vJwpQl7mTTaJOpHxBkzWwCCpwpEGk2lqYQxP/
 Dc0hWnGvdZlVtUYR8PoxZQkwHAnhkfo=
X-Proofpoint-GUID: UjbK-ZDJgdk1Ro3NarFXRSCIhkz4SSCY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Taniya Das <taniya.das@oss.qualcomm.com>
> 
> Hawi GXCLKCTL has an additional GX Malu power domain at a different
> register offset from the Kaanapali controller. Select the Hawi-specific
> descriptor for its compatible and register both of its power domains so
> consumers can control GX and GX Malu independently.
> 
> Fixes: 96352d319e81 ("clk: qcom: Add support for Hawi GPUCC")
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

[...]


>  static int gx_clkctl_kaanapali_probe(struct platform_device *pdev)
>  {
> +	const struct qcom_cc_desc *desc;
>  	int ret;
>  
> -	ret = qcom_cc_probe(pdev, &gx_clkctl_kaanapali_desc);
> +	desc = of_device_get_match_data(&pdev->dev);

Since it looks like a v3 is coming, please add a 

if (!desc)
	return dev_err_probe(&pdev->dev, -EINVAL, "Missing match data\n");

below

Konrad
