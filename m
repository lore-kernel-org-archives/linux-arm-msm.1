Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585671;
	b=qM1W91jqPaAWZfpPmsZ9EtONb9hwTIU13y1MIazxR4P3mK0D6Lyr8dwgx3Sq7Jk+SeVT
	 4Ag/a3H2IS6WVmjI1qLZwLhlKCtgLV0U59n4SWsTdGOj06EeJXFX08MqEYCPc0qctLebJ
	 2r83Jjz4/a3fyLNkOcEAOoNHL+7/YnX6dSBS2Jz/HgsDmOjz26xRjA0j9h/W8/mRMu7p5
	 s1KnoRlIZZiLyoIlLIHX6JF+UD19bA+OY8veqA9/6g+CIS3/jziS/UYZT6hJpW0bmXtN8
	 G8MQ3j9pOAIaMGWqnu6tzmnRoQuXim9LR+WAN+eXen2KaF7zLqmWrfx03C7MjjhMHFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SSxuOL6oWmQxYA3fG7tQHvSrD+jAx6QsRzzeYF0u2/s=;
	b=vU0fOZeqW3P0j6v5qJZ+qE7IRQIssZn2CPdjkR40lnrpcHxa6vNnfaBzZ58g7V3DDrG2
	 R6K4ejOzxcXWp9OaYrvFKXsAkGkyDYXU9wclXCo7bGJLp6JjaTFbFQ687i6yfzMEw8Hr7
	 bMf5ABEozv3cDQju3iPg3R6EkJWz7H/XruYXh4LSnSA9rCmUTkkmAl8JVXHi0t6zdiRt+
	 9jL2GonNdo85lg9qKVIFckc27iZgj11RkFaQvl/caZnUZx1S07xE8mqpZv3fHuGo2jScr
	 2jXybSA8d5aqpXAiqzZZmKtgUS/ncSAhuxc1DVqDqKjlMaVjXehkufkKxoziQIkxgyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JdfeiJRe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iY50033b;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAAB3606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAAB3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JdfeiJRe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iY50033b
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QNNQ2637393
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:21:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SSxuOL6oWmQxYA3fG7tQHvSr
	D+jAx6QsRzzeYF0u2/s=; b=JdfeiJRewWrcR8FbVjVtU93XEll0LU322YHgO+UM
	6PlX2LwLjKSYZPs2dqzUTtw9F5pBrFKQeaOKKn3DQ+yLGa4iriCgm1cgfq5Tavee
	tzECz9spqQhmyisnUJLdGnzSYSDVJ1Jm6Xp/tdGXgqCc+LG+Udhd3z2UUuTJb86E
	ZIokpnZKbsp6flt3YCg4zr2PZGFfiZdbl4oT/A3GRy06shcitfmpgNUHykhdlhBj
	3mG+vs/uQjl5EMDlkNItqakVx4N5qUI3fprIPoiJIIPLfgxS+fvg7cnRDTNMcBmv
	CnRiu1FTxIq+bGaBit1x5L3Z4HfPmQF8PFf7OPmcfTJWWw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp882v76-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:21:09 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17334f36fso16733965ad.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585669; x=1798190469; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SSxuOL6oWmQxYA3fG7tQHvSrD+jAx6QsRzzeYF0u2/s=;
        b=iY50033boibYrq+QrP0gZjXEoy+RLnkqt78uE3R+zJBBD57Wckmxu+pawgUbX0KXHl
         2pTWvWnwpjZ2GqBj8gpMYWbVAME3GLrCrbPF8mklEvQ7EJOljBxfzQpIjNSACGMNj6lE
         hj9YxIVrDHgHxO+Nc6uZxyH9MwZ4m6oemDVFnnp+khkzobOvBbenAG1CgonwpXAEK2si
         pM6hLmsCYGH0sqUiwqdnmf2aMSXp8icvwYvP0crHoWguiOoDCJ+amZ0qTF1zKw8BLsPU
         WmOMgEQ1YnB9tUTxqDqlHhwN+vAPYaSc222Uka5J6xmxukOg49KmKKQ+oJ2JCnyCnmWK
         XdVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585669; x=1798190469;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SSxuOL6oWmQxYA3fG7tQHvSrD+jAx6QsRzzeYF0u2/s=;
        b=jmjTvWUWo2oyvLGGTRz1QALqQf+ncpMb7WMlso/Fm8273ZNlKQkCtqrr7FoalfhTOo
         uBpWl4haWuMGJKXc2IfVdu+pFTEwh7efXjbiVANMYX/2TQj2XMRGtTL6hEY12WxBga4J
         h7KDk+bxiccNXLngII3TZqteiDWKufRj6GevpJVW6jDR26igA3StjekJfZc2eyra2iqK
         t3S8eWij1JKHLfKZgRJu/jzBrJP/n6epmuwmrWVfCqi80e30Wal+PDPHW7Gey+ozri4A
         UnMuKtbPr9ilbrbDTxb9mg0bbrAp3ijjV2bAmRZAfvB7knM3FGAyi+FmTuNhEMs19xdS
         Zo+w==
