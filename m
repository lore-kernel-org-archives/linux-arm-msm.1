Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140137;
	b=zNViNl43A0DZfPyQcavJtYlZsR++QxzB+3e4i+ImOfuzMSRo3TYv92UK8853igPRaaq9
	 GGi8XwpMYiSyEZBxp+++yUjhQwR0BnaNNcSzInixACeO1ixNzx4jK5BPzNg0hqnZmDnSz
	 A63m+mfL7H0LZ+iEubyXkI4wyj5x30RHNurx/+K1xCfCEpu8U58yWCTyLJGu2GpxfNJv2
	 ykezUw4YEOLFjHmwjMCrI0zz0ydvZ4lKyNUREmNYqbzvVTmV9Skh5V9jhFlN/fBX4ou65
	 PSsK/5R43HTJ7naZ+d5P4SZsgGUctCivVW2y3GJX40bPTmOKUxpqdFf4tWYawf7256Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140137;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S/3jMQROKpSxOsy2IcguT8ESbNwDa6i3diWVW2mXIBo=;
	b=rj16RWKQ18JVF9vwbZ6vWKgXQRyiOpmVyCu2xRHjCC2NimFS47KjmlimxApbynyKlT8I
	 EECFGhZYZg8/WQ0tNrYJIexaeRay2RRoboeusvsQ4DsBN/8JJOfiX1/0JaRKA0S3W/8yB
	 VnJBBfbnrxa9f5llGSN4Td0OyZuCHQqduKGy8UUuou8SEUsUYrmExpdKKhG3iCOK6eEVD
	 Lw0JjqED8JCb//8TGjv768lVgAamCe/x6YZWCmcP4IHbiX2qMpGogCOsQ8reEFVFrTaqu
	 5Pl2NZsu4kDMmq5vDnjymOlxmvsff7ufy7NeRECZW+8IRLrZNlIO2giaxA0H77nZFiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oKf0kNea;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jsZ0rVSO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C70606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 19:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C70606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oKf0kNea;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jsZ0rVSO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOHr2lp2367346
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 19:22:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=S/3jMQROKpSxOsy2IcguT8ESbNwDa6i3diWVW2mXIBo=; b=oK
	f0kNeak6USwV7oAs+93PdCNYv1o+RHWFBqfCdfyFSrlueu5/mqmz+RNQ/O1bY4nM
	arn086EGagwXiKReDTeNCFdjU0VuFWNHeA2ctNRwvX7F/8BiFnolcI/OsFSjHLOo
	M9JkT+5kcI7Cs99hdPa8thoycbJd6cv3FZRFeDH1U6DM/g8yFWB6DQHJWMw8q5LI
	ouqij8KELkysDx69LhpaA0NqBBFS6QQYl2MZkW0d4n2tpuYQzxZpMAepOuWIzTDo
	ysOMRdoPhkOR7i8OTfNIt0NsDyUar+XONXfdJhS+Sgw3l4IKdtwtWdAabAr1zVe2
	3Iiu6z53kd1LZctoUrfQ==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js86b88ds-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 19:22:16 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b74e885da7so46071187b3.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 11:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798140135; x=1798744935; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=S/3jMQROKpSxOsy2IcguT8ESbNwDa6i3diWVW2mXIBo=;
        b=jsZ0rVSO/X/Cry8Hp58CYg8xPapUtmNEYlHK3YWuVeJA2R+sAMLaL+c4HWVbWftMx2
         y7dGZuqGIr3ZEOHawkgL6Kl4rBTQquDE/HUpK4FBUg+L385TLECX3VL5RuyEwMJegqsl
         Bj3FrLsX/WQuKg1L6BQiAIqxOY+Aa7DNivMrDw1HNPd2AoXCRiwa8OscQlU//JkEWBvO
         KHAaLvzhe7viIW+u7aoNghiRYhcDRsr2Wk4bmKt5b74DT6lwj47sSIkb577W9uheKxpD
         pbBtv+5pH8Z9lGK9OZmUTyoum5W6JEMqo++TWIk4vg3jw7hgxTwRnMxdtugtnmZuo2i2
         g9Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798140135; x=1798744935;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S/3jMQROKpSxOsy2IcguT8ESbNwDa6i3diWVW2mXIBo=;
        b=J4ShNZdHRka4yHYfWt5vpLu2DDRkEK+IzeS5yacETUKmO9iGhMieOgBBPT1dGNjbxi
         sqH+VbTSnf33Im28ykSicZpN/lKMmYUpH0Izio5TzN5Smme7Mjc2mAobjnAs3voo/Q4X
         aVgxHgixVldQpeYPceCACnAo5EwYP8zkUN/HKwi6JDLA/LOq/bGAitYT1Cn9OTRXY2O0
         lkKwIPTRH38WptBdEdU0b8fyK+rthpY78MApKh/tFYp3s8jODS/v2WaxyfjJ270LtTCb
         rokdYZ54lgvBMMD6XII2LS5oBTeI7DSElX7ZF6seC1ceHeoV4y3ZwHdLIAGzpF0xzMze
         HjkQ==
X-Forwarded-Encrypted: i=1; AL+hErFD4fwpBi7GgTAtfU0VV8uPViILuFfFQDRGJ6omEYrt89iJlgIey9knu1M624WA73wlva1ijpUMPJAqgvLv@vger.kernel.org
X-Gm-Message-State: AB4q+uEmCeb89uVYvfjwuiA5xg0pHvnluF0nbndEqBXFYmcdUk3B/QLZ
	IB139eRXv4F67RhftQjBK8UUMKFWNnR4fGlmBdmNjGxla/0wuI6HF7PujK5kCWAqFlnbr8Gc9r3
	HKrKEKFXROe9vcSDHWKHBii1Km3QsURzLTLpfYQaAaYlKy9vyhYjeX3ytmyBCRc5xY/1r
