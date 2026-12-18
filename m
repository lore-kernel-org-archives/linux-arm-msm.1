Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574207;
	b=yFrNlGpBBDJEXdFCCax7gvAHDSy/+wRJaoOBmL7ttd5kDvXn28DbzFZ3rlkwHbttvfaB
	 iEyRL4nkd052MGqB1TCuAP8lchvQzsLjVG53nQh5kpOHSZHNtSC0SEtrEIYSSwEUNTi+w
	 p607vQIZOcWgoSRneCPuosumMywQwvNc8qCfFlIgqaqyuPAVkwmTX0+aKmkoucj/tiFVE
	 Xq+h9xACtdOwosotZrIQywJq4e2f42/7DpAuOY/m2Q52b+thCQk5NLeua3D9HEF4qv2vV
	 oY0Ma1lF9IjDc6JOd1uEPVpOMooVkSZC2/ECDx4hPh3DN7qZacqt7AOatwLp85978RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574207;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=P0JSPNAEl4w5XoCDFjv7BmsyyIYfad4C8GzMD/u/2cs=;
	b=kgU39WfON701eX91muT72aWgDzkFzyEVoeMlkW+mWsM3YfXOpjs7OYsyApqU9+xDNmYe
	 /BpHmnHbNceaXc+tmhzqs3Y+bWsHwxTHx5Rnib6X7VOIiYUlhuSH56GMK5FavXpGDnAqL
	 c9tdQUIC/MKoe6Ax7ZoMOGWFheMluYf8vGK3fPqduvDEh0ikfhjy+UJVyLoKQbnziVQfx
	 7Z3Fi06uOyX9NM9nQ+JkXy34xC9+uZ4ubkrIH8oZi+qAKadSXqI3yA947+Prkm7gSROsr
	 z5+LIsPs9lepDc6kNkvpw4AMOxJPDfwdPgspA0f49I1a2PKYmkzGYisNiW0t41ePHQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=USpvin4X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CL+zwpU6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBA2606A32C
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EBA2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=USpvin4X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CL+zwpU6
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3b4h21305218
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P0JSPNAEl4w5XoCDFjv7BmsyyIYfad4C8GzMD/u/2cs=; b=USpvin4XYgj49xmD
	0nnAAG8w0PRNtoz7HOq6cTrZpQsUNGyrLWa/eX2rluF6OF/USSVXM+T9GIgOacPh
	NgPQ0IlanQMkDl46Flr4+2+0q3stjWD+grwxWrZZpSPTckp3lKEgbM7Ey0fKRBir
	R1mDz2ypAjacypcc/8m8bZeHWsfHYR0PTfN644xqwkZW/BnlNAKgAenPiIdyjhdb
	S/sWZh0Xv9g+CNBS07pSeZOUch1bEA0yDcZSy87mcc2iNbcV5NPtBtRmJOViGb+J
	1j1NFhMvCDbN1h6HqDc+6hYa+JucEOdghqH2AsdGbdaLjfB+RW5OF5n3not8+etL
	U2VhfQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a146u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:06 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844cb60so76489685a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574206; x=1798179006; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P0JSPNAEl4w5XoCDFjv7BmsyyIYfad4C8GzMD/u/2cs=;
        b=CL+zwpU6GDjjYfoPo9Aut79bBztgkHJVKXTQawoQGo9cZ+ShzP1uxS6PLgZmk7ydr9
         R8/x3SI6zUKhB08S4LB9DNCHJ3k/69Ul5pY7h+ixh136MVHwVubSbLSGaW/H2RCSUoLy
         hGAOZubNELWWpYlmMsqqhPLRtl1+q8lcsJX4m1p2aQ1OaFlh+em9mQXd5shZzGWJVd43
         /r+p5WbfNERR07hC6icBgnr5OpaNhdXVqqpxvHnNVXz0FIAMZ8qJ8hbFxnSpz3voOoXD
         kRIaXlf3Uijoulh6QP+PabXKR+7P6bwcbZ8SNrWW+qyGKwpgkV1JYpc/ii4d5W0VExbc
         8PIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574206; x=1798179006;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P0JSPNAEl4w5XoCDFjv7BmsyyIYfad4C8GzMD/u/2cs=;
        b=r5wtkM9WoIbc5sjV9zulgO2pHHPUtgKp+s4joHmFo9ojVYRW9hS19ydN7gJ9tspI6Q
         g5haRQdIvb3LuFt/M1tnql2h1CF+AXQ2qivqGy1JprsYTSicqEaRGoiuXeWYB/2P7FXY
         6Q7NRtPeGfukW0dei9mi8MoSx+pwpfT1R7/rYa6r8jM561lAfyYs+bkFkfidh2uPwJZ/
         slBy7p6X1ody5W51sv0gmch7diOTDbv8CVPp9H910McoZ7y2+Gs2di07ws9OGqYtfuxc
         rBIYEM4a47JV5grVwyWGYHzifWhFacKkMon4zZguNgDOoG4xnmu/LZticzgO9ME9c0Wg
         yCTg==
