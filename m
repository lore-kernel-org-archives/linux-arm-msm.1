Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603441;
	b=U6cJG0ziQPeh3+sXtqnIdUeC83bHzsLxT5ZyMJo0ENyozAswld0/vmPfP7KSKcrrn6UP
	 8M6aZLeTe9XoOWb5U2Nh8MEsrEw/2AXF8OygtjjK6AIP2ssijlsmJLlJeiKmVOpzIdPfU
	 Vf7tIClHPm1HZNBDwHEgTL4tYBpOSMfScjLv670rUNGJRoRf1HnajUZgrgWD5uWnedF/Y
	 D6b9v051dnHVIYqZBqmrQLvpFZbKiR6zqNcIba7tObeZGilTkVB1Y+ClePAjKg0vHANd3
	 UaOjfCJRZiUGBM1nCldSwp9AP4tt+LtFtIovnhoB3FypTPNfAlTxYktB2j3cDwvGzyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603441;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CM7nmynu9Cy8cvfhPzYbRth+Vfd4UM8XsDTBvBgOsiY=;
	b=z0owGKAsKKn5iaFxTK3vpS4uAZn0iJoFixosUEe3kNf2T54WQp0uplhNscGx9Zfyi8VT
	 0Mo6vXh0Lw05add44AZMYb6XXnN2oA7G4y6CBPLoBpgyExFtd3l4R8FgqRLtTSz45gEUN
	 UNJyg+2ijU1cmIFqZUf7BVOS7mXuHZl4yWgcRxt4V73VIzLMfX9z6Wfdc/3aHOcX+embw
	 pd7fyB9XXyU7u1O2ihpTwgrjMQO1rjBAsCec5ppk8CIhYoRgoVfZVe/eECWcFHKHUBnYR
	 TeuJXE7giXotB1i/dYDAugTGYgNgGpdU5G3dE+i4i9M+4y3uyyzQ/WlyrVwMiIz2blA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bJc7Fx51;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZgeDv6+k;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE1D8606A337
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE1D8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bJc7Fx51;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZgeDv6+k
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfowA2454368
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=CM7nmynu9Cy
	8cvfhPzYbRth+Vfd4UM8XsDTBvBgOsiY=; b=bJc7Fx51pNaBhE1a+IER+GQY1lQ
	gz/M9F/kAVQq5Pa7gr7beWAwH5c/ex1JwQPd8bucArd1Vp/a+yExgTMtyAkH1x4F
	/AKuKQQvN4mVo2Blfm9tA0DjocqZJrreBE+msXRvPsomWjbX0rAh3bbk4GCKeyCJ
	snDHM74m1F77i7uiavxWcpUmZkxY0AZYMafechicR4GDtlf5t40xNiQBJaggkd7N
	uMGCovbnD9n7PWAS0xNZ5h04ZZmFD9JqNXaxIrQXWGpkBehdbFYg/ivrcsJufc2Y
	lDu167Cbs60KNdQQTJfki7HHoD4qnAoHbfF3/EJc0EUlMIEDzEFNm6v8/XQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1x06-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:19 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd8852f043so105439137.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603439; x=1798208239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CM7nmynu9Cy8cvfhPzYbRth+Vfd4UM8XsDTBvBgOsiY=;
        b=ZgeDv6+kBv/Ysa3vcImfeJuYxI8USG20YNJ0Q2Y2AS0vAJTb+sLDu0VT6nCHmp44vM
         m77cndLsJ3n0o/2kO37cfYVB7getEx/rFF5/3lbGPtHQhQVC7nUgDU0eXBgzV58JtqHr
         YBUhCUhgHY3v7u70Z9sEGner2QdZdW2x2mt1n/6c2C0yJ6dPuTXNhl39sv7Z7+70EG5c
         y1CJ6ehaCfyM14EvteyIDAfz9yXhNv+iBVGPmzbuDoKurbkSI35Om1azeP3sqZKSV4yS
         o5B+HkCVnGEVoL0ritunPGkUWlSA0wPF6FvmaBPINGh3hU3L1ep0MgyzqjtL4Tscm6WD
         1sNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603439; x=1798208239;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CM7nmynu9Cy8cvfhPzYbRth+Vfd4UM8XsDTBvBgOsiY=;
        b=vi7VUXr53sEF3yy94PdKF1DKQNirgj4FZue/oEs5DhPcBiuIrDJZjRowPRpVD+pQyK
         HS0mIGjpoFV89EPjW+kVGiHrFdbtoWk1D7O8aRhQ7CXCtzHfnV4KlXXpc5Pht3Tvir/t
         9FBltZrSc7HWLUH/7ioCRlVvOE7PxidGF9KSVY3zA1/qqFtoAN/9dC5FlpJHFbplUPiP
         ns/AcOuX9+veFWRNv59g2DnOUErrOgv7RlKVsw4OgbmLDqNoeSjvfGIADXkwjg56PKnF
         07u6dA0LpwX2taGdqWpzV1mLTPOO+tiVonS3WfzQW2i5evTtUNodCS4XzfAKrsPpxQVU
         9gGQ==
