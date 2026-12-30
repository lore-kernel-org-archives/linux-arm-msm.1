Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798618348;
	b=GKXGbkWrkybvtc6MpGIhH+6arFX/IfVFeFiucqYqKIxiV47IgRHl4YUjlqJkrnU4wXIc
	 J/ULdHXFbjAVwF/Ibb/GQe5UA6Iat+8nb6OszhWcFqmkmZ/cIBDpUwjmDCYWbH3X7CJvy
	 VVRdCo7RKC8epluYiSZOB2/3IH9JUgrbIeiHd5IG8+t8Pv7jBJc/wP0WpqK3zwZAeKnRd
	 2zMAyBV+GbWn8EL0jivdHvXGGhtUMohBLgmzh6UW7fVUO2u68pLD3X45mXIr6c3p861v2
	 Q5MqD7LcYlA0MWguYhGpvEqM55rLQ09ZoLjpXCeVDM/2OeDuBphv2ESu9kvbv1V3Vwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HUZhJ9tBC7C3RMOKpIMYmwFPoqLabwoXWm3A9Xtqxj0=;
	b=scBIpOzypI6v1dBxEdv6h48MUU+Mc4/r4p0x4f9mHRMPOXjJGCHfP1KAjA2QVGB3iWgq
	 UnifKZh432iztI6nf0YKlXmB5Wj49Ba8VdLSqrWSi62GbBPcD61SYJApgG/AQWuedjiYt
	 WlSraeiBwX7q7tqXEebJ6RWt0sqtniAXNLeqf8uBCqt9sD7d3GUFN98B9+YwUQQVMB4Vj
	 sQlURDgwozoS/9qxQRu8Ih3mJ8dEPQrYsjCON6yP61q4tEqILZKJPJayCCEPjdA831uby
	 4JDS6QvKtHQOXZHIE4V78w/OJFrrJNxgL8gjF+m+NZl4jqFTf7ZcNdTXtVxZn46NnOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AahIgLFq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eZJ7BL32;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F4F606A695
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F4F606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AahIgLFq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eZJ7BL32
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a8mB1201316
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:12:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HUZhJ9tBC7C3RMOKpIMYmwFPoqLabwoXWm3A9Xtqxj0=; b=AahIgLFqH7jiv1Xn
	J4NXOy0WR9V5wt8lGEzmE50wvvi6gjmncCzPCSkjnlMEr3XBvT38ZLKUjguwUVHS
	v81KuZjakYSj9fkibOg8/oNub8yOIV56RmJNti/ED8tzx3FoYBk6rfK0LFZFYEd1
	JzjA+rSKPu/On0mby1dJIw0I+ZcgMengoEOv4Mtjf6/ft3PxZOM5bHvWcT6GschY
	AZwJ9VducLJjC+TP5DwvqNntDUt/XziF9/qWgxkMQ6ixvrnMMOSrJ9eyddFY4gAc
	gpBSetLkPOhuv3HslXl+cObMZX6WVlmvbY/KSpOWJwzs7fJjBOIXdolPM3p0aTwp
	Z6jEtg==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn8a0d3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:12:26 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b8e513e3ffso104949557b3.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 00:12:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798618346; cv=none;
        d=google.com; s=arc-20260327;
        b=D+Qwc6thm+cv53mSD2rseDG8KzJCgZaByJgtImovQpjpqdX1eoj2BYlPW+3PqkY12h
         bbmZQVqB6jIKl5w6IX5CQA4t+9FyITAUI+gxr8C/HGG5li21K8Ltv1+Z6n46h2rFKbyz
         fhCINaCiIdgAgGYYyp0x4wj1Mz7gABe+D3vN3VnoinJpD5E1ZL+YPIk9TcIly0pkxpQN
         60+Lo8AlQGJYcyJYkjuNEwkBzKemWauCC73+WgmsS90PKaN8OhbtlS3euIe/WxwWG2cK
         J778vXE49grbMqYFG+sDuk+4waZVQoFj5gYEjaiUj2733+70yjgsq6W5UiBm2yorutCI
         l2kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HUZhJ9tBC7C3RMOKpIMYmwFPoqLabwoXWm3A9Xtqxj0=;
        fh=Xz5k4lxMon2+VnXEtEpZsZiTFLj+z6oDa+NT6tEHFUw=;
        b=ZxQMzvMWodBxPflEggleFUjSZSSkzUGoP4Ry8iuMKU0rjCnuvXbuCckfJ66tf4SG4L
         hJmq/OIJpeCRjBeJ29tWGS/WPWZc/LXamz7qf4cPA425UCBHd5wLWVbF4jKwjrqCPDKa
         JcwDd8iyC1Hil1JtK4MlVDHum8vXUBfIzA3zTV2iJVx6tI2FxwPKJk+DUgp4RVM8f9As
         ZGyK8Q7QZLO3U87pyWzW+OGc8+cwicb1tHZm7okReXq36G/5UNyqdO0f+tGJtg8sBmp3
         p07OknNqtRg8pZ/Zerk5LT2XiOO4T/nDy8yUmlLHFA62s38yn3CZhvleC2K4ceP0Jvge
         auWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798618346; x=1799223146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HUZhJ9tBC7C3RMOKpIMYmwFPoqLabwoXWm3A9Xtqxj0=;
        b=eZJ7BL322t8pMbvgCHhm8fIXAL+mtkTDOetgZhtOKFpsYSw+yj/hbawjrwyREjHzGX
         spGGPWpYJs2DXJ/5dntgEtS6SkJcXChNDfjCcQTKDcfOzz0AIZ+uG9tc+Tvewuh5TL6/
         kOVs3S7UsN6Kz+PaTrWa9FgmehVKWjA/uYltG3KKd0teQiyEIkElyV2Pfk/XFft4Z7o2
         GPgy/L+ER18NLfgFje5viS15FY669bqnu+T2k6I5SK21+nTyQ6JiThuqleuu4gj/dmpQ
         HBYfwgwnPTXCTeYTGKOTcOuodOKjbLMsgBm/SBh+2AsHapzU/87XDRlYmt0gphMGB9AG
         ii4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798618346; x=1799223146;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HUZhJ9tBC7C3RMOKpIMYmwFPoqLabwoXWm3A9Xtqxj0=;
        b=bbw6fWu5Gox0NF7k/4qdv25y9T+ZX7LHoOtqDShjjwJJbw+jSe2DaKgsmdmqtwo2wr
         /mkOiC3cVynYPTu7XGcqOoOyabiM/8Ta0cyYGyP71sNo9bTWWFrMdeDL0DsW/pr7JZIe
         sgjHLFl4lgJDyud2t4J2Z44MdFBZxPQJtWfmPIkhTFko8wt3wby/unoOsVew50E8xdYm
         OQ1pIuH8FznhaTrFH+rT0CixegySf/Ih1X0C4uwszrSXJ3Y7JNYYYV/FtgzoKBm1kmao
         O/FSwR44+0AwWGIhjDbj2ztAoSsIvGIqWyT+YtBQ+HCmsoJtxpkAAMeKvc5aKOAl1wxu
         IpAw==
