Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382619;
	b=WeV8Vwvcc53czFALLrEeGQ28IODAkeLxMrKXh8we/Wvuq9KKux3a7z8kdlN1LZbjPSvv
	 pe9JHqOXN3vxsESORaMORKtnrPY6Aoq/d8IaBJZrWHzoX7mCnKkgMTas0pcwwA79FE/ll
	 uEAn84NyYoYoPmrgFNOvMHB3l0DvGsUysQ3t5syN2vOshiOebMlgyI90gpvKDTqU7A9kS
	 aVAJIGr3YgAwZ3IEwplOK5H3/4UO2n93m6NfgTvdu9RylH1O6VTUwy0lTS00REgXK69Zp
	 oe9VbO66+vCSk6gYDppboQvRXBMJpXwIoQIlPyHJiCfblPtXlY/1Q720+RaRNVoarig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=42fY1oAmz3XHHQY7zW4S2mtoSW8+eoF98WXSmWBz7NQ=;
	b=QFl0TZDaqqsMZ/DIxaSB0B7Vup/cCoSqWcGplF0vMgdkW8Zg1Z+aOtvZV5kSJBNIHBOL
	 QsEQmbucw3YcjnhjwyrUlzfYQ+zEw6XbsChb9Kq8hZrUutGUvlYJrxNMWbTs2kGxgEGch
	 iU1WNkjNKKpn/uKxcKqtwfoWb5957fBWWE9k4qADiYekPmbgCDxBUZq/svnx1k5ra+PDZ
	 dnJN5niYDqdjQ3GyazKwSPJPGqJsHNARxnd0JmkhvSv2sDDyWI0bS8SB+wbsJXZwYvEwE
	 emzN7XzvtZqjEa9ShXEmHiDy87LdlqjCbmwfAHylPSRr13iyKsiwbf7NZeZd8xwCpCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dyS7ndTU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QU4VdMES;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4414E606A322
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 11:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4414E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dyS7ndTU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QU4VdMES
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45HKtf2077134
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 11:10:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=42fY1oAmz3XHHQY7zW4S2mto
	SW8+eoF98WXSmWBz7NQ=; b=dyS7ndTU9Lb3Nb12/gbOqdjtDMehfe7HSHQjvwsW
	SYVT4yWJ96LcBnnHX1kY5Mz7POChp6WvzdhuGozbtB2JmE5D1cpXB8LmnD3IaEjq
	zETp3dou6mSpXurzA/9mpe+B5PktqJLM5/DlU5QAL4ER//jds2E2KrX+iWgFKJRJ
	H8LEKr8ovNFgAoNtVjN+XWLnMvBOIubn8qF+/58v9nUWmCI8Hb1MikRVWq2a0n39
	pnwhT7T+JD3XhvidIBzvqyS1DvwJ9c8k3ppr+xlIh1dsPCSg95LeUEswGhEnf3Fr
	+z7UDWfv/8kPwy4kZeD5Wg1LPXrHehVTIfpBn9ruyXQH3w==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qh2hp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 11:10:18 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2e2cd9c85so702425137.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 03:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796382617; x=1796987417; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=42fY1oAmz3XHHQY7zW4S2mtoSW8+eoF98WXSmWBz7NQ=;
        b=QU4VdMESI7xzRyeJpR9S6iitPssiXoqpphC98RjFm6d9C6zSyKUaVn94BRFqjd3lzI
         +Qjvtna+EpWOAwMfk7ZlEdpepq3aLoIdEIQK8MSfdYjSphY4N/5kUnhKyJJAW26m3vDn
         XgkTq3klZ5LVq1iOTcOi4iL758OGOaYvEXG+ByIm0GRoQahUBKkBuz2H+OGQrOkubdIA
         Iz4jX5MkyIYkKacQVD99YheDIz/zu0AHENpCUDDYRwvgF0ePotlRLxI3byaV3iulTU3g
         jYTp7Jvjw4IUUNzKNEwqD/nzNT1n6bPyZ+4aThju2UNr/dI3AZDeotB7WBoo1LyTpRjx
         FpdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382617; x=1796987417;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=42fY1oAmz3XHHQY7zW4S2mtoSW8+eoF98WXSmWBz7NQ=;
        b=yERVh9gHhxQfgJrBOLw2XP+/Nl8g3LkMPx9MWWhfU9ZrYyMGGPGLQI85BW+sW50z2E
         u4qhlKnZRbSoYAg6FshsLExo7NO+sMpPhxVUa4y6QJdjE5y3DOes8igwzlycuRZgXCnX
         dzhcZ0La2yXJinulPloVn/LlqejzQWDa4o8koc8MXLbtOPb7Y47WziWxXH4+MnSfxv4W
         5NMKN2dB6nQ3DJy/Tmf/xep2gYHiEXTwFGnqL2jOWugqOGimsQM39ZMeTvwPWAnss/J7
         R6KkqKUohJypI1TlHhAXULpXR9ASoibbJBllTa0nmhl/uw4lL1MEJwAA56/G/H9ecH61
         fIWQ==
