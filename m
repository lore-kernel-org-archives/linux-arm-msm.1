Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260089;
	b=uEkUHQ7or7Kt0NQ2AV2Md2v7D03Cdmql6FVi+zWll4xaPZx9O7OcBiy7dOAIBDbyqNvE
	 B7mno/acUtpKbkE2VallBybVdX+92c/x7sMfLJeCuZMVAAfKBuxN/9dCiyNCq1f0HwzQ0
	 7HHyEEd7gdD4SHa3lwvx6lzo4B5FGeyTpY9FllSh6kVIJScj/aeLpjTRDwwUpzrR0jshw
	 aycHueLpxNlB2xXBhX3l0jorpbZ0CUhWDg+0cU/7aIrlFPoMyPal9+RZpX+27QFk28FMF
	 MrrqDbyJwBMMzmFXP7MicLHNLrev33QBx9Zq3svnUlR1r586X1XtEWYaZUu1kjPTN2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xMpcDczKYzVAmulceJx6HoqviLUuAf+mIxItaPtmGNM=;
	b=hEULxcjWmF7Y6RESHmOUnaIRhlSaUrZXwOpA3W/FeNdYRFSNv3P4takhR38I4XvAIHxs
	 ngO7+mMZe0I2lrX9xYzC8+/I0XwwMzuwvNB7S/JgqufvQsmhg3UNO3itF+UDtl34+U598
	 FPCbDHXsq0AjrcR7vvV2cChrC59W84RmeokzUxj0akqROmcksvOIExjk7Eu5ai0nHjcN1
	 3gIwCXWujq8tjhi9NMfzWExzEzEgZYs2mSAPb6Ug8Q+h+VkkDOeUY7FmuOHHMP5mtvOWG
	 zE6LFhzsuzLAWY73FxQp7adtZLBCV6XuWTAN/a8ahvUz7UV1dd5lsKmyj36vvm+qD0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JRr0jioq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cl4A6HQJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1979606A68D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1979606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JRr0jioq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cl4A6HQJ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjtU7367548
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:54:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xMpcDczKYzVAmulceJx6HoqviLUuAf+mIxItaPtmGNM=; b=JRr0jioq6WDINneq
	s6ikYQtt4BJ59dI7KI9CxHx4cokA3O1TfCD/LNSCJHolIdzLEOFHv2dciGX6YXY/
	IjA4Mzeu/zHGQ3NTWI9h+CbhZZ+wvanUjVv6l3sCI1dqjsHwU5JfptCCzM7G0VLs
	LCuqCkVNEgBuy47jNCiSByfsnH5TNPvu0bD6jpewsMea+nHmpDcQ0HRHDl/ElJas
	70C7mBIvap3kgkz5PyTOTw8GP+liQr24kD+Af9NXONHsaT+wENQImDJkOsSmGcNE
	qi8A1uYPWCDSXQC/gNQjx7OLvsZ7es93wIJuuxU6XZyWNPcPMFL71mZxXF8JQv8o
	8O8exg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2had8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:54:48 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso3107415a91.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260088; x=1797864888; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xMpcDczKYzVAmulceJx6HoqviLUuAf+mIxItaPtmGNM=;
        b=cl4A6HQJ5SPRc9eIAw9mrP83RhVj4rULd4V/rtz+Jcd0DI8Y+7D844JOHK1aN4N0PT
         iEiLbusN3AsPSRlC/vphNLG4DOJbLVLB810hHfrJb1/uSc5/oQTRtns4tL4DSG3H9G20
         dtRkP80cmoQjWuCeMdGaDpCk5K1nhKORL334LwtfK/jupa1WnD2H4D4anhmGeiv7RLnC
         AkQBSg86qexw04bKWUBmI/KltzvOknSG5HgLZg1cJIR4wNcHLVnNWv1yTXX7KzjDgTjg
         uOvWJ5Qmg28UyPxnhhjYYfOBuyLeqScTUt3CT53qLtKEPHBq9o5Dgv0WSl3tHX9SgI1Y
         iRaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260088; x=1797864888;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xMpcDczKYzVAmulceJx6HoqviLUuAf+mIxItaPtmGNM=;
        b=eX3h4xRwDNmNcYkbGZ+g4gfvWCYWYEA0NJJ9egU7r0G7wsUXOrw+8neI+o2/vbtr2I
         UrqXxioXfKFdnspMChOtBeqDGJyam2mldFN729bND2QC1yG2Wjr85bQCilz79l6p6nf4
         51Jfjblx7Z0xHt3Au0/PzM2MrjlM1+xVdUzzFvJlP5aFOPXz6hVsM/gCfHtBTkhIOnyP
         btpNZO9s7bGyg/9cnMTRITZ4lg8Eu+0MVs/Pjl33XbUuVFQE97DyjonErZBY89HlXpOS
         TVoZ1vk72+6QJGmQLscDz2BZdZOCpNukF78f51DVSrIMatbs9siRirPXtpintVFhe9w3
         yV8A==
