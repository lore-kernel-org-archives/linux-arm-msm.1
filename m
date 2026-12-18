Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587845;
	b=hcDocA5Ty98qdfdC12RxjoZqP3f6EfFZxgQyOsWHlNmyluiQBvwymjCj/bNeng0IPl4O
	 TaAYywnc/hDE8OE9ZR0NABiq4OCbKyqUozG2JeVlhjIOQvA9gwd/UfRMitIh/0LZDjC+V
	 7jxlKbNGc247u28QB4Dzapl9BUcRPFByc5mTIxbA7ovcMmWyGnHinP4mDo/QifFH+hzLn
	 HJZS+dggGMU5FiZCWnrYo62C4NClDb4n6FBD2NuZKn3tVWyqgnoRgut3HZ/Gy0z0nR9Xk
	 m3xZMJEhVMS1yO/Rw9hdqvdy7Vn3Jls82SHmOkBLSripx7gxANTvXl3/LiqzzcZVR7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587845;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/tkxtr8BkFpJzSgTZJW6UzR34ptBjpn8X8ypItRaHps=;
	b=sN2gNHCWv/DDqrALp5hgDRb5iYRQ1ALFXS6LMy81c6LYzhMwTdk4hy5NN3a4qUh0g+6z
	 UmQR6YeINKnzjJZwQkX9/JalsQBeFPZJHRGgxIi7dtF/VcWufT86a4mY70/Z7Ihr5h2Kp
	 bdFgZkrjYqzN7Wtq5Y/vxlxtIH7lVYzoXO5fXwlFrcPHPTRKZYoZMwadhyupkaMFvrgn4
	 N+PeG+BOObk1MBrYMbuVcRGlzo74hwiCkwynJsWGAIP/DMNN+2saAXvWNRdKche88R0iK
	 K75oLiOKOEbQ+7NM6+Yo2IAEUtjkd+BG7eUhCLswkkMKts7vosuPxy5GB/PTuMLyFWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m1vc1oMT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmpbaOyn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B3D2606A332
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:57:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B3D2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m1vc1oMT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmpbaOyn
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QNmk2637398
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:57:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/tkxtr8BkFpJzSgTZJW6UzR34ptBjpn8X8ypItRaHps=; b=m1vc1oMTn/riV934
	8lGOClja4J/WV2DZ6tvLMtXPRS+myrm3xL9NEXXSOxBpTGqAymy9Y1ofDo4WFdca
	ZPJTVUmKdDJexMBfunP7r2JqTN2RqRd7HNR0KBYmfO4VwXeqji41q9HReRTTRUab
	diG21/aYgov+n4FPEyDxblL7s+2gXuni0ApCxxNgiK2VumGL0MJw1gktGT/blNTQ
	zC20dUkmk7DEWY2VDxJbw6eXxGMbR4FPWEZeXAJu3yM1IeuyM++hUnZrWmLKhlpi
	k1rtw2ZQwjobSwDpAcqrB0r17dZArb7JZgnboxz4XA8onDwe5nTyT/NscFcWKYVD
	FxkMZg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp8830kh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:57:23 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b574438300so2300842a91.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:57:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587843; x=1798192643; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/tkxtr8BkFpJzSgTZJW6UzR34ptBjpn8X8ypItRaHps=;
        b=CmpbaOynL3cNqJflMD67abscqWWCZXfLFJxOxtL5rdGqcYrDqQQ6mCHCQiro5VhFJE
         A7MI5GTwoeimqVT9QnaZepTL0WbI42iyzEiM/YAz55G6U+cQnOkwAZUMQLQIkLQBxjXO
         nYt5rT6F2kabTrsNYXXlrPRJEXqdCcJ9aQU19xRgEIZZEy+L/PRfcR1nmVfuCBrbRWYe
         GrE0qFc8ZsIZcapZN3QtDLvbvFQG1/lVNznravpVyr5hrXG9Q41t2B4WiSEGPiax8rMe
         7DjSZPKrIdb1n81x+oGTjTAZvgzNqscpIy4tyxe7nWJmc215rALVL8uRwPSimJkRYa5N
         0JKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587843; x=1798192643;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/tkxtr8BkFpJzSgTZJW6UzR34ptBjpn8X8ypItRaHps=;
        b=gCU2E+M8sleohEHfeGmISsfRoSkAhyu+NiciMGmv05PZr32QG+Ej8EXGuZTpJzB9MG
         vux+bCL69q/v0PfctFdLQD3wfMa4ohiXMWx2yyQ1rUOIZ0OZP+jNn+GmvJhkX3y8bqo3
         zCwQ6pr7FpNU4t2o4uUMrGy4rU73+GJ6gHdhH3BRz3OcLvL3dbYglBl79KzE6EdnIWJ1
         aAD9CuE0IBcHb6w/XhVlC8kHtN6iFHgiN/t/Gx7yKXAVpIRNhyKJERrXv3+a3peOqlWa
         MO2h7PIXCEih3XyxJtlpr2ToBbmYaQToTfItY/R6vgW+nstXAff00pXOMa/Ifv1om5Vj
         eu/Q==
