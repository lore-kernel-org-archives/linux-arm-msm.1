Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798098670;
	b=U2vc7ZLj5vcTvA1BLTkVRbDomblvaimvFj/twDXWmO4UitMWy4J5MaRR2Uww19wJPCkf
	 GdCdPjignrs8e0+ubxGD9NCwoYw0zvEGMB6GMztb6PCEXQPuoz9XS217MA2OTQG7u5cC6
	 lz2VXTv+xT6PPUFfjqpEBqMZ+xTj4MdpOHy+WgTWbneI6EdYwOitRZEAlDR4cP9lsB+by
	 z4LlutIg/cK2NWl8OlIYduVfmQzUxb6ikydi+FrAyD3pgDYMfTD1F9LLJFgFOjdCD25eC
	 Tpzb1YlonysHOe81eB/EjhIprzS7KQcr1KUhxoRzMpLWpnW7DKBEZu0CEZ37EM8oI2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098670;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2B1amAlXP6uGtCgnzj5bupnz0qw2n9GveXOk6Vw5C6c=;
	b=qLn5DWcCV5T676rsImX+A22XtAc7U87bnPIrTV2hPoK9zretifAOd+WH1j3x+qktZmts
	 ZoI5EKDL95La8bMgH5InnQREzcazG1EBQP0PfG4SR7B2t/0kA0GxKrprlE9Q0EvXboMHS
	 K//DuMQtZQwSn/rAdv+4ROLjeO5Fa22DCZUvYf2kRwXgC+pqUdo+LrB4a6afsrNPPpkan
	 Dk+s17oAZ/OoJ/S+Cy+ipe9eWE8m/ewqF+tVqBGxsZmH1ikLsxrXt4gjWguCsa5LyLJzL
	 ChIxHDDT4jO23pWJVxSquwBLRg33wW66YIc3qwuQbLnqLiZy9Coa74NPeblKPpN/UWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UgV6gZD3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JW58J4ET;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDB8606A320
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DDB8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UgV6gZD3;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JW58J4ET
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5Sb8v742477
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:51:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2B1amAlXP6uGtCgnzj5bupnz0qw2n9GveXOk6Vw5C6c=; b=UgV6gZD3SfD7VdF3
	MDrJY9YkDWJttdgef3DuIX+3OF+L0MrYfoF5NC8k2oVUNoUhNhrOVgsZ4ZQmVEwn
	MOci8jGEuAq4w8t5iDhGd6j86e27VUD2ZFSOaoE2nVDf6//YkOQvzCrVMmK1QTiF
	VRwTpjJBwowkdFwY6k8OwSEKSQFwW5QW9nrQ81MYJ/lbwJRn/JRBXBkqfcwhhuYj
	o52uRREGpptQtw20htyoeDCZ/DFCVtKwWjPyNcc0ckkgRqLrWbyJ52juIUtZvudG
	8Y7YZ9D0kxdHfxCfa+u0Ej0P3H/qCWK3NLvXpBTasKSBSSlmAugi2xpMry2UPjYw
	EtRpGw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnjqrj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:51:09 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b7c13ed6a6so34306497b3.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 23:51:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798098668; cv=none;
        d=google.com; s=arc-20260327;
        b=PgJ4k4hcMmQCKS3eSTBSGZxSinUvGR9FB8Z+guiEHovEwVpn2HfwLkLQQSXR+UFTMS
         g+gcG2X822bJQR9bYzyu6Lm9G63t3990a4QRlv8/c5xxBlxjnYTabIpTbctlwcY/571S
         yiZIntqwtBM0lFFq2l8MMF1aK9DkMdzksQUShlOppdgMPF4P3agh4/Pt2YPXvPRl3jCa
         9ZvGCDKmg+kYQigGroCjJh+6YgDqqmzI+MnI6eioYUkbRJrO/rtuQsbZTjsIc8TUxrPH
         JXPZ/HW4BDKQgehIKEGGuCSBsbrqLZtDJYf7KUJzbB/VM6DhQk/79hJh2rT9Q87iAXGT
         38Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2B1amAlXP6uGtCgnzj5bupnz0qw2n9GveXOk6Vw5C6c=;
        fh=M2l3DGlGk/zEAxGPIO3AXE1HofZmqBhGUHWNrUUQ9t4=;
        b=l+4VUPolPNqkh1UcND7/OD4/zhrZeHn7F148jujDX1zAnQroAJXKKqkUc3ZFaaX2Id
         VlcMe4pd3Olzu8UkfWylfAOHxZ/L5N/vdIA0AiEfa9lvEQYKGoGMm6wG/pNWJBFgYC8q
         3w4Fa986/lQs++kNhB/xI5IrY5EyBd+RGaMChXD6hfaxfZ+JZoCswbQiqfvYjOa0O2Wi
         S1HST2RsFEcGYI1Hx7hQZAigeBuF3wnMg/v0/RNSzee3RObgEhprK8L97y0otTYTXGsG
         4WWXXDxzVeNdwPNPROIhsxUDdOM8FFEkIMwrY3J8evTPMjK10yEhVt8k+VGe4nbmtiUS
         M50g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798098668; x=1798703468; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2B1amAlXP6uGtCgnzj5bupnz0qw2n9GveXOk6Vw5C6c=;
        b=JW58J4ET72INIbGAiODoXWNDTOGbUlxLRhsewnjAKCAPOdYN0mn8wppwFbyU8AMocy
         1E6WNB+twl86lh4FIacfiBNC0M3F/PeSvKQ3klTtWmrgD9Eym/ANkoOolriHZ0CB5brb
         H0RbPu+nv8c6yvpIezgW/TJ3eKd/dRGkQmpH6Yn3M4alIlnn4AmhagQlYfD3J4sqF/MA
         wkDCTkYDZTDPlW3rmG6UnNqatlph7HOVfM8FeoISTxrO7KnpujgkjbC3XqKAenGXweLd
         OSufHBPjox29lI/BIde/6kkUhMgaSPBIh4CzhP3lB/B7YFXnKHVaAMrGHnR41mjTbgNS
         6lGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098668; x=1798703468;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2B1amAlXP6uGtCgnzj5bupnz0qw2n9GveXOk6Vw5C6c=;
        b=iohvI+Na0N/mJT+eEoYRyRPnxPF7PKtaHhHehgP1ECjs5CcVZSPhlpfKnwJCXwFdYj
         soyUQZlemXvR6aV3UWXTsuz4x9Ej2ScTeDaGYVs+B37R1YH/kPwNbyeOacQyR9JrszRx
         vP8vZAu8vi5CdUTu7+ZSJAKk0UJPL6gDo3ymyeTC+gxJ52T6tpgMNgevX9tsfpsBVOhN
         VQqE9Takey0thXKMqgnDj35Vxh8WyqWf7I3Uk6+joV6D3AbklMmEA/YdOe0mcJC5+MPg
         CUlMYSPSUP0mqBHIuGIL5tnmStUzjksxt56ADnZrCFqgf8cPtP5ObK2LNvRrwRjErWRF
         hpCA==
