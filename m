Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380813;
	b=MhvUWQdPG1AP4KFFsAHfAagSScKsTme5mwGmuo+xO7GmlHy67cyEcol54NzKBn0QNXa0
	 KHwiQd1LIWeodOQ0puPaLg9NUxSjbQG8awe9o0ja94PgxMm8OwRFK8w6YvabTebPt1J9M
	 7LJR8mzySiejdNQ4dCrfXa18uevn5VcDVm8XIbcG/7KPxWsU1My0R1hi0Tl21zTMiXoCz
	 sP8MbqG6qKNm4I83eBYSYat+JxBS3Ch9/m5dPkrLWwk1mF14TarFeapOy5lAE8gQA8LDF
	 Fb3lL0VseXDpg7PmMbN2Vc5N29y1T7NNwb6CC0IKBP5ke/i8RkcCSwOwJnjSVZZLAxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380813;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HrzCQVFlQBhARdfObBfFY1k1mkpDf79Y8SBRdxb94Lw=;
	b=zmp2KQWEXyt20iB+gD48FSOfbh1pStsH7uuNinnpFUTFo2srJa1/o40DF403NQyTwV6O
	 eBI2Dy/wIQ1hXmAfyWi+tekvD8tqPLr155mwyXGqvnQMlP38+haeudo2ftHqJqOQVLaWs
	 0fjGya1qjlfovYnMRh4ITEoVQVRPfEKVBMgXWMJELj0bNTTZcbmICDFnATzw2ulwm/dXS
	 QfkpbzAyHrwPo+687vn/cLpas1E0XqgFMpIIv+ge+pPLBK37eXqF3I3ab3oMR84q88Zfe
	 Nd/Xz7nxuRBS2X1szqwTjNSAVghYYweoQjVWsWdbDMlouyaFVy8gojlgeanjFZqfUUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nVFZADNq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evy0j0Y9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA91606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EA91606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nVFZADNq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evy0j0Y9
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGJ3P412734
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HrzCQVFlQBhARdfObBfFY1k1mkpDf79Y8SBRdxb94Lw=; b=nVFZADNq2I4/6/Tb
	QpcFPNARolTGbwwHEtWp3t59UuiLLqMWjle8jLEgW8LWpdVkQUwujLSbUHEwltw7
	Xmu8hwY20O5nfTjBXSZ++oZ8K2O50baspBQ+mAy+PVK2RdLumkNT2T2/Khevq7+v
	4LEU8q74364ZqQyumNsd3mobhxuBcaftzQIO1eebSCf0R6qaIxrjlG+yF8CMVDjX
	JHECGQ9Ko8R/yyGqaLvdWz5hKYcQwtiXnsYWL1kkF0PktIyN4cAPWhK7A5DMh2iS
	IWuSEqj1gqQGv/YohRjl5ZUnlopWCClicZejAS1hag6d+7VMM4iXHzlTL5fdfGVN
	8lefHg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn50x73-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:52 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eae7c48b3so19147991cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380811; x=1797985611; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HrzCQVFlQBhARdfObBfFY1k1mkpDf79Y8SBRdxb94Lw=;
        b=evy0j0Y9JsHUlMq/ezl+lBrTHEY4egnJFWa3W2FHkps85zAqZNRS/Uw0vpB1MOsKLG
         8yOInNk3LHRfUFT/ve6TSLDLpisL7dbpY4ZU75anSUTpdgKkDQp5ADKpjwQRJLUbEbMn
         Sp2CmLZ7qj+sGSN1T9p7ceP1ocjzpWR1KuVjDQasSzSBn9LBmvjq8Wf75RnTN251LnCU
         sMXUQ87Ly+FTg2TLnwJZ6cn31mX6AkhmBnyXU6cZKwFeii13OU4+S8D3hWUtq+dT6xwJ
         yKq2btk9HcGgHfAq/nf4Ni4V7BdGbFu7BTZujl+mXBxa8grOhqEoqLzFbnTMqDQVw4fi
         E3cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380811; x=1797985611;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HrzCQVFlQBhARdfObBfFY1k1mkpDf79Y8SBRdxb94Lw=;
        b=bLybkn6O89R051GSNT/5TxT3hoD46Q5IxVEhMUubzcI67t2ohd5LfE/PFUGCjIcW/p
         sM5DlE7Ug9K5pHUMk0164D7MP09UAoYhF5+q60A50pJ8J+7tc8OvSyztNnyJylc2Fa8s
         9psdr9AZ9nTO/KFaXrH4Dgfovl8Njtn5Zri13cHlPuuV6bNh+KOpGLF5n0febRHnx2Am
         9haOkADqdVIqHo9Gd0erzymF1jJ7MdjX/VSVumSvNxJ2CyVVt+CbRX3gfoGnD8126gsH
         wf8oVJkdvXgUgjlmYbb9dbuaDRX9gSEdxyfAUtSZQUOs3pD4uZ/WXSJ7QEfhOEHqTfO1
         TPzg==
