Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370838;
	b=L+xYL5inoT8Ox/J/wn94fK2006wDUV4XdymiB1Tv31hdYb1GfjSKTKsA0PvgB4cN7F/B
	 ZR2hGALLkJb0emu375JsGbjQB1tykAdkH4J8N0H8KZrEVv84/csYk7i29KBO7ve9ippog
	 U6I/xB00lhTiziijn0zxcUJmAj39RtoUPHY9YTyalBFrN5PvxZuVpsaJ/eSDB3wQhfAxg
	 n/fbZx+x/L8l4VyYDuyEOIfK8LS89HGWNpCPK3/SGwf3h/L+NuD1UvHk0SIJ5S2oPpkIP
	 ws4839+8jLUtDjmAIDhXGsw88fiQEke7fqDsf+MYljLkIbFnfrsFoGDM0W6+2ygP8zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370838;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m1Nhu/vzO9zfY+UvqIlTtCxG0Jt18OpxE9stiBAkxmo=;
	b=jO2BGr4YJpWr/xeLR9RxVKVw6KFU+355y16wCJGOJV3DOFQbyIVTZBhPTBCddJ/RHjxw
	 mKA6dUe2taNj6vi6y2e1NBfpOQEt8ZhZOlD2q5fOgmQZMyVC/D9hKjX9kaed4g8zmOOZW
	 HdTbYwjxvA3TQm3sx+LHLkmyABLegVMJf7ZZ9uJVlENFuORgf9JuAH3zDw69KXeRq99/g
	 SYb1MnBEg6XdCZU/ogEZLK15ywohjfsevKQ5So7hr1jBUmBTyjua7jKrcsepq1YVjbIc3
	 J9HPef8q62/S1dVWX4Gu6rqGS/wZU6AMBSXnt6I5lCeAhqn5DY5M+zV+8e05XuLISSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLGmnX4d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dgAa1Ffn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3194B60A2615
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 07:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3194B60A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLGmnX4d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dgAa1Ffn
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45H3mQ2076824
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 07:53:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=m1Nhu/vzO9z
	fY+UvqIlTtCxG0Jt18OpxE9stiBAkxmo=; b=HLGmnX4dYdsFw58RgEeggkZj0lt
	BIh4B3wrPEpwkbR52bPMeiQTcnRzVRpwJ29zrXVKioug0Ho/sizfGlUV8Q9/Ak+R
	Fg4t2Ziraqw0uoJGCsxOCP+hlnFKHmUA+4DkZZZtNG4bDzY64/pWqTu0eAcStHY9
	HJm7/ziNAd3Nl44kqUNOgDTjhab3n9KmtcoMl/49elXjW0O90BiGJsnZOFzeFGRn
	sBB99yHP40I5x9DtwbK8jQtr3WEcu0yYmPhNCrZPPZtZ76MWN3E0Jz16CohP6NBS
	hRjc07n+k+qmXEoPVNFLnL76N1gV0qW4Z09gwVgJLWiQuLIQ1d1mnQq6c8g==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qgfc9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:57 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2d8e6fe02so555560137.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 23:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370836; x=1796975636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m1Nhu/vzO9zfY+UvqIlTtCxG0Jt18OpxE9stiBAkxmo=;
        b=dgAa1Ffn8xO6wI/BndaGGjfrdz1U1Hq6TdLB2+16j9UFLRU61in/LTA0qRSEBDnE6n
         BHjp2ZvMIyUjI0lh3daVOHALr8pSnnEvR9sKM/eymTg+UgfoEN9BPUng8/5dgebNvDCA
         LmXaWnVVbLCGugDPubK2KqnJbw0GXGgzKFw/iTC/4EGIHqiFzN0LSDzj8TiBsh749jK2
         Ao+NV3P8Nb33G7fGzy4u4tKU1n10zjc6GiyvveIgeuvXbqBVAQ2Ghs6zdhKjzRWQ8bEM
         eczlw7lPJ0N6VLwAWkMQZnR9Jm611NIXvS4vAAESuDNTriRL1Q6xaLB/jD0Zj8ItYXN4
         GWmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370836; x=1796975636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m1Nhu/vzO9zfY+UvqIlTtCxG0Jt18OpxE9stiBAkxmo=;
        b=WRpxRYKa1khmBlsaQxbuAqj2y+BVtGBs2wHpQ7WBvskqpdVlJC1CSJUitjB3SKHoQl
         CX10sliQhu7nO8cyOrDYHFr6UXUKlno8vSmVnW5c+bXpInU3De6t2mpzcX0xWWSkMrqi
         isOHHdyZTaUr5S8IVY13eYwEvFgAthti+5tpqnAp9bbwj2KwWT9ufN+iYyYAJORtGQMc
         WyRUtiklwId0Rd/57KGj5YBhJ7p1f1hLJh9ZNpVXnCdQTS1Kabhgv7dh5qm/Ig7645ek
         Atxr1IQizJnxeuLD0UFz7HcSqR+zKcV0PVROgSOu9BP6WeTQLmC3gdoGk9rUOgN+4zlD
         nmaA==
