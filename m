Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910057;
	b=elnAX9BP0rFenWq+xJwVHFYTODyhfdIAd5PdL1EIQxZIfYsR5Wfn91wm4Gu6s7OaPi+5
	 ZjmC5JOxinWi/fNyynO9ueWpD+z3enEtN9rJNG9jJX879yQnyJQw2ljHRWywaj0OHZMkS
	 9TpoWQOQXgmad2eHPC6MPUAS71B+v5fK/+bnbgtUeV4Je5yaF7BiEhCex9sFq3OfrHnrc
	 1UGwW04axGyddz8EFmUemSYuNeORXAaxqZRN+z9M2r/hBSECILZmOUANOBIG+J/bkQFrH
	 sfz19PiP1rQd2yVazEF0AacRDHvb/FFLLVPLe21yBAkjUezEHFNZExH1KV8XBZz3cjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910057;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Wrvd7LkaTCQ2YYV2hDcqcP78He/wyuFjIOjol0fD0G0=;
	b=t/OC6wZJoKhqK5y0lJhlLYSxc5LLrIPIkTumPTVhcPXqyGOtM5AAyPocJU2bd9qQh+ei
	 SNg6/YppcSnAy8xn6okJ7PRKC4Eprb/HzLB5DiD2i9p95djTB4hfFYsGJRyx+Tr3iYjC6
	 BIL4Ly/xurfeivxYqp6eXmLmPljU6cadnO9xLsqS8CQ6SCKN3W071XGk4T1kHJW+qNcd7
	 NYrNQjk9EDQkTWfbTHiqB4GaMVGzkDBHZNJxFzdd8Zq3A1BqsC5l2PZ+SR8Iqo1GKCN9u
	 RQCmVs+IXaQp/VeFvhLK4D0UsdGnQPl6iN/9ISrFZukF0WE3rI//zwERfHi21GWUhQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="G5AMAYf/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCVV6YS4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB5D606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB5D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G5AMAYf/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCVV6YS4
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAIq3M2396798
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:40:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Wrvd7LkaTCQ2YYV2hDcqcP78He/wyuFjIOjol0fD0G0=; b=G5AMAYf/9UHnj85p
	4KbFFCaWuhdiLc/QKV/1U18rgLZ/ASNv4jj0cYMyK9ZuAspgvJQtU0jHSeYpiNnC
	XvU+OKCB7oudv4ZK0cTG/lsB6y24ifXeVuGZquPc/Higum0iAJ8U29a6FULQNQEr
	FMBmFAKqHAAcr8SkDeEMC5MZrKaBNUO+7IWqqjE794FbRB+i/2WMxAfXFwzgHfUL
	2T7+20QVdRCRPIWRCyFQeKdJ78/dv/pD4f0hWe41/wJUL9HU3d9BZFSTA571nt44
	lvmoW6Cx7TMt3JXTYMPq0ik89uPuWPOvVP5gLK3NNcONLmQuDTUoZFiLtAcU370X
	0QqUSA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n9wh8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:40:55 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20fbb4420so10007605ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796910055; x=1797514855; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wrvd7LkaTCQ2YYV2hDcqcP78He/wyuFjIOjol0fD0G0=;
        b=iCVV6YS4bi46ZqRePX87aRLdfcOnzT7m1ngJhtrpYkZTdnhVRUoSiYWMSVAUsJ4yCd
         AQD67iZhDno8D0eybxY3c4UtfdkHkZAIjgJnyo/Eeq50wzQIrr3Kt7e2/FAQLDcW8fTp
         tFgvRQ+h0bZiu6PlcE1syU15TCgf4drzgSr5V7ZXzqaNb1RAl6qSG42OVTGz+2vWrAo6
         8OoRznWLDDrFPKJYrErOYnRR45tTzohYFhGCTrWZCBEqQgkxldHpSM7Eh/zfCBNEcWtk
         F3R+ldjgAc6wwVkWU/G23S3r9kFEvYjgPjPufL4bPR7l+s03DXtjQ29DjqYTp1R6Az4e
         ER/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910055; x=1797514855;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wrvd7LkaTCQ2YYV2hDcqcP78He/wyuFjIOjol0fD0G0=;
        b=dJIHdq4Cfn7niq39df1uasVPeK/uiLY0E65JDR5gCAcbCTzz5sh+SCBnRoU6VVnsAb
         vr9DdbMa5jUVJcOgqQiSSNhfWXl4UlFEgOHuryJl6CzbzN7rGeVs0VkLKu/2jVaD+O1R
         VlbdqHe4Q8xJVLMkUxDU+mFUwMssg5KDIX3brtHk9/RVjumP2z8uDJRprDhSMcDX8Tu1
         8Be7TjKPpMQr0fpvV+9wT75BBbXcoYyrz5tjuQ7DwIMN9JKiA+Bjf0l5hSq7q0EPcF3P
         8MgKY8Ymw43KVd0YT1vmviujqP1oWhMdNEjh55pccPEkjibfq3B/eIqkztG9l3oxJHCH
         x9Vw==
X-Gm-Message-State: AB4q+uHd4lUcmp1ogZiI8JnNQ8107aT0isW6EL6CBmCa6tMFucGLddmq
	cRUZAU8Y8yXqy+VcBBHN4jXTQLTbZPEo083aRo4TA/9ndktTyBEBNdcHYm/dbRBWFZV7sW3vDDr
	fQeir4XB8IxRvtq0HBW3HjFI12VXcUbtJmHuKpiAkpUwJMMPON3ksipyc97TdMrij+4n0
X-Gm-Gg: AZFdTZdWGpkvR0YJalC8d8RFKzb9b2nQdjpJ/CAir37yQzrVFlqBtx6d7abu2t97azt
	CQ3SA5+Hep+DzDaXz2rLqkJxlM1S0oEkxNouPGo7ZRxstocmNKZX4QLbxJVRGtVtgCBzoE9HAxJ
	lLj0J9iS/O8YgSmU2J1JvPUYBRmeWRuPyLj4bnF5PsvkM8XATyK1vFY3TmBD6LpcixozZ49X2iS
	pUrHWC1aDin9fosxJYAQolNeLCU6ZFpDM1qTnomkxKLu+xtx7hBZEfkwi6PSILAlmDt1Bx2wJPy
	jJgPyUoKg930MfIwTZ+pvpZEdLgfxLwuDmRQ+sOfAoiPnu/NBL/m9+Ni445yU69Q8t5m66/JNiX
	jRHycmIZqVrJX72Vcudzw2SvkahCxiPw60P0Qcty1yYs8TQwo7F9jaXJ/Ama2syxIpxmEu+Arsy
	AxFw==
X-Received: by 2002:a17:902:e944:b0:2ef:db5d:59a6 with SMTP id d9443c01a7336-2f45734f355mr21772545ad.23.1796910054771;
        Thu, 10 Dec 2026 05:40:54 -0800 (PST)
X-Received: by 2002:a17:902:e944:b0:2ef:db5d:59a6 with SMTP id d9443c01a7336-2f45734f355mr21772285ad.23.1796910054115;
        Thu, 10 Dec 2026 05:40:54 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm40394045ad.34.2026.12.10.05.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:40:53 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:10:25 +0530
