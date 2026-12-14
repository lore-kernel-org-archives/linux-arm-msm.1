Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216031;
	b=H/lDdgWXpjzRmts4M7EDJxxBxJqUnTjBQRGFznR8UbJAcsj/Y9zXYalBPo1uBUd4lpA9
	 BFNPQbzfUWq/mPwrdpS3JWwycPZcPZ+1nQxU2yTpnQI2p4JhFpuiMbJg9NsoQhB9Lbila
	 APBMvlv5Tg1JEX2lV0vnacJXVIO9VXv6TpeYXT3fUrpub9fahEZ9vaXsI5xywy9tWR/dU
	 Bban57QMGrydYplfd54sArenEai2VaNgNdckNyNb86PvHyd7fbA2HaUXwWj18fdAttqPP
	 DaJC4pWZionGlfwvtOYXFoZRQ+KBwoabey6cBhumuARI0W+FlwfSxH2ca2A/3mav62Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3aeZU5V/XO73XwvJDvn1mRasbwOedCbg0FCYumXjLKA=;
	b=ZbcIeOa8oli6wSDr/E+FKAk0r2+J5lUvKwDq9ztcrh5mmvj0Uq6DROPxe7lVErxua7e8
	 1Y7XQMEhb7a8/7KWeaf2EqXW/UyWZ/u3bCj4WV2nMy12mk5qkNYq7+Pi7Y7XNQkBhXNuu
	 xkRsk3W6q8RiPpUi1elcI97o3sHUwFxd3o67BFSfBCWQ+ofz/JmsxVS+xRdt9aCXKag33
	 dUbBTy0fPYLCZAnpQXpqy6C8Ppey/GFz+SktBpDKwZsfbVj/854O2BZo73sD1+Htsua4c
	 FsC0QASZbGuaWQ8N9NsxEg5oLBaTaRXGLDBYdAhzHt7txUR2vQHCc/o/MCxQNGJ/9Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cagwqE/d";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D41606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46D41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cagwqE/d
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b5f0fe6f68so402392a91.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 18:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797216030; x=1797820830; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3aeZU5V/XO73XwvJDvn1mRasbwOedCbg0FCYumXjLKA=;
        b=cagwqE/dZoWdxdUWv+B5R+Wxmwx2ZY2OX5ngTpEd8HsH2Q5OCJnCPHGoZgINP2hp02
         xRZOTyzFuWUcqitA8xj/ENpLMrh4veHjBcjEzpR7ei4JaMnPm1ErsyHuGxwrfHj45p80
         nxxS8JKyVOSrGyANfQPoAZMmGbYrqQbjZ50HK7+b8vmP3W1uYLdCckgZgZ1JHRqF3zR4
         umN6MncTtcB0R2ZMTsjgEeQEDIE8tqHBJH1WRp3gX8oF8QRHjo8hYK2OW464iDL/JbGP
         iRIzF6KIcIl2KjD+GIjB7ZJTJgLH08cXRvtuLSGBRiQM/68+jsKDJMCT/IYXAFCBMa6m
         WpHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797216030; x=1797820830;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3aeZU5V/XO73XwvJDvn1mRasbwOedCbg0FCYumXjLKA=;
        b=zGTC/9pHJH4kGXp7PM2pevaUB0PBOi/P/qhlKTf7PShGnWpwjZKph2BTvFK+lTEnts
         /R0PgY9056iltLtq4Lhz5ICAmPqNU7ELjSn6/L4A/JRgOcE2ulOtC3tX1VHJ+XdklBEh
         uAKh3EbYllbN5tgHIlUTEiU6wwFCE4APPzT0tHAxdYKFHZlxuVTPsnhRbqvyeVM4CTXp
         RMYFhXB8XWn7NhXuZJ7ZCVZb6Vpzo8akU8EzXQC3bZAm5jaRaIZ036Y8Y3/3hOVySt6u
         rA+VyrAJSsJZTswYZ3VIoty9Zxd8qct41RejuE74vrqMsd9iHaYh5eHZiUF/3TZfQ0Pm
         rRNQ==
