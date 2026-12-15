Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354918;
	b=S+1BRQry6f4eYAqqv1zh53q1j0YiPbz2ivUuXnRPYjdbZoaavV5ogadlFsReR1ZxBA19
	 zXAtqUTGZQ9X7M2TPiDR3UcWl29O00gzFI/km8tHNU4YXeS6miHqmwF9go0FRfR4V3dCa
	 znv0OAZhnn3GqPIwlccPjtVMRSGIK9pUx4bWzsKErYnOM7Auc48AxxChevQvXHjt/FQZs
	 7/2vnSOBwtCDKxRzEbIDfNH94m26Nssv4odjWuT97+Rqanp+sViCuI3TdAs3sN98Gvfj6
	 rerDmBl6MfBFlYwfvKFRRp+cf1bu7L5LmIYACvt688zxGhGKpMrR5e8b4eI/3f4K9lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YBnCFQ/6uMaYEn6ucdMtoIcOLiJevkO+tbzM/WQyKxY=;
	b=fSYw++1DZcvSTwRd66cmdfFo+ae94/eUMSI8EJVgSMhixupUStiFwLiJmVf8W6A9tml+
	 pEEUwPcW1+5iKbUgDAZTfF2Vf9YiH+J0fix44ljkHXuDyxatM5aBp8N/lbSRDD5GLWtQu
	 HAT7fqOw1raG0yx6dUwbrrfGnZVZR7v+Ht76zDW/l1IBGKQ+PPRdzS/dcJlcWqvevW/y7
	 IKWCgy8JCnxqZwhw0bHA6ckIrWBGHO9NCZmdLTAlTBxfcyvVLiwINFeG7bNfNY5Heu8eE
	 ZEdHXnHnWPmgniqYMPc8m5iFgalaCmBX4fB2KZI7XNQ/zzu/MBkyRljXGXqjYCcnHrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvrLNsPU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BndnoxCP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ABBA606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ABBA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvrLNsPU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BndnoxCP
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxTJG1804167
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YBnCFQ/6uMaYEn6ucdMtoIcOLiJevkO+tbzM/WQyKxY=; b=hvrLNsPUPsLqZs63
	/Ubfr/MPpq7xqtVUweQkrABsjMxhsjE2jVlqJNFM5okDO+/v/MNp/lMTj3XzZe5D
	VmESeld5yp/g1bE63fC/zphYB+EwxWehV7dMrGAz1yep3jDbf1rnFhaIkIPKiE0q
	KGunzntbiT2kHGCDcKRmN4Myu1EYpay2YD5AO700KV1wiZoVF/Nuhr0z1pxxuA/b
	+Avyr/AAry9H7FgACSUKDWiIM2SFgiRQRBoZ5a//CbJuWf3whmVzrglGY4feNMFl
	PFdfewzVhpawLuP7/IMQxtxA6Amgq92FKuH5Ue5PN8eZps14olEFQpWEVxYtG9s7
	YTkbOw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf40qy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:17 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dbf67a45dso12236821cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354916; x=1797959716; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YBnCFQ/6uMaYEn6ucdMtoIcOLiJevkO+tbzM/WQyKxY=;
        b=BndnoxCPQVuBcEO8jMi0BMZX5GttPSZq9y0H3iiZbjbmMeRxsNIxhp4keJ0jVKUyIU
         EEpHKfm5LdBAAQCGKUL2Th9RPIjZOLK55Dx7RZuDCJMgw6ces7VK4t2nzgjD79bDkbAS
         AB25zne0X8EHlJc31y0aYCxLDgZQ0zJLTy1kEDcZlIEnhZpMbV9Frk5P+zx0StWlSlme
         NJCbtR1Skh3v492UaCOY/yihd+xOsYwzX5WCwd16lriFKuNg1nJnTV7rpsIp1eQZNg/n
         w8ddlFSdPQRF1ZOfDwcVCsTlyNYDNrz/XpB4Jz1UJl2Dr7/zAZ1vg09qir8HHU7u+SuN
         6Naw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354916; x=1797959716;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YBnCFQ/6uMaYEn6ucdMtoIcOLiJevkO+tbzM/WQyKxY=;
        b=ec5zbHFuxPrwnC6MTslyj01o5artMpD7AX7Xg5nq9K8GJEyWQyuZQDJnkUhvAkHPxc
         ea/KsRJLdZfFA9DhkTa9Tgwbrp39vsozGVVCqySAYtikF2HkeipKYu9WFAi8nQm7sg0m
         MN9QlVHxw9w61pxW+5uuPuI7pqyOev7RV9sBAA11gCMX5zvNiM6clu+/txV0463kS99X
         SbuTZzKqfQk+davuMs4urtRlEEX6qM9/uk1R/MNIcqoKSm6nkc8zcPeDvPj0v3K1a4iV
         HivBmlX0nj0/+VWli0vtHEuTxS667PRuDBhcvq7g3OKOR4xJkFcLy1x8HfyRKbaSJpt7
         t2mA==
