Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798601482;
	b=mTR7DGdusNxCDhGcwbx4pWC2Fo5nlF78aj8xRvRJ1eTqGu0WQPP6kedGxMaH9/z8jb3Y
	 3yX5iOBXQhQM3U1XTPy7g/BugNissvNtQgmh5W0OUcGG8oFrg4MmgFO1uW4vA60exXtNG
	 WlMsFDlXGgjELbouBM6Vqsm6NV4e43s9jjuO/7IEpKCZS+rWEPzfAuU4vSUaT067V2w/m
	 6Jzjnq+Zcw/YbjKSaLaOj/ForetzcscpwRnCri0v1DxC27hRWhgqv4AE5tTfvoInS1lsE
	 gfgqG+EDRdOUUHspPJMViOC/MDI9IW9WA5+2Evu8LrRXPuqkEHSeNBUABH80JOY+4bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601482;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cK3oAdj6VA5G/jePHwVSD5ndAe8jyIVEV500Lt9kMv0=;
	b=1CSD/qikg1vIkYIbBpNROzrN7axzOsxv3KzAHvp1tz5LrQqDGcsvYAOVFK2ioaHGMISO
	 XKV9O9N8tm093S6qrVWpjVGUnUC9UJew3WrByvS4woYXFVwnKuN/P5PIclRv4gfgQo81k
	 Nuo+nXLQEHBIqLyiP6+XVB7l4OkeN1GzRcE2enDHRKr3bdiYIUkk+qYZhowtviPVvvqhc
	 kzqRWlngXBU4gyN4n23NwQV0ma81i0a7JHCiGkP3DTzDBryErJ6VCZngjJICNGsPV8m3r
	 fA0ywcDJvIgcC86FJbMmWnoCG2z9bCrNu6nyJaeOKiJiRkpef5zOaCfafsEnIGMGI7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EmLkrcpk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WkGTA0pB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C9B7606A682
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 03:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C9B7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EmLkrcpk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WkGTA0pB
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbJNc1139028
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 03:31:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cK3oAdj6VA5G/jePHwVSD5ndAe8jyIVEV500Lt9kMv0=; b=EmLkrcpk3uleLVNo
	ik+Iy4hRS7EoO0pbx5XFeW9wQnMVrV2YrnDOwwClrDadLGDCBuAl4K1KL30lNZ5d
	2lgYMGQ2EA+Ud2wzEF+76P6BTHSMvGwNGCq+qdSBAbVHIGTsZLX+s+rdZnTRylsL
	mWY89OR60CIxFJJ/u3tQEFShvx/KR6yihZV0FtnIQNMtr/wjbsiS8Z0S1tT78KAY
	2GPgfcc8dfML8m0Z9L7qhrVzxiqgKQFi1UvIZL6ijPaLvS+G/T0PUKq/K7qq1+po
	sBm0/Heqp58moZeL3FzWvD42Pu5nsrcAGg6NlKwky6SlB6G7PiCDgg8es2j6NobU
	m1LAAQ==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kpb3w3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 03:31:20 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b8e4531c29so100607217b3.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 19:31:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798601480; cv=none;
        d=google.com; s=arc-20260327;
        b=Gj4lfQyZcSE/ij3bWry55EOUPYrnIacwQmh/igzSB+6yQfNRaR4sLwJcNifPpCwZzD
         W8q+IkSMGulCi3IgGIdWx6Zwbj45baxIyjdbUwy8ngSEMbnvUQtuZhrTPBZwLVnfUMWZ
         9ycirxHj2tPlsl8hRpU2Lk26oUuABvJWQjC/9GIgMytPjpRBNg5piEfEGFue1ZyKf0NH
         cedERpxN3dd0nCM08CfO/+k4geCLbG5JdjrsbaNwL0dcnKoBVzKTs31P6qJf6qXM3Kmg
         GFy9xNn4P+zavDbt+dg27jMYs7AEwMnuO/nalR86lN1pCMU4PfGTaITf2Ei80MChMet3
         UxyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cK3oAdj6VA5G/jePHwVSD5ndAe8jyIVEV500Lt9kMv0=;
        fh=COiVVca49ilq/GMWpEKLd5TwLYSV6pVBzpsunrShicQ=;
        b=c4BHGLpikX0/6ZxHiIpK0NRwBdyLTdMLOXVllK4YsmON/lP5cGs8kaOHHpWA8v6g1M
         ZJPzy/HqPURVKMizNbFXq0DA/lo1nS+38ZMWV8VqG22Wv57nlWlEdzxy7Jake0Fjdvaq
         xRDSHCDRKspAbM9jIb1E83g8lNdMQAdANJP6JTJ9VE28P3bAVS8Ej6mxXEOUG+J7MuEn
         IaZRrcpZlCosY4XGdxYjrZ4aHlwinavYAa8vHRjUEoaddeVRoPlEpzEwn2cT2adA1Rjl
         HNXQcLW8atQbAUGi4pcftWw2qetbfdZqJ5L5b0mxDjIYv5pPYvuF1ODbMmzpK7/z8CLw
         wTHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798601480; x=1799206280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cK3oAdj6VA5G/jePHwVSD5ndAe8jyIVEV500Lt9kMv0=;
        b=WkGTA0pBWbJ2bFc7QtKNmmwF+n/d4TEpeBG3L6nE1qECyfsEsISkCjQ/PYbeEmu2K2
         n4vphI+qTtBhXpHi20V53gJeKSV/G2sdEmcOa4W99v5dmuqnt7Hg4EjXBogsc4daQ1tL
         wrcB0riP0z/Rf8w6tIDhYQjWq1w2zJiWcDBfnfbCSEYWtDph43W+ib4Z6t3DA9yi8Q5B
         WZtMPXfa983n5qhLrOtEz4IRpwot5FssfH7BHh2jnshHPG6KlofgE6iiWDvfDGqHeooC
         f2YujA487osEP+yvww/krXJhki5KUTsnun7+BjD6L7m8q+AY/ahszi26+unlA8HqL8Ys
         2imQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798601480; x=1799206280;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cK3oAdj6VA5G/jePHwVSD5ndAe8jyIVEV500Lt9kMv0=;
        b=DrK20AsPCxlk0Nx5KbSvev2ccJZac7nUUR07odQV2CXg7hVh3cIwnfvHve6xvYVbom
         TFBJkPDYz0/V2AuPKxrW3v0tzJ7Xonhhb3RflzOtGBzPZ75Jod+AeusEtAoFhHyFzQk2
         NQ3kbntLsqfvPOZXRUHxs0wDEEKOCTJlpLSNOaxslIc+rzhg1QARumk2qJk8kCqvcVrs
         uF7oOVyE192UCjmKdNbANIB3pJEknPDCqxLLcnGXDNFsSh0RSkZLb5n+k1GDe8OF2r+J
         Szp/CMlxEbdajpcalLARxdxKOKnWkEE/scTx88luSdmxgfAOplpZndSCJI/OXD5wNOeT
         cCeg==