Subject: [PATCH v3 3/5] phy: qcom: sgmii-eth: select init functions through
 match data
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
Message-Id: <20261210-nord_ethernet_serdes-v3-3-ea7a25e2b89a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910036; l=5437;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=Am70U7VaW7ZqZsoOTOqJeSUsIGhxFmsqGgEXuNNmKy4=;
 b=ywxY+qZU1lYu7axO4nU6fL1lWKlRoXHQlUPP6NKZ0rXd6WS+PXVrMRXT3Kn2LgLdzFRwAskYT
 xIVBj8QR+r0B61DEPG3IMr11uWnZ1ytRl+MopQi8x6yOQ5gLm9PVDvS
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX6i/E/t9F0uj/
 AVDccHRVY1h28slLiE3yMO2uzWvnHYltFK87+dvAOlbsvov6/9YrAoWvKvRrOqXKYOkN936PtzJ
 hdf1W2629tM3pRjKs4n2eWaNjawZNSLRIwU11D4wd2t2NQfNUNVta49RS0uTK9U6jp7/zloN3xK
 hmWt9AKAkkC6UIEf8mQggcLMJ9exJZ6u7Uzk+Z+7d6eFFZmyBSn0AyBQoAf0Kg6k/8g/evKUwq8
 Cb56287+ZnoNblwyudxpnE+7W45Ifu8+DV3iLqUDDss/JheHsrBjtwePW/X3ugwBup94fqipfja
 StNcCY99ksXZQq5+eKYv1WrIljvw/znYu2WlAcg7jBgYL8YizzqgKWoP+q4Ag8GNLkrv5OCLri8
 8vV4MdacuU4GDm2cb7BoxJrUabJoYHsxov0iqp+d5OOmtktW7uP8i10NLTyd2CK+MspIHVy82gI
 hCFsCCwuUHLornc7fTA==
X-Proofpoint-ORIG-GUID: bPmvg49s2-XH9d3GV_bL7WQwh3G5V8mk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX2A1RUg0u142V
 NAvY0wx3EHccpOOkFdegWh6nFWrcgNmcbMAzSkjrNIWJUNT+pnY8QNHmpRuCK0aQ9GkY4jVJCyT
 rWfBfVM4UAB9aI2c2bV5PVWU6Q6ER0M=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1aabe7 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=eBomPqT8FeqoaQoepuAA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: bPmvg49s2-XH9d3GV_bL7WQwh3G5V8mk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100054

The current initialization sequences use QMP v5 registers. Adding
support for a new SerDes generation requires selecting its sequences by
the compatible.

Store the initial interface and per-rate initializer callbacks in match
data. Check callback availability during validation. Select and invoke
the matching initializer in a helper used by calibration, rejecting modes
without an initializer before accessing registers. This also protects
calibration invoked directly or through power-on.

Populate the existing SGMII/1000BASE-X and 2500BASE-X initializers for
SA8775P and retain SGMII as its initial interface. Register programming
and readiness checks are unchanged.

Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v3: Directly call the matched init function instead of returning the
function pointer; and just use the presence of matched init functions to
validate the current submode.
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 87 +++++++++++++++++++++++--------
 1 file changed, 66 insertions(+), 21 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
