Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380817;
	b=bUBhNDEzduDYxekK7WZ6/ljixhg1FmotjrQm/vTO4F8Pm9iL03f9QZ5YGcXesnEKgkQY
	 wBGrZHAelYWeil/EliJxBN150VAbh9TUXzeBwP1KVMYRuHsVzq+NWkhXJMHZVCc+yteKv
	 LTooenDmut7B/1QxMdpm6JQh3wXSAEglO87w33T1owY7nC85Zn9U147frLUS3U/U3qu0a
	 eRLV+ruCM5DTv7vt8djRgXUH9d9UnBMX230aKbSqMIB6azEwKyMCGyzfAk4E8tPKK6PEs
	 2s4N12fRD4bdg367m3a+IRLkpT2sgFgFg2EVoAe4qNc3I6e3vWg+bq6RxSLxvr8vr1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380817;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Qlq7GtOf4PsW38/agG/g3pNVmIMaYhTeKOV+pYe7vN8=;
	b=NAcpc2oCK0tTSe+mVg57YvkotF5zey/5wPWoNZtx4ZkISAi19Yhm6XN90H2z7r4Ou50r
	 BgsIsMKJIrbP5gEp9WrhOt4FH0CJeaIHSggI1oMrrtBVl4BNQJl8nCAf7zhvtMdpOGOqp
	 OcxYtXkfZygidG6JpRLrGvuLta5xEw91JGi8HH49ovnvO16PW5gGkjT04AIOxojNxqhqp
	 Pkj7ppsKmMFqfGM4DpK4w4KjKWNJAOHsw7KDwjHSILDh5BZmMpIEANmTUZer7FesFiLoH
	 RErYnOdFDwrFMNuYkRwRjfbMGBZ1REubItrkxq30i1DmpbcPEKjIKE4MAacPSpoi3tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZVEx4SlS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jjxl6biv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F415606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F415606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZVEx4SlS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jjxl6biv
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGqYs2376123
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qlq7GtOf4PsW38/agG/g3pNVmIMaYhTeKOV+pYe7vN8=; b=ZVEx4SlSlsrkre0s
	5GKnLPyzcOcfpMWjXr91UUzrjFsXTIQebmiY8lgjuZe0xlmPZLue7uoU6JFG7T5a
	uoDziMe5jN+TPkrAUcpGQQ8ur3j9J3yndwcr9YMD8OXPjNs23nN+Nqd4ylc4F62X
	7yvSuHgi0cQO97Ls4WB9lk15nSN8E7CvAeRCwcdPZGmoRvpgankdZrbCxG//vrJp
	sBtWsfTPo5MiOe6YfZR7Ok4C5QYoyCk6wKzs/GvFFtbNw4wcnJV+xavW7MY4/Yji
	ud2WLOVA9ekTqZmXPyBG8mcCZaV93eEURfb8ebUPm6pzda2auN3bX8DOGXnTqtVC
	eb+Tmg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f131r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:56 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55f803d850aso22189341cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380815; x=1797985615; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qlq7GtOf4PsW38/agG/g3pNVmIMaYhTeKOV+pYe7vN8=;
        b=jjxl6bivNi7okLHWhNTEf981QaCxayfL2Z+OXV4RYrLCJqR6aU7kVOuhafUT/pE00G
         7FrZdi6+29AwHJHGohmN1AY67jbLvNm2rOglTeV8Q2ez1XzcybsYG8pFeO0RaNO6nG3d
         cvH/ZRNj56i5q4B/tgQFYgf+1+AdWSpJAGubaHrkkfHnCxHGJFVSShRiL51gPvmvSTTj
         WW0fVhg3Y5Ip6wc9Z/pzVCxeKxrSF/LBuMroQ2NiTMwWJox+bVyRZSssjJVDBwdsBKji
         OI1d2YcS466xBVNyd8Wo85Ktbwmjqfc2kvz2cNJ93AxpCZk6B3EU8jknRUuj2L+ii2g0
         P3hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380815; x=1797985615;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qlq7GtOf4PsW38/agG/g3pNVmIMaYhTeKOV+pYe7vN8=;
        b=B+UqzoXP5Sn44FByIq+KBoZpmwCctB6cNDVFIBaDE1gtB1gn/qd/PMjxMJTQSWM5kC
         TY71hmRGdctY6FuygGcMN6EtnevlKA9HQhY5CLKHWjxZeTw6z9kuVj+HPalj20ZTDa2P
         P4AKSzjHaC6a3FP/smqbRHu3BBlAqja6F21asZDap1e6Xx66YPfan0jod0jjBVcUD1A5
         szs4ChWDcL000Phpe9ZVgBP/O8EkFkAszeSeOz5RUUDm3hMq/CR+RZgD2vSJne3RIM0v
         5M00XehKut354LpKjZS7jKyBPUaa1LpXY7p///W0RHba3RIPC3QhZU/ACT9/MwUs+eEg
         otZA==
