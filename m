Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621840;
	b=CJ13HAcbz8v8FUtyBfn5jJX7iPTCRFCY+8DI7FY/i758XgkWF3/eoM1m6EvL62jhgTOp
	 mxzM5+pv0RV2AbptB7XKDdwVh11J/X7p+pnOik9kwSHaeJY6ERCTSJmYA6cmxTxb9vE7g
	 XtR9fCCjlNEePXp/4vhlSMRCbQYzo6g8Zs2FVy41RW25o5IcHRypcGwuDqRb6g05l9prQ
	 fPuMPporWbwmz42xiZogjHqM+HpaFfDf09/KXX2o8yTW/rCBuZUqWW6E3AY0ReVz37Gvf
	 4UvezvcjLJgA1nvDLGps5ZXBrhcc1T/WqETcO2Ht7vTuUkTc9zOD5hRSWbVDKrNSsBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=;
	b=IohJa8672MWECMLSBW14NUuLczSw1vxkEKFG/QRalQtFfHigrhRFcLJsn8V+uyiwBpNM
	 XbaWjMWQ8yrm9NJuU3d/rdvJwkiStp2p6UTcGDMLT2mXuL2r1V/qO6Bf3F6d9LpT1pGUk
	 K1Lf5rpRjiCW7qd2avFYySlOOzfBTc8wr6fcxOm5NsRTl0VbfEgTcXqdsnYmLw/L3aGso
	 hxZ3xtgPZzehmrjzhxQYBOa7wJQhxgG+wwx7wjfc0DmXYRFkTjWocN/5MCcDeK6JQ3WcJ
	 D+x3o1az6XYUj19kmY1NU4RM+28+qgnuX8cAmpcfvqnHUiEDkSY7kEkATck2DN2ODsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SgAeReOR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZklVC0u3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C76606A335
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0C76606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SgAeReOR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZklVC0u3
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aAEm1325244
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:10:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=; b=SgAeReORkRi5MrFI
	Dg7KQK0ZJOF996PA/jDsVFh9adl7IRsbZC2Q2KpIg5A5SaNuLKX+K65z5ATxfGu/
	oSuVhy83l25RmRX0NSkicnb/hKLTf2R9QOs7CP8/kd8BUD5EjvOegO1UdqA6gWI8
	R/FIS+oQs5D9ZzEEn2Hnl/h8exJC0nkpOdt/pfquU1tKpAUTKJRrbgC5zL0w+8fO
	CbvyfJCA4a1v20mXgwfm4k5BnpGvUnsDO6kSnlzR3zVjnAsj89fHQLsgVntGsHlX
	tRbsC7SVhOearAsMazgVqiB0Em0wF+29NUHg+U/w/v2u3Zoz4VA63dmaS0kNH1LE
	h4sfPg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm26d1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:10:38 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f775b08b46so52555455ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 01:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621838; x=1799226638; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=;
        b=ZklVC0u37Yb+7sZwKpqbpHQPHQL3foXzfjgUXIbLT0RKZYQBJ+4tnQ2RdZRdpvguUS
         IkmW9NOadF5aM8OyWkPuk1DsTuvD68t8IN6jQ98Ly5TOfPN61Gnu/njZhjsXqWSFrKmQ
         FnEnTbvN6BRqzIXbxrt9btQhuLNfTVVB30zafh8NVPfzzCVHzYZf+jZOLegWU3i/mGX8
         TSenWlQJ2fu5mRWQkBz7CLTSoCu+nfeIF59rR3Vj72Eo5VQXo4nAceuiheTxC6oIkh8N
         3V55Hjl9Ve4q2yI5bu6kQKPohNFwcjX6XuNY7Azq1WUeEbbP2ALaZ618pyz8sbwnt2GM
         jqgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621838; x=1799226638;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=;
        b=l4QmIX5UNbYFwD3d6JYSSouood/HqS3ZrDWJ4RoKh05TjpMX9Uxo+eQCdnFGPLRLJd
         ZCsl8ylFLW9wwdw+vBrd0q1uPRaG9sj8pu7sV2MAOrkXd1r9ctagOq9M0xdvbQwL6nT0
         +pV0gMqWTCn7nFMDHf6LNLao8TmRc/opLLJdN/iJsDYhWRYbwSDQbaY3EL1HjEMhYu/u
         3M1BQS2htINQRTGplAlAs8qSGGnk5AxSO4yID122RQZFd1Q3RfmK27oFNBxyHgMawvzV
         8oetXXkvwmAVCOS8miftFKAKsMFoyXiKxrOfyZFqzETHxwIy95Poc4fSBzh1VJCvPq4a
         SBPw==