X-Forwarded-Encrypted: i=1; AL+hErEKcjozeforcCB6CdO8N41t/ro21nL/7bzFhCrJUV5RSI9iSBz6K41IadZcIp9SOdp2C6SGAX1ZvhLd2akf@vger.kernel.org
X-Gm-Message-State: AB4q+uE7EjyQycpwJRGAY/Wmg12eH7tCkIQ4ipewgafGViT++3w6rsYw
	rBjoBfCpsYOKmFcMjWVHhqZuZC03rWXnyrlcj388E440BQ5QhT97Ynpqrd26gpj9VHlSGlf5HiU
	ejaMbnHHgvXlxoWJSmf9dk9ZVN4jox+rMfOekWF7MEgE+vbxw5+xVDUQ5V6otM881P2qrOM1jkq
	s7
X-Gm-Gg: AZFdTZfpu14MUCTfAUWRu3OqpgTIy6KG0t0yTGiJsFMz/HOyJknrh7J6ePKd8JPk4ZS
	RluAQ85j7b8yk+SSIhGGBzwtDbDOEPOa8Vc7vg/m/9U49kgLJClO0ZtIGVZjwHOc+FDxNjWiYKs
	Oto/aw39EKYpBo1KG0vIsqASeSkx4vNG/QOk6qpTALzIU5t2KKXdnfhA9Doxf9NnLBrftEJgwKW
	mmoHkVc4uFwEcmen7sy7aXPGGb5ynt8HFSJpSp7SGvqT8Igu02lveLqDuZpaaMsAA90YVL57vyQ
	+MzR/hzCCnx/PLs4kCa3cnJXWmNYDQKApiwr2zVXI+V5uU24c9oRHWfV7O0E5ILkOVJ2WWEW61F
	3QdT3LJWGLTnbsdvHmoO+8psJ0gUb9uPuAMYZAG8ljdHE63ChXW4OddanIXmXCEYdOSirjgnypA
	==
X-Received: by 2002:a17:902:ce10:b0:2f5:23f6:4282 with SMTP id d9443c01a7336-2f56b6adf64mr14080605ad.56.1797585668509;
        Fri, 18 Dec 2026 01:21:08 -0800 (PST)
X-Received: by 2002:a17:902:ce10:b0:2f5:23f6:4282 with SMTP id d9443c01a7336-2f56b6adf64mr14080025ad.56.1797585667812;
        Fri, 18 Dec 2026 01:21:07 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52bf8788esm60865475ad.11.2026.12.18.01.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:21:06 -0800 (PST)
Date: Fri, 18 Dec 2026 14:50:55 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, afd@ti.com, andrew@lunn.ch,
        hkallweit1@gmail.com, linux@armlinux.org.uk, richardcochran@gmail.com,
        andersson@kernel.org, konradybcio@kernel.org,
        alexandre.torgue@foss.st.com, peppe.cavallaro@st.com,
        joabreu@synopsys.com, maxime.chevallier@bootlin.com,
        mcoquelin.stm32@gmail.com, lorenzo.bianconi@oss.qualcomm.com,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v5 05/10] net: stmmac: qcom-ethqos: add
 DLL-bypass for PHY-managed RGMII delays
Message-ID: <ayT69+S3yuANx14Q@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-5-ea0221089a80@oss.qualcomm.com>
 <179753000205.3147.3982694006368345416@kernel.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179753000205.3147.3982694006368345416@kernel.org>
