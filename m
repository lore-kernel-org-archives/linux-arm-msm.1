Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952261;
	b=eJoLIWf+ZewDFdRJz1bYIOITpH1IsSdZCdmijMgls7NjsGdUe/Btn3XA0d4yBsmgNf/A
	 YuCpzR1K7AsbyMmzF3ExGU65U+4M0qcwP1QHtLeu972tM2rSZqOlUUzxJXqoQ6ELneMD+
	 IvA16KUgPbeR5RlAiGwGJt5IQBgBZ1efjyKhLtQJe11MPAXzAK2AtJu/2MqgSdX5bkP5q
	 l0h0EaVEVvCRIz6+f9c/BDkitkzfaVtosE2sDyx4VV7XuGeMVczaV+AYd3qekpsKWA/Pz
	 NBwJU3wQzRA5+M4tLJJNXmCWVZacp05kI/1c+UC+hBtxKJdIglb+8DbQygrcwNhgW5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q0XP+LjyDgzlFFFIqBR+BUKnA8e6H1IZGNNG9GnYXZg=;
	b=LpERomWPjljCSRghYxT7B4ZGEXyz8Ecb/yT9D6IbCgx4bXaNDO767B98pF6435s8jemN
	 7u4kmETkwI+SzlaV6bGK3zWBgBiuq/TtWu+5l3vNl5dj5ma11aGVOFXZPBqhxKrYPKQhg
	 rgUd5HjFeYWeHiLtfCFie8rw9C8zdhBokpocvZInM6Ql/TjI6eLhwdR0ycwoxt8TRzvst
	 sKNmpOqlXIfAT3/2Dt4Go4Dxrj7Nm0VUSWw++PGPmjxzUzYknD+oLXRUe3FZd3DqhPVPG
	 kPnIHhcwQ2KFgPxpvMVBtxF+GXJfiLLpAYtdD+ncxNoH51XVgDXJUBbi+ewcIT+KqeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DASNhhgz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UeQoSGOT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E3E606A333
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E3E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DASNhhgz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UeQoSGOT
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELiKW3956615
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:10:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Q0XP+LjyDgzlFFFIqBR+BUKn
	A8e6H1IZGNNG9GnYXZg=; b=DASNhhgzAmE1gfJc+cSPNRXodNPNHIEkpDYTNx9M
	PkFMeO5YjrumBlsbZpphEsQWYA9HqospR/DuhL7r0ZSXJ3DuuSL7XaSk6TJTAiaa
	Vdr/V4YDfcS202mORbK1cz5WGIWnDbgsdxvX939PczGfYvNjm5eJYnIzsV/+5jJ+
	1lh4BsKSFUqekJji3XuS/FuI5lrGwKDpk2FjygPhHtFFdpa9Ld619L5uTDAKp8KO
	9UJ51qZEXrkFNHpUCOwTWhMECrQ21AynKBRibit6F2DWg12vfXbDKa6F4YOpCgDh
	Dgk4r8D6lVhX1Jn2uyZM97aSwNBVotsPAb/DNVQT/cvbGw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbugb8dt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:10:59 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7dd7f167864so86801137.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 07:10:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952258; x=1798557058; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q0XP+LjyDgzlFFFIqBR+BUKnA8e6H1IZGNNG9GnYXZg=;
        b=UeQoSGOTLOJDEnMGOWr8TNtVknPdWEOCWB8mETGCeiiyFIH58AObaPuqKlXvM3gemN
         dgUpWdPXcsKF+Dm2DvGUqGVOWRyHU5kCeB3UrzWaV3kQAq+dJfQSIQw2UYHfsLVlKDS4
         5HUIc1mh23Xu6PAdiACKogD6tOsqwHIRGPX6tJfCopEwpkcV9ijxMOD8zgPe2oXVhCyn
         2Z1RNbdX0Hi8yXejE5/KYixOKuAxzNlJls7kAlv4ozY5WF+NlN2WKEeHE3mXSNHbdONf
         r8OkNrz+faJ0Qg4ThhpqmPgv04w7SUhDnkreBpzA/mCyQLSsU5LVNfqWLzQTTOn8B39l
         LICQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952258; x=1798557058;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q0XP+LjyDgzlFFFIqBR+BUKnA8e6H1IZGNNG9GnYXZg=;
        b=ubwhCfIzCT4PoQ/U7SwIgWo2OtYWsa1QJnQ8FTECMiAN9bHzrDG2xOOWwaho/xm0xK
         OX9L+MInwtvChUY8j9pwjyeKHB4cJSiYmDi9kX5MkxDpGqGAPQkZx4IlD9mycxTKZy96
         t4X4b34aD1kVHmGrWFLdP4AxokJPA2PU3RTGJLRydw6K01cZRhtD4tmfCfuP7Atub9nd
         GnoGWc0BZmWcXQmBswq5HtG5hZjcjh2SFWQqmsVKfU6m7VuXIBCoTrXyyEL9AQd1+zd0
         su/VQ+aA8gj/uSXlurnS+vMdo/arbtuHtZd70QA6nXEH4nmfkXD1XW32mq71SUHtOBeS
         DWaA==
