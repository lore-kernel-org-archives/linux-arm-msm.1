Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605514;
	b=mSMHVvHvtCZqOYD5Z4sm9ttIyyIExpIzklHPj3c3lXKviVZm4Kav3gxZcro18sfW7AfJ
	 HMekHXryOFHiohNXsBKAju1cTohQfaE7IYnZzAZMO05N6ABAHMWZvcVgJ5bS0VXR5nWfh
	 n2hlVzgkeBNIuB5n3dF5ojIy7XR3uZASn/jmo+oPzu7XceNzzKCXy9xCHT3pfePIMn7at
	 HldwTBlKIzAsME6pm/Mi6OkibapefG45K9zV546ZFtdbAGHOzTAzk81Dw2IGMmmGZv7vc
	 41fx03HbAirOiOb58Mol/YgaDFlDHCgl4oGXi1xJDF2Zo7zRVgmOLCWhpbXb7GjNSHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xheySJlO9d514Jjc64KQ30AlM5hua3fIaqo1KNajsak=;
	b=u8Kdp1AKbsQyZ3JYyFX1GLuHUiA1y5dlZYB9i+fi3Bh+cCA//lWiDQDVbcgp/pWIGwZp
	 nF3SBJTb+TqxrO//YJnxhZ/4gEuD2gxdmtACMELsqxJYli/X1I5j2ygAOKDXf+4uAQ+iM
	 k/6aoY6GtFz0iHg6nlTdP/fhWkY7ogxbVxBIApWEk67Ki9xa+IGPJl3FJsNHpG10GxPEc
	 njpAfgwoQmYMjDXopMagyq+VWlx9BftjtgDDEAxthcOnjSSeR7EPQ48oiWNjoeE0Z0Ypq
	 UrxQGigmcYuZjrVLyR5+kczZsPKpycf6VpaSdJBZ8ezCo4LZWtI9nDVynYa65n5p3Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=lmIX2lvS;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC88606A338
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC88606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=lmIX2lvS
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55995a9ca3so278279566b.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797605512; x=1798210312; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xheySJlO9d514Jjc64KQ30AlM5hua3fIaqo1KNajsak=;
        b=lmIX2lvSy2Yas8MDo/owU4RYF7iyhXgpaOqJ3yaJ14ke8OP+EcmE6EHBnAkK9RekDm
         e4UdBNXDWcqOzMKdZ3EcJjouMU32AjHgvZr5EVNjmw7vSRw7A1Ts8xawuncqMOjg9laH
         X2PGghHqbBViEjjTZbK469isn7DlNRDsuM2zYf+a/RF8dz7Ie94J//+3sfHayEis9SA3
         m6htzsh6bjgA3zrrsMtJnlYNljW9qKDcUFHL9OAPK9pjz8d2qC4BA5SBzSZ3B+FIdKYZ
         MwcSgHasYmoioI3/dZtbq//aXt/mEWAZC1nk1vcQR63o6JssKe06ZtVh7jdOIbY/8aMg
         OJRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605512; x=1798210312;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xheySJlO9d514Jjc64KQ30AlM5hua3fIaqo1KNajsak=;
        b=b8VYz8bfEQBew5boGeZHJr2lhEfD0192Jp/J3n6U/pouXzl3liGjLkEu7svsCyNDPA
         X3eDWRzVLTAWNRPj2kvZTGKkZqO9KWiukCt5D6nfZB7Oo8Y38LRgkW8GylqKaCKHOqXb
         Loiv8e1PpCSYDfKsglRloJTR3wn2Jnx6xk1d4bgGyQkEhm8rudHXAxd4iM41toyGvTDq
         DXYYv8WMKnQVLybFINYeSpdHz2ZgMx6Dn6R2imd8vsb+pD5rehaR6oY7rKc8AK8cIwfb
         qj5Yul0PB/S2iinJoLXNIzj0cHhNi6XhyEJmr/eOwewIHCCTJDbLHH9W6D+iwpr3HBL+
         IyXg==
X-Forwarded-Encrypted: i=1; AL+hErEj1ixuXt1KzeT1kEULLCNRiFU6LY95cp0U5/JpvUyGWTNd+q/tJBNweagyw+7ygXHQswlTuLDZOUfQIsXZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEY31ym507tEzGAGWle3LRM+lK0QI2dQ8Ny1zBH5Wo4LGGoKlFv
	M4xz7ANWGal02OzPHCeM8HDB2Oeq9WbR1NldTpN9QfnfyACi/grAgwVYn34ykoOGJrA=
