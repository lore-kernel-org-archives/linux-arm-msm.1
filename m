Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574211;
	b=sHUWhdttqKelgD6S8mkabxJi4Or7Y+j5rRzTV3svQFFiyoUcrDMuz42CzL1IQK99Krr/
	 zHz5+4kZYOs4EBMoxzw4OJdi6Z9HPNo8JUfjzqKKq8HpXrYyKDB3nRy/AzEyNx7oUdERp
	 u1NxPYB3vE54IfId5k1XDkbL73b8DABhfku8lHzqJIemEx13QLbNy6V4jMvN3aHDXzTno
	 7Laxro8QY/wkNvLNT1cVj5aQKQ3zYATYpvmgnZDtTjQrZREz6LoFETN065RPztMGymrEl
	 PRc43K1AMrC7xt5D0R9ISl8YbycMBlJ6N6xboWYvpf78nNwuEBr3D4aW0LsZF5Rtdmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574211;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8e+OHv0gNz0Z9YYOEzxJfPoFt39if4aFmPLMUrGHN7E=;
	b=4Z6IgtjVExVZnQAjE6BVrVAo82Lwm71kejmjLAmTACIo5h6kPv4zjl/A4HjXy5bwOR9U
	 dMqEGqv2woYTIySqkobN2+bwhqFYwoFm3ACa1p+ohBKresuP+dk/m9wuY3mk/3u/XzBmv
	 JO3kf4QSIm0Nysja8TBHZZwiwloVkTuLkbcZkruh2uBuVsUOgwC10jTiBt98/1/L/UnW7
	 P3MSILETsHdsVMHa2OBy6t8uEXVV5IO5orpyjc5iUB8ASO/OXpm5O3mxPkSStrzlSN2XN
	 t+mhKX7hUQ8+E4plDekKphcc7RTU7HUXBO4KqpKZSbYfzQCzxzt2WJ+g9PVmBrTPexQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S3xIJcnT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yux3uqQR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A1B1606A33B
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A1B1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S3xIJcnT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yux3uqQR
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bUEs3234002
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8e+OHv0gNz0Z9YYOEzxJfPoFt39if4aFmPLMUrGHN7E=; b=S3xIJcnTro+V+FwI
	ZsczNUAv9DoLYJ82KjoP7OAvCNQyA3torgZ1Hp2jxQi+7rgwKjvtU0biuv/CoPKY
	gUHLmXkljGO1oMcMSZetwg2MML59KO+S6UOc4P7J+/applnaHgrfyjk8gJNMQ7l0
	2JC3WzDAI5ReTh7ph3/0JZjLgutPgAbfFKGU/N1FauvFrpMrbR5A9wRFy3R1/QlD
	J2u7cmlAqAoJBjhjmY2NG1JW4OMy/kk7AIOqWn+adnoE4bzZWOQ6D42dk9RnorkR
	DOVg5UMx9UE4PJlGGqs6jw7nhLLFRvsq8nmkc+VUWfcF2t6JF4V2A5hvxrOyKeMn
	f23BuQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90u96q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:10 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921d32919a3so42374276d6.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:10:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574209; x=1798179009; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8e+OHv0gNz0Z9YYOEzxJfPoFt39if4aFmPLMUrGHN7E=;
        b=Yux3uqQRMtweEEtdVVPYwl31l4hyKGQgQBZms1NzZga45iFxPGOUFD9DsDFvE03VcF
         ZI6dA6li9TzP/Nf6yqpfQJUlSDtg6070EZDlGdJcHNzTop+VdTK9cBWB4UqYA8gLnCL3
         0h3R36leTH9/4oVixHBaRXW75EOwlzhxc2AdyN123cClluq7lR8A5prifeCIT/u3u4Bi
         4hpz65d1Ds2hsozLaQ8xuoVhsMU8hhBHIcsM13GQ1uA9/hFduOKLTq3494LlaJYLG4Fx
         4qsQy9HUCXHMw6VThFXkwJwNYV9CLuLnkxk9ML4K/EHnWsuWZ38OSnstBhPesQHCxP+h
         s4NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574209; x=1798179009;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8e+OHv0gNz0Z9YYOEzxJfPoFt39if4aFmPLMUrGHN7E=;
        b=cpv/4hFCyRsu6qbdmzFRfn9ua+hq8nbZ/8fbqMkR15S6xAtB4EGlO4EoTOCXAxLnrw
         1NyGMe178uhS6E0At9wB1WAuleNd70VrzZ0c8M7515IgA1tztnpdehDaej00FjbSVFdY
         ZLOdoogjhh31ryla7iBNlEEPptwYhy918A1IWyn2nUdmqaVdAXYQYBJ8iy952mbLZN1M
         dAjb5g+KiibqpPAgn4yKBbRn31peLxOl+5rwvWMiJ8F5h7cO6th3Y4qv/A1ceClxsGIb
         aXFl42zdMgHddJwdKkMEA5dx5e9lhRSnjJnI17+59syAXopXfMjTwGB7IyqqUm43yJfq
         4Eyg==