X-Gm-Message-State: AB4q+uGxCVeXiIfzNW+W/Db2qI6/RRf4cofgcgVScn8hSFRnSkJx2uQ4
	ZEkPqmrNR164grWSM2S8DyN10r+l/pEdr730TQmYBZSaEu+aG9jfL/E8e8io19Kfy8A8RyJiB+H
	D/7f5ESmRndBsI8zV1IT6DTqo3OWNOrEx1uSlGNHEDMxyZYh5tTk5zjiMUV28UvrZDahM
X-Gm-Gg: AZFdTZf48PqZsY3oHpZwsqEvRQzWRexaaGtripnnFH1Q9XRQmJZDFpQr/hK1zB2RleL
	y14Qfnoe45QxcXotUjlk/mvghmb1aRMSXkRwCTb3TjujrzUcHeED7BN5D/ZGbA9VAByj3SMav8Q
	Uulfc/kDAbrwRx6NE3WCcMMlvUiENTBMo4J9j2hCoMU+nQ05HeZaXhYNyowYGjc+yoVxmilaTyM
	lSdA0pfq0HcOsxzQNBt57JMv3Gq/EPbi/4ToRW43hx4LC9UqRk3j/MnqGpvLrgvAfLUhnA/vY3t
	0/kUi7++Cww+AUKDASLB1MRv+q7Ab8dcex3AcbCuD5aFitG175Ok0ksmvvJNIRlQMqZLD+B4cJ9
	FRLO3bX/qIJqoF7Dwjs9Zqy1YCPvBahyFF2U2JtdCSVlLND0wUS52ZJd4DkSlbZwWHp8fJErEAw
	TY7UtKbvxpMHQ+FBtCNxRVZ12jE1XMDgHJUN/NQPfSIswkbqrQ5NzYfK6c7SFT8sS20CaSFoXm
X-Received: by 2002:a05:622a:8d18:b0:560:2aa9:f7dd with SMTP id d75a77b69052e-5603dcca1a6mr382621cf.37.1797354916029;
        Tue, 15 Dec 2026 09:15:16 -0800 (PST)
X-Received: by 2002:a05:622a:8d18:b0:560:2aa9:f7dd with SMTP id d75a77b69052e-5603dcca1a6mr381891cf.37.1797354915418;
        Tue, 15 Dec 2026 09:15:15 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:50 +0200
