Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382799;
	b=KleKSyKYbRzNzCBTBWJl5lFGyRoWxYtw9EDbm3xx5EqThvIHA/hEOKAitLNaT/tfEYOb
	 78O+2lG53sHcF62Jkl3EfZRIfKVUun8oTU602vBPreyyUuZ6UjEAFCnW3C+7veTxmBzWV
	 FFpMzIcHcCCBDd6CC03/80TUTuPNfBA7tEnYces0yfefWwUf1zIEtypj1KbCIVUQhN1Up
	 yPw089Yt8xiJ0qJ5TkhJXQI98nEKbIAcFLZA071iJfhBgnWcx2Vj2Zb9amIk+R3kGL19E
	 YWfRXK36KuxA/6h3/DXVrFJqoYovyQ+vxRH8girOikJXZYxEATTK/gZkBJaV3IxF6VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382799;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d9KABnh+sSKMZe1nF+aOPgA9yYIre4H80wDECKGAmBU=;
	b=1ValNzYAABdbuNdle8RtULWdy4Katc0S8uc6PnZ1BGVp+hzrGe9+M0kJEQ19RNemUIAD
	 b7qD21409M7IiTtXP2BQRRTEsmQNDewMqGwNDO5FjI138H0ddjZuFzvCEfFUWHRwse8vM
	 EBA5DnpzAQGShaww7bPajlQjhQVhGfXPdc+Q9mjBuW4rzsmC2cOn/6ahyPAk1gd8KfFI/
	 Je8A6UnxpChUJnueotxJwNqIRWEhoVnve5xZQcYni569rWqZtH4PtPMz3sx15RkZiCI1I
	 m1P/D9XNcrgqhaSvOfvZInU4rxQFYU82+EM5l3Q9Yue1eKNapA3IkxYaq5FIRBEE1Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RtYsM6YF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FB8U+4nQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137D6606A68C
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 11:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 137D6606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RtYsM6YF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FB8U+4nQ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Gwws2913132
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 11:13:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=d9KABnh+sSKMZe1nF+aOPgA9
	yYIre4H80wDECKGAmBU=; b=RtYsM6YFLg1h/gWTyFtb9QSh9BDzdh3FkjBkhv5D
	fggZGq8psWRpOO0p+EeLTilW+kIf3LrQ4Q+fSiP2z/bLyi6U/rbeA3M+y234odo+
	4zRvvTsx9uHv/ktaRjmo3h+vZauhF/IjyTvDg6Hp/a/ypoAuGS7Sabfkq8YPhlc1
	e5mE/nQbkpZUQdA9rj+wPt9n/hCSBSZ0L914PrlASe8Ua7+Jtmu0n6Wcn7kHJnkW
	oJX9h+VzjN5E5z23U5cyQMsWBMiP+nW4LLuYa6Fwq1Ne8Cv/S8TOxzxZyhG5BIWh
	J8hUgyQ/ByMI3/vNOe1ox3W91aj3IbMy0tcn+XGz4G6D2g==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qs1x8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 11:13:15 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f01d5f4d19so177596e0c.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 03:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796382795; x=1796987595; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d9KABnh+sSKMZe1nF+aOPgA9yYIre4H80wDECKGAmBU=;
        b=FB8U+4nQwy59wDdEz1gFKLb8Q1YdeCsV2UxHmoG6ptvWScgL4rBP4wHR3hILlC3IA2
         2x9DohyVi0llcuy8TgsPO5/r15b2POxlPgaSJiO8POuD6TnYhrwKq3rod5qInV6dzf1I
         PDQ3tdbLbdB7/SLZnk6N4mV2sFgq4js9E8vx5VUjbeyJoakCIlAqtAcP4A5eXgig28F8
         vLeUb6SRT2xqc0Hch6LuhnCMDtmPrDsJTYwz6we88E9KxvMBE0l7cZpaJGLf2zwwBy+U
         PHf3XqZpkYyH9hgfYiD796yaPbTvltepwdueMab38aEyrLSH6PoT9PeVKjx6CBXtWsf0
         HnZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382795; x=1796987595;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d9KABnh+sSKMZe1nF+aOPgA9yYIre4H80wDECKGAmBU=;
        b=vngYUYVrRbBg6h7ZQZhhDRh/BVYk11CCgnSo/SlNkRBAneYdPhTnvWMf58ZaT1J8nQ
         vMKQWQYVWpowSzWNnEYIOzxaX5nt4dL9a2fXMekzWHrxbyvzEUbNIYroUAlJX6PZRtW+
         ieCKujEuPMulPkxLmONnyZvbTaNp3R5V8h+BEsImqdMzCHrq47IGaIeA9f2mlrcUVr2/
         Zs2r/bRi9ZVmjCfBmpHsqCp33kPEjuBQRN3HcK6W7BgvwbI7kI8oWBqdDQkacHcp1RNV
         SxTZQuqGs0Le3Z19JxgBEdUfXHCnHTo3HmXCWUj9e+6zyXMA7ZDgrNXLN71ZhI5ntwrS
         Ayaw==
