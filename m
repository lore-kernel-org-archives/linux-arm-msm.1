Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518380;
	b=HwZPl7Rf1Zsb6LrBo57T4K+JsFtloNjZDs4C3rEmP/HKOrUMGABJ68TQywFUcB22hs2P
	 A6C0DBoBi+ST306uJUhQum8Mdn75+1YBbN/o2VlKuws97gSLf1gEO9zLILIFXwuy89ehp
	 tPP4uj8HchimGeEOvkgYmkPK+0sUlI4O7MbXFaYTVe/6gVeO1lWCl8ya0r8/DbwTu44Wr
	 F7Xp4I5CSxUtI1cgn4yxEFpE9S9p9rFuf1NK+7g9pFqKlGwCfap0xwZpMZ5clV068aYw2
	 499nXbDklm+DxxRPHq7MOiizDrxUBenkjQWRY2ECRJZWo6/TeMIY09gYX8EQHzkj6Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518380;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=fBNt7Tl2Fg/TVabmaS7w5eidWxs+3B+eUWb27WZwRS4=;
	b=fqFI70B7OgRbS4DflzKeXHzDCQtPEJj1YuMfUpW5kyWvcfjjS+lMIz5xd1SM6BD5z/U3
	 DHBLiWiMS1jKGVxAXra5PTbloZ5nGuF73npBXgWF59rijaMiOsb8Wbg4Id6hPtZxyoLrO
	 tip0ugdeNLDT20rInShOoPONnqWz+G/aCh+yk734Xo2pwB9ag0FuNPIR5B/QYFng8RUD0
	 FwjrRNSaYeAnAMoqKjA68QbLBGTc19bS1YgCPyqXxWMoMU7pstLTDyCWvEUVsU4xGNi9r
	 Mru+ILXIBRLS+P8Eds6zkHbJ0WcBIMJk5oCnvZU9igJ8pgOrmsyyRV94g+edTBrr/0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ms3cFBFR;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D3F0606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D3F0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ms3cFBFR
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 2D11DC072A8;
	Thu, 17 Dec 2026 14:39:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 92080604ED;
	Thu, 17 Dec 2026 14:39:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 41E35103C1195;
	Thu, 17 Dec 2026 15:39:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797518376; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=fBNt7Tl2Fg/TVabmaS7w5eidWxs+3B+eUWb27WZwRS4=;
	b=Ms3cFBFRKbrt/RYKagRgqGNtqgvbzugY4rRzJkoC9YzD2UDPxkYieX5/Raa0CoaVJQ4p33
	uMGZ4tTF65l4IvLBiYBu78X6r0iMWl4vhfNvh2j8Evd8dey8OIOcK0MBuU0yuCGYz8Lrmo
	e7/uwlYN831EBTzTG12zoyLgDMw7KTPkWzs691UiGsMRl+ELPgUodryNe7G+yf2PVWSw3k
	UMs7eoQeU/mlQNcZ8HVo53ENKfqJy98HGfbeFWpV2vLsFeA2zVE+DYI0g0nGTtM0+mqX1Y
	Ff/gwaaFTgHUsGla4V29xobArE7RFnhmssY00weRwMRyniNnD8RadIb0FsRiqw==
Message-ID: <04d2e8f2-abc5-49c2-a4ce-47c4fb9b4970@bootlin.com>
Date: Thu, 17 Dec 2026 15:39:24 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] net: pcs: xpcs: wait for USXGMII rate adapter reset
To: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>, netdev@vger.kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, Jose.Abreu@synopsys.com, shengchao.guo@oss.qualcomm.com,
 bartosz.golaszewski@oss.qualcomm.com, linux-arm-msm@vger.kernel.org
References: <20261214044029.39567-1-zhangfei.gao@oss.qualcomm.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261214044029.39567-1-zhangfei.gao@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/14/26 05:40, Zhangfei Gao wrote:
> xpcs_link_up_usxgmii() sets USRA_RST and returns immediately.  The DWC
> XPCS databook 3.41a, section 7.6, step 18, requires software to wait for
> this bit to self-clear before continuing the USXGMII link-up sequence.
> 
> Without the wait, the PHY and PCS can report a valid link while the rate
> adapter data path is not ready.  This was observed with an AQR113C on
> Qualcomm Nord: the link came up at 100Mbps/full duplex, but the receive
> counter remained at zero and traffic failed.
> 
> Poll USRA_RST after setting it and use the existing error path for read
> errors and timeouts.  Waiting for reset completion restores receive
> traffic on the affected system.
> 
> Fixes: fcb26bd2b6cab ("net: phy: Add Synopsys DesignWare XPCS MDIO module")
> Signed-off-by: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>

This looks legit, however you're missing the target tree (net vs net-next)

Can you resend accordingly ?

Maxime

> ---
>  drivers/net/pcs/pcs-xpcs.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
> index 73c24c589dbc..88bee825e0f9 100644
> --- a/drivers/net/pcs/pcs-xpcs.c
> +++ b/drivers/net/pcs/pcs-xpcs.c
> @@ -416,7 +416,7 @@ static int xpcs_config_aneg_c37_usxgmii(struct dw_xpcs *xpcs)
>  
>  static void xpcs_link_up_usxgmii(struct dw_xpcs *xpcs, int speed)
>  {
> -	int ret, speed_sel;
> +	int ret, speed_sel, val;
>  
>  	switch (speed) {
>  	case SPEED_10:
> @@ -456,6 +456,16 @@ static void xpcs_link_up_usxgmii(struct dw_xpcs *xpcs, int speed)
>  	if (ret < 0)
>  		goto out;
>  
> +	ret = read_poll_timeout(xpcs_read_vpcs, val,
> +				val < 0 || !(val & DW_USXGMII_RST),
> +				1000, 100000, true, xpcs, MDIO_CTRL1);
> +	if (val < 0) {
> +		ret = val;
> +		goto out;
> +	}
> +	if (ret < 0)
> +		goto out;
> +
>  	return;
>  
>  out:

