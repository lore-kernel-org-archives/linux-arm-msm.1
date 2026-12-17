Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537379;
	b=KVdGLHuPctCA+6JV3QtP5NRdED2aGZK/lhv4YUGROa23HqQ/Q+ur/ZMaitUjt06KJAXI
	 H+ng4YIFM3RvBbzuRPy0HgIj6NBt5DSdv2cgUksFnAo4Jp9JdYVdqXpzoa0kfVAxSmv02
	 Jq+6b1sbP9qv9vOgfkQANNfb6V+oiCVyneRXVMdiaMEdzv08SbJ4aLvUias5DMeh9d+xT
	 WCfB9sfF6/ONYXsPX39VKcKmJtVG5n9BJpsoe45/xe+bbxsTZrxT81r41mtn9KwD8DWXZ
	 SiL3bLSzCSmLk6I8edB1SX+Px0WJwEwvhqoC+1kvrrPdisjTRSQhO+iXrOsrGldiczw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537379;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=60Raz8t5Y0mZuTWPjjWmmfUgGX/JRO05kb8Xs1v1TfQ=;
	b=JY7YMLjw9cLxxu4DsU4rNqbj7ittb7QGkgThEc1XYSig+IEePoZn3LqxWfJPlC+Yj/q/
	 VDzFMT59KZMMKx2AZ67OvZpeooODmOVZMUx3swTiMOXhzJ2DH9gJatGPJuvomji6ngXea
	 IIBufmqbK5gDiQ4CnF4d6DpnUniBKMJ81yu/xd9m1urLwg5vu1Cz122VZsyIEHSujy3dB
	 1waoZ87PocfZFjVyoiGH6sO06AihRBZCPnSsptpOEj4kjTYotNcPObJHoDLdnDXDCyR7V
	 NxW2g560dgc+tbUBEbYt4CnLc4Y5vEDDSDJuSMIR+AqATyURGB+QipYesua7f9ByqMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4sTecAT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aHZ1Zyck;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B3E606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90B3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4sTecAT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aHZ1Zyck
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJaWIQ1574498
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:56:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=60Raz8t5Y0mZuTWPjjWmmfUg
	GX/JRO05kb8Xs1v1TfQ=; b=h4sTecAT07B+nxY+8TEaRHqNdy8Ay8ky89pC7Zf+
	+ybIN7m/UlayjYAvYhdWi9IxZjCVyJ33jGTflPMfM/9Z6vXeVYX5ZpRP1nq+P+ew
	X/64bm/wnQSKwr2T7iYn8aOYV9Semap44v7CUOgX/KzbZFn16GVtwFxw3ds0Xb+s
	vWS3FNMnbDnKLbyqUfCd0DQ8eIxDlzgKE74lPqxCPlckXWoVaS3teFBFo0SoESRm
	AcQQZpf1KtdYacpcrtutt0He/tfO3/4sCyvskBJ7/TRPWMslFfZWIito11BH9sn0
	Vq+TabZGX+z42IDVDFbI4f49OIqnlWFgv8cTWjpxdtxQNQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm310q7q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:56:17 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2c0e6653so201317885a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797537377; x=1798142177; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=60Raz8t5Y0mZuTWPjjWmmfUgGX/JRO05kb8Xs1v1TfQ=;
        b=aHZ1ZyckfolDq39YJLAqU3+9RL5cHawYI5HDvh18BIPM4X1A8N4NK9/ixmu1l8Fo08
         /Q8s5jDrcIzXUt2oM0SjbVIBBCvUlk0Js8o9ztiO+Mnf7AbthdYMAireHaIrZ8Nl7IKX
         pZvuQN8DS9SKhkBz3fbui1bL0g9R2n9trHWLBAqsEUQwhVmBGnAF18ollgrLLcCUqlQz
         JAUCaw8gpQX4vMDYlJG17kEnf1fBkT6OhRc9J9mG/tCLsuaBngj4zXaL+sYiDpqTnqnR
         u9+Hsf1wG5XRvQTd+TSQOXbkcR1pP5IjqXV7suUDxO5MBXYsAQTQ5z1yaFai3WjD7lhY
         Fu4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537377; x=1798142177;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=60Raz8t5Y0mZuTWPjjWmmfUgGX/JRO05kb8Xs1v1TfQ=;
        b=hR+YXycWmzSyE1+EfhiJMXUYaCr6As4+ZReAeNJMRuQPYeoQvLrrrtjrLF4OZ+v+G7
         T/TmVAtF/sp+IyfNucokMzECl0DIcnSdwe+tXg8lx9YrexKQDNQYUAr/IypRG1loD4+9
         KqTpEfChIyHYH/8/LZlJ+yJCURcI6443oI5HuuT33qOtNw9NGmQObN5j2PoAYdmP6rkt
         JLV68FaFjlzZKZvNLIqHn+iaHCPEx7ae7atl7p1NGm3rgsPbkVcKPzP1im92arENtwag
         i0uMB8hfmDI5AlffJUFeo4mSLb6/88soJ4V7ffYsk/7KpN0CJT044vLi8Nve9tAclYbl
         3JoA==
