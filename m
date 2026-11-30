Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035812;
	b=VM53sWxUPVSlYRKqClI08ZWQU6oDBOQjKZO5fd8yDo0Zr5O/qNTnaWEjc/P7v0dSSEIh
	 12gPB3YSlPHht5C/voAEKIXHtTMMIGSiTD6I2FZ2IKLGHFeK2757bal/nJteYK4DqNady
	 f5Wifi6EWsuHzrn5VXN46dl9OWBM835Inhs8oPyzFJV2EREXT78BGsXJODFkLK2Cry6x/
	 p3cpay5u4Ms9Fryf61NnDGYsKBZLb8ySlumGa5qfVGYR1KZEvAaSVWI6xi7AO6gRP9Vpj
	 U3mMoF01TiOC3dQ/801oguO9H+xD15TWTBpQx0/LUhyecg8OeI7HF7QwL0CMXQspX9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=atpUgXtDbBbOIsvyiBgExz47p8EwC7fpH8mqI5EZwZ0=;
	b=lh5A/NFMYJzxZV6uCnYgHg4Ze9ZtmNEYUUwwQFBC0yGHK8cuGs2V7qLrhjXVM82r544k
	 KJqLNT7RgZ61/uRtBb7AXH3cKHA8nnK5M1hQy7oyCuiMoqtjs0WXr47Irm+P88+b1zBus
	 +dQO289LFqcHa8n5JZpe04rO1LTtcuegJsTW5bTU4h4U3EW+DLcRvQTZWMgZnXICRm1qc
	 wiMbDal0rizCK/aV5jUP9SCC0f9wv5VXItnfx/CVmJvB3w21JFFk/NEXYjoRXolHGMWJW
	 GyLM+PLXcEy4EhsMiSfpV+BGSQwgu3nh7ZFcYIypXFtzMEU9gdOZp/SlMFZSby94erA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YpWIrVTe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iM2ZeGzs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FDA606A688
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36FDA606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YpWIrVTe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iM2ZeGzs
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAHtIA1969800
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=atpUgXtDbBb
	OIsvyiBgExz47p8EwC7fpH8mqI5EZwZ0=; b=YpWIrVTe0K4dOdU6GxZ4yaj8PA0
	L/p5KWn4jThyYwf0xTdNmeZjgoXVVw2Z9z2sGlRcEvMh7Ve0mcX4wHbCu+QyNSV7
	IfkaLaqbm47WaUy56E+5W+dXO7W42cmcDNI7ZcNhVr3f2wxW7nRR88HZ+tf+QDRa
	l6c3jre5zeooPCuOj5KmkxgNAWzIFnSNLyCSWWQkOu5dJHhfMpE/2rd+rJ8LoBVs
	MTnoWGMoYgn03KuXqEQ+8SG2P8PIosxEUdXX6PY34ti0u5VWNg3x4Bji2JdC1lnU
	9q2onyD+Vw2RE541ne2ciJ5nPiHRpg+sZyGXZlMBxAoq4NziR9+B6DNMUag==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793g3nu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:10 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5364f562140so190754491cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 02:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035809; x=1796640609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=atpUgXtDbBbOIsvyiBgExz47p8EwC7fpH8mqI5EZwZ0=;
        b=iM2ZeGzsHOTuFv19K7vHKjpG5Pb7Z3uNPoNxRLkq9KlBvz8a0rAURJ8aQxcjI/zPNJ
         587/GwAE2MKEqPyUD7sqoM4IQr1A0Um74U1apWSd0Y6fQvfPrUAxDIqZBi0+hR8k1OXB
         OhydvGKJ2KGxj2FIlIcswWVB3uc6Q2uPBmb5HjkD3LUQ/m3eE5WkxS6nj1Wqy6sn54Ej
         W5DoCTb2o9MlL4bYfUsdp/1ZSGZlsPwzhMGGQH0h5IEPhDuVuB1aOa7NfKOoiT7ERDwM
         GfnzLOjbLixYSVXuFRoY06aghoJkj7qvdujhZ3IDakn7eDE/d+4qsFKDC7MMi7BCcHvF
         wCIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035809; x=1796640609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=atpUgXtDbBbOIsvyiBgExz47p8EwC7fpH8mqI5EZwZ0=;
        b=rffji0NszxJsPtJoxSXsldXzNEJoYpcffFJAhOKFK5XKc3nwphYgbexWX44NC3SDUy
         bHO1B1QlxtWsgdzIRH+DFjzG6kwdRH8y6I/6Gg05cdnT8AkbwhKY/DavK6bySQ32X2uq
         5AlDNp7TLg2iyFtpjp3zU610tcJ3T+lseTr5sNG7qYiOhuhgFsZ60czhTNzJXVK+K7zD
         M3wn3wH/xU4b10WIepGTHvryNxd/gWxqanSCQB/m2c1CjIx30q+jAaKbLWB4beynMjNN
         l2DCFxCCxF2JcuQ/LeFgB7XS19WG7iYfUAUO+7croAUJk+CT6ATepT5Y314TQiBeQ3QK
         P1Og==
