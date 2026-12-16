Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380795;
	b=yBhXgJ5rzF2XfQMdTn3qoIAgaMwxLT4IgYdRhJ0FTNDMv87+yaWhoGl0B7gr+AMUVGZz
	 7TkekTP4eXiRwOnzV7Jvhe4G72YQVPGEzVVJ70DERQw+gbSDBqJovq4xkbnICIwC7kpu/
	 g+WAiV04j1u1UPvGqH/d6rsQRn4s/kWmmk1GD27iiO6g+Im0dZxyGN3C8W9X2dQtOrJj0
	 sFV6h7LB6EqYV5mHAAufSE855W/w++pW/ZqybkenWKs4EvUYt76gwIKzCDo+Hns7d6q1P
	 XKrnImK5lKCb5tYZPdf7lkiHn6RavuX2NoeFjUOYuaVh7qHPz8MRXn3pm6em37MyTxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
	b=EJKuG+gi0f5FSYNXp6XSG+Ih7H68Y0PaX8OfsVX4g+PLN2HErvw/1vpqRdsDjjGTFYtZ
	 29CgJSiNlGgQot5QY/wBmLU5y8jZ1990cMf5M2+5SOdAIVXNKCKKLl+m3h6AHydOUIx3j
	 BceMtbGI1YCxXPBbkgnqbkYm7KDXWG6xVOoswY7S+aUIZQ5YrQGYxBpXzI+basdV0d8ms
	 1KmigmnjpsDzK0qxBe4f9ND5RaD2vCjFTmPH/pUNiUSKNtC1WHnBwXJUrobRHjdTtv+qj
	 XYe1kpqaXPhov5WgZvVrAaUApKL46XZFJ2EkDve+aZA9wi+RBJ3AX6eETy0NsXiLc2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I+CS7QZf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SahqPC6n;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1279606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1279606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I+CS7QZf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SahqPC6n
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGrHx1462193
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=; b=I+CS7QZfFNb1B2x3
	gxgKk5A61hWLquGBvNvOPs5z9nBBHRmsBM/++CKmCwQM/Q94+bVdj/NhC3wL27gq
	7N5GXq0CXhy+U57mplf8KIWKxF/u++rhCzTIVkglgwHSzAhrVqi7gbSuOr72nBrz
	6wcp2ZnwuuJRn9jXF4RjzFcTrFFyQT0hEA1uj+fHAUTeUjoGZm4MfCUFSdE8mEri
	8jy5/zcIP6FGdZAglIF2QrfGOvbsn8KulJLWzK0slguC1cgJfEcYGCPuaK+1H+u5
	oJkm5AaJJh7nKepAteynTIb3fBSCWgukwc/xSDiHpo5ip0CYwaQAKqVsHUdWuLda
	GrQj7A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m49qq6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:34 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536720195ebso26377121cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380793; x=1797985593; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
        b=SahqPC6n3GkKgdPFq7gpptW2vzUCiWGM9mw0U5xnokn5G4m945gfOAiNUd5L9pSFNt
         +TK4Ct6wefraizFie5xwdDMByU6uhHmXyrMSEwffybgIuzbMjWjI8GVLryBhNclgEWwc
         fH5EaIaD40VNipBvlErLqKiAG7cCUd+b85elWO6KCWJGWn/BE69FGSBfwrN+aVn+B/3L
         eoCPiv8DDaksThGYIbgg9QrQg9vOkupxELgnlHRg8y+/EF+lC6K8oMZ62e4Vqap6op7E
         FG/5igMZycQp/9t59F801xp0LdDSdCs5QeJ+Zmcz6LGsPp+vuOObEJGTpfjKM9qnWFRv
         4QnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380793; x=1797985593;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
        b=hvBE+o6V2IJeJOzZHdusf9YD5lPSOD1/6qJQKEenw2YNCLP7TNKZk7v5e8YQQNQZh8
         MWDZYL+Uc5MnP+9xpyAOXOvr383zW249V2MJ77RB7Ce3ubFiiov9eCKFCsGPJccr6oTx
         fBwSrK4EvPjDyAKZbIOJp6NFiuQmJTPbzxmdj4Z8/RDuclwou1pibBiOhiU6Czrd92ww
         4EyBJyvW5tJV9DrmQquYOQ/faKSgnvzwuYKkOXfzqSEInuhReyUD2huAVYO74FFezK9C
         Auz/sv/dVFLDclMSZpKwNpM/xNXsvTBJW3mn2THYaILve39S33yzSeKb5mejKzDJd3AC
         ErTQ==
X-Gm-Message-State: AB4q+uHksXYd99He0yzavivSFgAVxFLn4j+hIbAQ5dW0ixufjaansWmT
	oKcfWzbWl4rIH2Qj4YpARqUsJPA70V2CXVzdW3M4WidMOvHwacHpF+rleGVBOfPsfOb7wtxovDv
	CyEWwKPiesBbSAdBI/16Pn2toL478ogTCB/6WVZDZlC3DpLK8bw6U7ketF78WGsepOWl2
