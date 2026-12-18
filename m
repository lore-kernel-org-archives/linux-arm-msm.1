Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574215;
	b=lKz7TDHY8xhlFaml8DuCdq/+jfv8AosmIVVfTMSbJzVnOR7IFyaQJ1/RFtyH9tttS/A3
	 2vaGjCBk8Cvg3c9nAplzsBsQ0qLDBiuBSEJbmdqCUcZMFr6dmMxTYRm9zeZ1OECIxJQS5
	 Nqpavjg1YLGhg9B4BqPOCBRkNUGaV9kdcwUtNfkR7KV8sMMATzBKkev8naeN+se512UGg
	 HvhwlDpg7epYcUbmwgPv6kU9C0Qn+lV1G1FYWZpxoq1ot1zbVX5EmWeX3kvaf/bgx2dCQ
	 foit7+ScacDk7cWaOas9EgrxZYVW/R7R2YK498YMo5me3eKV9BHh6fGTMXnE5g5tv3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oWksko/MsgzebfoK42046mV+1stdQYKHwm4WqxwLUGE=;
	b=aF3EKqt7M7Nrho3hMS1THNHEqGfZC5uK3BpEBPv2BemmoycoDI+lRMNilnoKS7pLkFah
	 zgDU2aakmmZ3T2AgSRaDERay68ME4GMxK+JtaH0DLKIhWkH8zfqFW+K476udGG/txRPye
	 jXsBxqm1kkPRM+25aoBOiePT8rJTy9D9ZLuywB1NYw0unsvaNkrdHkL9nlkGqrqMOhKXH
	 2AcnqI17NUwtPImPsQCDF8zzMDzHwLRxAf8wtSt6YcoYc/zMUW6d9RNLGvsIgvd/YgnSW
	 bFXAHzgeoNbwlKznvQxiRHITygJidz/AmNvNtoKACXpUl35bcI1NgtjT2ONzN4sa3wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ETPIeadi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DRNMaU7W;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B76A606A33D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B76A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ETPIeadi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DRNMaU7W
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3brd4393828
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oWksko/MsgzebfoK42046mV+1stdQYKHwm4WqxwLUGE=; b=ETPIeadiBB5vta8K
	hL9VMVKURYX1FQCiZyp5dOh2GTNZqg9Ma4n0e/Z9OVVj1NTBho6Ctl/9g4VXywnw
	/sD5QNx5jeBaeggAj0cHUp9f7maRJkK+FeOlwjRuOtx2gC5iWG2fP1BwwBIVA6Q4
	7L4x6DCxhBy/mgADEgwo7T/SRcHKf5Djy3j01J8LA+3KOBi6UrGE3RMz0hVUQPTF
	mZlFm0OveqgWM3N0NxO2a2WBicg6U+LqVb/jhqpHRWiLEAUw+c6CkUtGWY+UsamV
	MnasuuV+Kb49GfADGCKmiBV3PYlRU3b18RQEsRfwiEKMHGAcFOd/d/nVSUgeVli5
	zsBgzw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5ht4x5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:14 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923c0d7e5edso30232876d6.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574213; x=1798179013; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oWksko/MsgzebfoK42046mV+1stdQYKHwm4WqxwLUGE=;
        b=DRNMaU7WuvVzNCb06/zJBg2bNZ/mSflunKqLwEuFNMjCfQ2WNKQeFmpMMbCLJ7gqS2
         o0TgyEd48ymWT81Yl4ZpTh+hv4HguLsVl91jBNp15+ftKmrjfa7v92vWli3OgxQyC633
         GL3CQj5cL5lPRBrPB2k4ZSQSpPzeaPHlhIuRe023o08z/pAOK0RC91uv6yHPTDqIODRS
         tvNhN2GiGRvvRC3mS0NXvf//BlDrHBx8KqNb3EelRsiwhap9v9ZIKVQI+dcAxH+8TL6X
         ngluTMenLcfYtJW2QUOgI0HgT+LitmtkinLi21feaozGN/rwm/wO3xMfhvoBaticF4En
         aDRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574213; x=1798179013;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oWksko/MsgzebfoK42046mV+1stdQYKHwm4WqxwLUGE=;
        b=NYtGYVj4LAhAK+fGt/tUMB9UW6mFvgrT2tr3OnATC3OXcDke7Mfns3OJS7Jy/Lc6Lc
         Zd55lGBk8rJAk+4o+a0fO/dFHntVqtHiAeWzFHGf55MDi2VYQ/vVCpnv4+6IdUsAB4sj
         wvsJ4bP4zJ/yVxdYpo3ugv1BJ/X4gFqflPe+1yviE5k4rG+NrR0vKK25okUnjiuMdKpE
         mmen5rmhKTgkZsoxa0LF2oqdHA2QRLQ5KIoqgrBGYHSaGLPAiQh+gipZfDtohQikrJEO
         +Q0WcQAflplNt12oO3jTJSoOMpKoP9u9vGKdyMb6TQvoWqGOxcAVf8lYW/020Kph48xF
         GL2Q==
