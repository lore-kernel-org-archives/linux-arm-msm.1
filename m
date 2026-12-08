Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728751;
	b=GCxOpH9sV3dKwjjSG6m35/n1WxG/c1hAoIb2282L4cUgHOFgtTmCXmokL2hjRAg6OurM
	 frUsI5tz1hrBE/GIzopj3qcvPk0Vt/BvkjAMA4udS05fS9Ck6XnNWKeoWMRi8OST58amJ
	 O+mdySk1W88OtlSW5FMs4Pu8yW3g/Eetj3Ic9Xe4f0xF6yrfQbMw7sqKJ2xfwBdrwcqbr
	 hc+SEQ6LjgYsBKAndTuKKiv4CM3YAftWu82wTJEb5tewGYs+dMWrQZ/V3MvQ3iY7dseL0
	 up0nGYpLdMSkEuVTYN0tEV88pukhQSpFVV5xsDXqFFXr3GWzyJXDbisvl3GrGWFbSOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bNl828+hL4Fx7KLf17ynn1K/upf4CrvpzWoghL3Hq6Y=;
	b=hbjqAhymYQMQDUtkaJqesDFxZNN4mDwaTQibm8ZX4y6upbpjcQ09eFwE+ffuxZ3y0yxL
	 s9pcS+jAm350ZMx2t/6t7wmsh47MTYlQPqGKRuoT6nmvlwas7Ta0MzJZ4cXX3vRqiYHtV
	 xlC5AdtFbQKE6ZPx9+rQnbzTiohAmuocxeOwdUTI7RUlwzy71CBPmCaRvJ2UOsJ7NG9Pn
	 NsDMD5DyUfoXFokte1yn8c4vLzkYvw6FLBEbvh2Gi/nOjM3Mf1hhUIjC7e/vKY/nsuJJQ
	 NaBwhx4+BkjBRyVF+JiFzWz+Drmcv5E2De/dsQdvhHOW/VBPtnh+5+T0f3Bg/PA8Bwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AEllfB8n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCi6Vr9t;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C998606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C998606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AEllfB8n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCi6Vr9t
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B887OIP2872585
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:19:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bNl828+hL4Fx7KLf17ynn1K/
	upf4CrvpzWoghL3Hq6Y=; b=AEllfB8nRZux3oe7F/JNnLnzTIavh5ApcbWMFCLb
	HrV6VplgUTS+Tlg+S6BtSCGuTRwV77EFq7xzgJ2keiZ88JsbXi5gJ3+CWkuf+v6h
	Q4/1URYQgaYfTvj6flicTHPEJPSGt8my4fOJIgmXWoUSqqTVeBSLnYJcn82vVk3C
	5IB/905by/MVfZbaY27xW6MzGPDTNWRTIc0yxzIb2+6vHju5B0EsWlAvsu2Zt4mW
	cFrpb1pHucxbHKJWBhkHJrdOTrqkt6AQw84UJUVmHkeO/JAEZlWj06DkZ2B2Jl+H
	V5bWfwoUKXstx4ZuCRE+xV5NwCs3HMlDvoUG8783i62ExA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8nr1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:19:09 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db179783f3so1468660137.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728749; x=1797333549; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bNl828+hL4Fx7KLf17ynn1K/upf4CrvpzWoghL3Hq6Y=;
        b=iCi6Vr9tboqtx84Rn6VeXi9cxnu3wafen4dHOmCVLUn5CgM+NhlzZovE8QCspf+lvj
         d2dpFXcVxczmonJOugPh9Fv7/lxJAMoBmz1flUnao/+/uKJxVfrvRlXDrR/Hu+4+GWAb
         zMyWm73pzcY8gR+ptVLiOut7tL9bfsVLXcKbKicoLak18FykrDEKbrdkgb68GbZ5cDAi
         rCmULLZg/kKMUFTdO3mkLEEYOK2EfxDBI76+9OHjWyX/Hr2nyO5Rfl4k973v3aOkAfVu
         QtBTcbEER+UIhz6FnvL/CqOAsMidfmO7d9OnfqEVfFPHn0zB/NvsIDDt+YXbvixIgZ3p
         P/+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728749; x=1797333549;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bNl828+hL4Fx7KLf17ynn1K/upf4CrvpzWoghL3Hq6Y=;
        b=KzahyajG/pm647g9bc28I3Atq4vO5PiwizKav6bGSirFLLQT22Ema1YFoFMr1C5H8H
         4CNKCuaysBrVl635vt4LfKZnuD2RRReHHB2q4awNXNs2RlgYZdfHeWn6uzblo+AskInI
         LqYftQRtPYy/PLIshIHCQhMY9usESFXmE9bls9bUzgGg8SMNg4eMKMWFsiEkfpMEMWAt
         F/hPFgrFgk7oJ5a1Q7Yzg1utdREdwJGkZpjDB4hZaY8sBOnuVILfiscPR2MpMOY6mxrI
         osJdpjKy1Jk9bHZrT38ddxxYX1dDk+PePNRKoKjQRLu4u5YWy0l9iWHz80AFejh2UB11
         JiCw==
