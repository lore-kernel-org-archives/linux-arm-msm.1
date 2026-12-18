Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587787;
	b=RIXxpGLmPIqsAsEIDjqvrUJUGsp3f4dIdLNkrWXRBsVzZQzAimOmlHeYJby6xkocrPrt
	 oB+avu9cRbm4bP1wUTtnnbst/GyyzRaglV49Ba+HN2IZdJr63zBn3w5zWtJ8Cxjdy/mSl
	 DytxVthA/iqUhiLk7a4DTLFg50e0pEoRjfnNVbHkTdiJKj40FiQ8LTk4ltcOyTZW/Duat
	 TWJGBL8MayRdZlPm8pt3WDHh4kQ5/jcF547wjQlhv2K+b8e6GplBE5z8zjJAtK5dY3x3h
	 xsYTFLngMlAdDyvLO4t6G5OW+wEPr5Vp6AiMLqPR2X6t1hsXFkCXsUupG710IrTMmUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587787;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=;
	b=uDbvx3rT/OCV+VpdXSaBxWb1viSeoszdq2BVEzdMopckdFmaJ5iSzSU6TDUYrtu7zPGg
	 a2T5HxJLP76zfKrRDMARPjib0WLganELszcxL57P8lmg3T8feCLL0Ed5NanvzWiIah2DT
	 tY3JR5kPM0/4Ua5F21MNHKeWm0uTvSSKuZF4tZCg6fb8GUWWsGNKsxj03hdJ30CsBY4ba
	 At6GVzHSkPXNhLo2XtQ53KjZmGmn76bxkjSncANDsTRW5Knsnlq3SYGI/vM7cMiegEWhT
	 AyjFt4x5EJhwiVNtBj4E9/kvmCiB1juC+kHwwfxzoSNkHitYcl1v6V4Bhslm4wP8hSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g8d28aJK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dwENIunf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C661606A336
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C661606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g8d28aJK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dwENIunf
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q96Q2015425
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:56:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=; b=g8d28aJKOtr9FymG
	9ghLPDHrFgewHBlNbPOlSSvXuQHI2rjPO53sBs1LL3iMONcXpSp6vHR5D4yrymwb
	a/T5WDRZfA32XYYUXSr0dqZLKQw0eJcoYJ9mpAf9WNWsYsHArsoVxcVQYKDbHCqL
	jDsx8vk0NQ3bjH0ssz5OSJVGuHmOwGt8Cdewmkw4dNlcYBflKA0PkOyTP1ppgTnd
	Pe4YT3AUwlv6yxdqWlewCZ+QBMYEMVfucLkZHGdFcGE7+zAk2xXF52lW9NjGO/sT
	6BmTw2k2LWwd1qnTtB2Ktr1hbPp61q/i+GJBDLVo45W1gKOvn6ekeXp6lPI+/x2q
	xvaKqw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab2ec-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:56:25 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f5319947d3so26729215ad.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587785; x=1798192585; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=;
        b=dwENIunf2ab1MmKMkb8A9ZDAhqe3p4Q8WQDq05ftw6sIB91DfwpTYSXTy+5tE52xmG
         /zRpQH0y1VGnntoZVLgGIQ5i+qbkoyPbXljXDde4zEdjmL1N7K7dUHeMpa2JpddZ7Efj
         t1IlqOUxrIWSP4z2TWCsJISyHGA/EAfSVDzmH/o+jHaSFKi8r81oK1Z+Tr6Q3b1JsMh4
         893TRlRCqyLZ92rFEyeUElmHHaen5gv8n7tiW92SCfsF5hvQcJ2CAucuSH3l2Qn4ooQ5
         ZDoAqFq10PfRol3m6OAGV14Znx5bfL2im9hXREutIS3XyF49lwfTfLIDR7zbWLYNZllk
         pZ4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587785; x=1798192585;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=;
        b=OgxpwW3W3nqqHUlXyc62lt9cHGx3cXmq3+6IezZP+GO0qUjU7Ar8vRlTNtIzceD8JL
         EDrS6K2+dG/ft/UCEfUSMOnNTa6/3UcV4/VAggXhivlQZmMTkdpeR/DFKsn3RPybl24w
         qdKCGUXMT3N+I3P9jpIgFCcofpi1Zza0qI61NPSwyly09UihYxicsaCYxLoxABJaL+Uy
         TXHm8dTMB+Qw28s4Gn6303ghuvnCYVEszGVn7K+Y1zz+IAWi2+pFHgnzEJSaTUVs0u5O
         L3GaGS+SD33n1HZSXe6s4EDbESPRwVrkJL9HYWuuSlmToGuCxPG/d8ZfpfSEMWg76pFm
         blZw==