X-Forwarded-Encrypted: i=1; AL+hErGjn1RL4m79tgZdL0KxomHpyhmDlg7cGGIbZhierikyDMuZdKyrn/Mi2BNdT5fiKqznhmE146snKr/bXqs0@vger.kernel.org
X-Gm-Message-State: AB4q+uG2QRbL6VPnoCXklmtTN2iMAU7xC7Fm8wfLFi1Li6xdMKF9yE7+
	AW3QoH/KFp/ywPfM5fvflZSB9BhbYnI6a9k+SA5c4RMcfVFqQScvxeWf+EwACjCkMv3lXhbB/1X
	U8WBjSuG8rMIELXvMwLQSJ/yhUAPFka5w/kfsJdSBJuAG89KEwLmYlOOzUHoYt8DIXLed
X-Gm-Gg: AZFdTZcH3g5LeaiHasE0wARQpqRIc+g6WR/E9PmMs4tPEhjkjOaj3ZiyBPRg1uw7ykt
	vcfIrQ5WPcRDRQBUyLEqhPRNazhnh7Topz+6PZvvZ1hYNd4SQRHOubJsMwIkFBWiAaPhIEaK8YI
	WLWWnSnPTjJ0GATlsRkn2kzagOXfj4AGS9KFmUlOo4mMrIuNCetUz5QqgsOfQeBjrAxYJD06ElW
	kAN3btIHHrRmRYMJYtUBp/quNQ1UY5K8GOdiNdldStFMEMURrEaza5nJii7sSuvyvVGjHofjhlL
	1u4ykOeZteBz31N35oxxYAurwYHAfCnehoOP91PGwKr12JnVMYd8XgL7vK/g/GqgJkM8XHO4Ozi
	4ZjTG9pIJiy2fbZhfbBIsx5esn6F3EPn4J3ErKyrGFQvfUd9d5q2b/oI3J7jaDx+sibcFsV0kJ/
	VNHWnPu/ie/Z+o
X-Received: by 2002:a17:90b:4c05:b0:3b9:568f:61b8 with SMTP id 98e67ed59e1d1-3b98f6aa1c1mr1444654a91.43.1797587842857;
        Fri, 18 Dec 2026 01:57:22 -0800 (PST)
X-Received: by 2002:a17:90b:4c05:b0:3b9:568f:61b8 with SMTP id 98e67ed59e1d1-3b98f6aa1c1mr1444624a91.43.1797587842323;
        Fri, 18 Dec 2026 01:57:22 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.57.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:57:22 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:52 +0530
