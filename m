Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997483;
	b=KwfgwhfPlr5/5Xb3EEHSv+FGrfa3MtsqO17xaSO/a+GZB7NW9BFlRw+R389xEZ7JKFJW
	 hCiucr0FcMS0UEAC8W4Oc/MBrqFD1UYjsqS8P8MyTO3YIo/8gR7zXHYqer5pydFyRBUFR
	 VlnmKng94sIlW66wGT/kR1WzBqmlC9jA3e3uLdWASODr/X43tspeEdYzR2r1eZTT3OrJb
	 oJXJnHJAT2dNq7u3DGHgGKOJ6+FH5T6Y1uzHNlSxv6H4fW5jBh502cXv/TQ2HmConC0lJ
	 CCfhbqpHu4STGv9HidrH+31Yt11yq1wL4SU0r6DNiZGo9gcrojsIWPFlnoy9M0ufmLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997483;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tE+QUyUUJyCCii18XoU1N9hbmcH3X7mSyclFJE2N2b8=;
	b=5CgqwyUyIC+glaBsBUZ6HDC8YG1wCiB1j5oO9Ikccq/0PeR0buOVyKLA2dJxhm/TtJeg
	 fQ8khKyCx0uzZKJgUc0uEXxUJlrHmfznvJ4zUD65Lc+zot2ee27zw34wEEugKf9N1jcgm
	 d3zMWBUScV95x0CaigoklcMtvIGWHNahrqRU8aPnbhRKe36KMEEw6rl/dLJj54+07yDb6
	 0xVTwMWAz35ieGfyidhk4J2tV5dEt09cMHtJbgb799uZC67lUFJCG1cI+y5AZ3NEIuZj4
	 L1BW+uiLFcX0v86FVZtgAIxiQnHwtGaqBwCFpjfUCAU3WQKjWSh1+pEbOc7xjiBugOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nE0ngwbL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jos1OLhO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A524606A686
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A524606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nE0ngwbL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jos1OLhO
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pRJq2956569
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:58:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tE+QUyUUJyCCii18XoU1N9hbmcH3X7mSyclFJE2N2b8=; b=nE0ngwbLC9yK2XTa
	iDtkJYK4F2ybP95QyFKh5AoKMxFYcbPU+Zi2UrcygaKcU++TTS2BQnGgXdDWS2AN
	k1ZoKziAhQGKnPRgR02PUxbG9rkm6ygyM9sYEnCro+AVriqy1w60P6P7YAbDoTxj
	BShrOZC6g2a2YuL8NZhfWsIGKqEnnelWnkvaMGO3NeoDg1OL7iXh41KmagPXOWZ7
	rGQpuS3iDFUGc6hlupQixWLomAwjFzgsijf0Y6v7ShRohrMco8G6ckJgkpdRwTve
	pH7PUWAUMz9FpSGn3TUzsiAtlteVDrI5u9vgnx5g+f/6wU4z4AowgTeXdt8hCGPt
	W9n/cw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw378w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:58:01 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8bb1a7b0e52so961679b3a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:58:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997480; x=1797602280; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tE+QUyUUJyCCii18XoU1N9hbmcH3X7mSyclFJE2N2b8=;
        b=Jos1OLhO/hPGcSZ39V0DCLdY4fMiHButL8+LQvx4JZoWPZ3/WgjdBNhAyEIFObeMXX
         8zLicbs9BjJXfesoBgty3U744u/xd8MGU/mjvRGNMvBYqWrlfdi4PHRl8j2wOGStsgbO
         dVi8JkOJkVKsK4uBtdnP9bIuxvTPUX8tc1K60+2uM8Z2LTX8Vk37b0Xc8V0Qvve2rdYX
         pYH+LRnv0WVnA78BicgmIAMCQEz/+VodNgqp/FYFoXbdIQxecPIhpDSbUcFoB/txhnKm
         aLUladyxaCZAexeCCMuE7pAH/c3yMaA6dmroFmwZJr9y8GYDoKNy3LEVhKwTK+nGYvAS
         nZlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997480; x=1797602280;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tE+QUyUUJyCCii18XoU1N9hbmcH3X7mSyclFJE2N2b8=;
        b=qvs/NAIsG361OEpFxr8IniUDDu43q+5te5n17neZ3x+9IxUWt/pjuQjXBwcYZZHlwG
         d/shqJnM9mRAeJ90wAqL50JrstFOZ1zwCbjVcP4kV3Aynqt+t+JLNNZlJhO8U0dCC1+u
         mxXkC9yzIl/UA6OHblCtjpQ6oCdNBl6T+1/qWh4+latrSKYFMYeauX5VqIciWjzz1ZRy
         qWm3QCE5jlG60/NqG7ouZGHu0zIswtAfGsbFvf76HHsHY4pmgdyLlTtG/F8Z3oYKhTfM
         GDqsbZ6u2HLpOqPQrxgpTCSoMNVbKQHyUvO9ovhdCvPdQksKe8xC6xOSBJoXtDRb4SBr
         WXmw==