X-Gm-Gg: AZFdTZdHVZJ6ze/bdMg1DOYgqRwKlSkOjd3N4b6gAR/sgr1jdrFRTZ81JkWl//jDq/q
	IAog5hjOazNU+Qq8AtU4dzD55PyuUA4TItDwFTyK1Dv8cCT9kWTqgSfa5HSHcZ8zMqvOtVQrZFz
	SPHsU33kDpzq6Km6iMwJAujT5pK5mnPdTCARbEwiYep5+gyZPKkGmbvl/WBeZRVGv+2GbSkZu00
	686rPLbi8Df+xrLec1pwv7OQyq+y8fd6M4ODTvGzU9h4G1N3Mup4IJlpRA0VAMHxEztXEM3CVDp
	J6kNdEUIotfsIUgkwRgJHb2NZzyfy00XYsiTjqh/9pjXVa+Vr0CRw9CERVATHKbu/Fvimp63Iv/
	nxe9SyHzMr9W6rIOtmE8d1N/+IDhOFSppXKJvay5czODdX7wV0U1CZtbNkLmQqGA+vzDSiy67JI
	3JzuoeLRYoC+kbtX80RRhgA6z8CjQ4WIB1Qyk6TY/I3I9EO42oGdwS+q5DvpwwTh/NKIDgCmIW6
	RNa9WhAmQHXJV1h+Fq/lnOK2+LU3BT4Be99dp+f1PGerAYqEjiiaR/MBEXFN5zs5eWl1z4FRGRQ
	RLMyk4cP3FRMuDkf+XIe/KUkYBgBfI841luaAIJPLF7oRik4vUk4bAcOP2iMkicx+d0BNtHwzJ3
	vNdHR2Zjw2cj170dnC1upRFbu9DtA
X-Received: by 2002:a17:907:8e87:b0:c55:61d3:379 with SMTP id a640c23a62f3a-c56a35c5d66mr453569666b.30.1797605511918;
        Fri, 18 Dec 2026 06:51:51 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:51:51 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:51 +0100
Subject: [PATCH 5/8] drm/msm/dsi_phy_10nm: Define PHY_CMN_CLK_CFG[01]
 bitfields and simplify saving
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
Message-Id: <20261218-10nm-phy-fixes-v1-5-d1cf48dbd918@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=2976;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=WRtwhPztdIn+icdgSh9DoPeS4ia72e60HbPyzinuu+4=;
 b=Fu8gyQUL+plIMmbd+sDCjGRE65uoLBKdRIDmWDxeGFGvizU2bguYvkX3LrhFA4NizJwqqTIB9
 iuHk+pLrDmBBVyRuK4NAdDdoyXro+8FM4jnxv+i/coVU+C0Xh1byi5v
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add bitfields for PHY_CMN_CLK_CFG0 and PHY_CMN_CLK_CFG1 registers to
avoid hard-coding bit masks and shifts and make the code a bit more
readable.

Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c             | 10 ++++++----
 drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml |  1 +
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
index fad6a6e679b2..a274a90fa2f6 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/clock/qcom,dsi-phy-28nm.h>
+#include <linux/bitfield.h>
 #include <linux/clk.h>
 #include <linux/clk-provider.h>
 #include <linux/iopoll.h>
@@ -502,11 +503,11 @@ static void dsi_10nm_pll_save_state(struct msm_dsi_phy *phy)
 	cached->pll_out_div &= 0x3;
 
 	cmn_clk_cfg0 = readl(phy_base + REG_DSI_10nm_PHY_CMN_CLK_CFG0);
-	cached->bit_clk_div = cmn_clk_cfg0 & 0xf;
-	cached->pix_clk_div = (cmn_clk_cfg0 & 0xf0) >> 4;
+	cached->bit_clk_div = FIELD_GET(DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_3_0__MASK, cmn_clk_cfg0);
+	cached->pix_clk_div = FIELD_GET(DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_7_4__MASK, cmn_clk_cfg0);
 
 	cmn_clk_cfg1 = readl(phy_base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
-	cached->pll_mux = cmn_clk_cfg1 & 0x3;
+	cached->pll_mux = FIELD_GET(DSI_10nm_PHY_CMN_CLK_CFG1_DSICLK_SEL__MASK, cmn_clk_cfg1);
 
 	DBG("DSI PLL%d outdiv %x bit_clk_div %x pix_clk_div %x pll_mux %x",
 	    pll_10nm->phy->id, cached->pll_out_div, cached->bit_clk_div,
@@ -528,7 +529,8 @@ static int dsi_10nm_pll_restore_state(struct msm_dsi_phy *phy)
 	dsi_pll_cmn_clk_cfg0_write(pll_10nm,
 				   DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_3_0(cached->bit_clk_div) |
 				   DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_7_4(cached->pix_clk_div));
-	dsi_pll_cmn_clk_cfg1_update(pll_10nm, 0x3, cached->pll_mux);
+	dsi_pll_cmn_clk_cfg1_update(pll_10nm, DSI_10nm_PHY_CMN_CLK_CFG1_DSICLK_SEL__MASK,
+				    cached->pll_mux);
 
 	ret = dsi_pll_10nm_vco_set_rate(phy->vco_hw,
 			pll_10nm->vco_current_rate,
diff --git a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
index 884172590ce3..079a980dfa27 100644
--- a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
+++ b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
@@ -16,6 +16,7 @@ xsi:schemaLocation="https://gitlab.freedesktop.org/freedreno/ rules-fd.xsd">
 	<reg32 offset="0x00014" name="CLK_CFG1">
 		<bitfield name="CLK_EN" pos="5" type="boolean"/>
 		<bitfield name="BITCLK_SEL" low="2" high="3" type="uint"/>
+		<bitfield name="DSICLK_SEL" low="0" high="1" type="uint"/>
 	</reg32>
 	<reg32 offset="0x00018" name="GLBL_CTRL"/>
 	<reg32 offset="0x0001c" name="RBUF_CTRL"/>

-- 
2.56.1

