Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527580;
	b=nFU5H6WYFuGFKswexG/WC706jkRomzwGf9XkMnp9KKWp354tUohPtyslox4D89+pvcMu
	 84tHHblT5yrbBg9lySWrcy3QcwRQgn65jHdIvimDY8Y9d2cyRPQlAwDLAwar86J6S33gw
	 0T/nqC7Xqj5NAmCy5upHLBGzj9DBE3OWkSr3ijxqmcmE4rm0sukv9sAsAmrR+IEvnl47X
	 jB08Z2LksFtB7ayOkhZSZdXQowCD52oIC7dzp6BgI3XKJ1B14Kl7GdPrBfedShWY0lPai
	 u4ezMfedr0udjudAXa4n4q4tNNyCVD+YfMMmnRKzEl5E5SkLZICmd4OeMNJXF5u1+jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Vdum7kno89dgrt08OmCeLdmnRmmAyUkJEIpuiBOB7jE=;
	b=ESiTteN4mpM4ZfKTQG5AmIjzAx6/nrnjOJLss89NUWmNReOsLQgDQ4JZt/DnTZT9tg+b
	 zlQqzg8gOUsKr7KvjXQqFAstGZtZGpoKiwBeyX1x/e++86QHEU5m0TMOzn1Y/5udQipiI
	 /h+EwP5XpWJlOc7tUWaFQMwPkqLjKHlsc0xZvZSJT9C0Yld5V4hFBpk3hfOsp6LNn54zv
	 SVleLPHISzWcCwbHrFPvzb1IVYf1iow3WzUTWX5KoDnygjZcaziZVqIV07dkFNf34HfP7
	 9vICmVeekPJgsWygppvlcVYENieQJGHE4I94Ql0/rz+6Q3qdJnEvbup+i7bS8h7KemQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p4gCwN5+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Z2Tpvs/M";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F788606A33A
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F788606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p4gCwN5+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z2Tpvs/M
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8W8v1232719
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:12:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Vdum7kno89dgrt08OmCeLdmn
	RmmAyUkJEIpuiBOB7jE=; b=p4gCwN5+DZ0A53+85qcFA5GzX/sT3PCiQewvZh/y
	YWn+sB47iKJkeJz5ga0wFowSfYo5ELjv8S/TPV4eP7uEKbCKm48myqVvYKwmRW1q
	LhwjyNs0k+DvjTDTd+8Xp0hUc/aegSDbXgb4jD378ldXPWwwWdZi4Du9w9FoMfpF
	y3BxN/koRNEKSC/3zBJ/KaQWxGWIzcdeXcbCJR+5Qc0WHfnn0b3m1VaX3X0QBunM
	MPBrH19t+KGcEWLl1AAv4sdDi8avSXv+JgyjUXZxTcMVjKo1A6Agn1quZCGfaTyk
	nx4a+Zg5yxCJHJGNJv21+oVhySf0PBOikG+AcLYgcChoDw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2tath-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:12:58 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7dd7794a8f0so124583137.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797527578; x=1798132378; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vdum7kno89dgrt08OmCeLdmnRmmAyUkJEIpuiBOB7jE=;
        b=Z2Tpvs/M78sMR0uvUwNmQwvnYR162zRmq6R+ha6wqKL9NqMDcin6ll5X+c876MRB2J
         qZIcbDNNzxKT90n18Ni8h1izqe1sIQ06TYjovT7XysB2wQroANGaft///C6iCqQeZbDK
         bdxYwJalAO+gAzzucDAERXoe9bqJJsvkaWEINLBVvk/f96YWZ/ZCmY44u5gSeXJYb/IC
         Y/04XYFbrk9Kv0oThmjsltUqLh3uZJW/G5rz6cAaXbEz0515LZ5QFxoWHy+erw4IS/t1
         cJNpTKCff7QwiobZF9V6kGVq7iBOh/JkSM12P5dyAc+vaYKqwSAjts8qkvsYnxF74H5G
         7Ldg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527578; x=1798132378;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vdum7kno89dgrt08OmCeLdmnRmmAyUkJEIpuiBOB7jE=;
        b=TRMB9PSJ2yoaKtgdFC4RwmLInfDKJfaJWgaZA+0QTLZksYtc1IqI7j99nbmlRUZZ1l
         3qvC1H2uTIbrm1MnTOWL9Na5TkFPlgS2ACZhbtBmXlmyTp0i2Ul9jeDMy/6LKshCL21Y
         QcYe2aqjccmtbBEqN9yHF7h3KI9TsiuA1vSjBgxQvv7sQhF/l2yQqfcTEmAG3xlQD7MB
         fNzc7n96lpEDb7Vt+ezaJnHQvR6pQkeHh8MGp2U+xz9y/AduXC9DdjLDg4L6CVTInUgn
         esZUpCBXpiqKVDLEG9l12SwQY7XQI3NglMTbIC/ZlnEKj+R2UFdTdX5E6c+uzm2kDgSE
         sNbg==
