Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411312;
	b=qt8okn5rjEftaq85zusf1gHTz0infRP8bHS2pdo+11aFSQs1bvR+plunbNrsVoH8rL7L
	 CwvqZ4KqKtGIgBEN2RBD3X4uBkqiTTOxbGCQDcnNQ84xpSc56J/H6JxajiRnOOomJwrwD
	 pavzMSChW3RC/5U7BjyJ79Bbhxi+wR9AtfRXVpO93JvwxjI0MmVqDSjdfpglhd9LGfOhT
	 k2WwcR2qzj/0eRn+Mn6HPB9zJxc5bvD9jlj5bGM+4TG9pakwkvt4KmZFZfAa/iku+NCJL
	 8Lj1xWG5ghHOFfsu7km2r8RokC/HUKdrA1Rrj/utbP9GgvGqVSuS76Ga/uiODeShpIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wmi3pD4x7fU3L9X/Nwea7oK5Dc8ndYKkKFofp0tzbho=;
	b=Ys+xbF8R9zV4gNUXpttv7L2serAKxdsLeEQR+ynRvGzIGMofc3XtP6mTyPpBi152X2tR
	 ORH8BdzHk3UU8xYynAEMHteiaJFEJ1srH+sLNpuW9QD8H6OFKzZ2gA9d4yDTSzHu/Hi2z
	 bYHnyM53vPBiNUcvcdhzoCTCwbMGn9AxZbGeMn3fqlcms5Xa7XsV3c80fgrRafpF+ukFn
	 HukJAdnPYvBKxVYmUbYwxOgJVZjQLw1Gs2B7TAy33NR2nTazu5zFJ2uVVaznqhdZe+R1g
	 B6oQ5yExBQhe7GKhYhYQ/whsoHBcZ2DhhKz+Z/Wrd484zF6UJwTTTb5Ig/jSrPV2CYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLSl0N14;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I61MfwzY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E30CB606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E30CB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLSl0N14;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I61MfwzY
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BFm33806555
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:55:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=wmi3pD4x7fU3L9X/Nwea7oK5
	Dc8ndYKkKFofp0tzbho=; b=QLSl0N1444xiCzmoeB9793/HsvT8orDkL2E6VrST
	QPwNknE1AvAAHcU/bMUVKKfeF2aMJ2/lvxttvSFWN2vQL302ATkEyGa8oi8LnVib
	Pp6jal+6Di4fauGocDyl2ZezjrzWxt0Qs6aUf1e0Q7BJ4dj28geE/kr7hLzU9WHp
	4HRnF4ZFrlPNASPdxIhvTduWYAzREKlF+0fAzCQ47D4LQRbvQVLshqfxB5wOpCCF
	HQv3AZLqws1gbyY01clUlDKB5VW1Xhji5orTi2s0Th+tH/LiAfsAWpSr5rgXMNvv
	4xHgLm5qsu3vwXNA1xTNoiaDHznUxWA39+BYxeTr/qJ2Sw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1k4v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:55:10 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso1400283b3a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:55:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797411309; x=1798016109; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wmi3pD4x7fU3L9X/Nwea7oK5Dc8ndYKkKFofp0tzbho=;
        b=I61MfwzYc5pmoq6L4RUhoclKiy3PRqfkKAz1GElXZNSRiJ6l/FMtkhqw+hqilEiCJP
         2CfEiFZkJPtnKzSgnecCfRFDIFUFZF9TZJH/Y9N7oVAypA2ClqloM7WgTYiO+2aD28wv
         ukIntKkVE5l4CZYvgvbOxyz5eGGjpBFcotBCRdI6nht3CoLLq1LTWo+vX8SssVQRtnjd
         Xmg/6fcxVdcYTS54E59QhHVdFZPKbebwQa9Szjp7273xsBi5fpTXQoG6+14Bsl1SbDqQ
         SemC/zGmUX/yBWXFzVFN7x4+4mA49otrm2wPDPG90hNGFtqaEOgQA53E5pEyLaqDPKC0
         fHvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411309; x=1798016109;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wmi3pD4x7fU3L9X/Nwea7oK5Dc8ndYKkKFofp0tzbho=;
        b=p9a6gIHTJLZT5jEdERbe3cymPnmCTeOJ5wzJYNRMmh0HRJIOQJVF3/LbaZIAgcWPub
         9dkdqL9jcTkdYS8h46MBTupKYne15dfSMXDgvFOMWqvx+EMKPKTMVAxCSurdeQV8qvD/
         ejsz/FbCf4iN50uYf03amgJqP4JUArpcY6MP9YN44OTyEIfT/F17kfewjR9iVN/TxVnf
         ixIctM5TDVrBp7nT5CHqrJkxXKnGpy4asefdbrdVy+ciJYIfS9sOGVlQQ35XGmp7bqdf
         2+g1mn1HWu7FJe9XnM1LjhRYVLOOwgxCX8JItjS2hHM2qVA8PfkB++0WiC4pwqjnLcAa
         UmYQ==