X-Forwarded-Encrypted: i=1; AL+hErFLXvo9izZEUUZaL03wAxiF/GislJwOjIQN+CWxFJZA7z5Cg7mZqZGO6TlfF4m7TPJ43Rf0H6PS0YSZsvql@vger.kernel.org
X-Gm-Message-State: AB4q+uEFKgaIYjBcQpebU6owLkGMISYaxxDNrkkNBS3extc8YQccsyPe
	XBL5y2/WsNI3ZKWDlMcQgAws7lXxmKl7GcyYspMwwCeSHsCMjZItoVbKR96xM7CVNe/MzxcT4Zb
	cH+euY/eotfdWWVACf2r6PKRqdRf0orwGL2rXndqwd2t2wy4L48bzXheqhTLSDEr0+CAT
X-Gm-Gg: AZFdTZf5Osls++U10QMjks145qABIqmNwxB1aqh9hrwMA/g0HWZ4zile/e4O0BrZ4mp
	ur1TBKuOmGKf6IYOAujZn6KCOMm+gO8mxWonrsR/8Nbl4xe7aGn4bpANNoDA8q+QB2GC3a5mZ2T
	AGCjagR0sOxqZw/zZWwp0a77WmxEQMRxM5t2RzUUwZHF18yr7XloaQcFF8KFF0e/bFjD9fH0o4D
	KjfUXiaV0Oy4xrZmFeQ+qO7vNcZmEMQyaI6RHBcWrDBnHXHlauEhCI2ansUeuTz887qEj3mMgaO
	PjvxgcAjrnPneg4NxYa2i6s22/WoQUAHJcUqW1+MCLiKMVCmZUllvHNrWxRlY6H8CCqN6paN4Vz
	ReuIE0tlLHD6Lrg2IhpCJYz/7U9/J80LZRzAlPIhEjdMgZMRsl8KR8X9MD/CwSEZiGeL9ynG25g
	tTDDxabwMvlzXSOrb/Yix1n1UYTaTVcoqG7mtVz7znpQbfgxWq/L1dsNfDfSjHyhnX1VXBq7l1
X-Received: by 2002:a05:620a:a705:b0:93f:dea:3b7e with SMTP id af79cd13be357-94f11b00946mr422703385a.24.1797537376567;
        Thu, 17 Dec 2026 11:56:16 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:93f:dea:3b7e with SMTP id af79cd13be357-94f11b00946mr422698985a.24.1797537376043;
        Thu, 17 Dec 2026 11:56:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a07sm2006540e87.28.2026.12.17.11.56.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:56:14 -0800 (PST)
Date: Thu, 17 Dec 2026 21:56:12 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Robert Ijtsma <robertijtsma@gmail.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] media: qcom: iris: add Iris 1 (VPU 1.0) hardware and
 SM8150/SC8180X support
Message-ID: <4oikpiwwg6mmma7egfbhjq42zwjblywhlxea2qlzpqxolf4gxc@lfevq77pxgsy>
References: <20261207-qcom-iris-sc8180x-v1-0-cea59ec42c95@gmail.com>
 <20261207-qcom-iris-sc8180x-v1-2-cea59ec42c95@gmail.com>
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
In-Reply-To: <20261207-qcom-iris-sc8180x-v1-2-cea59ec42c95@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OSBTYWx0ZWRfX3blf0sOYCu4C
 IivHmURonTsy86wXdtHfcP9Q94WiCjCQcaaeZeUJ+BuxyR2RTP3KeDlA7lCy2nLdJBoZMOQRn2f
 /Sif1pNWGDf8vXU7wCn04OZn+WN3jeo=