X-Forwarded-Encrypted: i=1; AL+hErGviM4c8KTiayq0GMHxJ/RfyFYHw7Kv24+gYmoVx6ATXbg/vTdSIiKWQr//RAbAHv67VdAqXuPbR2VlnuOw@vger.kernel.org
X-Gm-Message-State: AB4q+uE2j4NVl6BdjRLBqieKkB9STXrEGkML/CbCb9CL87/MRIaVwGVa
	o5uTw7R9cXd2D95NOVUF5C9dqOe81Dr0hnb5sgQWKNDo66b3GR+Xl6Vn5gLlVQnDB85SkBJtXoC
	/puQBYRfB4K6ndJ31RTKP+twAddMEpOi5Mg+7Cr5JoBl8ltVPMNY+nHTZ+zcPuPixE1q/
X-Gm-Gg: AZFdTZd61nTFv+BQA3mvu+E++imvs31X+6wFRpPpIvp3vN7PmnbOZWF9QyVzpe6mm3L
	r939rJ0bdM6DKlTVnFViwkXMeuNOouNzNy6EGYGom2RTF8Tt4uan8GIiJHz5qxXf5M+2qM7noU3
	JhjGa/uoTmw+p+vxIIYRnWMnpyEiO8tD+hloYkbbd4sw9GFNucty4upWqdBjBnN/w3ZZL261RGn
	/ueaJqeYaJyOkXjSQhzIZ3pfgM5u7yKwx0GQOjX05buAtcJRMYPfXb0GYblrCZYscanvhWGwtsf
	mzgOyPCtOGZlrqyzhHm8DC/YWQdl43+D48rJkZBxTxYVHphZmQWZsfk6WWeNEAI5E+BNUP8LlQT
	BKqX+CZh1F4XIXPlokXi7zgujDEydkSFjMYjWzfQ7R9ExFTCGR7jWs5i6BqBTSikewfVlxNacQ/
	4=
X-Received: by 2002:a05:6102:1481:b0:7a1:f951:664f with SMTP id ada2fe7eead31-7dd6c356fc8mr1381716137.22.1797527577657;
        Thu, 17 Dec 2026 09:12:57 -0800 (PST)
X-Received: by 2002:a05:6102:1481:b0:7a1:f951:664f with SMTP id ada2fe7eead31-7dd6c356fc8mr1381653137.22.1797527577015;
        Thu, 17 Dec 2026 09:12:57 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm242464055e9.11.2026.12.17.09.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:12:56 -0800 (PST)
Date: Thu, 17 Dec 2026 18:12:55 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v5 09/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
Message-ID: <ayQYF-WF9mq2gcs_@lore-qca>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-9-ea0221089a80@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="k67b6VAZddAezzxA"
Content-Disposition: inline
In-Reply-To: <20261214-shikra_ethernet-v5-9-ea0221089a80@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 4D9xhBOsGziWL_Xibd3NP6S1Vu1x5X23
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX1SQOuQGxQ2zc
 ieWIdbK9Ne0Trgj/zHcjIi6236m6RrXV+1iIFjuPuRXvidv1mb7iWfmyxzQjrt2zJoPKMg8YuCQ
 P6YQJyiNu8mpJf8A0RW43WguMVernqI=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b24181a cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=-f9DuFLVxWfUW0TeItQA:9 a=CjuIK1q_8ugA:10 a=G2emDI0Jf_Pwz7Czb5QA:9
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfXwAGnKHkjWwbG
 YC/u8cLtiCqBysW0b8cBaJ0c/Cqvc5y9bJGj8dLmt6Nw9yqhkxvu77ASUpQA3SPFtcHNODMMpOM
 +Z8eD+ebuuZ7HDuL5S3XgwAGvlc8eYtpL7mlmb5oO5Ac8XPTdtP3tKds7tx3iIZRfkzBfRyFJ4e
 IKcwBk6TTySsZ6t8eHBNmSIQpkBhj6DHXk1pOHNgDbYCmurIRORa1WpQwmRoRk6xvD1DOO4Aafq
 i/Tet5CTsGmf9BkdoY2gLDN06ItGES0pAyvFIhsxW2jNJkhhV5NsBkFxEvy7t7WH46TR7Pld6kn
 Neqp0ouZcA516rzygKxFHvYBCIF4GDlVFuYG7hX7otNLOdMtFkTzBC8EvYABtWi4WDNwGaFjTxm
 aLtZ9DfLXx+6uGnlrgmR+NeCd/oKZtHOCCuHP1cErAnayv3ZXft5s0uSwjcLiur43Wv8+C+5tuj
 KRi8pHNeTm/n/f2PJSQ==