X-Forwarded-Encrypted: i=1; AL+hErHTaj1iPbIRZEjQ6batBCddsjlaUDcwP3AMT16KWoyUScoHVxQtFaZ3bP1lQUp3HqgpaiZnan3uitHmR1cu@vger.kernel.org
X-Gm-Message-State: APuU4Z8hR4GkGy+rTMKKSJrSfWAQVNMbxBRvB3ravsGoXuU471fUDvAd
	52UaHhUZyo3KlP48fonrNfbsSxVTybA3ROoSa0EN23PncUecYXh9Lw6Iy+8JRyUPRxxLklmUdRu
	6PWFFmd5nwJD2an5VQUtynBIH+EWNxKKITwpQWm4s6SNT0xYyAjCS0E6KvvToVNmdSiXS
X-Gm-Gg: AZFdTZe468uGjHl9UG6F8ytqDg3g90f5rG1pWd62NEcuzEbj0S0xE91aq10tGNZQ++w
	sndXzme37rSu2aVlUEdlve0dTyT9kB55/htA/eofv0AgA2N+rYe7jeZbqAUWiF97wa1eZJQEv2t
	CGWJOdAMHHlpJzxor2FN7lu3gcwrmYPX+WB7SnrowZ7VY2EH9M0yYOyPBHvU7VLQkwSLUyfiKXN
	bkwQESgJbPVLMyc8rMK5A1FGBDsbyNWqyLEwBp3CPSzWLV/fBq+aEPsLuPhuGa8TvlX2WQPxAGr
	7i/jdi2j4mAfoFW9bpEi8qOVJxxS+qNLtppeiSfAE4ZXcG+H5uxUcRhLj/WAQby/zLh1BMgKQJ/
	19p0rkYIMu78OOIbdeaLUrdGqdLjqyKSInc4/mqs8U4rOfOJYTk3KvsPG0GL+H4oSiS/PjzJr
X-Received: by 2002:a05:6102:2921:b0:7a5:391c:37ac with SMTP id ada2fe7eead31-7daec795f58mr856757137.10.1796370836422;
        Thu, 03 Dec 2026 23:53:56 -0800 (PST)