X-Proofpoint-ORIG-GUID: 2rS-fhd9VLmOJJM2itBajJ4-gmQlAFvM
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24fb05 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=4AaRwo7DHhY4PtaQh5wA:9 a=CjuIK1q_8ugA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfXzQEIncbKvFMM
 kH6iRGUCd4QAtqnlA3Ip/IxUeZgSFKfjWICBByTQg7XE1H1L8f0g4c5uuJjphb8No8eQqbtuvK7
 X3qAjNLWQ7oLSwn8mbGg4abHF9+XOR8ATX0av+OFYNfnL6QSaw+JaV5c+Hrui31uHiUIELiyktm
 Wr0l9lAbBFcc87fIaAOf1pSssD53xaCTVOZWP+W7ZCmBIHVqTL3QfoUq2pc+e/CzNQv14mT/qR0
 94eUWmuojF+iDlulugUvcFoMb1ezvQRSnYiXybTy6rXuWcjmHosYXXityzLtlF/54bp8s6FuZ6g
 sFmIEf1xGYnvIz4RZhBRC5Gk7FUtBB44BNxSTiv9HZ55a+7lcAWWlWQYwu/gg/h+cwMCSJleMTA
 v/5g96jjCp8Z1EjFCUCo2t6W9ENaFWRQoe4rzyoD/VriUhb/K8thGRxHXX2+8NC7Ldjm2DZHHV9
 fn4Z/EhjEPhG4pumGNg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX2YOfL7rj4IuU
 R/3ADAeT6XUBI1zvazSHHj25fkt9uPzdkNliDBokHSy4p6XedVLXF0zWJ50gPaptZ0hfebYcuUB
 UuZKQ7fneKXocrKV8fQWXSw3AWGKEC8=
X-Proofpoint-GUID: 2rS-fhd9VLmOJJM2itBajJ4-gmQlAFvM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180037

