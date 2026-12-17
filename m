Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466375;
	b=J8MkkdGtJ7HOPiT6pqQ6erO2rZOPMLJZwGhXbXQ6BYizt0j2sIYez2hbLDCbTo83vWZF
	 S+3kEvVH6uFzPO29LXbqVOVo6bOinmSQ+/hGzJwyUK7MyNuwYBxdVsszhiDeov80ojm7s
	 dN2C+ZHaYhumIyBljUgT2sTffp61bw/ixWZSLmDuWiChDxfPYUdQgYjK/WYbRtWTCO5xx
	 yU+PM58Mpz64AgmDoyY8GC0yZnSyhAQis5ES5CXi9nzPoxixw2hrPVeLAX0rmzTLCt51p
	 XO6YejJUthH+zsb24HGJiolRQbqTOufxYcHV972CJbDN5PBF2ZWBF1FKKokltH2E56A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hGhwNMpNznSCUlWIGXMiv26ryyZC8J8ybE5rMbtApPY=;
	b=OC5OVBrZiTOvy1ndZ+uzxegGuw2c6B/SUsnLwkntVWGUXaN9HZzMuvOnzbmUqAQATP+q
	 N7gdd4ONdNPibKEeGBizvacjyj/vTRWE3WVRL28j+r3WjfV8JGKymzxcWXL8qPUIb45Nf
	 XrzMNV7EpZNJG3+jp8lJdW9n5HPYQsJvFWPbZZl8nH7x32Vp3nkve12CWBL4Zww77FIae
	 +zElTgfpD5G5zIQ7p1BzVvi0Bfg91o9nPl4ZoCzH1MqkTao0Fe5QZ72i/4CA76B3HqoG9
	 ZFojOptWx2cttiiaDj4tTPwOask96Ximy80QhBXuVDJbUX12CQa+JCVJ0mI7tyd+/EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="SYU/53J9";
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2FA606A688
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 00:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C2FA606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=SYU/53J9
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-483d290f398so73490fac.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 16:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797466374; x=1798071174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hGhwNMpNznSCUlWIGXMiv26ryyZC8J8ybE5rMbtApPY=;
        b=SYU/53J9HxBhA/Tk910A8jZOpvYEhHFYGHybLphV3ckZa/8JViECtcmyhV+jzt0vjv
         Vt/b3vmErtRWLA3TU6YZiS8CthZvjs+1/zXTz9Rszla2eOhJqv+Vsam1U9HveoGZiAPE
         h3NEvoY+SLmh2gjVbTBm0HGJ1RDbZEJgRKtLu9vjlqWtlNr0YNJZ+8sIBpy1rvE8zSUG
         EjwoOjNvXYWf0Al6IH51i8UJ7K26yl59FL6rA8jk+WMFYmz1dh+QPtbPuaKAt4xWNFLy
         nJMsMMgH+VU5M0sFF0qmN1pTIT8kPs0p+1R5i+AVECQKLo/MobuJPUb5EHpNXLnuDWQJ
         JTng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466374; x=1798071174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hGhwNMpNznSCUlWIGXMiv26ryyZC8J8ybE5rMbtApPY=;
        b=2AI1yofUO8slOGaQITDX8ss0mICCj8J1zECO4LtdMdr0FETpHaU/bSzJpMBsIdYCnC
         JF5XV5qA7LrUigx0S8yiLozoPz6pQpC6xy4Yw/edQnZCRzvcefSPNF/XAn2tirMoHw0e
         xcl0WLAsMQpEdaDSInUf8wwrtB46RzXXeABz8td7v+IRWVTe8PU2Q/Qj9VbKrqD66xrf
         px3Rwqbkebavci7qql4xYdqTcqpzP+nDVBmCxv2z0R0+53R52KSf0b24sz3VKJAR9F0S
         DqQhPaExXH0xNu4DPu4bc/x9rpAx46cTMyfoTI4TT+NH0MkN21EMjWFKuCNeV7AwLJhk
         Wy+A==
X-Forwarded-Encrypted: i=1; AL+hErFtMQmbuTduu+lzdE2OeSkoYmUQXY3RhBLcvGp+H3di5KvlevSpO3fwQA+xP1B2hiwvfAXFgiWpUkdIZ2Ev@vger.kernel.org
X-Gm-Message-State: AB4q+uE09FbKqbtIt+pL2gyM/CS/n4dCOabvQBAUBeE3Uj+gmXab3J6L
	scAw7PMWRvJ9pOTvshtQY+bsYUjpRN48tIkRqBa9az3Lh0Wd3xvCrc0fC3RFf8/MDKk=
