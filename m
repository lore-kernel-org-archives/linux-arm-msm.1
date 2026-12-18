Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579887;
	b=QGWSaCLxxyfKaC2uBqa9VtJjfSa7R/N8sc28y+Ycs7eNRih6PubdG34DYwaIZtpTimyK
	 QGEBtB2LmvFX2hG7b1hzkwUZGpA3DvBLvcmiboxWgRLjv3wlACr0fy2qAYsQnLNgty5JA
	 JX3m1NE9P0ZL6NLcreKidd0vuUv0oPBNYanMUOE+kTx3XpVK1vWs8a+D37UcrzZQLoRkP
	 EQP0VSl3wxGr3BtCXGL4Z7CBwESiQinqkimKiqxIT0aZ71NH+SnW38fP3gF61zWpJHhhq
	 WjiDQg6VM7o7rPkbqOWm0dK4qKvDRG/LMB1to5r+vySW9skarZvzBgZ2o4KkJZLdmJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579887;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CwRQlaLMetSK79ZOvGp74LuRX7Xl5YbK7YtuZjpz4jc=;
	b=y5x84TIU7k8Kb5h3MCeueHOxvTc1NerCcaI6wMLb8DcxWNtYhYzHxlKqXjAK/J+EDuqJ
	 5enf89Tma4OhmCYyx0/yzVrrLi+nEu5wI0yeOesd8VxhmwwlsNeZQFa0iNqbDkQvpCPXK
	 XAKO3CI4GjmY5HQNQvP+CCVDdM2nyO7KTQ6V/QTn07fnKbwozyMryRu2RuDjMSzFGeVov
	 5YhaY0Tp0hc4T8X+pusjGcIhfDNmtLySKjyRbz5Hr7Jv3XdOyCUwUiuix6OL9MLh1cHPQ
	 0mXPCsCsDS712GWU8YYfTzVe/lt9ai3RGriffZjqfXhJCeFwfP9Lid21HCSl78esqaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fk8Je+vh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Kxip/e98";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 771D5606A333
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 771D5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fk8Je+vh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kxip/e98
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5f31844725
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:44:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CwRQlaLMetSK79ZOvGp74LuRX7Xl5YbK7YtuZjpz4jc=; b=Fk8Je+vhJmCEgh2a
	+qZyW1uXgRIwQM0LfPXFyA28ioUmORmfGHaXeCMuGetAyyTPW9BpMFXu1t3eViky
	dXevtPm8wzycDnQjOb2rOuVFfhISORzOchrgeZ1hmgjerk5A8T/Z79B/mOi4cVOm
	ea/uXaP1xjVozFCjNXjEAUZSMTXjiR/5IClX/olQzXXFMkSOnSSQhNFMiKvALVxt
	foEr+kO0Kf69S3T4gkCi80A0CHur9oUAtJGnOEvCaLW5x4ObQd2BfQtKqnjXeYn3
	yDJLUPw1MrV6/5bbZVgRtA8LLpRQ9k5juBgG5FPn9V6A6lMmW+FwQzmOcPM0fzz+
	yZsuYg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0aba-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:44:45 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f03a137f6aso16904325ad.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 23:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579884; x=1798184684; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CwRQlaLMetSK79ZOvGp74LuRX7Xl5YbK7YtuZjpz4jc=;
        b=Kxip/e98M/znAJYJYAYjRsuCZWTW+YXTJe6CntJxlr9TmeGJJNDHDZ+4d7J8oOdIlG
         r2l6mLKSMhH3GG0SoFCq5uafSQQzkB+b+FjoTqyNrXYuWZIOYyAgroJ8/B7VKR4gBeKP
         ILsQiEYPHkLv3m61WV0A9ryoskTseLMI5fawhAoqLEBE8kV751G1a8e1si4lzRd1bGVG
         gVKtLC73SUjqrMRl9TcbK4WyBjxlLKrPWaap8znvKBmTgz3aa2RzOm5XZ5ZLuZNi01u+
         KMnBbuZn+ImCkteHFAQJGd9bmCDDUtB6qdMEMbwzpNZHkzzp9yXle7xbNERC/v+tI9n6
         +vwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579884; x=1798184684;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CwRQlaLMetSK79ZOvGp74LuRX7Xl5YbK7YtuZjpz4jc=;
        b=qudI63Pm2hYBBw9IanvjitBLlrRMMk5NQKfEbUQ/wkINYJTmMekV6GUcaTXXpH2S6Y
         LyN/TOgTmkwQld4r+OMfI1bYZP/lgvygDb8aFw6M/QdgXObQEh+Ong0Wi3pRfAcHbbwU
         zb9pkDa1g0iO6WipKceG7K5kef9aOyuWdZbfBSlW/nenJ00knPYJZQLfqcKRTOoObnvY
         6yB9KTcwdS4K7XxPrlAvJUKUsAir3bNwsJ6zsnIpbl0H2b0MPOvYHSO/5OiFVZ8JNvpp
         TvZ8JYaSJgkmBXBNPUpOP3QHWENcbqASOzA/Ky64KDJbrz/WH6y2lykY7NFjs7DuH+01
         1I1g==
