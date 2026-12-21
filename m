Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839637;
	b=e+Zk0tQVhiwbaFHzEsuEm1ohStCy+hDvx+17Wyyx/kKoYL4ldHw1J3h79CN1bSKc2Mi5
	 pkmnNRJoaC+48YpOHP1rjSRUOsG7jTlyvrlApga+VDI0U/eNeg5hHTyXJmWpn4qDNGyLj
	 FvJ/XFRlpJoII9AQkJGJnw71vTEgOHeIONxjzpHevpK7uISW7X/RwACS4A9qg0Lal47Qf
	 E9Mv0nC501PYSF5vx+8c/zWjU0ARxsKjx2TX9iQJLMQeVGRqP8hw1XIhAVtrvRA2tcFDI
	 nz+ksyOVQOE8rEMKRAxB4I0VLiD0wDUk912ULTb3zETuLvVtO4BdR8thZSMm8e3NBJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0xDYdAd7wcd2ARbZuTMsQfcIA0MurKbuzgWEpZibykg=;
	b=0XOxZAFNmR6XkqQcIVNQUNLNjjieL5IF19pDyd5SEGmbkpml/9o3tw9lEaRAU2+pHwRn
	 Ry3qFraYpORrnoOlsvtebbnL/3QwUlBQzgj5F4T/+LXHgxU4ID/5yeoSrWD7YmE43yUbX
	 J+Tly+wQIMmZgFOw9ZEDF5C22hEnOIG46CQkWnnhFuPrps/nGVp26ZVEgPPoRDQOq97Wi
	 TdlujKsneiVh1Qi+s4+ip7T2hcaqMMw1JjJ1CRsSHyPrMlsKEM74F5rVsanPnylxSNkve
	 AlZDUAnrawhVEyzuPma8mePUnyqn0pY9lnFc4TTiOGdjLnS4PrmeI5Kziwbm/ISYpSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tk6Drg1G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SkoxrO9K;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD86D606A687
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD86D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tk6Drg1G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SkoxrO9K
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pQvl4038401
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:53:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0xDYdAd7wcd2ARbZuTMsQfcIA0MurKbuzgWEpZibykg=; b=Tk6Drg1GN1PxVczd
	27dsMboQs4M0qWHc0ohQsY1M/pbBL44i3hbwor7pPKWdXbVP3EITUQRkwb4KB6wx
	Qx3tsYNbS7btq5KyqHWfE9ezzWHU7QcMYBWd4E8om5ER0Ze3KDPSbFtqKgCljNsa
	ocwby2KN9AVoko49xXFgHzjXCJUc9H65K9aLWcx7y9jeJWg7R/XyPM2xLiERvo/M
	oSFrtgSw2RXW85RwGz4Xqs9KK9nhjXdb5NeHYRKJJc7HEzQ7147h8TJ148hyuPIR
	dSM3xKRpoe3z7gyX9DHWlEKR4P9v0P3OFQwfMnRii89xXaAvQPKpQvONExj3PE/x
	TxxWKA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k535e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:53:55 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so2981777a91.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 23:53:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797839635; x=1798444435; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0xDYdAd7wcd2ARbZuTMsQfcIA0MurKbuzgWEpZibykg=;
        b=SkoxrO9K1lkf964IyIEG9HxG/Qps5ut05XfD+/Fo2Rj6mueMPYv3I6ta5QKyYi0doF
         oIeh9yVFszc+wxarnwnCDHm4cPrvvuMaX4oNBPVLplzuwuiqeESZAIHeesvy68W8XWOD
         blSHYUtrcSdWH4f1UZSFqJd13cl8xEzOPggeT+iPH9fpyACNn+31A80M9e7nHXLxpkyq
         B8C+HzTL3apbH1fS1YyeZBOuwSBqXGf0yVhuLIPpGIViUnKOdsyKfuOrIRZvaJoQBgAL
         UIpkEj5m0k9B2n82CNomO4ZtxNv+s/n5oqbXYu/kbkxaNSqrDq3Xrbqkw5tsCvybvTWn
         HrpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839635; x=1798444435;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0xDYdAd7wcd2ARbZuTMsQfcIA0MurKbuzgWEpZibykg=;
        b=OPKo9/h8n7DaTdinBTRhQyuV2IhSAjC3Rb2yaZzqbnLTbnqzn44bL82p3Xn8+rxtCd
         xOcKo1VMmyh+W/N3u3PYi7HFDlJYBBLxqkKYlmjrUZk+NGl+wK9MgYWonWEc7hLeRlGr
         qzgRyRVinX8+GWMa+VYU4ZAq2msJSuE0JbQk6bPrd1zrQqcJEQCaRkIiq8x6IAkdy3nE
         MXUTEGnMecqw2eIap+8wu6eCDFcxdrsYk/uSFKMXd87jkY8kcczlcmaVcatKDYCDVVIN
         xNhlDJ8h4F/2xn0NASCy2JyBr7IvcWIq5Wkq0g2AhAUpiZeDF2Lu49BD88hxdD7gno0g
         yYFQ==
