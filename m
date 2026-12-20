Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769177;
	b=1PFtkLInhNJPuv4h3EeFbC3jdIV3NeyyyvkGNqnndk7CTM72eDYw2Qwp+9rkIWdM7wSt
	 VTuPFJPSAyJweeYSfOgh/8cBEVSHBH+4B7WUNw1i2YKFGdVa5qLrvRr9Qrnlw7asJ3Frf
	 leTfrTZNG0ktM8B97OOsDP6WCe8Q+5ARkLHxTUPQv4TktZ2QFZWH2Gfk0358exz16BN/H
	 lUkEmfXL0UTCnsEDETvJ0r6XsF8qFxw+Ffb1xcENrfYXWlnvc5x/HbECB1dqEQd8xkQGi
	 4/EpYOOZk2ayhEyGgQ1Cu6VZXOntRarUsY+VIXAS5KHPIsyM5uBlvc5mw0dh9j/4cOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769177;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4OkRZe1YOuYJMKXrJ2J4z8yalHCuBvG8tKhdIL9Ibqg=;
	b=vd7hM4vwQQ5oDrufy/FXYorB/1DiJuXxxyXds1PgYKCVdE+vWJzaR7Apa9y0j1ps4tif
	 My5rn9RqIXlOELr6fPC1OkpUMACPYdOXHbcSK/XK83onJZ5X06A04PmgJkKwf2vHK/B71
	 Nhy4RVEnjfQCWd+q0MfInOwV1IMzAMLNG18U/YbAGxGyzmGPoT49Gc3GArI/qsCcSfqWh
	 NWSv6+BzZTl/Glw7KkVvgZVIFA1sewJLtXLNsXNZuOLeR2q1JKuR2foDFnb51wQWq29xl
	 oc1NMIP8Sjx2+BfySaphBkrWOBHPjQalOKTPVjsgOxIuvF6O+NFxAOAQJ4nivPxg4gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UxAgkhSc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aD8Eyl2e;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08254606A325
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 12:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08254606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UxAgkhSc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aD8Eyl2e
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9pC9S151303
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 12:19:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4OkRZe1YOuYJMKXrJ2J4z8yalHCuBvG8tKhdIL9Ibqg=; b=UxAgkhScR3i00TqX
	A38RJkwqb1gzbq4BqB5kDf+m+c6iXowdpVDLls8jK/6psTFG+A+teSM8UKYrkC8k
	Wl9LWFx+NjZbSA4f95wy0cS+yVCo6UVTxHPCuF+6ACIT1d4JY1ZhaRXaPULeFRNy
	Gu7vvEGNKi0rUfocrV2DMwaIZE+dUTdLsiXDWkPYeC3B2s4+v1ApxTyJPq57T2rv
	0H4H+3TJ41Bnto3wTTpjsrO47ml7d+j5CDFPhg2Algc1Uuc/H4OgKNYlgyunoBLt
	LV2e4dtQvuHRb95UZtXhYXXOks12bTCmBLfaWLaLtjF5QVnVSYNtcRvHkQnaMxVI
	1k/+AQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hu3rv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 12:19:35 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa164ef9bso3438296eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 04:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797769175; x=1798373975; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4OkRZe1YOuYJMKXrJ2J4z8yalHCuBvG8tKhdIL9Ibqg=;
        b=aD8Eyl2eva8BcvEM4DQnLLyl3EwpEJrSN7X1sEjpLUC8tnkVNahjY8KOj8DdEBKOD3
         lI2p6OYXPUsGWnD7O9YrzHH9p79eez3XS56ews+oAXgsdZapJlCi8thKK5H5jCNgPr4m
         dcblJx1mHn0cpKan34GHApQtytUrq5b7C5v+3hS18UE6OMSiqrCNlHvKxptITr33Mb7f
         Qlb2+IbQMHCU11F9FSMFe6shw+bxFhNDIYMk0lEHAiNXZenlrb1godBtuR2oULkuEILt
         D3xrXlyToVm7U8DPoGTcJoOanUkYYNZMAb+B2hOC02RCP7ZRynoWG1J5Zo+NSMcshGYl
         ApIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769175; x=1798373975;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4OkRZe1YOuYJMKXrJ2J4z8yalHCuBvG8tKhdIL9Ibqg=;
        b=zYJrZTcnPAEqHesMJyoDA2hrLp6ai7b6MJLr49lzBW7YTn1uXA2MYI5KgxrFlOD/79
         Xw8Sb4YRxIKfXF7CU7aMAZv0HGfBMQHLIuMC45xY+Fztn9SfmmsjUQ/ar6uitJoiKiY5
         XwC9jOOTh+5Dm9rJU9ICPGYJhqKxTfZWlpOA7/V4giRa3BeFgOWz+OGrw522z9/9N096
         wNX1WJA6oZeeDnSGBiUpDhrg+Zx/TlknZKZKJD1PlH1txCh+FKQN8a3QF7ITkC9wSEZe
         Qui6boc377oITNHaadhGeBbyywP5WrT8D+zInbzHm1T7/zE5bVnRug6ac5GlVSi+d/Tr
         Wk9Q==