X-Forwarded-Encrypted: i=1; AL+hErFEJYV2sEpWJX+xtvvzXUijtIALgeLY7pzWKwpyNYc/jfjDqpZbXEFc9dMGXGxrWiBz31vi3YWjzYYuRQLf@vger.kernel.org
X-Gm-Message-State: AB4q+uG18xAx6vqkfKE83UocU9IarDZmmkHVdBZJPDjdPgQlznPVqgaR
	Drbz1sSwFs+VedYgjrsv8YZyLP9tEbuLCA4LbYyvyUS0++EFIhTAFqhcgauQ2uWCxUw/CGjJTxL
	C4U8QtUMGWAxfJv9+TpmO9e/Ff9IQTzDElf76QHp9jyXRwvcewTcsa75oNlkJ0gfpdczYa6U4zG
	6JCz1mUs0JCXnQ5phFG5EzPIo2AnH3F/YlhxYG345sCbg=
X-Gm-Gg: AZFdTZcDfhU0nQQz+SPSvFoIv/2HL/D8d3htrhYEMtsbbo/5MUZ3pOkEWPN0aO+cbZc
	n6Rkfth3pR6CvWWBHv02M9bm+GS3SRxAa5097E0GazSrC8Cw6ks2rjzYMQ2DgjOzrHKM5J5Aylb
	l8v8p0GuWZQpNawnce/fvsVdAcfkxmFlVI0VkMz251h4mYFsfF9BfP5cZU/JIV7OB3Kiuf
