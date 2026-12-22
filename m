Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937132;
	b=3NNJB4ofoJy0G1Sp+nX1cx3PuXseKCF3FHmu9PEgnNRdxKR+I5zSnPTo5GFH/GJd94oG
	 zxIYwIByJh1upx2NEx3ZIl+7VlW+s57cYSYjhwUWe9HmibrVbL7X+qBsn19WTWNqJ9HBp
	 vkhjEnR6cNdtZAYHhODFvIFeXlDFj9XE2fEhAsK4h5qdu6cY1MpqFs9BSbgEYcefAvpFW
	 Xp1EIx1dgF6BcOK3o/K5FlMn8Bx8FOHhK/+n28GtZBhIzudAsx6HM0021w5uE66TK0t5s
	 tzdKlpW93L88KyzeyvoiUE0mSMy9GZG/cAVrcxXJg+ZMiFB/zy9EqriLECHv3SOhiYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=haobPvk3IphONj55rAPt3ALP3pO67oQk87Wa/hcHBZ0=;
	b=wlACY9j+uZrvduy1ksWOTK9eYYt5X+6a03ph7zNurxyi5QJ0y8XTS5rVwD8nkOdzVdJO
	 VZCQywe4vxCFv1TnMtVZ2q2dOiKVaibr+qmmjNWydAISzeUCBX551G9pvmQOhv2RZtwQr
	 GQasBeCYh+sAYc7SqIItXAlDje0/+ibgFqm5v88jRNUK7E5iJmUv7v/4bCXFdpUqus+un
	 8Mj50IrFWiCvq3xuTzqXcmt1ImTB+JNOYLCVhAF3mFVMxLxgO9al+NxugPQkxDe9BAkWQ
	 FdhHQ81EASGoQyxMX76MHYBICuUtuICBKb139S99vgaqbubzGgBElX88qbsEoAdpfgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CwCiU138;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="HQ0/ns5e";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAA1606A337
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 10:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AAA1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CwCiU138;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQ0/ns5e
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BMZJ2024333
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 10:58:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	haobPvk3IphONj55rAPt3ALP3pO67oQk87Wa/hcHBZ0=; b=CwCiU138ve7zh7M1
	5QkgQag4bbphPk6S93NRUZ2ii7o7ZzSvK9U0dDGGvLhFG8W92g8drlon+dmn3/CR
	wvRnMsZnBcZOvbFvsWaspW4V1xqJLcLMjyEsrDocMAOEwsQfTllLXDSVjmej7kkT
	6HEa5a0kyhsm2GSd8uiPmT/jB/vlxS0aIoE6UfqvrliaVqmgSlLwS8d8mnaVrxDD
	R4/JKetaeAGei/bXUPXNa5fwJxhTxTK78FD6I4Vid0wny+0ix2UAP/rAYKzmJ4YR
	+OYjjOcjkL5Xivo9RttQzNUg6Ttmkz1Lihm1xCdkr/vicGZiinPuGm6z7EjhpwGX
	B7pkkw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvatewh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 10:58:50 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f71b09ea9eso12085275ad.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 02:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797937130; x=1798541930; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=haobPvk3IphONj55rAPt3ALP3pO67oQk87Wa/hcHBZ0=;
        b=HQ0/ns5efaL3erIfF8qH8GNs03HrVgiz8CAbVu/A1dUixkEw62DHpMRRnHieKHBF1w
         mh9xSjnbpv8nm39fGZNbzp17Dxzi4bNynRRhv2f4wwRttZjgbM/6tDUfd4SIRq7imljm
         lJkWFvFCaVU+p6tVfVwTtUX4Drog1xq2TIVqM3LGzn6WTXBHopZrUKpMVHezKT+0z7PS
         9oaPPHdZHBj6lkzUcIp1DPZoH+WvdaovrcQtnW9SWzBNEKkRkeWSfR/vcEk/eq/clys/
         Esb0FcVJu0IRiLUGA8q4Ev4m5YrBAI9ecQZ+vnCtjngqZFCmRJcC3FQx1LTUnPNQXoBo
         FeiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937130; x=1798541930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=haobPvk3IphONj55rAPt3ALP3pO67oQk87Wa/hcHBZ0=;
        b=xCDdGSZsFQE5hwiUNBzkPlkTG/UJiKrhoxmntHfm0pP9EgngIht7pFLagYYnYFD3Bw
         uLr5azqBZvUnc6wQxaEysC63XEeRiaa97IufkSr3snuYCsCEsAa9L2pl6424iDykvRWk
         TsHbBFuNIBM4onY6R5uRcOYykORZf4jdHkXpolWKKnQ0YjgSX5UTK7ghNkX6Vs9ChF43
         gKYWrTVCHlLmeBvRAiLjiUtCx9IMiXHgA1Kwlw2Q0JK0zPTCVUWe1NLgY+0nADcRDq+/
         RRYUOs9nwOk6nVIm8uUdevdxlfhmRgSDfKN4197nn/OzR3BcZkTQrDVIWzpL5UAHLm2I
         rQ2Q==