X-Forwarded-Encrypted: i=1; AL+hErEIw1nnXtjs0t5gs0TKeC/OnH8g9uiHT613VqfW7AFPZYgOpt6WO5Nc5whj0QKUwJh78gdzriUOjxVVSqgN@vger.kernel.org
X-Gm-Message-State: AB4q+uEldSNpfVSQZ9dCzZRcFJkAWwq0grYpViv/RoDee5smnPuJuAT9
	KnNOowaHhy9FDqtEDj1AgNVF9boE3HAjS/EcMvZMGVZC7ynNR6j02Q6EicfCb5vIfXlf/HVc7FP
	osVXBJwHrEqz6NNR/6WN9I0/5omEjiXwAvgG5LdwBca3oVsHtD3GYtuM9jHW3qqtRLQsu
X-Gm-Gg: AZFdTZdnwwS8zOoTx6Pl4IhalvpzvuABUVPfIN4IX72434Esb9WEyIq/guK5p20Ftdx
	t3tROP9DRLUXqmShD58xGsNRnkFKzRRQmbw/Mr4+cCTK/b1otUduCcZTVHsQ9JBHfdsBQiGkRaB
	sAGD3TlfEDECGC/eKsbnYmKCZJq4SJcDsBagDraw/VMKLL08PuwHzuKds45fEGlGuFqS550yqXx
	qCJ49AlEdHFiq/FJhei8Av6SWECm7/jQj9CgtfAFsTx7hBrGdaqBmzqSzSWZKr5V/QoTED4GT27
	vHLWGaeAWXV4MKm9fwPztKHwYlWSMgvGJ2bYJvaY2l23I3EbKN6+Ac7utTCDDiMSSrqOfKwLRPn
	nVCU/NRxPRL29o1vxkkTqicZ2PCppmeoCmKdhyRAUMiCB6LsyLAxBvemZDRBdn1Ew/rqh+ufswA
	==
X-Received: by 2002:a17:90b:390e:b0:3b8:7384:e2c9 with SMTP id 98e67ed59e1d1-3b9461864a5mr1949211a91.54.1797411309323;
        Wed, 16 Dec 2026 00:55:09 -0800 (PST)
X-Received: by 2002:a17:90b:390e:b0:3b8:7384:e2c9 with SMTP id 98e67ed59e1d1-3b9461864a5mr1949177a91.54.1797411308622;
        Wed, 16 Dec 2026 00:55:08 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm8622981a91.17.2026.12.16.00.55.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:55:08 -0800 (PST)
Date: Wed, 16 Dec 2026 14:25:00 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Thomas Karpiniec <tom.karpiniec@outlook.com>
Cc: netdev@vger.kernel.org, Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Choong Yong Liang <yong.liang.choong@linux.intel.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Coia Prant <coiaprant@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: Re: [PATCH net v2 3/3] net: stmmac: qcom-ethqos: enable 2500BASE-X
 in integrated PCS
Message-ID: <ayJR5K6ZlQz1nnXH@oss.qualcomm.com>
References: <SJ2PR11MB8401F5C3A075DE2A0013E063E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
 <SJ2PR11MB84018DBB1F18F07D79DBC5E3E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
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
In-Reply-To: <SJ2PR11MB84018DBB1F18F07D79DBC5E3E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2251ee cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=1501eW_XAQY_k9SjNJ8A:9 a=CjuIK1q_8ugA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: E1ZUz4dv4Nu58ZXiOuNvQcu7uu11pdkn
X-Proofpoint-GUID: E1ZUz4dv4Nu58ZXiOuNvQcu7uu11pdkn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfX1fFI/Ad8J6Gw
 gHyNwZ5dRBPv7lWM1JvM//j+KledwiXJlbuTr/JQEzbQwG7omnsV8oxBW8l+i02epu3y3CAy0y3
 0+E+w5mhdTggZWQBOK7pDQUBpvANMHY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfX9HVXjZdJgOb4
 FBcsSQEWEEY9h4tzwWlyHPQePv3gpfWf5W9CnyUWl4gE747xo+x6Ug5ZAg9jptAOD2Ii3W/RBEG
 APBIsknplCO/zWP1nXpPwmXkwjEdTnka7Sw9yGoxI4t8SWKjYZCbWx3Oq8I4PQY9l6a2GGXgYmg
 qWRVTKD3cNEjx2B0aFbJuAU8rLliXjCT11P64DUmDDsIq1YPZkdQTVJ55RIaN1/x2czAGDVvWKF
 LiBVqvTPUelut+uXrAuiQQERrYqpFB1IxgDVZuvGEYM6u8Om8KlEtc8DCU3B6GEvfjrIyJ2MXi+
 wnR9My+nb6KHnVlXnA5XGQlw+kUjXKoJ84l6rs2QFdIFvyCAmkECh3+a8mNCOiLJj6RC8TM5Mq9
 Xogae64HrhcQ2YUBJ3B84nEkWNcjYiYXqR92SKll2UubBC52OuZtbl9zHi9K9RKfteuGKDE4MnB
 LerYgXw5DzdFH2b8DxA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160035

