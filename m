Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381860;
	b=HvC2zNOW10qa9krooUPseiQXNLV6EZvPjwo+jWCbSJbukTeEh9YZuD8jHIMSuV+WuaYw
	 MBh4MRfwq3nUxbnt19f7y5rK5IT0LgmEQjQVwtCQe6rPiSLGo/X/C4jU94CWZ3yA5ME6t
	 XBxitbDgmRIgVdCUkaXVejaYfNiKNJKtCQCRew+HAnP67XXvH2eh93EvGJTM9tDYWhqZq
	 MPds87dqLBxZ1loBYEIyz0cpNPhd2WSmkzJ8lDeeUNyNrpARwYqAF7t6zT+r1ydZRvjVL
	 6T4jpApP81K+MuQF79laP7JlEvP0w61k6rThDyFsHJII0+Mi8N92QBGbNVijqpZpzWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t5sMqsFkD4DeE7z1lJUHdOpvadY+yi7Fb7tDPtJa7M0=;
	b=x9tc/W+E6yBeCnRrfNisP2BwXJheKUJ0Jcd9+wSHffaV/ImRvKlJhV8rA54Y6I9gHMJE
	 mPOYIJLPfH/OEUim/w6igXLjTeSRFEg9m6djdGakMrlR5qSNZaYh0PmxJqdKBQxJd8/nR
	 RRlFiAV2ciqTS12UKHzv2jUYWBt+R6XCvxpi5yJhJ0o3dkvAyrVYmq6mxxqUTyrSI/zJH
	 726DR3RQQtMiR6v4XK2ijvyMy4Jl9HWIVDxMR0F9TUqa+bzxEvetuKOGhSCYzKq/XTqs3
	 HxQPubojvZ2QAJrSY0D7nbDUzBF+AI4QQI/fL/gO93wSXzDL+s+3PDlvV4MJX8BSmAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZaad9SX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KnbJwfph;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BAF6606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 10:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BAF6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZaad9SX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KnbJwfph
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Gh9q2348413
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 10:57:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=t5sMqsFkD4DeE7z1lJUHdOpv
	adY+yi7Fb7tDPtJa7M0=; b=RZaad9SX/Ao5ZjI6oTqrmXW+hB0RhdiumPQ2KMOD
	zrMInv2VFM+olyIj5emhTcyo2KBnF9LEHg5y9r+wAny4gbyRG9fqjzm9fswrRtto
	UMcvkUUgwZsbNzcEMbVS5bkNjNRryn+iO9dxFtweq/4QecCd3fQ8TTvougGioT2S
	rvVhnFrD4n0J8Yh0+MAdndUbWiDVydzMY0et37Z1HLX0WzEOXe8Az+Fi+qMD+0f4
	cqHgt5ab5UITHIuzHzpKSLFx60Srs9HKqwJpYiBmGMP0m2uM3Aq4fUrtM/ONZcb6
	nmsXkpVqmbjYsTCWmoh6+IciPu1w5F7qweaRpecaS+eijQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7ugyhc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 10:57:38 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d27e34c97dso184138137.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 02:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796381858; x=1796986658; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t5sMqsFkD4DeE7z1lJUHdOpvadY+yi7Fb7tDPtJa7M0=;
        b=KnbJwfphn4EQitxhzv+OveaOamYMpQuYuotEtaWLT2oz65TDY0M5WmummgK7mreKgl
         FZZAMmzQpdcsxy0ev5zbn0bLstb9pfZE5j5YdeIn+d3U2ktm0dBtwUTGAE3tmq8kFkQU
         Bwgdo2E94biD0PFs6k7WQsHWAOOmXxVU0fRrXSz2cYvan+sKfCdLk4UF5ltZNPNJjEXv
         8f+SZ7L9/TPdYIT8TypimLmnSCsbzZn9UNTPvnf/lPk9jRP46ACcNUgRgtmzAtBmqBbP
         m7lmnfcTCqs6QY6/ToD1zE6l6JZsMKEGygPY43llUyn9p+4I1dkko1EIJqoymfamhRIj
         yeNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381858; x=1796986658;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t5sMqsFkD4DeE7z1lJUHdOpvadY+yi7Fb7tDPtJa7M0=;
        b=EwtIcjsQNkGF45spDRLWQ/kKrfxNVEKBiOkViQByyBDaVpd10SSv8AZ3NVq2XGNu6f
         3XwHYY3LpAPFpRZ3fPCSYLnnsmD6J+PHc96Z4HrWTnx1+o+qje2HYJY6bw7Yjds3bEGN
         e2p1dWz2nLmVJrj1bHe5alqv1CbavSDd5gY9gbuBTI44cm5/RrUOkzZVOBRWq29lQkKq
         v0Bj1HmS56NBUVEE/M17APly/M8ye0QGiSvhDPFLG2SHoo7Gke0Esd2X3RIN0Z7GeMmB
         +fJQAV55mbToulQdSrYvJZuLW6JQEyqavjgTsceBmHuTq/fdYwnBC3pOqmQ9tnCQ4Dpt
         W50w==