index 196e9f057387..ca63e0f5e2ef 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
@@ -34,13 +34,48 @@ static const struct regulator_bulk_data qcom_dwmac_sgmii_phy_vregs[] = {
 
 #define QCOM_SGMII_NUM_SUPPLIES		ARRAY_SIZE(qcom_dwmac_sgmii_phy_vregs)
 
+struct qcom_dwmac_sgmii_phy_match_data {
+	/* Initial interface used before the consumer selects a mode. */
+	phy_interface_t interface;
+	void (*init_1g)(struct regmap *regmap);
+	void (*init_2p5g)(struct regmap *regmap);
+};
+
 struct qcom_dwmac_sgmii_phy_data {
+	const struct qcom_dwmac_sgmii_phy_match_data *match_data;
 	struct regulator_bulk_data *vregs;
 	struct regmap *regmap;
 	struct clk *refclk;
 	phy_interface_t interface;
 };
 
+static int qcom_dwmac_sgmii_phy_init(struct qcom_dwmac_sgmii_phy_data *data)
+{
+	const struct qcom_dwmac_sgmii_phy_match_data *match_data = data->match_data;
+	void (*init)(struct regmap *regmap);
+
+	switch (data->interface) {
+	case PHY_INTERFACE_MODE_SGMII:
+	case PHY_INTERFACE_MODE_1000BASEX:
+		/* 1.25 Gbaud */
+		init = match_data->init_1g;
+		break;
+	case PHY_INTERFACE_MODE_2500BASEX:
+		/* 3.125 Gbaud */
+		init = match_data->init_2p5g;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	if (!init)
+		return -EINVAL;
+
+	init(data->regmap);
+
+	return 0;
+}
+
 static void qcom_dwmac_sgmii_phy_init_v5_1g(struct regmap *regmap)
 {
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
@@ -231,20 +266,11 @@ static int qcom_dwmac_sgmii_phy_calibrate(struct phy *phy)
 {
 	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
 	struct device *dev = phy->dev.parent;
+	int ret;
 
-	switch (data->interface) {
-	case PHY_INTERFACE_MODE_SGMII:
-	case PHY_INTERFACE_MODE_1000BASEX:
-		/* 1.25Gbps mode */
-		qcom_dwmac_sgmii_phy_init_v5_1g(data->regmap);
-		break;
-	case PHY_INTERFACE_MODE_2500BASEX:
-		/* 3.125Gbps mode */
-		qcom_dwmac_sgmii_phy_init_v5_2p5g(data->regmap);
-		break;
-	default:
-		return -EINVAL;
-	}
+	ret = qcom_dwmac_sgmii_phy_init(data);
+	if (ret)
+		return ret;
 
 	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
 					     QSERDES_QMP_PLL + QSERDES_V5_COM_C_READY_STATUS,
@@ -325,15 +351,21 @@ static int qcom_dwmac_sgmii_phy_validate(struct phy *phy, enum phy_mode mode,
 					 int submode,
 					 union phy_configure_opts *opts)
 {
+	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
+	const struct qcom_dwmac_sgmii_phy_match_data *match_data = data->match_data;
+
 	if (mode != PHY_MODE_ETHERNET)
 		return -EINVAL;
 
-	if (submode == PHY_INTERFACE_MODE_SGMII ||
-	    submode == PHY_INTERFACE_MODE_1000BASEX ||
-	    submode == PHY_INTERFACE_MODE_2500BASEX)
-		return 0;
-
-	return -EINVAL;
+	switch (submode) {
+	case PHY_INTERFACE_MODE_SGMII:
+	case PHY_INTERFACE_MODE_1000BASEX:
+		return match_data->init_1g ? 0 : -EINVAL;
+	case PHY_INTERFACE_MODE_2500BASEX:
+		return match_data->init_2p5g ? 0 : -EINVAL;
+	default:
+		return -EINVAL;
+	}
 }
 
 static int qcom_dwmac_sgmii_phy_set_mode(struct phy *phy, enum phy_mode mode,
@@ -385,7 +417,11 @@ static int qcom_dwmac_sgmii_phy_probe(struct platform_device *pdev)
 	if (!data)
 		return -ENOMEM;
 
-	data->interface = PHY_INTERFACE_MODE_SGMII;
+	data->match_data = device_get_match_data(dev);
+	if (!data->match_data)
+		return -EINVAL;
+
+	data->interface = data->match_data->interface;
 
 	base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(base))
@@ -419,8 +455,17 @@ static int qcom_dwmac_sgmii_phy_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct qcom_dwmac_sgmii_phy_match_data sa8775p_match_data = {
+	.interface = PHY_INTERFACE_MODE_SGMII,
+	.init_1g = qcom_dwmac_sgmii_phy_init_v5_1g,
+	.init_2p5g = qcom_dwmac_sgmii_phy_init_v5_2p5g,
+};
+
 static const struct of_device_id qcom_dwmac_sgmii_phy_of_match[] = {
-	{ .compatible = "qcom,sa8775p-dwmac-sgmii-phy" },
+	{
+		.compatible = "qcom,sa8775p-dwmac-sgmii-phy",
+		.data = &sa8775p_match_data,
+	},
 	{ },
 };
 MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_of_match);

-- 
2.34.1

