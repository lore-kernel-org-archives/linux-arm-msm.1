Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586049;
	b=btaN3MFHllWZbJItN8Tnetyn7UxbsS3sYI4ThXgvfx72yAjR9faxtdJ36WpR2SrtF6w9
	 Yh7SfGmBBzikGiiwt5QwZqnM3vOydm53jtVW8z3wIh2pXHk2ZWnSp9owalF3FCw7KDsZE
	 YAHm/Zg7Qn4QU3KcXM83r+s1Qev5yuAFS+XdZ9AAYch7QwW5NhAwtIiKUkzo3CHE+dWls
	 vdjLao8tANXC1xILaCdTnPWj4/5eYqCIYGse/i/eMUaBx7dGGlzytHRJCVY6jk3XIqJr3
	 zih3SfY2ct7dWXmV0Ki4fR2Y7cTWZqBVT1AVWmn1ZbDTJlJcCc61U9a6Fd9tLXLS/8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586049;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nJWvx5+U9G/F57wcQYd9Tw0M25ye8L8OsqbtYSrA8Y8=;
	b=ZRVKS5kXlCGAY95o9JdHQH+q90sr9e3cqW8dUFI1WXUxnTpUW2PgZF9RKaG2VTgBrPyZ
	 ajzo2CMP1t4ceJ185xl80i997lgTiOLjpiDP1t49DHkPr7OPUT+dsOguro0uW2Z3VnIVF
	 owDBgx+lNOKVz4hz/pXdwbnslfMZ89mrGIzokJpGv898rsbcSCVEFkMypQ+un2VLw3PE6
	 hb7VAEFt24/rMegHTBElTanhwvSp5lajSZ0m1g9X9YaHzGACA+4/BKevgm2CfPi58jjYC
	 ab1Q7iIMIreJ5wKaHDXH/if63FYqgotsYQ+nBFWevIBS5oYgDV7DjkVyBW6yt+Yg1Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RSWq3nXI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HkL9p0iy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C280606A338
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C280606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RSWq3nXI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HkL9p0iy
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QEpl1472606
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:27:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nJWvx5+U9G/F57wcQYd9Tw0M25ye8L8OsqbtYSrA8Y8=; b=RSWq3nXIEyxRCRx0
	wjeUfAoZQcIyyq7AzqGmtzf71Rpgmt8MAoiL0DRGcnOO48EqkZKaPNNagzli0DfB
	yG6mBrddVSE1esd/D0ALz+u1cM+hyLxV7tPSle0yaZIJqNMC/4cuaFt1Ngdawp2Q
	swGx95H4dHDSNSCHOJ6M+1Jle+g0Vhn5ylVsSEfK4GKvOjUS8FePcIg6WNc5CEUP
	6KNvMFZKkmkGjpMjkjpsLzLwZdh/LfK+6IxqKY62H909XCwAbriq65WSb8+djDgt
	LPxIBNufRS7ufReCIaRAnAAW8hByLcM81UCcGEDwl91EbbShbEy2vYj1+ZI9uefn
	aPWpHw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59k0c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:27:28 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce412136b8dso12772a12.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797586048; x=1798190848; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nJWvx5+U9G/F57wcQYd9Tw0M25ye8L8OsqbtYSrA8Y8=;
        b=HkL9p0iyjP/wdlUlFOH0WfDOFdpog3KdFmgPRbT2ziwr9zeJwK08cK4ee5LZaidZZL
         9kgLDYqiabpUBwLq0TbHqLUVSd3vgudDqWjjfVcZwZIxKA6fkF+mYbZf1rzyWSXDmG4C
         YH70pjNqeKhyBuRUjkVjUHB2SnGQe9sNzF66a72x6GOf2ysQwtaPxT6e5FTbQXlTgF5T
         1imxSinDdR6HY4NGvCDwY6BmiZE3Zbs8t3RwxdVsvWiau11UZTR01tDjo3M/a3eojMF0
         DTbHUd0Nk9yxoUkt47LyJYoJzn3nVc+Nf96A0CRKP4ZjvQvbDY8x6zEWzx4RQ+w5GRdo
         HKjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586048; x=1798190848;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nJWvx5+U9G/F57wcQYd9Tw0M25ye8L8OsqbtYSrA8Y8=;
        b=LSDsCZhSU+nr3bFHvpemJDkgQRsfpwEkUndfnRbqtWimJnyMYU/7oUJv73tOeOFmrQ
         qoZeyf7iLITgcnkGcmk8ffizVTxbmJWYEAI+DdL7gdDNys9xH1S2LyeqV5Dk+njl0dIS
         dv2yhkkAss+w9OgwyDuKaNY08XpkUUEThtt+9S7S5D0pdWwXmNbC4VQd0eZ4jvZZO0iI
         T/+Rln3ZdbQ2OXImOblikIt/cncb/To8x03hgG415SeD3hrXIcbwhPWKTs+k1JBRf8L0
         QebpINyYnH7grqWbou5p36KZQpMiUKU6fAZFkd86BizXdsIiLEJ+sWnbpFlHo9k2/GyR
         1tMA==
