Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937196;
	b=ilRHbshmy1HTAeLSM0XFv8AhwffKrkC8LG2GBBvTxJmOEY+2UciWlYIEEdOg6nZEdPtb
	 hcooY3+G3w8DMbewe6hWrppXii8PvWPHwuKmU4TouJ9tOe4BoLoYpzkWBjtgfA3vv/ltF
	 rzD3EM0g/p8rKFO8IInPvsK12Q4yCXplohWAkABgX/48qTNFlMoWDDRxfmeiypgcnU4N9
	 VqKNMt1IOooAW//kAhPNEm4NE7S0OLdaWtuuCsbUC9trnrcspFDkjCvHZm8mqxZuL6dMo
	 js3N7+BKU6I1CuJWBuMOX5P4K6CywX0r3iq9JdRHSLHpov1ivC4auEeiNSfDpHAK7/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937196;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I2cDOS37qi/B6jd4bIavDxi7gMDuEU+oAZoBM4T+eKY=;
	b=iihDa5TNzw6J/yW99l/TgIyrUk13KZuW8+n9BlV4u99vb9mFBkp7kkofNUjbxdMLpw1h
	 RmGqJCQ5BgwkxckGZaiDcLM5T+Er47vBpiLt0QpV11dIbeKMIyGcBPnu1TGwi0AX0Pf8X
	 oqbCaatL9bjsz5B901pT4xgjYzGAeOsG1GIJovb/kl5gq/IowJ7PUHXPhT8fh7UYEa6UH
	 Z0lS4X3s5jPp8PgP10f0gmCe+t3WkubDlzc4gVJlyhgrUoxuo9o5N7p5wHlDLcvujmHpg
	 wbcEBTJTgpFmsQQrTJSEZVVOjklCuaXQIVhmKjBbAxeIKNQ/Qw96Wfzng03jFfwxTtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eN9RoN4+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E89606A31C
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 07:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eN9RoN4+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937196;
	b=ywz0W1JAmVjUXSV4RhvbybWmhjyanZGFzvbdvP+e9JGd/gxMI2fxsZCQIO/01i4kAEUn
	 XQ+MIE26COzk2GAD59gezeU72ewLMmbTSiEyNFDff0cL0axtnbmNwQ2EY+j1FWnb0qLpE
	 1+Q0r/XcjNU733HkhEFBMFaWbJPpfMjgf2sx2dG1ObLoLSPH/xSC9VTWUW4vVGh31V8Uu
	 uQxe7qwrVpJXVthMIyklBYKY+m3N50xUD0Bt+b+EZ5EYHFB1B9qo63wEbw8mfaS5dWow8
	 UasIXcuoy7MK0+SOLCvcEZk/sX3GoHLtCR9gaPDY0yxeVanRb0kqiR5ZnKfDk3CAuJw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937196;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I2cDOS37qi/B6jd4bIavDxi7gMDuEU+oAZoBM4T+eKY=;
	b=b0S6ai54Siw8/iMY10nZJ59lPVd3ZozNeBIJyne9cEyKBwe4u+mU203uST/Nj3HagRzR
	 PI4whnbgmM9xHZ9go2zb86sFToYYI3dWmWJ1Axd6n1aMnmu5mBGzqHRO39Iz4y234yrvu
	 cAH8tdwHnwfm+OF/8KbDNaz7wHqRjyMAtjDdxZsP+NOaynduEObMBorW0IuwSaAdCtjM0
	 nxdkP1vjxai5nimE+BbN7I0HxBOtT2qtiveGYDEXEriuIpJlig+4ne5L9N8VMRd2/QRg6
	 NlRlb/qGSS8dgQqc2SsYCKFGzjU6GdMWcTIWR6V4DNDlRxWAtEf2YPU5iPhn0ZP2Zsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 875DA1F00898;
	Sun, 29 Nov 2026 07:26:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937196;
	bh=I2cDOS37qi/B6jd4bIavDxi7gMDuEU+oAZoBM4T+eKY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=eN9RoN4+Y02iAY6/qUXhRT2FhFHVR0wX6xrf8im6hCS4OVsKhzPywWrksPgFx1IZ1
	 ezQNGpI5EvTsunBxmInmqsmZh6eb8+IbH8Up3YqNN8gP9/ObpFtRlqXsS+a8Inj2q7
	 e+8eahvk/89bmTk0RzfdUZBhdFxNvz4mk/na+wun27UP2JnIHH/NVGDH9hrFlrt0bT
	 TMtl5+GFrofJjxmfKvGjTCxJXY328pS0Zkkrty1Zz1UNlSJagKfiidzfcplw10kOGe
	 hyUpigS7ManI+ctaTkiUunx2wULw1j6ifVopER+wL6eyuUYLuTri/8itEYLJnaX9Gx
	 wzyEDcRVUcToA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D9DC54E382;
	Sun, 29 Nov 2026 07:26:25 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:26:23 +0400
Subject: [PATCH] drm/msm/hdmi: Do not put runtime PM in detect_reg() when
 resume fails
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
Message-Id: <20261129-s2p-c04-v1-1-3eeebb302b72@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDVpmxJcRSy0HYwF0kEk0rsrl
 l/yv3cDYyBkaLIbAp7EtC4JKs/ATf0yoiCfDFrqUildC9abcNIIY33l+9qownhI9RZwoOt7arv
 ffNgZ3f7OIcYHIcaWtWsAAAA=
X-Change-ID: 20261129-s2p-c04-4bd8da94154d
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937184; l=1680;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=qHCRxk+S+Fi/MMDBn8fpVw8gUIN7KlSmmXCpe3b2Od4=;
 b=kX05ueCKtflYTz7Js+2PeE3r8ADQiuyGjq2bAFzDU/UNVIlZGyjSyXJpA116iZeQxXehYAMnh
 yuCo2lVRCo9BumtFRkHqS73TOjUexr+TzPYvxS8a8SCO8QF0aXyl/V3
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

detect_reg() jumps to the out label when pm_runtime_resume_and_get()
fails and then calls pm_runtime_put(). The failed call did not take a
usage count, so this drops a reference owned by someone else, or warns
about an underflow.

Only read the status register and drop the reference when the resume
succeeded.

Fixes: 81aa83419706 ("drm/msm/hdmi: switch to pm_runtime_resume_and_get()")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/gpu/drm/msm/hdmi/hdmi_hpd.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_hpd.c b/drivers/gpu/drm/msm/hdmi/hdmi_hpd.c
index 2cccd9062584..03e33ece890a 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_hpd.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_hpd.c
@@ -157,13 +157,10 @@ static enum drm_connector_status detect_reg(struct hdmi *hdmi)
 	int ret;
 
 	ret = pm_runtime_resume_and_get(&hdmi->pdev->dev);
-	if (ret)
-		goto out;
-
-	hpd_int_status = hdmi_read(hdmi, REG_HDMI_HPD_INT_STATUS);
-
-out:
-	pm_runtime_put(&hdmi->pdev->dev);
+	if (!ret) {
+		hpd_int_status = hdmi_read(hdmi, REG_HDMI_HPD_INT_STATUS);
+		pm_runtime_put(&hdmi->pdev->dev);
+	}
 
 	return (hpd_int_status & HDMI_HPD_INT_STATUS_CABLE_DETECTED) ?
 			connector_status_connected : connector_status_disconnected;

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-c04-4bd8da94154d

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


