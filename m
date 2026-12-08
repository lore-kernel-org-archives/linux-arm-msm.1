Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796703066;
	b=SCB8gddconw6y0z4uOqhI/Hi8nfhp/n0uddLUopQQOwF+tAhpkdvPgDxeSpU/kztAAxM
	 5QPdH3pmfA/CwWBsKZmd3o8a2MMlfQwQ6/dPzPqciqLKnwnMYMLxXVQjsusPfxv48N1Xz
	 AP9PPaZ+0pQMxVieIjD3XjnXx7z/VjfIerwgCStShH6q2eDn3CO9lxAqXlaWEyYMXFuxT
	 V+CTv+7zu3ADtYLqO74vdVcLcAURtPPJaftBEUNV85M93q76pYi4AfLmooN5IBLqrUl4q
	 3N60ydM6OE/eNWphegiYu4gg61Tdbh79X1Ow+zdfMJQA6Wi/cfnN38JYt2FQJoKNGzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=;
	b=DmRGoOEOj6ZP0FP6AMgNMxQZATzVl9DQAnUqutaKqYd6N/SKSA6BDFJ27X9XHMFTzo3f
	 Z4ZW1g+B7C1tKU9PSwgH0Lew0HJtPtOG0NCemW8NW0nr9bMXeS3ZMCJhXwso5lOl7tzZi
	 SleYgBtOaQYOBka/cE7kV3/QJxv0Xhw/ppbFyURAGcBjknL/bzT3ctl2dkmNdFOB0aFLN
	 C8cXf7Lq3XpXIOVQhxGDn1YrRauhAt7lFjUUB5n+KWDrvxsg0nKNYNqThlQr+F+bYLYOo
	 U6qY4A1OU+LbUZsB+mlA7fH5ziCdhMnMa6HrDvMdOaOkZDZNQRDNRlCKw6WFllVGVdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzW8YqOE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fd3YcPUe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC89E606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 04:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC89E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzW8YqOE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fd3YcPUe
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDTRC421252
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 04:11:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=; b=LzW8YqOEEHYASRbK
	uX3hG0hbOBXL3fPtDHw3vqVVGTRiSVEQoKWGF47b9tPK7CUmS5Kd9oSwD1hNIdl3
	FXJJlku/2FeA4Dl3h7xY7yvFcfQQw6hsxhm9WYUdfGkgVdI647cmEKXSP4Tk1leZ
	bl1/j6MSoFuFfT9faU2l6xfOypQsrvWdkFdupEjVJt0jPW2A02o4GgivzkOCw7Kf
	nsAY8WufTTg1IwUgJAju7Z+0tD6017FAI2l7GMJJgLqSRqBY1X+tvYR8c2LAXXBu
	U03hYzF0onXjclztYpf0IcADahdhnrrf/+erans6ScbZg2GreDFmz44SoTqHeG1G
	pKBbaA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtauc7nt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 04:11:04 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b51464f007so54076247b3.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 20:11:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796703064; cv=none;
        d=google.com; s=arc-20260327;
        b=T6KRHK/kW8pj1I53doDyHetUp1r9fUz97DlBMOa6WjFUL+jF1wBdnrEW61KmDlc0vM
         cDRN6OefKZrX6UsD3zeo1kLP/+E8UEG6HvKmuS9cgIUw2dHsYsc3f/WxEKE09XBoeLey
         HaBPBqBz/ItkkMJToFTdbDguDhu7gY/hNdx2Of3DtPtf1E7biHxjO+vHxClepZ/WlE4E
         qPzRA2l9bjkmieP2eTz3FJ1cOj0A735FNlVaNc3pRnQxFC87vt3aiHEUWhQrxmLsUS7v
         lbJkg5+GbdD3y9X/21FRU+dxgN7/3VccmXeG/9goce/pLT+kwjRFf6HE6iNkxvMTuWFa
         toTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=;
        fh=mfCOLNiJHQosvJm5DI1zIYHZ7562OQPiuGJfQzBNhtg=;
        b=V5Dug8kA/767Df/D0ZA775fmn/q9Yw5013+YrLxCWLcyEbmXu5TvdMMy7mTVDwPHgc
         759vISsOMJ66zd3z22XVunASXDd+JduKCj3KS0TPn5Az0iyDqtD1QJyewR/gtPK1Y6ZK
         M0gky7DuJREHKctxOP9zn8PbDMHzdcpcKmFVpXTKWLauhrvI2Fa0vEzJxWngV4ms622N
         WeFf5dIVbzCfxk7JwGsqydrTJ9AtCrDFTG7UXKxR9C+rZ71Pj5LorxOi2fW5yfU/FiSd
         K8DJoO06SlrFkaBr78pUE+XpkkMlqEHlvbWpVU8eecGRVE30mhMJtS8i1ElEMQCOcQh1
         qkwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796703064; x=1797307864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=;
        b=Fd3YcPUePv30gJC6/7sO9HVFqonhgH7ahqI0JSEJhsuyEJoRxUrI+FMhcZTpzkx6eb
         TVCsDmHDHQgHZQcy0n1uihkFB8jYpSMTAAr36ejPMOV65HV2exrqMYLchpcIMLusX8Bq
         HCmd9sC15WRI02t0aqMGeTWlsB9glQ4Eat5+5WPXHxUAaV4/drSQ5qqNmzwDONw4n84/
         2glo/UPOm1zysjdUpbL2rwh7JH94Fvpt945VmVg4md+viZ09/i/0O5QLLavvv2xfR6xj
         8LeCIap0m9aoYDuvOOMLTzHQSMg+9kMcGgkFJSBSGmLXyszWO1QskGwNK2c8AOotBnDU
         5ZbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703064; x=1797307864;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=;
        b=mmelSNFytbVLJygYzjIr6vLwKGa3ZSxyJuDsbCXK8502u7g/iH1+giPbZMPhzm5d5s
         4HPzMDNhwD9rHvps0EojiUbzHDMvZuEkZLWWJJJgAnWJ0nIJxRJnJoRX0hXDQuvP7mJc
         qWHyzX1W+VCWXCshDxqm4ICFOAaUWLiGLKu8t1gwwKUCwscA1OvO5b17ftlTNf8LXTAS
         3lPvL2jc2eDNrE4szvXI1hy+TFUkwx75gIyUtsS0kjYCd0b9azc2c9gWxfMzvSYeBmdB
         uMdbFDFvaY7rwfbEw+V9awAOAt3DhIBEDzbkDJZ+NKDA1UAjUOkRqN4MJ0sWOK872u2q
         aYXw==