X-Gm-Message-State: AB4q+uG9Ux8slJOOlYJgR89S/wkBsSdPxiXu/FMYzG+xPlcqFki2tPCm
	SHVvp6m1Ei9iwERp0yN1M6Lip1ZzYi3CbKPUtfYRLDhfNR7FpTCg4VH7XQm1Q0fK6TvqOWJZcje
	yP6Qdz9hKbJ3uWrWzABT+99WvzAOKuuydFROk6eWfMJAPev7LGVXtPISP5zszmw/ZBcGI
X-Gm-Gg: AZFdTZdtexgx25RaR7eZ7WCPULKk7SK/YzuqgBobLufPMkpVGQCE0dgE78f/U/3s50J
	EFnkU+C2ci5ekivXgiMpC7gkSHhUYxAdn4GjBn52a9Jh8GTKOdJ8Ais14ZVtHCWmXsmDdhGaFXS
	gg9UExNvjy+734nQQjDTtzKrClQdoIp2+a/zT2A8d4X4PHi3Xed0jxbyE5jvOqvty37F3dE1fE/
	cU66w+oEJeoZLQd90s5ofTVetn70hhGoysX96gS1jRJVXDYfRSsml9pwI86e6fqt4SKD+zSIBmj
	1lVMX4sWTJo3abwPMBQMqI9y5mXUluvP5teFy+QByEhc8ed7gZ3nA3KpcMWhBJKsG9MkHhKea1m
	bGACsxtQgk90BthuyDXLJSAM12Jn1S6XFVpYYoCq05jqycecQtWIgKjO8kKGUCQ3ZVDiNKwbZo/
	5ou1/2fQFdK/qMlYqr
X-Received: by 2002:a17:90a:e7c5:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3b9b6a7afdemr5150912a91.63.1797839635277;
        Sun, 20 Dec 2026 23:53:55 -0800 (PST)
X-Received: by 2002:a17:90a:e7c5:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3b9b6a7afdemr5150896a91.63.1797839634805;
        Sun, 20 Dec 2026 23:53:54 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm10137486a91.16.2026.12.20.23.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:54 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:53:16 +0800