X-Gm-Message-State: AB4q+uEvPZjgW5kpo2odqs5AlSnKDGiA6T/dmqQU9Sgh7lcn09cgrvco
	NrZRYk6yQ7e5l/bpU0mrLwE6/2+RhslAoIZNrYZJ1pMXi4cQc50xSR8PzJ0+Pr/OMfkr3cmhKfb
	nI3q88fz5f/TG8+8ge9bkwtdMP4EVP5v0jFXJFCT4GSKERxpX7sNlIY+AEntgkhroHqAJ0XjB0v
	sn9JDW49WuwYUaI130cOsfnct4hF1bgvmf7ZFab5e9xSQ=
X-Gm-Gg: AZFdTZcLYk1HDrva19bEp8dUj5+MSj56Y4ZwoH7bfDMKeXyf322DdOPAucPyQuuqg4A
	ZWCtT1M4wqk6lefW6K35riAJlr1zM+4bLQzL9azVq7J0dTiKngnWOE0rXkfFE+AxuZ74qZTBwqT
	AB3SbkY2c9TfJuGnFhU6eT2ykklQRYrgS1DcvppONZzHzoUNPq/6XCm34GRXUVJBy7rTv5
X-Received: by 2002:a05:690c:60c5:b0:8b9:74c8:e23d with SMTP id 00721157ae682-8b974c8e8b7mr22944557b3.55.1798618345788;
        Wed, 30 Dec 2026 00:12:25 -0800 (PST)
