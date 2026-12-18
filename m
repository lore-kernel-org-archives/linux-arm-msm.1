Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587803;
	b=lIPGcM/6A+oA+YMVU7eudp4LGx1QFMPRQS1X+94XNSmPVCn7ozxCgKWi7hhjizOxOLmk
	 1EvguKN4hscMFzdTwsFMpwLFHk4BYXZSBYvcriCv8zwcso25bEwRkfy0jzPR1jH6Hqwdv
	 4MypRLW4VAJERihoRbWBWcEC/5E0EH6C33Qu0qfYWb56Lqk5ptmOwsAqhLnTp8NArisi/
	 KhQ3N4gRYDsqLOJR1mTu9tAuX/F824UxSI4rmr65UINY1lkxQQqJ+fq52+LLzmLH3aIJx
	 JLQtJxtJ1i48mpFu472mu4ol57whwwfOZF5rjMs6/wAVN7di9ZHcRey2PkpCRqkLYuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=;
	b=dkd2QMoFGlwKF5ppnyZvfabBnh/0M9u44Ir6SKjRCuRvghFCXYojPTOId8bVkBs/Bam1
	 65enpZJQERnAUjUM7AvEryKZER2vZyGxzr02KwPOiartbzLqIWz4FNPzXILmCicJGFJNw
	 lc46HfoVIek+olV5xxTnrXbLU+jwsxp6MM4upXaneYMu/hNYhZ8hU2hkmsWzQvgUHyJeY
	 qdbyUBVsVTRCZYHqgh0cv8Gdt3mq5HXZnllJd/izQteDGgloJFxyDNA/wOjwLmgz85adm
	 wN0Kx3F0YEN/8I8iBcY1pH42OnBh3ds9jzkNnBIjNJz8zkop01aWnEqfK7Qk0JNJxbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFX5ydEx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FfuCbSHs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389B5606A685
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 389B5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFX5ydEx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FfuCbSHs
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7k53189162
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:56:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=; b=ZFX5ydEx95NY8U3h
	xc5Kl4cQt7hil3hw+wf9sqX5ImmhDKiCbDjNaWMU3ux8n0qeaPcyNa1sLdE0aIZi
	LtsCtFLMBnv0X9F1gJdmPbTNXEeOGcT8USxvOGrK/dPtERIqjyJljo/pv9N+61/l
	xzMacJYdWjRbIoHSXWIPzqKSPOv/aJ9AFxrVAZBeCTMdqNz58/0fLU6+MB3CFgz6
	UNT825wFHNPHJCMrW0z06RRusqby+i4VsYQXaCXPeWM4S3xOcKzBqH2YQ8jB5LrI
	Qt+p00lluu7KnNc/FGXVcJrgp8q/9hQctPALtAclOJfqJuynmOZA9EHdGn/PBaP0
	lN1oFw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313mda-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:56:42 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f55dc6138cso5461215ad.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587801; x=1798192601; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=;
        b=FfuCbSHsXpJ0naxCuCW67THASvc5toUSsj30ZWwN2iTVqth+1GriLZ/Rijlb4j55qv
         WCFrKUmzBBxkdOr8NaEaEniVBaLL2vbBJ94yBZ3jaSeQfC5K0IHGDihYGIgv7hMxKydG
         eGLZjfopgaRMJkC7Qk+uPKjDMTL8NjOv7U7QexWnAETzYCXG7cEYcZ6kFV6FsWwPPZyl
         ABQ9bx5BuWWgrK3VMG9EPijyPxmauPRubeuJ2FoqJ6XLKsWDV9amjK9D5HoYYeLj2fnl
         lElfI3uWh0gez5VUkmcV2jlaTF106Rv9Jnf22sAXk4XXetmFsPgMYD8sn3+Yg/cTudez
         FVOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587801; x=1798192601;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=;
        b=NmIu/0v5oqIUVIgZGliZ6NlFrfHBYgtxCiHOJRuQ68AKXTpFdL8Lfq/6DvMcweNEmh
         vzPQOT7zmB0/SJJLv5XVOpvnH55JSZyv7llkheC/SkA6FekniSd0OZnTxUaubokTxLhn
         9/hUpePw/E1wPssSVpNcPH3dFZsRK37ImhhsEA7qJDod2LhRyJn15PWD941mX6VdClid
         u5XyRjgQVvJduRtQaJyhFup8+O1ZSEwqAp6aTTqEM6J81zW6+EGQ/v6K6jl7iJz+u2J9
         gTp/LECunguaxtxfTNLVoVtu0GhkFM1nON0InG5LCgm7oe/aT9ukSOGxVz/FTUVTHEYt
         QZnA==
X-Forwarded-Encrypted: i=1; AL+hErHWH9FHu1pl5wM7FA87nJgIu/HYDqGXz5/i3pSL7o+tWe4CR4sUTD8R0U1v1yU0HuSlSKpQiZbkEH2Et5dc@vger.kernel.org
X-Gm-Message-State: AB4q+uGLiMCozVyJk/SEaVQ1CBoTu2rcC5q7xhwUsAlh+RtXzvZfkxKB
	KF17TjXp/8GioIu0sp2uHW2jPAaIXxw8xQhiRU1A/zwGGY6NyYFXF80onYRMMtz+ZIoAqYUT9yk
	c/msJuoU6b1psUxIIXItObAe4qNf1l1S/NLJPcpN332yjwO2OFNWnMjsBHDZos39jSHVe
