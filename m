Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489425;
	b=kWzuyozIOJ6jmtx062RmyUSbz53tlgZ/1vK8gRxvSlHqYil4PRiPu1FDpPMcAZC5q5kN
	 KLUwBAa85VuCoUerkBoVzBarjQ4kYCGlTstyEwzcrR2dGae20LF3nn7BsezUghsk5nXIt
	 hFeF6hNx0mwozNv1RPArHkdGebY5+95CIPuq0vKcvJu75T9n0A4EkH8itsc2Mo1HVck2J
	 0bdlHK/QyDRvMBJwQrKSm9/BFP4jL+4350yMGjArAp5OceDAtjw6tW2lcEES6wxpoLvi/
	 PGNkP4B12Ke2IY4qbCqehqYAkiGVBmdQ/FO+dF7WmEd3nRASplxrAF6W2nnkQGmz69A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2FkyWTKtlIhKyaH/XJv2ivNCPlUkM3sQkaP1OjS3oX8=;
	b=0y+cJb4hiaGztEy0KGBrtipkiv399Wa9CJ6I55rybzc0HD86JDZb8+oMojsdTd8OD+sT
	 bfWjUjeGAOH/pE7+V2oZXtWl/xOBOkJSZaBOHqQCv7DQWsmAPW07Yfb/4VOPwC6rBqxuY
	 GE9V3VXtTNDqWim/fEY357CwSZ79mk39CNGQjwbPcFEfqvbXYa/GLoLzogdktWDwID3ZP
	 Yvq5BixwDwRIFfw1ezibIi454WO69bIeVWL8k89uiLNfnFoaaw2qiQsUsSrDhwBNBt3j1
	 GdVPoTMt9wIIN7VUtABr49VnzHUeWUMljPwf5sAE0rgUT9ft83iEoJVjWLycR5bWa1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CA7yZY9p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZyFDUbQM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C49606A321
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C49606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CA7yZY9p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZyFDUbQM
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b3Z11317937
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2FkyWTKtlIhKyaH/XJv2ivNCPlUkM3sQkaP1OjS3oX8=; b=CA7yZY9pE07663M9
	/DXaRHciFEQ+n8i257C78Uha+AuIEW7Xmdvl+CUHPMsjz9ZanSIrbX5oIPsPmUZb
	c2IMOQ9/1D80ELfnnwfb8DFGvtF4t04VulabCe53bPsrDGNRe9eAS2Rv6Unv3LlS
	37aLkpqN3L2y4TpWViOrjh/s4gbSZivgGGyJIXiUvpdWaRdh7ibhkewckxn1A497
	+rcReoF218lOjCY9TLBimUkpVKPF7h0gYhTXjeMJ8SbYNIBlrvro27U1AANfd5Bd
	0tgSoT59pUU7om6jTwomSDg+UdpB4KxTIRUeWSdXkYJ9F6D9YNdgEXmqLiSkLS/Y
	c+L6SQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cha3s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:04 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f5574bcc63so687475ad.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:37:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489424; x=1798094224; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2FkyWTKtlIhKyaH/XJv2ivNCPlUkM3sQkaP1OjS3oX8=;
        b=ZyFDUbQMGVI4mOPzQnc76UjotoUZWsgd8sGg1twUzRXLx1icpBkapIJHXDxtq2QkIH
         1kPbgo0rzSOEG6kfQwLquBrlocNnaEO3cuQdSnxT4R6hZAgvr5U0yv6seUL8MUET10P5
         YC3bdJGeTDsNSKmWaXmW40guSyRWxqkVUAa5jl6v48vTkmtJlkMJ5pEU/WBy3jPgD+Zv
         p6U8PXTDKTkja1wejo1lZ+wZfT2JoqDoYsCVaVru3Uyg/EeBBcM0dskIN9D2CKAXcfdV
         WGebiOk2RburQdNTqMmWeKf/N5S/Dwf1M2VNgSccJupxQDmNxRGaFl5+0TnoLHWx/A22
         ju+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489424; x=1798094224;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2FkyWTKtlIhKyaH/XJv2ivNCPlUkM3sQkaP1OjS3oX8=;
        b=gY0QBZPbJmTnxc2crNZk/Y8Pxa+bNA1PP/lDpkY/vFq67pDAGHCV1njwNuWWd1OKtl
         scD40QnEKgbsZf/2ZLRsVat5k71XAi5jnGNunM22pxfXyCrGsszPjkhGh5TLFm3W6166
         VT2ODIFIG0J9ivMMkEYE9K30SRxT5xGmVu3HrVRU9dWiawo1Z/EVTrx0v8OwgxFvGJkU
         ndVPGvEvFqi8JhQHrVSAS/x0IYNXV3yFC9TRp5le7jmQXPbuRLXcVNh70IP3NAsO4efz
         SwZ6sbQ3clFXpZUH2lToKDmQmoKhwFtkM+6mqTYBIyM50Aubr3h79fuurIfRu47Vb9/z
         UJAg==
