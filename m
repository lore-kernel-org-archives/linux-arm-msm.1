Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155192;
	b=ozMAa4zOLaKzgRKU2tMj8kvuccZR95keFU3WymW9vi/BjdjlrpSfEqrk8pjEWy0Pk0gb
	 dk3pneaJoEt1H24EkQDdWOWxe8V26Vof1CD6D54s2mK6nApWkfnF8AV2vXbAAOcJ3bLVx
	 o8BRL27F2XfkJAVMr6r7WpwkxqUCyw5NieL8YcvOVbvTLw1JFnMsTg7sNAI77zO8tmzUe
	 CpvlmOOGvIJcqCnT9zNmqKkddh5lHO0kUry5sxuAELZfR10A2c2Eve5tzOIK7LlWT+Crt
	 JWW5kR0dDCFX5pAsFpG0WeJQTUbZOM4jX+8mMW2uHlAQKUBH7LXKAzrHwq56lqAfy9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155192;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MyfWCuLtRgqWKmFUv6tVoOXIwpxvSyCWbZAdteRmOK0=;
	b=UQP0zJJUxaSAHko2wJxHBqfW2EQbq0cxJxu2O/2dR8Rc6HcK4sd0iOqRRS0PXBgEI1ko
	 tM0Vk1b4lcehpblbFauBSaanAs0GkAxHihbTozGeJDOrKL7O5pB8PKOVEi1mmA0Y4nIlt
	 Swv7y42zYuDRoVAe49VemwPPJSKVosIxIs1dNaE4FT8EYuqQWmUSGtcVEdPqVFTiTZJGm
	 BULP/gVK1UtoZGSrP8XbJ+opi0w7iMUVEUcISdUf+dmh+DTFWqObRxWSCwsPZ/QgXh8gy
	 aiztnsC9WULuwufFdbT/v+tpIfOwSzVkY5M2phlW++Zli9++oS1PcVGAEaToAVaQmpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ul/1iFPU";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HiSeVb+a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683EE606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 19:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 683EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ul/1iFPU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HiSeVb+a
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1JeopI3566449
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 19:59:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MyfWCuLtRgqWKmFUv6tVoOXIwpxvSyCWbZAdteRmOK0=; b=Ul/1iFPUi8AyNahK
	Ln/1Fk9QzO/kE8G9wjGqgr/uhZM1ZvqZ1WotQ40Q/0D7yEqKxFILN7TIgE/g8Jp5
	TosUyogmjZ3O2nAmvVi9rnXp2bpU00vD3gs06ckGZdRAsYr+ML89XttJFLX14ksj
	SetVjXz4TFFhq711o2kanMtuKC7ASEelrW7tDLSfLJA5u2M9MKIKNOBpmsetosOw
	vUO7P/bV8QsuB/YX7z9zUmFdMa3fYShTfjxbwrLR35Ci3qduJzk/FalkEgOBBxGH
	Zmvecn/0LMz3pXzd6uBhYUh9hvsHu6HBXCmTotbUkYISFEYu/VMWMRkgZoKgUH1b
	/RsBkQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4ky82hn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 19:59:51 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386b8624cf7so7981659eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 11:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796155190; x=1796759990; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MyfWCuLtRgqWKmFUv6tVoOXIwpxvSyCWbZAdteRmOK0=;
        b=HiSeVb+aJWhjw0ow8Ecbykp9iL8etuzgrinrwn9xdLC6wQbMAi8UCNLjFgto5e0T/J
         O/k9696QGL6T/xo2Ulp19XMC6wBxausHg4nN1H13PSGA7xHSTJc63XUHT3dL4BHT4nZI
         +DphuATyAZbKgqstBNXMi+5e4HXtO4UmHLlaBJuiEAuLHfpNBZk6J48lUmcUYrsP8EqM
         bSOGjKOqTmmc3U/IWO4fQlZ1Yh8Si2nikJduwpLsjR3zbdzEZuOD/q3YFvKC0xLil2vx
         AAZyE+yM2X1FyKayzG9oYPxnEcltWwxWC4MgzYA6TJftBOCeXwTRxY3AUoF3E23vxuna
         cfEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155190; x=1796759990;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MyfWCuLtRgqWKmFUv6tVoOXIwpxvSyCWbZAdteRmOK0=;
        b=wnMT23F8g7m410wXgNqFaBcF4764fk3hJ2rJLm5DejF5iuJzcTB/2VtJpCnxscovNe
         ANbAd0F0Elw0HXDdrhGBCwX3eByZLVjEqu9VbNNkn/i9ZSWMJwIsloJ+0dD/QEk6Swkk
         FuIyPfMH5QLJWT1yvldVTD5y8mUkxs9QZxmjVoni+9VBFK9K/ifZme6sUgcBkZyT9lT+
         MAKORx0uw8bv4iuoA6Su4cjC5QZM4Ac90G37pSxG+lmwZrmnjBIUaVsqKlNqaAWDEQEl
         zBYzqkpPoiOf91IwORYveARiyvSke9SE3hbW9o75g8DnXae1iiO/F9BjbLXvRBqjZxMY
         q0Hg==