X-Forwarded-Encrypted: i=1; AL+hErGKn+u+vb2przZ7w2B9YPXCWbigmNnOvkOeWg8bxNgz7JbOXDXGxcq2lhmgeQhHBfO0P++lmIWjWoiiIOhR@vger.kernel.org
X-Gm-Message-State: APuU4Z/1c1F1xu1fh9xZ3cvkfq+HtWGHPIdRpmygiR6zlTWfy7PAD9pq
	x8I7PGS4t4VqlaRIp6Hv+N1ldotKI3GmNEohvnl3bTsSLTVQsvJ6sUe24VAnYon0eibUdY7ll1h
	iKKuPcFiisrRzXQUn9/Un1HJKY8I6Jymb46uhU7R0cpQjc5b37lsTRogubh1Kq2+9coSI
X-Gm-Gg: AZFdTZcKt/+RYq6CmpIhrnmv3WxB3GmCiOibhm0fYoLZ4/0ivNB+Q4ZZWsMmc6jTH7p
	U4vjBTOlkt9Tb79HetNyXa9zyQ9RBwJEAeJI1BjaPXxJS3DaSNaCXU6U3sZ9bWkE+vKnaJqhhRo
	b2Brjk6hfz/vQlB+zJG09rQxVcglT01Lku58Wy5W0NKqEsl79oTEjgK4fEV7CSStcws4NdszE6P
	lv70YaCkrWnKvtk9jLJRm2VCNuJv0iXNFxKZ1YGRz1B4U90vTduchAU+EEz/e4/R/qW+WiYTpIF
	qIRo3KJf4NTaYCPrgHNt+tkd0jKy+4a4jfmsS0Ul/v02d/dOT9vprDDMJBmIfzG0vWVdPnaQ5E6
	Z2aDo+5WfrJFR3wrPI/qU4UcYSxKjOP7q2pVL2hbVHn4Wmzbv7zl6qZeZgFl0FTEaFNc3XaCnrQ
	==
X-Received: by 2002:ac8:5a43:0:b0:549:bbb2:d050 with SMTP id d75a77b69052e-55d6fce6cdbmr623121361cf.18.1796035809486;
        Mon, 30 Nov 2026 02:50:09 -0800 (PST)
X-Received: by 2002:ac8:5a43:0:b0:549:bbb2:d050 with SMTP id d75a77b69052e-55d6fce6cdbmr623120961cf.18.1796035808977;
        Mon, 30 Nov 2026 02:50:08 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:08 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 05/10] media: qcom: cam-icc: add the SM8250 data
Date: Mon, 30 Nov 2026 12:49:50 +0200
Message-Id: <20261130104955.1288089-6-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXzWphwCoMVeZb
 XxcG7uYzK/jhMy5ClGmxa8xyE9Yp28bSaWZs3+2l1n/3IRi3ZCV5Tlnud3F++dxeWFI6DETNX/E
 x0hexag608CPfXmc7ZXizv3KVzBwLAs=
X-Proofpoint-ORIG-GUID: QuVBqw73pU2lgEA23sbiY-LVbk2ALKN4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXyqr9hLsZycsJ
 XgaPOW+gcW4qbP3xm0csXARcoa1GEvLKWCSrXgZRY5TAdU72fdpQyz1WkjRVwIcsi/rvZnqM3y8
 itbQVL5z37bdubxG+fcxxSj+cgdv4mHXvtLrswR0p+D/EqxZ8wqEM8goJxsUjQ8/EDOERW60iVh
 mHR4VYaO7Zz939TrZBKqwiPx9dEslspPUaII/4+4YhJLZnR5rgYa6BUGPP4VAz7XceU9ZQySbwS
 oOjuAgVaTLU4qpfMK6GMKcoGu3+QIHfp0ikO5KGiwjYnC/pZmnvIOfuRQ509Uxa8nYAmATO3xR4
 moNhdL8BTup/LoZrIxPAn240ppeHPg+b7J/qM6iRuDdXJfsiEh8G5iZOxYuUGMcxUN7hCmu14nH
 x3JVxJi71z67DZjmAPndNxNrikI8cA9KAV0t1l3lnj4yNUcr5DkDx0aSlFEpiktb8fx7F7JIuGg
 aMoL9429o9b1usggb6g==
