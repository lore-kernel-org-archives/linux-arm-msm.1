Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512286;
	b=40yk2BAz67WLAJhA1/fyvV9t3fKIo8YhkA+TthR9ZY4dPOWSrEJhm0BAApSwjpmpnyIW
	 c7GlzsQjfgtBJLiA15ljyOz2WEeOVqmFJjFCrI3St1Iscjs84W2fldcKEYkEhUF+xDqMw
	 kiCHhycxQdpCEqI7C8REpdi9dZ1qeuBcDFdZSWtJ1N5nFCscbi0Q7D4kyna9ZrVgFkpVZ
	 N0E9iv/ISpesNvYsXdid8rmrE1W1cfFqD01dWOIjDYZrcAYfEpSM7wWdjvvGNi7hEPADI
	 i4fzPUshTdze+ELGmllJzAm6vY/HOmM9broBxC/Qb4GgAG2e9xNbLzw0vvmXXP105Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512286;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=;
	b=YemGjer57LS6bDj8ECxJrTS2s3bBSJS8ZcagdpO1wjUCECm+YOJg+BthvxT3YcAMK8El
	 +r7/24kNl9siro/cDcVTucktntGv+PcIneyKx9ezwEZZN9v9Jue3XzN26NRJOSIxSeQnY
	 uXOo7oLWUaqkVT5U3XHHJIe71d8BSsr9E+A4cwj4qkHZavppKh1JyiZi490gq7Lbu8AZa
	 m2nIBIvWacEfVkpWsQs85+dcA5IY4+vd+hnjUlDgWtH/c0sMVkcGDiCRDxLnEpkz0XAFF
	 KuXmB5mkUTHQMN0+NibO3vDDWK/iblrpa7iIhX5xZ+DrvOn8m2cpimb+TZJHMPXItwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mu0VDTTL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aA+lNZDs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1678B606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1678B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mu0VDTTL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aA+lNZDs
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQV9P453516
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:58:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=; b=Mu0VDTTLiFrcYPah
	ikg1LrZQsYcfDygPczGpmYNE9p+tOakqDOkqSMbfJy626ap234rEjpg2EIKdktYF
	2+khb4NpX4lqllC57RZhhaflCiESLPt1UYiH8xYA6b/Sc6tT2HV3XlK2z3vHFAbn
	7px/SPnT5+v15Agn1pjqzBWztRMIFw/Ffc3QE1XSu4R/mA31PCGARdDpQKNiypRm
	wJ2NZxPj6df9EaJZM0U7RNSXLJWIDhrw+pYgT0sdBQyfEfaEqawQCvAnMhYzhLIq
	0+KmNdoCpv8LzXnCEevz0hbQF/xKqlkfF833Y6VFths5wmdIli/bCzGLZKiVee4/
	F37apw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2s77t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:58:04 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1316d6d59so807607a12.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 04:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512284; x=1798117084; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=;
        b=aA+lNZDsmNCqrs/hdDbNasEMYCV9tcS/E/pNagVyXsAZ+G8Fb4Rzrr9AYUpge2nMVL
         zedHSg3KLkWwjK6QLMwKuqEdVWXs4BKQr3VqNFbf2QjT/yqwrN8M2zmaoRMnREraFcBz
         bnslrv0c61vNekdulU7sPKYY+0OGDJOSJN5bVmu5WWQD+G3e67DWQ+J+Rmn0BMckmRNl
         mmhMCjzjXikRgbmgCo3Q4nbP4qksEcyi9W6IDpHRnbcNefamd2kZ3AmpDQc9iCZCXki6
         IF6wdoJ/fZww8biCFUa3qZX2+Tcy8LSTDtnXX8Ugehz0ADGSILPPyXsoErx42DP+4rDP
         47oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512284; x=1798117084;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=;
        b=V5yI8UTUstO9qram6rJApsKmczZcjDTYS/EueTxyPryI26Anh5djrPCpnVcllRIF2X
         N5xLvaexXtvX6wFecckyObrhk/NYxK0/VxqSaJIVA2501nVfU+lxzUpge2LOpflvUKc7
         IrqB/sgo5g6sgM5ZHeOWZlDDrNeYRdSzPBNdLNM7yU5FLNDI43j3Mqx95uiVr1sMd3tv
         XJpSDYdmmADJOJI6hRYQbYOdXX0G2TLrJwJgxzR0LYfq4WinWPCGrIy6BGaC7T1+gPRq
         LGC2Cd78OvnFiga7fwjBSNwtBLp72kRO4q4UXczaRUm3mSJmtX64nyDL9kOGLO82QkIQ
         5+6Q==
