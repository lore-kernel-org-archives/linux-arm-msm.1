Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489436;
	b=WGhvgCFdFc65IQMDg/Hdbpu2NMcrhmzL1OiTshFe5Yv8VLvWhfe0rhuHVqgiYTtO6g3I
	 5KF1751jKwIJwm5BHvldJnwK54yjFaAJko4mZVERB+JrOjo4EW35Rh0oMw1yL18wxw2HC
	 I8GbEahV/RDYWMjgfeKHQl2Meewb/M4BofthtUy3kTf01RUHdlDhiCLitjT5u9gVOoGUU
	 BehkB/mAy8wax7zY5voAVHNTm3SaQUL4mDH/+pQhuyuS3Y5INH4y4wHag0vdWCvTaeXPg
	 L83LquA1D5LBrOxWmiy+wsx1Ly8oAmSgBiYI/zymWBQB4h4VnhE8Ubz5vOqGWpgneDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489436;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=;
	b=w/4RQWRGhFz8D6DrxY7BD01myFJ9/yPOp+Ne65f4nOdn9uwdlsZSjXsuf+kZvl6unslf
	 joCVPr0z7e0yNXWTyUs1Ef/J2xY2wm0dV3By6rSU2lqABz4oxPTRsFVOnSHpFSZwpZMjd
	 DZA6oyrGwGhZNL3yhgq+jOo+GdQPc1B9DZubnNYWffAt5rW/YsdAtHlsA7Labu5IhMirt
	 VnGLFgMR8AVipU1/SsSRfDfl1jTTALPDN+OFbbHPbNPoQOC2DPvw+fMdbNvZYGToXvP7v
	 14BZkj9lwKj93ONpT3U4REjdrhHAPUYAV/ZyOH0C98wFiJwWCVzEyGiPlCQYjt3P45A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ByVhCIqW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z2ujiM7H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F961606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F961606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ByVhCIqW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z2ujiM7H
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bMQX4158328
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=; b=ByVhCIqW/+wJ4z60
	928vaz405Zeu6mERgkaXhKuxx8k0BWWnK4w0lRO7frwSolQiGCYfjHh/5kOX8lxI
	LLdtblYSoJBnNFyKaTfcvfM+VzF7rJ+xVMFzbcyldupzndKCUvcgBl43WtkGRWmH
	W9Khi6HX/EG378cp8ObO/3pnTXdra2HL5ZJ3AWwCNHtvSjQrBO6UW6EOZtGMq+Rk
	7NzuY2Vgbc2MyNafpP6x0nX0Sc7T226otZzIy/8O/rR7cuW+HkGTydzc1ZDhLHec
	8nYodINW6UZ6FXS9uiESxRM9x4uQLuZ5x+R3Wq+KdfphLQfehgAf8W7spKSYyetH
	NVCC7A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn29qm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b958aea9f9so472461a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489434; x=1798094234; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=;
        b=Z2ujiM7HzXuTHyNkug9tmKFc1rk1IZQtzYaoDZXUbSJQFENSH5aYHprwu91+f8vnaP
         HnjIlP7LXPJrUCaRI2U/FEh+XxXQ2SauxKRnAOwqPOsi2RwShl66QZIroYhlBemPL/nU
         s7H4D5inSEU6HphFTvMIidDnKKMUDnh6TGGY3l0km8r1aRsTINpQ0Okv20RCjOoS2ozJ
         fj7UhJrR2/5XvWUIfe7dj5h6a11olZb6YNGdDfPrAf1XsFE9Ztm1OJWhg9tactb/JSMi
         zJt94ACrrAwZJFcppA8kK87qi0RqfAwVxhi1ZIX0cvEBnEUERMIS1q46N5TX71e3Ik3P
         g4jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489434; x=1798094234;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=;
        b=ygrGkzeQWIWPEXXk1zLg10LRpq0xm1p0r7ezfn937o5jtJkJWNQjVd+SumYKx0FWGo
         /X4qDFG4hG0Tm1lGwZS9etyQKfw4AjUSo9V1aFlt4HQY7ElwmVYLXOhrGmAIMVd8xg5c
         Qtb0v3X5F/sNtoIxZfZU6aSjiSyqgAVBUGJTAg7A6pLkRyKPhiDxCkHUGgHtf+EW9Ug3
         4gsHG5Wf4UM/9/E/csc9gikCktkLnguOKr+KLGwKieN/+7SdOPFIAhyuy6W9dh1qGPx9
         dpdLov75X/tN1jxVIqLBixaVYmCXcQYacLv0HssDxdK0+OgOadvGs/oN3FcCQ5SA8t8f
         fYwg==
