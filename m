Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911108;
	b=oPuD6vegom326a3kY2Y6w6Z1izVE+VLsuk1qdztdTrMXYpKlsJOOzh/dQptXr/LyCqjp
	 bcNhnevmLlQKVBdWhWqH0FE0tfwPxT9pyZjlff+9PbjrTi0F8tCofCLlZdUQENrAAN9pN
	 nqD8framfnbX0CcyNFYfwguzYsowb28l7+D1r4/GIiwHiByefee6gnzdoMNT3cTD84FVp
	 TARkj0Sm48PkYY5FHUteXhHOiRJ3Q2+Me0O5SXueZiEhINWJF/DfGNMAlFzeU31lHK45P
	 /aZcbxggeTuzprVjYENNF5yaJdHZu6VwbT3yjpoZmZ1fB5lTue3SmYezSYlsI2GY+kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911108;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EMWpDpEg1wvcPLfrAUyg2TGjX1WWlzBbunYj8ruciaw=;
	b=yajbBSSY5vWyVjKcYzS8J4qLPqZmjnUZ+sBALo/6Y+8zVSm4oKU2337IW5F37L/m64Nd
	 7OLgLHEO+fDw+0G4M/Ol+cqAmaaQOvbj9/LVqfvzqhauih2/4LC19gxvfTwXu/iEvRjdJ
	 nFP9Itr+WjQF8rXX3xBMoCD7s8x0Q+8abA/OfhmQXP9Q9aXsVDP5X78ix6qkAqElXnUhI
	 0+eP9UBbPuHFwL+QblYvyIqxseBi0moIBXV1KlgglVXSDzXBxKRKfppXe9SBEVCP5kr8v
	 GSuqRB0QxKsIG0DTk2ixxOSXGft5FyTkVVbL972TJ+M4MlHYk964Rt4eZ8yNpEajdYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwXJKHxk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fEsWy+Xu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CAEC606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CAEC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwXJKHxk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fEsWy+Xu
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUhM72509833
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:58:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=EMWpDpEg1wvcPLfrAUyg2TGj
	X1WWlzBbunYj8ruciaw=; b=PwXJKHxkvN+4Uzce13WOsXnhzX18zkmrcYxffq1F
	Ha3fvNRy5Buj7M2Cy98nyvucVNxAGMKthM03UrpjCa1rJBngo7nR/RMLbxOYRGVK
	24gXurrcR+J+x4aLJ4ww8zTE4LPtCfRtL8RJzoJhlRhtpPgf2stkRIgkX+shmJXH
	ynlXS6gYYCcwrDPURen5Ikl2++zOWQ0Cdwab96pKWVPM4GWwWQdNYLnwOIoy+Wi+
	LoVZ8UMbWszRlNB3nPNafUiViPL/KdnlUnKCIc/0sSPbikrIGmybb+4NLyFI4UIe
	1H7eQsNqegrY/ZKiEIVdFYtkkOsMw0d+N8jPMrCbWV4cbg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1eg2ss-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:58:26 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-990aa76e3daso404757241.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796911106; x=1797515906; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EMWpDpEg1wvcPLfrAUyg2TGjX1WWlzBbunYj8ruciaw=;
        b=fEsWy+XuZk1Lk9eMMPI5KiatELQQt9y2zd7x51y1rUAfJOfEz8KveQgqKK7xanBQ/H
         HtcdTK1Da76c7J+TGh8uByByDjMppYazz5/UepgaqBawOC8BE7RO3M7/87vOW9gZ8Xt9
         X4jCJrBtNc3slkrXAOHHeEaYrmmL7lq4WUx8y7o/ZesVROhkztm0Nd7ENNuysiW9xfNp
         WBf9ZhNGYsUcLdsvJjlDefbG8b5hKAyb9DXZVncenjSqGC2CWWeSQiPJsKBe0qKKCw+z
         6JrungzwqSsRnEYSp/LNNFy1aWdeZgscoKt6h+7k327ZRME62z+Vw5MpgrOCA+cHA+rG
         dp1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911106; x=1797515906;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EMWpDpEg1wvcPLfrAUyg2TGjX1WWlzBbunYj8ruciaw=;
        b=cQlf+RGyWsQbgqmqoWZXaiWBZGnSNWUROhsnS7F4GKzZexUAlag0t71H8VizZvrkXN
         NAt6hZHxzdqU/nqpep4KSDgG/DwxkzAE8MLkRzRimOs2WNeZUkOqBjIiYJjpLTYf/Dy1
         cEG67yUAWD4zxNRsfeqYmzSEqNltr/iRAC2QrON0hT6q+C8QAiCJpsLQ9IcTvCL8XRcs
         FeCCii+BruwWAq7FyneDhS0vB7cM0KZl+WxZiibWetqy7v2nKcRucLaFUpMMEiqc+qSU
         LD1OlYzhw8zIFB+wSSbkyeLMyJ1oAXzjmkXXABpB3dxXhtFb4cPfnlJp2SnK3FCp/jmW
         QDPw==