X-Gm-Message-State: APuU4Z9XZ/OIaoYLUKaLtN0JzHgGCoUCcUeIedHDu+nAInLAWFlLE9NX
	gXJ+s1XFGVOljmkkJcXabV1+4iDd8qPGlXq8ij59EX/ztm2KUTSjvCtizkiyp0lA1RBMzShXHyC
	B9ARC+5CfLcQpn5uSTqEfqFw1Bh/FBQTRWQDOGbw9p9g/6ZLpmR5hMBkcHdUa2OEvmf6N
X-Gm-Gg: AZFdTZesiJfTpHODY2rHpyUsQJZJnfYqHcopHCIBaPDbp+YkX6BDwkLJnRxUNAcoGvv
	9Fsh0TIzbhKvxU+U9bbeDX+FnDH3JgkYCfZ8VqXQCrIcQ0ePshwfWqMaUwcFms7RBs4FIlrdTPF
	x/+/1ddJHocDovldaaISenROfavTNbUuLIIX7hV6Mnz0C0O9UO/m7oanCWbrb7YEMxXtnGGfGU0
	LpMZ26nc7IbgvlKIYnDKWOQcbqjflJaVLQqxHdUXX3+OKAF2xdkJKK+Imh1HR3PC7qXyfmNivcO
	umVCL6At+I6YJk1EWoROY/yh94AsvSUhhYXg9tsQNzQCO7szgg6xUtCU9LAue/Zi7K/z1lTFYOw
	FrdzicDIs2Bo+N0K8Txym7Z6n9Y75PJKyE7pzXBM3HcDXan6I3gruPi8ZN76GSagqRpnD/soM/i
	euF1o=
X-Received: by 2002:a05:693c:87d3:20b0:382:8358:9e03 with SMTP id 5a478bee46e88-3856ef457c4mr41003598eec.17.1796155189479;
        Tue, 01 Dec 2026 11:59:49 -0800 (PST)
X-Received: by 2002:a05:693c:87d3:20b0:382:8358:9e03 with SMTP id 5a478bee46e88-3856ef457c4mr41003575eec.17.1796155188928;
        Tue, 01 Dec 2026 11:59:48 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm47473879eec.4.2026.12.01.11.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:59:48 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 01:29:12 +0530
