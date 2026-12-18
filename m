Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605511;
	b=LYAi9xM+OhIIFTYIEtViLTd/JCaFx0MHfrIWME9xGLaD6VghumkOpB5wKVSrVgWoefeN
	 UVBg620+gko3Wcx0gl27QIUj9nOVXP/w5fPbVJs9/d+IDt6wwOIgzPNMCilHu57hYAZbx
	 TlripPZ/MlmFjeX1MvBj+AV1mkNXlETWW9wXDllIFHJMTTGzDcgOvYHj7orOfEubAofQd
	 /HFLpCNJ78UJ5CLD4Wwgoyzzp1wzoy8gR/nIqFDV/8KlDzYEsDXuijAjR0lUq9jYABCku
	 dbEzAJC+VGilo3a3BtXrm3wJBt2l9WDhEtAjqFUUrXHn+4e0E4jSgXmlRKFouZX9xaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+l6MlRDRPL/3CPZeZJA7EKd9hjXfPCXVxUdRAkxsPPQ=;
	b=QYjvkQEPTwX9WVUI+/cfWWqLcyxf1pzRwBh/aff4tprth9quc83kXySbY6k462GcoIqJ
	 cavjMKLKD08aGwHQvcmA86IO7eQJsEKFb5y9ECK9uyAmChzqO9+802MlIRLKnXkdxIJCJ
	 e0v7hoPLGhTWOgtOYDqT2ZIdhQZ9F2gdfF3KtbUfxaq1Via3xJfR3bGWoch/V4G5peNTU
	 wZ3c8JNL9/vwWblrKP8M9xQulEwJo6qZoQoKhqyuVlvS2s3YqwpXdqn6H8iosZkwqn565
	 ahx1P1IW9cQg1MbvCNDeF2MtZqYUVk3pzrJOquUYrgw24/HFyCLhU0jg9Jr6RfK0obQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=EX+rFa3s;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E80F606A334
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E80F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=EX+rFa3s
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5678b92ac1so300132566b.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797605510; x=1798210310; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+l6MlRDRPL/3CPZeZJA7EKd9hjXfPCXVxUdRAkxsPPQ=;
        b=EX+rFa3sK7Ghn7GBN8yEipcM/I+FAXTgyvW0BxAnc7C0V0B4hSIsBJvDfYtwxrhuQx
         2Fr2lUXAnlOuomEsy+5jtYKMV4OSKbZVcslVeretLgJ07KHxZis+xzGlHrF3wzjnmNnJ
         vaWuu+NCPWf6DiyzBqPp8aU4xADPMObtwCiKmByy91ibF0SIfEAsMf7mNIuxU97BEFb9
         PpaQyVQB7hwucpwSJ6jEsijeRoE2KEW6cbvOW4d8FSW3jTJsiwNaVdIXyS40tt+Jxqco
         6qRggLHiIhGaEQLWBRYLVJzgsSbItNKHnstdD5k1hs09ESN7aUC/Sc+VyA7Xr8rOtoZa
         5cmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605510; x=1798210310;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+l6MlRDRPL/3CPZeZJA7EKd9hjXfPCXVxUdRAkxsPPQ=;
        b=AvqjpjlN0v/9gacQPo9Kq1UJkkCozGEW1VpC9QMMoPjqSRSWDeyb/HJsI06bx2u6Rj
         KZ1avO4guTq2nrKd4O2HBNrVrNuDn8DQ+tptdHdeywANKGvNR4Ew5pvJZUTjmVZUCrrM
         WEs6jVO72K8DXroFHOn3ef6JuXl/oW7zGTXoTR/Y4kVEly5frAClUVqE+smZZSVltwuP
         b2/FlcvS0RiYykvBqpSWDZhi4gzDaPG/N22C5BGALsS4vh5t2RSpLk2gKApws4W3aKZO
         sFp1VDgsyMAayHYAAFqOB1kI2vOcC978p5cxAV5jb9iWYNJHRTkc9wO0gYPdTDacmqPB
         vfIA==
X-Forwarded-Encrypted: i=1; AL+hErEauCQV8U9KBbU8XF5EuTdhsP78boDJLCZO+q3MRU0/jel3EVFyjMW8qcb+L781JEOv94A7UOb2d8OZwyWq@vger.kernel.org
X-Gm-Message-State: AB4q+uHWBClmEBjjMFg3zLnW4FRZd8qzGylOoZvVSJYyCB/QavOF9aM7
	fZG4yNJLzOLrP6CWmq18AAWpVAxN7Vk1f1+s3Htzj5e/XO9YXtWo6DWtdaJYD5JKNdU=
