Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747146;
	b=kIGE8L3bxsrTegpQvxAyYbLqjfZLlq9SMGTLsKtHQMXAgdrbQt9BSdBXAQi0bPCcmzfU
	 I3qJ1PMe4khQUvcxKC32lVAnCcp8Mugq2O6yVEULaAfghZnc9vRdl/gelnOJvAGkC28Y5
	 tpzwL2dMAgdh0a87X3SRIzz3eP47NqXyodaZY9k71bdCUHy91v1ySuaXTK/jP8LX7sVbe
	 hNlIPg5VRljFwV3+YMYRZXhvGEMPGtXQqvyBUo7mCTvWRo2gSlvVdfYqComM75zzgzoHf
	 Mzcsu1hNe1wAasnw+OU5BLBBMlXgil5/PI8FRZhwl/OHVKW51hDSx+1AMNMJAzzRL8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747146;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xiROdNEx1oaXZ4Ae/3J3XpoEbCTNnXjILldevfOXG3k=;
	b=NVgHf8v5k2TQfdsr0FKnAe6dpxV9WVAzMcStoHoP71cijsPBxHZBSa62IdRxH1OcuqPQ
	 rLY3oGPVTrUE+Tz7mwz3sM2IcfQHn+D9yvMtaAU8uVSmpJfN33odjpkhC2PDXU9YQJ7PM
	 fxJQSARSptDXMwFRKYpydwJDZW/N06M6tjSiXj9CiALOZHfuKpZ5GGStW6n39Eqb8Bg0e
	 XgUgSAq8uEIBzN2TGIQTFxSzyfnrvZTqhoyFOH1eXMe3F0zt9WMjCTfU+rjLKd0yl0VSv
	 yeSS99XE52uIG28o69gBtZLN2P98JYGAnSY5Kb/J1KEOdt3K0yNVVqzTF3t46mJ5kGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J8UUARw+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YYQtpdLb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1702F606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 16:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1702F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J8UUARw+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YYQtpdLb
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8GF96Y1291868
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 16:25:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=xiROdNEx1oaXZ4Ae/3J3XpoEbCTNnXjILldevfOXG3k=; b=J8
	UUARw+YOVuzeffPakAikeZ6dhDZjYUrqAgrIHD5xGZUtIAa12HkvyxQH2yNuen1l
	42u7jK5ZkohQHMLqNqg9Tc/WIDHzhgcWljzj5oUvdZqOHnOYdvIkYZo7imW3gOne
	WWHs0XYVnf9EAd/wSnznps0NWFKtoueMYBhbL5MCFccTmiS2Yhbn++WAVXhI1FRD
	NrZsUSGAEh0T5vAAxzQsatfJNTlut29MtZ2vitPS/uLKrfBqTLxjgDVCtR6j7hrw
	3WMnIkS3PRnj0yTg0CKhOaQ1uw5EBIc3PW/sXVi3X9gdCONjGW1tIZ1iH4EvPMGZ
	4YS943FJglGa0YDgZr+A==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7yhrf7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 16:25:45 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86313f7f4faso54501a34.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 08:25:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796747144; cv=none;
        d=google.com; s=arc-20260327;
        b=p7essQVefJaZdY9JDwoNrB7PELsEt6fx6XkWcm2bG7AgJNm15Z2af8l4h6GAsGrlwa
         c3URIRhHxvptQwMxx5SOShEnZx920IBk6KagPp6qyblXy4gDfDmEWjj4UaP7CfDSjY9+
         aH2Z/TBPqC5dN0ns7WTWhvW8zA8n4yIAdLp2p7zu4IPMsHUH8qjcbfhr2kFgUR7AJN5P
         YIwBKjZEKkGqI5lJWwQaqOxuelkfutQVFeT5x7e3/QM+SVsAzWFO8S5b6xGo/lA2awXs
         +p9MJ8r1qE/JMRK08cjVasT9UbmJDMMwqvIlyQThnPDI3NdmnfSfzLIKeZ9poepeONM9
         awtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=xiROdNEx1oaXZ4Ae/3J3XpoEbCTNnXjILldevfOXG3k=;
        fh=Fkq5J0Ue8fui82aCJk9eMnh8Kb8tydQoVwN9SPZd32Y=;
        b=KsKC5G3UAbuwLYuhcUKyP8SmEzqJx5FxoqDYQ21yYfa5kJCI+3gSBPtl85Q+0WRueQ
         ga2jl+LHDlVzcFgdhCz+jT4i2mB2cAMGG7ya4uxzyepI8UGB+T4ulwLj3t/Lqz+12zlh
         ggyquyP0mXtap/IW0cCBhTsWxOAy0NZIXUpzNwtqYbq7hvo62ZJy6uaZ+pKR7lHu6gcX
         i860emkBvGxbMNyXSRoLFey5rB09h3xu2wd7t+KOZxUaYnaXySybMg+x7Y1kawH76Ta8
         61pYaVtT066f+EX1lSwze0oXeYTLomntP486V44eLg+dvfnpkL4X7Wh1p/6h9o21NZpr
         mapQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796747144; x=1797351944; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xiROdNEx1oaXZ4Ae/3J3XpoEbCTNnXjILldevfOXG3k=;
        b=YYQtpdLbvu4kithYgkvshfljcOPp6u0w13FsHn+MOW3DsykmJ94u0PpZMXVYbh8Nvn
         VyZT9e03G/NZb47bxYd7yz9sZ3dr6gLqgKFZy5j6t8UttaUOCQaOD511yZGckbFsKGqn
         Bd6NLeG1CVw5ldbuqyWt8Xr2xkWVufgJTg+y6X0t6Y85Wa6i2uknERPYp6MRMS0iI1II
         a+7z9rbBK/fByfc18c2rb8w+Rh7jvo8ujCgnPpoB0tQSEdqLNjHA+exRWWwPuQv54Uje
         5cV4s8ggg5wWlJ5toYsXZXMZhOGKDfDtCTy4s8YPU/dVqpdv2uc3fgJkGx0mM6RgnD/2
         NBtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747144; x=1797351944;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xiROdNEx1oaXZ4Ae/3J3XpoEbCTNnXjILldevfOXG3k=;
        b=HZQKz+ZxI6tBULsvF1EuN96dha3pO8ipHG3yLmk1Dqv6gSI/q/LCJREkSmrIbbn/ho
         2G4yZwS2WuLVrTbID8tpMhm/Ll/Nvuk4B5D8aH2JOb/4wPk9hfL3CMhBPGX2TcIF3Way
         sOm9wJBMD3T2OT8farGvSj3xkIOsnrgqPnQt2echT37A7qbaext7rOQIi+bzE0drreky
         7X4V1nDpu/ssuGtr7wLMgp5fcR5/40V7wvGwnG3f87z7mBBcLY4Lu1cEhKiaQMBZAMHF
         96wL1QQFfJoCWwj2LipCYhAX/lXY+WX06TL0K4wpVYV6K6Y2J3lQryaNOzhSlk1EZ6TG
         bX2g==
