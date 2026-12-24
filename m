Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089456;
	b=hyPnfyncEgmR0yydlDyi16r/8fYZa4Ea4A4Xi8D6Ow8kFDBne5+64N+JCsPU4PMT6TmQ
	 aYrXE8URuP/cr9gdALJ5J7dXfahprSdVK3nFt8/kmvFcnbnDLt3J3Zzc5Nv1XXu5azYGk
	 uB8nlYzZKI2azEEuMRK36CiRAt4lSktDL4lkdMOgWSuqntpu/OEl7RS2TXH4nwYmo0Ljn
	 dMjI3/xlZ5+6K5i+eqR21zGNNNMtRQkpPjAOM8THOgVCudgqK4OQqtffqh62eSZ8tX4pz
	 f8jtcHiqaWLoJmiMMUTxNkIicotQMqimwBKdM6H9AU61sQtgEJ90yf+cRs95dNhIWJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089456;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8dNUdNysFEXVOHwzSy/LoB7goM60/t8br8CEF5spbmU=;
	b=K7UEntZY7k1ARQFTtaFZAHBjKo25xacFuXUUTqi2nQvYfnVY/k2LGBElKcAz7bL0He+R
	 xbM4EpFhiPXCaXsF/pkez9/k9dz26pH/mXNdMP1jsMZWyCTRw31+3s4foLawRToYG0Gpy
	 9vASkSX20DSzBQEWdtquo0yiWgx1NioHL9xMY5Y7CPfq880cdF3m9tHO6boKpSEvuQeCD
	 o0U1SXq2RF6Tyn9yKjSqtwjU/pNQHZgKYQxscplYzoUzhmIgc8MkXblHDltjWDEMQwMIW
	 GvaVsRvgUS7iRzhYhHsJdV+ZUc/7dUdbzT9ZP1zHgW94OMsyvsJCIKrd8j+xeNE05Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Q3q8i/wO";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i5u5ccgq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C02606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20C02606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q3q8i/wO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i5u5ccgq
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO40F7i2087328
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:17:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=8dNUdNysFEXVOHwzSy/LoB7goM60/t8br8C
	EF5spbmU=; b=Q3q8i/wO4yOdrhFWzp73IFe7rZfLQp16MY7WqLUmT5jNqfzGv15
	cctQ+a3J/bNIo1VlJboUM5bs23wyxH0hDKO0gRoTLegfAlrpwfpS51LkMksFJYn5
	7EQtx3fte8kQhidWt6Y8THtfSqv2GPwGvjAR3fdkC5jNdAvoMshf/kab12Q8y5/4
	9OxQ9uaown2JVC+1RU5/K+5GpPL/uEw5EBLVG56m9QxXJoVvWz6zwTy+GO7x04Wd
	N7oSK4vHlE1TuOGheqIIFPi82sLudJMgkZzFX0XiSP/OTR5gmtHcIwM77ypC1IFt
	nn7tKnkek/dr55rLoflFgYdHggpgOz/Ixlw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw713bs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:17:34 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1383723dfddso3417576c88.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 21:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798089454; x=1798694254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8dNUdNysFEXVOHwzSy/LoB7goM60/t8br8CEF5spbmU=;
        b=i5u5ccgqVGIBJQs89RKSvGoW+S+m1OxCoX/3Q731POazrB1K8d0drTQpaWEf33YYuy
         OWIOM/FkE5emo0Jd4qsxS2RIg/WMiq4miTY2TqgJxqctvudqb1KQY18QcZt3scZel5un
         XeAFIe5VNjQtNXz7FNwrQZWGSjLUK/Mz/rmKF1hOYwU6ndvOx3dtkCjCMfkYZBZfzBQd
         pspVpk3R4S5Uv0Ef2zRc/DI0PF797n3eL9n1NqtWpqYYoo6O8o+6VhQjQGD2OJPKiWH9
         XVJWJbFmG0dIlmzQAf3/RubJ+oWNPHClTHvj7jVYf8n5nS+MRpTtdmDCB3zSqnWdkfqY
         Fg1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798089454; x=1798694254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8dNUdNysFEXVOHwzSy/LoB7goM60/t8br8CEF5spbmU=;
        b=NXvWRWz/726oF04wtVKyrRXoYlKwVQ2V6cZbvhlgMwlOAG6vKSLNIEyrWM7RyEOVHz
         7lAPptG38TgxNVaaGt9dWbW0yyXzlAJ6qNpgrJTnV51adp2CYEhVgxC77c+xSOIKaC+o
         rAA3u5gbM4qg+SbtQ7L1mdV24SQ5ScRJDfqF10cVQ9uQnROb+oW3ykAH30IFtL2hoXpw
         d4IMNxWU6lp24gro5IQ+S0BVAqgYfRQiSlxnozGA7H336mKAq9xu33E2EcvF7bznhnpc
         ncJxzX5nj/gHW0NiPNINiHPOJaimhrQ5K1yhvdEFP2zgb4AD621NlBphhuLy1gdt+CTk
         JRrw==
