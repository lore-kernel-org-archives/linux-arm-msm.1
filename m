Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260024;
	b=eCKzUXG6MLy115YpZCA2M8PAfkslQsghToqfvnbfO4o6YgRrIZmlAnIdjgfP7qDICO6L
	 ULqU/2VlUBV//Q3Zz4Bww8ktkpYPUj0WNjGjg+DXBwWX3zmakL7XrHTS1sv8L+bUKifzG
	 44GYgaRLxbtIJHuqy/ZH8lBGe/AxrHVNKttWwipwFQlWtS3igwPGg4T2FGFWuQzS+IUcf
	 G2IkmykvYE00mqTjIWMpW9Un6AOvy0kKJ1/NNjnEmrsEBTKXfq5f7PVU1vwru4lJKr6T2
	 dqAWRrWIk3h5kjn/MaA7GZRydNeYM20SyHEpUfS3uVtLqBSW5P10IeDiiJ13LKcMN/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260024;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=;
	b=cXQQCewBE8z/wDX9CNkzL7sfQKHnAJJHfWa1xppk2Dm33ybmDYq6abDj9cI3Obz7I3nM
	 /z72J72O+ispHuQRA5qd12mnw7vs4fKo5cMZFFRC70uc9kPqtL/ycNImc6K29RoMKsP9u
	 xpjXCE3nVVIj4d+3C0aRsG4prOmD8prkwRmciwoJEdzV9FMG0wM931ZJUiIrw3m1v9TgE
	 1/oS976h8HKtatLIoIPBemlOU3CIC9R1GRoOnPwqTGTU4z4oC7yX8PmHtMzacb8vyCsmz
	 i3R4gXuuzaVDgzRj56HVi/2dGMlA1HW9BnoqNv5aEc75UBaaG4jPdVVpC/mwut1/+SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="c6/hokSL";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EaIZ8nb+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B633E606A685
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B633E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c6/hokSL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EaIZ8nb+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjt9D367554
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:53:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=; b=c6/hokSL9TvCctnF
	zfp1++vNu3kNSY9hlSGIFu9xeoNkuC7IyNbDh6FqVXnuBiAHee7DyGOuV84Vf5Yq
	0QfIBRqZtQ0zq8jneowZFGX0D3z7cTEmZsnTybdvYOrXdXoUDCyyzW75Qvq6J788
	eQBLgTH4s0nviRjzagdFAKsoONjZvTamjiOTCijwrw9D41sd5TGelAYV22UA0rvI
	10b/oaUSFR9PzKmkEb0MJFXIQR1JGWZtpP33eX361KnvfljOLu2RK+cM+9OE7OJF
	jTlV1a45avb/rUSxhVJVbojDpFDcACOYs6t5ZQMLKxm60OR1q2vugP/J+6J0wsJD
	8NxVNg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2ha71-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:53:42 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so62594b3a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260022; x=1797864822; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=;
        b=EaIZ8nb+qSZtPfwM13u8WNwTF09NaiDodWyWzDD5wHqUjNkGWt0tbWbPA4XgGDVEvN
         PFvdrc9QRA7iSugfu1qKsuhgHYbSvtKpTnpbEWFR6CrU0KQYo2GMDpRRIp08K0uHHyXH
         0YfEuyB8U8d765uHZVHlG3WP+cXbDBKdVF5zXblP343e1RshX/cODXR/O0fI+h1U+ThV
         jZaM3XE2jbuKTK/MEIhSFI4DFDfRvEFss4z+hcabVuCinCpF27iueSQK1LXlIqgJaKlw
         OC+5I+o+puk+cnUqADRf6sg4MTKW9q8Y2zxNWe3d7K2wxVHBtVaUDAJ6emsibJd+ApNm
         1FVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260022; x=1797864822;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=;
        b=wVMmdfFEwLgbSevRDaZK/WaXI5ik8b0Z9OsTTsSwqA0Cj6HCwoDpKsSl2pP0zeVXRO
         /09VpMarF/bEo7nM5zuisCaLLG1XSqyyAvwTa6wvWBzCcqws9xfCoZ/Ogw5XhW0iqgqP
         dm6Y5gjC9MN2IFg9wZFWcpiEi8Dy2VeAMRs0XAbeyMDXy4RMXW7diCWOAk2ZFdv1c3VD
         KCZy9Ev/m+7HIF9hd/BWKgQ6IqOebJGRPzPO6Qp1Fm6yQ/v3d6+0Y6YO8DSSXYLaMqBT
         XW9Yix7q17ySthGZCI6nbEE2/wss+CUx/bswNUwZBBOTABJiceoX7vDJvN93FiacearL
         0jfg==
