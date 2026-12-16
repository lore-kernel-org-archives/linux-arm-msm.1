Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417179;
	b=IqvW2VoUACxuG7ZLp7C7at4tmfVVfL2mgLHbvSVeOIsMpbRpVfKRSCFmLc1OECSxt/YN
	 EX6scjfyTXNdy+TVy7McYpx0Uecj2T4M6e5HIHXuHL8braPirJt1xrfEuT39FJv83qs2V
	 jDwFo8iIDI7CWnK+eb8m3CveS3xnXzhwgyo8oeH+bjmOTzrwB6180a5erEiVW3OVU8JmI
	 DyPbfvdjq41xqUZVzrOD1sdFl4RFmdsIQ4WshbA8H4m002xZ0almE11VMLNXs5coXLE/V
	 uYmH4D7TP46PXNakRrR2VFX9vlvG2YwODNJJ9qOuqoMWh2zXk4PHikxGO7IS4Q9AeEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iqI23iLlZC3r1a2TmyY5rvs8rubynmZ77j2kJp+Oja0=;
	b=OODlx0vTSQo4D0pFqIP5pWE4CJLE79n5FRJK+68G/wMTYz7LdUwKpj1+JTTBwUdKsp2v
	 1Y0WVzfijgtGZvIU83tlNCf0zRFNmjYNmRW0Ni/G+019AjPPXxNjk0v62BmzOjDlw0CC7
	 fbPtWGqvsI9PlxFAuHndIPK7lDkZGwRuQqRNafGyZWSF+94Y30bO4J2xiI/cGtJaZQL87
	 F+X2ZzECRbzWlpdWxldlSnzeEmfIcMhG9mcQI6p8SDhR6DJW5JpavioiifBhugxqabOB0
	 zcD0qNsPKo/W9u/WhzbL7ghpJeCmx0cZWT0fyIi7W5f/D9cH9twk7t0zue3c+CksCfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="sDMy16/n";
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E4E606A681
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E4E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sDMy16/n
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so2424814a12.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797417178; x=1798021978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iqI23iLlZC3r1a2TmyY5rvs8rubynmZ77j2kJp+Oja0=;
        b=sDMy16/ngZVcB+rpPLvtn7i8zxQYQ6byOaWtXoSHqcHlEfZN5cYoYaO7RDZtSIhitE
         7QXUEprSf3Cbkz2vvYqQUsjewQ7PJbBFREyfI6RnXS6kX6MVG3KqRjAnzxDKB9zMwYZx
         j4COUiY1BsGR0GdpIPNAi/eVhE0NZPLuN/81U9fl5Ut8wgfkByjkhvvrokVjFB1HQKf7
         U4PqYzK4bm4smvtIqdBQhv5ZihTlUys7aP4JzNH4OC+Q/n6FbdFS46217re3oIozDnxi
         XJKGtOI9MR4wrM1kKuhAWWztWGG00ohTE4mDOlBlNpvA3qyoL7ktP/XKeqmI+AnXpKTR
         nZ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417178; x=1798021978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iqI23iLlZC3r1a2TmyY5rvs8rubynmZ77j2kJp+Oja0=;
        b=eqgZbAdhpbQXTsHtuxRB+4XyxzlSlsoT4bKHTInxF4Ll6l4MkMB6CnrqDjqxnOg6Cw
         FUozTv4J+MbL2v7b/RIoehrZWEUH0x95leE3ct6XAlYeRk6FsUKgJSHn1pAjKZFG3IU+
         Bw1xiMyJ+DGDNBO69zOrsBBYsICia0JD7x8+zlOSKMwK9M/E8wZPNcZEf8hZ7zKiQRQV
         RhMlhwQ5LEvPAX3QqXNtePpLa2i2lepl1HYx6+6xH9hN3rNCSnCjCu7kCRok1PRizEAp
         pEvDVHeZwj43sthTcfg7ddc+YFMNZ1AvxGL8qXXOtxDbRM0Z1foyupZb3Fb26qGK18P9
         3+dQ==
X-Forwarded-Encrypted: i=1; AL+hErGDFADc7CEdIvStNmw21uDfcLQDn0J5zrj4JeumWWkcOENPp/ad1rV5abG+LFv9rKBiPWFmn82S5BciAmeI@vger.kernel.org
X-Gm-Message-State: AB4q+uHDZegdXLATWU0q/efZwIfseCkiXDL4PB1ddDZr82zOBYev/RtB
	JPLkMTWx0G3fGRvHYrGD4uupj9MsrVI0qDROyadLGXs/JKG/zF3+x72weffUgFzFToY=
