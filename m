Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533246;
	b=ZLx4jlImnmlmwA5s4Huiy1SMhXwgirZyfXCUnVwETi8V+YUVf3pZM49dMvJ8/GSqwbax
	 sBhCwAyVyf1N9x6J2wkN09ZzY+qGT5Y7ZH+8WOvJcWnAE1O33jTJFJM6vcW3at28d3zf/
	 iUzXM4TNkd0q1vN65vDAbxsgRfcKnnBpADsRb+QTv4x6Bhw6jnx521O9QEF9R+S0hsQBC
	 IJSQTZ/+Z92hBjvj9tSJUseVZ56SFxSGK09wACOfV04F+JV1p8UjZG0U5Y+ezj2Nxjkvd
	 7ZbPJw2CzgJuWJLCou697XIQjg3i5p/zEE3hwfpOfTUEgXwyhJsG0xeAzxtjGVePbPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533246;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=heXjF8G9xl4SgBkBmZkQG8Na2OrsECoOvyMLNxnPMLM=;
	b=gU4yB3/gh1dskyMAVBVON6a+dJoy2pXhoc+k9TbqznxuYb/8WPo/OGBIqjsj/NCUXy7j
	 8ql6eXbhQPfhMwBuWUBBZmaNM69Xrj2ilJJSR+KBisIudPzVHh3tbC5zjQCzSF8k6F58h
	 DgLPW7MbfvX/Clg3NG91ONASIepeu/u48a5hexiPQJQnBeOUgoAtLqb0GLQG69+qOlUR4
	 FXg9oc6HvbWUpG/4K3mRXf0Z8EsX+tVL+u0DUIVXVYgWEbLWzCuSw+S5PVw1TomLPu6Lm
	 XObaUEoX50+9HN0xU0ffpsXf7SrahSIHhqKZifIoOb6yCDbQQa0zw0etzj/9+vTG0SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fmuxjdrI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QY4qmLsF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A8E606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00A8E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fmuxjdrI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QY4qmLsF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8kQ7045981
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:47:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=heXjF8G9xl4
	SgBkBmZkQG8Na2OrsECoOvyMLNxnPMLM=; b=fmuxjdrIjqbX6uiNHSoHUUK3Qe6
	LIQjmY07V4O0plpK7ozr+7soS6+UZMQJgcmJby3slIjMhphhjGDG4od0vgjygGdn
	9NWnsqikQ39iUQN4g92APe64LbdHwqvahUU1hSalv8HJkWwTL9N0/u/1RY9h58gg
	2XlEhs7scNXHACQzUTCjjVeWSLNzTZksR7MVOwIOnkSKZiOtdjlr6roAQuAoSLOq
	JQV2rq/FWEEjJUfcf5e37ATLThpzHwAuZ29Bb5fh5Rg/xyjmDzGvHk57vDEAKJ5M
	ew+ChnRjcd6Hpvde4zzurVj9GbGAKiEyi3r1JrB2pnvr6839DcF4pJxvZKg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgknb2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:47:24 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f20fbb4420so12511455ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:47:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533244; x=1798138044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=heXjF8G9xl4SgBkBmZkQG8Na2OrsECoOvyMLNxnPMLM=;
        b=QY4qmLsF71V+gfjTAwmR26eJ9tNsd8KTFepDlwX1cFQNqtytDGl2R/v/pIY2OCrq68
         MVYxYo8/TY7nzyS3/nlKwPTJDyj/feKOKCU5M+bvb0A3jktqJCVULUQxLbwYzouRifPc
         0wBjaMhH6parO5SvYOOaWtyao66yusgV8SeSJbDWSsbZVPPrvjuYbsHlHu14LEqMls/Y
         NF77VFTe6szyB0JxTyCPu8ZYVd41yHlBRIJoP6vs584+pIhp2rOKDr+LPHsjzBbj+DqT
         WEwD/6ayjF3NphLcmKJKGSTOLcb0JF7azxro4RfPsbAh3q1gqH1NG+cE2pW+ESnvJAJj
         z4tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533244; x=1798138044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=heXjF8G9xl4SgBkBmZkQG8Na2OrsECoOvyMLNxnPMLM=;
        b=wRkC6shw9qxNPXdwwTlTE70A6KGW/wVytbj+VcabLLaEEWtCaxGg65DB9bvExve3Va
         I/GKHZarQ86Ecaf9iXT12u1VKIQKRDMcXGTA+g67xHnXqFT29edDKK3q7ph6J19Ur2+P
         YtGGcUsvkJXM4g+iNBAC7rl9vJnD0x+QtPMzOlsG1e2cKdvMK79R/H1uLEgZeLhYXR5N
         Hf1GS1QI3aaiVnaAnX8nNg+JUd5gSsC6MECSU40EdoHMF/gJa/4m93QG874omvImaLLw
         NzlkOJyuiszG3Dm3PlWTeYqDCEaDpThl8DfaAGOEGnQtXG1+MzyvPpa11LK03RyvNGFO
         EH6Q==
