Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796703757;
	b=EzUcXqLc0b4YPqscSqE8QprDSdvXI85lMqkmDQU+V3O5TIgCZq59DTcCUlEpM0NbcUUL
	 g00zMQ6/on9ya6ne+H+zY+X57c3BuzTiQTDyeoqNmanm6LJHbtM6fG3jRgLziiMj9eU4E
	 Q6UfQNulWNTVRUBnYOph8kjnWyLlVu2Ac8n1+AV8EpmaKLYXGb4YK5ovaUhF0juWyL3Fv
	 WKtZDIuP7vnzWuZKqMH9XbwjCcXoTF4UdQGV9XS70cIzdFlpBtQcArFSJ4Jw4j8m351dS
	 wkgIaARMV+yiz2B6C91y02GJT25qfH+EZvJIw/8N76mKXyFEJmvGCXwOm31I611l9qQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=;
	b=IYGGbYeW98DH9zzzFVx83IRTHlIfzBBOoEj4tepuZ54YfLzsk1umLce2x8bOcRaBzGDc
	 JUaRpYTwzyis5t4nSgZevGBXtbJ2pGZWXlh7jwhJXot2Ls30A3MbHYIjvbOTptk3ssOU6
	 rfinsNJSk6ZcKV2gv0bl0O+GRLITACXOv33T8guYJcwCMpK+RDDx1uSn/N+4Lqe+hDdtE
	 zIULJHV6YzM4nSwUMatdiiVwK1PcARKisaQzLFtLxYMQa+eXY8t/ANLVcaDwahBuJCtzf
	 sH4P1s2wpgiyk5UYkiLtiVLHwJCBmXS6E2OD8TyMrHZt3jpi1ByJxr3yJFPLAQYggdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bcGWqEqh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iOCYZzJq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFB8606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 04:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EFB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bcGWqEqh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iOCYZzJq
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDMlM3117789
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 04:22:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=; b=bcGWqEqh7ldK91FJ
	nWeerhN2mjisnuQKzWyE+P9mN7hWTxrWwiq4OLAsr37erH8fyAZ1rDQ+OetrmGW8
	DPWhvoeTATk7u66DoVF0ba9cON8Y69b0cciDmCosZ62O+XXBMA5a4IEc+E3WUt+L
	E4QMftXEzsFN7Ds0dnRBpYwLcCfMWtPNjhwpygVxU0mHlJuugSiQuwQDvERBdzZE
	OfzEelamdZHH1o16DA5EMLnuRJeGPiQDzfG1uDPSolnbenesoc05mEFoKOMv5O/e
	eNul3W7PYEuSRg7/Yw5f0KB6xsZluIzcfddbolb34461zrtg0q2cgzb1bLsm7GKq
	4tn9tg==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vufac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 04:22:35 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4ca583164so6998107b3.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 20:22:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796703755; cv=none;
        d=google.com; s=arc-20260327;
        b=r+5wS7bAJd1Nj03JLQLidA/ZZoqXbLjdaZXSBRjfvzcaPo94yzhRlJpgjegzLZkG+t
         DdgnC6h8UDUVP9474Ax606opg5B5xRnXdqzBQBj3V5ppvRKn2XD+aAUrPEAQnn6DO3eH
         AeIBGCpGen+gkXUSq28F0fhKIt9ucBlvfDYm0LBqk5xP9LYEU0ayVgTzUYDI6qaBNwRr
         GejfGhpIIQG8Li+iBhigRJsZFL+aOo6ufApLtNxmfUrpPqYXOgBqmfw9xTWpB1L1Nety
         vFkU1sJNZY4FbkLVp7kVyX3yyuNu9c8tXtZgdesngdv/EFfc/0P9UokphvAGeDGDR2Ic
         6D+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=;
        fh=aBkH8c87VB9InUuBumlK6o6cRYrXGlAIwWRxjbx/XCI=;
        b=UvVufy986HJ5u2sZ6DgXxIiawEhbxa74TTHndfK3WEngHm1BjIlqihUUu/wd8I+E+8
         nSUico4Ry1MspnKpz05yn6oW9CirvevOYHPxZJD/6jpXUtUQRSor8KGEnyLzbJa6HqHB
         TUvBQr6kEv2/eF4Awz8Dj9PbhD89Aae/Rm70lqI3RrEWTPUFgMEPYyHOJHkYRvhpvqhW
         +m+YjBY2hDaFDReIl3XfeNkpYXb/LcrF2JACECuhM/DjDeXqZohsU1Ujg7EYt2Vb+Hng
         BXRyo8srz/HMtd4pwvxN7E7k6O8gz8DxVuwyCaI5ywVuS426luB8JFj+dgN2NvK1+SUc
         pokg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796703755; x=1797308555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=;
        b=iOCYZzJq2XonWteXbiPa4sAwYPyUT15YGvdFBHM9DhSP7cJmAwBvt648rfKB1OVIiP
         dZcJPcsK/JAkTeizdMY/Eq3JEFyJqdkm/35V0Frv+0w2kFjNAvBIdp1zVOg10jj/XFXN
         9eIqXwcwfoYaWoGu9oylveHxRY14/1CJ0f66+s5ptXbgfPTXEd6cKqzHR86g7Po9UL66
         LqoRv365ZBu1JTIOx0DQTsTK5DXs4jox8QMvkHnWNZbqhbpwSwiXU9YWPuGEWWbsz4K7
         hkNB8R5NcEEOyP7V1JUw5p/bY9nviwW9syxAEhCUUj2eCCPPGbhp+gyz8fe75qsfDuTv
         AYCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703755; x=1797308555;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r7qtxOUlHbbZ+1MWo1xgM0w4msOk/W/aIe4dvE19Pus=;
        b=zVeS77UTCreCe64JrbUEvbojbhqvZboxlwsPHYbxXYdFq3Erx0xC9YFs1ab3c53cmk
         mofV7Bq5ooLtbBqHZuzOf2lcH5mD4Raphv3o1iLKIaDpgqWInf0SCSHqOzEG+ervv1Rs
         Azd8kFU3FWpesZc+uijZpfZIvu9yLMKkXo3MYLQjK55oPZic6TwhhkFzuyEXXH0IDIDK
         mfaAeEptipeGlRMeLbA679DpmnE07jaBsaW5O9IGQNS+Wgt3n9DA3Tw/6senwFu9FqxK
         nNR9h2LimepOciYoQvxWv0Oa6SNWAbwDYGkuz2d29PfeH3dIR1fQNsLLLdxQ5b2u30zq
         Dwug==
