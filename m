Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361225;
	b=xnbljkBhzQs4VbCYV556OrejI66NOsh1I2u8ho5kZ0bNgu4usBgFCb6e+YvLZSG1e61P
	 eKf4mY2ga+W69R7ExN64QJcTKMKIiowiNDcdgbYkES0G5kZ9iTOyCa50fzFmHmbl/oEVS
	 zwH7HQBybkwZ2ugFqgw65feopktlmWMdWxZc45leiNeEm0U9BIHtmvd89AfJdURcBqlzU
	 cR/phE3ybU7kSOdjdkchSvP8ceG+dmacEGZg2ezL+oClcu1crnSY4CFIVHNsQH+yIZsdK
	 DBK/t34LccYAhJTGwYMjgng1CdOubFRMGuT1tedv+0ckFUnwP2yLYCF7WPyDVm3D8YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361225;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+fgIFsmZmOqLWf2KgzmAbiCZucZ3uFSwHvlW1qjQ55M=;
	b=usUzPjjM/i6UJrFhHHWFgH0bbv/Tfu1OmdZBbsGVziSu6xYwod08mDLOfWcNiILS/APa
	 fexCk+p6RYCZ+jsLGz0IK8eMJLgDO7qaEL0n2OW/TnT1kkx06pvxrp4/RVe9cq3zdRXTY
	 0Y4eMo8vxEnzJgVzuNlq+KYztzfPDXCyQ+SAIksl118bhPLEXb/US8U+R8gFdkqBadZH+
	 zwctGGznN9Bv/TscutkaNnmH2VkheAq15R15No0jy7zAmDL1QIYKEe0e5kEq1E2E/sAm9
	 y+OHCOxL+siJGhzK7mtj8n5lrq6fLNVqo/Bl/zorh4P1Rtk7Y66NWP9L0Xb5ryZcBDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MYcUNdG1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K7FQ1NhM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D68606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 08:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D68606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MYcUNdG1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K7FQ1NhM
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7vbwC3292352
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 08:47:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+fgIFsmZmOqLWf2KgzmAbiCZucZ3uFSwHvlW1qjQ55M=; b=MYcUNdG1jK5mgb3J
	T/GLr0iGc+CzjRpLPWevcGMstifMNrhaLUKHihIY/tIWEY6hm4igXLnx+f7G74P1
	8+coArabr5ZkKbmvVlBeslDKXmBN4rvHtWdLJGFcwOvBI0dFrmOJwbaLcxFk6Bzn
	AQOHNjSrjsB7kf0Bj94FNCFqJKOgFlqiR2pcct35lMLoA/DghgjEhBXzH47HfRln
	vQlqNIOtxm4+1W4tw41Bcz3YsfUDUn4mSgZOCbzNjQCkCcpbP5YwQsbTrcG4MzCG
	6eIdrwicV5a3kQuXyTMu/EI4FUYv3G7C7/lxUQfZryDxCxj8u5UyG3hlkz2cd/HC
	Ymzhsg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7j5kp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 08:47:04 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9538d0fc59aso932604985a.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 00:47:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798361223; x=1798966023; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+fgIFsmZmOqLWf2KgzmAbiCZucZ3uFSwHvlW1qjQ55M=;
        b=K7FQ1NhMYzn3Q0qvYXTllXvPYqURDBpkteWoqewZ85tPk8mXlC7gY24wlO4UvUJK5H
         TyCjxxYXHHvCEYGdWwaXa1Io4PkqNhkSnPDjYHHaAfBV97LhpuX25N6xSjplqx25XXuq
         kdxkQkYMZKXLOFJFFwVatdDBh4CjaWivjMJ0F+rExaMh+ZED2xD00ihjx2h0aNlkpeLG
         Aa/5IPkZdBVqfiQ8JCsTWmJ4RcXLoRe8nZ4/CDk4DwPEhoX1gxKWIoud3IskCTgMs9Mg
         i1RLlBq82SVd2hj2uP5CXy7wPF1PD5J4xns7aqAlcPStf1ZiPvsosAr1Jyc/C2axtoHD
         nCGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361223; x=1798966023;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+fgIFsmZmOqLWf2KgzmAbiCZucZ3uFSwHvlW1qjQ55M=;
        b=HYeVkADYMG+BX6vOcuxgmEMl7cFHqflqkp53dRF/PjvPdQRfBlp4BnK/o+g2fdsR3O
         Od8/Ol4eUr30q4Nvd0iGQlTwde/3L65A3v/Y6uIDfmENaKrrulms05Npn1gkL7zM3yCs
         Ohwa3BI3ZDEy2mk+Xq5r+HPI3ZvDQokybo/VtVISI8Q1PWecWWAHR1MKzkEZrZyKMHFh
         t9vRk/GzpZPLPpt/U/VaR4Maq0ilU6+11VlwzN9d0yMZj+sQ5Y2ZGl8TGhstBjyC0HSM
         NJi78bpH4ywLelmMRVfmMX5in2KbgHGx6QFa/Vu72Uxo9QvS3N4A97hA5KDFfT2yc7dp
         UZ/Q==
