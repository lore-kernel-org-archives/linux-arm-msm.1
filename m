Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574209;
	b=UgnqUzPvRM4DYpOq8BUVa6twqDB79g0V0T+j4Z3aegnrrVPx+C2Nnww7HtFAcTUoDGnQ
	 M2K/LqHXU25AKPczyozPFeitEV5bMM1N9Eo+phqu7/3MqlhHp1EUPvUpZu9ZMdg9hWGf0
	 GkLB4cS6yldchavZf+Yf52+iM9wP/EaHmXHabEloTPHTFgR+p4Y7DAdnBpBpA4FdiZr0c
	 wdveP2HC6qhdXRds7ACzlWSSBuvlohBm1cV3baLsET2CfrWKADu9Srr2BWkO55ocsSTn7
	 zXVu4UkJG/9l9rv+XSRSCjBwxRsvBXhE/kR1JwtKLAJwEfmahAY5QO2VkzHepOaAxbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oKZ3p6VdaS5wHTLuqWRQdtwzqUGONg4yV5tOjiQ94/o=;
	b=2gEzk8KQz8Lj7eJFjVOjhnu5phsUywltD7QN2fCwHurgY3kPjmfjvMT75jrO75Qxvipz
	 PrKagkhE2y+YmrfaDW/RziQD0A5I9HyN2CoxcB1cbMzCrr8aCFe9LCjaDAfoezks8d5Rt
	 /2XK2y6qu2ZuUNJQ2mlODkS6WqOFxgEsYWJin5mZboyBD6LQVFWU6QmQWEAcU1hSPIykv
	 GJL0ejm8Kl0OTAanr4IaY18rcu/I/TGxXYxxKOC/QN+XmgqMyyWu8ZgfsKJbHb5+cl8B+
	 JlVoBz78HbNWlqcvY4A2IAoU+hllKXaoxxDlWr+kOxwMnMeYESv2c4o6FwchNhdsLbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcWsE+5o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DAAHF30Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DFC606A32C
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63DFC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcWsE+5o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DAAHF30Y
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3c2Jt2599344
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oKZ3p6VdaS5wHTLuqWRQdtwzqUGONg4yV5tOjiQ94/o=; b=hcWsE+5o8RTA6snz
	1ST6w+PBY6i1lmNY7ONMlSQl1xT8dxGw64dfi6x7K3qkRmHrRnvkfhL+k23aCTXx
	Yn15vgeCzPnB+tWzFnXPCmXOiNrmhENwEL4FA1JGGM+e7CkUfeyjweotVxToS37M
	eZ/rOFLgBDykgA3nTS6LoOmU2ZoWWHmjnrmo4c2wHtTF1jWl+zufFjdopBBlLVtu
	3GvdljSYRvwFM3TPOwxQYRW5rnqbF61pX/9EQEy+UnPLA4CjcUa7J8HrrxzmXEGR
	tNRRrSsJQfxRXTA8XtDSAK0BzxD4SSJYich7SaL4RTJbCiEjwVR99m6DgWWgatph
	ayhYFg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunvbyf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:08 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dfb7ca12so28040156d6.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:10:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574208; x=1798179008; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oKZ3p6VdaS5wHTLuqWRQdtwzqUGONg4yV5tOjiQ94/o=;
        b=DAAHF30YED6/W292JwybH4rP1eBgU0x8ckFIaV7QS1KpVp30oOPX4uVqphUT4uTYcT
         KTs1hoQeWBX+91fpruqQeW414k9DGvZSFM+/hOcc7QsfGL0m2UwfoaKEjEaeZyapUZlq
         ftleGVy+sgUIish04DyHeJqLoqcg8G2SDQF6sTfAJhe17BcyGId0yLy4+n353RLGH46I
         xJgLFPB1jqnoN++otuZlEF0Ukr8D2u4m8KJHA4QfCar0qCrsZoUqmfRVZMUZv9b3/PZi
         yR4dPotAlMdQ13bVFmItyhpdLC6Kyf+VMa9+0rT+1kb3JahOpqik4G5AAY8Y/m0ArMVE
         cJqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574208; x=1798179008;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oKZ3p6VdaS5wHTLuqWRQdtwzqUGONg4yV5tOjiQ94/o=;
        b=keoqaWdFlfIgxshCSuOnToqrOBj3txZBcfTyuONY3XIW/d7CfjDgtKCATXI9s9YycG
         w1uD8h+F1b8SBE9ArxBzhMlfHFbDA/GnJn9UOl8YxaOpBK3HHlz4BlPxnlYdlmSgOEIF
         DDqYLCnAfkCW3ZtApqI1EVr3hn+2W3683/iYjehTF7acwejuV0GfX1snwvZ9Q4BNpB5q
         cge4A8EaLeslbOtQN45bmhD64+kERQswmLbfJ9mDhA1k30F/g+2qOqtPg3dxnjzupEUX
         0L2qCkP1ZH812M6Y67qZsWUw9VapcXqmP+Ve88LustcbVIZvvWcifHBMpJSkgUDMiWRz
         0/qg==