X-Proofpoint-GUID: 4D9xhBOsGziWL_Xibd3NP6S1Vu1x5X23
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170068

--k67b6VAZddAezzxA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Shikra integrates two Qualcomm ETHQOS controllers based on the Synopsys
> GMAC IP, similar to previous platforms. Register qcom,shikra-ethqos
> backed by a new shikra_data descriptor that enables the three NOC clocks
> required for DMA memory access (stmmaceth, axi-noc, pcie-tile-axi-noc),
> and the 36-bit DMA address width.
>=20
> Set the NOC clock rates through an OPP table to ensure proper voting of
> the VDD_CX power domain. The stmmac core enables stmmaceth before the
> glue driver applies the OPP vote, both at probe and on resume. The
> glue driver selects the OPP before enabling its link and NOC clocks,
> and releases it after disabling those clocks.
>=20
> Shikra's rgmii-id configuration supplies both TX and RX delays in the
> PHY. Therefore, enable phy_managed_delays to select the DLL-bypass
> sequence. This descriptor supports RGMII_ID; no POR table is needed
> for that bypass operation. Other RGMII modes produce the shared probe
> warning and are not supported by this descriptor.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
> v5: describe the OPP sequence in detail in the commit message and clarify
> the implemented RGMII_ID support to address queries raised by Sashiko.
>=20
> v4: set phy_managed_delays to true for Shikra and reworded the commit
> message to clarify concerns raised by Sashiko.
> ---
>  .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c   | 19 +++++++++++++=
++++++
>  1 file changed, 19 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 1da727fb8c59..0201ba2e3158 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -333,6 +333,24 @@ static const struct ethqos_emac_driver_data emac_v4_=
0_0_scmi_data =3D {
>  	.setup =3D ethqos_scmi_setup,
>  };
> =20
> +static const char * const shikra_noc_clk_names[] =3D {
> +	"stmmaceth",
> +	"axi-noc",
> +	"pcie-tile-axi-noc",
> +	NULL,
> +};
> +
> +static const struct ethqos_emac_driver_data shikra_data =3D {
> +	.dma_addr_width =3D 36,
> +	.has_emac_ge_3 =3D true,
> +	.noc_clk_names =3D shikra_noc_clk_names,
> +	.num_noc_clks =3D ARRAY_SIZE(shikra_noc_clk_names) - 1,
> +	.rgmii_config_loopback_en =3D false,
> +	.phy_managed_delays =3D true,
> +	.dwmac4_addrs =3D &ethqos_dwmac4_addrs,
> +	.setup =3D ethqos_hlos_setup,
> +};
> +
>  static int ethqos_dll_configure(struct qcom_ethqos *ethqos)
>  {
>  	struct device *dev =3D &ethqos->pdev->dev;
> @@ -1109,6 +1127,7 @@ static const struct of_device_id qcom_ethqos_match[=
] =3D {
>  	{ .compatible =3D "qcom,sa8255p-ethqos", .data =3D &emac_v4_0_0_scmi_da=
ta},
>  	{ .compatible =3D "qcom,sa8775p-ethqos", .data =3D &emac_v4_0_0_data},
>  	{ .compatible =3D "qcom,sc8280xp-ethqos", .data =3D &emac_v3_0_0_data},
> +	{ .compatible =3D "qcom,shikra-ethqos", .data =3D &shikra_data},
>  	{ .compatible =3D "qcom,sm8150-ethqos", .data =3D &emac_v2_1_0_data},
>  	{ }
>  };
>=20
> --=20
> 2.34.1
>=20

--k67b6VAZddAezzxA
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayQYFwAKCRA6cBh0uS2t
rERDAPwLy8Wtzs/w5MUPLPY8vYylnUlm9OOzg2hczcqLEXITQwD/RRGRZn4ZPs89
pIKjEa/r7GlbNx5z9cA34CLQDAe51QQ=
=dxgR
-----END PGP SIGNATURE-----

--k67b6VAZddAezzxA--
