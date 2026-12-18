Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605515;
	b=ZLijD/rf7LP6wvi8hWu7PeWW88K2De3Xg41je2LdjYcS+N5+CHeLl78EjWdflNt1yAQf
	 h0K82s/6oUhprvqvos1MTWFVO2RknkLFgWURLlPjnCPja6iP1HCSgJZDs0XaPHMtATslo
	 3V/VtZyG/Uv+ORPNOV3/OeZZtq94j5L7xkYvF/KoyVkT6DPW2CVRtPfj7dpMO9JpnyvAO
	 BHRgyx3JyaDeXwJYOmdSRLIEa5Wvdvr7C/TSX/H+CYy37KD3igGKT6aZ2vcLqyoy9vfpm
	 9FkOcDUgLIEzPyWS6maxji61l/boXFXtfVdgyssrHtbPfaZGHeuwT02wu7riiDbGHPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=zVkkuwOs8h8A1Oz6ssebbfciRoM8sOp09wOL9l7ePlg=;
	b=TuAVbUIMsRNpACR6s4vlUk7E1IvfJyaegKF5xFF29jkHYXkMtTtSieqAWavIYJGiPEZo
	 6W6os+z7J+ErEtuMj3GrIK92nFf7jcoA7h/C34w4rR7yRdKvmSdxInXKdCHPajdVpZrv3
	 FVEm520nCCSBny355RRIB5IuJw1vX4hJ9xKjRRCrO9gtv5XMfdpuJk9qSjLGTDdyhlZ9A
	 Tdrk9N6FDCLl2KTtvL5TNdi4tfbL+HPkLX5Hw2QRO/ouOlKx3FVLz3WVED3O5J65LUks/
	 rv/P9ngMgWj/gb42Lp8ofAcAFHfyjwcSbut+jOP27vrIR0FOfKS95nhn4KvEimPwC/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=3mWMKkuV;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A90606A33E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89A90606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=3mWMKkuV
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c516a192844so304756866b.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797605514; x=1798210314; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zVkkuwOs8h8A1Oz6ssebbfciRoM8sOp09wOL9l7ePlg=;
        b=3mWMKkuVZLbhtwefth7stsIE7EgpfVLzjjBqMRjwHb+hIhpimJIqCrbCMNUa8nIHmJ
         7KwRIg958YhNZLHdZ86lReCflcnoQQX6tujLMUPWbHPXNWYfZKTyM71HIAj4W/sI66z5
         bzaxY1qD9JIZ+QgggwXuTAGmv42nPupwNPnOasSRIBcu8uuzHZy5wyYAtn9fcPjtMBBz
         RiydSLk7Zx9tUP14F6IT0RY/XHu6tMt1ngnvfCVpvDpj1J4Khcu6xakUqvwKcbvV9fos
         XjIltdwkE1lV1noHiwq7yo0EzsT/DCTOg4GMfxopE/vTr2llC4PNbrcv7j1+YL2zEVvR
         NJQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605514; x=1798210314;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVkkuwOs8h8A1Oz6ssebbfciRoM8sOp09wOL9l7ePlg=;
        b=f6l4vlIG0phN/g6gF3FkgPzPHTwGO2yk7dmo5g1iLaw+8F59lvm4a2f+X0huzM3Cyk
         4wGoPhb4pJMITv2niUp0aRqx7qs7fYmp1kRHawMwJyAwQ0o5EaOIgQ5uMxv0x2AQsMyP
         waFeF+LKZ4mmdQ2/cPdSiYTsGdrNkh7/Mh+w8iF6qTdX0NpXiYUgRdnJYahQYqtkOblB
         FhK8rvMfpQeWPw6tCGU9SShclvkTlrshP1ZZREbjFzFkvgU3mpHIFRF1SYTMBbdzcx4b
         g2SZ+H8HU3eNeYLbpdEj6BkqCTVu3EWIiY7chaO0r5QGvjtro3WDzUppRZrOE31z2hPr
         814w==
X-Forwarded-Encrypted: i=1; AL+hErHfOFdyT51cyjaQnM5k9jMVleZxV8OBJXrBzQWRlBEIMtwwyiq8kv4jUbLWHEirldoMTLtuqIzkxOL1u+l0@vger.kernel.org
X-Gm-Message-State: AB4q+uFx78nYEzZr9SdOXSxi37r1Sfr3pc9VHQ/uHOIAF4QDwz7oa+o7
	TNETNiuJJHc+2U9q868MVbtrS5xarU2deQ3DH7yof6F6uTaX169CZhxtqzCurl0GyZY=