X-Forwarded-Encrypted: i=1; AL+hErFfcq/L7I/QLe78NVpNK0b4755R/PjkVrs5pouiG2cXSWS23pxB2YAGcWIDssArj94ZOfWCG7xZ9BxrS47g@vger.kernel.org
X-Gm-Message-State: APuU4Z91qiqGAkluU0T7sLAJ0BYvfsFPx4BmofnyKkyEyyKUNvZJUgk3
	Rr7GMGxPbiOj0ZYNMXNeiETC+xYmBKK8J5KdtG4oxvhrZaL3ANRrpBnSyLrq4QeNebTcTLZnnlV
	A9+CYgBxQol0Wp1YUicWdUcz0d5GKWSpWIARRZDMHqfISHfy11M2PaPzmNsK/6oTeUDZ1
X-Gm-Gg: AZFdTZf9sd+ZyNr5tC1CeMJ7N1gTlmmoC+Uzr3r+xCVXQhpvfGs4sE++Gk10fcOUDlt
	4Vw7l+5yeKIR3GfqgoJpyj1bpYOilevVOmGiwUtOEiBb1QO6spiwye32f5Ep7J63fX3hgZH5VxX
	j5uJ8SGy+9PzglAjcARn2DMY7QxM2RQ9ljmKo2DiNr7o8UeDNLoyG5uRvWHN7+FSOLotQCPEDJW
	nAwfprgGAGFlExhRS36E6CCjlVhBjtRlZYUHk9eMXiYRibnO/OCle33piIpaslx2WmCvALl3Rrx
	KsiIcyBu9h6GM/vAgTBbm/PQaZC8jt7KskQv39dzI/gBfGpli0bzZUkuXaqc8A/sRUXYDevrMa/
	aKipB+t4GYKlxAQb9tWRHglbszFkVX+SOra+fDPq79T7pXP6zFH7Y2pvq8Lnhqw==
X-Received: by 2002:a05:6102:5804:b0:7c3:9daf:f949 with SMTP id ada2fe7eead31-7daec840391mr1061742137.30.1796382794766;
        Fri, 04 Dec 2026 03:13:14 -0800 (PST)
X-Received: by 2002:a05:6102:5804:b0:7c3:9daf:f949 with SMTP id ada2fe7eead31-7daec840391mr1061723137.30.1796382794171;
        Fri, 04 Dec 2026 03:13:14 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0f6sm3731786f8f.31.2026.12.04.03.13.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:13:13 -0800 (PST)
Date: Fri, 4 Dec 2026 12:13:12 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 5/5] phy: qcom: sgmii-eth: add Nord USXGMII support
Message-ID: <axKgSFQevD4xN8KD@lore-desk>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
 <20261202-nord_ethernet_serdes-v2-5-95bb41a719c7@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="PtBmYlfc1Qj5tQPG"
Content-Disposition: inline
In-Reply-To: <20261202-nord_ethernet_serdes-v2-5-95bb41a719c7@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Ne9zRGD4 c=1 sm=1 tr=0 ts=6b12a04c cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=3_78di-mlck09SHWAuQA:9 a=CjuIK1q_8ugA:10 a=xtwOHe7lAnKXNZCET-kA:9
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX5/TCnJs7QkoI
 IYC/1OLVXpemJ8/5rw59AMHfsAciyqXb1XWE8mWkPcwxQVmBWE1XrGLlJ9j0SiOBwisvyKGuNl7
 AqtP7sqpArjS39dK8jMmt6d9qi5Fkbhq1Oknq6lBvfvzbgC+WOEt4vtGlmu/kIgFg+N4g77neNB
 DnHQnBIlTokFvEsvaTEgRghaclpzTY7Tgr/G892T/wpojZX4mIBnbXxus1vgyrJqbC0JGjkLwyH
 cFsW//bQhtToIKIp8+bgEUHjhRb2aZ5qP7FHR7wljCbYD5x0zISaLUWUjK5yJqOs4YaJMq+QM6V
 ow6uLLBesN52uuEn4mEvsrbEMeFbsoHt0ly5UhpyuuWgxWbV3cLvI2JpYxX/h0VEUIIbcbImPJq
 rbedR7DBS3LOYifXervodzWwjPQnMNRnci40yblXf0X+l6CUvc8Xc7O3+hDL/y+1uXXoV4L4cR/
 ays/sJhekTdJqZ8MgQw==