X-Gm-Message-State: AB4q+uGimLvcR9PrKE/Pp1sG7ZwdJZSGjR5zJ7l9j8+AXC2FWuu81HSz
	/8Rw4SmKAKVNOts38SYBHP/YtQV8wvg3JdSO5tDkTuWIpRfTZDvUrUpzloWMc9PdLAhxF5d1i+3
	RzOAVV81KmeCbwtyqw12Btjg2rhIiCU+3gNQo8zzSUpoHfRUatEyIhWbVKilxoNq8RLOh
X-Gm-Gg: AZFdTZciMPRAtTWP9bNAC0PNQeC7NMbU4cXLWuiZ+Rd/AHpLK/Cq2+J0fuXtLwbWuxO
	3ciDguhsYl6nOArGlJ/vhC7ht3gUN/Z3IIJTTonOJHBAyNKC7q6jrsh5E1v8Oa2GrSCeT4bHx3S
	MPWEP/UX1hOHF1ZJF24Rbb/dBqvS/oRfbQZBglsuP9GN/deWOkilM0yJVVqztoSPfqSj+zqg9pB
	139J9rWDnkjCYU9laCHw4EdoWkofNH+HMx7LADFOijBex9VPKeRWGOtsv3UVwviaAFbqK2Xg/uB
	JU6KAkOXQPS9wPSomYi31Z1oeyWvFUH97zPnRXwkLeHXBjSLM/GvmuLPrgUz5rarm4isZES0dzv
	qkXNhU05/tQMaNiZc2qWTlmfr/p52/oB5Wtp0hh6aBqnBr/3h6jhAIbZ0Mpd1X1mzMaXFyxi1d4
	JkK7rNiQHlwjjT0HYn0cvh2fCu3o8yQTBriIau8/Sg5EcALOnmls3j+VSrEqFSXygXiooUzaYg
X-Received: by 2002:a05:6214:85c6:20b0:924:56b8:ae57 with SMTP id 6a1803df08f44-92456b8b3c5mr52731686d6.35.1797574213309;
        Thu, 17 Dec 2026 22:10:13 -0800 (PST)
X-Received: by 2002:a05:6214:85c6:20b0:924:56b8:ae57 with SMTP id 6a1803df08f44-92456b8b3c5mr52731276d6.35.1797574212626;
        Thu, 17 Dec 2026 22:10:12 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:11 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:36 +0200
