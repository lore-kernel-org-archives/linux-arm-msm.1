Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574213;
	b=vNdb0Cw7anX4rC8hg33LnEOKghz3Kc1GxHizrwRyRK0Rm+4JBp0qpvm0FkHQWcZFTs5d
	 31sNlIWyhA2mSwqcQ5HF6HQ6CClawPYqJTCfRiFViGHKbFYbOZ2M5VPiBMLqUNSWoSHH9
	 N8spsqKPCueNtnmVYMBnCoqx0QjbR/+cSLtsCosxV3Nqm7qv0lUklK6yz2eSPD5gLLX/b
	 K6WS3XYkhLS9sMI5KIdMizI2/4Oq4F8aCEsncZHuSebQ1tYed0Qlx57zs+9F1Z1k1gz1t
	 /okurnAvOIkTMm54FQdraEoJPKScvlSE4GFlXnGuZtdLkS1mD0WBDLyhh1sjRxABYLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Z/TKGuJsBx+9liNljl/t+BkEzga2Qa4w7kHlNtSWp6I=;
	b=YJTlP1PGD1kdR3KRAS2SGJmjSvdsoq5dGrv44ygn+UdJv2Jr10urmpH128o7I8TMn7UN
	 M9ECfVkWFvdV8koE/z72knwMhcewWXaAUWmHOlMuXSISPS8lAK1mhBD8TUfXTl2n1mszF
	 ugBT/hDj6qLnxWBfzmuPeaxFoboBomJ06KboTnpW5iGFWh1gp1qm80n/7wuOaBF1+bkCz
	 7PIMvPYqxW+28Avh1YjVpRXN4p8DeaS3ZbA1tNVH3f+Luxlq8RZnbq0iKJ4XTHrqDELuV
	 QjKA4KvExsUGEk7yvUd6XseLjUgeC5y+VFaSJWQ6lbjwAB6f3P1dMD4JSeJwZUDkFWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QeAyqgfW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SUc14Zjf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF70606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AF70606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QeAyqgfW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SUc14Zjf
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3awW41305089
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Z/TKGuJsBx+9liNljl/t+BkEzga2Qa4w7kHlNtSWp6I=; b=QeAyqgfW/gOZYIe0
	4QcX+GgC9OWtAbtvLGz3HglrLWtMOwWc7sJSS7aJDV5NKC0ZMeVHLL3bzpzJfstd
	/Og/mbSKb9Lw4CsF1pdzPVxkcxmPIpvJ/KOfsZOs9oytloCWLINuIbghCkQJZ73M
	EyV9GfWMY8d3ZabNM4NNCKS5PIavzVHHmFoiaDy6OAp1d1bmvrokjxdfZNWGLvGw
	ADbRUYkESNoR3l5DU0FIQfC2Tb61zmd788jae/frJ/9ErvrR3KPRtFa5DZhUeAaJ
	TwUouDH3XHI9VapGeUF3dU+YL31xhXwU4nzF/dVEMYMGIHDlmw0NjTKcpWlgM6VR
	6dQu5Q==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a147r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:12 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923f23c7782so32747516d6.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574212; x=1798179012; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z/TKGuJsBx+9liNljl/t+BkEzga2Qa4w7kHlNtSWp6I=;
        b=SUc14Zjf/6xki8Y4pDpH2Y3t9WcMlC0SNeHog3UqYKVt7V7b+YqS4SC0Iu6XepwaUA
         C6VopEurdQOOcG2ksW9Av7KXUGe6FvIDxw3ZiZkybQnshTzQSi7lO20nuzI8RaAYnE4p
         iarShsVs1t8V8quoxm+Ix64TkonG6nAKgOyRKLFIPXFtfU5K14F+87k/NNrJjdwyclTy
         PmQNRK36nPbI4+ixJwBjnd2JOGBJrAb+8Aw/Z5A8i1OxpX0AbelnRdMdAm+F3KhVxXjt
         BW6DYetRtaYRCMNgs1DFZK6EKUjzUtoAY5oo7Lkh24Q3BKrwRNGqngvSz1hG7tmljocF
         u3cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574212; x=1798179012;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z/TKGuJsBx+9liNljl/t+BkEzga2Qa4w7kHlNtSWp6I=;
        b=RUL+EKlloak2tJx4bvS0M2vWeRvKy9zrLxE/rrs6AR1gDp6TFQ9X7Urata2Jj6mVrS
         cDd0UMOb19Gh7MJePvA37rZJ2JIWMig8qF5+AOk07Pl7aBF0OxdRtGuXGk3klWBD+6Vq
         UIJrXMA4dhgDGruXCerEkDdkNnaPsJ2ex+YhgqyBSR3HhxOZLImPEBI2N+7yHZFDhd5Z
         kO41obHm1CzGaNbS1qSDvnUQNviI/0E7Vz65fTjl4lb1BcNl8NBt6lP4rQgfJBhq9BCF
         Hviy6rBM3JQfZIZDeXXemZIrhyxxXW9FEphsxVruIL3Xc1TUswScepz7xrp742A7j7wc
         cWow==
X-Gm-Message-State: AB4q+uH0vUVHwbNKoqtqpGOlsZxu4a/tT+fR4piUDN7RXfEQMvdX+1Ev
	HvUrZnHcEySXqOEgoBrXSQI4G21F/vV9ztWS+j1N5d4Wz07y+2EZOO9TRz1jlwDAKCMZC6cwdKi
	OgFLoR567JKkbzUfuOLC63q0dJ6HwPbNenxtxAvW5rIElCkUcwvjVEErZlpj5zoXqQHbQ