X-Forwarded-Encrypted: i=1; AL+hErGdKGALmJLDWGgqY8PokT/xO9XJ/fkRxtO1FNU14C/I51xZXfoNj5orizujFTvu7KaVudAynaqBidlI8rxp@vger.kernel.org
X-Gm-Message-State: AB4q+uERoVBVVYxxK43PQ8rFcTLAjL6OoH454XKp29ws44tBLN9WK3dV
	AIIWtMq/Lcq/XWb8KKAD4m34+L8w5mkht5jlQ/M+K8Qeyj5jD3vLOXlm8lXhj3Nr46NFsK4OnTZ
	3kwBTGQvYZn1QKMaKlxyNW8Rw4mvz8nUR6w1tclZ+JR4j2u82oThJ/k97605fFRpm+Yjz
X-Gm-Gg: AZFdTZdzZxwwVarGS+IhH2AjQzJ6BZK4a1b8XzM2qkGIO3T/Q9DzvHNcehMN6QkSJpq
	N9+4XtQXrZ9IW+kBo7SXW0gzytWvHbjYrebH1u+LtYGtAhtSzA+dLueTzjM8Ma4v2+v3xKONZxJ
	onXdevn1s1nVt2sAUM58RxJd2VC8erL2H4/FNxgRv1HNbp6tejpamtFKzbAYnxFDMOXCPmuzmM8
	rHMX2a2NVo4yAwJqPcH2qPJqqfrocqPELgJ09sOomnM8U1w8Uzbp+2TeNZo0eP79dX01gPmcR0J
	ZxPdFQE9pSgRKRJqcr1gQ4wvGvEJqglZ+yhfWuGBvFKMYFyR3PFPgblN9aF03YoB8vM9uifyEgE
	3/LG8JFLXnd9a+3+grwrxpBtbIk38vFfVvFtYsrCzPnb2tTLCz45LGrS1rL9TuK+nEScE9sbcuX
	/XGgxd2v97
X-Received: by 2002:a05:6102:5792:b0:7d0:6cf3:d8f3 with SMTP id ada2fe7eead31-7dd7cfdaeb3mr814356137.18.1797603438885;
        Fri, 18 Dec 2026 06:17:18 -0800 (PST)