Subject: [PATCH v2 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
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
Message-Id: <20261221-qcom-sgmii-scmi-sa8797p-v2-3-f018169fd1ae@oss.qualcomm.com>
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
In-Reply-To: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839616; l=5356;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=v+lEA6KgQCVoYbbLgJj1NXDIRzrvZIyoktOYnGgnumI=;
 b=a8jsgyCJNUozU821v0A+DaUSXBAcG55cdRhpobFBpevIhzGLzNzM9LI4t8gY+IU+R89yOcVUd
 KzVDUr3tN/aBTQU87E9LNIAo6YePUchxGg7pGoWSxQigUwkF/LO9ed8
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX7BjeRPSuX7w8
 NsVJkZEq24tgb8Y1mJ6uYQK1/Qb11GQ64FbfsbNFJmHYOCZD4ucVw8hasVH81rcnv6ys6aRVjTz
 xOVVKR9VjfZ1FlOzbOHO/pUfIkJnINA=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28db14 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=q3DNzBO8ZRoM_QPTYHkA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: BZhXtt49Iq1MVVB_sz2X7WluAu8pra73
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX8/qFh/ouk2l6
 Cn7PgNkzeL5+XzItMZuuQWQEdIvzBQwRXY4TBEth1GVS/N9Kq0VfplBGxFQu6xS1PXWw0Wbnygi
 8iWOvoRckLLhBuMshKCt0DiHouOUI0WBIOfRqUOddtQaqTv1wlKRjnT0f14svMu/zVBriyaDDzg
 CyQQSOt4zikDINkLj7zKhuJClPVgvVXZaVHgvNmqpalETdas2iDL5X1uihfUjdsOV1BHeBKT1rM
 e9w0kRMrwkuhCwAy+1wpPV0FdagPu0J3SUnRBo3ebGnY3Olm+EfkGYjkx3IJQazglwYSbQq4yjw
 f8C7KI21CMxWgwJkvi3q4RK0y4X3eA6wb0b/62ZxzeKHugh/ZQ9lLBg1e+y6ES6JDaT+jZpADB6
 XGpE0BLRXrutm35MeT+RZmvMZziK9SRTiDYKhFzGqD7YkAp6FpvQF6AIxsveui5GLA1r3pOWJND
 2lD3zdNP/tKu1wWqEow==
X-Proofpoint-GUID: BZhXtt49Iq1MVVB_sz2X7WluAu8pra73
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210022

SA8797P supports only 5GBASE-R, USXGMII and 10GBASE-R. It has two
SerDes performance domains: "serdes-5g" for 5GBASE-R and "serdes" for
USXGMII and 10GBASE-R. Add an SA8797P config with the two domain names
and its mode table.

set_mode() takes the domain from the mode table. Switching domains
while powered on is not supported and returns -EBUSY: on SA8797P the
SerDes connects to a fixed-link switch port or to a PHY with a single
host interface, so the mode does not cross domains at runtime.

USXGMII carries 10M to 10G over the same interface. The lane rate does
not change with the link speed, but the firmware scales its
interconnect bandwidth vote with the level, so the level has to follow
the link speed. set_mode() sets USXGMII to the highest level, 10000,
and the new set_speed() op then sets the level from the link speed in
Mbps. For other modes, set_speed() does nothing.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c | 72 +++++++++++++++++++++++++-
 1 file changed, 71 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
index bd4ed0f896c6..d1263a2ad89e 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
@@ -20,6 +20,7 @@
 
 /* Index into pds->pd_devs[], in power-domain-names order */
 #define PD_IDX_SERDES		0
+#define PD_IDX_5G_SERDES	1
 
 struct qcom_dwmac_sgmii_phy_scmi_mode {
 	phy_interface_t submode;
@@ -39,6 +40,7 @@ struct qcom_dwmac_sgmii_phy_scmi {
 	struct dev_pm_domain_list *pds;
 	unsigned int active_pd_idx;
 	unsigned int perf_state;
+	int submode;
 };
 
 static const struct qcom_dwmac_sgmii_phy_scmi_mode sa8255p_modes[] = {
@@ -53,6 +55,25 @@ static const struct qcom_dwmac_sgmii_phy_scmi_cfg sa8255p_cfg = {
 	.num_modes	= ARRAY_SIZE(sa8255p_modes),
 };
 
+static const char * const sa8797p_pd_names[] = {
+	"serdes",
+	"serdes-5g",
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_mode sa8797p_modes[] = {
+	{ PHY_INTERFACE_MODE_5GBASER,	PD_IDX_5G_SERDES, SPEED_5000 },
+	/* Initial level, then set by set_speed() */
+	{ PHY_INTERFACE_MODE_USXGMII,	PD_IDX_SERDES,	  SPEED_10000 },
+	{ PHY_INTERFACE_MODE_10GBASER,	PD_IDX_SERDES,	  SPEED_10000 },
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_cfg sa8797p_cfg = {
+	.pd_names	= sa8797p_pd_names,
+	.num_pds	= ARRAY_SIZE(sa8797p_pd_names),
+	.modes		= sa8797p_modes,
+	.num_modes	= ARRAY_SIZE(sa8797p_modes),
+};
+
 static int qcom_dwmac_sgmii_phy_scmi_power_on(struct phy *phy)
 {
 	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
@@ -157,6 +178,8 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
 {
 	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
 	const struct qcom_dwmac_sgmii_phy_scmi_mode *m;
+	struct device *dev = phy->dev.parent;
+	int ret;
 
 	if (mode != PHY_MODE_ETHERNET)
 		return -EINVAL;
@@ -165,15 +188,61 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
 	if (!m)
 		return -EINVAL;
 
+	/*
+	 * The SerDes is connected to a fixed-link switch port or to a PHY
+	 * using a single host interface, so the mode never has to move to
+	 * the other domain while powered on. Changing the mode within the
+	 * same domain is still allowed.
+	 */
+	if (m->pd_idx != priv->active_pd_idx && phy->power_count) {
+		dev_err(dev, "cannot change performance domain while powered on\n");
+		return -EBUSY;
+	}
+
 	priv->active_pd_idx = m->pd_idx;
 
-	return qcom_dwmac_sgmii_phy_scmi_apply_state(phy, m->level);
+	ret = qcom_dwmac_sgmii_phy_scmi_apply_state(phy, m->level);
+	if (ret)
+		return ret;
+
+	priv->submode = submode;
+
+	return 0;
+}
+
+static int qcom_dwmac_sgmii_phy_scmi_set_speed(struct phy *phy, int speed)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+
+	/*
+	 * The USXGMII lane rate is the same for every link speed, but the
+	 * firmware scales its bandwidth vote with the level, so the level
+	 * follows the link speed. Other submodes keep the fixed level set
+	 * by set_mode().
+	 */
+	if (priv->submode != PHY_INTERFACE_MODE_USXGMII)
+		return 0;
+
+	switch (speed) {
+	case SPEED_10:
+	case SPEED_100:
+	case SPEED_1000:
+	case SPEED_2500:
+	case SPEED_5000:
+	case SPEED_10000:
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return qcom_dwmac_sgmii_phy_scmi_apply_state(phy, speed);
 }
 
 static const struct phy_ops qcom_dwmac_sgmii_phy_scmi_ops = {
 	.power_on	= qcom_dwmac_sgmii_phy_scmi_power_on,
 	.power_off	= qcom_dwmac_sgmii_phy_scmi_power_off,
 	.set_mode	= qcom_dwmac_sgmii_phy_scmi_set_mode,
+	.set_speed	= qcom_dwmac_sgmii_phy_scmi_set_speed,
 	.validate	= qcom_dwmac_sgmii_phy_scmi_validate,
 	.owner		= THIS_MODULE,
 };
@@ -257,6 +326,7 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_scmi_of_match[] = {
 	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy", .data = &sa8255p_cfg },
+	{ .compatible = "qcom,sa8797p-dwmac-sgmii-phy", .data = &sa8797p_cfg },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_scmi_of_match);

-- 
2.34.1