X-Forwarded-Encrypted: i=1; AL+hErFklttawLul8NQYQtV1UljN5QVi5Pwiz3pp1EF8MPMCJ4VfWe0Dy78LUMaSIC6p/G5kuJu6TIbO6nI58eC4@vger.kernel.org
X-Gm-Message-State: AB4q+uFlEZ5k8MLhuYk51zKt6M8h5Ly/mb2VdpuyxF7PBE/EJjanwW/j
	ajtXmrtQO0+TUfWxZJzhcqTtRsp/0hxaOc44G88poozivTw6xdgJEnAYWFHBSOZ3kLtOcjgmmGG
	BYxGijI/QVv7/HmmUch7KnZD88Rbx91BwTzp8M2OHk2pRWRB49XgeEEoKAD3aIV6n8Kox
X-Gm-Gg: AZFdTZfeynwnT91EP0IoFTQvHxpdXofu/6Ua6qALtGxikFlKh2WvjlboOCUV0D2MgU6
	LYuLbbXDzRQdCUM8TBtPdwUiMGqriD/ynQ7qvhzRuFVTEryafbSzF//yi5UuitI3Jz+OcOQsleJ
	6R9LH7Ot70Ht72uZm0surmynuIYoGer2yUOUffydlTyeGV2+1XV60EWK3+ycBwyYQaG67Ypqhsa
	c3jvlquV8vluttgJ/puB3B9tUTla929Nsq9DnC/IcKZSohU85UI44fXKLUOWteGfYnoVnptFBmu
	k481el4msDkO/FNv7mdBMPdyVqNUfR1JyMC/ZZ4duuX2Hrr82Bs2VOBZDVKgpuvnG16cEVXNWJE
	LRe/Yo/1U9IVWCVnzFjOGua2r5R16AOFQcVTcuKvQ0RxoK+JoTGTm68+D7ptZ6iXk5mT2N3D6vA
	R8SZktCDPv5SNEVQLNwa8xKmcX+cppBM7gB7oXcE0XZOEwf7bsbSOcZnjJz97Zx4rAbNWpufCk
X-Received: by 2002:a05:6102:b10:b0:7cc:2fd1:7143 with SMTP id ada2fe7eead31-7ddc000cf22mr756379137.17.1797952258035;
        Tue, 22 Dec 2026 07:10:58 -0800 (PST)
X-Received: by 2002:a05:6102:b10:b0:7cc:2fd1:7143 with SMTP id ada2fe7eead31-7ddc000cf22mr756316137.17.1797952257569;
        Tue, 22 Dec 2026 07:10:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258bcsm24761231fa.2.2026.12.22.07.10.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:10:56 -0800 (PST)
Date: Tue, 22 Dec 2026 17:10:52 +0200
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
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v2 4/8] dt-bindings: display: bridge: Document Pixelworks
 PX8618
Message-ID: <l3jvjga5p2zrfnfygoyfo2asmujkybfg7ud2zblhyi54qbrpqa@slyykg5a4umq>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-4-5b8052d07339@fairphone.com>
 <ubhgzec7lanq6kuwfcsz3pwb63rhytnf54nz5xvhr5gulfwhnz@jdhv6yu2hzfz>
 <DNRCN5VBMAG8.53WSQU3GYK0M@fairphone.com>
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
In-Reply-To: <DNRCN5VBMAG8.53WSQU3GYK0M@fairphone.com>
X-Proofpoint-GUID: rmE24L8EYQKShA0SHco9SkWKIYW9HY74
X-Proofpoint-ORIG-GUID: rmE24L8EYQKShA0SHco9SkWKIYW9HY74
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX3nU9GZocYNya
 0pTHrtnE8qNsiC11J5QjAE/HkiA9VA1qScO77CuZEjwmPPrr1MYoib51uh2l/RXgrVBl4quGlI1
 X7PhOkew+SwSJNDzrcMs2tRCo77bgoQ=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a9303 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=6H0WHjuAAAAA:8 a=MWjbUfh-XFPxh6BrjscA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=sptkURWiP4Gy88Gu7hUp:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX+Hz67SEIepze
 RC4wmlrZYTtGcTomK3yl9hMUeSpa+LR0oxuBmBHOETO186WADwkNjw3exRhnkYHAL/P1MXVgmV2
 9EA46YGrwZ15vhqEYdzZaM9ERkyfcxwWzGHes8HSH8DF22pPkImZkQdYRSeY4PHHORk5xacOOhs
 qMTe10M1ekmAD/ieGDqEIvyJlAuLUT2xbQRmS1XZMVi6Dw2wjJEzDz7BlaRMFgcUjKPeOtPmvA4
 HhmslkEo7ouyI+HOpozGwWF05j90UkJA4w5V9aIs6E/5LITa+c1+/s15XiNE4BN2iXgZKSfIQKu
 cy1KwVYc44iluXM5JvJ2gr+myPz12SCaO0GWhGWnhsXR/LFaBV3tFxJEGohf4RmmhVV21kS1f6Y
 A7l1uX4AOSywhjkRnkxKHlPlwulqzX8Dz6ZTrBIUsajQdO1je1dNdvshKQZkWMFNGwXuz+9Q/24
 r0Bd9LlfOYSLv/5luVw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220044