X-Forwarded-Encrypted: i=1; AL+hErHo9Pd8TCfLOwDGRJcl6nq4xqKXVWrKX/d5IfhcFrMGzPJFrNqbOqyjYTg8EDNImn3TiTsmEdW7koaaZZLq@vger.kernel.org
X-Gm-Message-State: AB4q+uGaJdTtb6q0uDM2vFYxBZDiKvjsdfCRQqmzxGpYToDCx/t/RtS3
	nfw99+VUUxIELg7zokiBVfbdxccBr+nVRtJ0+hphxS+DTv6+chuBY1ZRAxFzof5NPlK8CCuazHW
	LsuW9OOHodpnkpqz1cv+ZT5ZZr1BuJkvTRL1HVkTeTmwfbUjUhYgye88xERbSfwGzqGEg
X-Gm-Gg: AZFdTZdYnY2ScFTel3yM8AC698i8qixDHmlhljxmkDA4yvOFqKRHenLZuqltQeM9YSc
	hdCqX2voAsuvKjRLOqDwhYuM4aJwPDXjR0jioGiEI8IJlHN5s1ARV13TmDMgXjAFqUDLzXa2a6H
	aGkVuUWpn0WigHZGn/yMpHYoXhutpJyJex+c4L4cFoeggzKQQRI+ZyyS/lp06Abm7ogCYstMjhx
	dl9TxKFadrL4lemNO3DvsdNjpGPjRKCvZSFforUxXPxxmB7hyzgrnPqRU8sC08zp4LIeo9ZQoab
	vdMQzFQmWskAjTN/+D8ezXqDxpJgxWm6B0TaiBm+BFcM8U18P+/yDK7yKEcrTuT37KMptvIZHg2
	AfmC0iXkw1po7yR0bRbYyR6yiaAF/A7uImXpL4VHNJpGrIvdsDOSLembqoRpgN1JjM94mmkgfJA
	==
X-Received: by 2002:a17:90b:394d:b0:3b4:ab19:ae01 with SMTP id 98e67ed59e1d1-3b98f679451mr1162552a91.21.1797586047374;
        Fri, 18 Dec 2026 01:27:27 -0800 (PST)
X-Received: by 2002:a17:90b:394d:b0:3b4:ab19:ae01 with SMTP id 98e67ed59e1d1-3b98f679451mr1162512a91.21.1797586046621;
        Fri, 18 Dec 2026 01:27:26 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm20431420a91.8.2026.12.18.01.27.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:27:26 -0800 (PST)
