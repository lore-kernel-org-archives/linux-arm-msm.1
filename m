Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910062;
	b=2ep/HtbiWU4mKetZdYak43hicLi/HCaUU64WWeo6+ZsZuOZs2yMNF4tBnNDTiiTMtzlw
	 OVcJFie1wOtp/TfJiFGLGu/GrVq8BQS6psdI6ah4zq3IbJxXmWPGzJZgW/aqgGS5pBClu
	 QQtajlFkZ6+zKzMh3qREApuGcCxuqoG49j006VYuESss2pX2g/8mjzsAnWqJcy/dz65ZT
	 NvXtuDDrrqTNwjO0E1UUSvqP49tRwR+mLM0oXnxqGywpT1VKn22rw9f9I3CHLMqrypjfa
	 F0TeK84U6XAa8EeiWrtf3jnbX0JB1tIw3gphg8eVgnoLFB9rcAMVcg/CXDTFF8A7uvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TliiuwHFy3YZkxhwEhACmqeXcSvm2q/JgxWb/wU9FkE=;
	b=KwJq6suBbeCQ0SvX4/To29HS6cVpV4V4lwN2FP5P9kl3ww5Tu4Ia60k1A1ulZETOM6BO
	 CFfiHwyz8B6xkDrAb5jQ5F29NkCm+0rSTV6FKezAkVY2Osznb5o18tV4w2i2cXPN2kBGV
	 A9GYJnFFhtN1GTGzcl5AdbfDW3yTs/0DvjSJGgTu02DP1TllPJGnkjqeYs5u3YCqJqJx7
	 e9P10BagitS1nw/wqpR+nO+YtKrWqILEVPMkJO8j6EsCuUSV2acQt9tJRKBT1Iknj8z+7
	 tRFSeuL5zbPINU2t3rnLJyI3qshjwH4A8nBTxFgJW5IGSoSl46gxFWFyWjDJA9S+WZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="kYy/qDb3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CWX2sZUl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00110606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00110606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kYy/qDb3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CWX2sZUl
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAR37N2396738
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:41:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TliiuwHFy3YZkxhwEhACmqeXcSvm2q/JgxWb/wU9FkE=; b=kYy/qDb3Fdp8rSeD
	toZ0RvJCM66ErdSL8K/z7JLwk5ltEihXZd8XIXIPVzGfS5qvzDAqmmvU7AdNE0P9
	EO6wDbzlSqY/WrqPMADllW0utTNnn2uX8JT9EwlyRIpGKWhmVkdOdhxdw/303v7b
	3HC7tZQurTkTOtNofhmwLrPrfSMY3Eujb3eeqv9Yum/KHJMiBSDvdfJ/81+FuZaA
	s5fm+KcaCnSQP4m2u1lvmAgqIYEyALMTI2Ul1UIRD2pytbAwZeLzhvHK+KrXg3S/
	y2MQuuvb0/2CZDIIMAF2uUoiP9p8QRS1NRlbfAcQ8ut265vOPAVkyfgy4tFk223h
	5gohgg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n9whp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:41:00 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f05b674e3eso23993295ad.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796910060; x=1797514860; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TliiuwHFy3YZkxhwEhACmqeXcSvm2q/JgxWb/wU9FkE=;
        b=CWX2sZUl3WAjS6ANab1lt5j3FvHnvB9mpnw8pLmnG7lTa0s2ru1l1rTezDrbmCIM3O
         ckuCePGhdZ6zQk7V8V+8gEeJWRAnWt21rzZn8xJxHauPyOZGa5bgWwQwIem8IrNwOT81
         GY5vCftLhU4ngnP/2xw7q4aHadPfVIB/IZRfA9JOgGXaqXTWn0vGas1mn0F3zsBVCNXb
         ygsPrUX1tSH+5JOp9ovHbpNii6yUwXmEW712HcHnRmRU5YF3tLEWAKnFA5XTCrK7lJeo
         uQLTBL8jYDec7UTMrUkTB7fKLyQNbhsS7yxhjwwWIbzansTZywl3eXRYs6s+qUfJzoRY
         SsWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910060; x=1797514860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TliiuwHFy3YZkxhwEhACmqeXcSvm2q/JgxWb/wU9FkE=;
        b=caG16VAeAtqauZZLKpyGSY3iRYIzdSor2fG48QFCFiTFcqABhGL2Fb84eDiPJ01wdq
         +1+nBqJbrxWC1ulkWCrp4FCV6wrz2eRumD3/3ow8C3tXg2vXhgGiaQw4d6fp1dsK6Hrr
         3PJODnvRDS0AIcXEY8GEGbh8PU68FyBmxDAjPJzott2HtJ4wYcjh4FMIidiG7gomz+Ha
         nTDePjCJYvGN1CtfXKt3WjbIkvAfBAG2pEUkQu9Hn9UBOk3qxRHOQdxX9LCiHXPG4/sH
         XvbIDn2U3Z1veShcJVl0zabPxi25EyEVORSxEX8MH2nPV8WrSvVAMbok+vziEGVGdzn8
         qB+Q==
