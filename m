Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360264;
	b=5i1A57v8SyKXu/1rtHl8IcFflZRWtM+kjFfEcTSYiRvOsw+bSAgsZUPxsDBy17O+KblG
	 z7VF/dIcUuSy92WZS9JBBCApuseULk2iF0D9GF1521A6nV9i3HiI49kp5Afkv7E/pQLf8
	 apFti16iPw2XzJvl1huo4rGfOJY4BQzBXN2ZWWXT1O8hKf2c5qVSNWfQSMvJEFdKPJJPy
	 2X6JhtnejyYuSDYxj/TP/C6XIwCIEOPkBWIxyOwm7JiElimcKCAZm5mHT1Aznw8ot78mU
	 x517NkuOC1kZ2o6LzAdvz0Ou160a12XsB2OW7wac4O7eg1OlCtBQmGl8uR6S9nJokpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360264;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Y0WyUpYWbydVeS0i9awbA+9+bEwxab3qNvuWDU1UtE4=;
	b=1mBme9JnO2zjo2m1HxY7+4ofz1boISryWvqJmEeTlojD3aCTHxQGAg+suJc2b/PZXL56
	 LKXjkuY7zpjGJbAEn96IX9nE3WyX797+O5FCD6wUCIu/6j8RkCCbPYoES3xxoY+W9ZjKN
	 Efy2W3N3QCusVlmvP0Vjuh5zDIJ9cXkmgAbs3liPH0CMUiYhT84PER1F4K0BpOOYxlSAD
	 C+vzbQoeoxCiUUCCGwqFD4THkYoAk2EkexxXaya70jgesUBXHb8pzyQnbIPn/WAfE7bxC
	 KIJX84O/b54qMj+yzxD5QTiv0YGEtQidEcE1YcXE3MWr+CLramdEAiKUXmQSX8LUA7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHS8hXHz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bt2vCFun;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4FB606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F4FB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHS8hXHz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bt2vCFun
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwcDQ1006567
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:44:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Y0WyUpYWbydVeS0i9awbA+9+
	bEwxab3qNvuWDU1UtE4=; b=YHS8hXHzgN+DukOLOgM8uytHMN/FKo6bYFHcQPi9
	RJnG4vfud8MLCSr+UoQtt6HARScC+rG3Ia+3RttQ6nuyJM3Nfiiwsgu8PoYv5Zxc
	PALQIUgGPZqO5zAuqrUTU4uCY4L+neGVmmAAJ6nRDxW50WRjDoocdDuk+GtvmVCw
	SThBZr08+WpZedaUfyWIkfRez3v6z9/U/MH+PqaL5F+G6F/bxlp4hhTOIGyNB54b
	WAley9alDMO9ygkqEvBa31eDpzu5RHkYxku7bBUzbdFbHIWNm7yOnPD5tDQ8MQIb
	na+EdcH6LFxayCYjb3I+Cn+xrYdDNpvjO2qbeV97JZ5z2w==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgtxnw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:44:22 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-990aa76e3daso225237241.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360261; x=1797965061; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y0WyUpYWbydVeS0i9awbA+9+bEwxab3qNvuWDU1UtE4=;
        b=bt2vCFunxNZhBLcpvdcY1GrBJJ4yulJCtYHrhv4wpP9aiEdGvsNpE8ZQQKXdqHYULc
         ZigRgMrFlMAsjZYfZLK+hr8l+TfcdWQt1sKPqEhGtK61nTgthMBGEkk+TdYPq7rPTMk9
         aB6jY8DwkI3UdchFetm0yXqPV7BQvpjCYK4RyCGu3vzj4ZoY/M7Q0RuxZM1hkB5YJYUI
         9CoppbJ0roGr2YsqgDIZBrdzJ4S9TuajNi7UvEU5tFxdCNtxhv9t7BtPZ+dp5nIY0CK+
         dpao9vnkk9Csf4ITDtoPotUd8OO80c21D9Z2eTTu6MphkxUKFQoc8nf0sQLqB9Eij0CE
         tC0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360261; x=1797965061;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0WyUpYWbydVeS0i9awbA+9+bEwxab3qNvuWDU1UtE4=;
        b=nKQXgtggjBBI/49HAPYBUFAEGcaTG3uHxpdD4cLvi/phRxaBds1c7mPe4N246QnsNY
         kXDoc1j9gBzaRWXyptYx7SPiMWCBSart1whsGDc9UENirIF3fCGkmuVjphTHeKqQcM4j
         Hj4dwG7erZwrL9Y8eGImYxZBVbxD1I7rBnHCL5acz9s+VH4QPINDilJhqjBuOwR5VXWZ
         gjpUmpd8WPL7EMlLiX4d0sYTjp8uO4oWz4+V2mPldCd2rGYbkgYWLlbRZebXyH5gGY+E
         LdpGa8JoSE/6nCCB56V5FAo2Sgl+q6nEpRaC9UUp/mgefyeNDbKM7CbC2Kh00M7TGCo7
         0cCQ==
