Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952331;
	b=zXUvx2iDAIF5bPU9gvfbjcgzILIpZ/5h8QnMlfN9T/NICE1GOGRdRpsz2RjW6gqY4Uk6
	 krq9bXqMw23zuZzOOX/N6OUvGdkJDS6fBS6qdn1FtQ/ZosEO83ZOwuG+dcQd/N3Ove8/6
	 oNkpCxjhYATrAy2nJqVrPVdt8Z40n2TpZKoCCSZuKjqAVMpTrFmaT2q3fObLrfZk1+0sF
	 XDNIpx+2cRp2mJY+eR3ZDEBxvl/9PJJ368P/eaLGMSiy2h2P9uur3nG89xgG+sGBNPcKB
	 BjP06sDsFxyM1uewuvemORgTdnWJWN2qm9unxmfgotV/O05RU5Roxa85lL1at1m4qgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yx7QZmM6s9uYGQArXY8HlTAertHgsbjuvrQFJbrgeE4=;
	b=KeaXmc8Zj/rQqfvhzenfkvN87C85Wshqh6JQ0W8VXZGVhlwuAYdAxtcujvK7Xm6VykFa
	 ku9w1MfRIMtitcGTTaXpGmul8sHbn34B0TEixXDeV/lT4hGHk0mmkv8z2oDko0dWz9fcy
	 YQZz5OIUS3mGUYdwyem/xVenrCLYyqd3bLxtq9nX8xmsJVA6J7ZT4UZEeAMpEpxOiiwsg
	 5KxeTphGJeM3H+4RJ+8l8O/iLQ4GAYHFnsDGFw/n54qrLE+BX7/cvLbNR58DEpEyZx7V8
	 MyxpXjNw+XEx1FCeF2PbSWBO0eT+5dbuvTdL9d3io/5zp3EV1Hf/x+NxvUwFJwYlOuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lDqVbyIn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H6AxJ9eg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80FF606A336
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D80FF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lDqVbyIn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H6AxJ9eg
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMF6UdG3584712
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:12:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yx7QZmM6s9uYGQArXY8HlTAertHgsbjuvrQFJbrgeE4=; b=lDqVbyInKJG+evg6
	Pmi76eLpECR6r6PWhh3+KH6v6bZLdSKdUkueqtjd4qVC+SE3FMJGdt3xtdG7LlPj
	QNs7TBId5xCaCBSSdyc9GAQEj+LfPNoojsicZXDsze223fRd8YY4ZyBBVjUGrCVD
	OQdhc144YFJh5brUOumeZ7+WBnfsL7dmIWhzcVUXuADI1Ogg8BsE4nPnUPqKKueu
	5+LmTYi/6P5fcnEJp2mk787kqHz6u4dDGuXNTxFYhm+zms4xvGPBRluo0uRKtqDG
	uF9qXB2xJbTQDkML9nIqOW4WFIvZY9K9HjSKbCbE967fVFxNH4dVSWAFXghB9Z5o
	hPduxQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb00qm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:12:09 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7dd7794a8f0so577594137.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 07:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952329; x=1798557129; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yx7QZmM6s9uYGQArXY8HlTAertHgsbjuvrQFJbrgeE4=;
        b=H6AxJ9egTYpMza/ykrCeKntYIEDvK+Dxv3io+EYc7kI+FwnH70kdiUR+y8S+cOEahw
         Ue6YxsymO75C+XYimU8ddnUzfRuJMgI7KTXmrdeF+y8WdkXiK17Ry+fgVE0HGgj6hW1O
         LRvD2LqfvWiw1bo874uECYlhHhBjWf9j807CC62o3kn7HZYFKiwg9Cwh6IlVTPq919Bl
         +j1PjQg+NJ0FrD3hkywScmOyHDKGpJ41TDe0OUsjm+FHA3h6hrJ0GSb2O8wCaLBPcXWH
         EKWolv1Ua0oeh3I6jYJIguEo38aFElBVLstiP3bbIBe3wkcfy19Fmof/0ezGzwpjXRYl
         1u2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952329; x=1798557129;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yx7QZmM6s9uYGQArXY8HlTAertHgsbjuvrQFJbrgeE4=;
        b=KwEVRhMsrh8jeq7dD17EKY9cdKRFDCWmIJuD/oZQyGMz7/8/SOlB86DlKdgx0vJGfb
         bQJFMIFqm9Zf1HfHq/l7wkMVbGdNTqYj5zhYZt9qffd6FD9cvT2ngg7APx1hRC3y+3ZF
         zq8dCytzmGhI4/avoyZScQ9vyW0q0AJfupt4fsaR9yeVOpGzPrveitBgji9HdL1a/25V
         SAL04BjYT/vBp11fU3m6jNlcn1Y7+y5+4poDdPp//r1xWNNQ1sAwQx6BEAapfgKUCxoB
         KtOaV4VTg8EH2KQ+GABUIac6jbVcaxBg/k1XR+tYBnmUGQAJbnw9aYsQYiZeK+MfCYVf
         uhhg==
