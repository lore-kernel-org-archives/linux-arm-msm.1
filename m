Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354903;
	b=lIe2r2oPryTok5TTKrxAG8aPEWfHe1XJe99ce1L+QjidCfD46StQsCchkKj7zgZW7oVn
	 wBami7vpx8DUgEDoJKgUgighSdLhNIHkrb0DDkC6A/3zna1fOcfQyH3KJ21QQhX8yq4Hj
	 q2vqRfvJFPbAHKAJ9xkVkKHBNdt6PQu24yHMN/9QyR7kHJh9TV1d4oV6rgt35uel2A+mq
	 /+DTqQ/XgWN1KIxIQPNLdjF+Z7SunhvEpeCy3Q/R1/uyIGL2gLfsG2451N5JtWeELtyaN
	 VPBIAzErQPv21w88ne1we2N7QXEeQX+IZBIuCn7S3FYjrpkufjsDp8Lnv4jA8ZGCHGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354903;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=;
	b=0Cnpf+PENmXTTgQKjyCXUPPuiUyR3/WN4NaDab7fH/jpVF7u2RYU0JpVpcB2gZcpiLXt
	 QoHjLm0JrqdJmyQppVcj6M9Xu4meopQ4k5AvnvKGSP9VxXAekAzr7o5NWsHks6mudmSvj
	 wvf4w2u7y3w4zT8VfcIOvmvH10YV42LKpjJPkZepYgIlHlRkqCjwAOEJWf+ayXVXqS8dq
	 xH2PAzs58mKCkuQd4I1BJSx06ALEXlZl7qvQefSKfPrY4UEhGqhiFdOj5+rJgPMbOhxSC
	 9bFlxu6W9EWv/cA6Qti/JO/sTjvsZTOr01oY57C9Zgny/bOoAN/qweMGUFze4CTXJFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ql9uGtSd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tm0muw1M;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B263606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B263606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ql9uGtSd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tm0muw1M
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGw83B888896
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=; b=Ql9uGtSdQs6UXCoO
	WxPaut5A8qY3J4AffKPjeVFUxSqV9NqmKlvbArSztkc5AjjeT0+kFIxAAeL+jwwS
	Z3BjeUBnwS3TLOgYpbkQlOBbLV7OSp50g5eM1y1+0/ckA/g/1xZVnfDX5qgpoiL9
	cFIWyGH8omOgUh6gAxZ9tkE8mNISmXnOmsf+hxEqkGWo9YDZoO4S/xr811kDOZ9y
	5sEYLpQLpqwMz4yRId+eJ92KbltWf8rckBEPlbnT90qIGgm21E2er1zu7JAvuVJ+
	zVjnhB0L3D7DTb4DnHagblqHr/Q762aqikGXBb32Tm1qXNMsqWGZ7RNNm06Qsjqp
	EI8flg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m48aye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:01 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d57f6ea49bso163057137.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:15:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354900; x=1797959700; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=;
        b=Tm0muw1MiWXwfB5w/9j8jlW/fWM90uaZXdeFAJ74DdE/5ZWR7idiiTH2RGPlb3UbQc
         BVK3/zVyQLtYkXruzLzpjRJFQvt4C2e2Ahz7ZBTiKpxKJ77EFY1bELOgPc1rY54YbBeq
         06CrDzgRqGeEBbVjrdGV/vI5yBjC+zS47y7tsE2+uM37snFrNDLt1j5REU0KT/HmAwmX
         PM1RWL2AMb3wbbvitkcBvNnIvmpTxGZwnGoM8O74KxGiMemwnvhPV7Q++Od5lB6YYs0w
         WkS/VBw3rfhhvvQwqA9IFP9QJ7wRmqiL7n7o67OcJeqai89khSLb68w69l5NtUlNsLTX
         4ILA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354900; x=1797959700;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=;
        b=25nJk7EpClhzZaX2A/rVa7fdYpNWntGXy5DJuRaGGZknz+j+isasYuhbNd7H6PGWex
         zJl1lFrq5oRwYDR50bA1vbJl0p+JahF3trplnYW0mjTndE3MzrOZvaDubh7SQcWDdnL+
         vbviyZmCEhFp5zdyEWxDxq/Ez3IkC6fVEMfRQRVsjAjqfinP2jb7dIioTPH2s+sU8uni
         2zU5BX9kTahssUCl9ghro7IjDQ7LRyYC6qG50PHzEMhIU0kGZz/gmh1N7glcBbNZsWEq
         dgjUBkS3Mw+R1zOiTR3JoGp148QLhijk+HgMq3KMHlR6U0ay9gr2nL+guk6G0lFYUsBK
         8ZYQ==
X-Gm-Message-State: AB4q+uHFKlvIzL8ZChebBM43BObiMI/Z2xBRZ4Toh2w0Cudx660Ue5v8
	S9x7YQaquUROb0Q+8Mt+bT81W6E+56lKR+NRrYBq9i5hg/uBU3Q8jYJUTgjoh271d9S98+WNtAI
	3IKhd2ASHzPdbIuoDc+I1OSHYSBoGrsXfFga64m/yPmULs9PNYjmRZELxs0Q0Atge2+HU