X-Received: by 2002:a05:690c:60c5:b0:8b9:74c8:e23d with SMTP id
 00721157ae682-8b974c8e8b7mr22944517b3.55.1798618345351; Wed, 30 Dec 2026
 00:12:25 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229-stmmac-safety-fixes-v10-0-c83c5d9a2db0@oss.qualcomm.com>
 <20261229-stmmac-safety-fixes-v10-2-c83c5d9a2db0@oss.qualcomm.com> <sashiko-outbox-292441@kernel.org>
In-Reply-To: <sashiko-outbox-292441@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 16:12:14 +0800
X-Gm-Features: Aa3M54ogOBR3-xLF3RRTK6DILClrCPyc-jVPiX_bdmEvVVVWvHlRD0IRe1wHmX0
Message-ID: <CAPTcHHT3D+s0QMSSuCNL4J9UwgM+BvQJxWxX6ETSsDv1Qs8bzw@mail.gmail.com>
Subject: Re: [PATCH net v10 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMCBTYWx0ZWRfXwpib90Nzte7I
 cv9BoEXbyY2OOpOa/PLmCLD0b78vgN3H+6m6zGhJeaSGxYHv7TQ0GUpaeHrSAUd+rdRUJIH3EIk
 5Ulg5YTkZNG6hKQJVyVlNBTGHblog1dUU2C5XkaX7wBvhGU5/yK/OeymM9aioqXhUWXRBzLrnZI
 EJsHAfBIM1wA0BegTB4S0x0vRsFX1BFiRyeImuLtZOVef4buJhQYdEC10Pw6yFnnY4nG1N1e6K/
 Q24kDY8JxiUBE541x02/bVgOM4tWzUsY2mgXLg9cEV7kFMk8ySlQodp/dtjxu8GmSis9qh9rkHa
 QnLX7O8oYUpeOYz/9VrPSIOHNR5RLjGllWb5J/90tiq91k1xegDdHq8bQkdqdeZ2f/PJoDgQzG7
 mXvXtzLP+E61WX76pVwmZ6fXNqlyl1OufeZKEhCqkSWZX8VuniU5XN8I9dnap1fI68s4hR49Cj7
 Qy+z/I65VrSi1RuMXew==
X-Proofpoint-ORIG-GUID: VZwQ2SR6_qvqpIM5xpfQaAgD8ws4YtNy
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b34bcea cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=JHbkI3Peu2K3y8TmYeMA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: VZwQ2SR6_qvqpIM5xpfQaAgD8ws4YtNy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMCBTYWx0ZWRfX9YWNPxoJSaLD
 5J1y92jp4H1kx08xjZyWN7cNcZeoTIqfi3NGMmO5oggBHJAr1RvXPxfexZGaA479XQG4dB3c7m1
 I4vEzPiqQUX+a51omOczpGwNRsP5TIA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300030

On Wed, Dec 30, 2026 at 3:42=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] net: stmmac: XDP reload cycles safety IRQs and races with
>   mac_link_up()
> - [Medium] net: stmmac: unsynchronized safety status drain races with
>   safety ISR
> - [Medium] net: stmmac: dwxgmac3_safety_feat_config() omits BIT(5) in
>   ECC disable mask
> - [Medium] net: stmmac: __stmmac_open() runs phylink_start() before
>   enabling NAPI/DMA IRQ
> --
>
> commit f4bddc2b5935222930d31a1a0995db1f950bdaa9
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> This commit disables and drains the FuSa safety checkers during
> stmmac_hw_setup() and stmmac_mac_link_down(), re-enables them in
> stmmac_mac_link_up(), and moves phylink_start() after
> stmmac_request_irq() in __stmmac_open().
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/n=
et/ethernet/stmicro/stmmac/dwxgmac2.h
> > index 0107c15e1d390..331f5eb92ed4c 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > @@ -279,6 +279,13 @@
> >  #define XGMAC_ADDR                   GENMASK(9, 0)
> >  #define XGMAC_MTL_RXP_IACC_DATA              0x000010b4
> >  #define XGMAC_MTL_ECC_CONTROL                0x000010c0
> > +#define XGMAC_MTL_ECC_CONTROL_MTXED  BIT(0)   /* MTL Tx FIFO ECC Check=
er Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_MRXED  BIT(1)   /* MTL Rx FIFO ECC Check=
er Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_MGCLED BIT(2)   /* MTL GCL ECC Checker D=
isable */
> > +#define XGMAC_MTL_ECC_CONTROL_MRXPED BIT(3)   /* MTL Rx Parser ECC Che=
cker Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_TSOED  BIT(4)   /* TSO Memory ECC Checke=
r Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_HDMAED BIT(6)   /* HDMA ECC Checker Disa=
ble */
> > +#define XGMAC_MTL_ECC_CONTROL_RXFED  BIT(16)  /* MAC RXF Memory ECC Ch=
ecker Disable */
> >  #define XGMAC_MTL_SAFETY_INT_STATUS  0x000010c4
> >  #define XGMAC_MEUIS                  BIT(1)
> >  #define XGMAC_MECIS                  BIT(0)
>
> [Severity: Medium]
> Should BIT(5) of XGMAC_MTL_ECC_CONTROL also be set on the disable path
> in dwxgmac3_safety_feat_config() to disable the DMA Descriptor Cache
> ECC checker?
>
BIT(5) of MTL_ECC_CONTROL is reserved in the XGMAC databook, and there
is no descriptor cache ECC checker disable bit in this register. I'll
add a comment next to the defines in v11.