X-Gm-Message-State: AB4q+uH9/MXhJqO5utM3EOmXAaZDhDWYZObTUP/r7xDYCAE8EYG6WT/E
	zU2Tc0ZuxlQR1yGoivYo1ZBvexoN5km6WsPBcd3OBEzMk2KQVWRh142S+0GWGUQ9Mv+FruGoklI
	iw/d/N3/BhLl03rHGCc76brPNXZJnOBAQoCMDkuTBrr1E2dLr/5V2wIEb7MhthBuv/YUr
X-Gm-Gg: AZFdTZdr6ft2SKKNWxwI10SEdE7c5acWeQ4JM+1GPhI66cHehmLMivsICHghNdkjHOG
	K2NIm2MVUS8xuBGOqwDA+1if6OU1OgQMHPza7h+A4ahHxoTNOWdwhUObd8MzaSqvOgN/7PgB9sg
	S+J/ayOk5V8c2oINAduLgJtPlowfQDsBap2X+wj+gMaW7ihi6gEMNqJwnlPvKalWM/iYVcq3MGq
	1z4t7b5fOOyjuXy2bGGt55Qepel39V5T4G+ESKDNZo/Z670r8+sHCMdzZ28Y8mtds6nuZTnwqcT
	Bc1lFkwhOCPOVbzWGLtnMDI9vIDxKFvP6qrMLvAs353UlkUoCUW8oSkguOaArWv0sc0U+Oew45o
	CwOodZpDRy/OVSSrOhbkx7XjP11s/+x7IFKQjay8I4nTPgWEfsVtmrI6RcCGRmUzJb2abp1VIxg
	OiaBoKZ9HfeKgLz1AZ
X-Received: by 2002:a17:902:e551:b0:2f0:4e5d:ff9a with SMTP id d9443c01a7336-2f5492c0588mr38161825ad.55.1797579884347;
        Thu, 17 Dec 2026 23:44:44 -0800 (PST)
X-Received: by 2002:a17:902:e551:b0:2f0:4e5d:ff9a with SMTP id d9443c01a7336-2f5492c0588mr38161305ad.55.1797579883642;
        Thu, 17 Dec 2026 23:44:43 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54d44129esm33757075ad.59.2026.12.17.23.44.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:44:43 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:43:53 +0800