X-Forwarded-Encrypted: i=1; AL+hErEXBcCv/MvKce39ch7gp2gtkwmy7OZDEgexM1N7KOO0n8IhVb+GXy02Uiwbx0MDckHzCgU74nP+aA5F3+rG@vger.kernel.org
X-Gm-Message-State: AB4q+uHoM8Qd/ZgIRsaAO0LTCI02KSdBKo+GtMS/rTHg5zdXpi7l8S/e
	Mw+JP03TK5XxoEuRhPw65b9fMiwPgFLm6k0iBHKJ1kuMqjG9urE1oTaTFsH/kKX3MLhMFw4ofeN
	Ph9lAKxGUvm/sHEITuto1jP0uV+SHH++MGVT4nz4AkvxaWDpEBBChiwBOHvozqwM9AUFXOfz10I
	hVw0fveyMYImTe37J7jUjdVhrDGJudHGAXok2ey9SR9Jw=
X-Gm-Gg: AZFdTZeleDZVB43Wf115GDYZ9UyIp+rrud5A/fwKUebkiAPIQ89qSzlYru3VZ82M/xX
	IR4QW/ifxo7+PNep0YyenpKBOT9NLx4C4iSfu22FCEgZ8Bp7EcNpquqk084zTSkLk3gQ2umocJR
	tMBZOpdq1KVc/YUxht2lYusq+WclJQQhBchoSvbV+w5vzIrikQBzPWK38Gio1WF2AtLtoW
X-Received: by 2002:a05:690c:6602:b0:8b9:95d:396b with SMTP id 00721157ae682-8b9192f03f4mr26825927b3.13.1798098668563;
        Wed, 23 Dec 2026 23:51:08 -0800 (PST)
X-Received: by 2002:a05:690c:6602:b0:8b9:95d:396b with SMTP id
 00721157ae682-8b9192f03f4mr26825797b3.13.1798098668124; Wed, 23 Dec 2026
 23:51:08 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