X-Gm-Message-State: AB4q+uHCmUMPy2mi6KpwHdioG44itI/i5O9VqtIgvT7hkn64nXQdsykk
	GgL30yeolacTFhdqbxX7eTixBBRPqnd64qwb5mh9owWsHnVWzPBGjZWCw8SV1SmK3zjj25/1G5v
	cwLYhCWtNUVdfis5O3hCRNnGEc0uvuZ5RDyIlMtnElNsi2u60rN7qqX8a2J857zcwOyx4
X-Gm-Gg: AZFdTZdkPCKC9mG2KCXZ1f1IdX0qYAzfuYguQhp5Jfcurx7y5Vw9XbCxoOW+rUj/F6j
	WcBKKe2iEue/6RFRnoqqAaAb93DAZgsIbDLsjNUsQoOtF4OUTvaYLbNSgN+EbebiPdk/AR0enJd
	dt9a/Zgo1IC8jQ3FUbnlNTYgOPafF/H+pUgXik2OqJd8lMr66DWrXjinZNWhLWqanjMC2pGWxAS
	gg/fN1aVLPRBQeHdBpYm5AJxA1rq1InIbSQOxKa36T/3Q2l3Ew2zkBjUZfdxGveQYsKyyVmONXV
	XuoUyLVUHQIK9ShRQtSnKk9ODF7wFr7djTy0L19UGr1l9g0CQpMBJQJKdOPcWsJNq5tvonqoXj5
	B5qL+sqMzNUWfOLGi13CaK37MdQJbPbr5swiQh4t3WLtdjjyKUirmioEW6nLprqFDLBxAEnwtNs
	QQGJmuv3J7OqleyRtSTJzb6t5ksRoZ/xT2Ow33n2Zh7NF4bgOAFpt0CtLq95ZfmRMmhypXnwaY
X-Received: by 2002:a05:6214:328c:b0:921:3541:ed1a with SMTP id 6a1803df08f44-9245336feadmr88602046d6.32.1797574207446;
        Thu, 17 Dec 2026 22:10:07 -0800 (PST)
X-Received: by 2002:a05:6214:328c:b0:921:3541:ed1a with SMTP id 6a1803df08f44-9245336feadmr88601736d6.32.1797574206888;
        Thu, 17 Dec 2026 22:10:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:05 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:33 +0200
Subject: [PATCH v4 12/17] phy: qcom-ipq806x-usb: support the MSM8974 SS PHY
 parameters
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
Message-Id: <20261218-msm8974-usb3-v4-12-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5788;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=4IOo2dWdbFUjPQeoBAUy8xCm7Ydr3KyQZXy8uDNmhR4=;
 b=owEBbAGT/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4i7DF1Wo5Hfq6v7ACRGPkB7YX2NVPTxZTeT
 n41hrA4s4KJATIEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIgAKCRCLPIo+Aiko
 1QitB/jPRAsp6kSrQ5/2LJoObyisLseQEnAMijN/9dDoDM123GTwSTZ19S36PVsJn2EKPEmoXQc
 e+qlQgnjIxOB5GcmROETrDKhv5JQauYU6J8XHISsxXcFLtwJkqESGykuV1aRQUXpUomNmuLj5ND
 QuDdHqu9wBl5qn/e8AHPEJthqyGi8awoulYpgdwOfSW8CHKvC/CvtNOZk3PRqvbwzfjS75kOZJG
 6esjKlg6lTjRI5Y3+zzCeuaTUrVfmcTzyZd4AdkhyNy10KdP2aEj5eb0RwCww2yJmvMXmKMqF+Z
 ddmYi9Vz2pRCD746xaQ3zJGhGGPsc2FnoaQhSGh4cZTFs7s=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX0HEAH446bn4u
 PUNPjy/08AvmMczGCok9qdf+7fFDRfeFkzj+gZ08RcWIkEDspQbygrvKQXDHBb4Q8KR2P9PNXfm
 R3tIRym0QTorDvqvcc8rJz3Xbn3HD/0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXxCmdWF5ByWdD
 iWL8+7n+g2DJEMwTTcVIvo8H2N4lBlDhwO+15qvTY1D5qs+9VUV4kB3A8f+b/Y9WCjUI8ZZRuhb
 o+zVL7dzomUxZe0Oth1HoE3GngQHbn9gpITgv0uJ1F6aBoGATopj7EVQ/K799DtU3Mg/3c5nOvT
 bXIGE/hTw6DRvdcEdsymLcqmkIThK3YUF4cSon0ajP2aCZ5hZaIJ5nB5HsD5WV2Jf6RVi44sHh7
 T3q37ykx7t7cUfEZ1Yl9nvTNG5cw26j+2ZT8omVoHnTMa096b8REMWWs3Vl1xbIfPETumFeADSd
 FqAkOzt1H9SvpzgiXTLEbKeAMWslSQjBNiamtXat3/5df46VkkHOBu2/XMRHzxyvh2aoAEa5QJB
 /Q4FqesRh9anZAJ8K5QPq1UVkTYAXtXm5GttMrBRS2n0hQr4nVGnv5xDUc3XOk45mxUpO/tp4G4
 J4qfrEP3IPo0zSxuaWA==