X-Gm-Message-State: AB4q+uH9K89qtIpNJfWkggGVMokM11e3+HNRgjmGlE+mr3cbZo612Vnc
	eZdkZvciPH/VtST/HLViUcKUtJ2EvcHdB5hWeXRt/4mNEHtOPT10L4oRM5opIuVt+EPi3W4HYdV
	4f5MU19TtbVpN4ZofCj0HOKLAuF7r9Lu6XXQ4OUJ5HY+AdwDsSEumEWD0cOnTGKK+WVWK
X-Gm-Gg: AZFdTZebQVSZbzv2FgfACAFf60Qk0vGPei3p+e/37xTHTWNvkEgms4TrkUD3tJwpH0C
	36/IYN9HzWWKK4rvqjIOCQj6mirIEopnF6R4Le+rqBFGg6CPqzN+HwG1LvEs8UCt/19arw7v6Ef
	1JStXaqQ+ejObzkWdcV2EuHOqIUf8w5xknZu2IBerw882ru530Lmiy7I+tBUSkWa/Ra3AcueBZq
	vxyPwfY4PdcifrqmpCPuEPMoMQcucYNZhYfagKnVl18CJYLyor1GAhgrMtJiVb1o5Xsk8biKi3o
	5BYDWOb2SFKRB9wLyicnVQeXa1EowpDqrR9JqEFcsIZ5WrDVkSWn/EmlZCm9SaRFdMSq3T8EdzJ
	n3HbVM0NNNzQyeduOLJERLVncOrcMQ64NaAqbWZKdC0l5978y3ldiyvTIKlTIvKqZfj0ecD2b96
	JdVB6VeyyVzuDWlxB234khSNZ4XHIG62jQJv49Lo4sV1U5OypgTKXJAbAGLDt7XOd+CppzklLZ
X-Received: by 2002:a05:622b:3d1:b0:560:2ded:9dde with SMTP id d75a77b69052e-5603fe3a2a3mr5223581cf.22.1797380811123;
        Tue, 15 Dec 2026 16:26:51 -0800 (PST)
X-Received: by 2002:a05:622b:3d1:b0:560:2ded:9dde with SMTP id d75a77b69052e-5603fe3a2a3mr5223261cf.22.1797380810455;
        Tue, 15 Dec 2026 16:26:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:21 +0200