X-Gm-Message-State: AB4q+uHcQPzR/92GYPzMpM8b/2Jp1xjemUQhLMvqgBbHs+KHeZEikX6T
	e1DxbwG9lElpQ3T1nQG+ivUi3XR58sD3ehsTMJoJE1RaG08val1Jzuqc9lVjhp9/S1FM4rFjXr3
	No2ZBRmN4kfHpDi2c1zaUbR9v4+7aP+FXh0mFa4U4PvSONNidqiGg5JbPsYfHZmKWNs+P
X-Gm-Gg: AZFdTZdN94+2NV7TFx1QtoSfB93L5ZPL/8EwqhtS4csBVm1m8h4hZ7+3RyXb7SpE8mJ
	21EVXbPe2W0wlnSXvv3q6NBjNGgRVychkzRCiCITS2FNazA32R7yGPWyrLPErDzixvdPJBCGiUY
	uYrxUpw1a7JUBGP9MQyRgxQHBIT/J2pQjP4m4l3oPjrUtCZCTdB/kCTG2xuSVKSwNrWkA1QDdOz
	D31x/nzfsTfT8J6AJv8JrNwwtD9fUh9SnYEx/L0XEHhgw1saR4ISiI9bX9INGO/NG+FRFrH+vfu
	6OxPQfGfCP1hstcJf4fdpsBL4RyNYo9oizEeh6qBwh0Tv6P272TKBixdVY8QErWWwxOoARi0MO9
	6KkhEoQ7//Sy+cgr7V95S4k8djgX2kMObPcm4ZVpN50BV/4PMDFu9byZvIIQcktM8T9NZnyloGJ
	x9Z/WFVq8MSc0=
X-Received: by 2002:a17:90a:e7c5:b0:3b3:b636:5644 with SMTP id 98e67ed59e1d1-3b95e47e0bcmr1714617a91.12.1797489434457;
        Wed, 16 Dec 2026 22:37:14 -0800 (PST)
X-Received: by 2002:a17:90a:e7c5:b0:3b3:b636:5644 with SMTP id 98e67ed59e1d1-3b95e47e0bcmr1714602a91.12.1797489433966;
        Wed, 16 Dec 2026 22:37:13 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:37:13 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:23 +0530
Subject: [PATCH v8 07/10] phy: qualcomm: qmp-combo: Extract common DP PHY
 init sequence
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
Message-Id: <20261217-glymur-phy-v3-v8-7-404b959b4d03@oss.qualcomm.com>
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
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=5180;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=46C4WvjSAI5T3Wx5veaRFqesHu9bx7rXqyUPUTqY+3E=;
 b=zdtW4U01vjXExCDnvCNOIhy3W6hfCQ2ufyjb3Va7WX8iulhK2IeF36FNvTk6YHr/gMSJ0b9ml
 wxBh0ostCwpCur6N7R/s0gGMoJHJz6shkDPZaDydNPKejRskem+4rB/
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: xq7tBNSVCoQm87pbeBkMFUQaSo9YUssE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXykhGkZht6tXc
 RnVPe1QVUcaJ9Kxfqf5YElD9+lowQbzN5ZFHoW7txpzVdU2NnBIHdwqxyrk5b8zWbcdRWlZIA5M
 nIwqNe1GG6ZKj12gGi2S8rHtuY3d6dkGXUcmOb4mkgArjNeGE7S5etsOWjcztDcOUlmFWVbPj0E
 VhRklpfxPa7Wk34/oTOLtgUosCQcfBoyZW6gQzQr5LZT2uELLzKo2PA8PP2mh81HEeIHMl9loYV
 6cEu/QWy/SgOpck9vaTINxKASlutecHzRI2HfqUXUTiydlXUmCthzHIXo20mOlqb6PApy8U+3Uz
 FZ3VEEqbyXjRS7wqDtt1UQZlLb/nzv7VTUxvf9a0sT92A5VZP9PKjduPirKfEloG/mUvx1TGs7s
 nH4a2x44Y3xv893+QbKgWAO0biq3qgDx3++6kthUyMCsL8cMKy9j6UdeNtIMaUtXXqqxs787gx5
 nyfrfrXGlIHMoMj+YWw==
X-Proofpoint-GUID: xq7tBNSVCoQm87pbeBkMFUQaSo9YUssE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXzfVbq28vAFZT
 xLVIMWLpRt86ZEZIOHFaz8FtAYm0f2GzFauqZ8y2uYY2WlQHIXK7iBb4yHPlhOhlkS3H85a2Suu
 Pd19UfJnbJlBJ8KW8y+V6nQ/EYfXDpQ=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23831b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=WQ39YxX6NF7xrdOXP0YA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Extract the common DP PHY initialization sequence shared between
qmp_v456_configure_dp_phy() and qmp_v8_configure_dp_phy() into a new
qmp_combo_configure_dp_phy_common() function.