X-Received: by 2002:a05:6102:5792:b0:7d0:6cf3:d8f3 with SMTP id ada2fe7eead31-7dd7cfdaeb3mr814317137.18.1797603438430;
        Fri, 18 Dec 2026 06:17:18 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:17 -0800 (PST)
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
Subject: [PATCH v3 05/10] interconnect: qcom: cam-icc: add the SM8250 data
Date: Fri, 18 Dec 2026 16:16:59 +0200
Message-Id: <20261218141704.3506896-6-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-GUID: 5Su4Tn0y_34ymkG6wnkCL72wYvLdh0Ak
X-Proofpoint-ORIG-GUID: 5Su4Tn0y_34ymkG6wnkCL72wYvLdh0Ak
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXxHPE3WHDy0gk
 ZC+7b9lv81nnZRIWR57plzBvAmeAZImKbRIK4h68VzduxxlXyW/0pbUziedw9D+E2Zy0mBiNSIP
 RDI0WbU182MjhO5qPKVpGU5odu3s1Di8OVEtsuDOQOzRIEtoO4jtwdSAllHV06ZNstz8DwtjR1Z
 S7Ku5gw1dDDbLlSS32rCht7HkGUvcpQKEA91n+te3Yk9cllwTkSDlXFgJecL1hnO0lWkQ73MoCe
 TL9LrNIz3kQZnAuBntoahvF0O4pjvWVANRN+j2prBpE9MurBuJMgPCF1MlSYytuMlOhP3OjM9g8
 1m2vBHAl05m6dOMqNnhJe+SMgR6NWsqreQoRRgvYPyuVAUa4SsyFDFepyJNy3mETPek38Nm8QaJ
 AsG9wksx28+OnpnB38lQvkvQUBxTn6Nwp4a8/txEDXD6NT6UYVR3L+9PGJbcHV9f4G1UBHLACrt
 BeSOHXjSWYa7iiLhOjw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX1mGzt26++9zK
 rn+do1FHNeRCji3Ja95w0lDtENnp1WgoTmT45vJN1/zzgQn7i/bcTFMEgARcbPJyuBcm6JA/sG+
 w8zFTr851UIe9ugx9kcnvfj5TQn85zA=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b25406f cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=6NGj1owJ4An1Qiry0JEA:9 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

Add the SM8250 camera NoC nodes, MMCX rail, static QoS settings and
error interrupt sources. The port list, the rail levels and the QoS
values are taken from the downstream camera driver of this SoC.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/Makefile         |   2 +-
 drivers/interconnect/qcom/cam-icc-sm8250.c | 127 +++++++++++++++++++++
 drivers/interconnect/qcom/cam-icc.c        |   1 +
 drivers/interconnect/qcom/cam-icc.h        |   2 +
 4 files changed, 131 insertions(+), 1 deletion(-)
 create mode 100644 drivers/interconnect/qcom/cam-icc-sm8250.c

diff --git a/drivers/interconnect/qcom/Makefile b/drivers/interconnect/qcom/Makefile
index 06490e0d20fe..c2cecc63273d 100644
--- a/drivers/interconnect/qcom/Makefile
+++ b/drivers/interconnect/qcom/Makefile
@@ -4,7 +4,7 @@ obj-$(CONFIG_INTERCONNECT_QCOM) += interconnect_qcom.o
 
 interconnect_qcom-y			:= icc-common.o
 icc-bcm-voter-objs			:= bcm-voter.o
-qcom-cam-icc-objs			:= cam-icc.o
+qcom-cam-icc-objs			:= cam-icc.o cam-icc-sm8250.o
 qnoc-eliza-objs				:= eliza.o
 qnoc-glymur-objs			:= glymur.o
 qnoc-halliday-objs			:= halliday.o