X-Proofpoint-GUID: RHnfSRvq3pgH26G1MLo423-65FQoR7Q8
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b243e61 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=pGLkceISAAAA:8
 a=fncJcGorSRmko83gZPUA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OSBTYWx0ZWRfX4ZXC0XgZl5Cg
 nmlx+bU0uhGG8OTAQ+dQWBbEDGHE1zeL5nR5tT9Fnh3Y3q9EAhS5xcbKst2qQXjyDGMainha98Q
 QdnpnF3qkZUm7ft8FhobjPOdwdrs2GJ4IvoWk2LsxUUUXLxJ6Tk6KFWz4PQIzUqqUm/s7e9CSp+
 jXEzk8ewQV5llbm59MFzTItKKogewIAOQ1nddzwjIMQ/4+WZW1ZGAfJcVYJAvsSoQgJZ2fKN9t5
 gShb/AHjJegt0A2kg8KNxgf0KdkwZOr9WGOViP99g56jedvcylqhous8MvRdMJvwH82Z2bp4Bea
 MUb6/uHRjG2wXQXfj2uiNNa1EqEqSOx2YtQBgwSJmKa83rqO9/t5kHx8hWTfiSyNONi2TCv36b0
 PmJhUbQsQa46MCoV2W6SILnhVfh7urOYG0XJhOnCCSe4N7K6aIdguej3+MMnzmAlSmjdA4UjwPd
 gx0ah+pnya5ShQ9JNJg==
X-Proofpoint-ORIG-GUID: RHnfSRvq3pgH26G1MLo423-65FQoR7Q8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170079

