Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380811;
	b=fqJ8lg8RQyYsRUHfJdX5r5EM9FLfCg2KzV0vzJTZrXN7amGFAqAmi1Eq4BTLhdjH+uF3
	 BpcyVlE6QR7xcZScJ6T1F4fqaYdq8qB29qE1mVUFhSA5tNGgw53MFrO5xEgvRd3vVI677
	 XVpjiJlI4nHAD///08C3RL2WdtEYdVXgCk3sgBzcg+QkGPx47tHQ9U+DYWTFsf0+cEDDc
	 tOoVIMgppI73+eu0h+1jOQuk3J0ep8PljC/2mgziUZ1f8feADf+nttgsw0MkJi0s9CDhE
	 Sy0G29Q7Kw4+FxisYiaLT7NC271uiANorhuLQBSdMyi9Xq4N/2lfmZTGf3cH5FrG4ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380811;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u3RC+n5TyGEDbt5FVkYYCuui9tGznmUk159JrrOJdy0=;
	b=LF7Kh7bHQzKEW3jHLPWwn78X5ij1i3KHIS3yWRp5ls/iHSqWz0bINQYnLfPLHEYTG/zg
	 8g3mPTl0eT9k4f82TgOAuc1bUE0ockFg+kkvBrxsd+w/yoY87wmC5LzL3xUcajaMbISEt
	 WwwmaaARevEI1k0Rs5wK6wh0NUFxtyk/almA16RiHpbjacRA6rmaz89cxlqmzUWYnyAM6
	 EAq7NfXXwGjmU9Mj5sEMOA4CIA1+XTNiZmN53p5//lCDeLHR/vdsysX8TSgNJiaG6C9oT
	 ScOSj9FRtNbwcMC7kHr5LWdoZZhSP79mzuci0xesbNoHTb/sxQxxBU9369m5t2wF6gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n5cxYmfK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cyJLFIrB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49EC9606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49EC9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n5cxYmfK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cyJLFIrB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGhKl1982954
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u3RC+n5TyGEDbt5FVkYYCuui9tGznmUk159JrrOJdy0=; b=n5cxYmfKI0U/b2PM
	J3yYla+4LTf08agtLIG44xExugR0vRoQKZGAaF9CxS8ntjhz+ANGX7BhOfJhN2J1
	jmEL58PNEBPnLAbSX7Ea8o4fMJDU3GOMz8sYcHe42V106l4F7oIc9XmkCKlMtJkk
	7nj/28FIZfVTvYFS3vaeYxJuBtbjPJssoOVMwDUR7uDuU14dWPcGtRlFHVm//QFP
	MCrE2deVCDDy0+Rv4QpBrELInNtzGkMUUh3VlLqqg7pZ0avT/Fij3dPgDHrWhEKz
	q5ScpXarVh7wZN0NU1VDWzL7FckB0S75Nm7ZYuYFerHS4mREVqZTHYi86z+iXw4W
	aNm3NA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0cfu1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:50 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54af6c38092so16698861cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380809; x=1797985609; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u3RC+n5TyGEDbt5FVkYYCuui9tGznmUk159JrrOJdy0=;
        b=cyJLFIrB/lsgluILvZ3CZ/0blZD6ul1aZwhs0T6VcmfkQ9FdxPqfbRAtfly5BU6S1a
         UmegoZEC4yhXa7i2jNJU5pu1i3WrOAcMG3P7M2naNbp6qbFXbIESmci/g6WG7Gh4RfJT
         TJ7L6TUNlaTdSS37oi6ZjHaWilydkjh715OL1TN2FMH/LHZsIKdRZci5krtwlZxXpy+L
         KsOwkkjF2K+5yVXPfy9dr8XEZF4gQlriBJ3SX3f6ahZuA6kYh7bXqlkRvxBIHlKNyA40
         xkjRsX16xjfCkqGIr7XfiH1zkwwROOEa0owDaZZoDdV3zVX2a9GLNARj5VN832og2mdP
         7M8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380809; x=1797985609;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u3RC+n5TyGEDbt5FVkYYCuui9tGznmUk159JrrOJdy0=;
        b=H88wttgqJLHWRXyhhhg/SEHnll1Vm7p/aj9J+hFr+x+4wFYXYZvl9w7vCU2dPknh3D
         /A1c8w9SvOQS6Eywiv5cEAOTDFFl6E0oETrjvl3AmOrJEQawx7WbMSZRuKBHtsFkqLqM
         RxR2TxKoUHNtek3qdsJ3OnJuOh09POnHfFFw5sY1I/QUEcc3EYvDwkSStefJpUwp9Qm9
         5zf66RISs4TRfIGj9uqRv32vbV5gMJs9nH5Y1igZU//xeM35Rg4DMQGdPBwgCyNOcByP
         2Q6zQu1D7uh94vaTGkFl+6khXNSJuzjhnTVO8Alujpc2hS3TO1SK6RX0wxKHn+5fRnaV
         VWLA==