X-Forwarded-Encrypted: i=1; AL+hErE9J/s4YKPNw+wHxEg2Bxf+ugzFXo7bnxH/owwX25nIx5VN+fYN2RXrsd9YwM4g60sli1zmGKWvA0bofitN@vger.kernel.org
X-Gm-Message-State: AB4q+uGAMv3P1olyuxHjYMV0aWMa123+nQ05vOZn5J12kUOLTpSUNlt4
	GhFSr6j5KTKaVmjFJsQQ3p4A5Z7S+MDNifDJt6oZz4QSP5+WPQ841iF1CXYZ9OuND42I4LO4Et6
	253YOrDzDOR6z2ZGPvqOYUBB7IEC4WVKWCkDiRANqW6CbYeT4vMsL+xhSembI9hz9tiPB2dvEIn
	59
X-Gm-Gg: AZFdTZfr/QXKu3UsNWXgI6fY8Us9pKYSy//zvR4FK0ltLHoxeC36pEjbFagZrWsY6P9
	FH0WChli1EhDOZSPIi33uhZewcjZUMZAJhnRrzPGDkGed75las8zDoQAimdyuxA5ECEh68vAjEY
	rYVmbHi2LJ9Fp1nYaH6ov1zzzQ9PsQf5VqnUbcwUhSdUl4bSatoJ3LdBRAQCmsxiRZooSpnwZP6
	dSSP17UIM5Fg1jjDVC9iJGmZAvqzb0UbDJ4r6Y/K76PHaELOL9s4xR14yFj1yTN5aQc0VbYLWOa
	Xx0wQBrxuCBAH/CIKo4nSmf9Rym0kBKL3IZKMGndhQPpAlusKXQj4OZ0qiuBH6lyZVTAEDcQEm+
	XtEmf36aGkwejmwNsZv7IZUggu51y9OJ+qg8VgA8BYl6efm3upFFhOkbzzsq5okXQTAG9IeQVZa
	J2oTwndLE6cxhqqNYntH6RPTLFQuFB9io2GgYJ5luZ/LvraHzEC3lVS2T93GlXBSWJzyccA3aB
X-Received: by 2002:a05:6102:5128:b0:7a1:f951:664f with SMTP id ada2fe7eead31-7ddc00a2151mr909579137.22.1797952328761;
        Tue, 22 Dec 2026 07:12:08 -0800 (PST)
X-Received: by 2002:a05:6102:5128:b0:7a1:f951:664f with SMTP id ada2fe7eead31-7ddc00a2151mr909492137.22.1797952328018;
        Tue, 22 Dec 2026 07:12:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0825csm1982958e87.49.2026.12.22.07.12.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:12:06 -0800 (PST)
Date: Tue, 22 Dec 2026 17:12:05 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
Message-ID: <pok3spiklgcyp6j7wrenzhzelnnujmtlthmt3pb25hkr2h7kv3@7eabs3mb427q>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
 <iahijfcpvnsszhovbcptezwluxd6w3eyo4rpmejbfin7oshw6w@4lxl5ksvnehe>
 <DNRCQ5Q4MMKY.38LNYYTQSFFY@fairphone.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <DNRCQ5Q4MMKY.38LNYYTQSFFY@fairphone.com>