X-Proofpoint-GUID: lu0mAHqmTv-qOXrTbZAhV5aFGMfjV50W
X-Proofpoint-ORIG-GUID: lu0mAHqmTv-qOXrTbZAhV5aFGMfjV50W
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b24ce40 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=zEc0H124mKIZqilqbD8A:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

For the MSM8974 SS PHY the vendor kernel programs analog parameters
different from those used for IPQ806x: a TX amplitude and full swing of
127 instead of 110, LOS_BIAS set to 5, while TX_DEEMPH_6DB and
LOS_LEVEL are kept at their power-on values.

The MSM8974 SS PHY always takes its reference from the pads, driven by
the PMIC differential XO buffer, which is described as its reference
clock. Select the pad reference from the platform data instead of from
the presence of the XO clock, and leave the reference rate alone.

Move the SoC-specific values to the platform data and add the MSM8974
compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 57 ++++++++++++++++++-----------
 1 file changed, 36 insertions(+), 21 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 352b9fa29ab0..da4ce46ef61e 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -71,21 +71,12 @@
 #define PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK	GENMASK(19, 14)
 #define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK	GENMASK(13, 8)
 #define PHY_PARAM_CTRL1_LOS_LEVEL_MASK		GENMASK(7, 3)
-
-#define PHY_PARAM_CTRL1_MASK				\
-		(PHY_PARAM_CTRL1_TX_FULL_SWING_MASK |	\
-		 PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK |	\
-		 PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK |	\
-		 PHY_PARAM_CTRL1_LOS_LEVEL_MASK)
+#define PHY_PARAM_CTRL1_LOS_BIAS_MASK		GENMASK(2, 0)
 
 #define PHY_PARAM_CTRL1_TX_FULL_SWING(x)	\
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_FULL_SWING_MASK, (x))
-#define PHY_PARAM_CTRL1_TX_DEEMPH_6DB(x)	\
-		FIELD_PREP(PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK, (x))
 #define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(x)	\
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK, x)
-#define PHY_PARAM_CTRL1_LOS_LEVEL(x)	\
-		FIELD_PREP(PHY_PARAM_CTRL1_LOS_LEVEL_MASK, (x))
 
 /* RX OVRD IN HI bits */
 #define RX_OVRD_IN_HI_RX_RESET_OVRD		BIT(13)