X-Gm-Message-State: AB4q+uEo6WOe6k3og1Ovne/GzFqbUxpz1jRS3o+faTbiP2hdduX7E2oc
	yl3fOLxPrMOm8EAUjiuyORfRnR994YrigeBaLjrz39+hnK9Pssmm/Z6236FjlH78NklFEGLoCAk
	D+Ff+QmFCyI3C0KQvPwzzhQpblscAMIRBB0tvAVmJX4YbyAEYKXRnCian+o/h4DkXYeRX
X-Gm-Gg: AZFdTZfci2wajPxUyr1zSb+GZQIWPqgY65STGqK4P/IFPPW1ghtK+A2JGYe5UKM+Cru
	vI5OabcUwdwSuuPIs0mIUELBXgYWhShaLNbLxyK6aR0BlVzZb9x0KcVrHf6tXTvd0A98fv0fNhZ
	TOexNRiGfgVzYov35+xR+2hirewGVUXf7/aML5QA97XTCY901kf9cNyWJCyyinhRCt6sI2ydKwG
	2R10ndBDmH3hzuP0GrFFmaAqYUwUZ8vcnfJnty8i47pJ6Ci1++Kwk/HNuNQJwgqnM23Q+KEKgvM
	U6GtHhiX5n7yC6W3M14vxSIbX4ov4q5CUlrPZgRj+c5c1PWyLdqcMUxr3DumaElvAjqcVEMxRID
	2d5YOZD8YBXFVX0PBdn29QC5yZD0LY76G6EuiVm9gDSo/vxR1t6DdkBUMYtQ0ULxGUPjjrbpsCo
	jDj58/fZrYRWZABFitUpOIzps78fnmglf2hdbUE+YHqforamWWQ5m/dfdCdSE06Qhp6cv3tQJo
X-Received: by 2002:ac8:5d8b:0:b0:55e:af25:34fa with SMTP id d75a77b69052e-5603fd75a4cmr7259791cf.10.1797380809413;
        Tue, 15 Dec 2026 16:26:49 -0800 (PST)
X-Received: by 2002:ac8:5d8b:0:b0:55e:af25:34fa with SMTP id d75a77b69052e-5603fd75a4cmr7259441cf.10.1797380808753;
        Tue, 15 Dec 2026 16:26:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:20 +0200