X-Gm-Gg: AZFdTZcy0yeHknIdwFpR4+p+GKIgckPPqtFLFMunI0pz09Rio62BdyR6sUHNfQsrcOv
	pK29jPmPcf9AZEhm55xSytVVzcasTUTX8zeZE8WWY3m1gd8XpZYI/JHY6ZjkoQLHS9rUlb4CEHS
	M7wHhNgeSLmQqBv/8WwJ9ZzWe8DY47vmBWkCB24vVC2nYBj03Z7YzXuDf7GXpuUhy9VQ8pc4vnU
	FKoRKp8LXJAIZ8t+mjtniOaY7xE6+uXVLew6G6I1fASFlc9NTlkJwjckpHboeo2yCkD/lO/lVPa
	PlsoUFLUWue6I2pd0ZWgXJG1Pic/2Umt7trWxlx6sUezZQ9S40TsDPt+3BugbflTHTjlbPUkEI2
	XEEGPy50Go4QlvyKO/pUFRdL6OATqWXJKa0p4YsAemWViUg4zcU6hkQsyU0n4o7abddB1zTwWcp
	+Z8y/y6qYtBFA1klGw8O/HUecXLQNes8VbCQP2ueWHX0bX9Gy0mZOjsv5KqA8Majoc+UFEUYYc
X-Received: by 2002:a05:6102:548b:b0:7db:8ea7:8ef5 with SMTP id ada2fe7eead31-7dbd03b31f2mr45890137.37.1797354900209;
        Tue, 15 Dec 2026 09:15:00 -0800 (PST)
X-Received: by 2002:a05:6102:548b:b0:7db:8ea7:8ef5 with SMTP id ada2fe7eead31-7dbd03b31f2mr45879137.37.1797354899739;
        Tue, 15 Dec 2026 09:14:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:14:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:42 +0200
Subject: [PATCH v2 04/14] phy: qcom-ipq806x-usb: power down the SS PHY on
 exit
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
Message-Id: <20261215-msm8974-usb3-v2-4-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1580;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qeLFgPEL/ptmbNm6lI5mYgvKYDo1jdMqKGE4RnwR9Iw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWEt4wVmTu6IZ/DUJaDEFtqoacLBCL+YCRdq
 SE4AUSfuc+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1hAAKCRCLPIo+Aiko
 1V5XCACBUwjyk+xhN3z7PdzlKed+8uh3yLZq48MyrvgkQMhQgW3O2XqRp0ybuFtkpvykit9G909
 pxlQobcb5qsB0wVTjfJks7b/D6OtYpaPgmjYmPZnWH8Wi6Ci7xyanF6Wc21eZ9gzpX3O2KZFd/v
 Fm50eI22XYSyNAzjGFxU0h3U4qDarnou/tWa+IX+KV4J+oKtMsC/icMaB4lteLtOi08Q/UOevQA
 YNW/cwO/4iiXnYGHWcEtN9OylfYVwiBZawZyXnvGMkwwTVuICLiY9icScbbAwCVQyJy8i9rTB4i
 YAVAeU8ahN0iwqLXG11dhLc6zf4iV8VUQVr7gPxHB1glLZQL
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX4fxXtWYGyh8I
 GTHP1buvELy/ns0Vjw9qHvAl5ZCraJD17mGtCyL8nkJt7eMItQIkWcea99WxccSmtIbY0vjJ3bc
 sHdPSepdkXRfedhJb9y3PbRrcoiNjgc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX2TrMIWlgQbF/
 8zv3QdVshCIwKs719xfeuajsP5GYtfuTbsOq+SMdM8EK6Wx5zDjEJulHc1Dhqhi7AT06WAY/mQs
 wn8UaxXRsMJCNBT2D+ReL7/Ha+eOg41FmoRgTAbFVt7YoQETNEdKoPuAlEH/W8RIogP7IHCU4N1
 35fRLvFxKNHp0HBkBlBwEpnasjUOOKivM2+SnP48kkVdQ69Z/1dNz7whHiLg4UStqFAE2ks9rN3
 KzJT+SXbYFpBcM8mQz2QyK2TAcuGtr9xaYAOsHsLtlQ0RtPeFt8zZJs3QzRd8C9yJ67sFUYIvL2
 VKWdW7Pkug7xQSUAArZFqIhLVJisDQsYHg7Ae99lqT01vTFQFs7JD+BqdSBrafZsgpvghSIBYNN
 bjGT/Zk1chkaM1iM2dUSPNVvWGlBgY5b++pNsMgELzndE/RvXAzVw5DmCFL3GyFmduzJS4C/X3w
 aFccFSTjtKlBFbU8F0A==
X-Proofpoint-ORIG-GUID: NajNF0uTcaW6Z0yL-2TkPWeggsgxDztE
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b217595 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=uRVicNtDF_YUCSExWqoA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: NajNF0uTcaW6Z0yL-2TkPWeggsgxDztE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068

The SS PHY exit sequence is meant to put the PHY into retention by
setting TEST_POWERDOWN in SS_PHY_CTRL, but it clears the bit instead,
leaving the PHY powered.

Set the bit on exit, as intended, and clear it again on init, so that
the PHY comes out of retention when it is initialized again.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index c41c53828f51..d708f06d3a10 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -316,6 +316,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 
 	/* reset phy */
 	data = readl(phy_dwc3->base + SSUSB_PHY_CTRL_REG);
+	data &= ~SSUSB_CTRL_TEST_POWERDOWN;
 	writel(data | SSUSB_CTRL_SS_PHY_RESET,
 	       phy_dwc3->base + SSUSB_PHY_CTRL_REG);
 	usleep_range(2000, 2200);
@@ -443,7 +444,8 @@ static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
 			       SSUSB_CTRL_REF_USE_PAD, 0x0);
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
-			       SSUSB_CTRL_TEST_POWERDOWN, 0x0);
+			       SSUSB_CTRL_TEST_POWERDOWN,
+			       SSUSB_CTRL_TEST_POWERDOWN);
 
 	clk_disable_unprepare(phy_dwc3->ref_clk);
 	clk_disable_unprepare(phy_dwc3->xo_clk);

-- 
2.47.3

