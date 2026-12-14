Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260082;
	b=40y0LdZ3Ryyar3lB3kaPIKan9/57NIm3SV5ia81DMGqhvoR/KgNy4PLmYW2McVLgLdWO
	 At3O9RrYNcrnsYQI/wY2bfPhvy5Xk1MNVHkTiCsNMhpg4qhHaDp9qEiTdbxQuXiuex9FX
	 N9s30okG3jw37aF1xfCw1UyJzJPEB04V4DggIufWudpeOjw4Lo2jzSZSGpNGTrNMT59cP
	 KCTM5JCK8ixv3b5eiX2vmi2IJbqoW40SrNx7GUAit/7ZroHfU3yLtFI/Ol4BfRavFiq+j
	 gHxrV7F1D8yMzZf+Y1O5QkosRBiavWphRl1haztgID4kdB415ovAc0pAqctXvLsKAXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260082;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d2PrnLrnRhP3mTGhU3wpkStIGmQ8rQ+oRWpLy9EY0bE=;
	b=a5eqSRI04D1ngV6rp2sjmE6e5ggKyXRUVypuiQpP+GvDJ/fC48x4bWZ8z3FbeOyiZXF/
	 Mda4IT95l4F9mLynpJNqwcNylfzAcA1PAz8iJbo9q33gWfPU5kY74mOrfhhpkCsaCZ/EK
	 PP8NlOuSNiUBdTwhWrO/kIKwQ6FjXPGZdBgxQp3osklFe5uMunsTRDtEIQFD0yGnkI4am
	 HJ+/swKARVNpABy/C2UE/bLXgh0P5Gqcw0Ah399lE5DUkdM55utjg3Av4il68KHhqXwP3
	 u+ZA/dxLx5ocjC9Bty5gMYkxubc13UsptFPB35M1+9bBkCnhPn14vAuxq20ELd2GXsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gZgalRBj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GUCiju3U;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03EB606A684
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B03EB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gZgalRBj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GUCiju3U
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDju78962910
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:54:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d2PrnLrnRhP3mTGhU3wpkStIGmQ8rQ+oRWpLy9EY0bE=; b=gZgalRBjIfjMRzCb
	2mf24R3F72rt48xYj1Ki7gdYvZaRzFG8tNqej3E0zVS9QHGEU7w9EbfM3roogWNd
	BvWtCfwh9DzUsDvikmNO+GbJ7y1e0opIMEr/9xNiC/ciYZWJmWJC4Cl1iV+K1RAf
	4KGFh23XAl6LA+Cv2Mnb9IoipLcYU7SusGuSXUTTgBfdEbsrhu7Xfn8v9BWFpndG
	RoWzlkqzclSzzBpe57ptBwVHfeYXS/uS0RFTC50aap0LpulG+S7x0YKbTpTXcYwJ
	YmDnKfZP7tt1XOiYOY8H3OmHXI6qrySgHHXgrYI7zmMwMPZ+zuwrijpONRmY3IZg
	wVy22w==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjqcq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:54:40 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd652c0385bso2112242a12.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260080; x=1797864880; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d2PrnLrnRhP3mTGhU3wpkStIGmQ8rQ+oRWpLy9EY0bE=;
        b=GUCiju3U8jQuJkYD52ykm9aAEzfOXV9ACjVbUK7Gfs7uUHlPQKrJ6B8zii1kVBNwpy
         Y2eccfRZqukpIdwkgR65iRDO7bW5rLXzmRpyuMeFfWDDM4T845cNKgZGAkqCB3it2Gvn
         o0zuZeuQ/ou37MppO8eGUQKF35w0N0Tz+ogIkek08ftH7OD1na7/UYoeRXGff3QbyBK5
         IKXDlgwrG+v8gCv1ZcfY3MJ5jGUtDedSu6BODo3/aOjc0+hCWjZGihOGwZSz29+ub0at
         GBO+sAa9jVhHq7XlgJ2DL28TP1Mn62o6cjDPU4BquogoQaL4t+yj0Td7lde09RtVnkov
         9XEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260080; x=1797864880;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d2PrnLrnRhP3mTGhU3wpkStIGmQ8rQ+oRWpLy9EY0bE=;
        b=I0MDTucHPyoxbONjd0bCQmCoCafnHnkoizQYb8ydsAqKL1XmHQpH6B2w+mPO0twewk
         wsF6i+cAuwqwhUDvpt/K+2hqxH1n87zauQTlzs0SO1h42geeWX9TuDU1MSLUtZew8/yl
         WyzULEyHVo/ql71XuyMGhde3ajOYCs0COhTvJaRcHvHMBeRKf5S3NC1G08KY9Hr0atyn
         aMdCoF2osjUtJwgkg0xqLL+QOsZENHEmvRlRPuyC5hIkT5UQXsgBg17xDRavdDBPMsRl
         NpEzxb9eRvhnTT74CotIU7IPnh++xnImAtWG/rgNF2SclkWou5ky9W303anlsagJK8eF
         xOkQ==