X-Forwarded-Encrypted: i=1; AL+hErFVD8fA/oBI938EHreaPDoFb5AVQNIbR9TCpunJIJ8WOe9TAh2PLFo0XJzAiBXnN4aTd/W+Aq0nUC3kz4yI@vger.kernel.org
X-Gm-Message-State: AB4q+uEnJZ7s9nTSozSDy41/e7y7SjuQYDhNyke6WB9Z5Y9nEpO9SHyx
	dQb0ewaCvvqHG5dv61oMTI+k5fLxyy9JlwxDgdKCLXk3bzbzXlhUqQhgugoU5o9t7hk7XeHdWEv
	fcR/4uS1yBRaqF78SaImtO8EP9yj0yM4moGfGtA09pd7YBtgFb8FuFccQWQcn7YMUs4sTBcD30D
	MrZhhbkgyz+RuRMuNjkIMM3uamaQRS/uydqwUk7RS56BJdxD1k8v6G//D4
X-Gm-Gg: AZFdTZft6zlacJtUtu+avOSsGjenoh8FZ9WNH/D0c2z68sE2NxfAynPn6CzgDU8kZSm
	V630wrHYD5honndp7uO3zk0kggg+Ft/Lhof7qbTv9cqvoFMW8mZqdmr+23091j4asl12MUoqOW1
	EQZw7pCha2k+YGRZBrVENEAAaNTb9hCwf+8KhRqPkfeeq5USMuUIFxjrFHNw==
X-Received: by 2002:a05:690e:1448:b0:67d:e460:78c1 with SMTP id 956f58d0204a3-6801839954cmr1014627d50.24.1796703754786;
        Mon, 07 Dec 2026 20:22:34 -0800 (PST)
X-Received: by 2002:a05:690e:1448:b0:67d:e460:78c1 with SMTP id
 956f58d0204a3-6801839954cmr1014596d50.24.1796703754334; Mon, 07 Dec 2026
 20:22:34 -0800 (PST)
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
 <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com> <axa8vGuT8jK6PY9o@lore-desk>
