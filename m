Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644139;
	b=WZSHT/1cEC3aGgcsaqo8ySFBx1zlxcLFxoXe4ZqmQw3hVIwRbfj4esXWmsO1TckFlkKZ
	 dGyolBHT9ydnax80kELs/szTZzw1CdGfe0PG/qSnNRQUEa8XsqK52Ny3hgGLcthJPDzLv
	 rYe3llVNppLX2zavCkAcniK+jOfZxs0ogj4McNZi5rH3ADI/r78P5UmBSgHbd0reQjGqq
	 DoHb9V/CJKG7tmM+Yvs4VqsbFmnwquSIOpq4FfKXR9xRxilRpjCT4+KnO3SFyWRAB2bSi
	 kiiBy5zJpe/UnjtiP371sEGUPxDO+mZg4zQo6w4O/Ppnodl9m9QixOS9UXJDWzY+43g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644139;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O8EsesalrV9cXuLK9u7g90yCjkVxo627eRCsyrBfsSc=;
	b=mGGI03FNFR4XpIfQ/CTiT6gb4vYen33se+ikJwsXj6e31Jy5Nk0RsnFv5P1ZarkDB+5V
	 QS33LT116k70qhOmyzM+raaItWH56P/onhjRXNEMelDASxOiDs7zbjX6+gb/5oSI3l2yf
	 WZcz633M8aRq8rUrF2bM9T93MmEci1aQE+edRcubcx9dnmJlcAkgdwCkWLO9mjWht1Evt
	 Jh7pgPIHkQNpvKhp35R8FFqPtbAvSxb5+AwBv0bKiXftyp8AQULEgcOVCFhH3GcNEEQkH
	 Sbv3JNi1le9XWQqfXohzffaj7MoqlYse9QufH/NBta/No1MCYZZd2C2f8sgzSVIvECA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyuMMIBU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FlH0bLwY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21C5606A331
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C21C5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyuMMIBU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FlH0bLwY
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQnc52066650
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:35:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O8EsesalrV9cXuLK9u7g90yCjkVxo627eRCsyrBfsSc=; b=FyuMMIBUv08AsHoK
	rc0PjiMwQiINb2lzdly6g4dx/o0Y9siOm96qElBVoR1U3mM0W1aVhR2x1l+8XJYv
	/8lInkOReXt2doQMePqRY7Ee418Dmu/N9Zh3RPfL/uTIPwc8uZ8cLAK10x7EX7y6
	w015fGb7InnwGlYhEnIH6dM0zg7w8iNIOqyDtqed+JlTCRDA+P0ihCG/PqANg/sy
	j/A3GPy0rsNPC4EFkiucALGvLEvqinbpRaReLQ1rwJMUYxsYBjvPiUXVy+4v9maH
	4GJeyGzQJlKgKoq9mpB3YBFMqkpN4z+UoItoPpAGL5KwHwwfGT+x8GivA4CLRo4j
	UNKUQQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r0y2e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:35:37 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso1539753a12.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644136; x=1798248936; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8EsesalrV9cXuLK9u7g90yCjkVxo627eRCsyrBfsSc=;
        b=FlH0bLwY6e05Ivd5kGKfjNQOCYtR+sGVXoSVMfsDGvNpKdPoEpg2t/5H3FKVYheTOR
         DYKvYPlisTZ1B7XsMw3F1NZMV8b57CdRpxaMakIzR0qUE5GAYfTE3cjfRv2tzj81PoZn
         yOQZZ/lQZxU2DVlEYF7I6VWJAQGChvdg6DDPtHhGNYFhJyhnJgZ3f8fshkGbSr7rtdkD
         CUqXWdECQd1PlQYcDqNGF1CZia/c35fsBv4oijjm4ZOB5DREFsdJsFxqb5aup6y0UI5i
         tDh2wM72XLhcyfx6xRsk8jWvxB6UQPJ5GnzE0uYvgUcI5eUKo7mkJJ56En5rKjLSnaqX
         kzJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644136; x=1798248936;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8EsesalrV9cXuLK9u7g90yCjkVxo627eRCsyrBfsSc=;
        b=dmNhvZaIbZLtDWSOwJhe+K+FRU1VmSvt17FSxv+yT8zfrQ4aE3TcNV7Esf6xpfbeMm
         Cl1hK3k0rpAfaVZGQ6NTx0EA3wuSZ+bwaTRgQS6IOBpFQRdIpboGO5jabHGXinekQR3w
         lVC6VSDEw3XY4ONPA5b4LMUCu8r9fX0cKV7fyybPrJK2Mq1PQJ+NatlmFqx2bu4VQdng
         +0unY1O7WjHr9IZElLpCqaB9lmkqXsppWgHoBd53+W6/6r4+7FirVrxURuUw6L3e1b7i
         8Gsd/mObIjasu0FFkg2mg+4oZnPNoljEz2tboaL+z7FQSx478yNxUk7B3/NAB4TVNiFm
         rqAg==