X-Gm-Gg: AZFdTZfbd00qRWG4gSLjlI3UsKzJ1U1tebJHy5bIZXYKOL0AQmtqaC1Lg57t815yRYi
	q4GMsUT14qKewdMEwd4zy5IsVvaNO7B5BCW4P6Jj1i6xs0lzxY5sWIsqrwnGPcMeasLIfXadAAg
	az5ofZOqNXH7RT58gCuWFbMvtVOBXKMg++HqqsaVkA911rvgmvYFC1W9UenIO/m0szz8WbLAboA
	UlY8KsYQ+0isnJPfMyQcDOB73kT2dXFfro+3pRp33vPR+kLlzKj838sGwlR4Z+p/EXehzgZo+sG
	CQHO9DeyIXsLH/GqXvKfWKWUWQldJmebKF0mKMhg32CZEilZzNdFAWzOp3A3cEeGHDnSLKU+5te
	eDu8mmzfbXQQPSDG51jrIOrdE+6GIuUY2Bl/74DEAP6p8kn4jXxsCYppEFznMbqm3p+ckj3EYzw
	yBBmkQn4hwvN7GshChyBtsglYfUh9n6ykeNOMyi4ECUFZ3H9htcnb0KOqWkqT9DcMNpSnidhEwL
	kB1iNzZre53+O1TkaHbseer2nkTXBMoucmtDkTR6sOkjg/iyh+Rb+8wYGCXlqlommtkY6WEcQgU
	FkOg8ANaLFzftCgUaFWsvvxq54ude13RReAWrA==
X-Received: by 2002:a05:6402:4594:b0:6bd:304c:688f with SMTP id 4fb4d7f45d1cf-6c96048dfbcmr1151011a12.8.1797417177669;
        Wed, 16 Dec 2026 02:32:57 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm1607006a12.17.2026.12.16.02.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:32:57 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	linux-phy@lists.infradead.org,
	jonathan@marek.ca,
	lumag@kernel.org,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH v3 3/3] arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs
Date: Wed, 16 Dec 2026 13:32:43 +0300
Message-ID: <20261216103243.345527-4-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216103243.345527-1-admin@mswin.me>
References: <20261216103243.345527-1-admin@mswin.me>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Both SC8180X DSI PHYs are v4.0, as described in the downstream
SDMshrike device tree. The generic qcom,dsi-phy-7nm compatible selects
the v4.1 configuration in the MSM DSI PHY driver. On the Huawei
MateBook E Go LTE this leaves the panel displaying noise even though
both DSI hosts bind and the CRTC is active.

Use the SC8180X compatible with qcom,dsi-phy-7nm-8150 as the fallback
for both PHYs. The SM8150 v4.0 settings restore readable output at
1600x2560 at 60 Hz.

Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
v3: Put the SC8180X compatible first on both PHYs, as suggested by
    Krzysztof Kozlowski.

The visual comparison used a local board DT on v7.4-rc3 with the
SM8150 compatible alone. A probe-time PLL warning remained.

With both local PHY compatible overrides removed, the only changes
from the previously booted gaokun2 tree were the two compatible
properties. Both PHYs remained enabled.

An arm64 QEMU test on linux-qclaptops b46f2b89ca3d unflattened the
DTBs as detached trees and used the registered msm_dsi_phy driver's
match table. For each PHY, of_device_get_match_data() returned the
same configuration pointer for v3 and the previously booted DTB.
The old generic compatible selected v4.1. The SC8180X string alone
did not match. This did not exercise PHY probe, PLL lock or scanout.
The v3 pair has not been tested on the tablet.

An OpenAI coding assistant compared the sources and test records,
prepared this patch and message, and ran the host and QEMU checks.

 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index bbdca7d0..1b8e2417 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -3183,7 +3183,8 @@ opp-358000000 {
 			};
 
 			mdss_dsi0_phy: phy@ae94400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,sc8180x-dsi-phy-7nm",
+					     "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae94400 0 0x200>,
 				      <0 0x0ae94600 0 0x280>,
 				      <0 0x0ae94900 0 0x260>;
@@ -3253,7 +3254,8 @@ mdss_dsi1_out: endpoint {
 			};
 
 			mdss_dsi1_phy: phy@ae96400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,sc8180x-dsi-phy-7nm",
+					     "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae96400 0 0x200>,
 				      <0 0x0ae96600 0 0x280>,
 				      <0 0x0ae96900 0 0x260>;