X-Forwarded-Encrypted: i=1; AL+hErFRLiMBVcBUbPp+RKJXD7Q3oGVS1g6I+160PDuwgoKsMhzH1rhAXcFp8ES/GjCqp7wO6rr3vqWgF5uti0kO@vger.kernel.org
X-Gm-Message-State: AB4q+uG8kT/wujHUrG/eBj8PR7Lz8Sphbdl5MQ7zmwvbe1/+80uIHWtu
	1xu0dYvdqvzjUQ0qM4J0xiNQGHbuSxz7v0BzQO/rz6XK9QRLiN4wsZgsdoVcVS/f273PFTCbCO2
	OQbx5VluWgnIcoGrmm1IN2W04xQ7uYWDyGHffjnjC4eFHKNanN/xnvQEfs2QTYnHlN/ou
X-Gm-Gg: AZFdTZdXAhOREi6KQQWtqmWHAgHtxxnMR8QB6xAVXBS4Y+XG8+2Ee3J//1SvApWP3bn
	0xoRhbGnWBiqk1mgW5RKAX1VL1/UG4x1nZueBNTrURh8hc3pUN5GmL+FEn7CSAvsIYvG5ugxB1t
	S6DC200UnMTPcZ4hTEUpejz4egVMfeUakgXgq6a84BXgh5sHNQ/rtEkmYXmr5qBv1fMo9VGBn+q
	g4ZhmjM4oKoQVuTWqSTR9wwr/E/ZUdiErnE5SBLpLhzBLswXbbf3RcWozSL5SWaTJolu9cmsMyR
	aqCEC8sX22jBRoGy+Wk+ywGTJtSSvFj7EF8nwSnxlz9ZK71968/MYFUMN9UTIyNKINNT3P7J6hC
	jPiMhu6pkHoArbgil8ZpLT42iS3dZGKfOmVC2VyzIXiAcBZgpjkAHbmsdiLlUP+c=
X-Received: by 2002:a05:6102:3590:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7db48fd430cmr3053172137.28.1796911105671;
        Thu, 10 Dec 2026 05:58:25 -0800 (PST)
X-Received: by 2002:a05:6102:3590:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7db48fd430cmr3053146137.28.1796911104950;
        Thu, 10 Dec 2026 05:58:24 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm12922186f8f.48.2026.12.10.05.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:58:23 -0800 (PST)
Date: Thu, 10 Dec 2026 14:58:23 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v3 3/5] phy: qcom: sgmii-eth: select init functions
 through match data
Message-ID: <axqv_0fQC5YgAszJ@lore-desk>
References: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
 <20261210-nord_ethernet_serdes-v3-3-ea7a25e2b89a@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="GNmxnQP3IKKlpTMj"
Content-Disposition: inline
In-Reply-To: <20261210-nord_ethernet_serdes-v3-3-ea7a25e2b89a@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1ab002 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=VBCbZAzkzsF2P-3qgzAA:9 a=CjuIK1q_8ugA:10 a=r_lcX_EY-ydctIWMi8sA:9
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX6djaZcyU7ZIZ
 kyIvyXJ2b8d4uu+bAuVL/J7cdOQGAOckoeYL6vZ0vbVVaOvsL+rBgjZWE5vxZHfUVTbhCYIlRJT
 B2t+0b36csUVPsq0T/mqqODsTu2dS9o=