X-Forwarded-Encrypted: i=1; AL+hErGqYVq9LxuSMbVbS915qxXwllRLEQwwmGSfz7SItxdYhKRoSTy34sOfKxfXRWxRcU8z05k6ncL7cPkoHOLQ@vger.kernel.org
X-Gm-Message-State: AB4q+uF0J3HKAl4q+kB+kaRdx9BDdIZR5edmlisnEcUNW2sLBegEoAAI
	Vllc0nI7pAS1/nlRZAEm+37HL3mIfvfOBXTZpV3pz9L13gK0DZcYiXmB7eYwhKvRpjOm+LPhy1F
	SUdWbOVEf37RqHan3h0OkvG36VMyoCvqapM0686MHm1Jpq/zzopvH88Kmb1VZ2QxPypwS
X-Gm-Gg: AZFdTZfkZg2cuEWjKluZwpuTXpFJnbm89D4lWMVCXfpVtR9H5z6D1XzFd/rAiDxMgdq
	OvFZiBq1AAL5zzBVB2rm/R7TOOdjsXHU/vZPh/hGHqit3XAGWEiQccQp+6LFoiY5knrI2z/asNS
	QqduLFDpPfWHZpxP0jhETyLQAfBL/LjDIRSLjgIaxObNiZn2jRk+LkRKgMvqG5XTgdBM3JKf+b7
	lW7YUAvig9Pp9roPQxf5u08lt3axVQPNyUcyHOWIGUyTvEzfS/hHcScR9KbnB/OqfsVfAgAiXE7
	f7Y5J7INfG7HUEnzkNohEIQ/xvtFHvoogl/Rrxt/fYWnEQ0o7WeVdVs8z5z5TwRb42W+ndu+ZrX
	1BLo0dmbB2k+YZ2M+mwhGKYZWR59iDaHP0HnFXKorsEjRvOwWBW57EGpKE1DjMH4nqv5jVdKQ6X
	rbOjJZkIvF58KXHQ==
X-Received: by 2002:a17:902:e891:b0:2e8:4040:792b with SMTP id d9443c01a7336-2f7722c8b5amr202043535ad.22.1798621837709;
        Wed, 30 Dec 2026 01:10:37 -0800 (PST)
X-Received: by 2002:a17:902:e891:b0:2e8:4040:792b with SMTP id d9443c01a7336-2f7722c8b5amr202043345ad.22.1798621837242;
        Wed, 30 Dec 2026 01:10:37 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:36 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:49 +0530
Subject: [PATCH v11 7/8] mfd: qcom-pm8008: Tolerate missing interrupt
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
Message-Id: <20261230-pm8010_i2c_support-v11-7-39427d57d98d@oss.qualcomm.com>
References: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
In-Reply-To: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Adine Vikash <hello@adinetech.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=4691;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=0NgYdDdhD1MEXzSohjfP03Oi4TQ/jM3cFEsjd3Jn7Gw=;
 b=1ZyxSrxIzB665L6fMEVwsOnGDrM22xi0GfehpKbfLJpXp16D1AMEXRt24RTilwJDrT+NOa4nh
 dzrc+NSgBkQDLktI9lh4AIf8Xx5gQr6Y7IFyV+MzyAKPk94+hyYcuQ0
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX6+ZdrExyE5Zg
 zTiEUKJ/ifVur2FNge7pYQ/svRGVFLn9OVGcYvKSMCkVOLr7bwM+l0RoLObrxC6+NPEJ4t53ep4
 4E7AJNm656RGPhya/KY1xxSFD/zjC7I=
X-Proofpoint-ORIG-GUID: dwzsLB_yyVYNKarU9QgqMRxt2ZR101fz
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b34ca8e cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=BGDOunw4AAAA:8 a=lbcZtXRpr0qBkvjFNboA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=Qvf6fRXNrUag_2cH1x3C:22
X-Proofpoint-GUID: dwzsLB_yyVYNKarU9QgqMRxt2ZR101fz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX6wDeSe4Ab2Wh
 C/t5Racxm0jHykLma9J8QDAc1l68dsu53voY87hv/HmEfXyNeZ7LRZIPyWvUD6BHgW0vWRkNGfX
 QB4fOYq07dOQ8wgRfm5T7J9MEsbEx6e//Kar7nxxAKGl+vMRVXZkDNNplOAdm27B3qjsSloFefN
 Sc7NCzSXj7Rg+zqrUjP4a8dOVmuGZZRMIs93G4XH8pqk936RibBf3VBf/StOg42veDGKh76FC8m
 KVeFo0AJutNVwQn1uz/rRMwTOkgxro7nucKDr18GxmuKYHHSOrViIqvyhDjokzguZEXx2bjHWdS
 HKO5BoVBn/RNssIuq08h0NTsDeZwrRaoF2dQQT00/cRfjD3nLLezvmqx6YKLrbfFAexX4zmlmjl
 a2xxUARp5MxkoaT/8MnC5A9LgXuE/qetZLSQedxzDDu5lIaJViisuFlBZucWtk+nPDwho31iVpN
 cU92b3yJqI5V350NdeA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

PM8010 is often wired up with the interrupt pin tied to ground. Only
register the IRQ infrastructure if we have a parent irq.