diff --git a/drivers/interconnect/qcom/cam-icc-sm8250.c b/drivers/interconnect/qcom/cam-icc-sm8250.c
new file mode 100644
index 000000000000..89ca6a1b4055
--- /dev/null
+++ b/drivers/interconnect/qcom/cam-icc-sm8250.c
@@ -0,0 +1,127 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/pm_domain.h>
+
+#include <dt-bindings/interconnect/qcom,sm8250-camicc.h>
+
+#include "cam-icc.h"
+
+#define REG_CDM_NIU			0x0000
+#define REG_FD_NIU			0x0600
+#define REG_IFE_LINEAR_NIU		0x0a00
+#define REG_IFE_RDI_RD_NIU		0x1000
+#define REG_IFE_RDI_WR_NIU		0x1400
+#define REG_IFE_UBWC_STATS_NIU		0x1a00
+#define REG_IPE_0_RD_NIU		0x1e00
+#define REG_IPE_1_BPS_RD_NIU		0x2400
+#define REG_IPE_BPS_WR_NIU		0x2800
+#define REG_JPEG_NIU			0x2e00
+#define REG_SBM_FAULTINEN0_LOW		0x3840
+#define REG_SBM_FAULTINSTATUS0_LOW	0x3848
+#define REG_SBM_FLAGOUTCLR0_LOW		0x3880
+#define REG_ERL				0x7000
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
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_LINEAR_WR, "camnoc_ife_linear_wr", SM8250_CAMNOC_RT0_WR, 32),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RDI_WR, "camnoc_ife_rdi_wr", SM8250_CAMNOC_RT0_WR, 32),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RDI_RD, "camnoc_ife_rdi_rd", SM8250_CAMNOC_RT0_RD, 32),
+	CAMNOC_PORT(MASTER_CAMNOC_JPEG_WR, "camnoc_jpeg_wr", SM8250_CAMNOC_NRT0_WR, 16),
+	CAMNOC_PORT(MASTER_CAMNOC_JPEG_RD, "camnoc_jpeg_rd", SM8250_CAMNOC_NRT0_RD, 16),
+	{
+		.name = "camnoc_ahb",
+		.id = MASTER_CAMNOC_AHB,
+		.link = SLAVE_CAMNOC_AHB,
+	},
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_HF, "camnoc_hf", "hf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_SF, "camnoc_sf", "sf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_AHB, "camnoc_ahb_slv", "cfg"),
+	CAMNOC_INTERNAL(SM8250_CAMNOC_RT0_WR, "camnoc_rt0_wr", SLAVE_CAMNOC_HF, 64),
+	CAMNOC_INTERNAL(SM8250_CAMNOC_RT0_RD, "camnoc_rt0_rd", SLAVE_CAMNOC_HF, 64),
+	CAMNOC_INTERNAL(SM8250_CAMNOC_NRT0_WR, "camnoc_nrt0_wr", SLAVE_CAMNOC_SF, 64),
+	CAMNOC_INTERNAL(SM8250_CAMNOC_NRT0_RD, "camnoc_nrt0_rd", SLAVE_CAMNOC_SF, 64),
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
+	CAMNOC_QOS(REG_CDM_NIU, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(REG_FD_NIU, URGENCY_LOW, 0x33),
+	CAMNOC_QOS(REG_IFE_LINEAR_NIU, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(REG_IFE_LINEAR_NIU, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(REG_IFE_LINEAR_NIU, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(REG_IFE_LINEAR_NIU, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(REG_IFE_LINEAR_NIU, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(REG_IFE_RDI_RD_NIU, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(REG_IFE_RDI_RD_NIU, DANGERLUT_LOW, 0x0),
+	CAMNOC_QOS(REG_IFE_RDI_WR_NIU, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(REG_IFE_RDI_WR_NIU, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(REG_IFE_RDI_WR_NIU, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(REG_IFE_RDI_WR_NIU, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(REG_IFE_RDI_WR_NIU, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(REG_IFE_UBWC_STATS_NIU, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(REG_IFE_UBWC_STATS_NIU, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(REG_IFE_UBWC_STATS_NIU, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(REG_IFE_UBWC_STATS_NIU, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(REG_IFE_UBWC_STATS_NIU, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(REG_IPE_0_RD_NIU, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(REG_IPE_1_BPS_RD_NIU, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(REG_IPE_BPS_WR_NIU, PRIORITYLUT_LOW, 0x33333333),
+	CAMNOC_QOS(REG_IPE_BPS_WR_NIU, PRIORITYLUT_HIGH, 0x33333333),
+	CAMNOC_QOS(REG_IPE_BPS_WR_NIU, URGENCY_LOW, 0x30),
+	CAMNOC_QOS(REG_JPEG_NIU, PRIORITYLUT_LOW, 0x22222222),
+	CAMNOC_QOS(REG_JPEG_NIU, PRIORITYLUT_HIGH, 0x22222222),
+	CAMNOC_QOS(REG_JPEG_NIU, URGENCY_LOW, 0x22),
+};
+
+static const struct qcom_cam_icc_sbm sm8250_sbm = {
+	.enable_reg = REG_SBM_FAULTINEN0_LOW,
+	.status_reg = REG_SBM_FAULTINSTATUS0_LOW,
+	.clear_reg = REG_SBM_FLAGOUTCLR0_LOW,
+	.clear_val = BIT(0),
+};
+
+static const struct qcom_cam_icc_irq_err sm8250_irq_errs[] = {
+	CAMNOC_IRQ_ENC_ERR("ife_ubwc_stats encode", BIT(1), REG_IFE_UBWC_STATS_NIU, 1),
+	CAMNOC_IRQ_DEC_ERR("ipe1_bps_rd decode", BIT(2), REG_IPE_1_BPS_RD_NIU, 1),
+	CAMNOC_IRQ_DEC_ERR("ipe0_rd decode", BIT(3), REG_IPE_0_RD_NIU, 1),
+	CAMNOC_IRQ_ENC_ERR("ipe_bps_wr encode", BIT(4), REG_IPE_BPS_WR_NIU, 1),
+};
+
+static const struct qcom_cam_icc_erl sm8250_err_log = {
+	.base = REG_ERL,
+	.sbm_mask = BIT(0),
+};
+
+const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data = {
+	.rate_clk	= "axi",
+	.nodes		= sm8250_nodes,
+	.num_nodes	= ARRAY_SIZE(sm8250_nodes),
+	.num_ids	= SM8250_CAMNOC_NUM_NODES,
+	.ahb_id		= SLAVE_CAMNOC_AHB,
+	.rail_pd_data	= &sm8250_rail_pd_data,
+	.qos		= sm8250_qos,
+	.num_qos	= ARRAY_SIZE(sm8250_qos),
+	.sbm		= &sm8250_sbm,
+	.irq_errs	= sm8250_irq_errs,
+	.num_irq_errs	= ARRAY_SIZE(sm8250_irq_errs),
+	.err_logger	= &sm8250_err_log,
+};
diff --git a/drivers/interconnect/qcom/cam-icc.c b/drivers/interconnect/qcom/cam-icc.c
index 9ee547e9d016..a63094235f9d 100644
--- a/drivers/interconnect/qcom/cam-icc.c
+++ b/drivers/interconnect/qcom/cam-icc.c
@@ -512,6 +512,7 @@ static int qcom_cam_icc_opp_init(struct qcom_cam_icc *camnoc)
 }
 
 static const struct of_device_id qcom_cam_icc_of_match[] = {
+	{ .compatible = "qcom,sm8250-camicc", .data = &qcom_cam_icc_sm8250_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_cam_icc_of_match);
diff --git a/drivers/interconnect/qcom/cam-icc.h b/drivers/interconnect/qcom/cam-icc.h
index c1c923fe5f58..dfec4a4a5dda 100644
--- a/drivers/interconnect/qcom/cam-icc.h
+++ b/drivers/interconnect/qcom/cam-icc.h
@@ -122,4 +122,6 @@ struct qcom_cam_icc_data {
 		.clear_off = QCOM_CAM_ICC_ENCERRCLR_LOW,		\
 	}
 
+extern const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data;
+
 #endif
-- 
2.34.1