X-Forwarded-Encrypted: i=1; AL+hErF86/NLoahVCg/48QVzNZK2a9hpkeAsvL6GRmA4LjS5sH5FC9vtF6t/EKAnMVGvLxnaI93319QFIkcNDYBd@vger.kernel.org
X-Gm-Message-State: AB4q+uEeLNX1t4qHmF8w9/FJmV6UyDVSiPD/EDt6KJdf3sm/ySfaXYQm
	D9mOmrU1EuLx9Z2Jt4LsBDIS5Kv7Z34cWVqgR/bjZBJaCLTObKUXErn9YMEf5eEUFWWNlXtmCCR
	vyZXSd4139xDxphieeEJJjhlkWZGh+SdBcvgxTuEk0Unxe2KjGT6U3329QH8hhuCq3dwN
X-Gm-Gg: AZFdTZdRWN+io61+5lqXQyEi2ttGnNR6wlvP1n5DgUc5st/B2jpq/BCoKDz9XIk/j8p
	qJsczFGiBoKV5U523WdV9LGbEKDFU8Fw6PJzqZIMjSE/WpfT4mr3by5g9QReYKdVapkF338mGAz
	wpe+II9/DJBVFgbfgPBr6auIDFV3josfSlGJZJPyFxK/q5Cz3f5tS/Ux07rQYF1Pd0R+nOt5y/u
	Y/k3sEqL0DBeO5Hg1F+WBvYhfaRDVFtpZP+m5su5+BWPknKoE6PLij56/EOtUPr+yyeIde5OV1/
	t58GGxGM+VxEZxk9QjrtDOBpxhSlBul36IY/kKDhYJu2LntPJi+lgaSLZhBIu3e7NC5Pp1BCnkp
	ovGNpOGCSjRcqxA8s/jY1pixWy/R0PwZ+5VSs23zbhnEG3B77Ns4K6iUikCzBseW19UpZZSq6Xj
	ZqfHyNqs50E3K2TzxB5zY=
X-Received: by 2002:a05:6a21:3b8e:b0:3f6:11f0:9508 with SMTP id adf61e73a8af0-42ccfd8ad66mr212621637.22.1797644136332;
        Fri, 18 Dec 2026 17:35:36 -0800 (PST)
X-Received: by 2002:a05:6a21:3b8e:b0:3f6:11f0:9508 with SMTP id adf61e73a8af0-42ccfd8ad66mr212593637.22.1797644135843;
        Fri, 18 Dec 2026 17:35:35 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:35 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:43 +0530
Subject: [PATCH v2 07/13] phy: qcom: qmp-pcie: Add PCIe endpoint mode
 support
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
Message-Id: <20261219-nord_ep-v2-7-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=3292;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=52DEYufilcetmGPQg9Wd6e+ZAnJ+pWP+5tEDcbdtlHI=;
 b=c2p1MvRXcBLoC1T8rndBWQmr3qnxUH+aRfBnacrVlbt2YqcGWlRa4/TnEvILJoG3OOl0uc7Ud
 JLMAsC2hTWgByG0At/VazSM7B5z1rcxcBzS8ewKvwif4VyXAwRj8RsM
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX7rdwc4Wuo784
 XT1Qy1dQ22Mmnl17gaVtnRSWgEhAHXk36KGwA4k2dC6UNEBRKRA3sPy+t/CNGyuLdSeA1F2cRxv
 HsF5ewCpCrUHC1Si7tQ0u+WYVarzL3c=