Date: Fri, 18 Dec 2026 14:57:16 +0530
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
Subject: Re: [PATCH net-next v5 09/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
Message-ID: <ayT8dIRLYSF+9mQT@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-9-ea0221089a80@oss.qualcomm.com>
 <179753000846.3147.14512233554136034376@kernel.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179753000846.3147.14512233554136034376@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfXz6fA9i5U1ih5
 n2j+iw7bQhNx+l/Y4rE0WtvbZtFHrsdbZ63wCOudkRe7tqCbiG+ej3cXI43KZiXfRAOGlZf9U5x
 Gu4OWbP5bFZIsDbZHmgw/WGfUkQcq+7CN345KJU1A/0EZsBuUL5ee3you/pl+a1YR3WX5GJn5Ur
 M8W+tI/hZDWNpBEd+WyQS4eVyd6U898lDAvOaQxb8rBIrLBS+VDHJjsmC/0iY5Ppz/w8frynVG+
 j98lOylBYWuwzpmnIoasA4H+T+eBBUT9f5X24VTezHf1og7maUFsQfZv4VXa1btkkJTL/GMR1a6
 2H5d207BVCmY/GYZqyAQZWCP4s0q1Kly/If2AY+GOmQolZp8ObFsh89+PxJ25B5qMcjpKdaOkc0
 09gG9TBZq27WvIGvELW3AjfPnX0ALHtFQhW7yrsru2zwBZglKW8h99fN+jiZOAMHBHaAgNAQs7F
 0ErEHZ/MSj7ooYoJrBQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfXzCxaF6Cc5hLr
 uUDafhSGMDKPH8aa1sIgjxvshmwXZRudK0kn5AscTmlMx2m/Sa4fvW6shPTfegqbjvi46vnBkQW
 YahWHwIBPR8u7C5ka9W5mJgYnLra8/o=
X-Proofpoint-ORIG-GUID: lAopAo6-szcx6t-ukhFwkxMY55akjSPK
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24fc80 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=N3Ghvsu_S9CnnUvtkHwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: lAopAo6-szcx6t-ukhFwkxMY55akjSPK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180037

On Thu, Dec 17, 2026 at 05:53:28PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] Shikra puts the core-owned "stmmaceth" AXI clock in the OPP-
>   managed clock list (shikra_noc_clk_names).
> - [Medium] With qcom,shikra-ethqos, a phy-mode of rgmii, rgmii-rxid or
>   rgmii-txid is accepted and the driver goes on to program the hardware…
> 
> --
> 
> net: stmmac: qcom-ethqos: add Shikra EMAC support
> 
> This commit adds a shikra_data descriptor and the qcom,shikra-ethqos
> compatible to the qcom-ethqos glue driver. The descriptor enables three
> NOC clocks (stmmaceth, axi-noc, pcie-tile-axi-noc) whose rates are set
> through an OPP table for VDD_CX voting. It also sets a 36-bit DMA width
> and phy_managed_delays to select the rgmii-id DLL-bypass sequence.
> 
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index 1da727fb8c592..0201ba2e3158e 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -333,6 +333,24 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
> >  	.setup = ethqos_scmi_setup,
> >  };
> >  
> > +static const char * const shikra_noc_clk_names[] = {
> > +	"stmmaceth",
> > +	"axi-noc",
> > +	"pcie-tile-axi-noc",
> > +	NULL,
> > +};
> 
> [Severity: Medium]
> Can stmmaceth run at the max OPP rate while this device holds no VDD_CX
> vote?
> 
> Listing "stmmaceth" here puts it under OPP rate control. The stmmac core
> still enables and disables the same clock (plat->stmmac_clk) on its own
> schedule, outside the OPP vote.
> 
> On runtime resume, the core ungates the clock before the glue votes:
> 
> drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c:stmmac_bus_clks_config() {
>     ...
> 	ret = clk_prepare_enable(plat_dat->stmmac_clk);
>     ...
> 	if (plat_dat->clks_config) {
> 		ret = plat_dat->clks_config(plat_dat->bsp_priv, enabled);
>     ...
> }
> 
> The previous OPP set left stmmaceth programmed at the max rate. On
> suspend, ethqos_clks_config(false) only calls dev_pm_opp_set_rate(dev, 0).
> In drivers/opp/core.c, _disable_opp_table() drops the bandwidth, level and
> required-OPP votes, but it never lowers the clock rate.
> 
> So the clock is ungated at the max OPP frequency before
> qcom_ethqos_set_opp(ULONG_MAX) runs. This happens on every ndo_open and on
> every MDIO access that goes through pm_runtime_resume_and_get().
> 
> Teardown has the reverse ordering. stmmac_dvr_remove() calls
> pm_runtime_get_sync() and then pm_runtime_disable()/pm_runtime_put_noidle(),
> so no suspend callback drops the core's stmmac_clk reference. The devm
> unwind then runs:
> 
> ethqos_clks_disable()
>     ethqos_clks_config(data, false)
>         clk_bulk_disable_unprepare()   <- drops only the glue's reference
>         dev_pm_opp_set_rate(dev, 0)    <- CX vote released
> ...
> devm_stmmac_remove_config_dt()
>     clk_disable_unprepare(plat->stmmac_clk)
> 
> Between these two steps, stmmaceth is still enabled at the max OPP rate
> and the CX vote has already been released.
> 
> genpd does not seem to cover this window. The driver drops its own vote
> before genpd_runtime_suspend() saves the performance state, so genpd
> restores 0.
> 
> Probe has the same ordering: stmmac_probe_config_dt() enables stmmac_clk
> before ethqos_hlos_setup() places the vote.
> 
> The commit message says:
> 
>     Set the NOC clock rates through an OPP table to ensure proper voting of
>     the VDD_CX power domain. The stmmac core enables stmmaceth before the
>     glue driver applies the OPP vote, both at probe and on resume.
> 
> This covers the probe and resume ordering. It does not explain why
> running unvoted at the max OPP frequency is safe, and it does not mention
> the teardown case.
> 
> Should stmmaceth stay out of the OPP-managed list, or should the vote also
> cover the core's enable and disable of that clock?
> 
> The QCS615 patch later in this series only adds a descriptor and does not
> change this.

There's precedence for this order in the current kernel: sdhci-msm and
spi-geni-qcom follow similar Qualcomm OPP ordering.
sdhci-msm drops its OPP performance state before gating the clocks and
enables the clocks before restoring the state.
spi-geni-qcom similarly restores resources before applying its OPP
request.

ETHQOS is more conservative on suspend for the clocks it owns: it
disables its NOC clocks before releasing the OPP vote. The brief
core-owned stmmaceth enable window therefore follows existing upstream
practice and has been tested on multiple Shikra board designs.

> 
> > +
> > +static const struct ethqos_emac_driver_data shikra_data = {
> > +	.dma_addr_width = 36,
> > +	.has_emac_ge_3 = true,
> > +	.noc_clk_names = shikra_noc_clk_names,
> > +	.num_noc_clks = ARRAY_SIZE(shikra_noc_clk_names) - 1,
> > +	.rgmii_config_loopback_en = false,
> > +	.phy_managed_delays = true,
> 
> [Severity: Medium]
> What happens on a Shikra board whose DT uses rgmii, rgmii-rxid or
> rgmii-txid?
> 
> The commit message says these modes are not supported by this descriptor,
> but qcom_ethqos_probe() only warns and continues:
> 
> 	if (data->phy_managed_delays &&
> 	    phy_interface_mode_is_rgmii(ethqos->phy_mode) &&
> 	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID)
> 		dev_warn(dev, "Only rgmii-id is supported with PHY-managed delays; configured %s\n",
> 			 phy_modes(ethqos->phy_mode));
> 
> ethqos_hlos_setup() then installs ethqos_fix_mac_speed_rgmii() for every
> RGMII variant. Inside that function, only RGMII_ID takes the bypass
> branch:
> 
> 	if (ethqos->data->phy_managed_delays &&
> 	    ethqos->phy_mode == PHY_INTERFACE_MODE_RGMII_ID) {
> 		ethqos_configure_rgmii_id(ethqos, speed);
> 		return;
> 	}
> 
> For the other modes, the POR loop does nothing because shikra_data has no
> rgmii_por table:
> 
> 	for (i = 0; i < ethqos->data->num_rgmii_por; i++)
> 		rgmii_writel(ethqos, ethqos->data->rgmii_por[i].value,
> 			     ethqos->data->rgmii_por[i].offset);
> 
> The MAC-delay DLL sequence then runs. That includes the DLL reset and
> power-down toggles, a DLL lock wait of up to 1s, ethqos_dll_configure()
> and ethqos_rgmii_macro_init().
> 
> These read-modify-write RGMII_IO_MACRO_CONFIG, DDR_CONFIG and DLL_CONFIG,
> starting from whatever state the bootloader left. Every other descriptor
> that reaches this path writes a POR baseline first.
> 
> ethqos_set_clk_tx_rate() also doubles the 10M/100M link clock for these
> modes.
> 
> The Shikra if/then block in qcom,ethqos.yaml only constrains clocks, the
> rgmii clock name, operating-points-v2 and power-domains. All rgmii* modes
> pass dt_binding_check, and so do sgmii and 2500base-x, although the
> binding patch says Shikra's EMAC supports RGMII only.
> 
> Elsewhere this driver rejects unsupported modes with -EINVAL, both in the
> default case of qcom_ethqos_probe() and in ethqos_scmi_setup().
> 
> Should probe fail with -EINVAL for non-RGMII_ID modes here instead of
> binding with a delay configuration that has not been validated?
> 
> The QCS615 patch later in this series adds a second descriptor with the
> same warn-and-continue behaviour, so it does not fix this either.
> 

As discussed with Andrew, v6 will just check phy_managed_delays and if
its set, it will hand over the delay handling entirely to the PHY.

	Ayaan