X-Gm-Message-State: AB4q+uFACu/ovIyLzrpeXU52ZOgj7mEpZsE7IiM0ysLgSrrraV4P3etV
	hOJMNyWTTOOU03y0utZnlTz9Lt/7tgsgifqZ9npvCo5otYzn4dyc1CT6fxyfoR2jPEpAVQ/4ThC
	lVI2upyKL0gL8PgwNTQhS5gVIzACPCeq8e1mX0zh7mpBLSZlVBLt0r29e2sg3o98sbaJ9
X-Gm-Gg: AZFdTZdCg+8dFv8vmuiaDtimbj7n21PmBnDPgLTPTf9hCVEfOUK5Z7nv7NiSBPwkwe6
	RJo9/Hdm/qfsaReE/B79YXA3q5Jge3XEAX0BQFppRFHTLfhJ5U/od5zlxVKaG/6of3ZnUfiWc5/
	vRuKvUPyISY+enQ+GGri6ws/bVjUwEbOvKSJXMlFFAeTaaUJQ3Oxl1HB+0XuTQ7QYTO8wck43H0
	5qMEhoeyfzufsEV7Mws0JmSKZdtqw+NtPbXP1AE2JqK+XLYgwyTYF0qwexRixseORs8FEuQ0Hl6
	1McvMSO8wQpYRodYHuNs/QcYDDOfKIRKFDDKZv/46etnGh7jGcsy9vZWKJgoqVUvit4Y8wH8bXN
	ANXdsNHp/gFwrofAFL7dVh180CBVSj53WUGgOWB+UTA0Jh6IJnrbEdSg29SioaTYJlqO2mub8ED
	yoFDw=
X-Received: by 2002:a05:6a00:4fd5:b0:8b5:f313:9f54 with SMTP id d2e1a72fcca58-8e7c903c721mr3234399b3a.56.1796997480213;
        Fri, 11 Dec 2026 05:58:00 -0800 (PST)
X-Received: by 2002:a05:6a00:4fd5:b0:8b5:f313:9f54 with SMTP id d2e1a72fcca58-8e7c903c721mr3234371b3a.56.1796997479710;
        Fri, 11 Dec 2026 05:57:59 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f24576b2sm1913643b3a.37.2026.12.11.05.57.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:59 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:27:38 +0530
Subject: [PATCH v4 4/5] phy: qcom: sgmii-eth: parameterize readiness
 register offsets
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
Message-Id: <20261211-nord_ethernet_serdes-v4-4-b33a962f5daf@oss.qualcomm.com>
References: <20261211-nord_ethernet_serdes-v4-0-b33a962f5daf@oss.qualcomm.com>
In-Reply-To: <20261211-nord_ethernet_serdes-v4-0-b33a962f5daf@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796997458; l=5018;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=QNF4WbLzXBiSn47S8pfO4v7xB8NUFa0rdHy+Vx04sj4=;
 b=chYNmJVL6nyLlDBdWiKJafjtI7l1/OSgS28EwwAZDl8p3EdCO/8in67orgUeclsPsYoDfGeB7
 2nOSw4YVXfMBYVfrYpY/JAbBsX7zEg4KPavf3WZA7VAFcdfQ15lw8NZ
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX6lGXsk4tvo9c
 0rKJS09CwF/CjmSPNCIzidpvy0svk19m2G/IpnfFwb09ey4YYbbae/T+oUPJanG8XuFWj235rkb
 g7hos6c4vpV5dstofSUF7VDp/OmOd+A6hF451fNQRnSIWPMD4N6clFjfp456XTTp2d5eYIA+l+4
 Q6J/XhYqKX4Mv2wxAtJY8y7WHWXpPYulCURhvzSl0v7ez0BQDCVmMqqPMC3aVcXTYIItQDIz8Xs
 JrrYtTBWjPBlQrg/oQLWZgrsFvdpfjJ+57s/iY1E6ilrLf7LIhH4jAWZ4Ok2847k+hQPc80u/ns
 Xi1314gfonNwc2ImydUOQn9WgCiMRYTW9JxLLRsL7zoDGKeDXBPrdJJeUQE0DeEtweG15pUz51f
 0Z+OoR6+qppS5+ft/zu2Lkf1mzASKORKpLx/snYPRJYWqCUAGwUnoTnHsH8WfCSIzEEBC49Z6M8
 BWPDC35xMupN0dNK5Bg==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1c0169 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=cQKIQBoqQgeLGVT08DUA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: FYrSLdf2SkMGvcYlypMbcthToPESYken
X-Proofpoint-GUID: FYrSLdf2SkMGvcYlypMbcthToPESYken
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX7EYzT2izpIeU
 NkJf5nGsvtl8aT6Kqyg7WQPolEDrPAP3LWz+HtefYV8jYZDnH061+bZoYBJFN0iOiWS94Ot3Ohb
 BYbQxKYM6eJnBXajfQR9j4EcUQOPNQc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

QMP v5 and v7 use different offsets for the COM ready and common-status
registers, while the Ethernet SerDes readiness checks otherwise match.