Subject: [PATCH v3 13/18] phy: qcom-ipq806x-usb: add MSM8974 HS PHY support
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
Message-Id: <20261216-msm8974-usb3-v3-13-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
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
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4376;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AdrohAV2Gb0swVSDYbLUoz9/DqwUixTe5wOcD7TKKSE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqr7FGDwYLQiLUQAPvtLf/J6fXIVlWD8Ao4Y
 ha198TljnWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqwAKCRCLPIo+Aiko
 1SgYB/sGkYXZqPrp/oR2+fi9/F0lfbWMM6Q4r+AcaRY6sdnSWaW2I+LFR4qGJfpSEX20gHzoQ6a
 QqiWvLos86FOhYJq7fX36JD1/YuiA4vRDJAEVNz/rfX7GV7apav1XLZP47dG+Xnha2frf+nLbZf
 Ux8MMjFoM9YrdpiX5MX3Qdp5iHF/oQdvnwn6UmHcPzMyjOj+udW2ePwUcsGtJESsJrfF2+WldCZ
 05L7t7rEKLYaDg0q/vjxXhYD/MxFh8itdTKdONR0rc8P6wZIFt9UHyLWAFqD3BGyLMcGoc9YyLw
 YN/XTuYG014tnCwDE+OBFtZw909Xv/C6AU6tNWS8y3kBf/5C
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX2B30gPgIaNE0
 37eGP//gubCtCg+xERhSlV/cwWiqzDWAIYZXwzCzyhvkM8AH9RhExav4nJzZWMeaFORwDzVq8ml
 60ZaPpxVa/KxbLVmydwgMyfu/YqyDh7AUYMxRMTSMdE0HDb7SzpIlttjnukgK0bGaIqLgyFJP+m
 e4WZyx0lvDMtlqXy6tg6Cs90b/k330tPZZYQOM+idvHUu0eWO+5hM5YORU3uFI2Pfmcr0fRAjZp
 3jO5+1uoOG73bTKHZgHqAgMrg9YzBTYHYk/AUgFSZkocWRlVWCy11DNPpndPEINBseXXTySkbE5
 JfKjj0L3HtAh472CvLVViP1vXcCxbRMFoEM6O31JgEoy88GvkeRua6kLQloR2Tp5hCkTc8XqVF9
 tS+e1rR1rT+CUEYG/r1OsMSO3nx1+C2RnlNJ3e/fn9joPpsKjl7pcMMrMlHyZ8ffm+EGdcIg5Uz
 eV2/kaY6eTI4aFY0nBg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21daca cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=-gC3t1Fo2FXkLmGSf_YA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX0foKMq6HlknE
 rZ6K30yvH2hzVMpKSMb2djfMIZCr6AUNOg2K0hugV9V2axgvaJJqwbbXyLdb2zvHt9/NC3/oWvh
 ha3lRZOdfxlFHV0cMZl1goRlRlsZ+yQ=
X-Proofpoint-ORIG-GUID: azZ9jScuJws0WCwPKE_icVQMIFxEz_Xb
X-Proofpoint-GUID: azZ9jScuJws0WCwPKE_icVQMIFxEz_Xb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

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

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 59 ++++++++++++++++++++++++++---
 1 file changed, 54 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 1a0531d5edb8..762bd114c174 100644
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
@@ -462,6 +498,16 @@ static const struct phy_drvdata qcom_ipq806x_usb_hs_drvdata = {
 	.clk_rate = 60000000,
 };
 
+static const struct phy_drvdata qcom_msm8974_usb_hs_drvdata = {
+	.ops = {
+		.init		= qcom_msm8974_usb_hs_phy_init,
+		.exit		= qcom_ipq806x_usb_hs_phy_exit,
+		.owner		= THIS_MODULE,
+	},
+	.clk_rate = 60000000,
+	.hs_tune_val = 0x00d191a4,
+};
+
 static const struct phy_drvdata qcom_ipq806x_usb_ss_drvdata = {
 	.ops = {
 		.init		= qcom_ipq806x_usb_ss_phy_init,
@@ -476,6 +522,8 @@ static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
 	  .data = &qcom_ipq806x_usb_hs_drvdata },
 	{ .compatible = "qcom,ipq806x-usb-phy-ss",
 	  .data = &qcom_ipq806x_usb_ss_drvdata },
+	{ .compatible = "qcom,msm8974-usb-phy-hs",
+	  .data = &qcom_msm8974_usb_hs_drvdata },
 	{ /* Sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, qcom_ipq806x_usb_phy_table);
@@ -494,6 +542,7 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	data = of_device_get_match_data(&pdev->dev);
+	phy_dwc3->drvdata = data;
 
 	phy_dwc3->dev = &pdev->dev;
 

-- 
2.47.3