X-Gm-Gg: AZFdTZejbA/7+j9DEv11RsDzdEbsFTh2Ja4AdneauYarlA2ejL50uNxZd6+atKA4JIg
	UU2brgkOUcU5s6ZoyiqQ6f/o430DDjJcJ5y41dv2SxYjtdNuh72tf+LmCRsgfd6TWfhqICRe1GE
	W8ZQqW1tPPklpXdIheJx5FFxMje/22IgRL4LG0zQeN6TH8Bh5YOr9+UEeyHj7BQxeUe+gztrOU6
	ZBq3DiZDcG2SXe8Bp3TqYM8MN8qufaW/Vv0qSRwdvMlP/u+2hVRGK5CAxRQBD7YjIExI9cwq+QH
	kAtssmv/XWYyecFRg7jwpe7WqzFN3nCMI8e9xShqYcMI94ueuky2YQ1zrCkUE98l918+FbyoqFm
	W8rc0E8Pe2Im0RPgmZ4eG9j2SRw88Z5I9NiYHjDxUkX0tpv/dAugqPJ2Pur4m4WiPn9ZgRYFo0+
	JIq1JYSmMvowvK
X-Received: by 2002:a17:902:ce08:b0:2f5:331f:f60f with SMTP id d9443c01a7336-2f53b454cf6mr42288545ad.17.1797587801171;
        Fri, 18 Dec 2026 01:56:41 -0800 (PST)
X-Received: by 2002:a17:902:ce08:b0:2f5:331f:f60f with SMTP id d9443c01a7336-2f53b454cf6mr42288215ad.17.1797587800646;
        Fri, 18 Dec 2026 01:56:40 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:40 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:47 +0530
Subject: [PATCH net-next v6 04/10] net: stmmac: qcom-ethqos: convert
 ethqos_rgmii_macro_init() to void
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
Message-Id: <20261218-shikra_ethernet-v6-4-c0f7e076b0b3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=1924;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=h8iKXwGfP4z+zw3C5X6I1w9ChDSEwoK8RxfNrBe96t8=;
 b=+RVvc3LtDXptJ2P2LQr6tUS+SJL7uHmQrS0q5pg7x8FZ8ae4KDRRcFDhM/jVZE8Ymy3ej2dGF
 Pq1bSCyP/jlBYSz4OjCqYsX1X0SudubWHrxbe7yKg+/jLKtrzRPja6l
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX+ckgmZTnDwda
 ro98DjtVMtGKLfIeRp8n9L+kliZxShwgn7qYzqEZSjCwWwGvHAITzPt9ppSMetAaNwLP9Fmpkeg
 AJQsfdapx9mv/S2oq2DadYuyT/TKzU4=
X-Proofpoint-GUID: iafP-4nAdY7p4zm3Fx9bfGLvQGhagYU9
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b25035a cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=Vjzh3eGJV6Wj_RHhdNYA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX6mPl3fULxfSB
 dxnsezUCfoBpxjak1c8MyGXJ0D0+7TY7KdmZkyhKqECpPdRhsSViLcSiwaAviIToDVuYkghaWiF
 sBKlJI9kov8V5YZan3+BuJLRzDM/TpYAVFjs883zNUWL68ZUsRhQt2TRD6IRgNIdD7PqOyT5zVu
 veobEOly//DclbvNUX1opK5U335XPhvy5K0b700MgSivKLRjRni7Ql2K7ilaOL6apid/1y9irFS
 AVLnXWf3kdzSpss8y46tQb/93CzARvQB5r/Bwp4lNt78IeWr/9m8YJUUOCPQpwPRIUT2iHQPCM4
 6dR13a/7KfiQJw05olBIdqtmgGf9WSIJREulRReI6ocyb1WSkWMwEu8hiPmNpnCebRJz34bMLnJ
 3KCBuZ86+Rst4vUjt2IKzrlGYhDwVfVq6vk5pByNcv9hTglxBMp+b1MdAhi3X1ehwL8eHrGV4jm
 +XH6FK8QBW2OrVgHvaw==
X-Proofpoint-ORIG-GUID: iafP-4nAdY7p4zm3Fx9bfGLvQGhagYU9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

The return value is never checked by its sole caller and the speed
validation duplicates a check higher up the call stack.  Convert to
void and remove the dead code.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..f2428f0467bb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -411,9 +411,8 @@ static int ethqos_dll_configure(struct qcom_ethqos *ethqos)
 	return 0;
 }
 
-static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
+static void ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 {
-	struct device *dev = &ethqos->pdev->dev;
 	unsigned int prg_rclk_dly, loopback;
 	unsigned int phase_shift;
 
@@ -424,11 +423,6 @@ static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 	/* Select RGMII, write 0 to interface select */
 	rgmii_clrmask(ethqos, RGMII_CONFIG_INTF_SEL, RGMII_IO_MACRO_CONFIG);
 
-	if (speed != SPEED_1000 && speed != SPEED_100 && speed != SPEED_10) {
-		dev_err(dev, "Invalid speed %d\n", speed);
-		return -EINVAL;
-	}
-
 	rgmii_setmask(ethqos, RGMII_CONFIG_DDR_MODE, RGMII_IO_MACRO_CONFIG);
 
 	if (speed == SPEED_1000) {
@@ -519,8 +513,6 @@ static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 
 	rgmii_updatel(ethqos, RGMII_CONFIG_LOOPBACK_EN, loopback,
 		      RGMII_IO_MACRO_CONFIG);
-
-	return 0;
 }
 
 static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,

-- 
2.34.1