X-Proofpoint-GUID: i19LlK2dv3JSxsuQh1Uo2UPDMV6z49bi
X-Proofpoint-ORIG-GUID: i19LlK2dv3JSxsuQh1Uo2UPDMV6z49bi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX+mn1QPeDjps9
 79MoZ/WIY0d9npdO+wIxps6RgW4QAaoHWXKEIvDnDJMAaSPb+whn3mpWFBk4zsqPLRnwUwAlFpO
 tjLXfSF1+ieUv7pcLthlgcKjI4Kb+mA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX6a5a0yr93hAf
 aC9K0QAZUPmZ3frBVHp2IjR20iHDcBPTcoU4kjhM/PltEzmZLG5Otaqyo288uU99PW+HVgF3ue1
 OGDrPOTMMcBauL3+6PreSaFXMPu0DKCccp7NRTMnjIXpCbamEFssEwfpDRTjfvnOcb/kQkfT1o5
 XY20+Go7ZF4idiTZxcc4faFKSuOmmjKs26KDakBAHwNiEEn34uoEBj2ca/gv5pzMsUDTCqU0/Yp
 J7o8XXlWLToztEHCggVTdk/kTtW6JLkpPvJdFYDNWk8QmJ+drw2lO9CucPzaR+MHk0MyMxTDmoj
 ha/uDvx1bKaXBCrKI0mggz1vicom5bMBAhPLJe0HVOUumILM3zOTU6UyIGleDzN00CmDrAJRWEj
 +BCcJ7GGpcuHKxoQ3aidIDcfzcr/foQoqq9ZjnWYsjnYyXGPo975A0T6KkmhKJC602ybKk1RTfL
 x7PINrlrs/DxH8HwP5w==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2a9349 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=6H0WHjuAAAAA:8
 a=nAL5nGvXzbGclLtuRvoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220044