X-Forwarded-Encrypted: i=1; AL+hErGSgHeHjftu14FVi+hcfK7lOpCKw3Zncby5oIOLKAYCo4o+vL4MlocWOFZ/30ajjpVQ65HEzmWLsEy1rU7u@vger.kernel.org
X-Gm-Message-State: AB4q+uGjnObFoRby6rilB7O8tXuW+KJDuwW4mOCLCyHBgg7EhRhSnE9S
	w9xHD+ePNQooN2hTrBJTYRRVuuBQJJmZGS2+EmWMl8UTD979ayXj3U6838IJVCQ8QX0VKzetfzl
	ruONRt59pz/F06q6OIhxfOfQ/h8BJwjwgwvKWPPanFaxh4//hwsvDF3YwYCdvfqj5Gq1F
X-Gm-Gg: AZFdTZec9QpbleZYmCP2oe02LBwVE56mPnkNU1Ag1uRW5lUJcKmgVbxWQCOS1dblL/y
	WcjSjKKor4eJu4HLdZLdJy2Hmva8TRmcLBCqz9haj/dZGvlwLMzFmi6p27NYWy+80u19sNWzRkV
	p0rPA7d0cfhEZWJhUFmGhmFn50b+A6XDbF7XGEhpHE4ahSW3GkbtuEgXChi3PGepHtWKNhpvKL2
	JfObtW2i1tbHrbIrkqmd+k4Tg1ybUSlTfsjxLoJGV4bOaBmEqdTF4zTihxd4F9av+GWhomXxgNZ
	VMS17AvIbSPdYLEI8r8uo79N8FNZf7CrGmCzc5YM8dvqpRgxatLY8Es0/VcbdM0U2I4E9VD89IQ
	i3w+NsxOFpvHbkjnjTsg/QikAWesEwL1Oyck57yU/vyvXgkQyVIJbCg3HFi4G/R9vSbkOqk7b57
	YfYTU=
X-Received: by 2002:a17:90b:4d84:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b92b2ec5ebmr156900a91.27.1797260022143;
        Mon, 14 Dec 2026 06:53:42 -0800 (PST)
X-Received: by 2002:a17:90b:4d84:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b92b2ec5ebmr156869a91.27.1797260021544;
        Mon, 14 Dec 2026 06:53:41 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.53.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:41 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:09 +0530
Subject: [PATCH net-next v5 02/10] net: phy: dp83867: add regulator supply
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
Message-Id: <20261214-shikra_ethernet-v5-2-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
In-Reply-To: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=3213;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=jQNQlA9dq6kjGwrdhAwRCGfA6ud2KOs3osJw+oIMTK4=;
 b=IXqQv4xl0/ArNumQjYsAxpR5Ax3hikOHh/mkvfVG5rMwQrwyRh63NE5tdvq6okJuEFKROYNXO
 5s7OZDFhW2wCSWqmk0l+b73kY7+oYTVmkWD8YEOB/VGblcRSdvLGOgA
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b2002f6 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=sozttTNsAAAA:8 a=y6wJ1eYo4dAahB2yVe8A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: R2xKdH4KohNOnOffTHRizi2d0GRuB3Wz
X-Proofpoint-GUID: R2xKdH4KohNOnOffTHRizi2d0GRuB3Wz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX2dK9sHpgdzLN
 rkLrMkOo5INob1Yci5bfEQDn9WYC7woGsx0uTxaXPior7kONM/lZune5DjF5B53xX44Mf8udkae
 LsEbGUuWXioz43e+Yfmx+sRnC3t7Y41kk0vNoZa4UPkZ3Wi84qojT9GTT5iVn6m7RG7ooX27VK7
 d4iUr24QRWbmOC2M87Mr5UhJpN9CSHAzZTvCAiDUvnLxaIoKVzfShMcwxnFOF8queQAp8CjGCzM
 07WMX1K9OCyVz9Xhx6k9pY6QtL10CCR0grVUyegkrUYg7sOq7CbC9qgYIoaToMPJ1eNzB0hYmhg
 KvVgG43ghhnsSTzLg6PmC17PbCuxyokwM0f+jIO3dzUttYASkzEySwszBDM9zykRe0PwoSKUyMh
 JeJjPD+xoEPjC8vmamdfMZaEo47W1bQT60ooCDgHIHENxXc2Mdv2H5dRgpVamzngmE3DbvgMGbk
 TLrowpP4cGX/SiuJW3A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX8PZactPaUCnW
 n5gv/RCT6knqINGWXh/nhIhgeO51t0V6M+iRbKcaMzfz5Wam4p0D48OAUb8XTgUet+hRna6iA3/
 cBfYqODYW9T/tXyZdjiL8SllJXHfouo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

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