On Tue, Dec 22, 2026 at 03:59:41PM +0100, Luca Weiss wrote:
> Hi Dmitry,
> 
> On Tue Dec 22, 2026 at 3:47 PM CET, Dmitry Baryshkov wrote:
> > On Tue, Dec 22, 2026 at 03:32:19PM +0100, Luca Weiss wrote:
> >> The PX8618 is an IC that sits between the SoC and the panel to provide
> >> adaptive tone and brightness, color accuracy and HDR upscaling.
> >> 
> >> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> >> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> >> ---
> >>  .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++++++++
> >>  1 file changed, 118 insertions(+)
> >> 
> >> diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
> >> new file mode 100644
> >> index 000000000000..34334fcb9896
> >> --- /dev/null
> >> +++ b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
> >> @@ -0,0 +1,118 @@
> >> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> >> +%YAML 1.2
> >> +---
> >> +$id: http://devicetree.org/schemas/display/bridge/pixelworks,px8618.yaml#
> >> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> >> +
> >> +title: Pixelworks PX8618 DSI bridge
> >> +
> >> +maintainers:
> >> +  - Luca Weiss <luca.weiss@fairphone.com>
> >> +
> >> +description:
> >> +  The PX8618 is an IC that sits between the SoC and the panel to provide
> >> +  adaptive tone and brightness, color accuracy and HDR upscaling.
> >> +
> >> +properties:
> >> +  compatible:
> >> +    enum:
> >> +      - pixelworks,px8618
> >> +
> >> +  reg:
> >> +    maxItems: 1
> >> +
> >> +  clocks:
> >> +    maxItems: 1
> >> +    description: Clock connected to XIN pin.
> >> +
> >> +  reset-gpios:
> >> +    maxItems: 1
> >> +    description: GPIO connected to active low RESET pin.
> >> +
> >> +  wakeup-gpios:
> >> +    maxItems: 1
> >> +    description: GPIO connected to active high WAKEUP pin.
> >
> > You mentioned that it's a 1-Wire. Is the actual W1? Do you have an idea
> > how to plumb those together?
> 
> From what I understand, if you pulse this gpio N times, you send a
> specific command to it.
> 
> These are the commands from downstream:
> 
> IRIS_POWER_UP_SYS, (1 pulse)
> IRIS_ENTER_ANALOG_BYPASS, (2 pulses)
> IRIS_EXIT_ANALOG_BYPASS, (3 pulses)
> IRIS_POWER_DOWN_SYS, (you get it...)
> IRIS_RESET_SYS,
> IRIS_FORCE_ENTER_ANALOG_BYPASS,
> IRIS_FORCE_EXIT_ANALOG_BYPASS,
> IRIS_POWER_UP_MIPI,
> IRIS_POWER_DOWN_MIPI,
> 
> I haven't quite wrapped my mind around when I2C control is used, and
> when this GPIO pulsing is used, but I'm honestly not too interested in
> this, since probably all of the fancy things this chip can do, can
> anyways not be mapped to upstream DRM interfaces, I assume. Downstream
> is using custom ioctls with custom user space hacked into the Android
> HALs.

It might be interesting to discuss, what the chip can do and what you'd
like to be supported in upstream.

> My motivation for this driver (& series) is purely that this chip
> consumes quite some power when it's left on, so we need to power it down
> to conserve power when the screen is off.

:-)


-- 
With best wishes
Dmitry