X-Forwarded-Encrypted: i=1; AL+hErGOrw3qptJjwwwxS4gFNgpcEhW8Zbcp4mpDKuyeAMuzySC16t6GroW8TwOxxeBjerDrf9EgYz+GLeGU8dZj@vger.kernel.org
X-Gm-Message-State: AB4q+uHNAN8rGyyECsRyNC+9kyKJm5u37wi6zH/dqKtN2U50m/ynRGSq
	oJ3310LxBU1So2ly67BoAdVHNwj9/yWP1/3dUmdLOvvSdcHx555Je2J3ziiL4MCYaSmOGFTtKFn
	gerb005qtmOR00p5BfsSt8NQlPRLdpUYWkR/1pWXM5NIq/P/d8b77gS7oONEZSKhHUieY
X-Gm-Gg: AZFdTZfWxi//QnOKUK07+EV7NtEBig1Axvx6ZsYH2brYZfhsCwVcz+Ls0MjtkyJiHSi
	KFScVdfaN7HREBgp0kYnFPyHquJ9XmoZ4QqfKKZXLXiNbe1P/g6ja2J+FleyjiUZ1pA3E9fmZT6
	uUHs9idyXo+4YzSrrj8TsOTp83d2O3tfX2sqcFcUUrv4aR2PCKH6RudrFuWzy6X+8PbKhIlZvh8
	ZZUrLmQseb/gJC8ysY3YNnqTmDF595yuggnhBeWMD66VEe4JlQ5lQBOgG6+5jtHZkVDdE/BYdJp
	ZZZx8zpfe07UHZQBu7N4PrJLIQgU2S5Pn43gbcIEK8zSOyfzebzX+MtIdnS0bZcFy7VLriwyjGi
	4tN0WWZHpD3Z0TpHGu8AOYUNE2SMZ7381+BRG+c/hoYJAwgJiotnDGpnYtTz4L5OPkRxzH1X9
X-Received: by 2002:a05:7300:ed18:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38a9cd81caamr6527019eec.3.1797769174481;
        Sun, 20 Dec 2026 04:19:34 -0800 (PST)
X-Received: by 2002:a05:7300:ed18:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38a9cd81caamr6526991eec.3.1797769173894;
        Sun, 20 Dec 2026 04:19:33 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm15108103eec.19.2026.12.20.04.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:19:33 -0800 (PST)