X-Forwarded-Encrypted: i=1; AL+hErGhaPNuskXzcLy3NhYWLnHDUTQ/A2aJdGMZNgaM1uCjX2btPL426Qlg3qmmG4BatO/FpVTnAwzcXmVQOvVG@vger.kernel.org
X-Gm-Message-State: AB4q+uFVkIuCJ6uY4bVx0EKfBOXszG5uphcX/d9jg91wRollSYVZnCGV
	MUydngEdJEvwc5XoE87gNC8zxDlZJMGuLRWc8mJXrHRu800jLOv5DaBTELZYNFaxE957/nVkCp0
	MFNviS83xA6VfjMsVtrVzlx2DWZTZsV2dG08jDUn8IMuQejH1FYSF5PPbQ+JtqKwM+IHB
X-Gm-Gg: AZFdTZdbHbmK2RzfWkN6+iVUiTB6oOTEL4NZw7x6tNP9iRzA3PqsAUcL7PhED5I+QxW
	zaX97BeC6TBNSfTW/KDEWIgjK3kXZdGGURSjlLu6mOwhdbBZm9BX5cCRzyiQzK1ooJtri6jFqcd
	yfcmUh6LIS09hi9h6bB6bj1WnIdlmzqE297QcpuXdftovlkuN2eYIb4X8vqX8cY16oOxwT1WGIX
	JVkTxFndtj1KlhCUZlvq6soOWWqgz7XaIgpnNhEcOepeHMLNVGbm4Isgqm4KwNEwQ/zIxflzmfU
	n85BHfXYON56yl8BQK/u5ZwqFGY6tYE3o68YzCgx5x1g8fN9qKgMutKuxizJzYYwEgtQwj/UT7d
	BwMKQxHTBNxF0ncHujGqCMlISorzBYZwmCSch9d/97Ox7CHUXF6klRTV/Y8iPuWN7sSFjxh0ywV
	b9Jnu2ZoMqA7V9
X-Received: by 2002:a17:903:240b:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f548cc549emr44709845ad.37.1797587784777;
        Fri, 18 Dec 2026 01:56:24 -0800 (PST)
X-Received: by 2002:a17:903:240b:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f548cc549emr44709565ad.37.1797587784245;
        Fri, 18 Dec 2026 01:56:24 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:23 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:45 +0530
Subject: [PATCH net-next v6 02/10] net: phy: dp83867: add regulator supply
 management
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
Message-Id: <20261218-shikra_ethernet-v6-2-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
In-Reply-To: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=3213;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=jQNQlA9dq6kjGwrdhAwRCGfA6ud2KOs3osJw+oIMTK4=;
 b=Y8bJxlMFKoP8XDNDZu16ZuH1ArX2B/a3cMiifeN0dcJQwydeuRyR17IsJA3qRgdXEXdvXQ+VR
 CLMy7tTC3UUDkrTPejmpGD+IGTdm7itHb3WJNYYkmP4i4Cav5mNQNqF
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b25034a cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=sozttTNsAAAA:8 a=y6wJ1eYo4dAahB2yVe8A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX2aJu4BlfvsXt
 aoCtu+pFI1AfaHSUas8Q/EZYileax+FI1koC+U0GNklT+toZJESKB/o+i/7L41kyuCMmfrsf693
 q9ZZ69y9rc03q7NWV83I+Pdh7JO1DEQ=
