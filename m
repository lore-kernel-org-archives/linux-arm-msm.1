Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715972;
	b=vzBJhCyO50TajfCAvSRoEJOzqwyiLeDPtaOWM7cvJw6mk8EKduOPukkVxoPXU1vKibbe
	 ICq0kedr2W7tX4lbuRNMLW3gsyu2OEmCPi2bFKjVqdvKC2oL04q2V+5CXNoK3DUbwNtuP
	 KEyT/SoY5pcfLwk4qlvdV+JCiAELZ2cM6ZgNbPD3ohPFpcQNuCpP/tFloN7sLIXE2hLzO
	 tsdydHtWh9I5IegHsCKeUEItL43Co7s72tCuhB7Pu3BNW8lcIJIpS1cxPoCpR0Pozx0gk
	 3ah9o4KP2Vb0H7gZHIFGDF1YC0T+fXAZ58qe06c73IngriQqGBRKsQ2t/LqGHXeZ2qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715972;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=;
	b=v8oaARmGTe3yOYiEW8/iEOOOX9PTZ3n4ktd+CUnjsKq/Sj0BNwl2aK6eazuSnMWNOZPQ
	 0yYCaBfq91Cc+2/Ix+PEkUgnIJejrEWx71c1Fxw68QLMgSNzOpITAsDudKUkVlGWn2BT5
	 zscXnFBPSOQ83KbrZZXGX8UVC/VZ7fuWv5vo8CajQIjTLchuGAz3l1Degoxt9c2rfbzKP
	 bicH1k/VCVWywNAtbA0bQdKRrzSIIH1CtL0aZ+pAsZrjduU0hDFKBpaaeujdw+QWNVYMs
	 exUBPpYdjoJhs08F1n4pKeWgXyHN4FrAlC6ZHl1AxBlaYgEOEqmKIjkgEnmzpVuLUsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d289v3Op;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KFF9r73g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7579F606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 07:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7579F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d289v3Op;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KFF9r73g
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86Kg4J864177
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 07:46:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=; b=d289v3OpX+7Vwesb
	TDi1oY8GE3bGGKqJWSn0iukG7yRO7K3jjeJKSh0/GeoCLkS4QiDddkLBkKRZJTsV
	wdTNW6i6TwxznhFkM5fbaiVOO5docNuseAmkD0qeoVH8Zgf28hgmrF4YOpChHOwP
	YbenXhJAWeSh5m35xG2KT6HzNQq7YMSBk6loOA3TkapLZHUrRAPkxV/yQ8FKAdII
	xw1dQYEroVzp+GjRtmLc4AEVw4DuZ2SE8S3iVNoKKWMMZwRke57k38gJs6tkgwkE
	1ylsOA91dwerG8UwfsAtNRVwTKIJbxW2oM290D33AA4WjyoqwUrg2hPKoiuflNtt
	XrAxeg==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0ecaqx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 07:46:10 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67dcb5f084cso7444916d50.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 23:46:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715970; cv=none;
        d=google.com; s=arc-20260327;
        b=AJPOHzxEhkYFJvIW+bIGzigbzb0nLBzbnwK1wCy4kMZzHaxqt9u5IXvipLiOU2k/ZK
         FlPY17Ns6paog33P4SOgIPAG676Qus7PjrXANy4i59C8yIQJKdld75xs1Tx5rqCBy5EY
         MdPJ59RJ77u1Elx9vsk9+oaf9hLR2fWZUpQ09+9IhP8x9U2iy7M0D2IhU2ILXx0REiKx
         C/LRZlNY4FxykPWUx73u7sXi+dqDeiP9m+Roiusxd01H1kTHf2dfzMWxLmAI57pF5z5U
         KWXgbuhHbRhH6qys8He69F7PPGLK6UyyIFs4u/keJYl92n8kb7UU5HF8oVroLLpON8Je
         OAWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=;
        fh=FPLJc8hjqXSAaqrZe8/TDaVrriqfn7uNtOK3kLBr4oM=;
        b=mE9FKfXJW3JEtNXmFpL5FDBQxqB2Fcluik470/0kicHPiGBMp4yF2283JEbq52waLg
         yJ0iiwcDJJqH51Hb4O4DUIb58kK1/K6PGL08DeB3D6R0ahNLsUceqhvBRzezSG/a1BC2
         9lET2rXpGVyZM1kjfytGL/IPeO3ciChuB60w51CpATIh+kn0HFWy08nqmlra2gpEAMy/
         yOZyn408YXaWFXCXFQJ6Mr2kZxYdPv8I02ve69HeRfMFG3ppBX7ijHz531Ze+pVkdJZh
         o5QnNgbRi2WI7XtCisDMaTTnV6h/Rb7dHqXgo+lnhNK+fBFrOahFQTlOVkWdeJg8SKVJ
         HKGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796715970; x=1797320770; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=;
        b=KFF9r73gLMaPAynLi+q5Z8a0RUEcVYWMeiRIWJv7vl7pX5nCD79rbE17DT3Eur4JcR
         X2Al9wch7MLdxqERUj9ovxnnL9w/N4za1Yd1uKTaBOhQovuXjanrPwG36ExYUdA2rEfh
         jlUu4VYKpTAsUclCt0bF2bx8Nq67wT9Kj7lO5v/AsVa1XwjuqtRJlsvZENAg5ZvzwNGT
         jc2g8mHEjIfUTPDkgCHH4b61QKi0zrFTzGqpjwWCMPjR+kEXLocTEQFkuhZGqjwKLzyN
         bvmBlYx9U6A6xt60blq3KtVSEiymU3z4u9jRzHngaK0i05sZebq4p0b8m2qkvaDWU8Fw
         +CpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715970; x=1797320770;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=;
        b=Vs41GSUN3AF/r5m/er9Al/8um67mFwlzr3G0PHBzOl/TIOj/xSyTQ+PLdwPVe155HG
         Pz2uemiabXfrzKr+iBPpDpEzI4uJ5Y2342lIfV0qsxH0Cg7tARJNN8yGfPHHHc2INuob
         yXhu7YA0HW8vp2IEs+/VytcLt240e8rnZrGauO2dWoe+OKZtFEts1yaeQNs5HBWsLwDL
         q7dQQCNJfKdALlsT6b8JvvrlKxyk9LR3vRpZlklzTfX56PqUKL4nMy5+nT/MbvCk9dmq
         j4rgfKS4Tth1yJYbFrSs+cq6/YO5A99+H0Tf11rzBGhoSMQcG4Sdn2DpOTqAR3k4OVcW
         MmuQ==