X-Gm-Message-State: AB4q+uHlZid9O6dbhdJwfIO7PDKH/lfLc2Tjb/CncW0z/cBf1Y1HHyBA
	/0WMC4HbZvqaFez5jEbHgpjeW7+KPwt7+H1j4OXgNwFUuAXYW024iGdqmP1EymePymgfCGmRMcV
	o5vkJNwC2BmCpeqxzRRgATrSbPPYDSPDGZDOlurGDQMvj2VP5u3npQXIoOGod8B7EKEcX
X-Gm-Gg: AZFdTZf2eKE8vb/0IIIVVrt0ZBjPiIFT8Ilhu8xaM8zHGv8XJst8+9iE5ugRIuh6WQX
	TfxfYahl8UhzxzDzhDvnRzijPT5AtV/OQviS0ANGZV5htinlIqEz3Wwb/w+sZeHP2Fxu8ugvmsE
	epENpxzw8xCb1NJaweFbk0pmFXZG40Wm7SJQEkteJoI1FKGPMbdIpoHAd1NykeUKg/mlz839/bz
	FAhppaCnEvGXuA5uYUiTNviyHkAGC0tO28ktCVLmCXtMsBwdvSCMmxB7ze3QPp5VAC9af13PENN
	gvmwmW+nUF+QdMf8ghtYE3E6WdFzaJsuFw2UqHvhFODmJvf2rpQde6i0LyV7I4KFjsIAMSmLxAW
	2DjIZLXpheqYfeyOP5BI3NUyPNkTSogo6UXMPdMwlAx7eOWBlK++rxuynla7BGIJADrJ0yhgk6y
	k5ZL9kAwSdROkGKnUk4RzIGaiAAFZXzY8+UTPy/i8PvicCARRvFj0AxFIg9XAMxmE4bU6Ro9Xq
X-Received: by 2002:a05:6214:e85:b0:920:ee20:af2f with SMTP id 6a1803df08f44-924532adb95mr90993656d6.6.1797574209040;
        Thu, 17 Dec 2026 22:10:09 -0800 (PST)
X-Received: by 2002:a05:6214:e85:b0:920:ee20:af2f with SMTP id 6a1803df08f44-924532adb95mr90993306d6.6.1797574208469;
        Thu, 17 Dec 2026 22:10:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:07 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:34 +0200
Subject: [PATCH v4 13/17] phy: qcom-ipq806x-usb: enable the MSM8974 PHY
 supplies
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
Message-Id: <20261218-msm8974-usb3-v4-13-c57330e55b5e@oss.qualcomm.com>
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
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6991;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=tJTeVkgO1V2oa+VdLvTamanWxsSB1mRaHshG/ROngRM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4iMMm8XSWGVuJOq8uwPxujZ9p5LU2V6C0U3
 /ayWIs13KuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIgAKCRCLPIo+Aiko
 1f4qCACCpbul344Q0HKuJj9ZxVMJyCQACffKCUt/FmsLfvT64ZH3DXlEfSTh48zkKgzXXzECmkV
 o8tmYuLoHxezijBei5s4jKvDr1cbmIQKPrOK2bUi4UJNPir/m1hQE9iV8ne/9JTqx8bq5IGlX4R
 fhaS6NHloXhkFiG2Jbsw/3XuZ0ogELT9Tzr4XVxaGxrkewze+1Pz2kkfJL5hs05N1ZIuGt71F6Q
 4opqDhrmrRNGLoAExN1dJ+wxZq+rX+7wHSfrUCEadkDiGukjTzkZpkYAisxWAwe1Mb+pjrbyGOj
 Oaip8ACqio3LNseGqc38aeKEHec1YQ+RyZl0R1Yl6/Nnns9r
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: rJb19dotPjb7CDBLtDB0xJ3NxGe8zfx9
X-Proofpoint-GUID: rJb19dotPjb7CDBLtDB0xJ3NxGe8zfx9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXwmUZPzuvdVu7
 r9/Pfk4Bp44uqYB8abqXp4EAwoxR2CtuiCLkIG5d5xkWKz2z5tpPKOw9ZUmMHKj/dMdeeinQEOQ
 pY/YX+Bfl0FATYO7qtZ6S6lUU8kgrOEOC3Mes1YethEb291U/gfT9HlBHe5W8lsDNHkdl0Qd9z9
 GFgHKDBlbDhnmzE4TQfCcytPjjUY/70vQnf5GoUreuJ+9IGscOMTwflS3K/ICgn4VS4wiVTS7NQ
 VXJyojl1r69pKPdPFTOAwXwZQjrh53Hh2zI/zYtCv2Agb8NuF/ekBaG9t015yLhu/YdCh1WA7JV
 op4QZ94Nonl/VjOgWqT92wPHaNqTB22TthjDKOwLUr56lCLK/2AEeU6y75m/EQEmc9gjuSfIdke
 DrdKPbmt2wCM5lJZsMJxxhvwanm+7T3Tu0lCgEuqFNnLiqPgzJLMF6klAa98ai8EvBiFMU6MeiC
 1xjvBZ9cjPsFcotGKDA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX2jDeZddpf9jL
 +x5lkN3wyP/uzRQW0RmWxQa4NYvmAyMcNmWmaOkh/xup3mlzMqs6wbcBf2nj8IGj1IyFwRKvPg3
 iyT1jbf1MEyti/k3WrYOMLv/r2JfsUQ=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24ce42 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=MXCj6J2x2xs6DkgNcOIA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180024