The common sequence covers:
- Validation that dp_aux_cfg2 is configured for the platform
- Writing dp_phy_cfg1 and dp_aux_cfg2 hardware-specific register values
- Calling configure_dp_mode() for TypeC lane orientation
- Programming AUX_CFG1, TX lane control registers
- Invoking configure_dp_clocks() callback
- PHY_CFG reset/enable sequence
- Polling COM_C_READY_STATUS and COM_CMN_STATUS for PLL lock

Refactor qmp_v456_configure_dp_phy() to call the common function,
removing the duplicated initialization code. Update
qmp_v8_configure_dp_phy() to call qmp_combo_configure_dp_phy_common()
directly instead of going through qmp_v456_configure_dp_phy().

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 98 ++++++++++++++++++-------------
 1 file changed, 58 insertions(+), 40 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 954272a59808..5604aba71144 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3828,6 +3828,62 @@ static void qmp_v4_dp_aux_init(struct qmp_combo *qmp)
 	       qmp->dp_dp_phy + QSERDES_V4_DP_PHY_AUX_INTERRUPT_MASK);
 }
 
+static int qmp_combo_configure_dp_phy_common(struct qmp_combo *qmp)
+{
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
+	u32 status;
+	int ret;
+
+	if (!cfg->dp_aux_cfg2) {
+		dev_err(qmp->dev, "DP AUX CFG2 value not configured\n");
+		return -EINVAL;
+	}
+
+	writel(cfg->dp_phy_cfg1, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG_1);
+
+	qmp_combo_configure_dp_mode(qmp);
+
+	writel(0x13, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG1);
+	writel(cfg->dp_aux_cfg2, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG2);
+
+	writel(0x05, qmp->dp_dp_phy + QSERDES_V4_DP_PHY_TX0_TX1_LANE_CTL);
+	writel(0x05, qmp->dp_dp_phy + QSERDES_V4_DP_PHY_TX2_TX3_LANE_CTL);
+
+	ret = qmp->cfg->configure_dp_clocks(qmp);
+	if (ret)
+		return ret;
+
+	writel(0x01, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
+	writel(0x05, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
+	writel(0x01, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
+	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
+
+	writel(0x20, qmp->dp_serdes + cfg->regs[QPHY_COM_RESETSM_CNTRL]);
+
+	ret = readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_C_READY_STATUS],
+			status,
+			((status & BIT(0)) > 0),
+			500,
+			10000);
+	if (ret)
+		return ret;
+
+	ret = readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
+			status,
+			((status & BIT(0)) > 0),
+			500,
+			10000);
+	if (ret)
+		return ret;
+
+	ret = readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
+			status,
+			((status & BIT(1)) > 0),
+			500,
+			10000);
+	return ret;
+}
+
 static void qmp_v8_dp_aux_init(struct qmp_combo *qmp)
 {
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
@@ -3928,48 +3984,10 @@ static int qmp_v456_configure_dp_phy(struct qmp_combo *qmp)
 	u32 status;
 	int ret;
 
-	writel(0x0f, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG_1);
-
-	qmp_combo_configure_dp_mode(qmp);
-
-	writel(0x13, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG1);
-	writel(0xa4, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG2);
-
-	writel(0x05, qmp->dp_dp_phy + QSERDES_V4_DP_PHY_TX0_TX1_LANE_CTL);
-	writel(0x05, qmp->dp_dp_phy + QSERDES_V4_DP_PHY_TX2_TX3_LANE_CTL);
-
-	ret = qmp->cfg->configure_dp_clocks(qmp);
+	ret = qmp_combo_configure_dp_phy_common(qmp);
 	if (ret)
 		return ret;
 
-	writel(0x01, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
-	writel(0x05, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
-	writel(0x01, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
-	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
-
-	writel(0x20, qmp->dp_serdes + cfg->regs[QPHY_COM_RESETSM_CNTRL]);
-
-	if (readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_C_READY_STATUS],
-			status,
-			((status & BIT(0)) > 0),
-			500,
-			10000))
-		return -ETIMEDOUT;
-
-	if (readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
-			status,
-			((status & BIT(0)) > 0),
-			500,
-			10000))
-		return -ETIMEDOUT;
-
-	if (readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
-			status,
-			((status & BIT(1)) > 0),
-			500,
-			10000))
-		return -ETIMEDOUT;
-
 	writel(0x19, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
 
 	if (readl_poll_timeout(qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_STATUS],
@@ -3998,7 +4016,7 @@ static int qmp_v4_configure_dp_phy(struct qmp_combo *qmp)
 	u32 status;
 	int ret;
 
-	ret = qmp_v456_configure_dp_phy(qmp);
+	ret = qmp_combo_configure_dp_phy_common(qmp);
 	if (ret < 0)
 		return ret;
 

-- 
2.34.1