X-Proofpoint-ORIG-GUID: maScT3csyk-V7p-uJUFH7-hfkouy6ttJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX4LcthEKuDdI3
 FnQ1wzFBRpxUFzSecXfdqOevEdFxJp/SBf9m/M/rkdA5CGKULLNKjgXULhNnjilFndDaWiwjJvp
 SYts/JWKsHdxV+oeUEX8RMXaqEaOlil14NW9oxVw5Qs+rLkz1qC5amaj7gpO7Cd25QLzoVq5d9a
 G1rsWcx4Q4H7YRdSO8LLF1OotI/jHyBG8PJX5rtK7UQLVJ+wdiTkc1ThY6QVU8ZUij3btL0Sdaa
 5Z8AHghqkoOMlESt1PO6Loh48PtPygSNvgkbF4FR+r6AfGMlD8B0baVqsplyFvqypngo+WLYpBS
 53UeQBarFrK8wD+chYn7yzYryoJtQSdY4LAQlX11lIdy2FqYzRmsRqPJpuJROF8UuyxI+Es3vu6
 Xl9XuqhTgh7ZbreeUg1C3O7Vxo+vV+imJHwyt22QMXR30b2HjtQz/z9fV9N1uALNog3bfXgYkuR
 WfPOVFA1XImX1tpOtgQ==
X-Proofpoint-GUID: maScT3csyk-V7p-uJUFH7-hfkouy6ttJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100055

--GNmxnQP3IKKlpTMj
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Mohd,

