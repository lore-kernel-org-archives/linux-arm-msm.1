Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977295;
	b=RqCNEbLFBkDnT6J6zM3/tWivEDjGqM7MjEvqGoeI7/0MLAcjMpq+KY6lC82GATuzyW6B
	 7DkDLZ3ye2MZQecbRoeOaO4yhldOds4afTvKg3ss4SdezGVnK2jZ3RnlLQRa2P8giH5hS
	 sXqhkdcnxIlyuCjEi5/sWAvasZE9y4w/2w6dZczxnyOYwugXhBf8dagKgry2hFrp0V8RQ
	 63ThLNfhLAu9MslSirvXPfBmkwTTKNFb3CHSUtmRj24ScHEQ4c/Aw4NxViCSXpr+vdqGW
	 wq4/IZWCH5toxPEZGA76J7MNVKddnpx3xuBdAmA52W4R0LNYKTsdGg4HylFF5Pmi9Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=huVykbw4WDIcuce0jQ1gudLw2Fmdg+uNwgcV6wMq8YE=;
	b=U71GAp85lOix22I4S833XL/ZpgBDMv7rZnKCKNgpDVi3gPxkYJbM6nmsIqHN5DhEUyY7
	 eNn30HGewjITKxYLJkQO8knyJLxiXnfHDtdeXi35KYrPD3+7Ek5389Vj/ilp2jjpNiAgk
	 oWGIuet+lyhE6xtd9CBoyQbWbZKxwzjsW+CbAC3RMvXoAIb9cRLCp4VAwtqok4zvCwtTT
	 L/y/n3YdfU6ShNTaBuVAhrMqRzOnY929PBa+H5Jl1DpBqBwRy+pflOm5s3Sl2tw8Q1ECD
	 pwIRe9TOmKD2JCKEj6GXI6LDIVyenrqk86fBnl8K21PBt7K2ldw2Yv6FTFtflnQA2gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fq/z0w06";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ICb+5gWU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A73606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fq/z0w06;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ICb+5gWU
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uJrO368669
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:21:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	huVykbw4WDIcuce0jQ1gudLw2Fmdg+uNwgcV6wMq8YE=; b=fq/z0w06JTyewcKa
	ZG9WWbKrqSTkmUzg97jCW8lXrtc39cVz4J/eTtN4OQxuj11usgFAduKaagfccwpj
	ZP6Uakz2oOhs8HPY87aUH1SKjT5BOlCd3qit4tXqbMenT2OtPAOUouwl8xSIqa3I
	umMFGRPKoVK91Uki1PJH4VrirOdYm4bbIQEfyVJLJukS8U7asU+GCsCcIItTpNkR
	nKdohioNvJ7YVfPJqqnU29b5dKf0UYcNtYEgJA61dD4XwUxTVGYwVzA9q1Y87cM7
	g0iRAPce1Fy5GVsQQPWQR9aFhcNbuwAMxJQTDlaG5wPnHcNgyFsC0hJ5B8O75+KV
	TsbmlQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp9j06-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:21:33 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f045e399acso7432235ad.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 00:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977293; x=1797582093; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=huVykbw4WDIcuce0jQ1gudLw2Fmdg+uNwgcV6wMq8YE=;
        b=ICb+5gWUFkFSW3nqIrRtLvhUySeA6Xhbt953QeWGe9PQ9ilbu3lBSkQGWnHULGmAyF
         +F7sMRW7H9srWmPd0vyoOyDHK5FLFcxQbg2V5uOeAY5IJv8MLOqVxSV7VcRgXOOOU7gz
         CtqaYSxxlo7aq/og6Tf0ZTXIwuJRq8t8TnRmb/3YorNJAKcmDQgEfhO16yEr/zE4ypla
         jIN8HGB8Vyaprg6EIdQ0x14cuNem1PE5ZpJdfUADb7UjhN8XnDWxUc/vlg/IjQOGK1sZ
         X2LO9KtahoSILbSgcB835HsEPuBZH3PNrvXC05jVnMKRLI4WwsIGlfdqE/aZyj7OlYBU
         2t9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977293; x=1797582093;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=huVykbw4WDIcuce0jQ1gudLw2Fmdg+uNwgcV6wMq8YE=;
        b=Qfx/mWQ5pL+3exBlCcPFXEqd9z7yJ/dsJel3RuOZTdRe9xu3YctZBdX5nNzM/eXIuA
         xO52inxWOsQVdKvs8qwwDR+bcSfuGEamoSyVIs4KrUE3yQY3tnVUL7Y3hz1Ae09My2ir
         7APPUU890ZJS2PoBq7VZj2PavFhBySsRabu4sfxa6MWIbZ9rmlM7W+EDWkHVAZJoA9y0
         E8aAItPG5kG5+jIXvpPtY9WBPtSK72I77ADkPLgmiQrYfknlJFq8nLs9OGUOjQ808j5Z
         tiRdTGVw8OvB0UtJntChnHBJhiA5bUTZ0ztEe1SJZ5VldQyXGxj9hzhAj2yzmO4F7eKI
         RrnA==
X-Forwarded-Encrypted: i=1; AL+hErEMyF0Zias4hannOOthvv4cTbsyzL7uEHNIwdB0T5/ny6niB7ea0PPWkJttDlNDUs1U7q0YHCWTki9sBSXQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGp6LccGyy4tvYsZlHWsjRrHk/2nL+OSPK2vyOQfViEySLVzObd
	EskVLmVQR6vsQP4DJFnLePjLaG1+oD5eThMH6YHh4EMKK49Uq/rCY1HyBkqhNuMzPZXxvhnv4Xu
	XN9DMhokfkghDxQw+WVo6129ELstSJO22Cah/k+9wHns7o1XS1N83CNxKcPCEDTAlknTR
