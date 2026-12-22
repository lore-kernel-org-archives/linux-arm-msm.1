Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939409;
	b=4cCczwGhIRXWl3ixT4JsBxwS4t6UhMcrEyuAZtJTdU+e58Ngd6RTFNeyQ/e1USDOGwyJ
	 vgNaGVr669t49Ci6H/MgO6ea/W2X422RCCXTpqnMvUDcI2w1FM4xdoYjQssGKcNbHUiC8
	 BSf8zWH5WJen8mAi1uT4YDuL4Pmkr18BYEUTZY1kMPx8VCDV++GCMu+kMNA25excnlkkS
	 Q93NL8kg7G/iN+BSfIyExuv9egrJSs9KDtEF7VAMgxTetOPMgM5ZAIfNqumodr2ycKpat
	 pOHMCfbQM+fCPatxT7cBjK5u7NCExNZpL1TUnk51kQRddh8b7xbwuJwpTzy/F45u+eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Hf5guWocBGjnJvUvGtc25DU/UbiHv1XVsg3V5qgY/Fo=;
	b=N1/xyB6UDdSjWF0mfOs+fRKV2sVNTBGEtRff2VvkHzWnOrDvGw1XZ9ZL/qeu5XNZ1OW3
	 PDYBSRloqIT1/MywFMDUP3vmQVvusZJRJe5/jhzQejK+7QCVqFlomYXdKPLwTKgyZn/9p
	 mLjqZI1bssm+4l3nl+NLx5PjpdM0jrkMAxVaf9ESH5Gg9brqnL7r1LdG20nIcdiuI7Mgi
	 ALnJTUy9VvDnINbztdHw4s7VH4hAC46CJ/e8HnWownwPF9R7YEsY2W7WALDquQfsSv2sI
	 hvDAdL97W6I/rDmmTeXWwalroYUfdtvB0avh+gtflxao1oQz8abRB5FPjQuDNVV9IrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AWbD9yh/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3QQyiuo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FF8606A69E
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 11:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09FF8606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AWbD9yh/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3QQyiuo
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMB92Ux2237444
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 11:36:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Hf5guWocBGjnJvUvGtc25DU/
	UbiHv1XVsg3V5qgY/Fo=; b=AWbD9yh/7Scwh3s7V0hOHre96Ut/T78T7e0M6NcH
	hrcNG+oJA6MWlIqLnM3+gSbus3mdvt5uWntF/gkEZbGnIv03qjWKTFILtRjNPbre
	sAtcuxGN/5UrSHOPThOmfzbHI91UqwnFa5uM+VHDwUQjlM/R7RoIFYV8C/cvOeti
	G++k+yTOy6K3xmP1T7dWXfmESZ2Ifzzit5Dwm8c44fZkyNuzbmpo1hSgyeT3cozh
	cunxfi2HbBYzsFL51oP2Aa+wlSnN3+ouR4w3dtdoPiVtlft/KFGIGR5waWd6JDGX
	3WTOlIwvAcCPHDopFxDell1+iHhzAPHcszElezAfcxttpg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr3082qj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 11:36:47 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso989355eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797939406; x=1798544206; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hf5guWocBGjnJvUvGtc25DU/UbiHv1XVsg3V5qgY/Fo=;
        b=X3QQyiuoxfTLzY29tO9mhUCEJxNsrfRxJHsCXxFSNVdhuIgutl8ChxGcj9+zTkH3mN
         v0PIUuaZEa1cxP9npa8qei0axsVfBYZsl3gBZO+hNq0WW2dzrW/JVxis4LvaPSMUOXg6
         3bCwz8x3qB31YlYWh+rl3rvMLdhUj7kr3bsUSaV1THPNiYAUMvXH/lA7jz33rOxwHF9Z
         vUHJX1ef8VuHJIh3OnwuKMM7VtuPnr6ihZW4p86rWbaFd3hOj4HVCQl7Wz69nTueXzvv
         L539kohIPGf49N5ObOKPHhXaT9JGnuOLtywdKnG8u30gD9GTmP5J5Kz2V32yHQC2hpNk
         exTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939406; x=1798544206;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hf5guWocBGjnJvUvGtc25DU/UbiHv1XVsg3V5qgY/Fo=;
        b=T+EWWyPfaOwiU03zQtKgT6pnfAIk8jUu7bNiAbcLCYaQX+bn+k9S6a+byaQpQlLW9G
         xctmoTE81i6EbZoIvqZ1TWQ+HEyuDPTm1bqPAsj52q//kgqu7AX6uDT8EWP+vmylszBT
         CItBfGwBjFceCK1zndYeukoo/zC4bylcVzKMKuL+5UD6LiSXo3DnURCds/WQjtBSmCHp
         v5aMYHn6als+/zqZFQKTAiMevK+Nuem+vAkd1Aa3zk2no8c3PVCbnQ0TKV5ib1VCt4po
         XQ2/K3OWZxA63d2VyK63700f8MP3KEZoUIFRCB5d8b+RPXCGsxZPUZcyBaOVjgfBtC62
         CSQA==