X-Forwarded-Encrypted: i=1; AL+hErE6pBJZEq4Xlndlwk85pHwmeZOH607o30VkJBY1AcpIA9V448FNtBTb5/wPhQEI24nuz9fupaIaP4I0Ss3g@vger.kernel.org
X-Gm-Message-State: APuU4Z9/vhgbg1JighWAHtthPvsjWFbAllkOaT51FjD0o5MtrliPkWXK
	6jLPnnjhEQb6/9QOiu0d1fE63PfM3+7QAZJ7OI9MfOmgEozG26+qMtGAk16oXmZ6v1Ye+UZbUm4
	/M3qcnjo7t67v5pj0dILAGXFIgefbf0XV0y6pWgZuSjPwfd+MjD7t1pcGLnmNUUKSPNlt
X-Gm-Gg: AZFdTZejo9c2JBWoEwQ/mtaSptyg5JzHmJ1ITYSw3FvMskQElgv0C0Xc6UVPBEznUs8
	w2OCBWAwP2X11ZAFXm2zZV8zBKUn6I9AmmgtavgfZC6hI4rWQPJFuaDgLnR0OqHrTg4zG4IziXO
	TAmd+L1ueiuv63ORL3WMf7+lbhocJ1tlv3t7a7K6opIBvY5Yw/MEjqKoEKZccqHf5o/LuYacQzS
	wr75J4qfz0LX/sSRJEFEkhi1m8m5LrZgpoYs3b2B+A5BfPd01/Dlwpu9kgBk7/qIdHY3yi7dr5x
	kZm5JozH7WHdxNfm0dXkk9TDEth2IZbQgfhqT+urY3fENdJUrz5MVMpl4OgoPuu8CcWlHdesc7Q
	uYyN/EMqUyHc9SScTeV12FYb3VM0ra5yBvV+5vAi/CJk5kYhLk0OGC4pRBcxORQ==
X-Received: by 2002:a05:6102:32d0:b0:7a8:10eb:96ce with SMTP id ada2fe7eead31-7daec54397cmr1101114137.4.1796382617377;
        Fri, 04 Dec 2026 03:10:17 -0800 (PST)
X-Received: by 2002:a05:6102:32d0:b0:7a8:10eb:96ce with SMTP id ada2fe7eead31-7daec54397cmr1101084137.4.1796382616849;
        Fri, 04 Dec 2026 03:10:16 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8e0bsm5000534f8f.38.2026.12.04.03.10.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:10:15 -0800 (PST)
Date: Fri, 4 Dec 2026 12:10:15 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 4/5] phy: qcom: sgmii-eth: parameterize readiness
 register offsets
Message-ID: <axKfl70roiMLaeY1@lore-desk>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
 <20261202-nord_ethernet_serdes-v2-4-95bb41a719c7@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="IDHT15Y5BlYliXgI"
