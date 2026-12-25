Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165966;
	b=NSVzwhMVFnszW8DMXWi+PcCb8t0rv3cPMX00jMgAvQtGB170WdSCw84GQRVHSkbVg+9k
	 g+fxiUFT+ceZlWlIWcguKMtZVx37HUZ2099W7/1rbXWQhUrEY8k4fVuudanmdD+P3gtIE
	 Nvmy1rwfzZnxmCl3hm08Yx2cS3OpCGeAF25v9JrXY52GOuunysUUBXWyb16eDWa1ErhBU
	 YznzWlVzEDw/1ZZ5sPRI91D0m9QjWggfb9XheImv7E5HHnXWx9hJ/wU+EnMJAVVdHBdrE
	 +wsEg25SOssUbq5CMqbqDfFHZBP9iRWE9RcE3y6H0Pw1fQ7Mp+j+VHSCOhtzd7jIbBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165966;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6BJPrg0P+3igMIN8i9ui+R/t7X0a9tUrCib2R8n5T58=;
	b=S2r3uyhP03o2P5LRWC42ogI0Uiu+IdRB38LcYEpKZo9l0a6GfDpL6Sc3hfr35qGCXPGB
	 EBJ2aMM7A0heO/AVdsGHGuSCLfyOgNgWmORWvcEkhCQbyW/PzWGVhyg+N+nz1+3rZ/Z/K
	 /Yb6RVyjU20oTIq8wjiwPv1hcCR86bsz2uw27NR76ThgTj46aEIntMqsmyQMYrJYD9HtG
	 ksEUXblGPiYgBKmP38IArWqFOcjAbTh0g7671N1MrJi1UrM/XXHBB3s1K8VJiPc8pkwWW
	 QRc4gqT36JaCpyaSVWxjWOKdACEZmouvzTn7TftzsgGdbg6pRV86N+pE/6VGhv7ivWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JA77ryDW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cBxhBtsQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EC6606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 02:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57EC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JA77ryDW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cBxhBtsQ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0R86h538962
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 02:32:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=6BJPrg0P+3igMIN8i9ui+R/t7X0a9tUrCib
	2R8n5T58=; b=JA77ryDWHTaxRZM6SvOXyxnCxp+Nk4nEYDr/mLmFvbecUDsxKlV
	djnvad9BXUAgbGi3xfFO5RAbdfiv+lKBJIagVTZd4pUHP4A2t+pZsHpWYl41rVhy
	L/szM3JHa/pJXQxGN2gtx1sBKjlu8wmIT8OzfYCwdJr9fJd0VfudSPwe37CKIup/
	jO+2Fqq5JNodQoQBkVQXL22gHgnCZb7fkPmbHrx6pPnZftNRTFyEXH8Um9cev3gE
	bkUMIO5tP1a14fXqwwLRa0L6lsgIUPF8OEu0fmnkK62FeF5PReXohRL86Y26Xukq
	UWzinIUVkPsXMJsDnJEgGROe7x+LEksxhxA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw748es-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 02:32:44 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aae88a7b5so10402840eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 18:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798165963; x=1798770763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6BJPrg0P+3igMIN8i9ui+R/t7X0a9tUrCib2R8n5T58=;
        b=cBxhBtsQap09jJW2getPoJyyuxvvQSdShqmemKBE67uvldvLSTqpdyrvNo5iPgXoVa
         BoVE5EjKRva8uqVsCdhYtRLGwAXwfVyk6/5gVCxZq0jXrtkXe+jUx+u1EwNyHZ2pbk0/
         BXItyV1VUMBXRI6alXeoTLSmS4lkJFRoWONqjEBJhlIR59PPp2Wc6e05agcQrT1o/5Yb
         F5YmMnthgrP1PQPju9mD3gnk0CzIrOSPBKbEWFxUS3pYHRgAaDI19Fkgr2sIAwSIKORO
         +5Tgo+k+gY3RGlWL6azitMHzwoISiBh1/oc7rOItMuE8bpi9QvePhG9VrucucYSwR5uY
         WElw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798165963; x=1798770763;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6BJPrg0P+3igMIN8i9ui+R/t7X0a9tUrCib2R8n5T58=;
        b=usH/abtF6SLdZQQZpO05IcHYzVvSbwmNcB2Ko7ZsINt0PuPhDJc/zd5P58efJVPtOA
         8f9uh6uSMeGb9AEY731guMb50azgJnqmoh6iJ7mCgxD4YDvFDo6CaaZJfmITb7qFaXOa
         UFhPOYhyuLmRODMQwCqm0FHF5hiLgebxrM3R09zHtZ8jwI3xAbzdOjis4zY99+72JzIo
         Xk4h84TpMHQB3H025OItES5jNzcLJS0KEwKKcIAs+4+ULINa47NgVYl+xt61zuN6K8dV
         Ve/nSIfs3X53zplX6L0V7xo+tMXfWTDHFy5m5EswoapfQp33lL1PxgWKh8UJoZVqmDvb
         s4Bw==
X-Forwarded-Encrypted: i=1; AL+hErH6dZdWPDffX6psJuKC/G4wBN3ww4ce6abSGrS+LbqQApUrQxnWv+HSVYKAW3Tzg2FvFgZj+JNQUQ0Cjgmb@vger.kernel.org
X-Gm-Message-State: AB4q+uFyhHE/IDeXG1IPOeJj17XEwRIn3jcfSHbwXUzgLCfqjgy/2czH
	Ba5JIe3KyqSqKlwVJ4xLc0J7oi/ALcJNq0XN3P2myQ7/0s46Sc0Y/IDjOGmrep+Oz2FbBh+exfg
	6AOsn7ERboTgpv+LEGJ6KYiv3vnCIf57ncSIZbc84/jYnzWLmD5qQ3mmygWz50RCaBOkU