X-Forwarded-Encrypted: i=1; AL+hErFfWaW3pxPHhtJfxSp1b3jEYzcTHK8TMoZY8baQIShM6bkPH2j2xLwKFG6qZ3Wpz2w6g/1E0n8wvt9A1DOp@vger.kernel.org
X-Gm-Message-State: APuU4Z922Qpja3mfVy66vl4RlkAkAIUcf8nGtMiqwndJhi5fPHT3wZSN
	7KZ9jymV38IH8f81gxYcyeh3udWEsQNTfOkxyOqsR1N8VquHOvtE0g5x/rVVh9hKfcAPsmENBIT
	RgDXOwzwv9fh1dlYnH981sDDcw34uawKbem03njN8bsyx+anzPyzwYvUlWvx+efCpmnxzK5LL+/
	+kN3Enh+Mk57RofAhN64xC0oPHZ9UWhmrOj9UjncNwX3I=
X-Gm-Gg: AZFdTZfM2Xh3B3I+hsqCXvjnlWX/y5WiDO9jvzJcEkbK8wIgNZUgAfSdVeaql8zOWWD
	QClbTyBPaZRSZAzESxlMRP/TTMwOoqTFzFckqJPO5uaZzkOYJNJjcZwplKamxT+agkZtEC3OBKN
	AwHVdbPRAJ9ai2D3NoJeVnQLi+L2kAR3R7S30ilmdSC7MUQeiQivaNPiyY+nHmYca5A04XUOXGw
	KvOgJhcjaaX+brLF58jgQ==
X-Received: by 2002:a05:6830:4107:b0:823:38f9:ea5d with SMTP id 46e09a7af769-863f89a4761mr15064535a34.11.1796747144370;
        Tue, 08 Dec 2026 08:25:44 -0800 (PST)
X-Received: by 2002:a05:6830:4107:b0:823:38f9:ea5d with SMTP id
 46e09a7af769-863f89a4761mr15064507a34.11.1796747143914; Tue, 08 Dec 2026
 08:25:43 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-msm-gpu-defer-v1-1-682b8e922b1a@proton.me>