X-Received: by 2002:a05:6102:2921:b0:7a5:391c:37ac with SMTP id ada2fe7eead31-7daec795f58mr856727137.10.1796370835918;
        Thu, 03 Dec 2026 23:53:55 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:55 -0800 (PST)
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
Subject: [PATCH v2 06/10] media: qcom: cam-icc: add the SC7280 data
Date: Fri,  4 Dec 2026 09:53:35 +0200
Message-Id: <20261204075339.4077387-7-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b127195 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=DHg_8S4HXRWOrcByvV4A:9 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfXw9Wg+Yos+7Y+
 WYy2Bbk+ttxYaJycxAGGYdlhfeTkLjPlJNDcO/fNacrFiwBlLAbGE6BRNW6C1umNvbLnmVsHySg
 aeTvINmqw3XG+nuCFT7zSIGexMGNW2E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfXxBK/qPihKz5F
 pxeIZC9QtNaHFZLMrwnsmy7SbxOFcgsAwUdjAucYYBLGTolv/uxbn9owYQXX4s5Jsv53yCsiJMn
 JPYBESdtacPLVDxVIaL7m6H4VlW1QPx4DfY6Xf874dO/z7cHAS0OOhsQCg1XmAMJMwWJxIw50if
 A6BS8UcR+dPb8AC4DRgZi4XEaCSyr7yZ/H0BdtUcvFgx/TOhIj7DuDYyP850bDbMuQWQAuf1QB3
 xYkC7SHYQ4h9dVklK8UoZKaE5r1Lon0Y770RlsWeq3DEPkyJeOCZ+oz8RPmQ3hx8w3x/a/6m01g
 5TT+NJ+IbnQmqO/+hc1mfCzK+4jOlLB8Mt1eVkU59LfJfknY+4LIVUcbjc7BPsZuwlJYDH7aTUG
 bjSxWPV97kwon2VnmIaBh8pMq2GJ074RJqgGz/YYapXGHn/vmf8Yqh07eJSreiAGgA+ecYnfUEF
 sF07EZUe+7Nf0TGX0qg==
X-Proofpoint-GUID: G6i9y6Okc_AQg1FOGVPBKH7tJhxOZ8pK
X-Proofpoint-ORIG-GUID: G6i9y6Okc_AQg1FOGVPBKH7tJhxOZ8pK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040031

Add the SC7280 camera NoC nodes, CX rail, static QoS settings and
error interrupt sources. The port list, the rail levels and the QoS
values are taken from the downstream camera driver of this SoC.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/cam-icc/Makefile  |   2 +-
 .../platform/qcom/cam-icc/qcom-cam-icc-core.c |   1 +
 .../platform/qcom/cam-icc/qcom-cam-icc-core.h |   1 +
 .../qcom/cam-icc/qcom-cam-icc-sc7280.c        | 134 ++++++++++++++++++
 4 files changed, 137 insertions(+), 1 deletion(-)
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c

diff --git a/drivers/media/platform/qcom/cam-icc/Makefile b/drivers/media/platform/qcom/cam-icc/Makefile
index aa2acbe56285..346abef8c51c 100644
--- a/drivers/media/platform/qcom/cam-icc/Makefile
+++ b/drivers/media/platform/qcom/cam-icc/Makefile
@@ -1,4 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0-only
-qcom-cam-icc-y := qcom-cam-icc-core.o qcom-cam-icc-sm8250.o
+qcom-cam-icc-y := qcom-cam-icc-core.o qcom-cam-icc-sc7280.o qcom-cam-icc-sm8250.o
 
 obj-$(CONFIG_QCOM_CAM_ICC) += qcom-cam-icc.o
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
index 05086221728f..4aa5a0c76842 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
@@ -534,6 +534,7 @@ static int qcom_cam_icc_opp_init(struct qcom_cam_icc *camnoc)
 }
 
 static const struct of_device_id qcom_cam_icc_of_match[] = {
+	{ .compatible = "qcom,sc7280-cam-icc", .data = &qcom_cam_icc_sc7280_data },
 	{ .compatible = "qcom,sm8250-cam-icc", .data = &qcom_cam_icc_sm8250_data },
 	{ }
 };
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
index eb2852978bd3..9d4d60653404 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
@@ -124,6 +124,7 @@ struct qcom_cam_icc_data {
 		.clear_off = QCOM_CAM_ICC_##_type##ERRCLR_LOW,		\
 	}
 