X-Proofpoint-GUID: Us3cMOnikjmYx75hH3sgfUlwHMsRShf8
X-Proofpoint-ORIG-GUID: Us3cMOnikjmYx75hH3sgfUlwHMsRShf8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXwQ1PVjukaI1E
 NhjDva9BEzFoxxbmVq9AMpbT0VncvFjY2dMi++S4TQebwp2bKCEKsys/nRvLqV2pEBp0mTOFTQx
 b/m4XbMDdvjyyPu36UljWSYGOndf3DATDItejwRVlM0BOT03RXXHCbaoqUMSSIBOpzKdjany84v
 pQn3Gr0i4tt/VNFT1GmXSP0xOZ2jKKr3LGkrvUWWbv2DRd4I2R15fTIfqTSx+eqlEKLZs7uK0VJ
 kpfAvfvNRebJZf5RZ4yPhGJuw32IfQ7Z58+/TYoAqyc/uN76ObAWIwgPXnEOifgYGY6slC/8goW
 0VRcilB17+lZr5dsm/wkSxU6x6IozpEZ0vA6I/3JNsooSElUMu2z0FHWWZFI+ZUhbCLRVsMLFiN
 cPD6r14ktN0mu5U9hdt/S8KC2d9CFk52oUu+RppX9GnKTi25DD11Yr6ExElwTZN+5h7El6drltf
 ePaXLKwrteV/WIpNlJA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

Some embedded board designs use GPIO-controlled regulators for the
DP83867 power rails. Add dp83867_power_on() to enable all four supply
domains at probe time. Absent supplies are silently skipped, so boards
that do not describe them are unaffected.

When any supply is acquired and enabled the driver sleeps for 200 ms
before returning. The enable vote does not tell us whether the rail
was already on, so the delay covers both cases. This satisfies the
post power-up stabilisation requirement mentioned in section 6.6 of
the DP83867E/IS/CS datasheet. No delay is added when no supplies are
acquired or CONFIG_REGULATOR is disabled.

The PHY driver can only enable these supplies after PHY discovery.
Boards where the PHY cannot respond on MDIO until it is powered must
provide an explicit PHY-ID compatible so discovery does not depend on
reading the unpowered PHY.

Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Acked-by: Andrew Davis <afd@ti.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: made the commit message more verbose to cover concerns around PHY
discovery and supply-enabled delay which were raised by AI review.
No code changes.

v4: Sashiko suggested adding a check to skip dp83867_power_on if
CONFIG_REGULATOR was not enabled, to avoid unintentional delay due to
its code stub.
I have kept the Acked- and Reviewed-by tags since it's a small if check
requested by the AI review. I can drop them if required, please let me
know.
---
 drivers/net/phy/dp83867.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/net/phy/dp83867.c b/drivers/net/phy/dp83867.c
index b4b4931c6f8c..ed8b3089e8e0 100644
--- a/drivers/net/phy/dp83867.c
+++ b/drivers/net/phy/dp83867.c
@@ -16,6 +16,7 @@
 #include <linux/etherdevice.h>
 #include <linux/bitfield.h>
 #include <linux/nvmem-consumer.h>
+#include <linux/regulator/consumer.h>
 
 #include <dt-bindings/net/ti-dp83867.h>
 
@@ -730,11 +731,45 @@ static int dp83867_resume(struct phy_device *phydev)
 	return 0;
 }
 
+static int dp83867_power_on(struct phy_device *phydev)
+{
+	static const char * const supply_names[] = {
+		"vdda-2p5", "vdd-1p0", "vdda-1p8", "vddio",
+	};
+	struct device *dev = &phydev->mdio.dev;
+	bool supplies_enabled = false;
+	int i, ret;
+
+	if (!IS_ENABLED(CONFIG_REGULATOR))
+		return 0;
+
+	for (i = 0; i < ARRAY_SIZE(supply_names); i++) {
+		ret = devm_regulator_get_enable_optional(dev, supply_names[i]);
+		if (ret == -ENODEV)
+			continue;
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to enable %s supply\n",
+					     supply_names[i]);
+		supplies_enabled = true;
+	}
+
+	/* Datasheet section 6.6 suggests a 200ms post power-up stabilization */
+	if (supplies_enabled)
+		fsleep(200000);
+
+	return 0;
+}
+
 static int dp83867_probe(struct phy_device *phydev)
 {
 	struct dp83867_private *dp83867;
 	int ret;
 
+	ret = dp83867_power_on(phydev);
+	if (ret)
+		return ret;
+
 	dp83867 = devm_kzalloc_obj(&phydev->mdio.dev, *dp83867);
 	if (!dp83867)
 		return -ENOMEM;

-- 
2.34.1