X-Forwarded-Encrypted: i=1; AL+hErGv5RufKMuiOn5AFoEO+htma2cfklX+m9uZCxOolvcWs2DhoN9+mtPNWSSS+dZmkRqkkVqJzEzj22HZkFpZ@vger.kernel.org
X-Gm-Message-State: AB4q+uE95gypKGzSmosvbfdjr43A9MgMTI1R7ltdoDFD9/5MgH06mTnF
	wdxwUvikHzRDWx40y8TIupwuJEqRZatix2FZpqyUphqy6yL/k7GcWdoj1gy2ScxILG0geewd1ax
	DgFI4vkKkRv6C+0z99QS42HzyedlaNOaHVqW3yHtNYV5KZ0yQQHXy1mMDo2qAZqSShm/nVYbMik
	45X4CyYHK4/r89ghx+antNbIRvrvzlIJCzlGBZGzAh9xo=
X-Gm-Gg: AZFdTZd2eMdOiIf75PMWKS6IzdRZraXOMMk9hkVV3vaYGMMMtdo0T2q7AGda621qzwX
	/4QDW/sAC2/etwlMQCdTy5Madt78gnlgDCKA7SsCaEvmPW2knKytPBkDbTZnmavHfUD/E8EXvHq
	YSV8IcHIbWgEBxoTkfLYpx+UM+DkyzbXGN4cmWqMhbTyklGzL6SdQSCrpauA==
X-Received: by 2002:a05:690e:4092:b0:67d:bff8:c405 with SMTP id 956f58d0204a3-67f6a3bd171mr4530476d50.5.1796715969572;
        Mon, 07 Dec 2026 23:46:09 -0800 (PST)
X-Received: by 2002:a05:690e:4092:b0:67d:bff8:c405 with SMTP id
 956f58d0204a3-67f6a3bd171mr4530469d50.5.1796715969034; Mon, 07 Dec 2026
 23:46:09 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
 <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com> <axcb+QdZaybgs5BP@oss.qualcomm.com>