X-Gm-Gg: AZFdTZczWaEmk1an2x+PCwDQN1Q77C7d6FFOiPm2gjSi3mV/KkoaFP6bC8iBqAhgbDg
	Z/pn4+BxNAcq2ONZ9eANLZE+3/gANWNp+bufMUJvGYN0EIfMM2i95XS534mCjBHvD0NafbDy18a
	c7tUNKrBXD/KKqvS+rfPMj/yrUyc5EHvmWTlqJ9VgLPG+XACl9Tv1aLruE4SttFavT3cdmHcsBi
	6lup5EtExSWF4rtam3z2ld5aP4xyKSRd/vWjUrSVqQd7C0orfyPtqUBZswtoHnOnpmceTTg3Iy8
	ClG9CfCSldRznpw7Z3VfRp4Hm4fN5HovP8CQZvY8khmqakV4LBC8Qt93AeJbsk9YzElOLVNuVCo
	cIgA2NqFLxbjot3Mg7kQonxuBWXWb0OWhHTpma0YArF9kC7qI86eO4XM9NGxGwJPWDf3WsAXxvv
	vDK8CK/YSvJlPddzA6it0AIxijHHER9mvNLEArVz4MuTsKdpVookVvLj6InxC1OKU2UyKCda2FE
	jr25qxrC/l42l0bUaFSX4nDr4ech6ziXq8swOgvWBYBeT8ukQz/oRnxSGGQHC+gqefLeaPSEgvS
	h2NoJYx4VGKrWdCRdveIK4UpCqAUh70nQhqlbdw+Jm6RPA5wUEiRGWpYyj4CuDZUf3CRZDFsRhK
	IaI+AfTbXkoNM9GswfQHRiqQF3Yp+
X-Received: by 2002:a17:907:3d06:b0:c50:5545:b66f with SMTP id a640c23a62f3a-c56bfb6d879mr198934966b.23.1797605513891;
        Fri, 18 Dec 2026 06:51:53 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:51:53 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:54 +0100
Subject: [PATCH 8/8] drm/msm/dsi_phy_10nm: power up the digital top before
 starting the PLL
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
Message-Id: <20261218-10nm-phy-fixes-v1-8-d1cf48dbd918@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=1921;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=GN7z41zDPjT0aarQcyeR74+lrCVO/eVclxg8GyI4++Q=;
 b=ZuGStB/9hrSnOLtn2uF+IFLs/jCMKyN1MHNPTyY7yo11mgQ7hQIvSM/PGTQFue3U9r9XtEAlI
 NoReR5RiXRPDiHpKJ3REfYVJ/3hCCkRxk7rKoMHi8W5Uy5e5pZbTamT
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

dsi_pll_10nm_vco_prepare() de-asserts PLL_SHUTDOWNB and starts the PLL,
but leaves the PHY digital top powered down; only dsi_10nm_phy_enable()
sets DIGTOP_PWRDN_B. The PLL cannot lock in that state.

[    0.507234] msm_dsi_phy ae94400.phy: [drm:dsi_pll_10nm_vco_prepare] *ERROR* DSI PLL(0) lock failed, status=0x00000000
[    0.507320] msm_dsi_phy ae94400.phy: [drm:dsi_pll_10nm_vco_prepare] *ERROR* PLL(0) lock failed
[    0.507375] ------------[ cut here ]------------
[    0.507400] dsi0_phy_pll_out_dsiclk already disabled

Inspired by a change for dsi_phy_7nm by Dmitry Baryshkov.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
index 686f3a02199f..4b4ceceb473e 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
@@ -332,7 +332,8 @@ static void dsi_pll_disable_pll_bias(struct dsi_pll_10nm *pll)
 	} /* else: == 0 */
 
 	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
-	data &= ~DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
+	data &= ~(DSI_10nm_PHY_CMN_CTRL_0_DIGTOP_PWRDN_B |
+		  DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB);
 
 	writel(0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);
 	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
@@ -353,7 +354,8 @@ static void dsi_pll_enable_pll_bias(struct dsi_pll_10nm *pll)
 	}
 
 	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
-	data |= DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
+	data |= DSI_10nm_PHY_CMN_CTRL_0_DIGTOP_PWRDN_B |
+		DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
 	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 
 	writel(0xc0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);

-- 
2.56.1