X-Forwarded-Encrypted: i=1; AL+hErEcXSuPy2tcqkcyw1Pa93t2D16JkBh3BJr4enm+6DgqePiyoorFki3yMnhH7oeiumH967L5WRG118OZSqju@vger.kernel.org
X-Gm-Message-State: AB4q+uFotABNRabuN9ZlnQDo5qc1OKOdDVlTTtVfPoKaxrKIvQMN32nU
	CPKFeYOtDUmZTfu3wZmDHRvItLlyqwQbLAFo23BWchubsMzEDUJsBiNhobHlBAcqWrvA68cl6/Q
	LuTgSVLmkUme1ZsgGQ8SQ2MBhOn6okla4MD23DFWr9CoZblJM/Qz1uP8kC7zTNxCmweb+/Ml4H5
	qqhjWdeXh1KhJO5Ae9rNtgdGR77mQtqmP28UuzzYtodAY=
X-Gm-Gg: AZFdTZehNS5ZnFZu0hb1MYkq6ayQhoe2EHcLAW7no7QVRcJfN62HtoE0Qr/Tpf9yRK3
	d6ZiyuKbwPzgWrunto5epQEImwSA0okj2xPrao3F/bwn+zztMdbWlua3crVBNky/3hb7kpo14Op
	Hf1hEUAMkyHS8OMXqm4D8PZkduU4SLvABdLGT2GQlZxB8itQtLVV02lNSqig==