X-Gm-Message-State: AB4q+uH0U2gQJJlwNSULK39RKZu38Rrc/lNBj2xVD5QUrGzOdPA1ux3/
	1M7/e7eU0yofmCcY5RfEJ++m/duXVLQ6keMrwu2eA73SV+pjtcFLBihLkAcBpYWkBirCbwh2Gr9
	U0FHsaT44poXDaLKVlxK7RqdKlNF7yGP6p0WdUBPM/Yf/dyv0U5KphhPAwPQUZ+KVu5xY
X-Gm-Gg: AZFdTZfyzfS5NLYxkpFY0jYOyrZmXiSYqjpfJu0dQpB3y6feowFuBq0s03omxteXSrM
	V+nSDdZYxpS4WXhNUiHAWxCOsNxZxxJEeqe37C7D+07rbKGNAxII8bkd1a7zntW42svAUq96BYZ
	Aj7xRuIX6s5etc2ND8N7zJWHoFfw990SAs1/5AtKQtNRm506HJRgiadMSu8KPjvqyo7oQru4KV4
	2/8F6U0tsXatzdHxWq2ZfJmDM1L9KFmzDJIC+Xx7wio7BoTlwgwli+8wMhXfz7eMmdzE7d31VG0
	LzxAdI/YILVm13jxkEtKDR0ZCojf+9gpDMMM4HVt9fiejoDtBeAXnHupuLaucU3prM8TEd+8al5
	trAeZWYthJnijJr1vCFHluEL6gcjqbRZXnK+YohYz/OQmgkQpKbCCujKaR9uPzeLuR8UMzh6qw1
	orw5Xr/PTqxW1nAgwJ
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr16572585ad.35.1797937129777;
        Tue, 22 Dec 2026 02:58:49 -0800 (PST)
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr16572385ad.35.1797937129293;
        Tue, 22 Dec 2026 02:58:49 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e6667esm36723925ad.62.2026.12.22.02.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:58:48 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 18:58:18 +0800