Subject: [PATCH v3 14/18] phy: qcom-ipq806x-usb: support the MSM8974 SS PHY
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
Message-Id: <20261216-msm8974-usb3-v3-14-22f424155c58@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5031;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=nAVxHYXlRUdaLrSMIl21TdJx1vRPB3FuFo8uX7W7Nig=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqsCT0Qe4ZhQw2zReWBT8AlrfroN3vtl45xO
 fULg6U3kUCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHarAAKCRCLPIo+Aiko
 1cnqB/9nl/EAhcZBrlXaus3ULTGflb04UCnPzJWVjd9K5JWY0YOYolVtXpyutyNujkX6ajiLwxo
 ZcOfWNoOfrF6o1vDBsIXg3pRw6NLyRDb4UgpTG9NnrYMiOMGFlIwtULHS2pVssoWmY6U+N0X4ui
 FOweLfJsyGH8g57q6sHWguxlQBuF/VuLtAY5M10aAO82+L7D/9qv5VzN+mazjN0CbeACo1Lnuud
 xJCyf68IQD+6TlGZqnpUfKJqcrzUEKE/FDIHuKU0kBs8g02SHnrd7c67FfX8mcpHDVg8c2+krsQ
 3/pwueqPZUqxFJR6ex8Ca7C80rYxYqpFTefQTpDbe5yf0oqY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: F9bHWYprWm76-C8gwV2iUb3fyrEZrf_A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX31RMPlzDH89F
 Vt8JRoMkJx0+0+lIm+XHAfrJmESXH8BqWWRaCekoOxio6nqwJ0+RHFjo5sNHgWNH8tOBYdoOuOk
 vlZWy16xHGQ7lalee9v05lHHlshxKRg=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b21dacc cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=tX19C6wS6ul0tIveOTcA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX8XbD4OPnJjSa
 prwM8C8pYG3BNcynuoY1j4BCk9/77ruo2eKYPyAszojGeIQVFdyC1vdG+8/hxgR3tUdDiJaTWoq
 wYDtdgimV4LjaNYHRNXAWg0HXF67txQRT0s6FdmlOjajSx5Z9xMqSxfm5SCxDNH63i3NO0KYAi+
 +QxXGPGA74clsaQpMAn8avvLTa+1afHEVlN2TidvG13dJvZn3PRNvZ6dEzhSnT3MnMHA/oIkrnd
 kHHnhHQ+ZkqXs9vVCMV9BQc+YAHXggrKJ2nWZcy7jx6liauEL6LCWpBtX5ZXaT1yOOpu1XwoDWo
 clOQ3bJUc8cKoXdTJxj4er1TzEd+V8mJZWA+Ynljj3MRPK1xgC94XUcNt9VU5D7WzB/em6f0KGw
 MbHFRmUOxVjdADDf+b7oJs9b5WaQ41Cks1zJna1Uq6ZQcBHnxAKm+eeKnFpV3iRzSM/hFnWAXOT
 oFhIL8VKPa++xLPYfnA==
X-Proofpoint-ORIG-GUID: F9bHWYprWm76-C8gwV2iUb3fyrEZrf_A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

For the MSM8974 SS PHY the vendor kernel programs analog parameters
different from those used for IPQ806x: a TX amplitude and full swing of
127 instead of 110, LOS_BIAS set to 5, while TX_DEEMPH_6DB and
LOS_LEVEL are kept at their power-on values.

Move the SoC-specific values to the platform data and add the MSM8974
compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 52 ++++++++++++++++++-----------
 1 file changed, 33 insertions(+), 19 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 762bd114c174..8abe8fef4401 100644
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
@@ -123,6 +114,9 @@ struct phy_drvdata {
 	struct phy_ops	ops;
 	u32		clk_rate;
 	u32		hs_tune_val;
+	u32		tx_swing;
+	u32		param_ctrl1_mask;
+	u32		param_ctrl1_val;
 };
 
 struct usb_phy {
@@ -443,7 +437,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	/*
 	 * Set EQ and TX launch amplitudes as follows
 	 * LANE0.TX_OVRD_DRV_LO.PREEMPH set based on SoC version
-	 * LANE0.TX_OVRD_DRV_LO.AMPLITUDE set to 110
+	 * LANE0.TX_OVRD_DRV_LO.AMPLITUDE set based on SoC version
 	 * LANE0.TX_OVRD_DRV_LO.EN set to 1.
 	 */
 	ret = usb_ss_read_phycreg(phy_dwc3,
@@ -454,7 +448,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	data &= ~TX_OVRD_DRV_LO_PREEMPH_MASK;
 	data |= TX_OVRD_DRV_LO_PREEMPH(phy_dwc3->tx_deamp_3_5db);
 	data &= ~TX_OVRD_DRV_LO_AMPLITUDE_MASK;
-	data |= 0x6E;
+	data |= phy_dwc3->drvdata->tx_swing;
 	data |= TX_OVRD_DRV_LO_EN;
 	ret = usb_ss_write_phycreg(phy_dwc3,
 				   SSPHY_CTRL_TX_OVRD_DRV_LO(0), data);
@@ -468,18 +462,19 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 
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
 
@@ -515,6 +510,23 @@ static const struct phy_drvdata qcom_ipq806x_usb_ss_drvdata = {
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
+	.clk_rate = 125000000,
+	.tx_swing = 0x7f,
+	.param_ctrl1_mask = PHY_PARAM_CTRL1_LOS_BIAS_MASK,
+	.param_ctrl1_val = FIELD_PREP_CONST(PHY_PARAM_CTRL1_LOS_BIAS_MASK, 0x5),
 };
 
 static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
@@ -524,6 +536,8 @@ static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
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