X-Forwarded-Encrypted: i=1; AL+hErFE8FKqJl1iDhnPbmQ9xOpnp9hCs86wpqHmHqaM+Kko8Y7toh3zGGZhopfFAb6C8CwjaQDTvR4JvZNaJC/z@vger.kernel.org
X-Gm-Message-State: AB4q+uEZZ3JsYElHZ232RnyL7ZSo8M70vX/MnmVxV21hJbyiZnM1RD5H
	09hboPZ13BtuzFlr/C7LXBYsPy1lGTGwhyBo+3PDi/mXd/NW1yLMpPkmhC5j3RroCw3l0DSLVM/
	ZIyo1HZMWo+0fwJ3kKLzQQhEfQqUAUm0A3tCD7+K7CykgOAiu1tU3jbB5FvTVPMdEGy3P
X-Gm-Gg: AZFdTZc9H4Q9UhW7cNKb8poWWG6GMFrekwY+wGcbo7ONhtAQKbZY0u3/ZmqgYtZ2xpA
	FClmT+MgERi1mPKiL0RxprOYfDw+NV/6SxJ2lnLaF4VEwt93LP5mIT0GrfdJ+zJd8/uj+WD29PB
	VQlWqx/gbvzOhU2K31WMMZ/iEYltxebjwPTB0D7LK1JX7WdAnPgdahksSf/0YbUUueC6r5gIyS0
	exYNfltMgfV6+ygyHToY0SdEidUxBrBrreNEaUMJRT8JNPAz5/bB/EFssRAh+B3DQ6qJtgilxF7
	gqILXSAVfcaXbYcfywn284cu7FdWkbXAKrgRHfiZDdp1HL/8rRhZfKcEy6W/ITda7ocCq5KRKf8
	+4rjqZkQlYaHkbEtURKXL8O7CulnejEazY5MHPxnhqyucBL6olVqO5vlkNay+3daAYP3XpAfuRR
	FqaLQJ9dL658D7ez4DcqyigpSzSu7YIbs2X3IXXZrKwis=
X-Received: by 2002:a05:7022:b149:20b0:1b6:1da2:c7b2 with SMTP id a92af1059eb24-1c9b8372267mr6800292c88.30.1798089453677;
        Wed, 23 Dec 2026 21:17:33 -0800 (PST)
X-Received: by 2002:a05:7022:b149:20b0:1b6:1da2:c7b2 with SMTP id a92af1059eb24-1c9b8372267mr6800270c88.30.1798089453096;
        Wed, 23 Dec 2026 21:17:33 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm54410514c88.11.2026.12.23.21.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:17:32 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH net] net: phy: aquantia: read AQR113C abilities from the PMA