X-Gm-Gg: AZFdTZdydICPbQiW3a8gl5wv0VcWSNt8Cm/1smlXXYadWrsos580KzdvMOeyXG5SmaQ
	HdUs+uQEgxRYsdQCNP0DcPGL0V7AIwSC9D4DaXjXJIlXNGH5sCoZ5+ca8vfNMZch+yQXXrO6cv2
	eDt6rNM3QCEg5xqy+GjUWJc+9hpVL8er+aS706+kGu58hL+jk40LljKM7V0HYlMn+CpcLJo+ODE
	XM+ir2p/Ufw6kA/wNOFno3+z7/0eKXRig0Z4xwpcADggBMEJ+J9RsKOTDdxG6XdmrWzdr5NWVr7
	epAnkAYKlqdv2jyKuIACgRxiKn2ljHS42hMmNyiLZkl9t5lLBvClXguoVPiW9RGfDFa7/wIItQa
	MlnV0yIi5UsKr5VOQ1DmTjmIG/y7Qz/CAlkChACMJ7liYRdzwj45OwUyKCZQh3J+KMY8diJPlG7
	V+WMa0tbULpLhB9vDJNctSWZaltIg2mr6CYiNzGzldNEVcUHo/cr6+Qaw=
X-Received: by 2002:a05:690c:397:b0:87e:2404:6b45 with SMTP id 00721157ae682-8b91936a89amr31786797b3.53.1798140135149;
        Thu, 24 Dec 2026 11:22:15 -0800 (PST)
X-Received: by 2002:a05:690c:397:b0:87e:2404:6b45 with SMTP id 00721157ae682-8b91936a89amr31786657b3.53.1798140134542;
        Thu, 24 Dec 2026 11:22:14 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eca28c3fsm72645947b3.39.2026.12.24.11.22.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:22:13 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Beat M. Liechti <beat@softbase.tech>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Federico Amedeo Izzo <federico@izzo.pro>,
        Zhongyuan Zhang <zhongyuan026@gmail.com>,
        Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/4] drm/msm: fix CTL/LM swap on color management changes
In-Reply-To: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
References: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
Date: Thu, 24 Dec 2026 14:22:11 -0500
Message-ID: <179814013169.88784.17063309304028330715@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA3NyBTYWx0ZWRfX++TN/mKuizgS
 LdjrvF7SrrAVW5i8sBxPmCZg5hDsCYffYXabDn2Q6Aj0ZMX2tfpmm1imvbRp8vLfm3EiT6OAQRl
 vK8wKr4/onlqskaH4TcLn86g//oyLnM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA3NyBTYWx0ZWRfXzU2OAG3ZYqtv
 CJgzEOKJdZr8vb1Pnc2gxHc63CExH+Nx3PDfsBF+xX1NW7A/5aOONXPzuZUmeCSybllAGb2Ksks
 jwtxI0M8vgktem173rTDzTJOQQBXFEFlTiDTCl/8TQ+0ZmnzfbsrQs4qR4AyiyOK2dFjUtY0cds
 wvHW5RQ9qcEa8t55cmbKuaJS4JsNKa6ewqZeZUpaQ75WW41qhKKAEjU8ndkT7Lr7VK142ulTsX9
 hLK1Qo+wetOetKx6tPSuzySS+7hWJa4phrREb95pKQ3T4ROfpNymtkgMoODj5ZgyQMw5rYztZbS
 f0lcDOHRWWTnGWnbygIHq/0xJ3kInpZKUelg4s9HVDlYv00uWyCyDVmei9gxr3lPnP1UxEgU0LQ
 LDxVEOKIa665JCWhAd4Q+BH8WXS+B7R6sQ3lo2Ed/uOLfB2awj4o2cwHD3k+ZHCns0IaZGBr1pz
 JtOOpYHAeWWtPoRWKSA==
X-Proofpoint-ORIG-GUID: sN99sfwNnGJWZCxXYAXt9NgSnf__YpKT
X-Authority-Analysis: v=2.4 cv=Cr8q4X4D c=1 sm=1 tr=0 ts=6b2d70e8 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=07e3Ecoj5Exw10aCqYUA:9 a=WgItmB6HBUc_1uVUp3mg:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-GUID: sN99sfwNnGJWZCxXYAXt9NgSnf__YpKT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 clxscore=1015 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240077
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

On Thu, Dec 24, 2026 at 07:28:13PM +0100, Beat M. Liechti wrote:
> [...]
> Patch 1 always reserves the DSPPs wired to the mixers of a CRTC, so that
> a modeset turns off unused color correction instead of leaving it active
> in a released DSPP.

Tested on an Eliza EVK with next-20261221 and this series, reading the
frames back through writeback with MDSS kept powered. Without the series
a CRTC that gets the mixer of another one shows its old gamma [1]. With
it that is gone, and dropping GAMMA_LUT in a modeset or setting and
clearing it without one works as well [2].

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Eliza EVK, writeback

[1] https://lava.infra.foundries.io/scheduler/job/749265#L3965
[2] https://lava.infra.foundries.io/scheduler/job/749265#L5920

Tyler