X-Gm-Message-State: AB4q+uFmfrUo75LerQr6m4X5qjIIspd1SdW53LtxVXh3cvjmUVKcG1BD
	uAkf/lcDGGdcTZ3UkcL+GU57gsqcsHBPkwRoqVp5FB4BUAi5YS9G0tol3gRQEzsFQSaPJ7fU3Bn
	+ctrcGQ+XmoJBiz4dCb6N0R1zphj1ZHZq7tIgDuGy+7DgK6rEL5N8Fpp5GSdz8sKSAGoS
X-Gm-Gg: AZFdTZeN54A5WJPl64GyJpZ7viv6hWH5DI2mklmv/JufInGxzyMVPbv5/Y9OL3tk429
	FZb3GfwgfYyUqBHBcrslniX1OdgGdvKN9Qi5YpNoIzKSd9foN/HIN9RGHYuw/PY6NBo+iUsoOL5
	IASI0oCY3ry/G5si2Ae6iJITm5RNMx4c2++KXOL1UP2I363AQEvWubB7NJEYvZUjLw42Q4zeJSw
	+nnMMhmBi/DtDQkUzENrae+s45uFMKczjosQT1IO6wtXf6mHFho9bzAdGvk94G0WD6TYV/sJeSN
	m3cOAfC/nTzvuwOi6U66h+jGsgujRPgoBvK6QIhmd029RqKfknSLecX3iBfKKGNxKxVj998PPJg
	fM29xSIhcIj0ftwWVADEEf+jg/pt4g6OqBwNsZsnYYpsUVeS9cDK4pb/B0RFi2+DI3XvGGAEwrf
	WCm5kFFvH5dvBdeJGkDbkYXute19Ik/McyUOEzbiWNwNBqKXtoBH73FtwGTR1fhln5jDF1fCCS
X-Received: by 2002:a05:620a:c42:b0:94e:5529:5eea with SMTP id af79cd13be357-9562bf08157mr2927378885a.58.1798361223488;
        Sun, 27 Dec 2026 00:47:03 -0800 (PST)
X-Received: by 2002:a05:620a:c42:b0:94e:5529:5eea with SMTP id af79cd13be357-9562bf08157mr2927377485a.58.1798361223084;
        Sun, 27 Dec 2026 00:47:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm17072521fa.25.2026.12.27.00.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:47:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:42:35 +0200