X-Gm-Message-State: AB4q+uGnU0DQRgVN1t63cBorRhRojYFIBG/aukPOxM16uRn5P/QAWtv7
	Kfxy1D8J6nDR43cY+Pcucz1yyBAsOF41/o0C0BQp4P8oiXnxYygM7e8/nENNwWtT8Kx6AGC6Gcj
	n+94CGsoNQ25VcrYjkWvgiCdpLP0Xu3CdA826J4+ajKvADuyoN5GhgxMybdLwOyMYFQ2q
X-Gm-Gg: AZFdTZec597iW/6ZBSAIihrOMp2TrdTjh7lkhKqBFS8IxkGBAgditl/4d7YRwGf2V/U
	m3BKaJHjmiH9DGysxzRpRsh+2N0BFfiauc7yoZUSgd6TFgzqfzEK3xzZ/kW1HTntUKtD4EdZxu1
	EZl5xHfW87YPSZHYwjmsdACiyDxkwl9Ax5Zjnyv7UAIcGD9U8oRmyVi1T/YO2FOkDI0YoU6qCmI
	kwu9UPSkCl94k6sJVrrrt2R5DBomZRh45OY3PTEI+MXr4fuatJnOrAUr4NX3BXRqizDSllIsY2X
	pDxdehlk4vJ8ucO1J6BNt4/MuthM523pjGFY+aTdZXykdZTt94GSN16udVMstOYjM/AH3Qfs7U8
	QoiFBjUqPajtGOj9gf43BoWcOpJI6/ebaUAZDHuEAzUdFlnS6mY9XvSQOcRe8oJCLjNFbXaLHxl
	xWhKlDnqZmx8cQ+PD8jKmSgWPr4knyvcO+/xCB+Uj1odTCL1DhEE0nBmimiiLSY9UULpwG/L0O
X-Received: by 2002:a05:620a:458f:b0:949:2fca:4a82 with SMTP id af79cd13be357-94e6df0d4e9mr1183444485a.32.1797574205740;
        Thu, 17 Dec 2026 22:10:05 -0800 (PST)
X-Received: by 2002:a05:620a:458f:b0:949:2fca:4a82 with SMTP id af79cd13be357-94e6df0d4e9mr1183441585a.32.1797574205147;
        Thu, 17 Dec 2026 22:10:05 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:32 +0200