Content-Disposition: inline
In-Reply-To: <20261202-nord_ethernet_serdes-v2-4-95bb41a719c7@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b129f9a cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=3MHTa3xtJbt8UvEQfM0A:9 a=CjuIK1q_8ugA:10 a=kU3m5UFqUzWtPP5fgv4A:9
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXy3AtFaBfYpFT
 WOTlYQvp4zc5QCBBsQ8O+S2P5uIKj+pKoTRWaT9Kba56v/HSeLbaJIyEJW6IcYDmXRZYmOsLEzo
 bubp/o4FOlmWtuDg/2hCI+6cQzOBA0s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX7aip5MpQI67U
 AnO+nX++6lCSlhqIdyazTpHfbgdaKdrDadoGNRxz9D95mVdkZd88SYUkPuhHdTcLEhGH4eNcOUa
 CgrPjZcF07F5i4ZFrmMUBcNSWaUdbAYpAwgxDlZXkMnG8j7g71zkfPJk5Yx9Qe0+sclcXTs0U+V
 0D/7v+KglXe6HgTRXZlCd7Zgjk+no1qSwZoCy9/5oc6LbDYaPHnZn4Z40wfvVcmmBb2pYQ2LHzr
 eNv3CNnyAYxH7nsGbsrID6F9KFtaNyVoCQh/wnjPVw6LgmYy1gvMfVq6OYvf/45XtVIkAGA06z/
 UI14nEnw2qM8fspgWKdl+nZ2acYl0z9geLpt8A9DmVLT5Zqj4QuKDC8Y/Px58iQ2tq+dchc7A60
 pEDO8Nrch4I4M/IMf7z4Srkb77PsKheosvwEuyP+rGw3WU/YHiTbv12/tgsnB908b0PyxmN5l1O
 mqgukvPQ9FsiB6a4B+g==
X-Proofpoint-GUID: 6yElXhfPdZCyQqDewXas1BCZsFZK9lXt
X-Proofpoint-ORIG-GUID: 6yElXhfPdZCyQqDewXas1BCZsFZK9lXt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

--IDHT15Y5BlYliXgI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> QMP v5 and v7 use different offsets for the COM ready and common-status
> registers, while the Ethernet SerDes readiness checks otherwise match.
>=20
> Move the polling sequence into a helper and supply these two offsets
> through match data. Populate the v5 offsets for SA8775P, preserving the
> check order, masks, timeouts and error handling.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 92 +++++++++++++++++--------=
------
>  1 file changed, 52 insertions(+), 40 deletions(-)
>=20
> diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qual=
comm/phy-qcom-sgmii-eth.c
> index 25e49f2b6824..2aa32870dd69 100644
> --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
> +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
> @@ -39,6 +39,8 @@ struct qcom_dwmac_sgmii_phy_match_data {
>  	phy_interface_t interface;
>  	void (*init_1g)(struct regmap *regmap);
>  	void (*init_2p5g)(struct regmap *regmap);
> +	u32 com_c_ready_status;
> +	u32 com_cmn_status;
>  };
> =20
>  struct qcom_dwmac_sgmii_phy_data {
> @@ -49,6 +51,53 @@ struct qcom_dwmac_sgmii_phy_data {
>  	phy_interface_t interface;
>  };
> =20
> +static inline int
> +qcom_dwmac_sgmii_phy_poll_status(struct regmap *regmap, unsigned int reg,
> +				 unsigned int bit)
> +{
> +	unsigned int val;
> +
> +	return regmap_read_poll_timeout(regmap, reg, val,
> +					val & bit, 1500, 750000);
> +}
> +
> +static int qcom_dwmac_sgmii_phy_poll_ready(struct phy *phy)
> +{
> +	struct qcom_dwmac_sgmii_phy_data *data =3D phy_get_drvdata(phy);
> +	const struct qcom_dwmac_sgmii_phy_match_data *match_data =3D data->matc=
h_data;
> +	struct device *dev =3D phy->dev.parent;
> +
> +	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
> +					     QSERDES_QMP_PLL + match_data->com_c_ready_status,
> +					     QSERDES_COM_C_READY)) {
> +		dev_err(dev, "QSERDES_COM_C_READY_STATUS timed-out");
> +		return -ETIMEDOUT;
> +	}
> +
> +	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
> +					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
> +					     QSERDES_PCS_READY)) {
> +		dev_err(dev, "PCS_READY timed-out");
> +		return -ETIMEDOUT;
> +	}
> +
> +	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
> +					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
> +					     QSERDES_PCS_SGMIIPHY_READY)) {
> +		dev_err(dev, "SGMIIPHY_READY timed-out");
> +		return -ETIMEDOUT;
> +	}
> +
> +	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
> +					     QSERDES_QMP_PLL + match_data->com_cmn_status,
> +					     QSERDES_COM_C_PLL_LOCKED)) {
> +		dev_err(dev, "PLL Lock Status timed-out");
> +		return -ETIMEDOUT;
> +	}
> +
> +	return 0;
> +}
> +
>  static int
>  qcom_dwmac_sgmii_phy_select_init(const struct qcom_dwmac_sgmii_phy_match=
_data *match_data,
>  				 int submode, void (**init)(struct regmap *regmap))
> @@ -246,20 +295,9 @@ static void qcom_dwmac_sgmii_phy_init_v5_2p5g(struct=
 regmap *regmap)