When there is no parent IRQ, also skip adding the qpnp-temp-alarm MFD
cell and its IRQ resource, since that cell depends on the IRQ domain
created by pm8008_irq_config().

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Tested-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com> # Glymur CRD
Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Reviewed-by: Adine Vikash <hello@adinetech.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 drivers/mfd/qcom-pm8008.c | 82 ++++++++++++++++++++++++++++++++++-------------
 1 file changed, 60 insertions(+), 22 deletions(-)

diff --git a/drivers/mfd/qcom-pm8008.c b/drivers/mfd/qcom-pm8008.c
index e127b6fce849..968af642a934 100644
--- a/drivers/mfd/qcom-pm8008.c
+++ b/drivers/mfd/qcom-pm8008.c
@@ -208,6 +208,14 @@ static const struct mfd_cell pm8010_cells[] = {
 	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
 };
 
+static const struct mfd_cell pm8008_no_irq_cells[] = {
+	MFD_CELL_NAME("pm8008-regulator"),
+};
+
+static const struct mfd_cell pm8010_no_irq_cells[] = {
+	MFD_CELL_NAME("pm8010-regulator"),
+};
+
 static void devm_irq_domain_fwnode_release(void *data)
 {
 	struct fwnode_handle *fwnode = data;
@@ -215,20 +223,51 @@ static void devm_irq_domain_fwnode_release(void *data)
 	irq_domain_free_fwnode(fwnode);
 }
 
+static int pm8008_irq_config(struct device *dev, int irq, struct regmap *regmap,
+			     const struct regmap_irq_chip *irq_chip_desc,
+			     struct regmap_irq_chip_data **irq_data)
+{
+	struct fwnode_handle *fwnode;
+	char *name;
+	int ret;
+
+	name = devm_kasprintf(dev, GFP_KERNEL, "%pOF-internal", dev->of_node);
+	if (!name)
+		return -ENOMEM;
+
+	name = strreplace(name, '/', ':');
+
+	fwnode = irq_domain_alloc_named_fwnode(name);
+	if (!fwnode)
+		return -ENOMEM;
+
+	ret = devm_add_action_or_reset(dev, devm_irq_domain_fwnode_release, fwnode);
+	if (ret)
+		return ret;
+
+	ret = devm_regmap_add_irq_chip_fwnode(dev, fwnode, regmap, irq,
+					      IRQF_SHARED, 0, irq_chip_desc,
+					      irq_data);
+	if (ret) {
+		dev_err(dev, "failed to add IRQ chip: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
 static int pm8008_probe(struct i2c_client *client)
 {
-	struct regmap_irq_chip_data *irq_data;
+	struct regmap_irq_chip_data *irq_data = NULL;
 	const struct regmap_irq_chip *irq_chip_desc;
 	struct device *dev = &client->dev;
 	const struct mfd_cell *mfd_cells;
 	struct regmap *regmap, *regmap2;
-	struct fwnode_handle *fwnode;
 	struct i2c_client *dummy;
 	struct gpio_desc *reset;
 	unsigned long pmic_type;
 	const void *match_data;
 	int num_mfd_cells;
-	char *name;
 	int ret;
 
 	match_data = of_device_get_match_data(dev);
@@ -255,6 +294,19 @@ static int pm8008_probe(struct i2c_client *client)
 		return -EINVAL;
 	}
 
+	if (!client->irq) {
+		switch (pmic_type) {
+		case TYPE_PM8008:
+			mfd_cells = pm8008_no_irq_cells;
+			num_mfd_cells = ARRAY_SIZE(pm8008_no_irq_cells);
+			break;
+		case TYPE_PM8010:
+			mfd_cells = pm8010_no_irq_cells;
+			num_mfd_cells = ARRAY_SIZE(pm8010_no_irq_cells);
+			break;
+		}
+	}
+
 	dummy = devm_i2c_new_dummy_device(dev, client->adapter, client->addr + 1);
 	if (IS_ERR(dummy)) {
 		ret = PTR_ERR(dummy);
@@ -285,25 +337,11 @@ static int pm8008_probe(struct i2c_client *client)
 	 */
 	usleep_range(1000, 2000);
 
-	name = devm_kasprintf(dev, GFP_KERNEL, "%pOF-internal", dev->of_node);
-	if (!name)
-		return -ENOMEM;
-
-	name = strreplace(name, '/', ':');
-
-	fwnode = irq_domain_alloc_named_fwnode(name);
-	if (!fwnode)
-		return -ENOMEM;
-
-	ret = devm_add_action_or_reset(dev, devm_irq_domain_fwnode_release, fwnode);
-	if (ret)
-		return ret;
-
-	ret = devm_regmap_add_irq_chip_fwnode(dev, fwnode, regmap, client->irq,
-				IRQF_SHARED, 0, irq_chip_desc, &irq_data);
-	if (ret) {
-		dev_err(dev, "failed to add IRQ chip: %d\n", ret);
-		return ret;
+	if (client->irq) {
+		ret = pm8008_irq_config(dev, client->irq, regmap, irq_chip_desc,
+					&irq_data);
+		if (ret)
+			return ret;
 	}
 
 	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, mfd_cells,

-- 
2.43.0

