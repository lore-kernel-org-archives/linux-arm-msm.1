Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605511;
	b=PWV4Qlu7UFkUfp41mbR2sh4HynNkb+ZQvLn8ZeQLZZo7B7VmO8sFweh0Rxq9gzP8sro/
	 +SyzMyBRp96Ol2L2pGk5uZFhjTDb2R6MSGO0D3rvRv2DRG/uPVlOQdfUvB5DBrJQa9nBU
	 oLKW4k7WvgMSS3eeutikppz0wERjsQqD+yO2VXdU3I5JF+VeUBPFJMs6Jfq7QI0jCVWIo
	 6loAlH3if6m7pjwYEGANNiy+1+7hrcztwjvxC7rOD6msOiR8P/rCGLIlN9d9LSpKTJPLW
	 Z3v5AH6lEm39Qxf1r/oQmfNywqyCaVnTRgoN2gQ76/ydwwwFwPdCpeGddHrQpbkIO6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=IngcDAmLtlEj56bGcNY3RpKMzucBNirLY8C2bJLoVnQ=;
	b=gecczaWpUPwoHc+9bjQQ3i7O+80IDOyR/O8GZOpXep4BpguKZfzh/Ye5DJyFRuPun5+Q
	 NXdvzBDL6hByg5Mf46QKeAgScm0vVkp7pyvZgkn0StKUJ9V6AWuW2zVax+bZtMyVonUCR
	 p06nwSrHPox4foiLnsIUZzDV4AjN76keShXKCNwISzgUB8TYpYHOiYqMEYzHYTTxzUblT
	 zvD9c7eoR/8BHXcKmbzBbKDIQb7c1TygcIN1fl/op+jy4iw1x7eKIE+ZCWoDE93Ybu6rx
	 3wAjG+wafIj9fmLItkwoFIkIy/MBJlSiq83bAw9KCgCptyquypbvvsR4fiNg2T7J9XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=r11Hn0j5;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FE7606A331
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5FE7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=r11Hn0j5
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso1082314a12.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797605509; x=1798210309; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IngcDAmLtlEj56bGcNY3RpKMzucBNirLY8C2bJLoVnQ=;
        b=r11Hn0j5geT6Flbu6PRmfLe6KFvRK7bhxUKx6l5yqmKD0/aHIQhqLCCFqBNtStKCcT
         4AJ1XKUDrN4zpU8y4Ge2/mEPrpudGo4gtFPtpnLWP19iLjeTDC0Xa1vMvWBeldFX0osV
         TtxU0fsk5cPl1Exur/H/kvlW9MLtbkFCK03rQ0wlbscDPfyMxYsTEzyzAI6yS5XaHHvX
         wAsluzHHALcHt/FszQ06mWNXovFAXvO5IjMzmlnbmUc4SGJSNXv2EGyWcoSblyXcdQio
         0XP4uQD/aBVVRunYX2n3xZP77G3rjzxMs+eZK1m47QzPa1fc8TiWOxjqOyX2pvTM9vAU
         HE6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605509; x=1798210309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IngcDAmLtlEj56bGcNY3RpKMzucBNirLY8C2bJLoVnQ=;
        b=FKegDkVHrTNpeLCQvsoDDDz5Xpxer1z7jC+QqlRk5wq0F8GBcFC0A5jD/dpYBdFgJv
         U2ttUVTFmG+m4hpHFFVTKltBP4Hd34jRQZjkSrrdEcNKHtf+rdtF/9fIZOMNjYhHHibs
         hXFHtuuQxIUEgS66azEZFH4O7Zt7MXDM6AP9jcg/KNo/1pfLMYGbrfIQZpZqkZNU7NYc
         FgP22rHQFeL/pi9L75/5y0RkHRDp3kMHl1elCY7xyHTGAkLSjQAjcOlYFIfAln4rCtWI
         mxnV3a51/PkOW6bdEPz3pVcUSQ8bOJsiQyBHjQPmeW0NaK1f7uAgmubOvrc8Gfp4/Z0F
         zI2A==
X-Forwarded-Encrypted: i=1; AL+hErFi4MIcup/xGogwLRUoZZyPheW1fbWX83u0mzMs1TjtZseeH1JTzS30B1sUrVaaiyvWfiqsg79LPHiV7tCq@vger.kernel.org
X-Gm-Message-State: AB4q+uFvXk95FGDk3I1/q9r2gOZJthwrmJe8M5npAMsydj6PQikqrIe5
	NNjmQ41+nXCHZ0OKLjYrBNiLd0KJbLMlc6YscseD/98H8UNYwBeT9Ii/cBAY5keUrXg=