Date: Sun, 20 Dec 2026 17:49:23 +0530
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
Subject: Re: [PATCH net-next v6 09/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
Message-ID: <ayfHy1jzb3B7QiQo@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-9-c0f7e076b0b3@oss.qualcomm.com>
 <179772812273.3147.18286591281008801475@kernel.org>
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
In-Reply-To: <179772812273.3147.18286591281008801475@kernel.org>
X-Proofpoint-GUID: A3Sk8QiZMVOrCu9khMtIP-xlxGgy3BVp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAzNSBTYWx0ZWRfX9oe55hWAQUKl
 gV0gKQxz8TvBvLmjxIfQUOgcteGXBQa1Orzfh1tNLJUovioKt8lykO0neTAuJXXQJ/kVTHjD1Op
 oAu9ll//LTHpnRLlTrzUw6XYNWPe0Co=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAzNSBTYWx0ZWRfX3rmjFrYllZzU
 LUrKTq4ehzRjMzCQPsilWvaiKOmSOscnGlKdyBuVu/UsO+32t88NO0pApi+YZag7r0AlxACJVXK
 nBXtnBVnW/KWzEm71vpARiXjb0i3zNZCK4s737zVJjOa318xx9+xHPYcUrvMZxP2lh0MtTBV5J8
 VFkT/yP6vhH9jm+/+snQboM9ldixXCrnqoTTb3cFqk4FkS/ctf4EXvgtosVV4PAbXOOHvP7qUah
 4W+cnpC1jbIu8rE+osyhmHJxt2imius4opCvyL4/9+Q34IR/QpCFYQ+RIBy+saeFOm7ID1M5HCu
 A0xIxOBuqzWEJ7wdKh8xY2Caf7BAnFWLzP6MvQrflDINoddeHOqX6XMa3mY3ej3Q1cADgYh6uBo
 JEIvVrSkpMgmCUlxAlc73oWqdrKqejaxKaHhpMI3xiY5t+ic1GUdKpqGgphXc3xrtouxN9W9WLq
 BwhjtdWH7vYtWpMGoeQ==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b27c7d7 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=X_FeRXDPelLZ_-Y3G_kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: A3Sk8QiZMVOrCu9khMtIP-xlxGgy3BVp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200035

On Sun, Dec 20, 2026 at 12:55:22AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 3 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The commit message says "Other RGMII modes produce the shared
>   probe warning and are not supported by this descriptor", but no such…
> - [Medium] shikra_noc_clk_names puts "stmmaceth" in the multi-clock OPP
>   whose required-opps vote VDD_CX.
> - [Medium] Shikra is the first descriptor that enables phy_managed_delays
>   with no rgmii_por table ("no POR table is needed for that bypass…
> 
> --
> 
> net: stmmac: qcom-ethqos: add Shikra EMAC support
> 
> This adds a qcom,shikra-ethqos compatible backed by a new shikra_data
> descriptor. The descriptor enables three NOC clocks (stmmaceth, axi-noc,
> pcie-tile-axi-noc) whose rates are voted through an OPP table, and sets a
> 36-bit DMA address width. It also sets phy_managed_delays so rgmii-id uses
> the DLL-bypass sequence.
> 
> > Shikra's rgmii-id configuration supplies both TX and RX delays in the
> > PHY. Therefore, enable phy_managed_delays to select the DLL-bypass
> > sequence. This descriptor supports RGMII_ID; no POR table is needed
> > for that bypass operation. Other RGMII modes produce the shared probe
> > warning and are not supported by this descriptor.
> 
> [Severity: Medium]
> Which probe warning does this refer to? qcom_ethqos_probe() accepts every
> RGMII variant and logs nothing:
> 
> 	switch (ethqos->phy_mode) {
> 	case PHY_INTERFACE_MODE_RGMII:
> 	case PHY_INTERFACE_MODE_RGMII_ID:
> 	case PHY_INTERFACE_MODE_RGMII_RXID:
> 	case PHY_INTERFACE_MODE_RGMII_TXID:
> 		break;
> 
> The only WARN_ON() in probe checks for a missing data->setup.
> 
> After that, ethqos_hlos_setup() installs ethqos_fix_mac_speed_rgmii() for
> all four modes. With phy_managed_delays set, that function always goes to
> ethqos_configure_rgmii_bypass(), and ethqos_set_clk_tx_rate() always picks
> the bypass rates, whatever the mode.
> 
> So a Shikra DT with phy-mode = "rgmii", "rgmii-rxid" or "rgmii-txid" looks
> like it probes silently in DLL-bypass mode. Should these modes get a
> warning or be rejected, or should the commit message be reworded?
> 
> The follow-up commit "net: stmmac: qcom-ethqos: add QCS615 EMAC support"
> makes the same claim and doesn't add a warning either.
> 

My bad, I did not touch the last two commits since they had no change
since v5. However, patch 5 removed the warning the commit messages are
talking about. I will fix that in v6.

	Ayaan

pw-bot: cr