X-Gm-Message-State: AB4q+uEIm/CmKsrHPq0+WsrRPUeWPKhpOyn/PpBzcvYxKEhrCj52Daqj
	32YY0/uOMC+q+LZrLvSHoPGXPwLQbngIl2Xi89+oHgNQ3gs7AQdA7eBXovwa4UZSO6x7kbnmpYi
	i7yRxMbADKEplPLUtv+tNeafbHVZA8XTciW04MIxXczKZxrpPPREFjAUZ2muvS059B3eg
X-Gm-Gg: AZFdTZdmyJC2zY8GaQm3dsyk0GzWnnw9PbEiNkTXGBakGn2DPjusYFtE1f3WINOlsEM
	R5uCP5mn9ED7pShi2bKdZkJA7EVeK2N4ZCPBH33xthR3mSHdxdWsdFqKl5ek4Uqi+I8a59KT34B
	mp7iyJL0sc9jbEDd2c5XVWYGsI9MVG1WtJ+YTS9Sx6U3t0/AslDBvzLcW3FZ38grxJjkiAyUVzZ
	+MtqwWB8crlk1ygzXMs/pTPmj9IzEHK6P3xX7SMib7lq3IylrvP/M4DQB6zDZtOCg25i5zhTwSb
	VVIBMjNmocfBVfSLeoeIBgU1P+h3GWbzOc2cc87HfTNrR2Dspd5v6KKzAztuw4YHNIzKh++EeSX
	7IBiZ/jXyERAeVhMGp6H3Mr09EdgKGsck9P/PYngHOwPaPije+hoBXo2qg25DbY07Lqx823qo+T
	RaN7rtsIt7xrk=
X-Received: by 2002:a17:903:3805:b0:2e9:6b5b:3db6 with SMTP id d9443c01a7336-2f548a2ed46mr9258185ad.30.1797489423965;
        Wed, 16 Dec 2026 22:37:03 -0800 (PST)
X-Received: by 2002:a17:903:3805:b0:2e9:6b5b:3db6 with SMTP id d9443c01a7336-2f548a2ed46mr9257925ad.30.1797489423501;
        Wed, 16 Dec 2026 22:37:03 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.36.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:37:03 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:21 +0530
Subject: [PATCH v8 05/10] phy: qualcomm: qmp-combo: Add hardware-specific
 dp_aux_cfg2 and dp_phy_cfg1 fields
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
Message-Id: <20261217-glymur-phy-v3-v8-5-404b959b4d03@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
In-Reply-To: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=7144;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=VpXk7JlDFIjcy0LE2kLwcNYJtTpv9MJW4k3T4S/KQg4=;
 b=Ak5npcGRngIuLujGQ4y5KvNdzrhjZMe8jSk71Piv6t7KUyILb5aY85yw+0Xf1DA4tkpPuK+Xk
 SIV5VAzCCOXCE0F7HAf6vIFpk1PwNxH+yDt6kXKIU+2LqVNlOBB+JDD
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX9pFA1iEkyUyd
 kJeehH7PpvNEMwhvGShj2et3ZOilX5DV00Ys78x0vQaK498+egLZC86rM/sIuqFID90NClUylIQ
 XXkyHTfdm8s29j27fzcEJTXQYrOmXAg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX92WkNmNX9whS
 YjBg4P1H5c2a7VaE7lQRWYT+XNvLiMFPDJsp/KySdloZ4kkKS6xfKvoyxny0sfmtpsSy7r3RfDE
 4euxz/wfp6MjJX9wqqbmsNXt3sKkIpB+8YFrcL1iRJLEhfTSGQhZPuYMov+0ZKBujnuojVsazjD
 f1D8LcqBec3IcPJA/uz6U1M9Jhfpn90T1g+CyqF4bX+5jOg1GpEgKBWNC6x9mll2ji7H2JVbKF5
 XU8IFg9LB4OqXn69UeBebkd6hhvqR3PJQmVj1DBE5XDz96Lue0Hi1TiZDwIQh3j0e9ICF4CnfGl
 QituGRRqTUngvvXP9NeP9TaJUZun6wItMwtA4L8JadQNpj1PURYkRN+nYFTaLutofaCa14wvGfp
 BDGFpOQXlMafnfEai/1KwPdOwE5g5t5b+j/Kv/NA1/mml83gRgxV331F2SAjVHLSozGRLdyJ+2U
 yO9C4emgkrbvIQeAhaA==