X-Proofpoint-ORIG-GUID: c7IOPu5vKbh4y9qxfQvjLsIx6Y97PC8L
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXzEF53JK6CSkp
 VvwbI/SUl2FM9CrZunxXNYMX98qewQAjcQhrdgSMtOH/D1sH3v2pt2klBesM6KjiwTzyTqB9BNe
 a8pheiQkuQKtRYfTu5zrkPmq78z8cbQ=
X-Proofpoint-GUID: c7IOPu5vKbh4y9qxfQvjLsIx6Y97PC8L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 phishscore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 malwarescore=0 clxscore=1015 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

--PtBmYlfc1Qj5tQPG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Nord uses a QMP v7 Ethernet SerDes with a different register layout from
> the QMP v5 block on SA8775P. Add its 10.3125 Gbaud programming sequence
> and status offsets to support USXGMII and 10GBASE-R.
>=20
> Provide only the 10G initializer for Nord, so requests for SGMII,
> 1000BASE-X or 2500BASE-X are rejected. The hardware also supports those
> lower-rate interfaces, but their v7 programming sequences are deferred.
> SA8775P retains its v5 initializers and rejects USXGMII and 10GBASE-R.
>=20
> Use USXGMII as Nord's initial interface because the consumer can power
> on the SerDes before selecting a mode. Both supported Nord interfaces
> use the same 10.3125 Gbaud sequence.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  drivers/phy/qualcomm/phy-qcom-qmp-pcs-sgmii.h      |   5 +
>  drivers/phy/qualcomm/phy-qcom-qmp-qserdes-com-v7.h |   2 +
>  .../phy/qualcomm/phy-qcom-qmp-qserdes-txrx-v7.h    |   9 ++
>  drivers/phy/qualcomm/phy-qcom-sgmii-eth.c          | 126 +++++++++++++++=
++++++
>  4 files changed, 142 insertions(+)
>=20
> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcs-sgmii.h b/drivers/phy/=
qualcomm/phy-qcom-qmp-pcs-sgmii.h
> index 4d8c962f5e0f..f5f014b469cf 100644
> --- a/drivers/phy/qualcomm/phy-qcom-qmp-pcs-sgmii.h
> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcs-sgmii.h
> @@ -10,11 +10,16 @@
>  #define QPHY_PCS_POWER_DOWN_CONTROL			0x004
>  #define QPHY_PCS_SW_RESET				0x008
>  #define QPHY_PCS_LINE_RESET_TIME			0x00c
> +#define QPHY_PCS_RETIME_BUFFER_EN			0x018
>  #define QPHY_PCS_TX_LARGE_AMP_DRV_LVL			0x020
> +#define QPHY_PCS_TX_LARGE_AMP_POST_EMP_LVL		0x024
>  #define QPHY_PCS_TX_SMALL_AMP_DRV_LVL			0x028
> +#define QPHY_PCS_TX_SMALL_AMP_POST_EMP_LVL		0x02c
> +#define QPHY_PCS_RX_SIGDET_CTRL2			0x08c
>  #define QPHY_PCS_PCS_READY_STATUS			0x094
>  #define QPHY_PCS_TX_MID_TERM_CTRL1			0x0d8
>  #define QPHY_PCS_TX_MID_TERM_CTRL2			0x0dc
> +#define QPHY_PCS_SGMII_MISC_CTRL7			0x114
>  #define QPHY_PCS_SGMII_MISC_CTRL8			0x118
> =20
>  #endif
> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-qserdes-com-v7.h b/drivers=
/phy/qualcomm/phy-qcom-qmp-qserdes-com-v7.h
> index 7430f4921477..e8b4a26b361a 100644
> --- a/drivers/phy/qualcomm/phy-qcom-qmp-qserdes-com-v7.h
> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-qserdes-com-v7.h
> @@ -58,6 +58,7 @@
>  #define QSERDES_V7_COM_CLK_ENABLE1				0xe0
>  #define QSERDES_V7_COM_SYS_CLK_CTRL				0xe4
>  #define QSERDES_V7_COM_SYSCLK_BUF_ENABLE			0xe8
> +#define QSERDES_V7_COM_PLL_EN					0xec
>  #define QSERDES_V7_COM_PLL_IVCO					0xf4
>  #define QSERDES_V7_COM_PLL_IVCO_MODE1				0xf8
>  #define QSERDES_V7_COM_SYSCLK_EN_SEL				0x110
> @@ -75,6 +76,7 @@
>  #define QSERDES_V7_COM_CMN_MISC_1				0x184
>  #define QSERDES_V7_COM_CMN_MODE					0x188
>  #define QSERDES_V7_COM_PLL_VCO_DC_LEVEL_CTRL			0x198
> +#define QSERDES_V7_COM_BIN_VCOCAL_HSCLK_SEL_1			0x19c
>  #define QSERDES_V7_COM_AUTO_GAIN_ADJ_CTRL_1			0x1a4
>  #define QSERDES_V7_COM_AUTO_GAIN_ADJ_CTRL_2			0x1a8
>  #define QSERDES_V7_COM_AUTO_GAIN_ADJ_CTRL_3			0x1ac
> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-qserdes-txrx-v7.h b/driver=
s/phy/qualcomm/phy-qcom-qmp-qserdes-txrx-v7.h
> index 6ab943ff57ff..e91fb8c03fc7 100644
> --- a/drivers/phy/qualcomm/phy-qcom-qmp-qserdes-txrx-v7.h
> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-qserdes-txrx-v7.h
> @@ -7,9 +7,11 @@
>  #define QCOM_PHY_QMP_QSERDES_TXRX_V7_H_
> =20
>  #define QSERDES_V7_TX_CLKBUF_ENABLE				0x08
> +#define QSERDES_V7_TX_TX_EMP_POST1_LVL				0x0c
>  #define QSERDES_V7_TX_RESET_TSYNC_EN				0x1c
>  #define QSERDES_V7_TX_PRE_STALL_LDO_BOOST_EN			0x20
>  #define QSERDES_V7_TX_TX_BAND					0x24
> +#define QSERDES_V7_TX_SLEW_CNTL					0x28
>  #define QSERDES_V7_TX_INTERFACE_SELECT				0x2c
>  #define QSERDES_V7_TX_RES_CODE_LANE_TX				0x34
>  #define QSERDES_V7_TX_RES_CODE_LANE_RX				0x38
> @@ -35,26 +37,32 @@
>  #define QSERDES_V7_RX_UCDR_FASTLOCK_COUNT_LOW			0x3c
>  #define QSERDES_V7_RX_UCDR_FASTLOCK_COUNT_HIGH			0x40
>  #define QSERDES_V7_RX_UCDR_PI_CONTROLS				0x44
> +#define QSERDES_V7_RX_UCDR_PI_CTRL2				0x48
>  #define QSERDES_V7_RX_UCDR_SB2_THRESH1				0x4c
>  #define QSERDES_V7_RX_UCDR_SB2_THRESH2				0x50
>  #define QSERDES_V7_RX_UCDR_SB2_GAIN1				0x54
>  #define QSERDES_V7_RX_UCDR_SB2_GAIN2				0x58
>  #define QSERDES_V7_RX_AUX_DATA_TCOARSE_TFINE			0x60
> +#define QSERDES_V7_RX_RX_TERM_BW				0x80
>  #define QSERDES_V7_RX_TX_ADAPT_PRE_THRESH1			0xc4
>  #define QSERDES_V7_RX_TX_ADAPT_PRE_THRESH2			0xc8
>  #define QSERDES_V7_RX_TX_ADAPT_POST_THRESH			0xcc
>  #define QSERDES_V7_RX_VGA_CAL_CNTRL1				0xd4
>  #define QSERDES_V7_RX_VGA_CAL_CNTRL2				0xd8
>  #define QSERDES_V7_RX_GM_CAL					0xdc
> +#define QSERDES_V7_RX_RX_EQU_ADAPTOR_CNTRL1			0xe8
>  #define QSERDES_V7_RX_RX_EQU_ADAPTOR_CNTRL2			0xec
>  #define QSERDES_V7_RX_RX_EQU_ADAPTOR_CNTRL3			0xf0
>  #define QSERDES_V7_RX_RX_EQU_ADAPTOR_CNTRL4			0xf4
>  #define QSERDES_V7_RX_RX_IDAC_TSETTLE_LOW			0xf8
>  #define QSERDES_V7_RX_RX_IDAC_TSETTLE_HIGH			0xfc
> +#define QSERDES_V7_RX_RX_IDAC_MEASURE_TIME			0x100
>  #define QSERDES_V7_RX_RX_EQ_OFFSET_ADAPTOR_CNTRL1		0x110
> +#define QSERDES_V7_RX_RX_OFFSET_ADAPTOR_CNTRL2			0x114
>  #define QSERDES_V7_RX_SIGDET_ENABLES				0x118
>  #define QSERDES_V7_RX_SIGDET_CNTRL				0x11c
>  #define QSERDES_V7_RX_SIGDET_DEGLITCH_CNTRL			0x124
> +#define QSERDES_V7_RX_RX_BAND					0x128
>  #define QSERDES_V7_RX_RX_MODE_00_LOW				0x15c
>  #define QSERDES_V7_RX_RX_MODE_00_HIGH				0x160
>  #define QSERDES_V7_RX_RX_MODE_00_HIGH2				0x164
> @@ -75,6 +83,7 @@
>  #define QSERDES_V7_RX_DCC_CTRL1					0x1a8
>  #define QSERDES_V7_RX_VTH_CODE					0x1b0
>  #define QSERDES_V7_RX_SIGDET_CAL_CTRL1				0x1e4
> +#define QSERDES_V7_RX_SIGDET_CAL_CTRL2_AND_CDR_LOCK_EDGE	0x1e8
>  #define QSERDES_V7_RX_SIGDET_CAL_TRIM				0x1f8
> =20
>  #endif
> diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qual=
comm/phy-qcom-sgmii-eth.c
> index 2aa32870dd69..381d024d4b32 100644
> --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
> +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
> @@ -15,7 +15,9 @@
> =20
>  #include "phy-qcom-qmp-pcs-sgmii.h"
>  #include "phy-qcom-qmp-qserdes-com-v5.h"
> +#include "phy-qcom-qmp-qserdes-com-v7.h"
>  #include "phy-qcom-qmp-qserdes-txrx-v5.h"
> +#include "phy-qcom-qmp-qserdes-txrx-v7.h"
> =20
>  #define QSERDES_QMP_PLL					0x0
>  #define QSERDES_RX					0x600
> @@ -39,6 +41,7 @@ struct qcom_dwmac_sgmii_phy_match_data {
>  	phy_interface_t interface;
>  	void (*init_1g)(struct regmap *regmap);
>  	void (*init_2p5g)(struct regmap *regmap);
> +	void (*init_10g)(struct regmap *regmap);
>  	u32 com_c_ready_status;
>  	u32 com_cmn_status;
>  };
> @@ -112,6 +115,11 @@ qcom_dwmac_sgmii_phy_select_init(const struct qcom_d=
wmac_sgmii_phy_match_data *m
>  		/* 3.125 Gbaud */
>  		*init =3D match_data->init_2p5g;
>  		break;
> +	case PHY_INTERFACE_MODE_USXGMII:
> +	case PHY_INTERFACE_MODE_10GBASER:
> +		/* 10.3125 Gbaud */
> +		*init =3D match_data->init_10g;
> +		break;
>  	default:
>  		return -EINVAL;
>  	}
> @@ -295,6 +303,114 @@ static void qcom_dwmac_sgmii_phy_init_v5_2p5g(struc=
t regmap *regmap)
>  	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_PHY_START, 0x01);
>  }
> =20
> +static void qcom_dwmac_sgmii_phy_init_v7_10g(struct regmap *regmap)
> +{
> +	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
> +	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_POWER_DOWN_CONTROL, 0x01);
> +
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_BG_TIMER, 0x0A);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_PLL_IVCO, 0x0F);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_PLL_BIAS_EN_CLK_B=
UFLR_EN, 0x07);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_CLK_ENABLE1, 0x0F=
);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_CP_CTRL_MODE0, 0x=
08);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_PLL_RCTRL_MODE0, =
0x16);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_PLL_CCTRL_MODE0, =
0x36);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_INTEGLOOP_GAIN0_M=
ODE0, 0x1F);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_INTEGLOOP_GAIN1_M=
ODE0, 0x00);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_PLL_EN, 0x03);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_SYSCLK_EN_SEL, 0x=
1A);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_LOCK_CMP1_MODE0, =
0x23);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_LOCK_CMP2_MODE0, =
0x43);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_DEC_START_MODE0, =
0x43);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_DIV_FRAC_START1_M=
ODE0, 0x00);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_DIV_FRAC_START2_M=
ODE0, 0x38);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_DIV_FRAC_START3_M=
ODE0, 0x02);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_VCO_TUNE1_MODE0, =
0xE6);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_VCO_TUNE2_MODE0, =
0x01);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_VCO_TUNE_INITVAL2=
, 0x00);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_HSCLK_SEL_1, 0x00=
);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_HSCLK_HS_SWITCH_S=
EL_1, 0x00);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_PLL_CORE_CLK_DIV_=
MODE0, 0x04);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_CORE_CLK_EN, 0x30=
);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_CMN_CONFIG_1, 0x1=
6);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_BIN_VCOCAL_CMP_CO=
DE1_MODE0, 0xD7);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_BIN_VCOCAL_CMP_CO=
DE2_MODE0, 0x0F);
> +	regmap_write(regmap, QSERDES_QMP_PLL + QSERDES_V7_COM_BIN_VCOCAL_HSCLK_=
SEL_1, 0x11);
> +
> +	regmap_write(regmap, QSERDES_TX + QSERDES_V7_TX_CLKBUF_ENABLE, 0x0D);
> +	regmap_write(regmap, QSERDES_TX + QSERDES_V7_TX_TX_BAND, 0x04);
> +	regmap_write(regmap, QSERDES_TX + QSERDES_V7_TX_SLEW_CNTL, 0x08);
> +	regmap_write(regmap, QSERDES_TX + QSERDES_V7_TX_RES_CODE_LANE_OFFSET_TX=
, 0x09);
> +	regmap_write(regmap, QSERDES_TX + QSERDES_V7_TX_RES_CODE_LANE_OFFSET_RX=
, 0x09);
> +	regmap_write(regmap, QSERDES_TX + QSERDES_V7_TX_LANE_MODE_1, 0xF5);
> +	regmap_write(regmap, QSERDES_TX + QSERDES_V7_TX_LANE_MODE_2, 0x06);
> +	regmap_write(regmap, QSERDES_TX + QSERDES_V7_TX_LANE_MODE_3, 0x3F);
> +	regmap_write(regmap, QSERDES_TX + QSERDES_V7_TX_LANE_MODE_4, 0x3F);
> +	regmap_write(regmap, QSERDES_TX + QSERDES_V7_TX_LANE_MODE_5, 0x5F);
> +	regmap_write(regmap, QSERDES_TX + QSERDES_V7_TX_RCV_DETECT_LVL_2, 0x12);
> +	regmap_write(regmap, QSERDES_TX + QSERDES_V7_TX_TRAN_DRVR_EMP_EN, 0x0F);
> +	regmap_write(regmap, QSERDES_TX + QSERDES_V7_TX_TX_EMP_POST1_LVL, 0x2B);
> +
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_UCDR_FO_GAIN, 0x0D);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_UCDR_SO_GAIN, 0x03);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_UCDR_FASTLOCK_FO_GAIN, =
0x0A);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_UCDR_SO_SATURATION_AND_=
ENABLE, 0x7F);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_UCDR_FASTLOCK_COUNT_LOW=
, 0x00);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_UCDR_FASTLOCK_COUNT_HIG=
H, 0x01);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_UCDR_PI_CONTROLS, 0x81);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_UCDR_PI_CTRL2, 0x81);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_UCDR_SB2_THRESH1, 0x11);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_UCDR_SB2_THRESH2, 0x22);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_TERM_BW, 0x03);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_VGA_CAL_CNTRL2, 0x08);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_GM_CAL, 0x0F);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_EQU_ADAPTOR_CNTRL1, =
0x04);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_EQU_ADAPTOR_CNTRL2, =
0x00);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_EQU_ADAPTOR_CNTRL3, =
0x4A);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_EQU_ADAPTOR_CNTRL4, =
0x5A);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_IDAC_TSETTLE_LOW, 0x=
80);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_IDAC_TSETTLE_HIGH, 0=
x01);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_IDAC_MEASURE_TIME, 0=
x20);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_EQ_OFFSET_ADAPTOR_CN=
TRL1, 0x17);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_OFFSET_ADAPTOR_CNTRL=
2, 0x00);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_SIGDET_CNTRL, 0x0F);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_SIGDET_DEGLITCH_CNTRL, =
0x1E);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_BAND, 0x18);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_MODE_00_LOW, 0x1F);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_MODE_00_HIGH, 0xBF);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_MODE_00_HIGH2, 0xFF);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_MODE_00_HIGH3, 0xDF);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_MODE_00_HIGH4, 0xEF);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_MODE_01_LOW, 0xE5);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_MODE_01_HIGH, 0xC8);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_MODE_01_HIGH2, 0xC8);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_MODE_01_HIGH3, 0x14);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_MODE_01_HIGH4, 0xB6);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_MODE_10_LOW, 0xE0);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_MODE_10_HIGH, 0xC8);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_MODE_10_HIGH2, 0xC8);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_MODE_10_HIGH3, 0x3B);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_RX_MODE_10_HIGH4, 0xB7);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_DCC_CTRL1, 0x0C);
> +
> +	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_LINE_RESET_TIME, 0x00);
> +	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_TX_SMALL_AMP_DRV_LVL, 0x03);
> +	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_TX_LARGE_AMP_DRV_LVL, 0x1A);
> +	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_TX_SMALL_AMP_POST_EMP_LVL, =
0x00);
> +	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_TX_LARGE_AMP_POST_EMP_LVL, =
0x0B);
> +	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_TX_MID_TERM_CTRL1, 0x83);
> +	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_TX_MID_TERM_CTRL2, 0x08);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_SIGDET_CAL_CTRL1, 0x00);
> +	regmap_write(regmap, QSERDES_RX + QSERDES_V7_RX_SIGDET_CAL_CTRL2_AND_CD=
R_LOCK_EDGE, 0x00);
> +	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_RX_SIGDET_CTRL2, 0xCC);
> +	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SGMII_MISC_CTRL7, 0x00);
> +	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SGMII_MISC_CTRL8, 0x14);
> +	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_RETIME_BUFFER_EN, 0x01);
> +	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x00);
> +
> +	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_PHY_START, 0x01);
> +}
> +
>  static int qcom_dwmac_sgmii_phy_calibrate(struct phy *phy)
>  {
>  	struct qcom_dwmac_sgmii_phy_data *data =3D phy_get_drvdata(phy);
> @@ -454,6 +570,13 @@ static int qcom_dwmac_sgmii_phy_probe(struct platfor=
m_device *pdev)
>  	return 0;
>  }
> =20
> +static const struct qcom_dwmac_sgmii_phy_match_data nord_match_data =3D {
> +	.interface =3D PHY_INTERFACE_MODE_USXGMII,
> +	.init_10g =3D qcom_dwmac_sgmii_phy_init_v7_10g,
> +	.com_c_ready_status =3D QSERDES_V7_COM_C_READY_STATUS,
> +	.com_cmn_status =3D QSERDES_V7_COM_CMN_STATUS,
> +};
> +
>  static const struct qcom_dwmac_sgmii_phy_match_data sa8775p_match_data =
=3D {
>  	.interface =3D PHY_INTERFACE_MODE_SGMII,
>  	.init_1g =3D qcom_dwmac_sgmii_phy_init_v5_1g,
> @@ -464,6 +587,9 @@ static const struct qcom_dwmac_sgmii_phy_match_data s=
a8775p_match_data =3D {
> =20
>  static const struct of_device_id qcom_dwmac_sgmii_phy_of_match[] =3D {
>  	{
> +		.compatible =3D "qcom,nord-dwmac-sgmii-phy",
> +		.data =3D &nord_match_data,
> +	}, {
>  		.compatible =3D "qcom,sa8775p-dwmac-sgmii-phy",
>  		.data =3D &sa8775p_match_data,
>  	},
>=20
> --=20
> 2.34.1
>=20

--PtBmYlfc1Qj5tQPG
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxKgSAAKCRA6cBh0uS2t
rNnlAQCKevYAp9tPoA+MUJhDM30wpCAgZCgCQKu7Tv0TjKJZiQEA/2GsYMFRGm2C
hinFRAGv2ZnEGeHp5YNrTy6OsVNHIAE=
=jTD7
-----END PGP SIGNATURE-----

--PtBmYlfc1Qj5tQPG--