X-Forwarded-Encrypted: i=1; AL+hErGS4dGdAV2xPIehC00ydUcwv7FMQ0FtmSB2Pe6CmVFKUokD8PE0DpNAJJl/2T2Wt6xuaaX0LSxRv7WFK1HL@vger.kernel.org
X-Gm-Message-State: AB4q+uEAI8SDTf+kElnnGLD7d4TpyGVbT8lqak3Bf2feiQCJpi24O1vi
	UD5w6HhiYpZyXoYpYNfAnIBBJqCvXic/YHg8xDQhIH6pPT7P3lu6+kUFzq407KGBOl/5aipxEe/
	w6auX0GIbTzko1D7HzZKNJaJGb1hCPuVQZfP/VP+hDS6GgmJzPOAEEGyeyCCig6NdYpdn
X-Gm-Gg: AZFdTZfj2EOzkVPpa2FeOev/d9AYWOAEgwhmnXxNVdv+74bnJwB+DATQoz8Aov39S/4
	R0WyQ0ZYk8N7Te6eqDJkFLAFZX/fZPS+t9tjH9Yp81/L208tT+99rUd2Wafs3ShBLSXyv6wIR+U
	CV2wFMhtbWQpBY1X4W+eM+uVqcwe1je+fde4ptckV3KWmdd4ma30DtR3DuQdu/MHZqaZ9tnQHNe
	t+oEaV3Aug4QXjb7xYj+3bKTBrVyh/XhuOvkpK6K63/fS2eJSVHNAqOxJJLRp07YThUwAVx8FM6
	aL9GSJWkNYhBvB+14e1ctT9hOygrRJ/xUw700W6rN9YKSDyOEVqnN6mFwrEYwBAi1KT7H/sBa02
	i+5+uB8mW7GB+f1Xqkudp6A/bXcZLtZziZ2JTi7tah/3oD7mgApLBnM6QNftNCpGjjbmksk/YEJ
	3/VhCYhZlT9imBz7Vb0ts6FUu10lk+IvoG4Rk6eiZb9f6kIsf18O0WGmlucutD6+FZGgdh0Kw6
X-Received: by 2002:a05:6102:3f01:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7dbd04664e7mr241273137.28.1797360261444;
        Tue, 15 Dec 2026 10:44:21 -0800 (PST)
X-Received: by 2002:a05:6102:3f01:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7dbd04664e7mr241267137.28.1797360260958;
        Tue, 15 Dec 2026 10:44:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403ff93asm651013e87.30.2026.12.15.10.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:44:18 -0800 (PST)
Date: Tue, 15 Dec 2026 20:44:16 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Peter Chen <peter.chen@kernel.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 09/10] ARM: dts: qcom: msm8974: add the HSIC USB
 controller