Subject: [PATCH 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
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
Message-Id: <20261218-qcom-sgmii-scmi-sa8797p-v1-3-c16e2ca405b7@oss.qualcomm.com>
References: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
In-Reply-To: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579865; l=5356;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=z26haLN2lza2KgdBv5X80RJIV+R6FV34DBCvTAQdqb4=;
 b=WtJJEk43wUOJ82RoP6CtOdBDlqkx0d2kIB2PYeXiDX9ZicArOsP/x1YRJwmXTyhOLi/DDOZl0
 J/kle+40XBnCGUj8nsQyPWRzg3nG+fLXXawgAgujhABdrMUzYaVCVGP
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-GUID: VSyEO2U7AfEhyBD-yzkPi_BroHxO8WZE
X-Proofpoint-ORIG-GUID: VSyEO2U7AfEhyBD-yzkPi_BroHxO8WZE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfXyIv02m9YESJt
 GikadiZo3hkd3wIUi6keymOATWDB7NdDYN59vykFavdmcers/R7Uckd/og7O95JmnYVcWJINKSu
 PHi/LZvlIVykLCrtpwKddr4u1mLnhJ1g6XdcHoiNd7QES7MRNYu1Y2LEno/EDe5cZ0CsU7O/4NI
 9e89RvWj74/O1xRSWMkHTk30+/axJN25waaKbdBlxcYOye2mlTwp4PutCQv0Zwdj+WET3G7qAd3
 Fx6rkLRaxfdxlve+tWR/SOGTGCRJ2AJ1e6LTbNZ5pTV0sL9opo0U8H3Opp/YoaMfU7rUy9qCjB5
 yLlZ9YcTwenMi/+StibmB0UYEz4cKqWW0ZI6OpZ6YFFb7uAErhIwVE7XWxQcix7jA26KQZ5biOV
 FLE5ZXSb+FFATpYqcoK0GDK6yNnCgs1ClpAuqod1brD3qxC+CqNsuGAhLLfS6qEAprOh8HUby+x
 vvuU7cMxVWMmiMZgGqw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX/BbPjA1GMfBz
 OINTTCOAzeO5YkP6LqhTb9bYx4WBgm6R/3qbZ9kLo6faNquQjToyiDYno+vQJp5NdUUq3g7T1gz
 e2G8UbVp8LtIHoKjyMH3elitAF2Xvq0=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24e46d cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=q3DNzBO8ZRoM_QPTYHkA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180030

SA8797P supports only 5GBASE-R, USXGMII and 10GBASE-R. It has two
SerDes performance domains: "serdes-5g" for 5GBASE-R and "serdes" for
USXGMII and 10GBASE-R. Add an SA8797P config with the two domain names
and its mode table.

set_mode() takes the domain from the mode table. Switching domains
while powered on is not supported and returns -EBUSY: on SA8797P the
SerDes connects to a fixed-link switch port or to a PHY with a single
host interface, so the mode does not cross domains at runtime.

USXGMII carries 10M to 10G over the same interface. The lane rate does
not change with the link speed, but the firmware scales its
interconnect bandwidth vote with the level, so the level has to follow
the link speed. set_mode() sets USXGMII to the highest level, 10000,
and the new set_speed() op then sets the level from the link speed in
Mbps. For other modes, set_speed() does nothing.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c | 72 +++++++++++++++++++++++++-
 1 file changed, 71 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
index 8d9218d9568d..e4e16f740c76 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
@@ -20,6 +20,7 @@
 
 /* Index into pds->pd_devs[], in power-domain-names order */
 #define PD_IDX_SERDES		0
+#define PD_IDX_5G_SERDES	1
 
 struct qcom_dwmac_sgmii_phy_scmi_mode {
 	phy_interface_t submode;
@@ -39,6 +40,7 @@ struct qcom_dwmac_sgmii_phy_scmi {
 	struct dev_pm_domain_list *pds;
 	unsigned int active_pd_idx;
 	unsigned int perf_state;
+	int submode;
 };
 
 static const struct qcom_dwmac_sgmii_phy_scmi_mode sa8255p_modes[] = {
@@ -53,6 +55,25 @@ static const struct qcom_dwmac_sgmii_phy_scmi_cfg sa8255p_cfg = {
 	.num_modes	= ARRAY_SIZE(sa8255p_modes),
 };
 
+static const char * const sa8797p_pd_names[] = {
+	"serdes",
+	"serdes-5g",
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_mode sa8797p_modes[] = {
+	{ PHY_INTERFACE_MODE_5GBASER,	PD_IDX_5G_SERDES, SPEED_5000 },
+	/* Initial level, then set by set_speed() */
+	{ PHY_INTERFACE_MODE_USXGMII,	PD_IDX_SERDES,	  SPEED_10000 },
+	{ PHY_INTERFACE_MODE_10GBASER,	PD_IDX_SERDES,	  SPEED_10000 },
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_cfg sa8797p_cfg = {
+	.pd_names	= sa8797p_pd_names,
+	.num_pds	= ARRAY_SIZE(sa8797p_pd_names),
+	.modes		= sa8797p_modes,
+	.num_modes	= ARRAY_SIZE(sa8797p_modes),
+};
+
 static int qcom_dwmac_sgmii_phy_scmi_power_on(struct phy *phy)
 {
 	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
@@ -152,6 +173,8 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
 {
 	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
 	const struct qcom_dwmac_sgmii_phy_scmi_mode *m;
+	struct device *dev = phy->dev.parent;
+	int ret;
 
 	if (mode != PHY_MODE_ETHERNET)
 		return -EINVAL;
@@ -160,15 +183,61 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
 	if (!m)
 		return -EINVAL;
 
+	/*
+	 * The SerDes is connected to a fixed-link switch port or to a PHY
+	 * using a single host interface, so the mode never has to move to
+	 * the other domain while powered on. Changing the mode within the
+	 * same domain is still allowed.
+	 */
+	if (m->pd_idx != priv->active_pd_idx && phy->power_count) {
+		dev_err(dev, "cannot change performance domain while powered on\n");
+		return -EBUSY;
+	}
+
 	priv->active_pd_idx = m->pd_idx;
 
-	return qcom_dwmac_sgmii_phy_scmi_apply_state(phy, m->level);
+	ret = qcom_dwmac_sgmii_phy_scmi_apply_state(phy, m->level);
+	if (ret)
+		return ret;
+
+	priv->submode = submode;
+
+	return 0;
+}
+
+static int qcom_dwmac_sgmii_phy_scmi_set_speed(struct phy *phy, int speed)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+
+	/*
+	 * The USXGMII lane rate is the same for every link speed, but the
+	 * firmware scales its bandwidth vote with the level, so the level
+	 * follows the link speed. Other submodes keep the fixed level set
+	 * by set_mode().
+	 */
+	if (priv->submode != PHY_INTERFACE_MODE_USXGMII)
+		return 0;
+
+	switch (speed) {
+	case SPEED_10:
+	case SPEED_100:
+	case SPEED_1000:
+	case SPEED_2500:
+	case SPEED_5000:
+	case SPEED_10000:
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return qcom_dwmac_sgmii_phy_scmi_apply_state(phy, speed);
 }
 
 static const struct phy_ops qcom_dwmac_sgmii_phy_scmi_ops = {
 	.power_on	= qcom_dwmac_sgmii_phy_scmi_power_on,
 	.power_off	= qcom_dwmac_sgmii_phy_scmi_power_off,
 	.set_mode	= qcom_dwmac_sgmii_phy_scmi_set_mode,
+	.set_speed	= qcom_dwmac_sgmii_phy_scmi_set_speed,
 	.validate	= qcom_dwmac_sgmii_phy_scmi_validate,
 	.owner		= THIS_MODULE,
 };
@@ -248,6 +317,7 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_scmi_of_match[] = {
 	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy", .data = &sa8255p_cfg },
+	{ .compatible = "qcom,sa8797p-dwmac-sgmii-phy", .data = &sa8797p_cfg },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_scmi_of_match);

-- 
2.34.1