@@ -123,6 +114,10 @@ struct phy_drvdata {
 	struct phy_ops	ops;
 	u32		clk_rate;
 	u32		hs_tune_val;
+	u32		tx_swing;
+	u32		param_ctrl1_mask;
+	u32		param_ctrl1_val;
+	bool		ref_from_pads;
 };
 
 struct usb_phy {
@@ -381,8 +376,8 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	usleep_range(2000, 2200);
 	writel(data, phy_dwc3->base + SSUSB_PHY_CTRL_REG);
 
-	/* clear REF_PAD if we don't have XO clk */
-	if (!phy_dwc3->xo_clk)
+	/* clear REF_PAD if the reference does not come from the pads */
+	if (!phy_dwc3->xo_clk && !phy_dwc3->drvdata->ref_from_pads)
 		data &= ~SSUSB_CTRL_REF_USE_PAD;
 	else
 		data |= SSUSB_CTRL_REF_USE_PAD;
@@ -443,7 +438,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	/*
 	 * Set EQ and TX launch amplitudes as follows
 	 * LANE0.TX_OVRD_DRV_LO.PREEMPH set based on SoC version
-	 * LANE0.TX_OVRD_DRV_LO.AMPLITUDE set to 110
+	 * LANE0.TX_OVRD_DRV_LO.AMPLITUDE set based on SoC version
 	 * LANE0.TX_OVRD_DRV_LO.EN set to 1.
 	 */
 	ret = usb_ss_read_phycreg(phy_dwc3,
@@ -454,7 +449,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	data &= ~TX_OVRD_DRV_LO_PREEMPH_MASK;
 	data |= TX_OVRD_DRV_LO_PREEMPH(phy_dwc3->tx_deamp_3_5db);
 	data &= ~TX_OVRD_DRV_LO_AMPLITUDE_MASK;
-	data |= 0x6E;
+	data |= phy_dwc3->drvdata->tx_swing;
 	data |= TX_OVRD_DRV_LO_EN;
 	ret = usb_ss_write_phycreg(phy_dwc3,
 				   SSPHY_CTRL_TX_OVRD_DRV_LO(0), data);
@@ -468,18 +463,19 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 
 	/*
 	 * Set the QSCRATCH PHY_PARAM_CTRL1 parameters as follows
-	 * TX_FULL_SWING [26:20] amplitude to 110
-	 * TX_DEEMPH_6DB [19:14] to 32
+	 * TX_FULL_SWING [26:20] to the TX amplitude
 	 * TX_DEEMPH_3_5DB [13:8] set based on SoC version
-	 * LOS_LEVEL [7:3] to 9
+	 * other fields set based on SoC version
 	 */
-	data = PHY_PARAM_CTRL1_TX_FULL_SWING(0x6e) |
-	       PHY_PARAM_CTRL1_TX_DEEMPH_6DB(0x20) |
+	data = PHY_PARAM_CTRL1_TX_FULL_SWING(phy_dwc3->drvdata->tx_swing) |
 	       PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(phy_dwc3->tx_deamp_3_5db) |
-	       PHY_PARAM_CTRL1_LOS_LEVEL(0x9);
+	       phy_dwc3->drvdata->param_ctrl1_val;
 
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_PARAM_CTRL_1,
-			       PHY_PARAM_CTRL1_MASK, data);
+			       PHY_PARAM_CTRL1_TX_FULL_SWING_MASK |
+			       PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK |
+			       phy_dwc3->drvdata->param_ctrl1_mask,
+			       data);
 
 	return 0;
 
@@ -514,6 +510,23 @@ static const struct phy_drvdata qcom_ipq806x_usb_ss_drvdata = {
 		.owner		= THIS_MODULE,
 	},
 	.clk_rate = 125000000,
+	.tx_swing = 0x6e,
+	.param_ctrl1_mask = PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK |
+			    PHY_PARAM_CTRL1_LOS_LEVEL_MASK,
+	.param_ctrl1_val = FIELD_PREP_CONST(PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK, 0x20) |
+			   FIELD_PREP_CONST(PHY_PARAM_CTRL1_LOS_LEVEL_MASK, 0x9),
+};
+
+static const struct phy_drvdata qcom_msm8974_usb_ss_drvdata = {
+	.ops = {
+		.init		= qcom_ipq806x_usb_ss_phy_init,
+		.exit		= qcom_ipq806x_usb_ss_phy_exit,
+		.owner		= THIS_MODULE,
+	},
+	.tx_swing = 0x7f,
+	.param_ctrl1_mask = PHY_PARAM_CTRL1_LOS_BIAS_MASK,
+	.param_ctrl1_val = FIELD_PREP_CONST(PHY_PARAM_CTRL1_LOS_BIAS_MASK, 0x5),
+	.ref_from_pads = true,
 };
 
 static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
@@ -523,6 +536,8 @@ static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
 	  .data = &qcom_ipq806x_usb_ss_drvdata },
 	{ .compatible = "qcom,msm8974-usb-phy-hs",
 	  .data = &qcom_msm8974_usb_hs_drvdata },
+	{ .compatible = "qcom,msm8974-usb-phy-ss",
+	  .data = &qcom_msm8974_usb_ss_drvdata },
 	{ /* Sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, qcom_ipq806x_usb_phy_table);

-- 
2.47.3