X-Received: by 2002:a05:690c:fd1:b0:8b9:263e:350f with SMTP id 00721157ae682-8b9263e3d11mr55538687b3.10.1798601479483;
        Tue, 29 Dec 2026 19:31:19 -0800 (PST)
X-Received: by 2002:a05:690c:fd1:b0:8b9:263e:350f with SMTP id
 00721157ae682-8b9263e3d11mr55538497b3.10.1798601478909; Tue, 29 Dec 2026
 19:31:18 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225-stmmac-safety-fixes-v9-1-5545d6eacf21@oss.qualcomm.com> <179854097889.2435140.13947464375205690153@kernel.org>
In-Reply-To: <179854097889.2435140.13947464375205690153@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:31:08 +0800
X-Gm-Features: Aa3M54oX0Ifj3wYyu1KWarp0LfBPyNylgCSMd-Kaa1yBWgPvx463eZkf-5NxWt0
Message-ID: <CAPTcHHReu3yak4-cZhbSd5oe2=2j8=7K39T9Jh8UPtBhJjMxEw@mail.gmail.com>
Subject: Re: [PATCH net v9 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: netdev-bot+sashiko@kernel.org
Cc: mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, mcoquelin.stm32@gmail.com,
        alexandre.torgue@foss.st.com, brgl@kernel.org, bigeasy@linutronix.de,
        clrkwllms@kernel.org, rostedt@goodmis.org, linux@armlinux.org.uk,
        ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
        john.fastabend@gmail.com, sdf@fomichev.me, fancer.lancer@gmail.com,
        yong.liang.choong@linux.intel.com, vee.khee.wong@linux.intel.com,
        andrew@lunn.ch, netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: ooMoJWBspXfNrySnyMu9or7HyXKSteah
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAxMyBTYWx0ZWRfX/jcjLzF4k2ZJ
 sOe0q014yQ+Yv9XJVq2u9cYXXFIWJB3q5G2zVF4jdhvXME+X48ouNO6YjUrR4pBJhSdMoVCpqyE
 TGh7wi5rKqHLAXGKWK+sghOuEC+BJds=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAxMyBTYWx0ZWRfX8cQ0efALB1r0
 vhN9cvwlX1yCsgzVyc5WctY2CZWAmIR/7JAkhOUUrpgXsmthv2zfBnoY/4Ys5pIxuURxsZ7atfr
 DxHLIuWznIMQM62m5U4weUR3Pu60w3iZjvHVAPROyXbp+ZxVHH8ZiFZY1PkUQgP03Cwzv7Sq3B5
 TyFclUcq0M3fDGqlDKSwRWc0p3BA5D8Ho1urZ3wDVQlFOeTMdb6ob6ZclI+RpJip7OjFUh5Sic3
 N2Nq2PCjBqP/VTajoBlUDFpNVXEv9O7MI+JOA/ZV7UuuQ6waoKtYUD46xFV42V+ZZqi61jJSgNf
 nPJXxH2N5X6xDY9+abfAnXilVKIhJL5nnZW9Ir8VeWvTVCpuNB1bl6k4phSBpMyhoGjRbE/TBid
 CHtZHYYAkxxd22grb/gBTqKK2xFWruCG98bu73OlxNyUa5oXkby9+MEVGKySHVTIhtd/1O2iWpQ
 aA7NskEyH3Bej4usKTg==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b347b08 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=9R54UkLUAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=MKB36-VgFaUzJh0R7VwA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=MFSWADHSvvjO3QEy5MdX:22 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-ORIG-GUID: ooMoJWBspXfNrySnyMu9or7HyXKSteah
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300013

On Tue, Dec 29, 2026 at 6:43=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 (1) =C2=B7 Medium: 0 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> New issues:
> - [High] The new pre_reset hook can silently skip the loopback it exists
>   to enable, so the DMA reset timeout this patch claims to fix stays=E2=
=80=A6
>
> Unanswered issues:
> - [Low] The comment above `plat_dat->clks_config =3D ethqos_clks_config;`
>   in ethqos_scmi_setup() (dwmac-qcom-ethqos.c:851-862) is out of date=E2=
=80=A6
>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but
>   stmmac_reset_subtask() consumes STMMAC_RESET_REQUESTED, blocks on=E2=80=
=A6
>
> --
>
> net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
>
> This commit adds a pre_reset hook to plat_stmmacenet_data, which
> stmmac_reset() calls right before the DMA soft reset. The Qualcomm ETHQOS
> glue driver uses it to enable the SGMII loopback and
> RGMII_CONFIG_FUNC_CLK_EN, so that an RX clock is present when dev_close()=
 and
> dev_open() run back to back after a safety error.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7f..7968b6445292d 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -632,6 +632,23 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
riv,
> >       ethqos_pcs_set_inband(ethqos, interface =3D=3D PHY_INTERFACE_MODE=
_SGMII);
> >  }
> >
> > +/* The DMA soft reset needs an RX clock. When the external PHY provide=
s
> > + * none (e.g. CDR not yet locked right after serdes_powerup()),
> > + * needs_sgmii_loopback platforms rely on the SGMII TX-to-RX loopback.
> > + * ethqos_mac_finish_serdes() disables the loopback and only a runtime
> > + * resume enables it again, which a quick close/open does not go throu=
gh.
> > + * Enable it, together with the functional clock, before every DMA res=
et.
> > + * On other platforms this only sets RGMII_CONFIG_FUNC_CLK_EN again.
> > + */
>
> [Severity: Low]
> This isn't a runtime bug, but should the older comment in ethqos_scmi_set=
up()
> in dwmac-qcom-ethqos.c be updated to mention pre_reset?
>
> That comment sits above the clks_config assignment and describes runtime
> resume plus one explicit call at probe as the full scheme, with only the =
very
> first reset as a gap:
>
>          * Register clks_config to run on every subsequent runtime resume=
,
>          * which stmmac performs after the power domains are on but befor=
e
>          * serdes_powerup() and the DMA reset. This alone isn't enough fo=
r
>          * the very first reset done from stmmac_open(), though: probe()
>         [ ... ]
>         plat_dat->clks_config =3D ethqos_clks_config;
>
> The new comment says a quick close/open does not go through a runtime res=
ume,
> so later resets were not covered by that scheme either.
>
> The comment in ethqos_clks_config() about preventing the DMA reset timeou=
t
> also doesn't mention that pre_reset now sets the same bits.
>
> The explicit probe-time call still looks necessary to balance the
> ethqos_clks_disable() devm action, so only the comments would need to cha=
nge.
>
Acknowdeged, comments only, can refine if there is a v11. (v10[1]
didn't change this)

> > +static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
>
> [Severity: High]
> Can this call silently do nothing on a needs_sgmii_loopback platform, lea=
ving
> the DMA reset timeout reachable?
>
> qcom_ethqos_set_sgmii_loopback() in dwmac-qcom-ethqos.c returns early bas=
ed on
> ethqos->phy_mode:
>
>         if (!ethqos->data->needs_sgmii_loopback ||
>             (ethqos->phy_mode !=3D PHY_INTERFACE_MODE_2500BASEX &&
>              ethqos->phy_mode !=3D PHY_INTERFACE_MODE_SGMII))
>                 return;
>
> ethqos_mac_finish_serdes() overwrites that field with whatever interface
> phylink passes in, without validating it:
>
>         ethqos->phy_mode =3D interface;
>
> That value can be PHY_INTERFACE_MODE_NA. In
> drivers/net/phy/aquantia/aquantia_main.c, aqr_gen1_read_status() reports =
it
> when the PHY system side still reads off after the poll timeout:
>
>         case MDIO_PHYXS_VEND_IF_STATUS_TYPE_OFF:
>         default:
>                 phydev->link =3D false;
>                 interface =3D PHY_INTERFACE_MODE_NA;
>                 break;
>
> If phylink is restarted in that state, for example by a jumbo MTU change,
> could this happen?
>
> stmmac_change_mtu()
>   __stmmac_open()
>     phylink_start()
>       phylink_mac_initial_config()
>         link_state =3D pl->phy_state;       <- interface is NA
>         phylink_major_config()
>           ethqos_mac_finish_serdes()      <- phy_mode becomes NA
>
> When the link later returns at 2500BASEX, phylink_resolve() in
> drivers/net/phy/phylink.c compares against pl->link_config.interface, whi=
ch
> never changed from 2500BASEX:
>
>         if ((mac_config && link_state.interface !=3D pl->link_config.inte=
rface) ||
>             (!disabled && pl->force_major_config)) {
>
> So no major config runs and phy_mode stays NA.
>
> The next safety error dev_close()/dev_open() would then reach the soft re=
set
> without the loopback. If the external PHY gives no RX clock at that point=
,
> the reset times out and stmmac_open() fails before phylink_start(), so
> mac_finish never gets a chance to repair phy_mode.
>
> The runtime resume path uses the same helper, so it would skip the loopba=
ck
> too.
>
> How often the PHY system side reads off at a link transition could not be
> determined from the source.
>
> Would it make sense to gate the loopback on the fixed board interface
> (plat->phy_interface), or to avoid storing a non-SerDes mode in
> ethqos_mac_finish_serdes()?
>
> > +     ethqos_set_func_clk_en(ethqos);
> > +}
>
This is a valid observation, but it is not specific to the new hook.
The phy_mode tracking in ethqos_mac_finish_serdes() comes from commit
05b3ea7346e3 ("net: stmmac: qcom-ethqos: update phy_mode to the resolved
interface in mac_finish()"), and the existing runtime resume path
(ethqos_clks_config()) uses the same qcom_ethqos_set_sgmii_loopback()
gate, so it is affected in the same way today. pre_reset just reuses the
existing helper.
Seaprate patch may needed to address this, will cover in this patch.

> [ ... ]
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/e=
thernet/stmicro/stmmac/hwif.c
> > index c0560109c90a7..0723589664604 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
> > @@ -102,6 +102,9 @@ int stmmac_reset(struct stmmac_priv *priv)
> >       struct plat_stmmacenet_data *plat =3D priv->plat;
> >       void __iomem *ioaddr =3D priv->ioaddr;
> >
> > +     if (plat && plat->pre_reset)
> > +             plat->pre_reset(priv);
> > +
>
> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch, but ca=
n the
> safety error recovery path that leads here race with an interface down or=
 a
> driver unbind?
>
> stmmac_reset_subtask() in stmmac_main.c consumes the request bit, waits f=
or
> RTNL, and then closes and reopens the device without rechecking its state=
:
>
>         if (!test_and_clear_bit(STMMAC_RESET_REQUESTED, &priv->state))
>                 return;
>         [ ... ]
>         rtnl_lock();
>         [ ... ]
>         dev_close(priv->dev);
>         dev_open(priv->dev, NULL);
>
> If another task holding RTNL brings the interface down while the worker i=
s
> waiting, dev_close() does nothing and dev_open() brings an administrative=
ly
> down interface back up.
>
> For driver removal, stmmac_dvr_remove() in stmmac_main.c only drains the =
work
> in destroy_workqueue(), after phylink and MDIO are gone:
>
>         unregister_netdev(ndev);
>         [ ... ]
>         phylink_destroy(priv->phylink);
>         stmmac_pcs_clean(ndev);
>         stmmac_mdio_unregister(ndev);
>         [ ... ]
>         destroy_workqueue(priv->wq);
>
> __dev_open() in net/core/dev.c checks netif_device_present() but not
> reg_state, so it does not reject the unregistered netdev.
>
> Could this sequence then use priv->phylink after it is freed?
>
> CPU1 (service_task)                  CPU2 (driver unbind)
> stmmac_reset_subtask()
>   clears STMMAC_RESET_REQUESTED
>                                      stmmac_dvr_remove()
>                                        unregister_netdev()
>                                          takes RTNL
>   rtnl_lock() waits
>                                          closes device, drops RTNL
>   dev_close() does nothing
>   dev_open()
>     stmmac_open()
>                                        phylink_destroy()
>       uses priv->phylink
>
> Would a netif_running() check after rtnl_lock(), plus cancelling service_=
task
> before phylink_destroy(), close this race?
>
> >       if (plat && plat->fix_soc_reset)
> >               return plat->fix_soc_reset(priv);
> >
>
> [ ... ]
>
Agreed this is pre-existing in stmmac_reset_subtask()/stmmac_dvr_remove()
and unrelated to this series. It can be addressed separately. Will not
covered in this patch, this patch focus on the DMA reset issue.
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261225-stmmac-safety-fixes-v9-0-5545d6eacf21%40oss.qualcomm.com

Best Regards,
Hongmei Xu