X-Forwarded-Encrypted: i=1; AL+hErGJxk0YOn3iXfFPwarRv9A24S1ZClDV67Lx0PVkaOK0zIpnVvIvqE5P3M8bv6Ji57mb14TdFExEua1tWDYh@vger.kernel.org
X-Gm-Message-State: AB4q+uFwsuVAR68P10GF4O/rCcxW2yrAc8f95h04JDz+KcGbmVjcnmnI
	E2VikhgtRzKCEhs0bMHdFghahFHR23zbodHbDB31uvovlAYgF2UUG0kJ7+pfXLGN+GFJ6ZH62ER
	JBeBobYoCahvCRyA+4yduheeasCZdtEgm+fPr90LiopoFu2JvhSiEvucMAzg9aiChZ67f
X-Gm-Gg: AZFdTZfoSI1vA5gKpCJMTFlr+WV+Ow63jmOuovdQtKi7oK04bO1gAiWmqcxGmRasFLf
	/BsCWI1ai+rN6wrbBo0NbuOl/zgDGNgk3RpQV4SS1Dpb4YAh+f8QY4YoJfhw79FlwACm8vVoR4n
	jSMt44qi5hdMxxg7UmoVnFya15Esv4LG0n5nmmGSRhaJGZPbbqiS8cZLtWOsxpkRDh4gOR5He1D
	5VghYko1d3J+VqB7K0TB9Bc6QeEQCWBorFNwiDPLMba8HgOXdJtySBHOzThV/AtkQBTVplWVujI
	K2vHUR5xnPqJLAG6D8RpG0BL6iX1bKH8QaURg5LNufWDwQhLdzSwbn+jstuh4Yb9Xgrg5b5BWws
	SgItnlWrI3OG7V4UeClP+/EgvPHSXi7bDcv4lq7KLMJ0bTmcIFjBmSoW4q7cnFMBcUHKJxbzliN
	rsbXk=
X-Received: by 2002:a17:90b:33d2:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b8e9d2c240mr4574325a91.4.1797260087517;
        Mon, 14 Dec 2026 06:54:47 -0800 (PST)
X-Received: by 2002:a17:90b:33d2:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b8e9d2c240mr4574271a91.4.1797260086968;
        Mon, 14 Dec 2026 06:54:46 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.54.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:46 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:17 +0530