+extern const struct qcom_cam_icc_data qcom_cam_icc_sc7280_data;
 extern const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data;
 
 #endif
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
new file mode 100644
index 000000000000..56a9459c047d
--- /dev/null
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
@@ -0,0 +1,134 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/pm_domain.h>
+
+#include <dt-bindings/interconnect/qcom,sc7280-cam-icc.h>
+
+#include "qcom-cam-icc-core.h"
+
+#define SC7280_NRT_NIU_2		0x2600
+#define SC7280_NRT_NIU_1		0x2a00
+#define SC7280_NRT_NIU_0		0x2e00
+#define SC7280_IFE_NIU_2		0x3600
+#define SC7280_IFE_NIU_0		0x3a00
+#define SC7280_CDM_NIU			0x4200
+#define SC7280_IFE_NIU_0_QOSGEN		0x4700
+#define SC7280_IFE_NIU_2_QOSGEN		0x4800
+#define SC7280_ERL			0x4f00
+#define SC7280_IFE_NIU_1_QOSGEN		0x5180
+#define SC7280_IFE_NIU_1		0x5400
+
+enum {
+	SC7280_CAMNOC_RT0_WR = SLAVE_CAMNOC_AHB + 1,
+	SC7280_CAMNOC_RT1_WR,
+	SC7280_CAMNOC_NRT0_WR,
+	SC7280_CAMNOC_NRT0_RD,
+	SC7280_CAMNOC_NUM_NODES,
+};
+
+static const struct qcom_cam_icc_node sc7280_nodes[] = {
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RDI_WR, "camnoc_ife_rdi_wr", SC7280_CAMNOC_RT0_WR),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_PIXEL_WR, "camnoc_ife_pixel_wr", SC7280_CAMNOC_RT1_WR),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE2_PIXEL_WR, "camnoc_ife2_pixel_wr", SC7280_CAMNOC_RT1_WR),
+	CAMNOC_PORT(MASTER_CAMNOC_JPEG_WR, "camnoc_jpeg_wr", SC7280_CAMNOC_NRT0_WR),
+	CAMNOC_PORT(MASTER_CAMNOC_JPEG_RD, "camnoc_jpeg_rd", SC7280_CAMNOC_NRT0_RD),
+	{
+		.name = "camnoc_ahb",
+		.id = MASTER_CAMNOC_AHB,
+		.link = SLAVE_CAMNOC_AHB,
+	},
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_HF, "camnoc_hf", "hf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_SF, "camnoc_sf", "sf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_AHB, "camnoc_ahb_slv", "cfg"),
+	CAMNOC_INTERNAL(SC7280_CAMNOC_RT0_WR, "camnoc_rt0_wr", SLAVE_CAMNOC_HF,
+			QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE),
+	CAMNOC_INTERNAL(SC7280_CAMNOC_RT1_WR, "camnoc_rt1_wr", SLAVE_CAMNOC_HF,
+			QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE),
+	CAMNOC_INTERNAL(SC7280_CAMNOC_NRT0_WR, "camnoc_nrt0_wr", SLAVE_CAMNOC_SF,
+			QCOM_CAM_ICC_MERGE_SUM),
+	CAMNOC_INTERNAL(SC7280_CAMNOC_NRT0_RD, "camnoc_nrt0_rd", SLAVE_CAMNOC_SF,
+			QCOM_CAM_ICC_MERGE_SUM),
+};
+
+static const char * const sc7280_rail_pd_names[] = { "cx" };
+
+static const struct dev_pm_domain_attach_data sc7280_rail_pd_data = {
+	.pd_names = sc7280_rail_pd_names,
+	.num_pd_names = ARRAY_SIZE(sc7280_rail_pd_names),
+	.pd_flags = PD_FLAG_REQUIRED_OPP,
+};
+
+static const struct qcom_cam_icc_qos sc7280_qos[] = {
+	CAMNOC_QOS(SC7280_CDM_NIU, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SC7280_IFE_NIU_2, PRIORITYLUT_LOW, 0x55554433),
+	CAMNOC_QOS(SC7280_IFE_NIU_2, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SC7280_IFE_NIU_2, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(SC7280_IFE_NIU_2, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SC7280_IFE_NIU_2, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SC7280_IFE_NIU_2_QOSGEN, MAINCTL_LOW, 0x2),
+	CAMNOC_QOS(SC7280_IFE_NIU_2_QOSGEN, SHAPING_LOW, 0x07070707),
+	CAMNOC_QOS(SC7280_IFE_NIU_2_QOSGEN, SHAPING_HIGH, 0x07070707),
+	CAMNOC_QOS(SC7280_IFE_NIU_0, PRIORITYLUT_LOW, 0x55554433),
+	CAMNOC_QOS(SC7280_IFE_NIU_0, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SC7280_IFE_NIU_0, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(SC7280_IFE_NIU_0, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SC7280_IFE_NIU_0, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SC7280_IFE_NIU_0, ENCCTL_LOW, 0x1),
+	CAMNOC_QOS(SC7280_IFE_NIU_0_QOSGEN, MAINCTL_LOW, 0x2),
+	CAMNOC_QOS(SC7280_IFE_NIU_0_QOSGEN, SHAPING_LOW, 0x07070707),
+	CAMNOC_QOS(SC7280_IFE_NIU_0_QOSGEN, SHAPING_HIGH, 0x07070707),
+	CAMNOC_QOS(SC7280_IFE_NIU_1, PRIORITYLUT_LOW, 0x55554433),
+	CAMNOC_QOS(SC7280_IFE_NIU_1, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SC7280_IFE_NIU_1, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(SC7280_IFE_NIU_1, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SC7280_IFE_NIU_1, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SC7280_IFE_NIU_1_QOSGEN, MAINCTL_LOW, 0x2),
+	CAMNOC_QOS(SC7280_IFE_NIU_1_QOSGEN, SHAPING_LOW, 0x07070707),
+	CAMNOC_QOS(SC7280_IFE_NIU_1_QOSGEN, SHAPING_HIGH, 0x07070707),
+	CAMNOC_QOS(SC7280_NRT_NIU_0, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SC7280_NRT_NIU_1, PRIORITYLUT_LOW, 0x33333333),
+	CAMNOC_QOS(SC7280_NRT_NIU_1, PRIORITYLUT_HIGH, 0x33333333),
+	CAMNOC_QOS(SC7280_NRT_NIU_1, URGENCY_LOW, 0x30),
+	CAMNOC_QOS(SC7280_NRT_NIU_2, PRIORITYLUT_LOW, 0x22222222),
+	CAMNOC_QOS(SC7280_NRT_NIU_2, PRIORITYLUT_HIGH, 0x22222222),
+	CAMNOC_QOS(SC7280_NRT_NIU_2, URGENCY_LOW, 0x22),
+};
+
+static const struct qcom_cam_icc_sbm sc7280_sbm = {
+	.enable_reg = 0x2240,
+	.status_reg = 0x2248,
+	.clear_reg = 0x2280,
+	.clear_val = 0x2,
+};
+
+static const struct qcom_cam_icc_irq_err sc7280_irq_errs[] = {
+	CAMNOC_IRQ_ERR("ife_niu_0 encode", BIT(1), SC7280_IFE_NIU_0, ENC, 1),
+	CAMNOC_IRQ_ERR("ife_niu_1 encode", BIT(2), SC7280_IFE_NIU_1, ENC, 1),
+	CAMNOC_IRQ_ERR("nrt_niu_0 decode", BIT(3), SC7280_NRT_NIU_0, DEC, 1),
+	CAMNOC_IRQ_ERR("nrt_niu_1 encode", BIT(4), SC7280_NRT_NIU_1, ENC, 1),
+};
+
+static const struct qcom_cam_icc_erl sc7280_err_log = {
+	.base = SC7280_ERL,
+	.sbm_mask = BIT(0),
+};
+
+const struct qcom_cam_icc_data qcom_cam_icc_sc7280_data = {
+	.rate_clk	= "camnoc_axi",
+	.nodes		= sc7280_nodes,
+	.num_nodes	= ARRAY_SIZE(sc7280_nodes),
+	.num_ids	= SC7280_CAMNOC_NUM_NODES,
+	.ahb_id		= SLAVE_CAMNOC_AHB,
+	.rail_pd_data	= &sc7280_rail_pd_data,
+	.qos		= sc7280_qos,
+	.num_qos	= ARRAY_SIZE(sc7280_qos),
+	.sbm		= &sc7280_sbm,
+	.irq_errs	= sc7280_irq_errs,
+	.num_irq_errs	= ARRAY_SIZE(sc7280_irq_errs),
+	.err_logger	= &sc7280_err_log,
+};
-- 
2.34.1