X-Gm-Message-State: AB4q+uHJafcd44cgAYBqObXVEbUwZRGJxvcedYIGrN0EdoZUZASkMnqp
	dLkACTkAdY4ygUyFiOKXxMynAMjIO1EcfrQFM5GykzcyQZBE2RKJMs0E0FhguO0feKAuqoHtLpf
	tzWxKdoKpqgDl319PZOAfsW/H6qE8r//08Vp+/H5xwDhHY7uY3xXLhaPkG6H1LtME1qfh
X-Gm-Gg: AZFdTZfzDLIjMP4cncL7Mxzj9UVivEQVU2pNmi9wkGVx3Pehw1R4C/yOMDTkJ3SWtzS
	gVgclya2BcNcKKVh3D0g5Hhohjjr8jCp0zQ2P2A9Q82wo9IMntFFzJ67hpqOaBLJPyjclrQSfhO
	0G2EFlIaBzipS+cnZFi6rip1ZnIeKgHeih5xaqcIiJ39SuVdJrNb/LphwcJ6ufqy4jMr+HMxlCA
	RCQTDbiO82GjHp+wfR1oOUZ+oByYTjNgDE7NEVJRUJw9lsIs0SxkoYTP7aPZ9c/UDsrlsJRC4Aa
	JBqKeetCvuEh6oA/LJU5Y1CjVYThuCba2ybx4FQKfAJegKfsGxRUc+6paY1yXl0xW3VDkUO8Y9x
	JzpmDXehZdLtJKDGqGxgiEbG8bJO6/sgVqr1H+GVH2qA4PiI4mK4zDVMuU5HT0nA9UzJV6A9cxS
	wVVAzPk6OfbeIJrXCT9S2TWVEOwhB5EvhKSh5w1T313t0NefCwp/2QjEtPYWX7bA00+xiFCv6E
X-Received: by 2002:a05:622a:8d11:b0:55e:84b6:bb3 with SMTP id d75a77b69052e-5603de22dfcmr16008361cf.73.1797380815507;
        Tue, 15 Dec 2026 16:26:55 -0800 (PST)
X-Received: by 2002:a05:622a:8d11:b0:55e:84b6:bb3 with SMTP id d75a77b69052e-5603de22dfcmr16008091cf.73.1797380814974;
        Tue, 15 Dec 2026 16:26:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:23 +0200