X-Gm-Gg: AZFdTZcgiU3L4x3K5sRqasrvHoKgFDasixhfVCEwDKjf/fzCEsU4HSJeJXEnzo3s9JZ
	KUDE3LeTJ/91ZkZ28bSKDkNaxyVCu++dT6ioFE7W7h1dz343WZFgnyRs1I2plY1v6WCXGJ0NYNV
	QZ3owVEDtbBeGmxSw/QPKbY/xgF48NPX7uv4hIuHnq9ws58R6HG5MH0sfo3vhRQhqo/9WnbZsWk
	RfjCpflfBfsU75wvA8ExG7qzTNipsCq/BSK4OEQlwPuubI8fKEb55T8v5kE3mUN905rnwtBsLAq
	OZO/4SX2eA50V2LVzbAXbCOXqjK3ISsKJmc4ewM13Za8e5vtF3g9lwuiIfU/vd1gKR1WzfHGwi8
	S1DxiixktApvucUHXmU5iJ89lsV0F6KeK/TfT0CwLrS8rciF18pBLcA0Osl52I+2O3OL7K8Zbtz
	WS6ucGjffj121tuLJrpKufTHto7iD9rmObmIeZqjOqQItDFY12CUyRNVcjEdGo/TLlDbl6+k1z
X-Received: by 2002:a05:622a:5c0d:b0:560:2787:888c with SMTP id d75a77b69052e-5603dcefb20mr17972241cf.59.1797380792899;
        Tue, 15 Dec 2026 16:26:32 -0800 (PST)
X-Received: by 2002:a05:622a:5c0d:b0:560:2787:888c with SMTP id d75a77b69052e-5603dcefb20mr17971861cf.59.1797380792283;
        Tue, 15 Dec 2026 16:26:32 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:12 +0200
Subject: [PATCH v3 05/18] phy: qcom-ipq806x-usb: fix the SS PHY
 TEST_POWERDOWN bit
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
Message-Id: <20261216-msm8974-usb3-v3-5-22f424155c58@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1309;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dtQT7W6sXZEnLa011dBIa0Hd6meN2+dKj78WXfvw5GU=;
 b=owEBbAGT/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqn2AZPDPPmk6CNh5RlxJBXMVTSC3yvNN00m
 QN5KDZEx+WJATIEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHapwAKCRCLPIo+Aiko
 1aj1B/dDQ9HJ4lIOiuV3RzgKecxnW8hJ/tM1tpoDyJ8pKlBxvzfpErQ4dzFJc532Kg+gGk8zr+I
 WOwl5IRsIhDKGjfQHSA0NvAv2x/qJrfFcc0CnN/4BklZKKtP0iIL6YPh22gCE+7i3iCmFyZSTBH
 83A0QeV7cypF8fpfUsn6c9N5bjAdkygcFYmcTfIpvVu6sx9jdJqgsETRK0+js/rNPvy1B1Llc8N
 1cyDw8eWFMLOE0lcr5DrjmaeLCyv9O/phPas7UeJBY2KIrXYeCnnQQur4KwKt2Xx0NzKEU4isIv
 LUiEQsnB5xjmAWXJEdBLP2SNAzRjQYSxwvTxbXHQ3YSlC/U=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX4nzitlHZz0p8
 T2Eo6aoM9DQeYxZitTIwP5GCkuUiVobb1vch9hcVZpsJTA7dY9FKfCnz6em5pDBpTh22ptLHQWP
 RIlDsCoPRoKbqdSskuONiecwTr8+w7Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX7y0cAqN0urvt
 TVOWUye7gxe3dNV1ovOrh6UWL2G0mZO1fYQCDRlztp9Et5Ai0F++fvMmh2fdhiqQNBTFjsnAKPE
 Yp6pHr3EgAqClH1ZWvtQ0dCVeDFREqV3fZ8DH9c8GTYDBgoYy/Ul7WvEMmVcChG8oXvfDipDW42
 hJf5AadZVzSbwWWfchJ5JAgr94EOS7XncPtaqHzTTntStG+zXy331pz0if5eLbpr9XRqIsWEN+R
 ifuqtwy03i8Wlgw8TD5pQFhPSwQDdCS4W3ZhKkscvriRhRoxE6MlZrDQEb6LWMNV2NhlEwuEYXz
 GkcgUG9FoIibKpDhaJMuf9y0rqCRblP/wPytFEjqbqVhgmBS2yoJAHMJI8Vzy5tfE4qEMYDo8Rn
 +gmIETLVtvduKncQTl3wayqpTVaa3z8cl6nlCeb3LDu9EbyzYAUjaBwYSghYSmmMIStB+PPqsgO
 FUNP71hCUbGDHn3vEGQ==
X-Proofpoint-ORIG-GUID: OmHYles5RcZNMwocJxXshjXnqBCrx7sl
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b21daba cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=dvWP00IZLZjrm0WsKW4A:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: OmHYles5RcZNMwocJxXshjXnqBCrx7sl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The SS PHY exit sequence tries to put the PHY into retention via the
TEST_POWERDOWN bit of SS_PHY_CTRL, but defines that bit as BIT(27). In
the DWC3 QSCRATCH SS_PHY_CTRL register TEST_POWERDOWN is bit 26 (see
the downstream phy-msm-ssusb driver for the same IP generation), so the
sequence pokes an unrelated bit and the PHY is never powered down.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index c7e726d00edc..c41c53828f51 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -46,7 +46,7 @@
 
 /* PHY_CTRL_REG */
 #define SSUSB_CTRL_REF_USE_PAD		BIT(28)
-#define SSUSB_CTRL_TEST_POWERDOWN	BIT(27)
+#define SSUSB_CTRL_TEST_POWERDOWN	BIT(26)
 #define SSUSB_CTRL_LANE0_PWR_PRESENT	BIT(24)
 #define SSUSB_CTRL_SS_PHY_EN		BIT(8)
 #define SSUSB_CTRL_SS_PHY_RESET		BIT(7)

-- 
2.47.3