X-Forwarded-Encrypted: i=1; AL+hErFj2gSCDc0dHLAqECAyvIaP2PAqZCutDZu7UG2ViPcxqjydrjjTnN3KNy4RzA97aAARaJ64JyzQiyDyTcVu@vger.kernel.org
X-Gm-Message-State: AB4q+uE62lrw6UMlmGjUap9q08eCCc3ELGSU6yzX4qStJFvAzfRVqUpN
	DGkiA98N/Yms5D0q/Y5/e6O39TVJkvrQ2EwIHT/OR17qIupHVXvRODic
X-Gm-Gg: AZFdTZfNLgMfCAaN/VmxRClpDiWWkNvlC/L4t4ZKB0tVPJXssG7oGEAVxw1dR/eCChG
	bGzBQygA5k7J82W4DxGbnW6cWn/Pp+z0FU9lNM+osoKfM2y+IwfN/m/mgnQIwGizs9/zD0C+NDB
	OK5P4j/PRfbHokOTF4fJDL0yb63i+2XUV+9pfXvwFsv3JY3S9ZK1C/w2cz1TudrrGym4+jDxi1U
	zaCPAC6Rev9t3hl9+OsBq7p+dJih1tJ6rJcqGYdpkIL5MGAbmZGoyyRVuFZV2tmLZdwn1xH4Hxu
	lIVaZadHgKlSjq13txEJv4aIijY+mlwz3u8W+b639357TsCVAmASvRtRmFBWiJV3oNHloqxOhnZ
	i5V9UYDdoQjnppuiahT+RV33RQjrp4ih5RmURB+paG5SpjrEbn2ypOT1jFK09zLIdUhMPcBRCjM
	O/3rrT82WxSychIlNapZq/I/NYvuIEpI1EGrU8kSI8axZ+BZNVyVC2ND2+mh0EPUs/uxhgTXRii
	M1D81hmDmFllZQH00RELfIe5IoNPqDPPIyNhH3y3tSLBfg58zByBauT08jMMjWw52Oy2YpBi3+D
	teTMkeqyfpW+CrrN9CI4aPPBOM84l1GNXHHaEak=
X-Received: by 2002:a17:90b:3b44:b0:3b4:9d6:5be1 with SMTP id 98e67ed59e1d1-3b8c95b1b59mr11868887a91.4.1797216029650;
        Sun, 13 Dec 2026 18:40:29 -0800 (PST)