X-Gm-Gg: AZFdTZemFefYTYOWrnOPrCv0NIsqk29WVOhInXGUfmPNbm3hlAzajPCs5DnELMu+zm/
	nBGbapWiLt9Y6+Y7qxAoXt7YVrgSK41lVlXJImlc6k1R9YUhWrDWtgwkkhBvznru5Z98UXbysQJ
	046ayYXjnVj1cGyGhc8Ae4mxdTsRIXvZPp+ibKOFl85rhMDuAKMOyvVWYHIumL3NYjKnqGFlN2K
	LR6kL1D9i7W9OdWwNEhLITwbIa/MPxxD3pvFoAaUDUyA/O3wWdz6CD9UePrqGVfbtyzdOBPOKmc
	dkH3WUD8rM+tt4Y3LOGDlBEacCKRr/9bt6SCXDk9HVOUCsZo7DCR+MfPqoTbKnxx3J5O235496l
	BJnm3YpBQO2Q+swDa2W11SxgwP7j9L8PIRDeCrOMAvKzziqtIGZeuptxpzdkV3UQNLl9lx6r/ay
	C26BsBxCuUgpW1Cm8trDXwEQ9tCNYX65GGvpnyXdNwnq0=
X-Received: by 2002:a05:7300:3241:b0:387:464a:9778 with SMTP id 5a478bee46e88-38b2790ab45mr16145187eec.13.1798165963112;
        Thu, 24 Dec 2026 18:32:43 -0800 (PST)
X-Received: by 2002:a05:7300:3241:b0:387:464a:9778 with SMTP id 5a478bee46e88-38b2790ab45mr16145153eec.13.1798165962582;
        Thu, 24 Dec 2026 18:32:42 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm59918240c88.8.2026.12.24.18.32.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:32:42 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH net v2] net: phy: aquantia: read AQR113C abilities from the PMA
Date: Fri, 25 Dec 2026 10:32:30 +0800
Message-ID: <20261225023230.1236116-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: eaUsfat6UN7GwiPvnnIyr-iovnscbZqj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwOSBTYWx0ZWRfX2nZgTo88dpgI
 cN7Iu6m+si+3MnBu7wRJRSe2TmGdCRzIDhQFz9dLuiDCKYFuGIcwJ+5/hEFSFQ4i7w+EeUQma9n
 MfcQDKiO9jj83U1zG2JZk1CZTQTOchAzOIwOn7QneZpNcwVJhjtYcfrngoXtZ3Ielq0IQKTfIMR
 UVcrUaVXutUiWkyZTT2PO1cwhVMtTVgSp4vY9xxfhH7DPDdHr9PLhseARkKRlEMtvkp1wvLcoq0
 G5kh81Qx7hnXqtSnXnBTu25LeTP59DULVhG4l8poeX9KiN0UfkEs8z8UFN9orc6VFy5dVa45SWT
 u9JpupbTJiOIv52N74zHXBgSs4MG2UXMH9k5Yn6p+yVvxaW9+sY91L2pSxU636xNjQJS80e+ftr
 HvvZhlu4wC6ddch9vVLyrq1ejocirwr5ih1MuXFNG0lGJq6AXxHYV+pSdBP2jmp2Z1bTE+bMrQJ
 hfnjjdLektRv+jXctiQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwOSBTYWx0ZWRfXzztZZDT/bXU9
 SGmeYJWY2DvhUuyvea3EPuvaURyLIp6ZMrVek+cOGy2X6A/0MNHKoNW8hq8kIu/k0pGjd19vGqI
 KyWL4AiqyJMrfmGbB8wK1FSey49wWj0=
X-Proofpoint-ORIG-GUID: eaUsfat6UN7GwiPvnnIyr-iovnscbZqj
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2dd5cc cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=hgzmBza8Oh7QtKqmOmcA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250009

Commit 184ee52965c3 ("net: phy: aquantia: add get_features() for
AQR113C") gave AQR113C a fixed list of link modes, saying that the PHY
misreports its speeds in the PMA extended abilities registers. It
doesn't. The PHY in question was described in DT without
"ethernet-phy-ieee802.3-c45", so it was created as a Clause 22 PHY and
phy_probe() read its abilities from BMSR/ESTATUS, which only show 100M.
Read through the PMA, the AQR113C on Qualcomm Nord RRD reports
1.11 = 0x41fc and 1.21 = 0x0003, i.e. 10M, 100M, 1G, 2.5G, 5G and
10G.

The fixed list also includes 1000baseT_Half, which
genphy_c45_pma_read_abilities() doesn't set for any Clause 45 PHY, and
which aqr_config_aneg() would advertise through 7.C400 bit 14 behind a
MAC that supports half duplex.

Read the abilities with genphy_c45_pma_read_abilities() instead, which
also reads the EEE abilities. Set the PMA/PMD and AN MMDs in
mmds_present so that this works when the PHY was found via Clause 22,
where MDIO_DEVS1/2 aren't read; otherwise Autoneg isn't reported and
phy_probe() disables autonegotiation. Keep TP, which the fixed list
provided and the PMA read doesn't set.

Fixes: 184ee52965c3 ("net: phy: aquantia: add get_features() for AQR113C")
Suggested-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
Changes in v2:
- Add tag of Suggested-by Andrew.
- Correct the 1.11 value to 0x41fc and add 10M to the speeds it
  reports.
- Describe 1000baseT_Half in the fixed list as a mismatch with the
  PMA read and with what aqr_config_aneg() advertises.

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