> dwxgmac3_safety_feat_config() enables XGMAC_DCEIE right after
> XGMAC_TCEIE, and dwxgmac3_dma_errors[] handles DCES/DAMS/DUES right
> after the TSO errors, which mirrors the BIT(5) gap between TSOED and
> HDMAED.  If BIT(5) controls DCACHE ECC on XGMAC3 cores synthesized with
> it, leaving it cleared keeps that checker active during
> stmmac_hw_setup() and stmmac_mac_link_down(), so an uncorrectable
> DCACHE error can still assert the safety IRQ before stmmac_request_irq()
> or while the link is down.
>
> [ ... ]
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 725479c0fdc67..77468002d6e05 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>
> [ ... ]
>
> >  static void stmmac_mac_link_down(struct phylink_config *config,
> >                                unsigned int mode, phy_interface_t inter=
face)
> >  {
> >       struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev))=
;
> >
> >       stmmac_mac_set(priv, priv->ioaddr, false);
> > +
> > +     stmmac_safety_feat_configuration(priv, false);
> > +
> >       if (priv->dma_cap.eee)
> >               stmmac_set_eee_pls(priv, priv->hw, false);
>
> [Severity: Medium]
> Can the write-1-to-clear status drain in dwmac5_safety_feat_config() and
> dwxgmac3_safety_feat_config() race with the safety ISR while IRQs are
> still registered?
>
> CPU0 (kworker / close)            CPU1 (<hardirq>)
> stmmac_mac_link_down()            stmmac_safety_interrupt()
>   stmmac_safety_feat_...()          stmmac_safety_feat_irq_status()
>                                       readl(MTL_SAFETY_INT_STATUS)
>     writel(v, MTL_ECC_INT_STATUS)       /* uncorrectable bit set */
>                                       handle_mtl_err()
>                                         readl(MTL_ECC_INT_STATUS) =3D=3D =
0
>                                       return ret |=3D !corr
>                                     stmmac_global_err()  <-- reset
>
> When this happens during __stmmac_release() -> phylink_stop() ->
> stmmac_mac_link_down() (before stmmac_free_irq()), stmmac_global_err()
> schedules stmmac_reset_subtask(), which unconditionally calls
> dev_close() and dev_open() after rtnl_unlock() and reopens a closed
> interface with no error logs or priv->sstats counters.
>
> In the reverse ordering, draining a latched uncorrectable fault before
> the ISR reads the summary register silently drops the error without
> logging or recovery.  Also, returning from stmmac_mac_link_down()
> without synchronize_irq() lets an in-flight safety ISR keep accessing
> safety MMIO registers after stmmac_suspend() gates clocks.
>
> Serializing the status drain against the safety ISR with an IRQ-safe
> spinlock and calling synchronize_irq() after disabling would close
> these races.
>
The race window is at the point where the checkers are being turned
off for link down; the worst case is one lost event, or one extra
reset. An IRQ-safe lock for this was present up to v6 and removed in v7
on purpose, since it adds overhead to every TX/RX interrupt in
single-IRQ mode for this narrow case.