On Thu, Dec 17, 2026 at 05:53:22PM +0000, netdev-bot+sashiko@kernel.org wrote:
> > +static void ethqos_rgmii_id_macro_init(struct qcom_ethqos *ethqos, int speed)
> > +{
> 
> [ ... ]
> 
> > +	rgmii_clrmask(ethqos, RGMII_CONFIG2_TX_CLK_PHASE_SHIFT_EN,
> > +		      RGMII_IO_MACRO_CONFIG2);
> > +
> > +	if (speed == SPEED_1000)
> > +		rgmii_clrmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
> > +	else
> > +		rgmii_setmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
> 
> [Severity: Low]
> 
> RGMII_CONFIG2_RSVD_CONFIG15 is GENMASK(31, 17). At 10/100M this line
> therefore sets all 15 bits of a field the driver names as reserved.
> Does bypass mode really need the whole field set to ones?
> 
> Everywhere else the driver clears this field. ethqos_rgmii_macro_init()
> always calls rgmii_clrmask() on RGMII_CONFIG2_RSVD_CONFIG15. The POR
> tables also use CONFIG2=0x00002060, where bits 31:17 are zero.
> 
> If the programming guide only needs some bits in this range, could they
> get their own names? Another option is to write a documented value with
> FIELD_PREP().
> 
> > +
> > +	if (ethqos->data->rgmii_config_loopback_en)
> > +		rgmii_setmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
> > +	else
> > +		rgmii_clrmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
> > +
> > +	rgmii_setmask(ethqos, RGMII_CONFIG2_RX_PROG_SWAP, RGMII_IO_MACRO_CONFIG2);
> > +}
> > +
> > +static void ethqos_configure_rgmii_id(struct qcom_ethqos *ethqos, int speed)
> > +{
> > +	ethqos_set_func_clk_en(ethqos);
> > +
> > +	/* For rgmii-id mode, the PHY should add the required delays.
> > +	 * Therefore, power down the DLL and program it in bypass mode.
> > +	 * Program the IO_MACRO as per the settings recommended by the
> > +	 * programming guide for bypass mode. This will ensure that the
> > +	 * MAC core doesn't add any additional delays.
> > +	 */
> > +	rgmii_setmask(ethqos, SDCC_DLL_CONFIG_PDN, SDCC_HC_REG_DLL_CONFIG);
> > +	rgmii_setmask(ethqos, SDCC_USR_CTL_DDR_BYPASS, SDCC_USR_CTL);
> > +
> > +	ethqos_rgmii_id_macro_init(ethqos, speed);
> > +}
> > +
> >  static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
> >  				       phy_interface_t interface, int speed,
> >  				       unsigned int mode)
> > @@ -524,6 +589,12 @@ static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
> >  	unsigned int i;
> >  	u32 val;
> >  
> > +	if (ethqos->data->phy_managed_delays &&
> > +	    ethqos->phy_mode == PHY_INTERFACE_MODE_RGMII_ID) {
> > +		ethqos_configure_rgmii_id(ethqos, speed);
> > +		return;
> > +	}
> > +
> >  	dev = &ethqos->pdev->dev;
> >  
> >  	/* Reset to POR values and enable clk */
> 
> [Severity: Medium]
> 
> This early return skips the "Reset to POR values" loop.
> ethqos_configure_rgmii_id() only sets three bits:
> 
>   RGMII_CONFIG_FUNC_CLK_EN
>   SDCC_DLL_CONFIG_PDN
>   SDCC_USR_CTL_DDR_BYPASS
> 
> ethqos_rgmii_id_macro_init() then changes a fixed set of IO_MACRO
> bits. Is it safe to assume the other registers are already in a usable
> state here?
> 
> These fields are never written on this path, so they keep whatever the
> bootloader or a previous kernel (for example via kexec) left:
> 
>   SDCC_HC_REG_DDR_CONFIG: PRG_DLY_EN, PRG_RCLK_DLY, EXT_PRG_RCLK_DLY_EN,
>                           EXT_PRG_RCLK_DLY_CODE
>   SDCC_HC_REG_DLL_CONFIG: DLL_EN, CDR_EN, CDR_EXT_EN, CK_OUT_EN
>   SDCC_HC_REG_DLL_CONFIG2 and SDCC_TEST_CTL
>   RGMII_IO_MACRO_CONFIG: INTF_SEL, MAX_SPD_PRG_2, MAX_SPD_PRG_9, GPIO_CFG
>   RGMII_IO_MACRO_CONFIG2: RGMII_CLK_SEL_CFG, CLK_DIVIDE_SEL
> 
> The commit message says:
> 
>   The retained DLL and DDR delay fields are outside the active timing
>   path while the DLL is powered down and DDR bypass is selected.
> 
> The existing has_emac_ge_3 10/100M sequence suggests otherwise. In
> ethqos_fix_mac_speed_rgmii() it sets BIT(30) in SDCC_USR_CTL, which is
> the same DDR_BYPASS bit:
> 
>     rgmii_writel(ethqos, 0x40010800, SDCC_USR_CTL);
> 
> ethqos_rgmii_macro_init() then still programs the external RCLK delay:
> 
>     rgmii_setmask(ethqos, SDCC_DDR_CONFIG_EXT_PRG_RCLK_DLY_EN,
>                   SDCC_HC_REG_DDR_CONFIG);
> 
> If the EXT RCLK delay stays active under DDR bypass, a leftover
> EXT_PRG_RCLK_DLY_EN would add a MAC RX delay on top of the PHY's
> rgmii-id delay. Is that possible here?
> 
> The has_emac_ge_3 POR tables also use DDR_CONFIG=0x80040800. That means
> PRG_DLY_EN (bit 31) is set at reset, and this path never clears it.
> 
> Later in the series, shikra_data (has_emac_ge_3=true) and qcs615_data
> set phy_managed_delays=true and have no rgmii_por table. So no baseline
> is ever written before this sequence runs.
> 
> Should this path explicitly clear the DDR_CONFIG delay enables, the DLL
> enables and the INTF_SEL and MAX_SPD_PRG fields?
> 

The DLL-bypass programming sequence explicitly programs every register
field required for bypass operation. With the DLL powered down and DDR
bypass selected, the retained DLL/DDR delay state is outside the
active timing path. The remaining untouched fields are not inputs to
the documented bypass sequence, so neither a POR table nor additional
clearing is required.

The RSVD_CONFIG15 value is also part of the prescribed speed-dependent
programming sequence, rather than an arbitrary write to reserved bits.

	Ayaan