On Tue, Dec 22, 2026 at 04:03:36PM +0100, Luca Weiss wrote:
> On Tue Dec 22, 2026 at 3:51 PM CET, Dmitry Baryshkov wrote:
> > On Tue, Dec 22, 2026 at 03:32:20PM +0100, Luca Weiss wrote:
> >> Add a driver for the Pixelworks PX8618 IC, which sits between the SoC
> >> and the display panel. It can support lots of functionality for various
> >> kinds of 'display enhancements' and can be controlled via a one-wire
> >> protocol (via the 'wakeup' GPIO) and via I2C for different
> >> functionality.
> >> 
> >> The basic version of the driver makes sure the resources are managed and
> >> the chip gets enabled and disabled properly when the display panel is
> >> turned on and off, to make sure the IC doesn't use power unnecessarily
> >> while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
> >> without further configuration.
> >> 
> >> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> >> ---
> >>  drivers/gpu/drm/bridge/Kconfig             |   8 +
> >>  drivers/gpu/drm/bridge/Makefile            |   1 +
> >>  drivers/gpu/drm/bridge/pixelworks-px8618.c | 227 +++++++++++++++++++++++++++++
> >>  3 files changed, 236 insertions(+)
> >> 
> >> diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
> >> index 43f4e0cc9bd2..e970614e523f 100644
> >> --- a/drivers/gpu/drm/bridge/Kconfig
> >> +++ b/drivers/gpu/drm/bridge/Kconfig
> >> @@ -297,6 +297,14 @@ config DRM_PARADE_PS8640
> >>  	  The PS8640 is a high-performance and low-power
> >>  	  MIPI DSI to eDP converter
> >>  
> >> +config DRM_PIXELWORKS_PX8618
> >> +	tristate "Pixelworks PX8618 DSI bridge"
> >> +	depends on I2C
> >> +	depends on OF
> >> +	select DRM_KMS_HELPER
> >> +	help
> >> +	  Pixelworks PX8618 DSI bridge chip driver.
> >> +
> >>  config DRM_SAMSUNG_DSIM
> >>  	tristate "Samsung MIPI DSIM bridge driver"
> >>  	depends on COMMON_CLK
> >> diff --git a/drivers/gpu/drm/bridge/Makefile b/drivers/gpu/drm/bridge/Makefile
> >> index 15cc821d85b7..597c443da235 100644
> >> --- a/drivers/gpu/drm/bridge/Makefile
> >> +++ b/drivers/gpu/drm/bridge/Makefile
> >> @@ -25,6 +25,7 @@ obj-$(CONFIG_DRM_NXP_PTN3460) += nxp-ptn3460.o
> >>  obj-$(CONFIG_DRM_OF_DISPLAY_MODE_BRIDGE) += of-display-mode-bridge.o
> >>  obj-$(CONFIG_DRM_PARADE_PS8622) += parade-ps8622.o
> >>  obj-$(CONFIG_DRM_PARADE_PS8640) += parade-ps8640.o
> >> +obj-$(CONFIG_DRM_PIXELWORKS_PX8618) += pixelworks-px8618.o
> >>  obj-$(CONFIG_DRM_SAMSUNG_DSIM) += samsung-dsim.o
> >>  obj-$(CONFIG_DRM_SIL_SII8620) += sil-sii8620.o
> >>  obj-$(CONFIG_DRM_SII902X) += sii902x.o
> >> diff --git a/drivers/gpu/drm/bridge/pixelworks-px8618.c b/drivers/gpu/drm/bridge/pixelworks-px8618.c
> >> new file mode 100644
> >> index 000000000000..eb0ca8941a83
> >> --- /dev/null
> >> +++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c
> >> @@ -0,0 +1,227 @@
> >> +// SPDX-License-Identifier: GPL-2.0
> >> +/*
> >> + * Copyright (c) 2026, Luca Weiss <luca.weiss@fairphone.com>
> >> + */
> >> +
> >> +#include <linux/cleanup.h>
> >> +#include <linux/clk.h>
> >> +#include <linux/delay.h>
> >> +#include <linux/err.h>
> >> +#include <linux/gpio/consumer.h>
> >> +#include <linux/i2c.h>
> >> +#include <linux/iopoll.h>
> >> +#include <linux/module.h>
> >> +#include <linux/of.h>
> >> +#include <linux/regulator/consumer.h>
> >> +
> >> +#include <drm/drm_atomic_state_helper.h>
> >> +#include <drm/drm_bridge.h>
> >> +
> >> +struct px8618_bridge {
> >> +	struct drm_bridge bridge;
> >> +	struct device *dev;
> >> +	struct gpio_desc *reset_gpio;
> >> +	struct gpio_desc *wakeup_gpio; /* For 1-wire GPIO control */
> >> +	struct gpio_desc *ready_gpio;
> >> +	struct regulator *vdd;
> >> +	struct clk *xin_clk;
> >> +	bool enabled;
> >> +};
> >> +
> >> +static struct px8618_bridge *bridge_to_px8618_bridge(struct drm_bridge *bridge)
> >> +{
> >> +	return container_of(bridge, struct px8618_bridge, bridge);
> >> +}
> >> +
> >> +static int px8618_bridge_attach(struct drm_bridge *bridge,
> >> +				struct drm_encoder *encoder,
> >> +				enum drm_bridge_attach_flags flags)
> >> +{
> >> +	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
> >> +		return -EINVAL;
> >> +
> >> +	struct drm_bridge *next_bridge __free(drm_bridge_put) =
> >> +		of_drm_get_bridge_by_endpoint(bridge->of_node, 1, 0);
> >> +	if (IS_ERR(next_bridge))
> >> +		return PTR_ERR(next_bridge);
> >
> > Should it be using bridge->next_bridge for storing the bridge?
> 
> I'm really not sure what would be better.
> This at least doesn't seem to be a requirement from the DRM core since
> this works totally fine.
> 
> I also used this initially, but my clanker said the following:
> 
> > There is one refcounting subtlety to watch with storing the result in
> > px->bridge.next_bridge inside .attach(): drm_bridge only calls
> > drm_bridge_put(bridge->next_bridge) once in __drm_bridge_free() when
> > px->bridge itself is destroyed, whereas drm_bridge_attach() already
> > takes its own reference on the downstream bridge while attached. If
> > .attach() runs more than once during the lifetime of px->bridge—for
> > instance, if a later MDSS component returns -EPROBE_DEFER during bind
> > and unwinds the encoder chain, or across component
> > unbind/rebind—assigning px->bridge.next_bridge again overwrites the
> > previous pointer and leaks that reference.

That was my second question, why can't it be resolved in probe()? I
think current code would leak references to the next bridge.

> > 
> > Because px8618 does not use next_bridge outside
> > px8618_bridge_attach(), keeping it as a local pointer with
> > __free(drm_bridge_put) (which ignores ERR_PTR values in
> > drm_bridge_put()) avoids any leak on re-attach, matching the upstream
> > nwl-dsi conversion:
> 
> Regards
> Luca

-- 
With best wishes
Dmitry