The reopen of a closed interface comes from stmmac_reset_subtask() not
rechecking netif_running() after rtnl_lock(). That is pre-existing:
any uncorrectable error raised during close behaves the same without
this patch. Likewise, stmmac_suspend() does not synchronize any of the
stmmac IRQs, not only the safety one. Both can be fixed separately.

> > @@ -1190,6 +1218,8 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >                                  phy_modes(interface), speed, ERR_PTR(r=
et));
> >       }
> >
> > +     stmmac_safety_feat_configuration(priv, true);
> > +
> >       stmmac_mac_set(priv, priv->ioaddr, true);
> >       if (priv->dma_cap.eee)
> >               stmmac_set_eee_pls(priv, priv->hw, true);
>
> [Severity: Medium]
> Can stmmac_mac_link_up() race with stmmac_xdp_set_prog() and re-arm the
> safety checkers while no safety IRQ handler is registered?
>
> phylink_resolve() invokes stmmac_mac_link_up() without holding
> rtnl_lock(), whereas stmmac_xdp_set_prog() cycles stmmac_xdp_release()
> and stmmac_xdp_open() under rtnl_lock() without stopping phylink:
>
> CPU0 (rtnl_lock)                  CPU1 (phylink_resolve)
> stmmac_xdp_set_prog()
>   stmmac_xdp_release()
>     stmmac_free_irq(...)
>                                   stmmac_mac_link_up()
>                                     stmmac_safety_feat_configuration(true=
)
>                                       <-- armed with no IRQ handler
>   stmmac_xdp_open()
>     stmmac_request_irq()
>
> Even if the link was down before XDP reconfiguration started, a link-up
> in that window enables the safety checkers while the safety IRQ is
> unregistered, and stmmac_xdp_open() then calls stmmac_request_irq()
> without masking or draining safety status first.
>
Before this patch the checkers were always enabled across
stmmac_xdp_release()/stmmac_xdp_open(), so an error latched while the
handler is not registered could already fire on request_irq(); this
race does not make that worse. The XDP reopen path can be fixed as a
whole in a separate patch.

> [ ... ]
>
> > @@ -4301,14 +4316,14 @@ static int __stmmac_open(struct net_device *dev=
,
> >
> >       stmmac_init_coalesce(priv);
> >
> > -     phylink_start(priv->phylink);
> > -
> > -     stmmac_vlan_restore(priv);
> > -
> >       ret =3D stmmac_request_irq(dev);
> >       if (ret)
> >               goto irq_error;
> >
> > +     phylink_start(priv->phylink);
> > +
> > +     stmmac_vlan_restore(priv);
> > +
> >       stmmac_enable_all_queues(priv);
> >       netif_tx_start_all_queues(priv->dev);
> >       stmmac_enable_all_dma_irq(priv);
>
> [Severity: Medium]
> Can moving stmmac_request_irq() ahead of phylink_start() and
> stmmac_vlan_restore() lose RX interrupts on legacy GMAC, MAC100,
> Loongson, and sun8i controllers in single-IRQ mode?
>
> phylink_start() and stmmac_vlan_restore() perform sleeping MDIO
> operations and enable integrated PCS interrupts while NAPI and DMA
> interrupts are still disabled.  If any interrupt fires on dev->irq
> during that window (from a shared IRQ, integrated PCS, or EEE LPI),
> stmmac_interrupt() invokes dwmac_dma_interrupt() (or the Loongson/sun8i
> equivalent), which unconditionally clears DMA_STATUS_RI even when
> DMA_INTR_ENA_RIE or NAPI is disabled.  If incoming traffic fills the RX
> ring during this window, RX reception can wedge permanently as
> described in 087a7b944c5d ("net: stmmac: only enable DMA interrupts
> when ready").
>
> Calling stmmac_vlan_restore() before stmmac_request_irq() and moving
> phylink_start() after stmmac_enable_all_dma_irq() (matching
> stmmac_resume()) keeps phylink_start() after stmmac_request_irq()
> without widening this window.
>
Agreed, thanks. v11 will keep stmmac_vlan_restore() before
stmmac_request_irq() as upstream and call phylink_start() after
stmmac_enable_all_dma_irq(), matching stmmac_resume().

pw-bot: cr

Thanks,
Hongmei
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-stmmac-s=
afety-fixes-v10-0-c83c5d9a2db0@oss.qualcomm.com?part=3D2