Subject: [PATCH v3 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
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
Message-Id: <20261222-qcom-sgmii-scmi-sa8797p-v3-3-eed7fbaed20a@oss.qualcomm.com>
References: <20261222-qcom-sgmii-scmi-sa8797p-v3-0-eed7fbaed20a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom-sgmii-scmi-sa8797p-v3-0-eed7fbaed20a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797937110; l=5605;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=B+bWrYSDWt08URJ27NEqicTXFWKxumRsJORWqPecWsE=;
 b=swGhguaNEqg49k6APdag+mI1Twkj0PmcrhLJHIy67q8sGICSoF1l11FoFe+RvYfERJttIyRVm
 5IVJ3Nze2aHBBXVkrCQqooZ7lhurDW3lBXbrihkp1SuFRlO+91/INku
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a57ea cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=XzBgmecbsX1FsNJwgBgA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfXyVsEuzYy9l6d
 727++ibW5nw7ZtO5hIdr/hRv3g7wFYoWARs0g147+IG2RQoc1nbsoCWggAnyqV2EfQrEbVDPyr3
 +BB3gsASuhW1KbZgKbe3wWRCpNon/99C8KdBJZ/oxXtT6dvBJA6lBUGgc3u2VHpSWdm3WjZgzWz
 a+7WijgVftdJPFzaJlXYuMz2lHovcMqAdRo6YXuxjOCrNGwh+iYRAAQJTR+ANuKl7/XFYO9kPB1
 C7MD5TdlnLvieXdxuLilgPpO4yunn2fXtT5tk+cwKnIFgvl9gM0wMh/C7rE3o1aEdaOhZf/f8VK
 HcBRswB9LJDjw+Afk9Xa+7ExhZzUi0X6bW/hpl+8tHRd/tJGqTgaFy3Oa/65vzqPNJVIjH9Bogw
 HDOilWxBAyi8jYHcEo2BPNbb1xXYcmjnHTDM3lo8JzxXD0N71xXXMXP9cKVEkaoUWYKsoWLsfgy
 pu8UxwCiVjiNr1x/Rig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX0EqS9btAdfR7
 jY+Om5LFz5PIUNZyfkMJvzBa2eTaRoy/2YhYrptHvho5gAgjt1Bo6b2dO7iyXFcU4c/Z3bHIA/H
 XDHe02VQJO4zoG2u7NlSN4WEkxfAebs=
X-Proofpoint-GUID: lCIYAXdTJWpYomLBcvWkSV4W5OUpPefx
X-Proofpoint-ORIG-GUID: lCIYAXdTJWpYomLBcvWkSV4W5OUpPefx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220027

SA8797P supports only 5GBASE-R, USXGMII and 10GBASE-R. It has two
SerDes performance domains: "serdes-5g" for 5GBASE-R and "serdes" for
USXGMII and 10GBASE-R. Add an SA8797P config with the two domain names
and its mode table.

set_mode() takes the domain from the mode table. Switching domains
while a level is voted is not supported and returns -EBUSY: on SA8797P
the SerDes connects to a fixed-link switch port or to a PHY with a
single host interface, so the mode does not cross domains at runtime.
The first set_mode() can still pick either domain, since it may be
called after phy_power_on().

USXGMII carries 10M to 10G over the same interface. The lane rate does
not change with the link speed, but the firmware scales its
interconnect bandwidth vote with the level, so the level has to follow
the link speed. set_mode() sets USXGMII to the highest level, 10000,
and the new set_speed() op then sets the level from the link speed in
Mbps. For other modes, set_speed() does nothing.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c | 74 +++++++++++++++++++++++++-
 1 file changed, 73 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
index 28eb55e0af56..c036a8c57e95 100644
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
 	unsigned int perf_state;	/* 0 until set_mode() is called */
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
 static struct device *qcom_dwmac_sgmii_phy_scmi_pd_dev(struct phy *phy)
 {
 	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
@@ -174,6 +195,8 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
 {
 	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
 	const struct qcom_dwmac_sgmii_phy_scmi_mode *m;
+	struct device *dev = phy->dev.parent;
+	int ret;
 
 	if (mode != PHY_MODE_ETHERNET)
 		return -EINVAL;
@@ -182,15 +205,63 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
 	if (!m)
 		return -EINVAL;
 
+	/*
+	 * The SerDes is connected to a fixed-link switch port or to a PHY
+	 * using a single host interface, so the mode never has to move to
+	 * the other domain once a level has been voted. Before the first
+	 * set_mode() nothing is voted, so either domain can be picked even
+	 * if the PHY is already powered on.
+	 */
+	if (priv->perf_state && phy->power_count &&
+	    m->pd_idx != priv->active_pd_idx) {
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
@@ -256,6 +327,7 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_scmi_of_match[] = {
 	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy", .data = &sa8255p_cfg },
+	{ .compatible = "qcom,sa8797p-dwmac-sgmii-phy", .data = &sa8797p_cfg },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_scmi_of_match);

-- 
2.34.1