X-Gm-Message-State: AB4q+uHpezg90eSeAVmvOPupowrmJNksChWqSqTrJVjtce8wlMAbQPP+
	zPcDw2HUQQKszN3faFLpAkKsl4i67+/bVeiFfJpOJ3uFi+/rLJuMOf8Z3+peQcDPEg6Ja1vxAIO
	TOhGI4m7Z2Z/SshQMzKcxaIBSYRJXwIMiJsZWYATKHo9pY71hIHDiHxR0UXBPw3jFu7gq
X-Gm-Gg: AZFdTZf6yS9ZRkraenNMInnNyOs6mEwd5btOvCg33ff8ZM2cKEpYVY4Ic3jwszkd2Gc
	1uOOOzVnClp1vcSXjjZyVJLJ7KmZJAOpTs88cuJKC8H93pAo1r9zFuo9cidpaKW2/TI+N4sodgC
	IP7ghG3gmKRfYikvDM+QgJrlJE+qlQmhwj298hH8UYNXeLOT4tBatkBcZbIG38sJ8WRQbfbsKhY
	eVuliZzAN9trYw3JVO7SDfkpbXcN5BKnr91D+ptHXi1AvMVftfkb/XMFHJ3KwV0Qwioj3HNg+y+
	RXAswK5sAMPmU0EUr86pAY7mVxjIuGMOsuewjmG+AWaEArOKljHXOeXn0XNbwQ1gB8ZFGmVt/9Q
	Ze8OYOsQU52bxxE66lma4BqWICgR6M5x+U/U3u7IJjwg4S9jIfW9D5uyIpzG+A75ha70Y9LSmgM
	js/g==
X-Received: by 2002:a17:903:1b2d:b0:2f1:8f60:3b88 with SMTP id d9443c01a7336-2f42c572a21mr63644895ad.53.1796910059481;
        Thu, 10 Dec 2026 05:40:59 -0800 (PST)
X-Received: by 2002:a17:903:1b2d:b0:2f1:8f60:3b88 with SMTP id d9443c01a7336-2f42c572a21mr63644615ad.53.1796910058913;
        Thu, 10 Dec 2026 05:40:58 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm40394045ad.34.2026.12.10.05.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:40:58 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:10:26 +0530
Subject: [PATCH v3 4/5] phy: qcom: sgmii-eth: parameterize readiness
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
Message-Id: <20261210-nord_ethernet_serdes-v3-4-ea7a25e2b89a@oss.qualcomm.com>
References: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
In-Reply-To: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910036; l=5018;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=QixMl2RggNNO6wBkOO9U8yu4zZ7Xiwn0CDfRi1fEUIk=;
 b=cDs5kRWIzLRzfHcL87Bqo6BQDhXxarPZbK0ssOqTIRhammcRP95vkIV0Px/Ed0VrOw9F/+aZu
 OmWdVXcTMxLBQsbR7Un/wCyRHS76emxZG0XJEJaD2NhKNKfAa/taleU
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX8MTPvjQxDwxN
 5a0Kx+2AvI0N+zDt/LOtWJR32IkX/Nl5srkLyek0jWlPgz8LqB0zSf2YLrF4Y6MrxRozqvYAgBj
 HgzEsb4KX4ybP9bLYsLZIn1uemPFr7pd4f026qdaJAkQbJqhlOmdHUUS22Npe5oK67jeVTwEy6b
 GaDm04AS2sQ0H4Rn2LoNBTG6Qen0BRT5t1J/LBkbypKhrECc/m3kA+mWdGhs3PMvORb+nG8RSHQ
 EDgYhoJmwqUbeRgnsSP8YrElQ/ar8vuW3mXEkItJgfiB57xOM/WNlQbm2AWQHZZg5gxz6nrIEjI
 A5SJFxNkeRw5dj5QLLPrUevP7S+FPMzeWFZCmXalnBq4rnqEdyle3Sn/34OazZnHBXshzaxf38c
 9jM4tac/Fb+lwacArCP2fho4bf8Y9r0Ynjo5Zoc/ot877h3YXduPpVjNlBy+ipw0rZxE/O1athH
 2RGmPeYXduWfc7g/oPg==
X-Proofpoint-ORIG-GUID: EVMwa8FTs9s_BsDmUsTwEyfjYQrds2Hq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX6dqkoENuhQKQ
 yAT7olm1Ybi0nIJ9Svx/4vsJqXrtWYfeDj67GvCY0JU/cHVQZupkMScW1xw5yAmvZeTsCEcwMSo
 JLbwNrgJaMc9Hc2tjR+JwC5aNBlMWCw=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1aabec cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=cQKIQBoqQgeLGVT08DUA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: EVMwa8FTs9s_BsDmUsTwEyfjYQrds2Hq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100054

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
index ca63e0f5e2ef..bfa379b54269 100644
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