X-Forwarded-Encrypted: i=1; AL+hErGVDWI3ZdZLtZfs9k/HOto536wGiNuDt9GTmGMr4lQvOMQbMjhLgqTLHK2KoiSgtUen3gvqOlkJ/V2CCBxL@vger.kernel.org
X-Gm-Message-State: AB4q+uHstvPrsX2jDS60t3NlSGIcO5TEjy8+BPNDGQ7k8MEi7rHLheJh
	CRGD9ouv6a91H3xb90LXdh6JoXELfXkIOnhX3Z00dbu1xxtOi9AGC6I8VKuVZsQBU1dsz+9qP/e
	P6VlG9zwrXyPiAdbT2SPZ5Thj7RBO79eg7U47q29ou+mHB//FrAnw1v1/eGmEFSB17wlp
X-Gm-Gg: AZFdTZeacLievlhfnu5LxoZrH+Ee397jSC6cHHnldufCi4jtTF1KUt5WQrByMUt9sqn
	Dcn/BY7h40scOGGG5GOfdBSS5+4aV/TPZfjkFXvpbHi58TL4AqBB9jDND0e1EvrvfGuknoRwvpN
	w5MAAKMRn5zJmcdeSes4F+3oMimWpUDOcOFR3iFhn5+AkHAu7rCIiU7+oFTiO+1ZLNZ+7K4SRCu
	r8xPLYwKKBPFhFDZ7kSeJJ3jG3KHVIBirbBme8/lfXwkhpo5uG+cjhUSetfUXs+fSjklTUvnEOd
	u+eGSQvI/gS+RLuhPk32qL/PjQHnFozIMNgMAKPexuFz+KAK5yIQ9ccAcqKwD6zy2nJ7BVnV0Ln
	kye2+DO6ih1GFUkYgvoYcwb0lF/p9REkBzVCQeqzkno9V+C+Id5UnMTHhKOgcYbjaJN5S8qQSUj
	kZkCzfdQBNAGviwhFFXGeD17/Ejg==
X-Received: by 2002:a05:693c:8949:20b0:387:4726:abb3 with SMTP id 5a478bee46e88-38b2787d8d4mr1552354eec.29.1797939406421;
        Tue, 22 Dec 2026 03:36:46 -0800 (PST)
X-Received: by 2002:a05:693c:8949:20b0:387:4726:abb3 with SMTP id 5a478bee46e88-38b2787d8d4mr1552326eec.29.1797939405836;
        Tue, 22 Dec 2026 03:36:45 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm35333534eec.6.2026.12.22.03.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:36:45 -0800 (PST)
Date: Tue, 22 Dec 2026 19:36:35 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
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
        linux-arm-kernel@lists.infradead.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>
Subject: Re: [PATCH RFC net-next 9/9] net: stmmac: qcom-ethqos: add Qualcomm
 Nord support
Message-ID: <aypgwxAGLE6RmffH@QCOM-aGQu4IUr3Y>
References: <20260923-qcom_xpcs_nord_emac-v1-0-4b1c682af70f@oss.qualcomm.com>
 <20260923-qcom_xpcs_nord_emac-v1-9-4b1c682af70f@oss.qualcomm.com>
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
In-Reply-To: <20260923-qcom_xpcs_nord_emac-v1-9-4b1c682af70f@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: v9DrCe_aHKxmf_8-mjIBDGQVBpAvk-G2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMCBTYWx0ZWRfX+7hOKuIkVe89
 jIs08H3GB7eTtMNbKf/sFk1I+kAJUSu0LIm0hOVoEUYNrvw6w8n+sDre1Md2+zUeigFeNosEvI7
 8HTk+J7tZDA8oT9ZzLLjGdUTBRnGJRI=