X-Proofpoint-GUID: QuVBqw73pU2lgEA23sbiY-LVbk2ALKN4
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d54e2 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=lpXxKjWkeYkCnsZDoSMA:9 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the SM8250 camera NoC nodes, AHB levels, MMCX rail, static QoS
settings and error interrupt sources. The port list, the AHB levels,
the rail levels and the QoS values are taken from the downstream camera
driver of this SoC.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/cam-icc/Makefile  |   2 +-
 .../platform/qcom/cam-icc/qcom-cam-icc-core.c |   1 +
 .../platform/qcom/cam-icc/qcom-cam-icc-core.h |   2 +
 .../qcom/cam-icc/qcom-cam-icc-sm8250.c        | 136 ++++++++++++++++++
 4 files changed, 140 insertions(+), 1 deletion(-)
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c

diff --git a/drivers/media/platform/qcom/cam-icc/Makefile b/drivers/media/platform/qcom/cam-icc/Makefile
index 4d1cbf60fea0..aa2acbe56285 100644
--- a/drivers/media/platform/qcom/cam-icc/Makefile
+++ b/drivers/media/platform/qcom/cam-icc/Makefile
@@ -1,4 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0-only
-qcom-cam-icc-y := qcom-cam-icc-core.o
+qcom-cam-icc-y := qcom-cam-icc-core.o qcom-cam-icc-sm8250.o
 
 obj-$(CONFIG_QCOM_CAM_ICC) += qcom-cam-icc.o
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
index beb0ee0cad7a..0f49e8644de8 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
@@ -493,6 +493,7 @@ static int qcom_cam_icc_opp_init(struct qcom_cam_icc *camnoc)
 }
 
 static const struct of_device_id qcom_cam_icc_of_match[] = {
+	{ .compatible = "qcom,sm8250-cam-icc", .data = &qcom_cam_icc_sm8250_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_cam_icc_of_match);
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
index 0de2aff3fe95..0ab90d22a6fd 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
@@ -139,4 +139,6 @@ struct qcom_cam_icc_data {
 		.clear_off = QCOM_CAM_ICC_##_type##ERRCLR_LOW,		\
 	}
 
+extern const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data;
+
 #endif
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
new file mode 100644
index 000000000000..4a74fc71de67
--- /dev/null
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
@@ -0,0 +1,136 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/pm_domain.h>
+
+#include <dt-bindings/interconnect/qcom,sm8250-cam-icc.h>
+
+#include "qcom-cam-icc-core.h"
+
+#define SM8250_CDM		0x0000
+#define SM8250_FD		0x0600
+#define SM8250_IFE_LINEAR	0x0a00
+#define SM8250_IFE_RDI_RD	0x1000
+#define SM8250_IFE_RDI_WR	0x1400
+#define SM8250_IFE_UBWC_STATS	0x1a00
+#define SM8250_IPE0_RD		0x1e00
+#define SM8250_IPE1_BPS_RD	0x2400
+#define SM8250_IPE_BPS_WR	0x2800
+#define SM8250_JPEG		0x2e00
+
+enum {
+	SM8250_CAMNOC_RT0_WR = SLAVE_CAMNOC_AHB + 1,
+	SM8250_CAMNOC_RT0_RD,
+	SM8250_CAMNOC_NRT0_WR,
+	SM8250_CAMNOC_NRT0_RD,
+	SM8250_CAMNOC_NUM_NODES,
+};
+
+static const struct qcom_cam_icc_node sm8250_nodes[] = {
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_LINEAR_WR, "camnoc_ife_linear_wr", SM8250_CAMNOC_RT0_WR),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RDI_WR, "camnoc_ife_rdi_wr", SM8250_CAMNOC_RT0_WR),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RDI_RD, "camnoc_ife_rdi_rd", SM8250_CAMNOC_RT0_RD),
+	CAMNOC_PORT(MASTER_CAMNOC_JPEG_WR, "camnoc_jpeg_wr", SM8250_CAMNOC_NRT0_WR),
+	CAMNOC_PORT(MASTER_CAMNOC_JPEG_RD, "camnoc_jpeg_rd", SM8250_CAMNOC_NRT0_RD),
+	{
+		.name = "camnoc_ahb",
+		.id = MASTER_CAMNOC_AHB,
+		.num_links = 1,
+		.links = { SLAVE_CAMNOC_AHB },
+	},
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_HF, "camnoc_hf", "hf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_SF, "camnoc_sf", "sf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_AHB, "camnoc_ahb_slv", "cfg"),
+	CAMNOC_INTERNAL(SM8250_CAMNOC_RT0_WR, "camnoc_rt0_wr", SLAVE_CAMNOC_HF,
+			QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE),
+	CAMNOC_INTERNAL(SM8250_CAMNOC_RT0_RD, "camnoc_rt0_rd", SLAVE_CAMNOC_HF,
+			QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE),
+	CAMNOC_INTERNAL(SM8250_CAMNOC_NRT0_WR, "camnoc_nrt0_wr", SLAVE_CAMNOC_SF,
+			QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE),
+	CAMNOC_INTERNAL(SM8250_CAMNOC_NRT0_RD, "camnoc_nrt0_rd", SLAVE_CAMNOC_SF,
+			QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE),
+};
+
+static const struct qcom_cam_icc_ahb_level sm8250_ahb_levels[] = {
+	{ .cfg_kbps = 76800,	.slow_ahb_rate = 80000000 },
+	{ .cfg_kbps = 150000,	.slow_ahb_rate = 80000000 },
+	{ .cfg_kbps = 300000,	.slow_ahb_rate = 80000000 },
+};
+
+static const char * const sm8250_rail_pd_names[] = { "mmcx" };
+
+static const struct dev_pm_domain_attach_data sm8250_rail_pd_data = {
+	.pd_names = sm8250_rail_pd_names,
+	.num_pd_names = ARRAY_SIZE(sm8250_rail_pd_names),
+	.pd_flags = PD_FLAG_REQUIRED_OPP,
+};
+
+static const struct qcom_cam_icc_qos sm8250_qos[] = {
+	CAMNOC_QOS(SM8250_CDM, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SM8250_FD, URGENCY_LOW, 0x33),
+	CAMNOC_QOS(SM8250_IFE_LINEAR, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(SM8250_IFE_LINEAR, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SM8250_IFE_LINEAR, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(SM8250_IFE_LINEAR, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SM8250_IFE_LINEAR, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SM8250_IFE_RDI_RD, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SM8250_IFE_RDI_RD, DANGERLUT_LOW, 0x0),
+	CAMNOC_QOS(SM8250_IFE_RDI_WR, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(SM8250_IFE_RDI_WR, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SM8250_IFE_RDI_WR, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(SM8250_IFE_RDI_WR, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SM8250_IFE_RDI_WR, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SM8250_IFE_UBWC_STATS, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(SM8250_IFE_UBWC_STATS, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SM8250_IFE_UBWC_STATS, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(SM8250_IFE_UBWC_STATS, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SM8250_IFE_UBWC_STATS, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SM8250_IPE0_RD, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SM8250_IPE1_BPS_RD, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SM8250_IPE_BPS_WR, PRIORITYLUT_LOW, 0x33333333),
+	CAMNOC_QOS(SM8250_IPE_BPS_WR, PRIORITYLUT_HIGH, 0x33333333),
+	CAMNOC_QOS(SM8250_IPE_BPS_WR, URGENCY_LOW, 0x30),
+	CAMNOC_QOS(SM8250_JPEG, PRIORITYLUT_LOW, 0x22222222),
+	CAMNOC_QOS(SM8250_JPEG, PRIORITYLUT_HIGH, 0x22222222),
+	CAMNOC_QOS(SM8250_JPEG, URGENCY_LOW, 0x22),
+};
+
+static const struct qcom_cam_icc_sbm sm8250_sbm = {
+	.enable_reg = 0x3840,
+	.status_reg = 0x3848,
+	.clear_reg = 0x3880,
+	.clear_val = 0x1,
+};
+
+static const struct qcom_cam_icc_irq_err sm8250_irq_errs[] = {
+	CAMNOC_IRQ_ERR("ife_ubwc_stats encode", BIT(1), SM8250_IFE_UBWC_STATS, ENC, 1),
+	CAMNOC_IRQ_ERR("ipe1_bps_rd decode", BIT(2), SM8250_IPE1_BPS_RD, DEC, 1),
+	CAMNOC_IRQ_ERR("ipe0_rd decode", BIT(3), SM8250_IPE0_RD, DEC, 1),
+	CAMNOC_IRQ_ERR("ipe_bps_wr encode", BIT(4), SM8250_IPE_BPS_WR, ENC, 1),
+};
+
+static const struct qcom_cam_icc_erl sm8250_erl = {
+	.base = 0x7000,
+	.sbm_mask = BIT(0),
+};
+
+const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data = {
+	.rate_clk	= "camnoc_axi",
+	.nodes		= sm8250_nodes,
+	.num_nodes	= ARRAY_SIZE(sm8250_nodes),
+	.num_ids	= SM8250_CAMNOC_NUM_NODES,
+	.ahb_levels	= sm8250_ahb_levels,
+	.num_ahb_levels	= ARRAY_SIZE(sm8250_ahb_levels),
+	.ahb_id		= SLAVE_CAMNOC_AHB,
+	.rail_pd_data	= &sm8250_rail_pd_data,
+	.qos		= sm8250_qos,
+	.num_qos	= ARRAY_SIZE(sm8250_qos),
+	.sbm		= &sm8250_sbm,
+	.irq_errs	= sm8250_irq_errs,
+	.num_irq_errs	= ARRAY_SIZE(sm8250_irq_errs),
+	.erl		= &sm8250_erl,
+};
-- 
2.25.1

