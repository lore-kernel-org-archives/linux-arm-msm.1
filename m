Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910052;
	b=Kxd2ZWsjI1CTugd6TU0LU8DIAJvk+1d0Qf/Nf6/6r6MxtyXpuRT8RPnFIc8Lyod5NgXL
	 IVVxL+KwT5r1+Bjh3UxRIFlTANUZjTaO/bb+1gWylEpVPYhgmcG44A9gRQdfUUT3j7b2R
	 AgjV9iDW02L0aZ0hYy+Q2C+Wccy7jk3PuovQuIY5QlbmtT0O+tiAlZ3DRtk1YTjc8OzQM
	 LQRkDkavXZIIEs3nWFM3ZKPmG9DZz+WnB/i5sT9+najQD6CqcnAc9sXIwTdE0HYqie5SL
	 hxsDFCUErd4uiJoPwEBnpavktf3Vr8sd6vAqnW1cZhnbOHho6v8fGikaYE+tRHpE5nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910052;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y0AcmW9vGAj/kV0QCs2K3qP5wAVpMyW+sRs96LegKQ0=;
	b=ek1klJfxN2SEes44+JQanGEWLeoHWm5t5JVyYEVFgkd2ym4XE2oWypoYINJrSLgsTlIp
	 GIqa7gdanEfuZUAsbgsPON/Wihk/TvNad9OIc9/cwVIijxVYEK3p4iYYUDIIsxxUe5Q0f
	 IOojLEmIwAsRI6uF6oM3jJtu6vp96cGJ0bVb4hiE0T+LgjOMla8OuX7Dcl0EQsw02OCIa
	 3LnEh54rdx4LaI+cLlm+Y4v3OF9EAXDlI9Q2QpHQpgWQFom4cWrK4evTqQIu7Uxmy0YzA
	 MKG9wTBsgb292NzDR9iuhswWdL9yqN99fm0o0mWzGpZ65L82FDXwAZoar0y5ErOfe4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MnNxUuiG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VX5913bp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330F2606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 330F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MnNxUuiG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VX5913bp
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABiAw34012926
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:40:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y0AcmW9vGAj/kV0QCs2K3qP5wAVpMyW+sRs96LegKQ0=; b=MnNxUuiGvs7tOWoo
	sc38gvVKBNg1HVyGwtuwiy3I//RN+EVcRVLpyniO92bSxu2uDCGYhc7l4J6SBG5k
	jIqFn93wxBZoVzPi1wfBwB1sbkq8qOYfJo8MxcQd7MsM9WG4q75MiHWjBzVUb0ux
	nKT+c3LkaIK6UImbJ8PjFSsjr80vVuDthXjfQw+fkN5fl3ywOwoA0oTO2c7yH8tm
	8zhTl24GqK1msAWyou+RqOiZQHzOwyiobZCS5vCvsqir4WWhEhqWpCBnapt7KMWw
	x26ssZdgj5WIeXAPcfBUlPfEyej57kKKmzqVW3VJsp25e8qzO0WTtOp2XFWeo/7L
	jdP9Ww==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje9mgd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:40:51 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1e7e3d078so8025265ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796910050; x=1797514850; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y0AcmW9vGAj/kV0QCs2K3qP5wAVpMyW+sRs96LegKQ0=;
        b=VX5913bpVtRcxFxyPeQp5Qcjk1zlzLETM01uxjsZdKAn03y7AYcNkkHkra+QkEvUjH
         Jh/JaWkG1Uu3t1qeNWzkDpnXjAe2XVHMExk/z4sF2VcGYqvwJbtg0KjK7QYOlDvtzqRh
         9R2Z2Xkh3kZvWzCpU4m9SVkPTW3HQYOxctb8Bpw6GppjAiajUAVTm/SkEBjT1G3WN5Ry
         Oez9jI8Z/SwgEDoQF8XGTkd48AxS8gicjTtZX6FCPw7KwvChJAMYJdkaShdqxXmBAO37
         JCwwQDP1+WvXpd8nV1dBSD3zvnwMvqIx54gCuIDylizHxiljbJzIahGzhFMUJBPR2mkP
         ON4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910050; x=1797514850;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y0AcmW9vGAj/kV0QCs2K3qP5wAVpMyW+sRs96LegKQ0=;
        b=kxmxgzt/BCFlgWCDgJe26/gVHPKYsXTpDJUopfwREDp/Lm7gStN2y46SA6EyniPra0
         BKYh0TlslKsLHdg7+j83bKTqNQ9ynEy40KexTtmDEnXxenPk/4wYAjouxChHy6LsJ9/H
         s4LkDOdTWPLhT3lpTPeluQOdK7fcHLfb994kCrA2Sv6BM6oPyQ1YzRP+i9NLaLSV6SvT
         4ednGKliSTV3W94fMZWBtUBfbIlwILZFvVdDCfjIIVnb7/tjOjXKevggE2S9XM0lOvpf
         wojLE11/LOsm4R6NRLxmWMUb/AGYAwISPNtYpH5aq/dxNZJK1iyYiYSaF69P9jLQ5RZm
         w2TA==