Move the polling sequence into a helper and supply these two offsets
through match data. Populate the v5 offsets for SA8775P, preserving the
check order, masks, timeouts and error handling.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 92 +++++++++++++++++--------------
 1 file changed, 52 insertions(+), 40 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
index fd96cc861b24..e1ff2df0b157 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
@@ -39,6 +39,8 @@ struct qcom_dwmac_sgmii_phy_match_data {
 	phy_interface_t interface;
 	void (*init_1g)(struct regmap *regmap);
 	void (*init_2p5g)(struct regmap *regmap);
+	u32 com_c_ready_status;
+	u32 com_cmn_status;
 };
 
 struct qcom_dwmac_sgmii_phy_data {
@@ -49,6 +51,53 @@ struct qcom_dwmac_sgmii_phy_data {
 	phy_interface_t interface;
 };
 
+static inline int
+qcom_dwmac_sgmii_phy_poll_status(struct regmap *regmap, unsigned int reg,
+				 unsigned int bit)
+{
+	unsigned int val;
+
+	return regmap_read_poll_timeout(regmap, reg, val,
+					val & bit, 1500, 750000);
+}
+
+static int qcom_dwmac_sgmii_phy_poll_ready(struct phy *phy)
+{
+	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
+	const struct qcom_dwmac_sgmii_phy_match_data *match_data = data->match_data;
+	struct device *dev = phy->dev.parent;
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_QMP_PLL + match_data->com_c_ready_status,
+					     QSERDES_COM_C_READY)) {
+		dev_err(dev, "QSERDES_COM_C_READY_STATUS timed-out");
+		return -ETIMEDOUT;
+	}
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
+					     QSERDES_PCS_READY)) {
+		dev_err(dev, "PCS_READY timed-out");
+		return -ETIMEDOUT;
+	}
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
+					     QSERDES_PCS_SGMIIPHY_READY)) {
+		dev_err(dev, "SGMIIPHY_READY timed-out");
+		return -ETIMEDOUT;
+	}
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_QMP_PLL + match_data->com_cmn_status,
+					     QSERDES_COM_C_PLL_LOCKED)) {
+		dev_err(dev, "PLL Lock Status timed-out");
+		return -ETIMEDOUT;
+	}
+
+	return 0;
+}
+
 static int qcom_dwmac_sgmii_phy_init(struct qcom_dwmac_sgmii_phy_data *data)
 {
 	const struct qcom_dwmac_sgmii_phy_match_data *match_data = data->match_data;
@@ -252,55 +301,16 @@ static void qcom_dwmac_sgmii_phy_init_v5_2p5g(struct regmap *regmap)
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_PHY_START, 0x01);
 }
 
-static inline int
-qcom_dwmac_sgmii_phy_poll_status(struct regmap *regmap, unsigned int reg,
-				 unsigned int bit)
-{
-	unsigned int val;
-
-	return regmap_read_poll_timeout(regmap, reg, val,
-					val & bit, 1500, 750000);
-}
-
 static int qcom_dwmac_sgmii_phy_calibrate(struct phy *phy)
 {
 	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
-	struct device *dev = phy->dev.parent;
 	int ret;
 
 	ret = qcom_dwmac_sgmii_phy_init(data);
 	if (ret)
 		return ret;
 
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_QMP_PLL + QSERDES_V5_COM_C_READY_STATUS,
-					     QSERDES_COM_C_READY)) {
-		dev_err(dev, "QSERDES_COM_C_READY_STATUS timed-out");
-		return -ETIMEDOUT;
-	}
-
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
-					     QSERDES_PCS_READY)) {
-		dev_err(dev, "PCS_READY timed-out");
-		return -ETIMEDOUT;
-	}
-
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
-					     QSERDES_PCS_SGMIIPHY_READY)) {
-		dev_err(dev, "SGMIIPHY_READY timed-out");
-		return -ETIMEDOUT;
-	}
-
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_QMP_PLL + QSERDES_V5_COM_CMN_STATUS,
-					     QSERDES_COM_C_PLL_LOCKED)) {
-		dev_err(dev, "PLL Lock Status timed-out");
-		return -ETIMEDOUT;
-	}
-
-	return 0;
+	return qcom_dwmac_sgmii_phy_poll_ready(phy);
 }
 
 static int qcom_dwmac_sgmii_phy_power_on(struct phy *phy)
@@ -459,6 +469,8 @@ static const struct qcom_dwmac_sgmii_phy_match_data sa8775p_match_data = {
 	.interface = PHY_INTERFACE_MODE_SGMII,
 	.init_1g = qcom_dwmac_sgmii_phy_init_v5_1g,
 	.init_2p5g = qcom_dwmac_sgmii_phy_init_v5_2p5g,
+	.com_c_ready_status = QSERDES_V5_COM_C_READY_STATUS,
+	.com_cmn_status = QSERDES_V5_COM_CMN_STATUS,
 };
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_of_match[] = {

-- 
2.34.1