Message-ID: <3x3rb2oumtiflf7b7vwasa5tbuft424brltof6athpqnjdvgkh@bavxk5gnxtbo>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-9-e5f93ea76ffa@oss.qualcomm.com>
 <6f11fda5-43ed-46ff-851e-e571be749a31@oss.qualcomm.com>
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
In-Reply-To: <6f11fda5-43ed-46ff-851e-e571be749a31@oss.qualcomm.com>
X-Proofpoint-GUID: bIXmSpboKpHEflWVS9QwUzcY2uxauMnH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX96Thh4kazXcI
 yhOXXx315iikQgddVbI0AaQ9jhRV5VzaEldhXmr+Py+k0wurxApJox3V8hr+1tx41TP570IQ4mx
 ZD+woUV0AcOmGJB2movXXLlLWWb0VkI=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b218a86 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=FM-B9fZMb5vGLN71cy0A:9 a=CjuIK1q_8ugA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXxePP+MeilXOH
 aMFN0HFuVemXVU/YXJmI0cUgTU7A3Iu/4niLyOJTS7a2Gl9lw9TdzovdhhbF224OXgyqZkCElGd
 bt0qgE7BfcapfVyGGniUGPcTWWV1F1dOOugl7M36s991vOyM6lneYQ0dmlzI1O0RMcdYaaHAcMF
 vDHoz+SUcPRgEdGV0wgKrWlqMzlpbV6YBB6ADTMUtlk2TQfUlfeR0Vrmg7TMzDnJGhNrXm8sqr9
 Bm+p9TC1OuflPNjnx9pkjNe+Fnd9f8Pd785z831R6Q0O9kA8E1QbZJf8HvjGPyuGDzAbipN7kap
 bGjfc4V9suwDZOSYm2W7Lv7qNOpfZwFXBoh2KZ3yHhS6BSyIBebklpg2PW8Q5mKT1SIEYe8ko7C
 Lk2aBbuB0fYXZzvc3yyrmwXyaDlz6QyYWXBECF/49RxjKBm6i2hX1l+2nbIq8gTI32FocA260o2
 Dtpm2pHLS1IH4gI0UDA==
X-Proofpoint-ORIG-GUID: bIXmSpboKpHEflWVS9QwUzcY2uxauMnH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150074

On Tue, Aug 18, 2026 at 12:16:27PM +0200, Konrad Dybcio wrote:
> On 8/10/26 5:42 PM, Dmitry Baryshkov wrote:
> > The MSM8974 HSIC USB host - a third Chipidea controller with a
> > dedicated HSIC PHY on the special hsic_strobe/hsic_data pads - is not
> > described, leaving boards with HSIC-attached hubs or modems without
> > upstream support.
> > 
> > Add the controller and PHY nodes. The PHY is a ULPI bus driver present
> > inside the ulpi subnode.
> > 
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> [...]
> 
> > +		usb_hsic: usb@f9a00000 {
> > +			compatible = "qcom,ci-hdrc";
> 
> I see the driver determines whether the controller is a HSIC one by
> querying the compatible string of the PHY.. fancy.. would it be
> desirable to have a separate compatible for the controller itself, or
> is it more or less the same vs a non-hsic one?

It's the same core. The only HSIC-specific difference is skipping of the
ULPI_TX_PKT_EN_CLR_FIX. All the other differences are on the PHY side.

> 
> > +			reg = <0xf9a00000 0x200>,
> > +			      <0xf9a00200 0x200>;
> > +			interrupts = <GIC_SPI 136 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 148 IRQ_TYPE_EDGE_RISING>;
> > +			assigned-clocks = <&gcc GCC_USB_HSIC_SYSTEM_CLK>,
> > +					  <&gcc GCC_USB_HSIC_CLK>,
> > +					  <&gcc GCC_USB_HSIC_IO_CAL_CLK>;
> > +			assigned-clock-rates = <75000000>,
> 
> Do you have any docs that would detail whether we can run with the
> slower, 60 MHz clock here?

No docs, but both msm-3.4 and msm-3.10 list only 75 MHz for
usb_hsic_system_clk_src on 8974 (and 8226). The 60 MHz entry exists only
in the upstream GCC table. It also wouldn't save anything: the vendor
fmax for LOW is 37.5 MHz, so 60 MHz still needs the NOMINAL vote that 75
MHz needs.

> 
> > +					       <480000000>,
> > +					       <9600000>;
> > +			clocks = <&gcc GCC_USB_HSIC_AHB_CLK>,
> > +				 <&gcc GCC_USB_HSIC_SYSTEM_CLK>;
> > +			clock-names = "iface", "core";
> > +			resets = <&gcc GCC_USB_HS_HSIC_BCR>;
> > +			reset-names = "core";
> > +			power-domains = <&gcc USB_HS_HSIC_GDSC>;
> > +			phys = <&usb_hsic_phy>;
> > +			phy-names = "usb-phy";
> > +			phy_type = "ulpi";
> > +			dr_mode = "host";
> > +			ahb-burst-config = <0>;
> 
> need required-opps

Added in v2, together with the GCC being powered on by the CX domain.

-- 
With best wishes
Dmitry