On Mon, Dec 07, 2026 at 07:58:48PM +0100, Robert Ijtsma wrote:
> Add hardware and platform support for Qualcomm Iris 1 (VPU 1.0,
> HW_VERSION 0x5010002f) found on SM8150 and SC8180X SoCs:
> 
> - Extend struct vpu_ops with optional boot_firmware, raise_interrupt,
>   clear_interrupt, and prepare_pc callbacks so pre-VPU2 register layouts
>   do not disturb VPU2/VPU3/VPU4 code paths.
> - Implement iris_vpu1_ops for Iris 1's ARM9 controller subsystem
>   (CPU_CS at 0xd2000, CPU_IC at 0xdf000 with H2A softint BIT(15) at
>   +0x18, WRAPPER at 0xe0000 with A2HWD BIT(4), WRAPPER_CPU_STATUS WFI at
>   +0x2014, WRAPPER_CPU_AXI_HALT at +0x2008/+0x200c, AHB bridge sync
>   reset at +0x64, and ARP disable via CPU_CS_VCICMD at +0x20).
> - Add iris_hfi_gen1_vpu1_data and sm8150_data (2 VPP pipes, H.264/HEVC/
>   VP9, up to 8192x8192 / 138240 MBPF / 3888000 MBPS, firmware-queried
>   internal buffer requirements) matched via "qcom,sm8150-iris" (which
>   also covers "qcom,sc8180x-iris" via DT fallback).
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>  drivers/media/platform/qcom/iris/Makefile          |   2 +
>  drivers/media/platform/qcom/iris/iris_hfi_gen1.c   |  27 ++
>  .../platform/qcom/iris/iris_platform_common.h      |   2 +
>  .../media/platform/qcom/iris/iris_platform_vpu1.c  | 117 ++++++++
>  drivers/media/platform/qcom/iris/iris_probe.c      |   4 +
>  drivers/media/platform/qcom/iris/iris_vpu1.c       | 328 +++++++++++++++++++++
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.c |   5 +
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.h |   1 +
>  drivers/media/platform/qcom/iris/iris_vpu_common.c |  21 ++
>  drivers/media/platform/qcom/iris/iris_vpu_common.h |   5 +
>  10 files changed, 512 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/iris/Makefile b/drivers/media/platform/qcom/iris/Makefile
> index bbd1f724963e..42813c6d02e7 100644
> --- a/drivers/media/platform/qcom/iris/Makefile
> +++ b/drivers/media/platform/qcom/iris/Makefile
> @@ -12,6 +12,7 @@ qcom-iris-objs += iris_buffer.o \
>               iris_hfi_gen2_packet.o \
>               iris_hfi_gen2_response.o \
>               iris_hfi_queue.o \
> +             iris_platform_vpu1.o \
>               iris_platform_vpu2.o \
>               iris_platform_vpu3x.o \
>               iris_platform_vpu_ar50lt.o \
> @@ -24,6 +25,7 @@ qcom-iris-objs += iris_buffer.o \
>               iris_vb2.o \
>               iris_vdec.o \
>               iris_venc.o \
> +             iris_vpu1.o \
>               iris_vpu2.o \
>               iris_vpu3x.o \
>               iris_vpu4x.o \
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> index 1f87cef986ef..d00123bb8737 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> @@ -849,3 +849,30 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
>  	.enc_ip_int_buf_tbl = sm8250_enc_ip_int_buf_tbl,
>  	.enc_ip_int_buf_tbl_size = ARRAY_SIZE(sm8250_enc_ip_int_buf_tbl),
>  };
> +
> +const struct iris_firmware_data iris_hfi_gen1_vpu1_data = {
> +	.init_hfi_ops = &iris_hfi_gen1_sys_ops_init,
> +
> +	.query_buffer_requirements = true,
> +
> +	.inst_fw_caps_dec = inst_fw_cap_sm8250_dec,
> +	.inst_fw_caps_dec_size = ARRAY_SIZE(inst_fw_cap_sm8250_dec),
> +	.inst_fw_caps_enc = inst_fw_cap_sm8250_enc,
> +	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_sm8250_enc),
> +
> +	.dec_input_config_params_default =
> +		sm8250_vdec_input_config_param_default,
> +	.dec_input_config_params_default_size =
> +		ARRAY_SIZE(sm8250_vdec_input_config_param_default),
> +	.enc_input_config_params = iris_hfi_gen1_ar50lt_venc_input_config_param,
> +	.enc_input_config_params_size =
> +		ARRAY_SIZE(iris_hfi_gen1_ar50lt_venc_input_config_param),
> +
> +	.dec_ip_int_buf_tbl = sm8250_dec_ip_int_buf_tbl,
> +	.dec_ip_int_buf_tbl_size = ARRAY_SIZE(sm8250_dec_ip_int_buf_tbl),
> +	.dec_op_int_buf_tbl = sm8250_dec_op_int_buf_tbl,
> +	.dec_op_int_buf_tbl_size = ARRAY_SIZE(sm8250_dec_op_int_buf_tbl),
> +
> +	.enc_ip_int_buf_tbl = sm8250_enc_ip_int_buf_tbl,
> +	.enc_ip_int_buf_tbl_size = ARRAY_SIZE(sm8250_enc_ip_int_buf_tbl),
> +};
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index cddab9a9c375..1891b1b28d8f 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -55,6 +55,7 @@ enum pipe_type {
>  };
>  
>  extern const struct iris_firmware_data iris_hfi_gen1_data;
> +extern const struct iris_firmware_data iris_hfi_gen1_vpu1_data;
>  extern const struct iris_firmware_data iris_hfi_gen1_ar50lt_data;
>  extern const struct iris_firmware_data iris_hfi_gen2_data;
>  extern const struct iris_firmware_data iris_hfi_milos_data;
> @@ -66,6 +67,7 @@ extern const struct iris_platform_data milos_data;
>  extern const struct iris_platform_data qcm2290_data;
>  extern const struct iris_platform_data qcs8300_data;
>  extern const struct iris_platform_data sc7280_data;
> +extern const struct iris_platform_data sm8150_data;
>  extern const struct iris_platform_data sm8250_data;
>  extern const struct iris_platform_data sm8550_data;
>  extern const struct iris_platform_data sm8650_data;
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_vpu1.c b/drivers/media/platform/qcom/iris/iris_platform_vpu1.c
> new file mode 100644
> index 000000000000..91e6422a2781
> --- /dev/null
> +++ b/drivers/media/platform/qcom/iris/iris_platform_vpu1.c
> @@ -0,0 +1,117 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2026 Robert Ijtsma <robertijtsma@gmail.com>
> + */
> +
> +#include "iris_core.h"
> +#include "iris_ctrls.h"
> +#include "iris_hfi_gen1.h"
> +#include "iris_hfi_gen1_defines.h"
> +#include "iris_instance.h"
> +#include "iris_platform_common.h"
> +#include "iris_resources.h"
> +#include "iris_vpu_buffer.h"
> +#include "iris_vpu_common.h"
> +
> +#define WRAPPER_INTR_STATUS_A2HWD_BMSK_VPU1	BIT(4)
> +
> +static const struct iris_firmware_desc iris_vpu10_p2_gen1_desc = {
> +	.firmware_data = &iris_hfi_gen1_vpu1_data,
> +	.get_vpu_buffer_size = iris_vpu1_buf_size,
> +	.fwname = "qcom/venus-5.2/venus.mbn",

qcom/vpu/vpu10_p2.mbn

> +};
> +

-- 
With best wishes
Dmitry