Subject: [PATCH v4 15/17] phy: qcom-ipq806x-usb: enable the MSM8974 PHY
 register clock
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
Message-Id: <20261218-msm8974-usb3-v4-15-c57330e55b5e@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5158;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=XT28CjGyDdV41oO+C0GyGGBvhtPbr/bsmg1SkzT8Dnk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4jkVP0mnys6ZuHrv3sc2mLnE+HHWdH1+lEn
 faf1rI6n12JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIwAKCRCLPIo+Aiko
 1QyaCACIQ5EJUwcjb98VLCcgM6LIgCbmjX7/dyegSmgdz+jF8jHRomDIJ5FzboU9Wp6rs4lW+1t
 y+QVrPteMHRHgb03tSMgvIGi6qPBjbRLXmGSdgrd7+09N8dW6YOEb90amQp97gpvmWJPR05vqWX
 tPbMI0QwBu96s9GQadhy+jWvnB/Or9ecI9uVBDoEa9igPUKXLwlHhTqvDwh/v8i8W7IFP3eCS60
 +u6t1P/y52sTOPLE3ceBxxV258LVF1ISooUSiKMS5gBEXtC+vQMj3Tr7Pwtay1Got1/y3uNCpfq
 Knd8T+Vtkh7zcTdz6+NsrdOZWJM+5PBquqhoAd3jgZIl+v8y
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24ce46 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=j2z6W0jMeAudpi1D-KcA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: Fd1JfaoA_TNYwHiJDF5SbgcgsKmVwaNI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXwwoV5dSgfAo8
 6Kv94GmRClhd90McXOKqcud60UADHyF1Mfe6pJcJjNa89y+dSy04eCeNdSVPmzIxLHxe7wN84BU
 X0K5xb5li3nBLPO4hucIHgCrnzPaRTxidKFpKsTphN77YezfCi1qlDMPNrHSgnBLLRSOrG33pcF
 nNB4+WQ9GUf3KZPz1/EPn8b5SO4CAGenmprxKfQ84pnnibfJvuvTl4GL0XesHd6ae2uiXaRpIVs
 KdqhA25hv+VupGF5DDx9Eu3GBlDiAYE85VDqyIYJwAFFghvLVkGG6U96rdDpl/miEIRyZKez3x/
 o5tZy/+TWKEBK2u+uYKbXMUzAWpKr5x8jPOvdBxGYZE+c1QdCAdKo0tWuSCygmV8LIn970dJE9w
 8T+PyVndd2uYLwynmiGvfLUo9SacmS2+UpIpMZvwnZDvPTtEP4Y9ctgwFgjDzY+o2jwUkmVHJmS
 QW/E5fbplPxIyPUFSsQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX+4nKv6u5dfIF
 iiIZHfbS9Gtdlocou5Nfk/6yLiK1gCeknfDcZJYxN29evEyec8lFKE9yZxulo06dKSYKsk0DS7H
 H25+sRjndA3Qlqn7wkZzHX8xChwJP4M=
X-Proofpoint-GUID: Fd1JfaoA_TNYwHiJDF5SbgcgsKmVwaNI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

The MSM8974 PHY registers live in the QSCRATCH block of the DWC3
wrapper, which is clocked by the USB30 master clock. The PHY driver
accesses them in its init and exit callbacks without holding that
clock, relying on the controller to keep it running. Once the
controller is suspended and has gated its clocks, the PHY registers
cannot be accessed.

Get the optional "core" clock and enable it around the PHY register
accesses only. Outside of them the PHYs run from their reference
clocks and supplies, so holding the 125MHz master clock for the whole
time the PHY is initialized would only keep the controller from
gating it while suspended. IPQ806x does not describe such a clock and
is not affected.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 57 ++++++++++++++++++++++++-----
 1 file changed, 48 insertions(+), 9 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index e4098e2a02d1..762ca2ba79f2 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -127,6 +127,7 @@ struct phy_drvdata {
 struct usb_phy {
 	void __iomem		*base;
 	struct device		*dev;
+	struct clk		*core_clk;
 	struct clk		*xo_clk;
 	struct clk		*ref_clk;
 	struct regulator_bulk_data *supplies;
@@ -301,6 +302,12 @@ static int qcom_ipq806x_usb_hs_phy_init(struct phy *phy)
 	if (ret)
 		return ret;
 
+	ret = clk_prepare_enable(phy_dwc3->core_clk);
+	if (ret) {
+		qcom_ipq806x_usb_phy_disable(phy_dwc3);
+		return ret;
+	}
+
 	/*
 	 * HSPHY Initialization: Enable UTMI clock, select 19.2MHz fsel
 	 * enable clamping, and disable RETENTION (power-on default is ENABLED)
@@ -321,6 +328,8 @@ static int qcom_ipq806x_usb_hs_phy_init(struct phy *phy)
 	/* Disable (bypass) VBUS and ID filters */
 	writel(HSUSB_GCFG_XHCI_REV, phy_dwc3->base + QSCRATCH_GENERAL_CFG);
 
+	clk_disable_unprepare(phy_dwc3->core_clk);
+
 	return 0;
 }
 
@@ -343,6 +352,12 @@ static int qcom_msm8974_usb_hs_phy_init(struct phy *phy)
 	if (ret)
 		return ret;
 
+	ret = clk_prepare_enable(phy_dwc3->core_clk);
+	if (ret) {
+		qcom_ipq806x_usb_phy_disable(phy_dwc3);
+		return ret;
+	}
+
 	/* Keep the power-on reference frequency selection straps */
 	val = readl(phy_dwc3->base + HSUSB_PHY_CTRL_REG);
 	val |= HSUSB_CTRL_UTMI_CLK_EN | HSUSB_CTRL_CLAMP_MPM_DPSE_DMSE_EN_N |
@@ -354,13 +369,13 @@ static int qcom_msm8974_usb_hs_phy_init(struct phy *phy)
 			       HSUSB_PARAMETER_OVERRIDE_X_MASK,
 			       phy_dwc3->drvdata->hs_tune_val);
 