X-Gm-Gg: AZFdTZe85ntQIGZGpL1C+8om81mERz0c85579vmybXp5NRUmSMJc0ugSzwxp5QFJfU+
	+nWrTEn3LrreQkdvyUzHCEeFnBQ17A9m+7LMn6v8qcOgJ5e1IBYuBuaXbjvi1zLagpFPKYWORvB
	jyGY5rw7K+Zx5vXSFVomGR8CyIm6GIv+2MNvVBtulTV0LzZdi/YXFXqESX8s6LVOBhwuzN96H0A
	VDLlXGPuKuRxXh33l+QvpcS6WIf1VOkUk1vhZY55spGkoEBfyM4W8/cGEUQQrmnGL+Xuij8elVs
	ynhc5FF7uXRMazx2KNXTg9EK57K7QUzwLfdk8y3/JmtZuMf4ALGaIryTjJvbPBPLFuCJQeW8jGJ
	EgrbAy3QapSTj0u01e7Y0aciQfMDAZH/srCoIoWqhhPWNSHv5QcRuM2ZD8qhiIeuT3U/n+qDRgT
	rvAyJ5H57p5Px3NKAlYMlJsPUd0Sgb9W+Wp6eBbh1XKgC7J85mtn+PYdicxQ2UbqHRAxkPGeMR
X-Received: by 2002:a05:620a:a28b:10b0:93e:fa30:f1da with SMTP id af79cd13be357-94f12ba04admr601095985a.45.1797574211677;
        Thu, 17 Dec 2026 22:10:11 -0800 (PST)
X-Received: by 2002:a05:620a:a28b:10b0:93e:fa30:f1da with SMTP id af79cd13be357-94f12ba04admr601092585a.45.1797574211085;
        Thu, 17 Dec 2026 22:10:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:35 +0200
Subject: [PATCH v4 14/17] phy: qcom-ipq806x-usb: reset the MSM8974 SS PHY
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
Message-Id: <20261218-msm8974-usb3-v4-14-c57330e55b5e@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2508;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=QQMwhdZfvJGQe04MWKGV6WtWG9M3XViPKUlMRoFvwLU=;
 b=owEBbAGT/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4jWViHsLAyBASnjL39QXMvHZtNIV8mGW5tO
 eBF2TrCTeKJATIEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIwAKCRCLPIo+Aiko
 1U4iB/dE83sS00EqHs1cBDfHOuK54e3U6O5F18pr8GyOvkVheBSf3+eo6xEb3n3L+aaPjwIQ4RI
 Fbzo/rdLCe+9UWFZMo5tt+lKVBaiMy7X+6+DiNdHlK1qChUIaN2UiBhZK4jYIlTqhNaK4uHm715
 8yAKUMP/uFbWtAPh2BE9Tol2zmCqLY3vjB0lwyyE8OpCjXdJOYlRVCCZO1+EzA9k/oUu4WG96An
 SBJ/23QSzP5iAbHhzc67gSEmJBiifOWXW21/1M90mJSLgyfj9DsQC6+fhPVghXD+iBiUjH5vA4b
 Oogu7g3vZvinTgMiHcQ9nn1rt51esP/u55NGH04bT8bQZno=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24ce44 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=ey8lXQcqHXO8fs53NDQA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX2B8kh2WJB4zK
 7vhIA6O1+qDJDVYb2nyXxgyBNXGDtFDlbOKjp6HzPX7w1PCvv3NNYtZXTNTGidmT7jIzG9ZkbkG
 3m31qncJtTRXQ6xWQ7caxRKODA6lPxm0gjT77+NNP0rfVqJOqigKQhN9zyXJYh0CpTHTMtnJLyS
 CczzpwWEfXCOtyq6J8Bry/v69gpoSw5Fi8fWffvFxehVa3lk0fMUbg9b0lYvTxBNwkuT6FjXxv+
 1fc+BXHevypzx4evVwOJho6yXJqWhCqqnYxnXla8GLE5rBJoGnvhjfTxKhwLBkPLD6cH7nJ4jJd
 6uxezrfqOuK2pDoprY/WE0UJgpliuhlIHNdGxJgHDxKEv9qIsSV7JwNPhy7C6CTKKErLp92e25r
 dnH1+p4AQqSNdJTf+51mzBprh/3JiAgN7tBRfUHQIi+JV1y5zlgSse6lRcyVej4vjFlfkiWxSAe
 TvQXIcUzZzfoewNOlaw==
X-Proofpoint-ORIG-GUID: GL1GEYR3HhAuaNQJOrb9tR1rMEKfczHD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX99vt5apYqmSy
 ZKkCJZRzLBi8rYXvqqMPoGfdqL6U8ClAnEb6kqdzVa0Gm1ayhMukqZButYtIO9PxV0vZYuO/iyw
 7kpTnKA6tyLHxUiwqIPnFXvCm8kf8Rc=
X-Proofpoint-GUID: GL1GEYR3HhAuaNQJOrb9tR1rMEKfczHD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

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
index c8a6f6efe9bf..e4098e2a02d1 100644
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
@@ -129,6 +130,7 @@ struct usb_phy {
 	struct clk		*xo_clk;
 	struct clk		*ref_clk;
 	struct regulator_bulk_data *supplies;
+	struct reset_control	*reset;
 	u32			rx_eq;
 	u32			tx_deamp_3_5db;
 	u32			mpll;
@@ -387,6 +389,16 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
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
@@ -501,6 +513,11 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 err_phy_trans:
 	qcom_ipq806x_usb_ss_phy_exit(phy);
 
+	return ret;
+
+err_disable:
+	qcom_ipq806x_usb_phy_disable(phy_dwc3);
+
 	return ret;
 }
 
@@ -618,6 +635,12 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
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