X-Proofpoint-GUID: hY71foMGKU4LK9nvlnKw-Tc54AnGBoXY
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b25df69 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=6UplpfP5sh12OrJsvicA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX2zLLdMof3Rc8
 hKouRIsj58TUtBhZlz6tQn1kp8f34t12AdOPHdeCcqEru99n5tgrgZ/0yEXzhZUdHlD4p1ryHAG
 HmtalRiBmw+CLr0CXgpsv2XulinjMkCE6DbawrNdN3VhLPvjUftlJJoL9vh+SKa+UNWzwPhxDIV
 2kEqo6vOz7X8EYT47xBQybNvyIhJOxpXW7mTnxv17gjHVoCnwM6FW/jehTTR77qhFnHdl9sDtFV
 htu4GT4yIgiEVtlGWSN7NIVtY60Dy/GjBJ+E3+CxM9moFdh+yixEuTa152W5lepw82aYKK0cWvY
 w89CJ5gi99L5R2rwAW5kLu6Y6grKAAnAiHV35tbosCDW6GTLlnmRHtqoV3vzyFaYOqmvvQfx5v2
 52TbfphwGXi8c2Jcj8KFMxU/61CcajBLW6m3xTXTO3NBK7pSR4FLPBbDrVBmtrWeaj0IkQ3AOZk
 vAAfg6uh+3Qt8j3q8sA==
X-Proofpoint-ORIG-GUID: hY71foMGKU4LK9nvlnKw-Tc54AnGBoXY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006

The register initialization sequence differs slightly between root complex
and endpoint mode. Add a .set_mode() op that records the endpoint-mode
init tables to apply, and an optional per-config tbls_ep delta that is
applied as a second qmp_configure() pass over the pll_common/txrxz/pcs
blocks when the PHY was put into endpoint mode before power-on.

Configs that do not provide tbls_ep are unaffected and continue to program
only the root-complex tables.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c | 26 +++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
index ccdb7748a9e1..72a4f1e5f10e 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
@@ -13,6 +13,7 @@
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/phy/pcie.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
@@ -89,6 +90,7 @@ struct qmp_phy_cfg_tbls {
 struct qmp_phy_cfg {
 	const struct qmp_pcie_offsets *offsets;
 	const struct qmp_phy_cfg_tbls tbls;
+	const struct qmp_phy_cfg_tbls *tbls_ep;
 	const struct qmp_phy_init_tbl * const *pll_tbls;
 	const int *pll_nums;
 	bool port_split;
@@ -121,6 +123,7 @@ struct qmp_pcie {
 	struct reset_control_bulk_data *nocsr_resets;
 	struct regulator_bulk_data *vregs;
 	struct device **pd_devs;
+	const struct qmp_phy_cfg_tbls *tbls_ep;
 };
 
 struct qmp_pcie_multiphy {
@@ -930,6 +933,7 @@ static void qmp_pcie_init_port_registers(struct qmp_pcie *qmp)
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	const struct qmp_pcie_offsets *offs = cfg->offsets;
 	const struct qmp_phy_cfg_tbls *tbls = &cfg->tbls;
+	const struct qmp_phy_cfg_tbls *ep_tbls = qmp->tbls_ep;
 	int i;
 
 	for (i = 0; i < cfg->num_regs; i++) {
@@ -957,6 +961,15 @@ static void qmp_pcie_init_port_registers(struct qmp_pcie *qmp)
 		qmp_configure(qmp->dev, port + offs->pcs_lanez,
 			      tbls->pcs_lanez, tbls->pcs_lanez_num);
 
+		if (ep_tbls) {
+			qmp_configure(qmp->dev, port + offs->pll,
+				      ep_tbls->pll_common, ep_tbls->pll_common_num);
+			qmp_configure(qmp->dev, port + offs->txrxz,
+				      ep_tbls->txrxz, ep_tbls->txrxz_num);
+			qmp_configure(qmp->dev, port + offs->pcs,
+				      ep_tbls->pcs, ep_tbls->pcs_num);
+		}
+
 		if (cfg->port_split)
 			qmp_configure(qmp->dev, port + offs->txrxz,
 				      tbls->port_split_post_cfg, tbls->port_split_post_cfg_num);
@@ -1179,9 +1192,22 @@ static int qmp_pcie_disable(struct phy *phy)
 	return qmp_pcie_exit(phy);
 }
 
+static int qmp_pcie_set_mode(struct phy *phy, enum phy_mode mode, int submode)
+{
+	struct qmp_pcie *qmp = phy_get_drvdata(phy);
+
+	if (mode != PHY_MODE_PCIE)
+		return -EINVAL;
+
+	qmp->tbls_ep = submode == PHY_MODE_PCIE_EP ? qmp->cfg->tbls_ep : NULL;
+
+	return 0;
+}
+
 static const struct phy_ops qmp_pcie_phy_ops = {
 	.power_on	= qmp_pcie_enable,
 	.power_off	= qmp_pcie_disable,
+	.set_mode	= qmp_pcie_set_mode,
 	.owner		= THIS_MODULE,
 };
 

-- 
2.34.1