X-Gm-Gg: AZFdTZeNEqV4C1J9bLudUgdpO837N9dq+NJPEdtylacT38eXQyKBc/FW56BQYjHbuS+
	DjpYq1CL4xDiH8kQR1PzAcV1dp+nzLQrc6WjWUCPaV48CAWKWFji5DnwbFNzdG1agOnrbyS8S8w
	v47c4a3JrEYxJqemy+3GzzN+XXJQoQ3CaU7cxOVstaK7puOjhJJHZH3K5kthDjWRLbj2T8lYuYO
	4aGtbAzLipwIpzaUpYAkpJmbcowP02v59aLx2M/W0bhg8dj1K7F8vyYWCLbmR+0WcEDRQ2IxRF0
	CLRzFtvbxvRS9YCpu25ZJMlHJHSrMHzrXEkOc2k3qztT/RB2vrB+qaRpiknFq34ciLpRG2D6amW
	QtEmNgccsEmZOBF+Oq2P5Y77KuIq7u8LTOlgezpoiUxPfX++wCCwLsUYLfw0esiCHHWESh/L6q1
	cyZ/1YvmuSl4Skz+Jk0vNaqJe1lngp9y8oCzRe2+F+RX6g53JC3/VJ0YLbLMilVlBqhN1LOmNME
	ULa5/mhZVFG7gRD/lsSDTeUPzXmPYgDZoPMu11+d8Ml4WcCQQ4g4i9sgl6JHfIPKHLXXItcS092
	Pn85OXP73sg4dEgIB+hmFX/GD6ehM53KvwDea96xCBVoDYH68gExuwQdyLHuTlY+8ViV/cT8Bhy
	OcO0cQIyLAifu6lhdJdYs1Cu16uXc
X-Received: by 2002:a17:907:7b93:b0:c55:6192:70f4 with SMTP id a640c23a62f3a-c56a378c1e7mr439103066b.38.1797605509831;
        Fri, 18 Dec 2026 06:51:49 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:51:49 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:48 +0100
Subject: [PATCH 2/8] drm/msm/dsi_phy_10nm: Protect PHY_CMN_CLK_CFG0 updated
 from driver side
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
Message-Id: <20261218-10nm-phy-fixes-v1-2-d1cf48dbd918@fairphone.com>
References: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
In-Reply-To: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=3182;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=sHjIKg0O06ER5SlJ30IUEHgV9GESygjS4tTMrR7XPts=;
 b=jt5R9RVB4j6lBi4SssqlzEp6XRToeIn2eF29uHWX+IaFmS820KfKPn/Pa72Ys/AWVzGUcWgSO
 XmewT63N8CgBhMxRErov/ZPshSwf3keSBT4Chgr8LQrB0+Y2JydGgQy
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

PHY_CMN_CLK_CFG0 register is updated by the PHY driver and by two
divider clocks from Common Clock Framework:
devm_clk_hw_register_divider_parent_hw().  Concurrent access by the
clocks side is protected with spinlock, however driver's side in
restoring state is not.  Restoring state is called from
msm_dsi_phy_enable(), so there could be a path leading to concurrent and
conflicting updates with clock framework.

Add missing lock usage on the PHY driver side, encapsulated in its own
function so the code will be still readable.

While shuffling the code, define and use PHY_CMN_CLK_CFG0 bitfields to
make the code more readable and obvious.

Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c             | 14 ++++++++++++--
 drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml |  5 ++++-
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
index 12dac309f3af..fa6e8ec90810 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
@@ -316,6 +316,15 @@ static void dsi_pll_enable_pll_bias(struct dsi_pll_10nm *pll)
 	ndelay(250);
 }
 
+static void dsi_pll_cmn_clk_cfg0_write(struct dsi_pll_10nm *pll, u32 val)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&pll->postdiv_lock, flags);
+	writel(val, pll->phy->base + REG_DSI_10nm_PHY_CMN_CLK_CFG0);
+	spin_unlock_irqrestore(&pll->postdiv_lock, flags);
+}
+
 static void dsi_pll_disable_global_clk(struct dsi_pll_10nm *pll)
 {
 	u32 data;
@@ -503,8 +512,9 @@ static int dsi_10nm_pll_restore_state(struct msm_dsi_phy *phy)
 	val |= cached->pll_out_div;
 	writel(val, pll_10nm->phy->pll_base + REG_DSI_10nm_PHY_PLL_PLL_OUTDIV_RATE);
 
-	writel(cached->bit_clk_div | (cached->pix_clk_div << 4),
-	       phy_base + REG_DSI_10nm_PHY_CMN_CLK_CFG0);
+	dsi_pll_cmn_clk_cfg0_write(pll_10nm,
+				   DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_3_0(cached->bit_clk_div) |
+				   DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_7_4(cached->pix_clk_div));
 
 	val = readl(phy_base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
 	val &= ~0x3;
diff --git a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
index 874c3db3e126..e13c2bf07a20 100644
--- a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
+++ b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
@@ -9,7 +9,10 @@ xsi:schemaLocation="https://gitlab.freedesktop.org/freedreno/ rules-fd.xsd">
 	<reg32 offset="0x00004" name="REVISION_ID1"/>
 	<reg32 offset="0x00008" name="REVISION_ID2"/>
 	<reg32 offset="0x0000c" name="REVISION_ID3"/>
-	<reg32 offset="0x00010" name="CLK_CFG0"/>
+	<reg32 offset="0x00010" name="CLK_CFG0">
+		<bitfield name="DIV_CTRL_3_0" low="0" high="3" type="uint"/>
+		<bitfield name="DIV_CTRL_7_4" low="4" high="7" type="uint"/>
+	</reg32>
 	<reg32 offset="0x00014" name="CLK_CFG1"/>
 	<reg32 offset="0x00018" name="GLBL_CTRL"/>
 	<reg32 offset="0x0001c" name="RBUF_CTRL"/>

-- 
2.56.1