Subject: [PATCH v4 11/17] phy: qcom-ipq806x-usb: add MSM8974 HS PHY support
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
Message-Id: <20261218-msm8974-usb3-v4-11-c57330e55b5e@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4867;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vY8shyDv79/kwJgshvroZlB0828cfq0+gvU9sEMbWHU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4hR5xWVYRU49fOpx72iDCqJTtr5PiAjtsuI
 f2KGcWRZpaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIQAKCRCLPIo+Aiko
 1fiVCACXGOctwT0KXnABkvhK90hkAmlUsps5LwtpcD4/1OSA1Ev3Fc1b+v6E7iCtDFK+KUig0z4
 m3kUjQ7/1KVGZuVdNOf9txyyQ9t5/DgSNdmPzsD9sJvvbUTlFjtn9G6za37VXQSb4SFcn20G+zM
 IkUPcOTu8wuj/uly7lM9o1qs2lOeC4XwCrsC10XKZs54Qqd8XispBo+MjEYVbAdiW/UmBm2VGBH
 c/QhJlIa6Yw/CYT0HywXBYGpPfDhEMODtiOzEwIyPsQh+1UU+dicAgOp8JD+1eqrY32uraTPAiD
 Afax8Cd9Z5Fu4SY3KbD4no5LxMDrbwW4Q6oQEB6TQijtpuG0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24ce3e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=-gC3t1Fo2FXkLmGSf_YA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXxsU8xYZj1dP2
 enjD4fnHc0DGBYhCEjzPARpw03WpGieIjHWr2gLvLXt/8EIoeg7T+NdnHy3TZDE433Tj88irZC/
 tx5Xelvp8ghezS2iLfpNAXFEVOIMG0n5MJW9ZyYzfYegRPeBXyT9wDpCZV4HGk9divm15E7o4f0
 WMeWxfGYlGsDu5XqgNpPLcPXO5CNjkvXTPIz/YIuUJcmV9IOvAN/7fWWP6LQQbkZbXkt69J1lyC
 qdob5hZF8nWGkqorLlCpLiUAH65w2ZoHqvA2rBGMtlFvy9JlA/pTl46Jdnm2amoGYQLxKbmq7WG
 pxMEIso2kijfGWb47li0iRAvEPVZ77bv6Cb4c9AiFuM+yQob1V2JTmSo4AEgnz0WaNahmIWtkSN
 tNmo3u68UW+tr71HAR0D18JFuXByt3EeG9ECg2QBWTQxD1pWFEfujCWd7MYDaSgidSsJep6+0EL
 crtgdKztcDNAA3zE89g==
X-Proofpoint-ORIG-GUID: q4GfxyTVrDBUA38fVpgR7Rv5VOe56WQM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXyYwlkKxEVzMK
 9d9ce+Bg/gqHVHvbyNTPyF0qHT9GHjOi81nBqwZkVgo/A/RNls5kJGIBHyi7TRbCxyUqRkEVOh5
 mTfSSjTXRYFQ7++Cm4k9Ozzuwoye3lc=
X-Proofpoint-GUID: q4GfxyTVrDBUA38fVpgR7Rv5VOe56WQM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

The MSM8974 DWC3 wrapper embeds the same generation of QSCRATCH
controlled Synopsys 28nm HS PHY as IPQ806x, but the driver only knows
the IPQ806x variants, so on MSM8974 the controller runs on whatever
PHY state the bootloader left behind.

Add the qcom,msm8974-usb-phy-hs compatible with its own init sequence,
following the vendor kernel. Unlike the IPQ806x one, it must not
overwrite the whole PHY_CTRL register, as the power-on values of the
reference frequency selection straps have to be preserved. Only enable
the UTMI clock, release the active-low DP/DM MPM clamp, signal VBUS
valid towards the link and disable retention, then program the
SoC-specific PHY tuning parameters.

The reference of the MSM8974 HS PHY is the CXO, which runs at a fixed
rate, so set the reference rate only when the platform data specifies
one.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 61 ++++++++++++++++++++++++++---
 1 file changed, 55 insertions(+), 6 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 1a0531d5edb8..352b9fa29ab0 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -17,6 +17,7 @@
 #define HSUSB_PHY_CTRL_REG		(0x10)
 
 /* PHY_CTRL_REG */
+#define HSUSB_CTRL_CLAMP_MPM_DPSE_DMSE_EN_N	BIT(26)
 #define HSUSB_CTRL_DMSEHV_CLAMP		BIT(24)
 #define HSUSB_CTRL_USB2_SUSPEND		BIT(23)
 #define HSUSB_CTRL_UTMI_CLK_EN		BIT(21)
@@ -30,6 +31,9 @@
 #define HSUSB_CTRL_RETENABLEN		BIT(1)
 #define HSUSB_CTRL_POR			BIT(0)
 
+#define HSUSB_PARAMETER_OVERRIDE_X_REG	(0x14)
+#define HSUSB_PARAMETER_OVERRIDE_X_MASK	GENMASK(25, 0)
+
 /* QSCRATCH_GENERAL_CFG */
 #define HSUSB_GCFG_XHCI_REV		BIT(2)
 