just a nit inline. Addressing it:

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> The current initialization sequences use QMP v5 registers. Adding
> support for a new SerDes generation requires selecting its sequences by
> the compatible.
>=20
> Store the initial interface and per-rate initializer callbacks in match
> data. Check callback availability during validation. Select and invoke
> the matching initializer in a helper used by calibration, rejecting modes
> without an initializer before accessing registers. This also protects
> calibration invoked directly or through power-on.
>=20
> Populate the existing SGMII/1000BASE-X and 2500BASE-X initializers for
> SA8775P and retain SGMII as its initial interface. Register programming
> and readiness checks are unchanged.
>=20
> Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
> v3: Directly call the matched init function instead of returning the
> function pointer; and just use the presence of matched init functions to
> validate the current submode.
> ---
>  drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 87 +++++++++++++++++++++++--=
------
>  1 file changed, 66 insertions(+), 21 deletions(-)
>=20
> diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qual=
comm/phy-qcom-sgmii-eth.c
> index 196e9f057387..ca63e0f5e2ef 100644
> --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
> +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
> @@ -34,13 +34,48 @@ static const struct regulator_bulk_data qcom_dwmac_sg=
mii_phy_vregs[] =3D {
> =20
>  #define QCOM_SGMII_NUM_SUPPLIES		ARRAY_SIZE(qcom_dwmac_sgmii_phy_vregs)
> =20
> +struct qcom_dwmac_sgmii_phy_match_data {
> +	/* Initial interface used before the consumer selects a mode. */
> +	phy_interface_t interface;
> +	void (*init_1g)(struct regmap *regmap);
> +	void (*init_2p5g)(struct regmap *regmap);
> +};
> +
>  struct qcom_dwmac_sgmii_phy_data {
> +	const struct qcom_dwmac_sgmii_phy_match_data *match_data;
>  	struct regulator_bulk_data *vregs;
>  	struct regmap *regmap;
>  	struct clk *refclk;
>  	phy_interface_t interface;
>  };
> =20
> +static int qcom_dwmac_sgmii_phy_init(struct qcom_dwmac_sgmii_phy_data *d=
ata)
> +{
> +	const struct qcom_dwmac_sgmii_phy_match_data *match_data =3D data->matc=
h_data;
> +	void (*init)(struct regmap *regmap);
> +
> +	switch (data->interface) {
> +	case PHY_INTERFACE_MODE_SGMII:
> +	case PHY_INTERFACE_MODE_1000BASEX:
> +		/* 1.25 Gbaud */
> +		init =3D match_data->init_1g;

nit: I guess is more readable to just do:

		if (!match_data->init_1g)
			return -EINVAL;

		match_data->init_1g(data->regmap);

> +		break;
> +	case PHY_INTERFACE_MODE_2500BASEX:
> +		/* 3.125 Gbaud */
> +		init =3D match_data->init_2p5g;

ditto.

> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	if (!init)
> +		return -EINVAL;
> +
> +	init(data->regmap);
> +
> +	return 0;
> +}
> +
>  static void qcom_dwmac_sgmii_phy_init_v5_1g(struct regmap *regmap)
>  {
>  	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
> @@ -231,20 +266,11 @@ static int qcom_dwmac_sgmii_phy_calibrate(struct ph=
y *phy)
>  {
>  	struct qcom_dwmac_sgmii_phy_data *data =3D phy_get_drvdata(phy);
>  	struct device *dev =3D phy->dev.parent;
> +	int ret;
> =20
> -	switch (data->interface) {
> -	case PHY_INTERFACE_MODE_SGMII:
> -	case PHY_INTERFACE_MODE_1000BASEX:
> -		/* 1.25Gbps mode */
> -		qcom_dwmac_sgmii_phy_init_v5_1g(data->regmap);
> -		break;
> -	case PHY_INTERFACE_MODE_2500BASEX:
> -		/* 3.125Gbps mode */
> -		qcom_dwmac_sgmii_phy_init_v5_2p5g(data->regmap);
> -		break;
> -	default:
> -		return -EINVAL;
> -	}
> +	ret =3D qcom_dwmac_sgmii_phy_init(data);
> +	if (ret)
> +		return ret;
> =20
>  	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
>  					     QSERDES_QMP_PLL + QSERDES_V5_COM_C_READY_STATUS,
> @@ -325,15 +351,21 @@ static int qcom_dwmac_sgmii_phy_validate(struct phy=
 *phy, enum phy_mode mode,
>  					 int submode,
>  					 union phy_configure_opts *opts)
>  {
> +	struct qcom_dwmac_sgmii_phy_data *data =3D phy_get_drvdata(phy);
> +	const struct qcom_dwmac_sgmii_phy_match_data *match_data =3D data->matc=
h_data;
> +
>  	if (mode !=3D PHY_MODE_ETHERNET)
>  		return -EINVAL;
> =20
> -	if (submode =3D=3D PHY_INTERFACE_MODE_SGMII ||
> -	    submode =3D=3D PHY_INTERFACE_MODE_1000BASEX ||
> -	    submode =3D=3D PHY_INTERFACE_MODE_2500BASEX)
> -		return 0;
> -
> -	return -EINVAL;
> +	switch (submode) {
> +	case PHY_INTERFACE_MODE_SGMII:
> +	case PHY_INTERFACE_MODE_1000BASEX:
> +		return match_data->init_1g ? 0 : -EINVAL;
> +	case PHY_INTERFACE_MODE_2500BASEX:
> +		return match_data->init_2p5g ? 0 : -EINVAL;
> +	default:
> +		return -EINVAL;
> +	}
>  }
> =20
>  static int qcom_dwmac_sgmii_phy_set_mode(struct phy *phy, enum phy_mode =
mode,
> @@ -385,7 +417,11 @@ static int qcom_dwmac_sgmii_phy_probe(struct platfor=
m_device *pdev)
>  	if (!data)
>  		return -ENOMEM;
> =20
> -	data->interface =3D PHY_INTERFACE_MODE_SGMII;
> +	data->match_data =3D device_get_match_data(dev);
> +	if (!data->match_data)
> +		return -EINVAL;
> +
> +	data->interface =3D data->match_data->interface;
> =20
>  	base =3D devm_platform_ioremap_resource(pdev, 0);
>  	if (IS_ERR(base))
> @@ -419,8 +455,17 @@ static int qcom_dwmac_sgmii_phy_probe(struct platfor=
m_device *pdev)
>  	return 0;
>  }
> =20
> +static const struct qcom_dwmac_sgmii_phy_match_data sa8775p_match_data =
=3D {
> +	.interface =3D PHY_INTERFACE_MODE_SGMII,
> +	.init_1g =3D qcom_dwmac_sgmii_phy_init_v5_1g,
> +	.init_2p5g =3D qcom_dwmac_sgmii_phy_init_v5_2p5g,
> +};
> +
>  static const struct of_device_id qcom_dwmac_sgmii_phy_of_match[] =3D {
> -	{ .compatible =3D "qcom,sa8775p-dwmac-sgmii-phy" },
> +	{
> +		.compatible =3D "qcom,sa8775p-dwmac-sgmii-phy",
> +		.data =3D &sa8775p_match_data,
> +	},
>  	{ },
>  };
>  MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_of_match);
>=20
> --=20
> 2.34.1
>=20

--GNmxnQP3IKKlpTMj
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxqv/wAKCRA6cBh0uS2t
rLe+AP9sL+xej8FRYOfz1m+DJDd74MUHEzStJBoWFRAkl3mzlgD6AzXjPWSu/S7s
5Tc0QZbwdWtydBOZ76bxUWLl9zRregk=
=bW4l
-----END PGP SIGNATURE-----

--GNmxnQP3IKKlpTMj--