X-Proofpoint-ORIG-GUID: UpT4YwGp9ndWwC6ZrOGc-b4W1w2jjpDq
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b238310 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=ewTIzfVZd68T06PS6vkA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: UpT4YwGp9ndWwC6ZrOGc-b4W1w2jjpDq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add dp_aux_cfg2 and dp_phy_cfg1 fields to qmp_phy_cfg to allow
hardware-specific DP PHY register values to be specified per-platform
rather than hardcoded in the configure functions.

Define named constants QSERDES_DP_PHY_AUX_CFG2_V456/V8 and
QSERDES_DP_PHY_CFG1_V456/V8 for better readability and maintainability.

Populate the new fields in all existing DP PHY cfg structures:
- V456-based platforms (sar2130p, sc8180x, sc8280xp, x1e80100, sm8250,
  sm8350, sm8475, sm8550, sm8650, sm8750, nord) use V456 constants
- Glymur (V8) uses V8 constants

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 39 ++++++++++++++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 916bf07e9aa8..56c5a7022bc0 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2503,6 +2503,14 @@ static const struct qmp_combo_lane_mapping dp_data_lanes[] = {
 
 struct qmp_combo;
 
+/* DP PHY AUX_CFG2 register values for different hardware versions */
+#define QSERDES_DP_PHY_AUX_CFG2_V456		0xa4
+#define QSERDES_DP_PHY_AUX_CFG2_V8		0x06
+
+/* DP PHY CFG_1 register values for different hardware versions */
+#define QSERDES_DP_PHY_CFG1_V456		0x0f
+#define QSERDES_DP_PHY_CFG1_V8			0x2f
+
 struct qmp_combo_offsets {
 	u16 com;
 	u16 txa;
@@ -2568,6 +2576,12 @@ struct qmp_phy_cfg {
 	int (*calibrate_dp_phy)(struct qmp_combo *qmp);
 	void (*dp_aux_init)(struct qmp_combo *qmp);
 
+	/* DP PHY AUX_CFG2 register value (hardware-specific) */
+	unsigned int dp_aux_cfg2;
+
+	/* DP PHY CFG_1 register value (hardware-specific) */
+	unsigned int dp_phy_cfg1;
+
 	/* Set if DP mode configuration should ignore TypeC orientation */
 	bool dp_mode_ignore_reverse;
 
@@ -2823,6 +2837,8 @@ static const struct qmp_phy_cfg sar2130p_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -2959,6 +2975,8 @@ static const struct qmp_phy_cfg sc8180x_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3005,6 +3023,8 @@ static const struct qmp_phy_cfg sc8280xp_usb43dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3050,6 +3070,8 @@ static const struct qmp_phy_cfg x1e80100_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3159,6 +3181,8 @@ static const struct qmp_phy_cfg sm8250_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3207,6 +3231,8 @@ static const struct qmp_phy_cfg sm8350_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3254,6 +3280,8 @@ static const struct qmp_phy_cfg sm8475_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3299,6 +3327,8 @@ static const struct qmp_phy_cfg sm8550_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3344,6 +3374,8 @@ static const struct qmp_phy_cfg sm8650_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3389,6 +3421,8 @@ static const struct qmp_phy_cfg sm8750_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v8_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3434,7 +3468,8 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v8_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v8_configure_dp_phy,
-
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V8,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V8,
 	.dp_mode_ignore_reverse	= true,
 
 	.regs			= qmp_v8_n3_usb43dpphy_regs_layout,
@@ -3481,6 +3516,8 @@ static const struct qmp_phy_cfg nord_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,

-- 
2.34.1