@@ -115,6 +119,12 @@
 #define LATCH_SLEEP				40
 #define LATCH_TIMEOUT				100
 
+struct phy_drvdata {
+	struct phy_ops	ops;
+	u32		clk_rate;
+	u32		hs_tune_val;
+};
+
 struct usb_phy {
 	void __iomem		*base;
 	struct device		*dev;
@@ -123,11 +133,7 @@ struct usb_phy {
 	u32			rx_eq;
 	u32			tx_deamp_3_5db;
 	u32			mpll;
-};
-
-struct phy_drvdata {
-	struct phy_ops	ops;
-	u32		clk_rate;
+	const struct phy_drvdata *drvdata;
 };
 
 /**
@@ -298,6 +304,36 @@ static int qcom_ipq806x_usb_hs_phy_exit(struct phy *phy)
 	return 0;
 }
 
+static int qcom_msm8974_usb_hs_phy_init(struct phy *phy)
+{
+	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
+	int ret;
+	u32 val;
+
+	ret = clk_prepare_enable(phy_dwc3->xo_clk);
+	if (ret)
+		return ret;
+
+	ret = clk_prepare_enable(phy_dwc3->ref_clk);
+	if (ret) {
+		clk_disable_unprepare(phy_dwc3->xo_clk);
+		return ret;
+	}
+
+	/* Keep the power-on reference frequency selection straps */
+	val = readl(phy_dwc3->base + HSUSB_PHY_CTRL_REG);
+	val |= HSUSB_CTRL_UTMI_CLK_EN | HSUSB_CTRL_CLAMP_MPM_DPSE_DMSE_EN_N |
+	       HSUSB_CTRL_UTMI_OTG_VBUS_VALID | HSUSB_CTRL_RETENABLEN;
+	writel(val, phy_dwc3->base + HSUSB_PHY_CTRL_REG);
+	usleep_range(2000, 2200);
+
+	usb_phy_write_readback(phy_dwc3, HSUSB_PARAMETER_OVERRIDE_X_REG,
+			       HSUSB_PARAMETER_OVERRIDE_X_MASK,
+			       phy_dwc3->drvdata->hs_tune_val);
+
+	return 0;
+}
+
 static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
 {
 	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
@@ -462,6 +498,15 @@ static const struct phy_drvdata qcom_ipq806x_usb_hs_drvdata = {
 	.clk_rate = 60000000,
 };
 
+static const struct phy_drvdata qcom_msm8974_usb_hs_drvdata = {
+	.ops = {
+		.init		= qcom_msm8974_usb_hs_phy_init,
+		.exit		= qcom_ipq806x_usb_hs_phy_exit,
+		.owner		= THIS_MODULE,
+	},
+	.hs_tune_val = 0x00d191a4,
+};
+
 static const struct phy_drvdata qcom_ipq806x_usb_ss_drvdata = {
 	.ops = {
 		.init		= qcom_ipq806x_usb_ss_phy_init,
@@ -476,6 +521,8 @@ static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
 	  .data = &qcom_ipq806x_usb_hs_drvdata },
 	{ .compatible = "qcom,ipq806x-usb-phy-ss",
 	  .data = &qcom_ipq806x_usb_ss_drvdata },
+	{ .compatible = "qcom,msm8974-usb-phy-hs",
+	  .data = &qcom_msm8974_usb_hs_drvdata },
 	{ /* Sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, qcom_ipq806x_usb_phy_table);
@@ -494,6 +541,7 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	data = of_device_get_match_data(&pdev->dev);
+	phy_dwc3->drvdata = data;
 
 	phy_dwc3->dev = &pdev->dev;
 
@@ -514,7 +562,8 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return PTR_ERR(phy_dwc3->ref_clk);
 	}
 
-	clk_set_rate(phy_dwc3->ref_clk, data->clk_rate);
+	if (data->clk_rate)
+		clk_set_rate(phy_dwc3->ref_clk, data->clk_rate);
 
 	phy_dwc3->xo_clk = devm_clk_get_optional(phy_dwc3->dev, "xo");
 	if (IS_ERR(phy_dwc3->xo_clk))

-- 
2.47.3