X-Forwarded-Encrypted: i=1; AL+hErH3p9VQx4ulvK0pM3jesJ0qLNc/Z4fPn9ncm249LnbdmXR9EBQdLSesAzu59em2quFYIL1E9ty+mw5Z4ViD@vger.kernel.org
X-Gm-Message-State: AB4q+uF8e/qYuyaX5NDtjQDHIk6eEtQT5INLUZ4gUZRkf5jBhfyisjec
	Gs0HuX0Tyld4owxgCmVnp+iAh3ihzwOkNhBPX2MzbxG07yI454TWWlXBg7b357fmW8wyR1GuHNw
	Wdarm7yi2kxCa9s6c73a3rtsSqBT6rIkF1In/yW5osIQOVvOrWlxde0pMAHF1x3q9OVG+
X-Gm-Gg: AZFdTZcW4FLDtwQXBA4CBVgH+E/itEU/zFg2edI03yQ7fIYOA7Z+RBkcScTu6oPKSyC
	iHKc1Ek2hPhtC5QK4LTDVCynPZHoRAN+Mgj7ZhHqjK9ApDoJ+V5eYh+pJZ8NxevrZx4gjC3jMLG
	O8thMVh99xG4/yvpp4fABO97Qp3C9t/0iLHUfplYEHmBbE2PeeOkaGEehRVtTwNZZNZUTBs10yo
	IeUaHF4Tu6Z0dVOhVPGMJIb0mljXNWMmxFc1x2OYZA+vB1o5BlrGXPWrfKN6+DtWWft2yLHNhvY
	bHN7pGkV1NkJGKSwCEjvV9OJYlmecESHnZ8SaWk4icgtat6hv/53n+tHAyAsOX2OHZm6ct5MaGq
	5YuM1naVJMh9M1l3jThFCmQb+DL1sEoqQt3Svn+goVE4Sag3CXfEnUzvcgl9/
X-Received: by 2002:a05:6102:6b0a:b0:7db:1890:ba70 with SMTP id ada2fe7eead31-7db1890c0c6mr6283587137.9.1796728749009;
        Tue, 08 Dec 2026 03:19:09 -0800 (PST)
X-Received: by 2002:a05:6102:6b0a:b0:7db:1890:ba70 with SMTP id ada2fe7eead31-7db1890c0c6mr6283568137.9.1796728748412;
        Tue, 08 Dec 2026 03:19:08 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e27sm29566098f8f.21.2026.12.08.03.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:19:07 -0800 (PST)
Date: Tue, 8 Dec 2026 13:19:06 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 05/10] arm64: dts: qcom: hamoa-iot-evk: Add camera
 3.3V regulator and CAM1 pinctrl
Message-ID: <an6zfnptzaqs3jvka7fdtxkcxxafhfcgrh2f3k4wrqheomjin2@hf6sqgt4wdet>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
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
In-Reply-To: <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: DuLg1_Sv_BToZ4E3XOV3HVSGuyUBzOXt
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17e7ad cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=OO9A-ilKZZ42odHBnCwA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX2Ai9HjkSTlQw
 +YDW8FbNthUHObvB/Jd/IJgg9f6ChVPqR24lQzPPpaNWxuCn5OPu4fxWe8xRhT+Ud6PfpB6Uq/e
 nzV+QAol1erqITo/2H+FtMhWxdpolyI=
X-Proofpoint-GUID: DuLg1_Sv_BToZ4E3XOV3HVSGuyUBzOXt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX81ARM3t5+Hmc
 u2AuR7c9w0b9AgBqpUhAjfVlsjXS5BekwAQSl+DR+jPi9A8pA92D+OvDTYAd8U5f6LBTDpmJGbS
 cqRRSQH9oUGEIDO6JvaiFOkwTGwMwbBAyuvgHQiQB7FHXVfo5CUErNsSZrz2vS6zrtvY53bCwpb
 w0GuCx3IlpsbnsGS8a7zJ3NwIZ1GEf5hj9arLwfJaZQ6zBawMRS6semCUGHZucQprDpUS4PvFEI
 VGlOXVr917tLlnlkjA8S9Iuq+Xf5FcVKc9edarfNIo993CVvItH2U0A2HPrCGFb17pe1SeughdE
 Btqp2+v8x3cnJ0FLzU1tLA8shGDWKJwv/eyggs3dxQA+opk4DCftHdq0hVxCG8ZX9ygiNwvOIXa
 S5S0BfMJdBZMlmRdkoJDPo4mjj90+lLGPc7mFslC5dOqht5x9tvXUwkCpe1dt9BW0J2+aTSzuAD
 5Mg54RsS0vbgywSIUcw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

On 26-12-08 18:23:55, Wenmeng Liu wrote:
> The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
> by TLMM GPIO19. Describe it as a fixed regulator together with its enable
> pin state, and add the CAM1 reset pin state, so that camera module
> overlays can reference them.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