X-Gm-Gg: AZFdTZc/Oj1RmF+FBMxfcUHxBMJVPYGymwt/uETXXQhhWDPK7UKigd3j+OzlX0QHKE/
	DpxB9gN2DhWbQXDNLE9mi9hTPLM7U1hYfHjF7H0yHXoSCrggT5hvMtM8HddFNfhD2Xyu82QwQtT
	7HAbLpFyqR4GZkNT4RCoVyrgaSIy7WZi9nfriOuI7WCXP4/WrDni3K9h+OdbzCNc7HgU1AnSaEI
	TefbO3AqO5JpWa/P3455OeOu4ooH1/5ITn35xU4TBDDVnArVkBqW8yYwNnSBojxBNlpnUzuNxsd
	bPu/tznPkaai+N78gMnNIDFbC/4FQi4NSX37op0w1VtRxp47wSWa2GxtfFZygKdvXu8XUp36K/6
	8H6gLzF1vlWB5W82anflrh9j/pCqS9UFregmpC8JWGGd1K4C70mVBFvypP3s2tDOjsQWlcU3/ON
	QGibLc7A==
X-Received: by 2002:a17:903:3708:b0:2eb:4a05:4b4b with SMTP id d9443c01a7336-2f47bb20719mr21974035ad.49.1796977292515;
        Fri, 11 Dec 2026 00:21:32 -0800 (PST)
X-Received: by 2002:a17:903:3708:b0:2eb:4a05:4b4b with SMTP id d9443c01a7336-2f47bb20719mr21973765ad.49.1796977291971;
        Fri, 11 Dec 2026 00:21:31 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ae52asm11764615ad.66.2026.12.11.00.21.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:21:31 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:21:12 +0800
Subject: [PATCH net v3 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-safety_fix-v3-1-b083bfdba935@oss.qualcomm.com>
References: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
In-Reply-To: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>, Andrew Lunn <andrew@lunn.ch>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977279; l=2641;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=OlFFgokJB2gP0Eta6VsOf+if33xfSLQrA5NPzgGk1iY=;
 b=Cm7QahEMe+YwXEguyCQCWZAJiOdqpntMvItLhAvp1O6xneM7DLEvoIp6yjRYXcgOit9hJPsWr
 R4kD1FvFuZUD2q5EwFopwydU4XMJxcsXZ6C4DNt4neo8ErC+DH2nFXE
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfX0hu+9i3dQ+Zf
 1s7FHlMtm48ugMzZs4H3WMRQ2qaHkroh3UCyz0r1kag0h6ltaejCnX44CXHgVwIo7fNxZg6VcFa
 1TH5wp5hR/+srvk4iUzXiT+296Upc/A=
X-Proofpoint-GUID: O8M3gN-ODdp43wRoTSZMilxMve69_W4k
X-Proofpoint-ORIG-GUID: O8M3gN-ODdp43wRoTSZMilxMve69_W4k
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bb28d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=84ugZBeP0fUPrKMuUdMA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfX6xdaWOM6yQuw
 zDpPTybQeqaa0w5dMZQUdybzH3wINoRPWVUtYmYwpr/9HjmeBlN0XfQGdTquHlSNORgzW+6DY2V
 AAgjKdIBiUR4tw/MQrwALZZsN+eaXh/eODqOx0MYbdrxUAihP6uZL7X+AQscDzO5XUWQRAm4e6m
 xMmy7xUeqlICt82nMmiwz5wEVXjeNCtVpXUgzn+r77ZhI2ms8OW3XZ0XNXZKoCNXDZqJw7KKGXz
 0j41xVoJiVTkkSok1XSKBiUg8ns99t5Qp4wgD4yRHCFwWGBSjqQK/6cjBKpAt7swe7iQ1jSFgA/
 +UJE4BgcCnh4yMsbtpHwMhOtUEYGxP8ftumaDPD0lHysVEr2DHEaEkkNZ9LYI8znmvihCyWMlLx
 1HtvHg0UTbL0eu5ocAaAuGRxeQ2w9QaSE13b2Rp8N5cHg9A+BOQFNKJoHpj0xgeR9BmGlOBAo1Q
 YyJmwOiWT6IFU5JMiVw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110033

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
before each DMA reset, providing an internal clock reference independent
of the external PHY. The loopback is cleared by ethqos_mac_finish_serdes()
via the mac_finish callback on subsequent phylink_start() sequence.

Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..dbd3b53b31c8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,22 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
 	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
 }
 
+/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
+ * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. after
+ * a safety error brings the link down). Without this loopback, the DMA
+ * reset bit never auto-clears and the reset times out.
+ */
+static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
+{
+	struct plat_stmmacenet_data *plat = priv->plat;
+	struct qcom_ethqos *ethqos = plat->bsp_priv;
+
+	qcom_ethqos_set_sgmii_loopback(ethqos, true);
+	ethqos_set_func_clk_en(ethqos);
+
+	return stmmac_do_callback(priv, dma, reset, priv->ioaddr);
+}
+
 static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 {
 	struct qcom_ethqos *ethqos = priv;
@@ -951,6 +967,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	plat_dat->fix_soc_reset = qcom_ethqos_dma_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)

-- 
2.34.1