The MSM8974 HS and SS PHYs are powered from the PMIC analog rails, the
1.8 V one for both PHYs and the 3.3 V one for the HS PHY. The driver
never enables them, so the PHYs only work while some other user keeps
these rails on, as the ChipIdea HS PHY does on the APQ8074 DragonBoard.

Get the supplies for the MSM8974 PHYs and enable them, with their
loads, together with the PHY clocks. IPQ806x has no software-controlled
PHY rails and is not affected.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 93 +++++++++++++++++++++--------
 1 file changed, 68 insertions(+), 25 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index da4ce46ef61e..c8a6f6efe9bf 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -7,6 +7,7 @@
 #include <linux/of.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
+#include <linux/regulator/consumer.h>
 #include <linux/delay.h>
 #include <linux/regmap.h>
 #include <linux/mfd/syscon.h>
@@ -118,6 +119,8 @@ struct phy_drvdata {
 	u32		param_ctrl1_mask;
 	u32		param_ctrl1_val;
 	bool		ref_from_pads;
+	const struct regulator_bulk_data *supplies;
+	unsigned int	num_supplies;
 };
 
 struct usb_phy {
@@ -125,6 +128,7 @@ struct usb_phy {
 	struct device		*dev;
 	struct clk		*xo_clk;
 	struct clk		*ref_clk;
+	struct regulator_bulk_data *supplies;
 	u32			rx_eq;
 	u32			tx_deamp_3_5db;
 	u32			mpll;
@@ -250,21 +254,50 @@ static int usb_ss_read_phycreg(struct usb_phy *phy_dwc3,
 	return ret;
 }
 
-static int qcom_ipq806x_usb_hs_phy_init(struct phy *phy)
+static int qcom_ipq806x_usb_phy_enable(struct usb_phy *phy_dwc3)
 {
-	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
+	unsigned int num_supplies = phy_dwc3->drvdata->num_supplies;
 	int ret;
-	u32 val;
 
-	ret = clk_prepare_enable(phy_dwc3->xo_clk);
+	ret = regulator_bulk_enable(num_supplies, phy_dwc3->supplies);
 	if (ret)
 		return ret;
 
+	ret = clk_prepare_enable(phy_dwc3->xo_clk);
+	if (ret)
+		goto err_disable_supplies;
+
 	ret = clk_prepare_enable(phy_dwc3->ref_clk);
-	if (ret) {
-		clk_disable_unprepare(phy_dwc3->xo_clk);
+	if (ret)
+		goto err_disable_xo;
+
+	return 0;
+
+err_disable_xo:
+	clk_disable_unprepare(phy_dwc3->xo_clk);
+err_disable_supplies:
+	regulator_bulk_disable(num_supplies, phy_dwc3->supplies);
+
+	return ret;
+}
+
+static void qcom_ipq806x_usb_phy_disable(struct usb_phy *phy_dwc3)
+{
+	clk_disable_unprepare(phy_dwc3->ref_clk);
+	clk_disable_unprepare(phy_dwc3->xo_clk);
+	regulator_bulk_disable(phy_dwc3->drvdata->num_supplies,
+			       phy_dwc3->supplies);
+}
+
+static int qcom_ipq806x_usb_hs_phy_init(struct phy *phy)
+{
+	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
+	int ret;
+	u32 val;
+
+	ret = qcom_ipq806x_usb_phy_enable(phy_dwc3);
+	if (ret)
 		return ret;
-	}
 
 	/*
 	 * HSPHY Initialization: Enable UTMI clock, select 19.2MHz fsel
@@ -293,8 +326,7 @@ static int qcom_ipq806x_usb_hs_phy_exit(struct phy *phy)
 {
 	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
 
-	clk_disable_unprepare(phy_dwc3->ref_clk);
-	clk_disable_unprepare(phy_dwc3->xo_clk);
+	qcom_ipq806x_usb_phy_disable(phy_dwc3);
 
 	return 0;
 }
@@ -305,16 +337,10 @@ static int qcom_msm8974_usb_hs_phy_init(struct phy *phy)
 	int ret;
 	u32 val;
 
-	ret = clk_prepare_enable(phy_dwc3->xo_clk);
+	ret = qcom_ipq806x_usb_phy_enable(phy_dwc3);
 	if (ret)
 		return ret;
 
-	ret = clk_prepare_enable(phy_dwc3->ref_clk);
-	if (ret) {
-		clk_disable_unprepare(phy_dwc3->xo_clk);
-		return ret;
-	}
-
 	/* Keep the power-on reference frequency selection straps */
 	val = readl(phy_dwc3->base + HSUSB_PHY_CTRL_REG);
 	val |= HSUSB_CTRL_UTMI_CLK_EN | HSUSB_CTRL_CLAMP_MPM_DPSE_DMSE_EN_N |
@@ -346,8 +372,7 @@ static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
 			       SSUSB_CTRL_TEST_POWERDOWN,
 			       SSUSB_CTRL_TEST_POWERDOWN);
 
-	clk_disable_unprepare(phy_dwc3->ref_clk);
-	clk_disable_unprepare(phy_dwc3->xo_clk);
+	qcom_ipq806x_usb_phy_disable(phy_dwc3);
 
 	return 0;
 }
@@ -358,16 +383,10 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	int ret;
 	u32 data;
 
-	ret = clk_prepare_enable(phy_dwc3->xo_clk);
+	ret = qcom_ipq806x_usb_phy_enable(phy_dwc3);
 	if (ret)
 		return ret;
 
-	ret = clk_prepare_enable(phy_dwc3->ref_clk);
-	if (ret) {
-		clk_disable_unprepare(phy_dwc3->xo_clk);
-		return ret;
-	}
-
 	/* reset phy */
 	data = readl(phy_dwc3->base + SSUSB_PHY_CTRL_REG);
 	data &= ~SSUSB_CTRL_TEST_POWERDOWN;
@@ -485,6 +504,15 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	return ret;
 }
 