X-Forwarded-Encrypted: i=1; AL+hErGSAVBfBpwqeSTypIyUdHDH5y4TUnU9MHOU+VuHUda3ZvELDzwQh7pAExGjZBrZX5jfdZxsbf2qbjme1VJM@vger.kernel.org
X-Gm-Message-State: APuU4Z95HgfCCn3xw0LwlqmV961LYVw5jZDIlxtQqi9nBCtnn0BYG6GO
	/07PaRyMCUex/NKKpbWm8kD2i1XElf7KdNxXxbb0o7K94tXOTDqxYjwEWEbktbV9tn7LEBZ79Rx
	6yel/2LR9yNAwdywa3pauvPce8fM5HxKxQlOBRu6jOVRMShhwHVZ2G/bqA5M6oFYuyxk4
X-Gm-Gg: AZFdTZd8oSuQbfKEMJJmaSAjhYFIqTHAPXFtNcGxzkRAtzPodhBmvCmDCC11D+fVjNq
	qCIFh3NmI7TKAoUr1IJiKdZa3k5sNbbihlsvOq/ji48nsYF8Rfubq82l6kz7kSN4mw8nWl5mSaO
	XhWp2u7zeCImfBHL4nZpD+gCTnBlKAxZOFy2bspRnCf4i+DclmG27sYHdaomPMiGyC6b2QIrxDq
	k751PcNKxuf6ESs0UxLxVmXG91GGo9BMvU8sg1gsAeX13iPAR2DeS2BdycG4t1AZXKl97xnUAeQ
	NWVDuqibDeaPdtX0JpNhg9l82oeiMLgGX7JtWKVTbEP0rC1QLZLtCUCIHpJp7Wv8LOvppj30Da3
	vpQLluzyekX9XPpoAaB2T4yD5hreb6LRZhxm8/ulaWo7JjxIxUimeHS5s4vC8NQ==
X-Received: by 2002:a05:6102:3f90:b0:7d2:d65f:b479 with SMTP id ada2fe7eead31-7daec85e85amr1057703137.28.1796381857767;
        Fri, 04 Dec 2026 02:57:37 -0800 (PST)
X-Received: by 2002:a05:6102:3f90:b0:7d2:d65f:b479 with SMTP id ada2fe7eead31-7daec85e85amr1057682137.28.1796381857111;
        Fri, 04 Dec 2026 02:57:37 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm4834224f8f.10.2026.12.04.02.57.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:57:36 -0800 (PST)
Date: Fri, 4 Dec 2026 11:57:35 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/5] phy: qcom: sgmii-eth: rename QMP v5
 initialization functions
Message-ID: <axKcn6huVSkIETqF@lore-desk>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
 <20261202-nord_ethernet_serdes-v2-2-95bb41a719c7@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="1rtl0v8jEUL2U2jk"