X-Forwarded-Encrypted: i=1; AL+hErEEymfpK8lyEGbCduAzPczaicaPCOnKE+1LhQNCN5DIY1bJdmoKcC+EndBeg+dVywrNkbhJTH0gUCAeymgw@vger.kernel.org
X-Gm-Message-State: AB4q+uHox00q6YOMwUlJoOVvJza7dUJzI06Nj7rxYSrVPrqXN1zmZNWE
	NVuDc4gtivVA0TPMff2L/96uB7f3FNnelGtx1ooCB4C69xVAt4WNf4rWSFJCdq2+bOMlwlrW5nz
	d/ey3rxLUzO1vKM2zi1f8T9VUCAKjSVLm0TxEvLzkMdX2j3cxQYjeWVjk4vu44weFoas2
X-Gm-Gg: AZFdTZeU7fvE9HtrAhlC3JwLbJbdCVnUIdv53TVPWUXGrlZmTtCUNLi8Ki2Pf2QHKcz
	r6IsRy9JhLPtAmqiEh6J4c5urBrL3cqrFkUIF7evHQfL0BF4r/Ye2+xI/fmsLEKOqITDBR9V06R
	JL/jGUK4HQ6YEUyghABxXrTz0qtPtQc/JSkqZNFLYvw48hgKUbDQPUsxjBVILiAuhyg3JKvF5MX
	S88qkPy42l9dCEBiNgutNfu+MOCQgwHgKP8mpu7uSg+uA/+ISU9P4nnmDFzTZAOrtgp7ql/EGkh
	pskR5TnTHEMGT007ID8DuyX122qj6AVolNtBk0RgOwEk4Wgru+ftjeDp6rBPJ7hixpUQqJ9C4Ad
	HR9+wmOAXH3X+hzhRYJUcVcFnrJeFTVT90i8H9v9/Wqush+JNFIwqFTq95YBb1oXaHy0Nn3oCLn
	1DfQGfMfPtIGx1
X-Received: by 2002:a17:902:c94a:b0:2f3:e277:448c with SMTP id d9443c01a7336-2f548eb7122mr18641435ad.35.1797533243951;
        Thu, 17 Dec 2026 10:47:23 -0800 (PST)
X-Received: by 2002:a17:902:c94a:b0:2f3:e277:448c with SMTP id d9443c01a7336-2f548eb7122mr18641265ad.35.1797533243440;
        Thu, 17 Dec 2026 10:47:23 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.47.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:47:23 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Philipp Zabel <p.zabel@pengutronix.de>
Subject: [PATCH 03/36] media: qcom: av1e: Get the clocks and resets
Date: Fri, 18 Dec 2026 00:15:51 +0530
Message-ID: <20261217184700.2460913-4-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: ujIILcKLABpF4EzTi6yy7J2L8z4A37w6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXziIDTTpSvw/e
 JoFfEW9X+65SJWZCNwloE7P7SHyeMkZ8enjZ3udbktEjJQGBFwgy5rvp+s0kjjHpL2tgb4DYyUj
 V1MHkjy66EZi7/PD7yuruvJjVEMLZxifFg+OXwBeYU038D4sIlIX+wikomEEsXe4UeH2Xm9/cvt
 sIxymdoeWKe+Gx+5VNnvLpcSVt9BPuRk/qy+pkS6T2PDzvTclJTKeRz3EF+wrhd8PGP74j9ItJO
 Ppw21+FN95uLJfcR8Tok5SXYBMsJlZ4Xq7l0w1hXM+auMDFSPCkDi6qAsYX4VvqDY+SGH9qWvsj
 VrsCsR/sYN9MN28FDNlfhfuSTSinhG3oRXqdRmq+NstKV444YXZQSO4Q9lnagqDvdh8NllELACI
 Ag3iEtPY9geT2HRMOb+a6PWMKricC6yFt/Vp4crruXwko+QneL7JTI6XTqy/LZDsuZwfLd0mSsT
 GWAYBKjB8bzTX2QNvkw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX1nXqY7w1j4YY
 D8unZXyjdbkS0oc2pXReK846vPyzwULqwrXrt/teZQPz3Atq5eI6IeRbBI5O/NFIZaO11TDBx6P
 PdWGoc0OFSlk2yDFgQcC57tDkrhQPXw=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b242e3c cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=9jfhBSbsR7aIG3yBOv8A:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: ujIILcKLABpF4EzTi6yy7J2L8z4A37w6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