On Fri, Sep 18, 2026 at 02:50:56PM +1000, Thomas Karpiniec wrote:
> From: Thomas Karpiniec <tom@wendy.sh>
> 
> The Qualcomm ETHQOS SerDes supports SGMII, 1000BASE-X and
> 2500BASE-X. However, the integrated PCS only includes 2500BASE-X in its
> supported interface bitmap when the platform sets
> STMMAC_FLAG_SERDES_SUPPORTS_2500M.
> 
> Set the flag when the optional SerDes is present. This allows stmmac to
> select and configure the integrated PCS for 2500BASE-X and, once its
> interface bitmap is propagated to phylink, preserves both the
> lower-speed SGMII modes and 2500BASE-T.
> 
> Fixes: 61e9be0efbe8 ("net: stmmac: qcom-ethqos: add support for 2.5G BASEX mode")
> Cc: stable@vger.kernel.org # 7.0+
> Assisted-by: LLM sparse
> Signed-off-by: Thomas Karpiniec <tom@wendy.sh>
> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index ac7d6d3e205a..0e07225a70ca 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -786,6 +786,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
>  		plat_dat->host_dma_width = data->dma_addr_width;
>  
>  	if (ethqos->serdes_phy) {
> +		plat_dat->flags |= STMMAC_FLAG_SERDES_SUPPORTS_2500M;
>  		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
>  		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
>  	}

Thanks to Loic for reminding me about this.

For the past couple of weeks, I have done a lot of experiments on the
two Qualcomm designs using an integrated PCS: Lemans EVK (same as
Thomas, with the QCA8081 PHY) and Lemans QCS9100 Ride R3 (with the
AQR115C PHY). As mentioned previously, this series as-is would still
rely on the glue to "fix-up" the PCS. So my experiments revolved around
trying to get rid of that dependency.

The main problem is that the two PHYs handle SGMII in-band AN
differently. Both boards use the default MLO_AN_PHY, under which
phylink passes PHYLINK_PCS_NEG_OUTBAND to the PCS for SGMII.

QCA8081 (Lemans IQ-9075 EVK):
- The PHY driver does not implement inband_caps()/config_inband(), and
  SGMII AN remains enabled on the PHY side.
- The PCS therefore needs ANE=1 for SGMII, whatever neg_mode says. When
  I made ANE follow neg_mode (ANE=0, SGMRAL=1 for outband SGMII), 2.5G
  -> 1G broke: AN_STATUS showed link up, AN never completed and no
  traffic passed. Setting ANE+RAN by devmem restored it immediately.
- 2500BASE-X works with ANE=0. This matches the Sashiko comment on patch
  3: pcs_config() sets ANE for BASE-X without TBI, and the glue clears
  it again at link up.

AQR115C (QCS9100 Ride):
- The PHY driver implements config_inband(), so phylink tells the PHY to
  disable SGMII AN.
- With ANE=1 in the PCS (current behaviour), 1G -> 100M breaks: the PHY
  no longer sends a new control word, so the PCS stays at 1G (PHYIF speed
  125MHz) while the MAC is at 100M. An AN restart in the PCS doesn't
  help. ANE=0 + SGMRAL=1 works - the same setting that breaks the
  QCA8081.
- With managed = "in-band-status" in the Ride DT, phylink keeps SGMII AN
  enabled on the AQR, the PCS keeps ANE=1 and the speed comes from the
  control word. 1G <-> 100M, boot up at 100/1000, link toggle all pass.
  However, two issues remain:
  1)While the copper link is down, the PCS keeps the old link state and
    speed. On every speed change the MAC link first comes up at the old
    speed for ~40ms, until the PHY's new SGMII AN takes it down and back
    up at the correct speed.
  2)On administrative down/up, phylink_mac_initial_config() in
    MLO_AN_INBAND uses pl->link_config, which still holds the last
	resolved interface (sgmii), while the PHY is back at its attach
	interface (2500base-x). config_inband(ENABLE) then enables SGMII AN
	in the AQR's 2.5G system interface config.
- I also uncovered a random downshift problem with this board + PHY
  combo (PHY negotiated at 2.5G but then it downshifts to 1G).

I have a couple of extra patches that could potentially allow us to remove
the glue interaction with PCS entirely, but they are still a WIP:
https://github.com/ayaan-anwar/kernel/commits/qcom_ethqos_integrated_pcs
(disclaimer: commit messages may contain LLM slop.)

In short, I am fine with the current series if we accept that
qcom-ethqos still needs to fix up the PCS configuration after phylink.
It at least resolves an annoying user-facing issue where Lemans EVK
reports support for just 2.5G and doesn't negotiate to lower speeds on
its own.

While this problem is trickier than I had expected, I plan to continue
to work on it and see if we can properly fix it. Happy to get any
inputs from anyone here, since it's entirely possible that I am
overlooking something obvious :).

	Ayaan