In-Reply-To: <20261208-msm-gpu-defer-v1-1-682b8e922b1a@proton.me>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 08:25:31 -0800
X-Gm-Features: Aa3M54otMxGgMbtzFrmseVAm8DWSW8BKaPYTALJ0RNtqRWWnSJJyD5pJ-IzPWmg
Message-ID: <CACSVV02ys240rvG1qTHd_++sHxAj=evoOKB+PrXb6e3fSvcmBg@mail.gmail.com>
Subject: Re: [PATCH] drm/msm: propagate deferred probe from GPU regulator lookups
To: devopenm@proton.me
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1OCBTYWx0ZWRfXzd4kLlQYloDt
 Nt6HYBJdZ5XDgdYzXIA4kTNxppMeMyaLWOaAuQ76ZIo01AcUMycAuxIUVYeW0TWI4iH4BqQsGA9
 156LI7IZiGaGnooNqk9wj21KyoCwAsCHdQSF9rvvWn/Bc1G71AON5GbAnMyCWu0bRgoWam88wG1
 VBiAy8INyuXMDR1gh73Bc2E+ivgiJ2cWu/0p4kO57hwzffPw6weG3RDtmHRKgN2wJu5+dP6xdzP
 MwUI9oyftU+34/ZoqxPoTxMWf572As2nG2yTzGdqMmqjoUHGhYZs1NrVKRinoC6lpzNN4fxPVNV
 spJVMufm7FmQ1x1mi22oLjO8P2ZJANlCdwjaQ8LeZIztc7pzzYEScfr9RwRZHDTaIARgBLatQ2F
 mZE6IdfnimEZ9OW+g7C1SM+jsUCNVsF85igxL6bToANnCQztH8V5p2sQ4GudnV62fUfgnUIxAvO
 uKrSZatgLLi9njoJ+kg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1OCBTYWx0ZWRfX2zMBDywWAfnN
 M0YzqkHbWql7n8rRLZEU+H/VM/NZF2TQBif/tKYGZ+epQg48HZaVXa6wCCQUuERqjItwQDwT689
 bm37cUgEw7QPrWkjTOOfhz+AaUtoCAM=
X-Proofpoint-GUID: a5D1NJPmIFk-nhhV3RyAogj_GfecWG-e
X-Proofpoint-ORIG-GUID: a5D1NJPmIFk-nhhV3RyAogj_GfecWG-e
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b182f89 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=fiv7Q-nWmPEJtBAxR38A:9
 a=QEXdDO2ut3YA:10 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080058

On Tue, Dec 8, 2026 at 7:31=E2=80=AFAM Devon Openheim via B4 Relay
<devnull+devopenm.proton.me@kernel.org> wrote:
>
> From: Devon Openheim <devopenm@proton.me>
>
> msm_gpu_init() treats every regulator lookup failure as "supply not
> described" and clears the pointer. This also hides -EPROBE_DEFER, so a
> GPU whose regulator provider has not probed yet never retries and runs
> without its supplies.
>
> Look the regulators up with devm_regulator_get_optional(), which returns
> -ENODEV when the supply is genuinely absent, and only clear the pointer
> for that case; propagate any other error. Both supplies are optional in
> the binding. This also avoids the dummy regulator that
> devm_regulator_get() installs for a missing supply.
>
> On motorola-montana (MSM8937, Adreno 505) neither vdd nor vddcx is
> described in the GPU node: the GPU now probes without dummy regulator
> warnings, and devfreq still scales between 192 MHz and 450 MHz.
>
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  drivers/gpu/drm/msm/msm_gpu.c | 16 ++++++++++++----
>  1 file changed, 12 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.=
c
> index 831911904..a8b80c6e7 100644
> --- a/drivers/gpu/drm/msm/msm_gpu.c
> +++ b/drivers/gpu/drm/msm/msm_gpu.c
> @@ -956,15 +956,23 @@ int msm_gpu_init(struct drm_device *drm, struct pla=
tform_device *pdev,
>                 gpu->ebi1_clk =3D NULL;
>
>         /* Acquire regulators: */
> -       gpu->gpu_reg =3D devm_regulator_get(&pdev->dev, "vdd");
> +       gpu->gpu_reg =3D devm_regulator_get_optional(&pdev->dev, "vdd");
>         DBG("gpu_reg: %p", gpu->gpu_reg);
> -       if (IS_ERR(gpu->gpu_reg))
> +       if (IS_ERR(gpu->gpu_reg)) {
> +               ret =3D PTR_ERR(gpu->gpu_reg);
>                 gpu->gpu_reg =3D NULL;
> +               if (ret !=3D -ENODEV)
> +                       goto fail;
> +       }
>
> -       gpu->gpu_cx =3D devm_regulator_get(&pdev->dev, "vddcx");
> +       gpu->gpu_cx =3D devm_regulator_get_optional(&pdev->dev, "vddcx");
>         DBG("gpu_cx: %p", gpu->gpu_cx);
> -       if (IS_ERR(gpu->gpu_cx))
> +       if (IS_ERR(gpu->gpu_cx)) {
> +               ret =3D PTR_ERR(gpu->gpu_cx);
>                 gpu->gpu_cx =3D NULL;
> +               if (ret !=3D -ENODEV)
> +                       goto fail;
> +       }

tbh, I think we could just rip out the regulator stuff.  It pre-dates
genpd, to when power supplies were modeled as regulators.  Which I
don't think was ever upstream?

BR,
-R

>
>         platform_set_drvdata(pdev, &gpu->adreno_smmu);
>
>
> ---
> base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
> change-id: 20261208-msm-gpu-defer-926885fd3407
>
> Best regards,
> --
> Devon Openheim <devopenm@proton.me>
>
>