X-Received: by 2002:a05:690e:130e:b0:67d:a511:5e71 with SMTP id 956f58d0204a3-67f7949c843mr5140048d50.150.1796703063849;
        Mon, 07 Dec 2026 20:11:03 -0800 (PST)
X-Received: by 2002:a05:690e:130e:b0:67d:a511:5e71 with SMTP id
 956f58d0204a3-67f7949c843mr5140023d50.150.1796703063313; Mon, 07 Dec 2026
 20:11:03 -0800 (PST)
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
 <20261207-safety_fix-v1-2-ff8edc23f44c@oss.qualcomm.com> <axbD9gec_j6knHb_@lore-desk>
In-Reply-To: <axbD9gec_j6knHb_@lore-desk>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 12:10:51 +0800
X-Gm-Features: Aa3M54oyOQJDyHXbshPF9Wdmc_ud-3ipAzXqR019CAb6g7YEXxNT5xN06gA5R6w
Message-ID: <CAPTcHHTfjiNx=x-Hn5hXbXFW=zuxSO7MFWvL43EtKfds-F5Jgg@mail.gmail.com>
Subject: Re: [PATCH net 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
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
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNiBTYWx0ZWRfX/DUVaek0F3Uv
 wyEClANU9CTHfw/xp3exAs5v1zYM06J3yq/4bKLiOpaHYKAI6yHSfFyyj4cj9tWabdKUdxJ9+Hy
 4vGjvhfbKKgN8k8uFgaWq6tTMJrXq0U=
X-Proofpoint-ORIG-GUID: eVDiHU4PKc58-nVuNEallEioghqTABdX
X-Proofpoint-GUID: eVDiHU4PKc58-nVuNEallEioghqTABdX
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b178358 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=YAqFtbywuRMMUFZUByIA:9
 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNiBTYWx0ZWRfX9ewC9yAxVfjI
 tvVFKESPFpAFON8OUTSQ/4VIA6vcywEIPDiu87kLjKNBVTZ+wmFQIgXETWT5KgkDWsCAOQk2vZi
 +RZfZTN5E193ut6JLj+CN8AmE8QkqNeJsW2afYh4FTTIjzvWyV/hjWcqs8MWJ1Zt7plMwc7kDOr
 +TLzDRYQSa4oK9tJ8RterwN+77ywMgtfFyfXEKiZ3HJ8/JSM3zXJzqR6M/oUA5t4xdkDuZoHUnB
 mHiXDQtBbIJVrozkvjzbusn69X0uyD+bvcpH/TkHgffZgYVrjH3jVfPss9JfytYeXZmxmxhTcm6
 0P92GT2hBpw9juyXST6vMIYrQClACvZXOOhugKfGbe/vFpixL3P4MJSq4gpZgIa/7su6wB6DS18
 WTixejVLy3HDObI1wzJ0qF+TCR/3Xct38ipb3cptu7Na1gGHr80BzTivief0/PDYJYF2L7qHLkN
 TNaWvKEzu9O0o6wYWPQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080016

On Mon, Dec 7, 2026 at 10:34=E2=80=AFPM Lorenzo Bianconi
<lorenzo.bianconi@oss.qualcomm.com> wrote:
>
> > MAC fault HW interrupt is enabled by default at power-on. Stale status
> > accumulated during boot asserts the HW interrupt line before the handle=
r
> > is registered. When the safety IRQ is registered in stmmac_open() on
> > ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfi=
g
> > is preempted continuously, leading to RCU stalls and a watchdog crash.
> >
> > Rework dwxgmac3_safety_feat_config() to mask all FuSa interrupt
> > enables and drain stale status registers when called with a zeroed
> > safety_cfg. Add such a call at the end of stmmac_hw_setup() before
> > request_irq(). When called with NULL (existing call in
> > stmmac_safety_feat_configuration() after request_irq), skip
> > disable/drain and re-enable all features directly.
> >
> > Rework stmmac_safety_feat_configuration() to support both HW fault
> > interrupt enable and disable. Disable the fault HW interrupt before
> > registering the safety IRQ and enable it back after link UP.
> >
> > Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety=
 IRQ")
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  1 +
> >  .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 86 ++++++++++++++=
++++----
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 56 ++++++++++----
> >  3 files changed, 115 insertions(+), 28 deletions(-)
> >
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/n=
et/ethernet/stmicro/stmmac/dwxgmac2.h
> > index f8ab347f7b5b..b9c185c3bbbf 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > @@ -278,6 +278,7 @@
> >  #define XGMAC_MEUIS                  BIT(1)
> >  #define XGMAC_MECIS                  BIT(0)
> >  #define XGMAC_MTL_ECC_INT_ENABLE     0x000010c8
> > +#define XGMAC_RXFCEIE                        BIT(16)
> >  #define XGMAC_RPCEIE                 BIT(12)
> >  #define XGMAC_ECEIE                  BIT(8)
> >  #define XGMAC_RXCEIE                 BIT(4)
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index 09194b9d8322..38de6ff94439 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > @@ -839,26 +839,80 @@ static int
> >  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
> >                           struct stmmac_safety_feature_cfg *safety_cfg)
> >  {
> > +     /* all_safety_feats is used when safety_cfg is NULL (enable every=
thing) */
> > +     struct stmmac_safety_feature_cfg all_safety_feats =3D {
> > +             .tsoee =3D 1,
> > +             .mrxpee =3D 1,
> > +             .mestee =3D 1,
> > +             .mrxee =3D 1,
> > +             .mtxee =3D 1,
> > +             .epsi =3D 1,
> > +             .edpp =3D 1,
> > +             .prtyen =3D 1,
> > +             .tmouten =3D 1,
> > +     };
> >       u32 value;
> >
> >       if (!asp)
> >               return -EINVAL;
> >
> > -     /* 1. Enable Safety Features */
> > +     if (safety_cfg) {
> > +             /* 1. Mask all safety interrupt sources */
> > +             writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> > +
> > +             value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +             value &=3D ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
> > +             writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +
> > +             value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> > +             value |=3D XGMAC_DPP_DISABLE;
> > +             writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
> > +
> > +             /* 2. Drain stale status registers */
> > +             readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
>
> in dwxgmac3_handle_mac_err(), in order to clear XGMAC_MAC_DPP_FSM_INT_STA=
TUS,
> we do read() and then write the reg. Is it necessary even here?
>
For Nord, no need to write, MAC_DPP_FSM_INT_STATUS is Clear on Read.
But actually this is determined by MAC_CSR_SW_CTRL:RCWE(Register Clear
on Write 1 Enable)
RCWE is 0 for Nord. I think the more proper way is to check the RCWE
and do the clear accordingly rather than blindly choose one regardless
of the RCWE, how do you think?

> > +
> > +             value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +
> > +             value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> > +
> > +             value =3D readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> > +
> > +             /* All-zero cfg: disable-only path, return without re-ena=
bling */
> > +             if (!safety_cfg->tsoee && !safety_cfg->mrxpee &&
> > +                 !safety_cfg->mestee && !safety_cfg->mrxee &&
> > +                 !safety_cfg->mtxee && !safety_cfg->prtyen &&
> > +                 !safety_cfg->tmouten && !safety_cfg->edpp &&
> > +                 !safety_cfg->epsi)
> > +                     return 0;
>
> should we add this kind of check even for GMAC4/DWMAC5?
I think it is fine to add, but not mandotary, because in
GMAC4/DWMAC5(dwmac5_safety_feat_config), in case of the  input
parameter safety_feat_cfg is not NULL, it will check each config and
set the enabled ones only to the safety control related registers:
MTL_ECC_CONTROL
MAC_FSM_CONTROL
MTL_DPP_CONTROL

The benefit of adding this kind of check is you can return early if
you pass non-empty safety_feat_cfg but without set any error check
config intentially.
As this fix is just for XGMAC, I prefer not to touch GMAC4/DWMAC5 logic.

>
> > +     } else {
> > +             safety_cfg =3D &all_safety_feats;
> > +     }
> > +
> > +     /* 3. Enable ECC control */
> >       writel(0x0, ioaddr + XGMAC_MTL_ECC_CONTROL);
> >
> > -     /* 2. Enable MTL Safety Interrupts */
> > +     /* 4. Enable MTL Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > -     value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
> > -     value |=3D XGMAC_ECEIE; /* EST Memory Correctable Error */
> > -     value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error */
> > -     value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error */
> > +     value |=3D XGMAC_RXFCEIE; /* RXF Memory Correctable Error */
> > +     if (safety_cfg->mrxpee)
> > +             value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable =
Error */
> > +     if (safety_cfg->mestee)
> > +             value |=3D XGMAC_ECEIE;  /* EST Memory Correctable Error =
*/
> > +     if (safety_cfg->mrxee)
> > +             value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error *=
/
> > +     if (safety_cfg->mtxee)
> > +             value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> >
> > -     /* 3. Enable DMA Safety Interrupts */
> > +     /* 5. Enable DMA Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> > -     value |=3D XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Er=
ror */
> > -     value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
> > +     value |=3D XGMAC_DCEIE;  /* Descriptor Cache Memory Correctable E=
rror */
> > +     if (safety_cfg->tsoee)
> > +             value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> >
> >       /* 0x4: Only ECC Protection for External Memory feature is
> > @@ -867,16 +921,18 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr,=
 unsigned int asp,
> >       if (asp =3D=3D 0x4)
> >               return 0;
> >
> > -     /* 4. Enable Parity and Timeout for FSM */
> > +     /* 6. Enable Parity and Timeout for FSM */
> >       value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> > -     value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> > -     value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
> > +     if (safety_cfg->prtyen)
> > +             value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> > +     if (safety_cfg->tmouten)
> > +             value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
> >       writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> >
> > -     /* 5. Enable Data Path Parity Protection */
> > +     /* 7. Enable Data Path Parity Protection */
> >       value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> > -     /* already enabled by default, explicit enable it again */
> > -     value &=3D ~XGMAC_DPP_DISABLE;
> > +     if (safety_cfg->edpp)
> > +             value &=3D ~XGMAC_DPP_DISABLE;
> >       writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
> >
> >       return 0;
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index ca4c7fb11b73..86e022cdf6ec 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -1086,11 +1086,43 @@ static int stmmac_mac_finish(struct phylink_con=
fig *config, unsigned int mode,
> >       return 0;
> >  }
> >
> > +static void stmmac_safety_irq_configuration(struct stmmac_priv *priv, =
bool en)
> > +{
> > +     if (priv->sfty_irq > 0 && priv->sfty_irq !=3D priv->dev->irq) {
> > +             if (en)
> > +                     enable_irq(priv->sfty_irq);
> > +             else
> > +                     disable_irq(priv->sfty_irq);
> > +     }
> > +}
> > +
> > +static void stmmac_safety_feat_configuration(struct stmmac_priv *priv,=
 bool en)
> > +{
> > +     if (priv->dma_cap.asp) {
> > +             if (en) {
> > +                     netdev_info(priv->dev, "Enabling Safety Features\=
n");
> > +                     stmmac_safety_feat_config(priv, priv->ioaddr, pri=
v->dma_cap.asp,
> > +                                               priv->plat->safety_feat=
_cfg);
> > +             } else {
> > +                     netdev_info(priv->dev, "Disabling Safety Features=
\n");
> > +                     struct stmmac_safety_feature_cfg disable_cfg =3D =
{};
> > +
> > +                     stmmac_safety_feat_config(priv, priv->ioaddr,
> > +                                               priv->dma_cap.asp, &dis=
able_cfg);
> > +             }
> > +     } else {
> > +             netdev_info(priv->dev, "No Safety Features support found\=
n");
> > +     }
> > +}
> > +
> >  static void stmmac_mac_link_down(struct phylink_config *config,
> >                                unsigned int mode, phy_interface_t inter=
face)
> >  {
> >       struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev))=
;
> >
> > +     stmmac_safety_feat_configuration(priv, false);
> > +     stmmac_safety_irq_configuration(priv, false);
> > +
> >       stmmac_mac_set(priv, priv->ioaddr, false);
> >       if (priv->dma_cap.eee)
> >               stmmac_set_eee_pls(priv, priv->hw, false);
> > @@ -1200,6 +1232,9 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >
> >       if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
> >               stmmac_hwtstamp_correct_latency(priv, priv);
> > +
> > +     stmmac_safety_irq_configuration(priv, true);
>
> I guess this can run concurrently (without RTNL) with __stmmac_open() and=
 we can call
> enable_irq() before running request_irq(). Agree?
>
> Regards,
> Lorenzo
Actually this race also reported by patchwise, just from code point of
view, if mac_link_up is been called before stmmac_open firstly called,
enable before request will happen, but from actually ethernet boot
sequence, this is not possible, the mac_link_up can only be fired
after phylink_start, the first phylink_start is called in stmmac_open
after request_irq. So enable_irq() in mac_link_up() can't race with
request_irq().

Best Regards,
Hongmei Xu

>
> > +     stmmac_safety_feat_configuration(priv, true);
> >  }
> >
> >  static void stmmac_mac_disable_tx_lpi(struct phylink_config *config)
> > @@ -3705,17 +3740,6 @@ static void stmmac_mtl_configuration(struct stmm=
ac_priv *priv)
> >               stmmac_mac_config_rss(priv);
> >  }
> >
> > -static void stmmac_safety_feat_configuration(struct stmmac_priv *priv)
> > -{
> > -     if (priv->dma_cap.asp) {
> > -             netdev_info(priv->dev, "Enabling Safety Features\n");
> > -             stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_c=
ap.asp,
> > -                                       priv->plat->safety_feat_cfg);
> > -     } else {
> > -             netdev_info(priv->dev, "No Safety Features support found\=
n");
> > -     }
> > -}
> > -
> >  /* STM32MP25xx (dwmac v5.3) states "Do not enable time-based schedulin=
g for
> >   * channels on which the TSO feature is enabled." If we have a skb for=
 a
> >   * channel which has TBS enabled, fall back to software GSO.
> > @@ -3787,8 +3811,10 @@ static int stmmac_hw_setup(struct net_device *de=
v)
> >                       return ret;
> >       }
> >
> > -     /* Initialize Safety Features */
> > -     stmmac_safety_feat_configuration(priv);
> > +     /* Disable and drain FuSa HW before IRQ registration to prevent
> > +      * a default-enabled safety IRQ storm during request_irq().
> > +      */
> > +     stmmac_safety_feat_configuration(priv, false);
> >
> >       ret =3D stmmac_rx_ipc(priv, priv->hw);
> >       if (!ret) {
> > @@ -3993,6 +4019,8 @@ static int stmmac_request_irq_multi_msi(struct ne=
t_device *dev)
> >                       irq_err =3D REQ_IRQ_ERR_SFTY;
> >                       goto irq_error;
> >               }
> > +             /* disable the irq at bootup and only enable at link up *=
/
> > +             stmmac_safety_irq_configuration(priv, false);
> >       }
> >
> >       /* Request the Safety Feature Correctible Error line in
> > @@ -4130,6 +4158,8 @@ static int stmmac_request_irq_single(struct net_d=
evice *dev)
> >                       irq_err =3D REQ_IRQ_ERR_SFTY;
> >                       goto irq_error;
> >               }
> > +             /* disable the irq at bootup and only enable at link up *=
/
> > +             stmmac_safety_irq_configuration(priv, false);
> >       }
> >
> >       return 0;
> >
> > --
> > 2.34.1
> >
> >