Subject: [PATCH net-next v6 09/10] net: stmmac: qcom-ethqos: add Shikra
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
Message-Id: <20261218-shikra_ethernet-v6-9-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
In-Reply-To: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=2994;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=fRMA7iVlyE0Aotl1z4iO20EyPbXqJjmmTJuBaMIflUc=;
 b=bYVQnG+kkq3iwostH3mgNrXyT70G6wdheN9wkhZLaOIbwoM50uWIFG3iHY0DRwbrAIRJ7bJpp
 4DxEkM6KIVIBSEu2OUZ9zNwfrcZ4D5vylfq/5CnxUsqsHahQlUKO9vz
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-ORIG-GUID: Qe3HoGOE1BD6BNzq2JwBSxMqDIZl1I28
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b250384 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=vJG1We8OY9V4yim2nlIA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXyJR5YIJyTwZV
 i0tqck12dtx1WCrshSYIcxJG9P164h6hTSpJ4LXHYzIy4ztI6YlTWuWZc1YhlKu9cuC7cSLi5Ky
 +kEK09vnpyxTr0HvBZIa2zgc1hxAkJ3X/wYSAeAFxTGgz3CwWboMRNOkkRVq/oypELnpfnDeqPk
 WlwQHkn2vHWqL0BGGK/9D57yEsIWOza4r/ogvUgF+Z3Dv64tDOGbivpaBkr/sqvosbm4xfWe6zF
 /CQXrSNDg8lr5a/petIEn36hPwB0UWxJtk+qjbhD7JFCtQFTS53xzhe160n8HuXwx8EKtNhGI1k
 jsX4g1OZVU8cvWh4NNX/sOX9lHmNnFqiyXwBANZm8j5FOOgghHsJwRAzlI+lKDUE5bQ3ksCN28d
 p7BxgCqn4DfwYPL/ALvTb8PCgmA3RVU1Xa5NAnHVKzFF4tyUWrJGVoTTk3YVYAN7W3NPsF3Ag1y
 iLqo6flL8to8fb39Yjg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX1lE3D3w8D9SY
 U9RJUBC0ylsU0uZc6q4pBi1rOAPIhnwDM8R41RDYKYFG4RPCsbQq2zHMvhtjXMTVGt7MJszrQVe
 +vGI7U5M0+/3nFuf2Ntk5wJQe8NbZ64=
X-Proofpoint-GUID: Qe3HoGOE1BD6BNzq2JwBSxMqDIZl1I28
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

Shikra integrates two Qualcomm ETHQOS controllers based on the Synopsys
GMAC IP, similar to previous platforms. Register qcom,shikra-ethqos
backed by a new shikra_data descriptor that enables the three NOC clocks
required for DMA memory access (stmmaceth, axi-noc, pcie-tile-axi-noc),
and the 36-bit DMA address width.

Set the NOC clock rates through an OPP table to ensure proper voting of
the VDD_CX power domain. The stmmac core enables stmmaceth before the
glue driver applies the OPP vote, both at probe and on resume. The
glue driver selects the OPP before enabling its link and NOC clocks,
and releases it after disabling those clocks.

Shikra's rgmii-id configuration supplies both TX and RX delays in the
PHY. Therefore, enable phy_managed_delays to select the DLL-bypass
sequence. This descriptor supports RGMII_ID; no POR table is needed
for that bypass operation. Other RGMII modes produce the shared probe
warning and are not supported by this descriptor.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: describe the OPP sequence in detail in the commit message and clarify
the implemented RGMII_ID support to address queries raised by Sashiko.

v4: set phy_managed_delays to true for Shikra and reworded the commit
message to clarify concerns raised by Sashiko.
---
 .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c   | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index f3c5090a470d..73ae0797ada6 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -331,6 +331,24 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
 	.setup = ethqos_scmi_setup,
 };
 
+static const char * const shikra_noc_clk_names[] = {
+	"stmmaceth",
+	"axi-noc",
+	"pcie-tile-axi-noc",
+	NULL,
+};
+
+static const struct ethqos_emac_driver_data shikra_data = {
+	.dma_addr_width = 36,
+	.has_emac_ge_3 = true,
+	.noc_clk_names = shikra_noc_clk_names,
+	.num_noc_clks = ARRAY_SIZE(shikra_noc_clk_names) - 1,
+	.rgmii_config_loopback_en = false,
+	.phy_managed_delays = true,
+	.dwmac4_addrs = &ethqos_dwmac4_addrs,
+	.setup = ethqos_hlos_setup,
+};
+
 static int ethqos_dll_configure(struct qcom_ethqos *ethqos)
 {
 	struct device *dev = &ethqos->pdev->dev;
@@ -1102,6 +1120,7 @@ static const struct of_device_id qcom_ethqos_match[] = {
 	{ .compatible = "qcom,sa8255p-ethqos", .data = &emac_v4_0_0_scmi_data},
 	{ .compatible = "qcom,sa8775p-ethqos", .data = &emac_v4_0_0_data},
 	{ .compatible = "qcom,sc8280xp-ethqos", .data = &emac_v3_0_0_data},
+	{ .compatible = "qcom,shikra-ethqos", .data = &shikra_data},
 	{ .compatible = "qcom,sm8150-ethqos", .data = &emac_v2_1_0_data},
 	{ }
 };

-- 
2.34.1