Subject: [PATCH net-next v5 10/10] net: stmmac: qcom-ethqos: add QCS615
 EMAC support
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
Message-Id: <20261214-shikra_ethernet-v5-10-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=2581;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=AmQJ8x/iBSbu4fy4rRLJyhI7ZvUK+JhoXfTMdxM0OF0=;
 b=RziZucnilnl7mZfaiLIafu0fSJmsHyaPnQ+Zs4afIxJV7hVoE7dxhCp+VUa304wOrqN+5pVZX
 7uxEUKFyF1JDD9lSYSrJUWRiGyhi09zVs19qpV/D6KWIVr5v6gzimdw
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b200338 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=xWMM28fyptsBQFLFCwEA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: kwtrlYw75HYcVBTnkkk8q_Ap-uVXc6bS
X-Proofpoint-GUID: kwtrlYw75HYcVBTnkkk8q_Ap-uVXc6bS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXxEiKxygWk7Do
 cvItfOtDUyGRL0r34Va4WdF3R6wOdYi0ECUdzRI4obP/oPyHucilL43lnhwVBhoBYl3z+rJ6QJV
 rhEheD3cWOJETY3ZpTxsVIEPRBnahUVsemmaUdQgDvUL27yExtkst6yWMButp85XWMip+stbu4K
 U7EfLvycYWVjB/9N73+gmpx993fz4MYZOP7+WS31NFZJZqEe6PjSvABbyU1wQKCb3592fOIhKIQ
 eLbm3SaFn1lWO/GfUNnH8ANjWIVCgHkuwiW2e6lrSla4PDgFL6SxSo1h8MjLmRdbcMJ+CqfZwzo
 5p3UcAOyY9YqF8J3rHfRBTQVlX1hFTJBNdsJr2IAfOTw5PoVCPzSMZBi2kE5k52ntv2jsrYz9xQ
 0PxAcgXDTxFO/0lVXLI2tmAq88xFRMxsYXye+bSe+enJZK8pZ2RhpqXn8T6EZkY0DbEtCP2Emy+
 negPL6kfjQF+3arlrVA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX+YRiiP2WnBsY
 sGS2IcaR0bQGVhv4Enh8ESsw9pHm12cn9T3q9ePcfJTQxOHUapx43y3YZe8dbku7WxI8QwyRmH5
 l0swgYthb5sbaCWjjMtDl/Hfj9Dc/Eo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

QCS615 (Talos) uses an ETHQOS controller which is extremely similar to
the QCS404 version, but unlike QCS404 its RGMII clock source supports
the 25 MHz and 2.5 MHz rates used at 100M and 10M with PHY-managed
delays.

Add a dedicated qcom,qcs615-ethqos match and descriptor and enable
phy_managed_delays so rgmii-id uses the DLL-bypass configuration. The
descriptor supports RGMII_ID and does not use the QCS404 POR table.
Other RGMII modes produce the shared probe warning; their initialisation
is not implemented by this descriptor.

The bypass sequence has been tested on three QCS615 board designs,
two with a Micrel KSZ9031 PHY and one with a TI DP83867 PHY. The
existing compatible binding and qcom,qcs404-ethqos fallback remain
unchanged.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: clarify the dedicated descriptor's RGMII_ID support and POR
omission. Other RGMII modes are covered by the shared probe warning.

v4: this is a new commit which ensures that the phy managed delays only
affect actually tested hardware (Shikra and QCS615).
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 0201ba2e3158..d6dd0d510f09 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -251,6 +251,13 @@ static const struct ethqos_emac_driver_data emac_v2_3_0_data = {
 	.setup = ethqos_hlos_setup,
 };
 
+static const struct ethqos_emac_driver_data qcs615_data = {
+	.rgmii_config_loopback_en = true,
+	.phy_managed_delays = true,
+	.has_emac_ge_3 = false,
+	.setup = ethqos_hlos_setup,
+};
+
 static const struct ethqos_emac_por emac_v2_1_0_por[] = {
 	{ .offset = RGMII_IO_MACRO_CONFIG,	.value = 0x40C01343 },
 	{ .offset = SDCC_HC_REG_DLL_CONFIG,	.value = 0x2004642C },
@@ -1124,6 +1131,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 
 static const struct of_device_id qcom_ethqos_match[] = {
 	{ .compatible = "qcom,qcs404-ethqos", .data = &emac_v2_3_0_data},
+	{ .compatible = "qcom,qcs615-ethqos", .data = &qcs615_data},
 	{ .compatible = "qcom,sa8255p-ethqos", .data = &emac_v4_0_0_scmi_data},
 	{ .compatible = "qcom,sa8775p-ethqos", .data = &emac_v4_0_0_data},
 	{ .compatible = "qcom,sc8280xp-ethqos", .data = &emac_v3_0_0_data},

-- 
2.34.1