X-Forwarded-Encrypted: i=1; AL+hErGCe7h9TsnmD6LCUrMCW5tRHKomhHoeMCfoCXU4qGxhQyPOJylFYxmpA5uGbS0GvGUQ/zkC2rgdAzMLrVr3@vger.kernel.org
X-Gm-Message-State: AB4q+uHJEY+1VjQpiL+If7tzVoGj+DGHqWCRqE8geV5FNr2UkBkwNk3M
	hoYgY29cN5oXmZsSiVcDYrYS1qWqd20QgVw8nB8104t50HJMIHtUXUYy0M3DUWDuFh31ZnGEoA+
	r88Lsxwv40eY2Q07Jw8KyuRSTK1B6GH7R4eXN5nfvgDK2he6H5aZVZhWp+UVnr/22F8x1
X-Gm-Gg: AZFdTZeqCvmQLnsKRfoKIwBFIC86wkc/S/1FmT981MJ8DlAAhFIEJhCj/KTBmM0XdC5
	uuC+rmUkHItGQetE+vFnUg/x3qWNBoKTRinpSLY8AOFD7u0hN/Yt1rU0sDgKkJb7oELw5Ibli5U
	YbqYhNGAGGbxKvWNRik1TV8ANkfUdvTwZMnvtWIsA/eFz9Mvzt8bSO+9oZSPlQ+oMbYNfRg3c6A
	yx6lfAJuYPFg1gCUNFU5rwP2AHe/1zamhcAEMiEavWMgnsDnoa5dZR1i6lRkfCzv3jp91bdWmRc
	Ylb/1s1x1B+ja/+22j8x83c6lQM6S4jm4GcTxtadegMDI5JmV8Yr/k4pPZWhkHjw0apv1Qi3eSL
	5MYYus3DU2e1eutGrD9iJLJbiuS5KL6uzFaemp5RY/oUfAZYGb4zHQNn1mXO5AfQhRN89mPB4nD
	lKS0k=
X-Received: by 2002:a17:90b:5788:b0:3b4:97f:8fc7 with SMTP id 98e67ed59e1d1-3b8ea010227mr5287616a91.12.1797260079487;
        Mon, 14 Dec 2026 06:54:39 -0800 (PST)
X-Received: by 2002:a17:90b:5788:b0:3b4:97f:8fc7 with SMTP id 98e67ed59e1d1-3b8ea010227mr5287593a91.12.1797260078910;
        Mon, 14 Dec 2026 06:54:38 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:38 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:16 +0530
Subject: [PATCH net-next v5 09/10] net: stmmac: qcom-ethqos: add Shikra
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
Message-Id: <20261214-shikra_ethernet-v5-9-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=2927;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=+j6tfZ7EAHoRCVu41rJua9cKtiL7rQjTy3QLwBuFbdU=;
 b=QjoKw2EDYU5uHehzjDflJsiMfFTx5l4hQK8EPFP4TloNwEnFDh9yB0ppk8GJsmbIAh2FWzP4Z
 c3Oq1LBMlK1CckHZ17j0G8XyGUD8k09ljBKEXZFD2HS+Hmuj1New2n9
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX0dM79GnqgMvv
 nx9ZfehCfVwHuJinTRjKqQHVdLuXmPCdAC9jgvw3hr+zmA9B1lSeR2grcuAr8JjKWjpohyFlgSM
 +vLVBfLQ1yMd20tZcHqscOgkk8YJvYo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXwlBHX8RFzmR7
 HtvTA3C+ZkQCv8KpzUrUQAAhi+7ipmlrToLmFQaCa/R+41+yTMimdxzc/a4VmF3A5tt+Ap1iQrK
 GpFpvSQBCEZUFiYjDmE6jlnegA90oHrzuTDk5BnPyoi3xeHUEzB+ooEVgep0oyIPz7k/iPIQc2w
 6Hntm2ajdgijzCtk4qYa3ySKaUMDlR+xV05K8i2V6aUEwTYAFKgLMXErIFvKF4QqbwNAnO8vrok
 LT1i54AwmXx2gCInTP8wDuZqxlP8HCmB+JER+xyDqXW1kN8x7LK3k0GEDMWFhjp6sv0JU1N5Yqh
 CKZZX72LTiZn0uaZ06HntuSL4nUfE4+SPrgKd3uVZ5L8Puq+1jP4IgrQlkw0oeuZkAPYREtwAhU
 jEWGtKHarJdS4qQsgLPSB56xAL416xKl3tJz1hE6hvvA1SUqdUpUexyfUO0Y1lExuZxQfMJMEIZ
 9ug/haYmtO+r9l1WNgA==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b200330 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=vJG1We8OY9V4yim2nlIA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: bjyI5XssOBwIh8Kvy0hiQqO4Yay2GwMY
X-Proofpoint-GUID: bjyI5XssOBwIh8Kvy0hiQqO4Yay2GwMY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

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
index 1da727fb8c59..0201ba2e3158 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -333,6 +333,24 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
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
@@ -1109,6 +1127,7 @@ static const struct of_device_id qcom_ethqos_match[] = {
 	{ .compatible = "qcom,sa8255p-ethqos", .data = &emac_v4_0_0_scmi_data},
 	{ .compatible = "qcom,sa8775p-ethqos", .data = &emac_v4_0_0_data},
 	{ .compatible = "qcom,sc8280xp-ethqos", .data = &emac_v3_0_0_data},
+	{ .compatible = "qcom,shikra-ethqos", .data = &shikra_data},
 	{ .compatible = "qcom,sm8150-ethqos", .data = &emac_v2_1_0_data},
 	{ }
 };

-- 
2.34.1