Subject: [PATCH 5/5] arm64: dts: qcom: sdm845-db845c-navigation-mezzanine:
 Describe the IMU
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
Message-Id: <20261227-sdm845-imu-clk-v1-5-13d6b5290782@oss.qualcomm.com>
References: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Mike Turquette <mturquette@linaro.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1525;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=t6lX+bIVeaKJflx8MaP2ndH5TmGqbSdsuvFwa8NzaUw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMNBvTqrkUIVXNCSBkEDL0MQ5xi73sQsllPH+p
 sUhD3LPnxCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDQbwAKCRCLPIo+Aiko
 1WWWB/9ecyvGUay6+ZkFP5PE9aaiTyAqmlqLc2N+bFLvKlRs52kPcLkKfScviOhLt+TSPSWUr3Z
 Tpbxf/WbzBzejXMyGX3hd1EglzOQnLMAz/pqp1ApAujoL+zFV31uosD1NJSb6lKqImTQutw3VN0
 XH1FPvvEPtXvER7ayD+o8Fw2jwAZ2WcOxWC9nS6oHrn20d9EwGPcETnyt+NSo7P6Kj8pOSXJ4o8
 ab1jJB2kYikEkG5IzVLAP6EnVWb6lbm6Frb4x38tg+hgwfpFozSGr2ODv4axKWcMhbRWIMlcR8E
 8+vPjApyhMZHfJuaTOAdULNAPdZDRbX1FiNJYnGJulfUyxfT
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: bDibu7QBbKfeEncVZVnsZxXoQYgUxrVN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfXwXkJ6xpUwjzU
 29qafjuJojD8rBgrwpo8UCYc0qS3q8+KNFTIWArvZJXLAa7fas4BuvoAIEOSWAuu33WfxsyG5L6
 pa+S59x7M5ea/L9O+sC/p+C0X+Z6UCAg72EA84ali77NzolTp+b2hHv6yep7CYJMn1LOU0OODsT
 Q6/AOB5Gd52L8XNyEfpfa/7VJJ1cYmc1Cpewn6lAPs59d7LSVV84nM1N2HZ6ZnuDhlWQZHZAvvc
 v67nWPNJ0693HCVGRmrCANlSEzTGqJVqb+3Huw9oDuFQCRLWztv9ZZcqLugkwcBdftk6PK1eviD
 CJQUvvd2bMDJKE5rFV+dUsrezdW2QEbe43o/aaLpB/KvPa4VKCrz9jE7bLRU5+dj128OtP2ZPrR
 gm2NZ/zaQbahtiDtXYXvieA2/7tNMNjo6lV+1zlgAcAYmqWgYGL3MxwhDeaqJy3Zyv+ed5N2+fL
 CYnGSRmM+cwvTn7lWuw==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b30d088 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=9CCvu4nUjUr5VqY3dH0A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: bDibu7QBbKfeEncVZVnsZxXoQYgUxrVN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfXyIorHcQdVcAu
 DVxqG57pos9nAYNoTV9bTLDgslltZyvbXkLOMn3JWHINW+7ze3pA+HsVzbCHb5KhonVvM4iKNi2
 g09iWsH8OLKDdcQjxRTCiWjKAuGFmp4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270034

The navigation mezzanine carries an ICM-42688 IMU, which is not
described and so stays unused. It is connected to the low-speed
expansion SPI (QUP SE2, chip select 0), with INT1 wired to GPIO10.

Describe it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../qcom/sdm845-db845c-navigation-mezzanine.dtso   | 27 ++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso b/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
index ca47ea5d91ed..80ecfcaf85c7 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
+++ b/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
@@ -8,6 +8,7 @@
 
 #include <dt-bindings/clock/qcom,camcc-sdm845.h>
 #include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
 
 &camss {
 	vdda-phy-supply = <&vreg_l1a_0p875>;
@@ -80,3 +81,29 @@ imu {
 		status = "disabled";
 	};
 };
+
+&spi2 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	imu@0 {
+		compatible = "invensense,icm42688";
+		reg = <0>;
+		spi-max-frequency = <10000000>;
+
+		interrupts-extended = <&tlmm 10 IRQ_TYPE_EDGE_FALLING>;
+		interrupt-names = "INT1";
+
+		pinctrl-0 = <&imu_int_default>;
+		pinctrl-names = "default";
+	};
+};
+
+&tlmm {
+	imu_int_default: imu-int-default-state {
+		pins = "gpio10";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+};

-- 
2.47.3