Received: from ehlo.thunderbird.net ([66.23.165.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448ad718sm2180710b3a.11.2026.12.13.18.40.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 18:40:29 -0800 (PST)
Date: Mon, 14 Dec 2026 10:40:24 +0800
From: Adam Azuddin <azuddinadam@gmail.com>
To: gollusciolorenzo@gmail.com,
 Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_drm/msm/dsi/phy=3A_Unprepa?=
 =?US-ASCII?Q?re_iface_clock_across_system_suspend?=
User-Agent: Thunderbird for Android
In-Reply-To: <20261213-drm-msm-dsi-phy-s2idle-iface-clk-v1-1-b5069d3abf52@gmail.com>
References: <20261213-drm-msm-dsi-phy-s2idle-iface-clk-v1-1-b5069d3abf52@gmail.com>
Message-ID: <9C524CA4-FE97-46C7-B497-52C16317A028@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 14 December 2026 6:44:41=E2=80=AFam MYT, Lorenzo Golluscio via B4 Relay =
<devnull+gollusciolorenzo=2Egmail=2Ecom@kernel=2Eorg> wrote:
>From: Lorenzo Golluscio <gollusciolorenzo@gmail=2Ecom>
>
>Commit 0b3ccb76b95b ("drm/msm/dsi: Fix 14nm DSI PHY PLL Lock issue") move=
d
>the DSI PHY "iface" clock to pm_clk so CCF runtime PM toggles it before
>PLL clock operations without acquiring prepare_lock=2E
>
>Because pm_clk_add() prepares the clock at probe and pm_clk_suspend() onl=
y
>calls clk_disable(), the iface clock stays prepared across system suspend=
=2E
>On Qualcomm RPMh platforms (such as SM8750), disp_cc_mdss_ahb_clk descend=
s
>from bi_tcxo, so keeping it prepared pins RPMh xo=2Elvl at 3 throughout
>s2idle and blocks XO shutdown and deep sleep states=2E
>
>Manage the iface clock directly instead of using pm_clk:
>- Prepare iface_clk once at probe (with a devm cleanup action) and keep
>  runtime PM callbacks spinlock-only (clk_enable()/clk_disable()) so CCF
>  provider runtime PM cannot deadlock on prepare_lock=2E
>- In LATE_SYSTEM_SLEEP_PM_OPS, call pm_runtime_force_suspend() and
>  unprepare iface_clk on suspend, and re-prepare it before
>  pm_runtime_force_resume() on resume=2E
>
>Tested on OnePlus Pad 3 (SM8750): bi_tcxo drops to zero prepared consumer=
s
>(xo=2Elvl=3D0) during s2idle across repeated suspend/resume cycles=2E
>
>Fixes: 0b3ccb76b95b ("drm/msm/dsi: Fix 14nm DSI PHY PLL Lock issue")
>Cc: stable@vger=2Ekernel=2Eorg
>Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail=2Ecom>
>---
>Tooling note: AI assistance was used during root-cause audit and patch
>drafting; all changes, cross-config build checks, and runtime s2idle
>verification on OnePlus Pad 3 (SM8750) were reviewed and verified by me=
=2E
>---
> drivers/gpu/drm/msm/dsi/phy/dsi_phy=2Ec | 94 +++++++++++++++++++++++++++=
++++----
> drivers/gpu/drm/msm/dsi/phy/dsi_phy=2Eh |  2 +
> 2 files changed, 85 insertions(+), 11 deletions(-)
>
>diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy=2Ec b/drivers/gpu/drm/ms=
m/dsi/phy/dsi_phy=2Ec
>index a14e71d8c=2E=2Eef3ecaf99 100644
>--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy=2Ec
>+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy=2Ec
>@@ -3,9 +3,9 @@
>  * Copyright (c) 2015, The Linux Foundation=2E All rights reserved=2E
>  */
>=20
>+#include <linux/clk=2Eh>
> #include <linux/clk-provider=2Eh>
> #include <linux/platform_device=2Eh>
>-#include <linux/pm_clock=2Eh>
> #include <linux/pm_runtime=2Eh>
> #include <dt-bindings/phy/phy=2Eh>
>=20
>@@ -610,6 +610,16 @@ static int dsi_phy_get_id(struct msm_dsi_phy *phy)
> 	return -EINVAL;
> }
>=20
>+static void dsi_phy_unprepare_iface_clk(void *data)
>+{
>+	struct msm_dsi_phy *phy =3D data;
>+
>+	if (phy->iface_prepared) {
>+		clk_unprepare(phy->iface_clk);
>+		phy->iface_prepared =3D false;
>+	}
>+}
>+
> static int dsi_phy_driver_probe(struct platform_device *pdev)
> {
> 	struct msm_dsi_phy *phy;
>@@ -682,18 +692,25 @@ static int dsi_phy_driver_probe(struct platform_dev=
ice *pdev)
>=20
> 	platform_set_drvdata(pdev, phy);
>=20
>+	phy->iface_clk =3D devm_clk_get(dev, "iface");
>+	if (IS_ERR(phy->iface_clk))
>+		return dev_err_probe(dev, PTR_ERR(phy->iface_clk),
>+				     "Unable to get iface clk\n");
>+
>+	ret =3D clk_prepare(phy->iface_clk);
>+	if (ret)
>+		return dev_err_probe(dev, ret,
>+				     "Unable to prepare iface clk\n");
>+
>+	phy->iface_prepared =3D true;
>+	ret =3D devm_add_action_or_reset(dev, dsi_phy_unprepare_iface_clk, phy)=
;
>+	if (ret)
>+		return ret;
>+
> 	ret =3D devm_pm_runtime_enable(dev);
> 	if (ret)
> 		return ret;
>=20
>-	ret =3D devm_pm_clk_create(dev);
>-	if (ret)
>-		return ret;
>-
>-	ret =3D pm_clk_add(dev, "iface");
>-	if (ret < 0)
>-		return dev_err_probe(dev, ret, "Unable to get iface clk\n");
>-
> 	if (phy->cfg->ops=2Epll_init) {
> 		ret =3D phy->cfg->ops=2Epll_init(phy);
> 		if (ret)
>@@ -710,8 +727,63 @@ static int dsi_phy_driver_probe(struct platform_devi=
ce *pdev)
> 	return 0;
> }
>=20
>+/*
>+ * DSI PHY is a clock provider whose PLL clocks trigger runtime PM on th=
is
>+ * device under CCF's prepare_lock=2E Keep runtime PM callbacks spinlock=
-only
>+ * and drop the prepare count only across late system suspend so parent =
RPMh
>+ * clocks such as BI_TCXO can enter low-power states during s2idle=2E
>+ */
>+static int dsi_phy_runtime_suspend(struct device *dev)
>+{
>+	struct msm_dsi_phy *phy =3D dev_get_drvdata(dev);
>+
>+	clk_disable(phy->iface_clk);
>+
>+	return 0;
>+}
>+
>+static int dsi_phy_runtime_resume(struct device *dev)
>+{
>+	struct msm_dsi_phy *phy =3D dev_get_drvdata(dev);
>+
>+	return clk_enable(phy->iface_clk);
>+}
>+
>+static int dsi_phy_suspend(struct device *dev)
>+{
>+	struct msm_dsi_phy *phy =3D dev_get_drvdata(dev);
>+	int ret;
>+
>+	ret =3D pm_runtime_force_suspend(dev);
>+	if (ret)
>+		return ret;
>+
>+	if (phy->iface_prepared) {
>+		clk_unprepare(phy->iface_clk);
>+		phy->iface_prepared =3D false;
>+	}
>+
>+	return 0;
>+}
>+
>+static int dsi_phy_resume(struct device *dev)
>+{
>+	struct msm_dsi_phy *phy =3D dev_get_drvdata(dev);
>+	int ret;
>+
>+	if (!phy->iface_prepared) {
>+		ret =3D clk_prepare(phy->iface_clk);
>+		if (ret)
>+			return ret;
>+		phy->iface_prepared =3D true;
>+	}
>+
>+	return pm_runtime_force_resume(dev);
>+}
>+
> static const struct dev_pm_ops dsi_phy_pm_ops =3D {
>-	SET_RUNTIME_PM_OPS(pm_clk_suspend, pm_clk_resume, NULL)
>+	RUNTIME_PM_OPS(dsi_phy_runtime_suspend, dsi_phy_runtime_resume, NULL)
>+	LATE_SYSTEM_SLEEP_PM_OPS(dsi_phy_suspend, dsi_phy_resume)
> };
>=20
> static struct platform_driver dsi_phy_platform_driver =3D {
>@@ -719,7 +791,7 @@ static struct platform_driver dsi_phy_platform_driver=
 =3D {
> 	=2Edriver     =3D {
> 		=2Ename   =3D "msm_dsi_phy",
> 		=2Eof_match_table =3D dsi_phy_dt_match,
>-		=2Epm =3D &dsi_phy_pm_ops,
>+		=2Epm =3D pm_ptr(&dsi_phy_pm_ops),
> 	},
> };
>=20
>diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy=2Eh b/drivers/gpu/drm/ms=
m/dsi/phy/dsi_phy=2Eh
>index f5d3e806f=2E=2E376f0e9e6 100644
>--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy=2Eh
>+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy=2Eh
>@@ -96,6 +96,7 @@ struct msm_dsi_dphy_timing {
>=20
> struct msm_dsi_phy {
> 	struct platform_device *pdev;
>+	struct clk *iface_clk;
> 	void __iomem *base;
> 	void __iomem *pll_base;
> 	void __iomem *reg_base;
>@@ -123,6 +124,7 @@ struct msm_dsi_phy {
> 	struct clk_hw_onecell_data *provided_clocks;
>=20
> 	bool state_saved;
>+	bool iface_prepared;
> };
>=20
> /*
>
>---
>base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
>change-id: 20261213-drm-msm-dsi-phy-s2idle-iface-clk-8ff9eedd6a83
>
>Best regards,
>-- =20
>Lorenzo Golluscio <gollusciolorenzo@gmail=2Ecom>
>
>

Hi Lorenzo,

I believe similar patch has been applied to msm-next [1]=2E

Would you mind applying the patch and see if the issue is fixed on your bo=
ard?

[1] https://lore=2Ekernel=2Eorg/dri-devel/20261006-dsi-ahb-clk-suspend-fix=
-v1-1-67da848e1b0a@oss=2Equalcomm=2Ecom/

Best regards,
Adam