Content-Disposition: inline
In-Reply-To: <20261202-nord_ethernet_serdes-v2-2-95bb41a719c7@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: UX3An12oRqHRi8byHNWO2PG_tdccAuOj
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b129ca2 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=i2sGpvDsvtT9cK2c7ycA:9 a=CjuIK1q_8ugA:10 a=51CHAEuU-iDNKoeh2vkA:9
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MyBTYWx0ZWRfX+OxaXJGKuPpg
 ib9Dpzch/2wHK2InyD0zQba3cNuyCvHLpaT7QiJoVZSVrqENQa4zC0z6IWjvQQ4iofPm5bsdXCh
 r9Shj62/iLDG4AlRpI+FyUxvRdvPjh2Qv/XIwM6XjxIDQ2R6tAdWYrUNW6aTiLziKx/lyAqCEXZ
 YSqrv+M3QHXP3FG7HZpsZHNT8lTlcwz8sHsHxNuhE+yV1e0pfKq7kFiuBxotzHUdPYPqfEUa9JI
 iNqBYqnmdTbL779lAi56G9+ftkI3bagKC7gVv52X3s3PxlWUnsp6AHWjnnpSRjDRH+y2mHrYLGF
 5l54cqMwE2hG7vSiODrYIK0a7HNUZvoZW5HshmAKQ8JZCCuI67qC2LG2weXzBaF3E5fHJZVYtan
 xAmzZ26royZm7qRCkYyPy+4mhFMTdcfAptPRCtv60yylQmtar7nx/9lminE80uSPOHb2OQZXQs1
 iLq+VZhxRU9FNP265HQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MyBTYWx0ZWRfX8dVDyx3Xylwg
 HQs4G5eq3scKCs9mdwpqW9bAB/V691E2D12TkkL6xn9oCDM+78SOvyKcIYufAED0iJTx9LpP3rc
 9+0vFS4ID+TicIb25LsDPJhcwj37Qlk=
X-Proofpoint-GUID: UX3An12oRqHRi8byHNWO2PG_tdccAuOj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040043

--1rtl0v8jEUL2U2jk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> The existing 1G and 2.5G initialization sequences program QMP v5 register=
s.
> Add the v5 generation to their names before introducing the QMP v7
> sequence. Update their call sites without changing register programming
> or mode selection.
>=20
> No functional change intended. This is purely a cosmetic change to
> prepare for the addition of v7 initialization functions.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qual=
comm/phy-qcom-sgmii-eth.c
> index 04fc3e80b496..196e9f057387 100644
> --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
> +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
> @@ -41,7 +41,7 @@ struct qcom_dwmac_sgmii_phy_data {
>  	phy_interface_t interface;
>  };
> =20
> -static void qcom_dwmac_sgmii_phy_init_1g(struct regmap *regmap)
> +static void qcom_dwmac_sgmii_phy_init_v5_1g(struct regmap *regmap)
>  {
>  	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
>  	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_POWER_DOWN_CONTROL, 0x01);
> @@ -129,7 +129,7 @@ static void qcom_dwmac_sgmii_phy_init_1g(struct regma=
p *regmap)
>  	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_PHY_START, 0x01);
>  }
> =20
> -static void qcom_dwmac_sgmii_phy_init_2p5g(struct regmap *regmap)
> +static void qcom_dwmac_sgmii_phy_init_v5_2p5g(struct regmap *regmap)
>  {
>  	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
>  	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_POWER_DOWN_CONTROL, 0x01);
> @@ -236,11 +236,11 @@ static int qcom_dwmac_sgmii_phy_calibrate(struct ph=
y *phy)
>  	case PHY_INTERFACE_MODE_SGMII:
>  	case PHY_INTERFACE_MODE_1000BASEX:
>  		/* 1.25Gbps mode */
> -		qcom_dwmac_sgmii_phy_init_1g(data->regmap);
> +		qcom_dwmac_sgmii_phy_init_v5_1g(data->regmap);
>  		break;
>  	case PHY_INTERFACE_MODE_2500BASEX:
>  		/* 3.125Gbps mode */
> -		qcom_dwmac_sgmii_phy_init_2p5g(data->regmap);
> +		qcom_dwmac_sgmii_phy_init_v5_2p5g(data->regmap);
>  		break;
>  	default:
>  		return -EINVAL;
>=20
> --=20
> 2.34.1
>=20

--1rtl0v8jEUL2U2jk
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxKcnwAKCRA6cBh0uS2t
rCraAP9tIZhfclt/68nA9ywMG/cDP30Qj86d0xy8kqM496kGvAEAi7vdxV6humIa
bJxBinOwqdf2E+x5tY21ICO4M6ryGAM=
=BMgN
-----END PGP SIGNATURE-----

--1rtl0v8jEUL2U2jk--