In-Reply-To: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 15:50:55 +0800
X-Gm-Features: Aa3M54pQ4kcJhjTUVagA69M_7GtKWnPH5zVygB19c5z7CJ5zZ2gNNYRC3X_qy30
Message-ID: <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com>
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the PMA
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 6R6kQYvYtE_qJyVRNGF-h7E5zBbhfkM5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMSBTYWx0ZWRfX0DTKbYJw2/Nq
 8BNZk4rnzcBcrael+YF11HoiQvy60ZgALmvWf1kdK0HBwlb4Y+l1/ZVGdSGVm3ghOkQCWVHJSwy
 C/SoKKnP5g/nR+rx0G0cb9A0eJYgceveM96VuYhqComgafXiq85HBKwxdWg6tuzgSoh1FbfUe4+
 prCsA3oV3bXCURhgxnJ0BRetjvTQ06rBbt+qB/0ItgZvC/c6CdmCO/s8SKhvD7yIBkH6JSvzJKv
 WVSNGzPDYZHHu7lCMx9cwWKEd/2nOjWnGz251t9FUjjd/8SFVW3j/1wfhDzETgg7pojKLVZ7Svq
 i2K34oOj/MtfKaFGdL6uS9YNEgYrnf0t67kJ9p5j4KMcRWAWo2zhSP0jQjIEcBSQlysWLP9nBAG
 0092w8Azf5efVYjnwTzZtvILkUa+NFc9P4/mRjTIrLnBIi5Ij39G94EIWR3ZYOw3OL9vJXxicTf
 4sa0DlHbf7Vj0H/Ym8Q==
X-Proofpoint-ORIG-GUID: 6R6kQYvYtE_qJyVRNGF-h7E5zBbhfkM5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMSBTYWx0ZWRfXzbL42D4OUKg/
 zEbzha4mNgN+15ItmA7mBlon2lFRj0RDVQa/QUXaOM0gdNzWzh86S4QPnXB9CFGvFdpwKanyJJf
 Nh/j1b+oEm2C6mahl5qp/2Xgz1nia4k=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2cceed cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8 a=Zlj7IFNMTLvZWLEetCQA:9
 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240031

On Thu, Dec 24, 2026 at 1:17=E2=80=AFPM Shawn Guo
<shengchao.guo@oss.qualcomm.com> wrote:
>
> Commit 184ee52965c3 ("net: phy: aquantia: add get_features() for
> AQR113C") gave AQR113C a fixed list of link modes, saying that the PHY
> misreports its speeds in the PMA extended abilities registers. It
> doesn't. The PHY in question was described in DT without
> "ethernet-phy-ieee802.3-c45", so it was created as a Clause 22 PHY and
> phy_probe() read its abilities from BMSR/ESTATUS, which only show 100M.
> Read through the PMA, the AQR113C on Qualcomm Nord RRD reports
> 1.11 =3D 0x40fc and 1.21 =3D 0x0003, i.e. 100M, 1G, 2.5G, 5G and 10G.
>
> The fixed list also includes modes the PHY doesn't report, such as
> 1000baseT_Half.
>
> Read the abilities with genphy_c45_pma_read_abilities() instead, which
> also reads the EEE abilities. Set the PMA/PMD and AN MMDs in
> mmds_present so that this works when the PHY was found via Clause 22,
> where MDIO_DEVS1/2 aren't read; otherwise Autoneg isn't reported and
> phy_probe() disables autonegotiation. Keep TP, which the fixed list
> provided and the PMA read doesn't set.
>
> Fixes: 184ee52965c3 ("net: phy: aquantia: add get_features() for AQR113C"=
)
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
>  drivers/net/phy/aquantia/aquantia_main.c | 16 +++++-----------
>  1 file changed, 5 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/net/phy/aquantia/aquantia_main.c b/drivers/net/phy/a=
quantia/aquantia_main.c
> index 312bae4927a8..a3c57350d0d7 100644
> --- a/drivers/net/phy/aquantia/aquantia_main.c
> +++ b/drivers/net/phy/aquantia/aquantia_main.c
> @@ -1136,20 +1136,14 @@ static int aqr111_get_features(struct phy_device =
*phydev)
>
>  static int aqr113c_get_features(struct phy_device *phydev)
>  {
> -       /* AQR113C does not correctly report 10G in PMA extended abilitie=
s.
> -        * Build on aqr111_get_features() for 5G/2.5G and add 10G explici=
tly.
> +       /* The PHY can be found via Clause 22, in which case MDIO_DEVS1/2
> +        * haven't been read. Set the MMDs needed to read the abilities.
>          */
> -       int ret;
> +       phydev->c45_ids.mmds_present |=3D MDIO_DEVS_PMAPMD | MDIO_DEVS_AN=
;
>
> -       ret =3D aqr111_get_features(phydev);
> -       if (ret)
> -               return ret;
> +       linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, phydev->supported);
>
> -       linkmode_set_bit(ETHTOOL_LINK_MODE_10000baseT_Full_BIT,
> -                        phydev->supported);
> -
> -       genphy_c45_read_eee_abilities(phydev);
> -       return 0;
> +       return genphy_c45_pma_read_abilities(phydev);
>  }

Original patch manually set the 2.5G/5G/10G abilites for CL22 mode,
now it totally relies on the PMA registers reporting 2.5G/5G/10G
correctly in case of C22 access for a C45 PHY.
It does not bring any benefit instead it raises risk if PMA registers
can't report correctly in some corner cases possibly.

Regards,
Hongmei Xu
>
>  static int aqr_gen4_config_init(struct phy_device *phydev)
> --
> 2.43.0
>