+static const struct regulator_bulk_data qcom_msm8974_usb_hs_supplies[] = {
+	{ .supply = "vdda1p8", .init_load_uA = 19000 },
+	{ .supply = "vdda3p3", .init_load_uA = 16000 },
+};
+
+static const struct regulator_bulk_data qcom_msm8974_usb_ss_supplies[] = {
+	{ .supply = "vdda1p8", .init_load_uA = 23000 },
+};
+
 static const struct phy_drvdata qcom_ipq806x_usb_hs_drvdata = {
 	.ops = {
 		.init		= qcom_ipq806x_usb_hs_phy_init,
@@ -501,6 +529,8 @@ static const struct phy_drvdata qcom_msm8974_usb_hs_drvdata = {
 		.owner		= THIS_MODULE,
 	},
 	.hs_tune_val = 0x00d191a4,
+	.supplies = qcom_msm8974_usb_hs_supplies,
+	.num_supplies = ARRAY_SIZE(qcom_msm8974_usb_hs_supplies),
 };
 
 static const struct phy_drvdata qcom_ipq806x_usb_ss_drvdata = {
@@ -527,6 +557,8 @@ static const struct phy_drvdata qcom_msm8974_usb_ss_drvdata = {
 	.param_ctrl1_mask = PHY_PARAM_CTRL1_LOS_BIAS_MASK,
 	.param_ctrl1_val = FIELD_PREP_CONST(PHY_PARAM_CTRL1_LOS_BIAS_MASK, 0x5),
 	.ref_from_pads = true,
+	.supplies = qcom_msm8974_usb_ss_supplies,
+	.num_supplies = ARRAY_SIZE(qcom_msm8974_usb_ss_supplies),
 };
 
 static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
@@ -550,6 +582,7 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 	struct usb_phy *phy_dwc3;
 	const struct phy_drvdata *data;
 	struct phy_provider *phy_provider;
+	int ret;
 
 	phy_dwc3 = devm_kzalloc_obj(&pdev->dev, *phy_dwc3);
 	if (!phy_dwc3)
@@ -585,6 +618,16 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->xo_clk),
 				     "cannot get TCXO clock\n");
 
+	if (data->num_supplies) {
+		ret = devm_regulator_bulk_get_const(phy_dwc3->dev,
+						    data->num_supplies,
+						    data->supplies,
+						    &phy_dwc3->supplies);
+		if (ret)
+			return dev_err_probe(phy_dwc3->dev, ret,
+					     "cannot get supplies\n");
+	}
+
 	/* Parse device node to probe HSIO settings */
 	if (device_property_read_u32(&pdev->dev, "qcom,rx-eq",
 				     &phy_dwc3->rx_eq))

-- 
2.47.3