Subject: [PATCH v2 2/5] phy: qcom: sgmii-eth: rename QMP v5 initialization
 functions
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
Message-Id: <20261202-nord_ethernet_serdes-v2-2-95bb41a719c7@oss.qualcomm.com>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
In-Reply-To: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796155176; l=2103;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=s1Md/hs09KvlOqZ+oJrsA+w+yMpd7Ev94i3yw7llyWI=;
 b=OJwLQHfOLWkx9rXjRS5AMGAMKhjO0VqNuQ/5kmg1QarY7UziIEXVi1oE+Yc8alA3zS7TluhVg
 VxTr2vrpq0TDE6KYP7iN7Yz516oR/6POfWQEZGn8TXBTljfCdgc+Gm/
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0f2737 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=zZWccB1oIlK9ZdiQghMA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX70W+nweTG3Dy
 B3+/6xBdtbXwS5RUY5BW9h1vWuJcC8uazASU90/eonqLjsEbfUVksaHLvEUOKleLLS1fb2ZPP9J
 OhzONdE9oOKJ7I34ygKlsKtfon2Xi1o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX2XML55islYem
 bj+Ho5aw4t0XCrFrWZi2OdEmlW1Jm/JfJq0eRuvkedhzEjzQrb3Nw5RsXumbhh+/ZLTUH1rsSaQ
 2zuYMmcgkSd8kivF/EpAO5ibvHkkLnmE2iZueItUqDDSzPi/yUHdNLsWCL7ytOvh22E7trfpHpS
 u75zrfh2PHHHOS+QFE2LMI0qoBVLPJV/CjD5mqoijWekUXy5F2LZZ6QtVnhdXxKdqMJPWInjdQ2
 C+xi3DUZTu/Uva0shYNQAvwcM/beC5azA9eYs64gIbO6aer4iviRqPYBd+feKt+b6drDwN2bwtG
 zRYixJKlBSXjTxHK6fi0b9vjg1UTQ4C2Or+r3FIJuTEdE8UKhgdVgJo9/15VKoLyFI3Udiyn2u3
 CZuYajrcpgcK+2VWPCJ0LeTFy0Z73azQLo+OQBf+KyQVozcKgjjiYmjbPkQA61Pz+lDayVxMCjk
 4nVeHv3MrYP16fEKyew==
X-Proofpoint-ORIG-GUID: T8kF063f5zIPKN8vQJBnjguXUZsKStD_
X-Proofpoint-GUID: T8kF063f5zIPKN8vQJBnjguXUZsKStD_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010079

The existing 1G and 2.5G initialization sequences program QMP v5 registers.
Add the v5 generation to their names before introducing the QMP v7
sequence. Update their call sites without changing register programming
or mode selection.

No functional change intended. This is purely a cosmetic change to
prepare for the addition of v7 initialization functions.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
index 04fc3e80b496..196e9f057387 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
@@ -41,7 +41,7 @@ struct qcom_dwmac_sgmii_phy_data {
 	phy_interface_t interface;
 };
 
-static void qcom_dwmac_sgmii_phy_init_1g(struct regmap *regmap)
+static void qcom_dwmac_sgmii_phy_init_v5_1g(struct regmap *regmap)
 {
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_POWER_DOWN_CONTROL, 0x01);
@@ -129,7 +129,7 @@ static void qcom_dwmac_sgmii_phy_init_1g(struct regmap *regmap)
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_PHY_START, 0x01);
 }
 
-static void qcom_dwmac_sgmii_phy_init_2p5g(struct regmap *regmap)
+static void qcom_dwmac_sgmii_phy_init_v5_2p5g(struct regmap *regmap)
 {
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_POWER_DOWN_CONTROL, 0x01);
@@ -236,11 +236,11 @@ static int qcom_dwmac_sgmii_phy_calibrate(struct phy *phy)
 	case PHY_INTERFACE_MODE_SGMII:
 	case PHY_INTERFACE_MODE_1000BASEX:
 		/* 1.25Gbps mode */
-		qcom_dwmac_sgmii_phy_init_1g(data->regmap);
+		qcom_dwmac_sgmii_phy_init_v5_1g(data->regmap);
 		break;
 	case PHY_INTERFACE_MODE_2500BASEX:
 		/* 3.125Gbps mode */
-		qcom_dwmac_sgmii_phy_init_2p5g(data->regmap);
+		qcom_dwmac_sgmii_phy_init_v5_2p5g(data->regmap);
 		break;
 	default:
 		return -EINVAL;

-- 
2.34.1