In-Reply-To: <axcb+QdZaybgs5BP@oss.qualcomm.com>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 15:45:57 +0800
X-Gm-Features: Aa3M54qsvUCmF8zCTUkPkqiTvfOIg5dn6z76rnZs8D16QVeExQaQ5koCCfUjAeg
Message-ID: <CAPTcHHStXDjXAWhd=ONMewLVN=0NAhuBKGfGD7FEwedkdXAUSQ@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: 0Ke3v3h8K4kofieTPLSZUa_ft89LSc7k
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b17b5c2 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=ROV0GIbgJGAQjm663cEA:9
 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX1JAxE+KHSBop
 0XKGbjoa2htNrlxtDhEfRLI8XSSgQs74pbNreK1uw1TKD4eHYhIpIpwzgocI7We/3KQh9hcGuDC
 bbmpSdpo/6WZiUYMii0JlFzivprBrQeR/cK2OtSN+qAjDlfI99A3+5kUCiSt1jCnMFIcHfNXgky
 jVMR0HEVwkaEQs6iq77fS0toxH6J9vQdqZHAYgHnyJ7jEwDif+Hi3SVkCj9IGz22LraKxZmBmuL
 IB+wg1KYV2Bz3tYf9YdxXa/MNZC0tuMHWgAUHjIV7sB4p0CDQiTwDhRu3dH3sb6DxR9moVHwj+w
 K3pvEJd7KTMV/fflptTyeEGSeRkFEGX4Y9o6khnT8Hs8Na4qgsglGNOf6/ytXo1UH/KbAKZXmIo
 2UI+7RXWZNJ4lgRPXHnsiFrxC6jq+f4mrviWgGThzSohTyiPLeK9odwBQEcPuCGZBvx9aDBr0cP
 L5L5JoCXriDVwv91gLQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX7nLS+mpSwS0E
 2zk0bRUGfuDxJtJiJ1IIk3m4F3/YtNF2Gp9EaIFr20yIWfjt1wKevA0WFOAhgKXWq8C2ezhDDXf
 G95GfDa8qTeUuHL3dMN1iYrM2s5KG9w=
X-Proofpoint-GUID: 0Ke3v3h8K4kofieTPLSZUa_ft89LSc7k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080026

On Tue, Dec 8, 2026 at 4:50=E2=80=AFAM Mohd Ayaan Anwar
<mohd.anwar@oss.qualcomm.com> wrote:
>
> On Mon, Dec 07, 2026 at 08:12:46PM +0800, Hongmei Xu wrote:
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
>
> Can this also be reproduced by a rapid administrative down/up of the
> interface, or is something specific to the safety error required?
>
Yes, extremely rapid ifconfig down/up also can trigger this issue theoretci=
ally.

> >
> > Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> > before each DMA reset, providing an internal clock reference independen=
t
> > of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> > on subsequent link-up.
>
> ethqos_fix_mac_speed() used to disable loopback, it's now done by
> ethqos_mac_finish_serdes() which is called by phylink before
> stmmac_mac_link_up/fix_mac_speed.
>
> Was this seen on the current net or net-next tree?
>
> The netdev bot already asked, but please share the tested kernel tree,
> device and steps to reproduce.
>
It is seen on current net tree. net-next tree should also have such issue.
device: Lemans 8255, Monaco 7255.
Reproduce step:
  Mannually trigger fusa error:
     devmem2  0x23040CE4  w  0x1
     devmem2 0x23040CE0 w   0x81
  Almost 100% reproduciable.

> > <...>
> > +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGM=
II
> > + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g.=
 after
> > + * a safety error brings the link down). Without this loopback, the DM=
A
> > + * reset bit never auto-clears and the reset times out.
> > + */
> > +static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
> > +     ethqos_set_func_clk_en(ethqos);
> > +
> > +     if (priv->hw->dma->reset)
> > +             return priv->hw->dma->reset(priv->ioaddr);
> > +
> > +     return -EINVAL;
> > +}
> > +
> >  static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *p=
riv)
> >  {
> >       struct qcom_ethqos *ethqos =3D priv;
> > @@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
> >               plat_dat->serdes_powerup =3D qcom_ethqos_serdes_powerup;
> >               plat_dat->serdes_powerdown  =3D qcom_ethqos_serdes_powerd=
own;
> >       }
> > +     if (plat_dat->core_type =3D=3D DWMAC_CORE_GMAC4)
> > +             plat_dat->fix_soc_reset =3D qcom_ethqos_dma_reset;
> >
>
> Doing a DMA reset from the glue driver feels a bit hacky. I would like
> to get inputs from Maxime and other STMMAC reviewers. From what I
> understand, the fix_soc_reset hook is used by dwmac-loongson and
> dwmac-imx as they have specific delay/reprogramming requirements, which
> is not necessarily the case here.
>
> If the missing RX clock is specifically caused by a power cycle of the
> SerDes, could we just re-enable the loopback in
> qcom_ethqos_serdes_powerup()? That should remove the need to override
> DMA reset.
>
>         Ayaan
>
I think loopback enablement can not be put in
qcom_ethqos_serdes_powerup, because it is not the pre-requisite of
serdes powerup, instead, it is DMA reset pre-requisite,
so put it in DMA reset should be more proper.

Best Regards,
Hongmei Xu