X-Gm-Message-State: AB4q+uEDI/oigXDvQcmzEbwK+4QROXpQV1skROvus/591N5PZJx7YS2p
	rJMvfoP0s6+PMywKskZdEPn/1J48SY3iwq608JfVyYjad+mDlp/rctcAWefZQdTkOIjdL74UCpM
	4/32ZvIzgxfxpS6PES9ue2XMT9AmMniluKSkA5G74UAW6YlHkbxLp0IZ4SDICr2b4whRY
X-Gm-Gg: AZFdTZd72RiesILOG4Xo4GJ+5kOseTuOEa/DETzi1PcOAfv1AdnSawp+Eed184hC8Vz
	1yCMMnvJSUvHU/tj9BrMhGHR/fWkNQrHXFv0M7sOZPW80C84VnvVBu0+z3w/xxDozLfDXL0RDFT
	YHs4Rlp9VV8UeLBsqZX6Za8CaINokihVRxe04MklCiO+R6Qng0jGP7XIPwJj0LZcmAogDW15RRF
	LaZ1WYlxP6uTH1O7PVU5wkapaA50anEQ751vMT/RM5V1N/weBGtZLpGusMPdBtOkne+ul2qam2n
	okcCoE8L7ybCelaNjwYlbwVit9RQNoFQtV+aUwBqoNXfwFqYK1HFseiqA+5+fllARQ4VG1bt2Bf
	A2g1WSrmJPtYamDkrurD9y/8T/xz1LECvBx80ujZuTuPWvxbEyp+W09bBa3bc6MsrwM9wF19I2i
	bvyx8d7pZjDMQ=
X-Received: by 2002:a05:6a20:7f9a:b0:42a:7eb9:a1f1 with SMTP id adf61e73a8af0-42a7eb9a327mr666589637.35.1797512283580;
        Thu, 17 Dec 2026 04:58:03 -0800 (PST)
X-Received: by 2002:a05:6a20:7f9a:b0:42a:7eb9:a1f1 with SMTP id adf61e73a8af0-42a7eb9a327mr666558637.35.1797512283044;
        Thu, 17 Dec 2026 04:58:03 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:58:02 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:10 +0530
Subject: [PATCH v9 07/10] phy: qualcomm: qmp-combo: Extract common DP PHY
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
Message-Id: <20261217-glymur-phy-v3-v9-7-d3562462dfc1@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
In-Reply-To: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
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
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=5180;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=46C4WvjSAI5T3Wx5veaRFqesHu9bx7rXqyUPUTqY+3E=;
 b=ci1hIPSYrPv1Jnr+wm/qilXJGIh3PzberI/VZiCyn2ikygfB4u58XBUjaPRI4c+Pyh9dyWiG8
 Gc6BfR2BWj7Cxhy91PzTTzGqd6ds0beFLTgkIacuF/d24EyNXxW4jML
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: WTesVxoaAVoe_HhpJ1_w3b4S5fbdu3ht
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX+ibOF/J5EAFG
 2wkwEcrAKJCRUuBB0yC3jfPePBd7bVAg7Ln0SU/9CvMTzXvUofaWC0x9CGsgO2cPCr44WVpFtb6
 daWvsO+PFo5vfTij/S4isdEe7npqdYc=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23dc5c cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=WQ39YxX6NF7xrdOXP0YA:9
 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX/DR6LTstgsow
 rdwSNIvxfZKoScAcHl9+/TbCHIAPz4xKoysp2ifSTCyvRgQ8FzpQoftZkEsxfUGkpLtmE6BK7pU
 YtUny4rhdonzuCb0havhDDwBj1ITdHvK1Tgq971t2GhVRXIR2ScpCMtg/vZQOSFkIevQfdc0cvX
 qHGggr6wjOk/Lnn+TMJBG37vzL4qIR8GaNbEBcfsTKeY6EPlIqDrw8i8W5UKhSlHEm22sQcnLGV
 +wLhkQaK2D7OHh7coMcHRBt0BZZKabnx6vLcX2Bon9cDsUnKCq7zfyUWSp5waawkQ0NrfTWZc3H
 ItnsFKK5DvNPkoIvUxSO27KMUz9Ru4mT4i+cw/uU2HlSKxJQelwkGi82CJlXg93d8KMLlfRb0zE
 QrTudOSUg8rvYuPm5/33DqqUDeeTGbpykcmiFmR8i8LBo7XMb8w8uDFKn5olts1JsEKRbS4nlQm
 U+pRkpQEBaircQZJzzA==
X-Proofpoint-GUID: WTesVxoaAVoe_HhpJ1_w3b4S5fbdu3ht
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170051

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