Take the clocks and the block resets named in the binding at probe.
A DT that misses one of them now fails probe instead of failing later
when the block is powered on.

The clock and reset names are fixed by the binding, so they are tables
in the driver.

The clocks and resets are not used yet; they are enabled and pulsed by
the power on sequence, which comes later in the series.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_core.h  | 13 ++++
 drivers/media/platform/qcom/av1e/av1e_probe.c | 64 +++++++++++++++++++
 2 files changed, 77 insertions(+)

diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index a19088a09a2f..9c8d44b2b6a9 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -6,8 +6,16 @@
 #ifndef __AV1E_CORE_H__
 #define __AV1E_CORE_H__
 
+#include <linux/reset.h>
+
 struct device;
 
+/* Clocks, named in av1e_clk_names[] */
+#define AV1E_NUM_CLKS				10
+
+/* Block resets, named in av1e_reset_names[] */
+#define AV1E_NUM_RESETS				5
+
 /*
  * struct av1e_core - AV1E core
  *
@@ -15,12 +23,17 @@ struct device;
  * @ubwc_base: UBWC_RD block (DT "ubwc-rd", wrapper offset 0x40000)
  * @ps_base: Wave6 PS block (DT "ps", wrapper offset 0x100000). The register
  *	offsets are all relative to the wrapper.
+ * @clock_tbl/@clk_count: clocks named in av1e_clk_names[]
+ * @resets: block resets named in av1e_reset_names[]
  */
 struct av1e_core {
 	struct device *dev;
 	void __iomem *reg_base;
 	void __iomem *ubwc_base;
 	void __iomem *ps_base;
+	struct clk_bulk_data *clock_tbl;
+	u32 clk_count;
+	struct reset_control_bulk_data *resets;
 };
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index b1cf075431fe..6f6803dd2e1b 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -3,12 +3,68 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
+#include <linux/clk.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/reset.h>
 
 #include "av1e_core.h"
 
+/* Names from qcom,glymur-av1e.yaml, enabled in this order */
+static const char * const av1e_clk_names[AV1E_NUM_CLKS] = {
+	"axi",
+	"qmip-ahb",
+	"iface",
+	"core",
+	"core-axi",
+	"noc-xo",
+	"gdsc-noc-ahb",
+	"noc-core-axi",
+	"noc-ahb",
+	"core-apb",
+};
+
+static int av1e_init_clocks(struct av1e_core *core)
+{
+	u32 i;
+
+	core->clock_tbl = devm_kcalloc(core->dev, AV1E_NUM_CLKS, sizeof(*core->clock_tbl),
+				       GFP_KERNEL);
+	if (!core->clock_tbl)
+		return -ENOMEM;
+
+	for (i = 0; i < AV1E_NUM_CLKS; i++)
+		core->clock_tbl[i].id = av1e_clk_names[i];
+	core->clk_count = AV1E_NUM_CLKS;
+
+	return devm_clk_bulk_get(core->dev, AV1E_NUM_CLKS, core->clock_tbl);
+}
+
+static const char * const av1e_reset_names[AV1E_NUM_RESETS] = {
+	"core",
+	"core-axi",
+	"gdsc-noc-ahb",
+	"noc-core-axi",
+	"noc-xo",
+};
+
+static int av1e_init_resets(struct av1e_core *core)
+{
+	u32 i;
+
+	core->resets = devm_kcalloc(core->dev, AV1E_NUM_RESETS, sizeof(*core->resets),
+				    GFP_KERNEL);
+	if (!core->resets)
+		return -ENOMEM;
+
+	for (i = 0; i < AV1E_NUM_RESETS; i++)
+		core->resets[i].id = av1e_reset_names[i];
+
+	return devm_reset_control_bulk_get_exclusive(core->dev, AV1E_NUM_RESETS,
+						     core->resets);
+}
+
 /*
  * Glymur DT splits the wrapper around the AV1ECC block at 0x20000:
  * "top-noc", "ubwc-rd" and "ps".
@@ -43,6 +99,14 @@ static int av1e_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = av1e_init_clocks(core);
+	if (ret)
+		return ret;
+
+	ret = av1e_init_resets(core);
+	if (ret)
+		return ret;
+
 	platform_set_drvdata(pdev, core);
 
 	return 0;
-- 
2.43.0