In-Reply-To: <axa8vGuT8jK6PY9o@lore-desk>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 12:22:22 +0800
X-Gm-Features: Aa3M54qMqRd-aODn7MyfFqPeMtMmBS_MmjlRU0OHCfTC5FlproyVnr-a8P6Z9sU
Message-ID: <CAPTcHHTTgTfh-rMZD0CUaiUmYJGyDaEb+NrC6n--WoYPb2qw5A@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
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
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b17860b cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=ROV0GIbgJGAQjm663cEA:9
 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNyBTYWx0ZWRfXzl39ytLfGNfK
 ke8a/dcq1SM6z4PMEZtmMUyK3Mxn9bOVTXlS4HiZqE2CcBDhZEOpORm19qTfQMzvjipCXvtVtqz
 ScVc87znqqZE4hbcOmBmfH8GsXaNn2vnaqzSasvDkGCjpsrwKtGUuFA2vIe9s+ozCUamyxBdKJQ
 h1BTUQGII9gvYgKxmA4sunFlJj8qNvUbIIh6dtphkYp++YI/J/SOb0zHtUejQ5YXkQyC1j2yZk5
 FpzJxERVHhlWaZ18rrzczXEBn2Py8G7kk4RX6o/2LUYvNu1A8mqC02rTHWB9SXn+nBbTXcw3r+4
 zz1GCVS60rXtASmdrr+lT1haMx7NC0YVrO+Z8M10y6BlLprhKmScIdlff+CJ7z8YwIEvnUREHrm
 YhL79weuS//Db+mna8sCg+xkmujwSFS0JCLUhjy+rX7K3UohMSg9yi/kG10vtOchUsidD62sFlN
 Is/9ODufdn+ZFjc6stg==
X-Proofpoint-GUID: R-hqZ-LEHm5rLrQD53m2DISxJzZLS-Rf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNyBTYWx0ZWRfX1kc/BOiDH463
 CXaWi2TA8B93GWdVkGDglxv8DzPW/PPJeB+utDK9J0KMUyg3JEf5ESARiP/jw47SQUd3W4H6WtM
 gJgE7n+GsuQePVYYQpCx3iCuIDn1hpI=
X-Proofpoint-ORIG-GUID: R-hqZ-LEHm5rLrQD53m2DISxJzZLS-Rf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080017

On Mon, Dec 7, 2026 at 10:03=E2=80=AFPM Lorenzo Bianconi
<lorenzo.bianconi@oss.qualcomm.com> wrote:
>
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
> >
> > Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> > before each DMA reset, providing an internal clock reference independen=
t
> > of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> > on subsequent link-up.
> >
> > Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety=
 IRQ")
> > Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
> >  .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 21 +++++++++++++=
++++++++
> >  1 file changed, 21 insertions(+)
> >
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7..e1c8451d5371 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -632,6 +632,25 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
riv,
> >       ethqos_pcs_set_inband(ethqos, interface =3D=3D PHY_INTERFACE_MODE=
_SGMII);
> >  }
> >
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
>
> should we disable sgmii_loopback at the end of this routine?
> qcom_ethqos_set_sgmii_loopback() is disabled just in ethqos_mac_finish_se=
rdes()
> but any failure between fix_soc_reset() and mac_finish() leaves it enable=
d.
>
Agree, it becomes a pair, enable/disable.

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
>
> I think it is always true, core_type is set to DWMAC_CORE_GMAC4 few lines
> above, right?
>
> Regards,
> Lorenzo
I also see and considered this, currently in upstream code the
plat_dat->core_type is fixed to DWMAC_CORE_GMAC4, but later we have
huge changes for XGMAC in dwmac-qcom-ethqos.c, that time the
plat_dat->core_type will be set based on the configuration in
stmmac_hw.
This is why I added the check here. If you think this is a concern, I
can remove this check as of now, leave it to the later patch for XGMAC
changes.

Best Regards,
Hongmei Xu

>
> > +             plat_dat->fix_soc_reset =3D qcom_ethqos_dma_reset;
> >
> >       /* Enable TSO on queue0 and enable TBS on rest of the queues */
> >       for (i =3D 1; i < plat_dat->tx_queues_to_use; i++)
> >
> > --
> > 2.34.1
> >
> >