X-Gm-Gg: AZFdTZeLqDORAQnvHyemPHqE9oclm50pVAN/B18oJbgG7SoXG0tLFyNvc5MgS8bExc8
	bSqgu8EcOKwpJbkKDN7L3nTgyJkquhiKwdr8Lj8beCNzJ3WsOrG5uXCKm+AFDkkouqyfufuZaH0
	n/mCS3XTAbr+scMlF2ThVUzRGByY38kYLSZCfs7P7HTXrRP7JJE9Sfa8PiHL2IPD1+O5BRPRVLb
	puBJnj2IRYzmEVgobSxemoQUmhkG/4+S3YeiuLWnLGWmxjxrBECeLlszybtJRTsgv1JCoAvyOfq
	3b07ByfdZ4LXvCLgD3vf+qijwl1wR5JXJ7aenICJWwb9iUYWprpGBeC1LVGOJAZLv6whjE3ubL3
	/49mTaJfs7Zj9sSSqX2HNEnJX6zzraAEC7QkMJgNyfqTlNxDnqJBLQ1s1t+npqV6vhvhdA2l5Mf
	doU3GEtsstZ+QVUf3uIcwOy82IYsfrHSbkxSku9YtzfihJaUkK+Qs9J0Y/jTgCUKkadQ3OIzfI2
	G9PBQ4gCPQMyefw6q5oxF+9pOpID0bha45oUBf8rRIK7/MZYZi72ioQU/kuassbNvslW1wv+RQp
	eITYug4Zn6vcxvCozYXhhTn5TKU+6CIDIGedTl4pKVTdr8cLbrSl3/IyDA61OfwhShSMms/OT+v
	9P+Cex0Q1jCykHFi+KJfh9zcXnTxD
X-Received: by 2002:a17:906:e10a:10b0:c50:8612:d441 with SMTP id a640c23a62f3a-c5991236552mr5444666b.21.1797605509216;
        Fri, 18 Dec 2026 06:51:49 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:51:48 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:47 +0100
Subject: [PATCH 1/8] drm/msm/dsi/phy: Hold runtime PM reference during
 pll_init()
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
Message-Id: <20261218-10nm-phy-fixes-v1-1-d1cf48dbd918@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=2504;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=HW2xbLE9YCUzAK+tqH8SWljRGttZB7IrOOnMq4+kya8=;
 b=m2gIy3l403IbddaToCPmImBeFKW2ZqWsSWlTT0eb/SgD78CtGVrJf3YSeiK9CIg2GYKDEMJ+m
 Wxs9yKuqmd0DzgZy4HIgsj2+YuWO8vDP9aKP7XZhIIzfryrcroVTh0H
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Commit 0b3ccb76b95b ("drm/msm/dsi: Fix 14nm DSI PHY PLL Lock issue")
moved the DSI PHY AHB ("iface") clock to pm_clk runtime PM and dropped
the dsi_phy_enable_resource() / dsi_phy_disable_resource() calls around
phy->cfg->ops.pll_init().

Although the Common Clock Framework holds a runtime PM reference while
registering the PLL clocks, ops.pll_init() implementations (such as
dsi_pll_10nm_init()) also perform direct MMIO register accesses after
clock registration returns, including msm_dsi_phy_pll_save_state() and
dsi_pll_10nm_vco_recalc_rate(). Once CCF finishes registering the clocks
and drops its runtime PM reference, those accesses run while the PHY is
runtime-suspended with the iface clock gated and read back all zeroes.

On 10nm DSI PHY (observed on Fairphone 4), dsi_10nm_pll_save_state()
then caches zero divisors for bit_clk_div and pix_clk_div. When
msm_dsi_phy_enable() later calls dsi_10nm_pll_restore_state(), it
overwrites REG_DSI_10nm_PHY_CMN_CLK_CFG0 with 0x00, triggering warnings
when clk_set_rate() walks the clock subtree:

  dsi0_pll_bit_clk: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set
  WARNING: drivers/clk/clk-divider.c:146 at divider_recalc_rate+0xb8/0xd8
  dsi0_phy_pll_out_dsiclk: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set
  WARNING: drivers/clk/clk-divider.c:146 at divider_recalc_rate+0xb8/0xd8

Hold a runtime PM reference across phy->cfg->ops.pll_init() using
pm_runtime_resume_and_get() and pm_runtime_put() so the AHB clock stays
enabled for all register accesses during PLL initialization.

Fixes: 0b3ccb76b95b ("drm/msm/dsi: Fix 14nm DSI PHY PLL Lock issue")
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Debugged and commit drafted with LLM assistance.
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
index 300b4a37e598..f46a44ea0eff 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
@@ -808,7 +808,12 @@ static int dsi_phy_driver_probe(struct platform_device *pdev)
 		return ret;
 
 	if (phy->cfg->ops.pll_init) {
+		ret = pm_runtime_resume_and_get(dev);
+		if (ret)
+			return dev_err_probe(dev, ret, "resume failed\n");
+
 		ret = phy->cfg->ops.pll_init(phy);
+		pm_runtime_put(dev);
 		if (ret)
 			return dev_err_probe(dev, ret,
 					     "PLL init failed; need separate clk driver\n");

-- 
2.56.1