X-Proofpoint-GUID: v9DrCe_aHKxmf_8-mjIBDGQVBpAvk-G2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMCBTYWx0ZWRfX/XvxLCQm09Hp
 9Skw7QZh4Kv/1JuKM09uLv+cBldtjH3IXAYnOGWoJKt+RMrPezBeLmsw/GOFYXm6JM5SC796856
 52w9WcMRi+lQrWOKlnRth7O3aTQcRyvZE0+5PsN6el5/gHRxcx41DQ4eqE+LijSTtiwBDktSt1I
 GasTeDNUlebaT9OJyyFv0e/8JW9uc/d37AJcerke8V94V6IelYDc4Now6PFEa5zsM/sStxpdMsk
 8HxWRVmsIqGqJmZmzo/gnRHxpF7cABd95jvf7PTzVzzD6G3kHii1nAaT9H1/5xe+g++YEH1U7QG
 Hair+qiWch+ewgm06YCO3TexENThT4F2u98pXXlZacy9e3GTo3Rz28KO0z3BkqiEZO3gu9cuL/S
 EjLG9QJlCxiVY6+Vrv4ZgQGz7BVcl3Z6WnSmW0CmUbw9lJo+1QrVbNPwnyzY0eKFU5VHvvM5145
 NSEVQ+ZfVZ1xmfGCHxQ==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2a60cf cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=w0clWalz_IrJ20n4SzUA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220030

On Wed, Sep 23, 2026 at 06:37:35AM +0530, Mohd Ayaan Anwar wrote:
> Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
> DesignWare 25GMAC IP.
> 
> The Nord integration uses platform-specific MTL queue, DMA channel and
> timestamp register addresses. It also requires wrapper programming for
> USXGMII operation and an EEE clock vote for PCS link-up.
> 
> Add the Nord platform data, select the DW25GMAC core, describe its
> register layout and configure the ETHQOS wrapper for USXGMII. Also add
> the platform-specific loopback control needed while the MAC is being
> initialized.
> 
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Hi Ayaan,

I've been testing this series on nord-rrd, where eth is an AQR113C
connected over USXGMII with in-band (Clause 37) signalling. That
exercises EEE, and I'm seeing a problem there.

Once the AQR113C negotiates EEE with a 1000BASE-T link partner, the
XPCS receive path breaks:

- on an idle link, the MAC counts hundreds of RX LPI enter/exit
  transitions per second (mmc_rx_lpi_tran ~42000 within a minute
  of boot)
- SR_XS_PCS_STS1 shows the receive link repeatedly dropping
  (latched-low), sometimes with the fault bit set
- traffic stops, and most boots end up with a link-local address

What I tried, on a failing boot:

- disabling MAC TX LPI (ethtool --set-eee tx-lpi off): no change
- setting LRX_EN/LTX_EN in VR_XS_PCS_EEE_MCTRL0: not reliable; it
  recovered once when written by hand, but having the driver set it
  at config time didn't prevent the failure
- clearing TX/RX_QUIET_EN in VR_XS_PCS_EEE_MCTRL0: the RX LPI
  flapping stops, but the receive link stays down and traffic
  doesn't recover
- disabling EEE so it is never negotiated (STMMAC_FLAG_EEE_DISABLE):
  10/10 boots good

Some observations that may help:

- With an external PCS, stmmac assumes every PCS-supported interface
  can carry LPI, so EEE is enabled by default on Nord.
- xpcs_config_eee() only programs the VR_MII EEE registers, which
  read as zero on Nord in this mode. VR_XS_PCS_EEE_MCTRL0 is left at
  its reset value (0x899c: LTX/LRX_EN clear, TX/RX_QUIET_EN set).

I'm not sure whether EEE over USXGMII is expected to work on this
XPCS integration, or whether it needs extra PCS/SerDes programming
(perhaps related to the "eee" clock this patch votes for). Could you
take a look?

Shawn