X-Gm-Gg: AZFdTZegWeegHayP4xYWnyjw2sBtsPZqLqbPsoVfPm+jll1VJb0tfWTRmrllMVtcbdD
	cU+UDtuPinHf4F3//sfyPoI1yaNvRGAJp3I0hVHkEh+X9yETgOVUWO8P/LkJCqRItQcX6iCxDue
	70QwthyHTmFQpuenVsRcCMdNn5svvGjZIp97vSRzbgQxETY0Lx2y1rQDvwkPaea3HQC4dcajLxh
	3t4hYCV5gPAmcvOXLmJCu1g1mnw+I1wC7I/iQO6MqdcgxCEhfCEBJTpLiw0VIyQxnzjFjdLFkVp
	GzVGukQkqtvCIGJj7b2et2NX44jy0TucsYpFAX8wOIAFYcbd0jHLuPLgpX5xElRyHgoRRXgGF5w
	8522N+1NTYY8xxQMacjY3q52AQjFFCzrwWMW6x2eluZDn+rj1aQ30iErLArDuS0tKLKF7gTwtQS
	7EH+RoHK3xZ5Hu70aTV1vHMBdBr5TPqWKKmKtQncrJ/arhB+IjGV35A3PvpJ//eaGo48L2IU3yx
	yxyP8sOBbfmtjn8kXyyfKjxiO6+Q1B2vVX50TjSFw468wyF/59AWnTUR8U7JmljCWbQTaBWcqVd
	v0TB7g7lV5Vq/Y9yQpE1X78vgXHh9c7MzPcZ/fnruvPuhHzVL7UWFHgCbw==
X-Received: by 2002:a05:6870:ab8a:b0:4f3:4881:9d1 with SMTP id 586e51a60fabf-50c8bcc2968mr29748fac.25.1797466374373;
        Wed, 16 Dec 2026 16:12:54 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm6077088fac.2.2026.12.16.16.12.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:12:54 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk
Cc: Daniel Thompson <daniel@riscstar.com>,
	ansuelsmth@gmail.com,
	donggeunyoo.kernel@gmail.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	devicetree@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: [PATCH net-next v3 2/2] net: phy: qcom: qca808x: Add regulator management
Date: Wed, 16 Dec 2026 18:12:47 -0600
Message-ID: <20261217001248.2558159-3-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217001248.2558159-1-elder@riscstar.com>
References: <20261217001248.2558159-1-elder@riscstar.com>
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

From: Daniel Thompson <daniel@riscstar.com>

QCA8081 appears in embedded board designs paired with GPIO controlled
regulators for its power rails. Add logic to allow these regulators to
be turned on during a probe.

In order to avoid the complexity of tracking state for suspend with and
without WoL we take a tremendously simple "always-on" approach to
regulator management, essentially relying on BMCR_PDOWN to conserve
power when the phy device exists.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Co-developed-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v6: - Added Maxime's Reviewed-by tag

 drivers/net/phy/qcom/qca808x.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808x.c
index 59084c03e7a95..ec05b77b99542 100644
--- a/drivers/net/phy/qcom/qca808x.c
+++ b/drivers/net/phy/qcom/qca808x.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+
 
 #include <linux/phy.h>
+#include <linux/regulator/consumer.h>
 #include <linux/module.h>
 
 #include "qcom.h"
@@ -181,15 +182,43 @@ static void qca808x_fill_possible_interfaces(struct phy_device *phydev)
 		__set_bit(PHY_INTERFACE_MODE_2500BASEX, possible);
 }
 
+static int qca808x_power_on(struct phy_device *phydev)
+{
+	static const char * const regulator_names[] = {
+		"avdd18", "vdd", "vdd18", "vdd125"
+	};
+	struct device *dev = &phydev->mdio.dev;
+	u32 count = 0;
+	int ret;
+
+	for (u32 i = 0; i < ARRAY_SIZE(regulator_names); i++) {
+		ret = devm_regulator_get_enable_optional(dev, regulator_names[i]);
+		if (!ret)
+			count++;
+		else if (ret != -ENODEV)
+			return ret;
+	}
+
+	if (count)
+		fsleep(phydev->mdio.reset_assert_delay);
+
+	return 0;
+}
+
 static int qca808x_probe(struct phy_device *phydev)
 {
 	struct device *dev = &phydev->mdio.dev;
 	struct qca808x_priv *priv;
+	int ret;
 
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv)
 		return -ENOMEM;
 
+	ret = qca808x_power_on(phydev);
+	if (ret)
+		return ret;
+
 	priv->led_polarity_mode = QCA808X_PHY_LED_UNSET;
 
 	phydev->priv = priv;
-- 
2.53.0