>  	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_PHY_START, 0x01);
>  }
> =20
> -static inline int
> -qcom_dwmac_sgmii_phy_poll_status(struct regmap *regmap, unsigned int reg,
> -				 unsigned int bit)
> -{
> -	unsigned int val;
> -
> -	return regmap_read_poll_timeout(regmap, reg, val,
> -					val & bit, 1500, 750000);
> -}
> -
>  static int qcom_dwmac_sgmii_phy_calibrate(struct phy *phy)
>  {
>  	struct qcom_dwmac_sgmii_phy_data *data =3D phy_get_drvdata(phy);
> -	struct device *dev =3D phy->dev.parent;
>  	void (*init)(struct regmap *regmap);
>  	int ret;
> =20
> @@ -269,35 +307,7 @@ static int qcom_dwmac_sgmii_phy_calibrate(struct phy=
 *phy)
> =20
>  	init(data->regmap);
> =20
> -	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
> -					     QSERDES_QMP_PLL + QSERDES_V5_COM_C_READY_STATUS,
> -					     QSERDES_COM_C_READY)) {
> -		dev_err(dev, "QSERDES_COM_C_READY_STATUS timed-out");
> -		return -ETIMEDOUT;
> -	}
> -
> -	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
> -					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
> -					     QSERDES_PCS_READY)) {
> -		dev_err(dev, "PCS_READY timed-out");
> -		return -ETIMEDOUT;
> -	}
> -
> -	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
> -					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
> -					     QSERDES_PCS_SGMIIPHY_READY)) {
> -		dev_err(dev, "SGMIIPHY_READY timed-out");
> -		return -ETIMEDOUT;
> -	}
> -
> -	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
> -					     QSERDES_QMP_PLL + QSERDES_V5_COM_CMN_STATUS,
> -					     QSERDES_COM_C_PLL_LOCKED)) {
> -		dev_err(dev, "PLL Lock Status timed-out");
> -		return -ETIMEDOUT;
> -	}
> -
> -	return 0;
> +	return qcom_dwmac_sgmii_phy_poll_ready(phy);
>  }
> =20
>  static int qcom_dwmac_sgmii_phy_power_on(struct phy *phy)
> @@ -448,6 +458,8 @@ static const struct qcom_dwmac_sgmii_phy_match_data s=
a8775p_match_data =3D {
>  	.interface =3D PHY_INTERFACE_MODE_SGMII,
>  	.init_1g =3D qcom_dwmac_sgmii_phy_init_v5_1g,
>  	.init_2p5g =3D qcom_dwmac_sgmii_phy_init_v5_2p5g,
> +	.com_c_ready_status =3D QSERDES_V5_COM_C_READY_STATUS,
> +	.com_cmn_status =3D QSERDES_V5_COM_CMN_STATUS,
>  };
> =20
>  static const struct of_device_id qcom_dwmac_sgmii_phy_of_match[] =3D {
>=20
> --=20
> 2.34.1
>=20

--IDHT15Y5BlYliXgI
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxKflwAKCRA6cBh0uS2t
rLXKAQDmAKlwwfGWeuBZMUlZFVOvNMO4t1mkTYMeV0+y9emS9QD9HgHxaIDVrswi
+up1XyHRFIhVjK8hG+0HUBhpwYlodgA=
=cZ+4
-----END PGP SIGNATURE-----

--IDHT15Y5BlYliXgI--