X-Gm-Message-State: AB4q+uFd7KvKSVVPvXjwswcdeMPi9h9sldkY44nI3iLN8zfcKiYSwdjE
	k3vBFnIcVa0H7INckrIT0jYyCPQloLILM4oq9Ja3QzPeuVU1PedyuIoOXrKCwhz7H1z1IAtIXc7
	1uteWR/AHhN+DASlvgq5dg+CjpoQCSD7HwUWgQo5LDI/4Bfvx3fsBjDKlyGYRmuQPxkKR
X-Gm-Gg: AZFdTZdiZuqcMIwgstImOXjeZsMOXaxxgmtvSsHzfDiDK7ms3ZqlKSAG2x+t+35jo29
	8rhuq4i0vpSr2l0YxY2aMLJ8QJECkf4chRFrs+wIptkumVIcI8mfZ6xuMqiaHeSMyVgcX++qyvi
	+oesGEn8LX6pUWdMNQ8vTCXHbhuS1TTlBxybOlISiDz/mAME6zyU3rPp8R+yqDrGdsoO81GhyvQ
	7Vk2zP1FV+fQw42GmXyEBWnpuGEPKxSIrmZ5MKCXnIQn+hh87CDO1dtk+QX6ohk4Pe+vxswA01K
	DHgGJEbtsBa/vntcTn7EdAdal7BJD7lS+1NHpRilWwsTXYpukg8xypmwB0QzNsTVWYu/X/B16la
	ys9J+UrSw1SzW5JUlpabsMBWXN1zyLDa7oX9ex3Dy5pbVuoP8as2cSSgS5pQgvL3QHtvZ3OMuoq
	oULQ==
X-Received: by 2002:a17:903:22c3:b0:2e8:18ca:5f46 with SMTP id d9443c01a7336-2f42c559480mr61128065ad.14.1796910050372;
        Thu, 10 Dec 2026 05:40:50 -0800 (PST)
X-Received: by 2002:a17:903:22c3:b0:2e8:18ca:5f46 with SMTP id d9443c01a7336-2f42c559480mr61127705ad.14.1796910049789;
        Thu, 10 Dec 2026 05:40:49 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm40394045ad.34.2026.12.10.05.40.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:40:49 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:10:24 +0530
Subject: [PATCH v3 2/5] phy: qcom: sgmii-eth: rename QMP v5 initialization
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
Message-Id: <20261210-nord_ethernet_serdes-v3-2-ea7a25e2b89a@oss.qualcomm.com>
References: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
In-Reply-To: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910036; l=2240;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=VmGWo3Dlmc8JcJoLpY9irmW9KslYEHkDodxI/FJfoB4=;
 b=DkXBimsfRQ/1OtcO2iti8y8GhYKpIr+n3TGFGcigJH4pF+zFr5MQPTNTJL+IzRpJgwCWAFC5m
 yJq8UpV+XY0DO1/mDbaOvDiPgiA4Gq3AvB7/oBz7S9zvfHIzvuiwMsW
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1aabe3 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=zZWccB1oIlK9ZdiQghMA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: GC6vwQhkZ6PX_0-GV2EuAxV2O-1obEaM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfXwQrEW5WFQQB7
 jjWXa95o3+jhJxxWeFR4ItJ1sEugtKN2K/wIwfO8KW4zclfy4O0/jed4VaLdaw9mKynEHqIPjOk
 RvTWFx6pvcCwJGSxl3Mn4IrQI3sWF/+usIlua916YkyO8LnzG7RaGzaRkQZya+W0YZoyr0g+bdY
 9d+xKoFAKm2l3GVXgcL2hiMi1raIXwDe4ai4/EarjKmddyu+M+tWwlQPV04YgJ5/sRl2JGNjxjc
 K/BU03NHN/v4r+69ngGdUSNat5b5gOstc+ZfBCGGY2Xe4OEuR0HfDjs+CHPE/faPfmoXG21mNup
 OfRfnYu4nzWpcCAMf8YCuYx+c3ogcRE9zd9me92R0Uz7qSC7IePD5cnd/Kfv5APQFJT585ncQGs
 snNIWLAzZbmJhuzv6mkf4k+b42f57PaoCzdPaB4kLX9qD0nf06os4K33EHETVa/ptOosuIKVfco
 1CDqanpSJA0jI5nbQzA==
X-Proofpoint-GUID: GC6vwQhkZ6PX_0-GV2EuAxV2O-1obEaM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX9P7RSwl27iN0
 p+6OG8laTe6IPbsaElWBPU+6i7r5sxJRrdyaa8egREiDg6CSPaJy5Ff/e6EI+eTGSQOsz7X3QjM
 B/idYlTnlgp4cKCuRpwRY9ppwwXZZHk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100054

The existing 1G and 2.5G initialization sequences program QMP v5 registers.
Add the v5 generation to their names before introducing the QMP v7
sequence. Update their call sites without changing register programming
or mode selection.

No functional change intended. This is purely a cosmetic change to
prepare for the addition of v7 initialization functions.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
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