Subject: [PATCH v2 12/14] phy: qcom-ipq806x-usb: support the MSM8974 SS PHY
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
Message-Id: <20261215-msm8974-usb3-v2-12-355309fd8af2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5031;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ckHX/gVvC8DfK2DPI6Hu0QYwZKfIMbPpZxWv7vZCvW8=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZiaQd7YxT3y2sGyzUfp+4/yn9x0e+lYm28lQwHFFMdV
 qZ8c73ayWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJbGvhYJhXZ9PCohPyfvPL
 iqcObDNP9Flr/1+ebTyrKiOlptBlakefQFVoSbass6zit74tKWeqhLtUnrTrae6bLvszOGF6//f
 CRefXf+oq3Xjo9fsDDnO+LDi14eIHl6QTyapGlzZNf2txsl4k9PtGr9LaSu+9Yc5L1ObdNJfive
 t5JGm/Q+sEr2VtB48vfCTjqpscZftV+nbyukv15kvkQ2oEFiZP8rRI7uddmC+z2TXR863ihZVf3
 kh/0nuUebY893758pbIZVqKHN6nSzqkpuqslklZ6dfzNiDlTMpO3kMn+c5csb2g7iQYfLHKul4u
 /pxdDrPIxdevV8Vcajxmxlat+M5G1UKg0ntKtnCRvOtVAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2175a5 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=tX19C6wS6ul0tIveOTcA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: 8jZ2BPy-G34XvFQVCRUac4aFzhRpOQOt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX86eR03tfxu3Z
 /0pIzfUP1M5TgaKWbGJj6RwzHs0ARZtUxxKVC0/Xwrl6iJY1wuHA+iXXXs7n3bCbePGblmDwTMm
 C99Guu9Bqlz+Xj9WZKBC7m/79XCJDhnGbfMkETRqvMjgi5eUCOmWq8PbtHHBki8jhyZozdLqa73
 XwyA6EUm9Z2/ZiEnWcrOgUp+vOiYQLysDjyKlReuc+1uytmIYg+hlf7B+Yb7mumCMP1GoNbZgLQ
 axDP04lW7L+ABcfBd+U0IGJb+HGUxKjFCA/4Jsqilh+HOyaf0VARR+aFrfGtYuClI+du4FJeKd9
 zXv0f+RiGQC9KF5S05Mrkj1Sd8DkT9Wzt2Oa7LUr2pF10jlds7fgAA42g9sNYfhk/GArCwGZAe6
 iyIJMrYH7Yafg++Gd9wSy5NWItYW1Xm5DN2kMNFozE6FAGcYtKkYQuPJWL2f2P87YaKwPcMTWsf
 Gi61lsd0/h7K0MQtBNA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXw1ImQE0Mpl5U
 rlHa6T/1JCISIpE5XQsqSAtunD08Lj1O6OSk0bJbN9UCQXIst+k13UP4cDJx4T0XIZnH4bGgTjq
 hS66Yed7MJeONml5+J+Ft3rKfG7lsAE=
X-Proofpoint-ORIG-GUID: 8jZ2BPy-G34XvFQVCRUac4aFzhRpOQOt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150068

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
index 5e1a7cae5cb3..91d85c02a79f 100644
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
@@ -420,7 +414,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	/*
 	 * Set EQ and TX launch amplitudes as follows
 	 * LANE0.TX_OVRD_DRV_LO.PREEMPH set based on SoC version
-	 * LANE0.TX_OVRD_DRV_LO.AMPLITUDE set to 110
+	 * LANE0.TX_OVRD_DRV_LO.AMPLITUDE set based on SoC version
 	 * LANE0.TX_OVRD_DRV_LO.EN set to 1.
 	 */
 	ret = usb_ss_read_phycreg(phy_dwc3,
@@ -431,7 +425,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	data &= ~TX_OVRD_DRV_LO_PREEMPH_MASK;
 	data |= TX_OVRD_DRV_LO_PREEMPH(phy_dwc3->tx_deamp_3_5db);
 	data &= ~TX_OVRD_DRV_LO_AMPLITUDE_MASK;
-	data |= 0x6E;
+	data |= phy_dwc3->drvdata->tx_swing;
 	data |= TX_OVRD_DRV_LO_EN;
 	ret = usb_ss_write_phycreg(phy_dwc3,
 				   SSPHY_CTRL_TX_OVRD_DRV_LO(0), data);
@@ -445,18 +439,19 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 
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
 
@@ -516,6 +511,23 @@ static const struct phy_drvdata qcom_ipq806x_usb_ss_drvdata = {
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
@@ -525,6 +537,8 @@ static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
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