Date: Thu, 24 Dec 2026 13:17:15 +0800
Message-ID: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: LH3fP0S_l3xuOuSzyPUIy9G63Fo2Jq2j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMCBTYWx0ZWRfXzdFH2XnOtkJV
 sHsORErIYXI2BfP6xlQIbZm+WeLISA94hCx/5aY5MSamSqumcNObPvZKLQB3cBBmabBZDqmgdZV
 9RuRI+ISg1NYx2cK2QvcBbirm5cQRJlbjCJDYP/ItFOxP8WznjTcS7u0cOGuk2yAj1L7fqdZAwR
 Syep8W6OxtAaaCFIfDrlkPd8OFkSPnpkQvcnnwuL7kaYM9qm06CpaNungFCHs6wbGFFdrQXelDW
 PkFGOSSkMYN2Ip3egih8M8CFgxUfn8qaarrCSLCA9kpnDCgG92AVEgUyDeIumR3uOr+1iN79yoN
 uROSFy8nm25INhRma5rPxgpK59Qc5f58e6Rdc5wUHQ45icqoLs8rAnJ8zN84qBM+Nvd0PY1vPub
 3xBNXpc1RLZ/f0vplfZsQGfYOmI5sFcYGxc4yzbtgM/3W/qMTXXOO98CRRgNYowlKdagUlD7jA0
 4aTiv4oNZAHk1RxIL6Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMCBTYWx0ZWRfX0UNG+cCQr/iE
 399oNcbJfX44Dgjj8y/AxnqzO2yJs1xesEheilZr1BycsCMzQDAoMUglDO3QtqdTGz+HWJB+Z/0
 vKj85EIYY9tP14VUrd6TkiPfrWFz7UU=
X-Proofpoint-ORIG-GUID: LH3fP0S_l3xuOuSzyPUIy9G63Fo2Jq2j
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2caaee cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=hgzmBza8Oh7QtKqmOmcA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240020

Commit 184ee52965c3 ("net: phy: aquantia: add get_features() for
AQR113C") gave AQR113C a fixed list of link modes, saying that the PHY
misreports its speeds in the PMA extended abilities registers. It
doesn't. The PHY in question was described in DT without
"ethernet-phy-ieee802.3-c45", so it was created as a Clause 22 PHY and
phy_probe() read its abilities from BMSR/ESTATUS, which only show 100M.
Read through the PMA, the AQR113C on Qualcomm Nord RRD reports
1.11 = 0x40fc and 1.21 = 0x0003, i.e. 100M, 1G, 2.5G, 5G and 10G.

The fixed list also includes modes the PHY doesn't report, such as
1000baseT_Half.

Read the abilities with genphy_c45_pma_read_abilities() instead, which
also reads the EEE abilities. Set the PMA/PMD and AN MMDs in
mmds_present so that this works when the PHY was found via Clause 22,
where MDIO_DEVS1/2 aren't read; otherwise Autoneg isn't reported and
phy_probe() disables autonegotiation. Keep TP, which the fixed list
provided and the PMA read doesn't set.

Fixes: 184ee52965c3 ("net: phy: aquantia: add get_features() for AQR113C")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/net/phy/aquantia/aquantia_main.c | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/drivers/net/phy/aquantia/aquantia_main.c b/drivers/net/phy/aquantia/aquantia_main.c
index 312bae4927a8..a3c57350d0d7 100644
--- a/drivers/net/phy/aquantia/aquantia_main.c
+++ b/drivers/net/phy/aquantia/aquantia_main.c
@@ -1136,20 +1136,14 @@ static int aqr111_get_features(struct phy_device *phydev)
 
 static int aqr113c_get_features(struct phy_device *phydev)
 {
-	/* AQR113C does not correctly report 10G in PMA extended abilities.
-	 * Build on aqr111_get_features() for 5G/2.5G and add 10G explicitly.
+	/* The PHY can be found via Clause 22, in which case MDIO_DEVS1/2
+	 * haven't been read. Set the MMDs needed to read the abilities.
 	 */
-	int ret;
+	phydev->c45_ids.mmds_present |= MDIO_DEVS_PMAPMD | MDIO_DEVS_AN;
 
-	ret = aqr111_get_features(phydev);
-	if (ret)
-		return ret;
+	linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, phydev->supported);
 
-	linkmode_set_bit(ETHTOOL_LINK_MODE_10000baseT_Full_BIT,
-			 phydev->supported);
-
-	genphy_c45_read_eee_abilities(phydev);
-	return 0;
+	return genphy_c45_pma_read_abilities(phydev);
 }
 
 static int aqr_gen4_config_init(struct phy_device *phydev)
-- 
2.43.0