+	clk_disable_unprepare(phy_dwc3->core_clk);
+
 	return 0;
 }
 
-static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
+static void qcom_ipq806x_usb_ss_phy_power_down(struct usb_phy *phy_dwc3)
 {
-	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
-
 	/* Sequence to put SSPHY in low power state:
 	 * 1. Clear REF_PHY_EN in PHY_CTRL_REG
 	 * 2. Clear REF_USE_PAD in PHY_CTRL_REG
@@ -373,6 +388,20 @@ static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
 			       SSUSB_CTRL_TEST_POWERDOWN,
 			       SSUSB_CTRL_TEST_POWERDOWN);
+}
+
+static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
+{
+	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
+	int ret;
+
+	ret = clk_prepare_enable(phy_dwc3->core_clk);
+	if (ret)
+		return ret;
+
+	qcom_ipq806x_usb_ss_phy_power_down(phy_dwc3);
+
+	clk_disable_unprepare(phy_dwc3->core_clk);
 
 	qcom_ipq806x_usb_phy_disable(phy_dwc3);
 
@@ -389,15 +418,19 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	if (ret)
 		return ret;
 
-	ret = reset_control_assert(phy_dwc3->reset);
+	ret = clk_prepare_enable(phy_dwc3->core_clk);
 	if (ret)
 		goto err_disable;
 
+	ret = reset_control_assert(phy_dwc3->reset);
+	if (ret)
+		goto err_disable_core;
+
 	usleep_range(1000, 1200);
 
 	ret = reset_control_deassert(phy_dwc3->reset);
 	if (ret)
-		goto err_disable;
+		goto err_disable_core;
 
 	/* reset phy */
 	data = readl(phy_dwc3->base + SSUSB_PHY_CTRL_REG);
@@ -508,13 +541,14 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 			       phy_dwc3->drvdata->param_ctrl1_mask,
 			       data);
 
+	clk_disable_unprepare(phy_dwc3->core_clk);
+
 	return 0;
 
 err_phy_trans:
-	qcom_ipq806x_usb_ss_phy_exit(phy);
-
-	return ret;
-
+	qcom_ipq806x_usb_ss_phy_power_down(phy_dwc3);
+err_disable_core:
+	clk_disable_unprepare(phy_dwc3->core_clk);
 err_disable:
 	qcom_ipq806x_usb_phy_disable(phy_dwc3);
 
@@ -621,6 +655,11 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	}
 
+	phy_dwc3->core_clk = devm_clk_get_optional(phy_dwc3->dev, "core");
+	if (IS_ERR(phy_dwc3->core_clk))
+		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->core_clk),
+				     "cannot get core clock\n");
+
 	phy_dwc3->ref_clk = devm_clk_get(phy_dwc3->dev, "ref");
 	if (IS_ERR(phy_dwc3->ref_clk)) {
 		dev_dbg(phy_dwc3->dev, "cannot get reference clock\n");

-- 
2.47.3