Subject: [PATCH v3 16/18] phy: qcom-ipq806x-usb: reset the MSM8974 SS PHY
 block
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
Message-Id: <20261216-msm8974-usb3-v3-16-22f424155c58@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2508;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+YarUGdKemM27g/JgZxjYEY1u2S+vBAQOyJVes3tbWg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqt2peiETI2TSajBrcdcmQ3tH2SZHXlNGIiK
 ciTo6y5GJuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHarQAKCRCLPIo+Aiko
 1ShBCACy0bv9ew9RVdgk6GPuH2R3peSKVP0NtL83QNxDCrMBnvHuh6DLqSb1Cd52314o8RcjI9r
 5zObyD9/wu9FMBknitY0wcOnGtlNjBQsgSh9mNvelKZLuQxT3VfXH4UyzL8awWd4TrEW94F58e1
 drgKwAlnQkTRoli8UUkj6JP8XmT5XNyNoa840h4SC+Q4XKKXUDNC1nvw82QAeUsgg2DRSGZ9gLP
 vK8ryEXOlQNnNkCPaYzU0MfQkLshftvtyoAzwvKFIEYUU0qyoSF67ANQa68YgG3zGObs2e6HUUr
 52Z8lS3ITx428ixfnpDTlARgNLHklwnpdsK9+D2QuRRTPAVe
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: r9rv0MdOhcas-RQUaC3OG8wbSHeIrsnX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX37H8MtX/Zl/X
 1jQQoaM/p0XHiwYXkQKO9mSGPhKRUCadIez+py9rWCQNzDjM0btTYfyIghnqWVF1CzqqvKIxnct
 RS8WzJ4SDPLhYvST4mknII10fmSl4pr5EQFxHF+1MNQBkL/vFSx41n3IciVAhkmk5N0X1MCSF6S
 sc/W1c/aD9e81cpERteGcZ9EEiA2LEpLljR6lTQPnetiUfjTyqoUUFBpWAz1lIdl8Zzknas0in9
 gNysQNYt6sWaLRbvbe12/s13h+5wJZ5mbAJWNpqUYxGFowrRG2kFghoGQcthTlt+8+zZgbIPziZ
 qKCPDy7NuVle3bwtFsVaick39eg3SfHTbYXpuf6H60PpHuzWKnAZ3uUQZBW0zRZykZDISTPDMoc
 P6EGcq9CNVEMIQZCTNUMeLDOFB7oiMhEHFW+aVF4wRtvlNFKDfdgm9EXQHJ49KXkXeiQNhvK1W7
 gSzM9yxYGRg4bh/vRKA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXwEcVGbZIiQu7
 CXklAUA63dcZCPhG8tp1j3PwqSphcLpf/JHm5zeNppsZvPi7KjYf6/RkxDZhrfhd8YdQXY0sJwN
 VRnbbPYdTh9q45niWDkuz61d7l6vaEI=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21dad0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=ey8lXQcqHXO8fs53NDQA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: r9rv0MdOhcas-RQUaC3OG8wbSHeIrsnX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The MSM8974 SS PHY has a block reset in the GCC (GCC_USB3_PHY_BCR), in
addition to the PHY reset bit in the QSCRATCH control register. The
driver never asserts it, so the PHY starts from whatever state the
bootloader or a previous user left it in.

Pulse the optional PHY reset before initialising the SS PHY, as the
vendor kernel does with this reset on the related APQ8084 platform.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 7796cde9dbb7..4316f270d363 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -8,6 +8,7 @@
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/regulator/consumer.h>
+#include <linux/reset.h>
 #include <linux/delay.h>
 #include <linux/regmap.h>
 #include <linux/mfd/syscon.h>
@@ -128,6 +129,7 @@ struct usb_phy {
 	struct clk		*xo_clk;
 	struct clk		*ref_clk;
 	struct regulator_bulk_data *supplies;
+	struct reset_control	*reset;
 	u32			rx_eq;
 	u32			tx_deamp_3_5db;
 	u32			mpll;
@@ -386,6 +388,16 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	if (ret)
 		return ret;
 
+	ret = reset_control_assert(phy_dwc3->reset);
+	if (ret)
+		goto err_disable;
+
+	usleep_range(1000, 1200);
+
+	ret = reset_control_deassert(phy_dwc3->reset);
+	if (ret)
+		goto err_disable;
+
 	/* reset phy */
 	data = readl(phy_dwc3->base + SSUSB_PHY_CTRL_REG);
 	data &= ~SSUSB_CTRL_TEST_POWERDOWN;
@@ -500,6 +512,11 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 err_phy_trans:
 	qcom_ipq806x_usb_ss_phy_exit(phy);
 
+	return ret;
+
+err_disable:
+	qcom_ipq806x_usb_phy_disable(phy_dwc3);
+
 	return ret;
 }
 
@@ -617,6 +634,12 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->xo_clk),
 				     "cannot get TCXO clock\n");
 
+	phy_dwc3->reset = devm_reset_control_get_optional_exclusive(phy_dwc3->dev,
+								    NULL);
+	if (IS_ERR(phy_dwc3->reset))
+		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->reset),
+				     "cannot get reset\n");
+
 	if (data->num_supplies) {
 		ret = devm_regulator_bulk_get_const(phy_dwc3->dev,
 						    data->num_supplies,

-- 
2.47.3

