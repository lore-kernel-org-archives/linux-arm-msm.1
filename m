Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533269;
	b=lQduJ88yLDXnkjN//THr3R0Yvsp/1LockLB+Mntl/bUyG8pwzzkTG803cVIeY3s6Luhz
	 oJNoJSKpXkphJuKhAx/4ouL2HEvSU4RfeSbSq9lnXUbSAqOqv7gbNTjWeeN44ZEDUzhQ8
	 KFyBo/in6qfxfBN/Cq33xHlK//A8g4RO6f7Pa5j9dO5G48Glqdro187sBgzsuEALApLvQ
	 R2XkT22WndRhHM7udxISeb/JCJ5zDUWpZq2raKXTF2XX5d0UFXwwxwXcSE+pZJkDZxzYb
	 jMi8karJezpnmqaMPF0vMhj4fWYOpfUatb1M/Y59Gbt3sTi/+GOSvhozcRiIHHKL/dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rF6JrPntEh9pIXhXfhRjZLTEAU3zdGzHEIJr1G3wFpM=;
	b=KSt9cHHK/jhKv8jInEwAfrMzl2HWA/tXaXYQup/in55f7I3/06/rH1U+2ud2wf9xZJ51
	 VWhoU9XaYRnC7P6wVlFUlc4fxjutZss8CGhWgEd9jxdMENpz3Mw3Cm7T4SLoen/PbYfFL
	 j9kkeKXSpJ+9f22HE6yj+oU87KPUYXvi/ul+4u+PnA9J0CJHeIc0rnVUTIAsiWNLSpeK4
	 0e9X8061TyQewyvAeOiTOOKwhqTap65KAtXrVmVcajV3SGgDpx2jPl4a2Mj129eFuSUs/
	 44ClhytQj/lT2v6jZvjpf11CWDkd6XW3XP1IBX+7/tWngfmKbPabciNJjKH7esc51bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AUIO2f/9";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y5HrL09i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0026C606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0026C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AUIO2f/9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y5HrL09i
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8Vfr2713775
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:47:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rF6JrPntEh9
	pIXhXfhRjZLTEAU3zdGzHEIJr1G3wFpM=; b=AUIO2f/9zhtx8pK8whmkzvsV63q
	BPZYFQqgkqlBnUE7bQ1B4VFZA6l83DoYWF+f08ctCisi+YE2DqQij7ZCWdpIhXB7
	Gi1HtcwcyKjqbUHSwQhNkfBvtH/jm1++VsLbv/LD2yl2lCK0bFETSLjQEAgXF4dN
	h8iZKgibC7HcSrpXqvxdS/RBtSJ3vpAtm7ne+3Qtb/J8rXrpoYY9aEdmf38BiQbg
	O8igtB+mpKxxaRtDaRWO9ryqeR6VynsLkWeAw9oTTlX/xgPecynbA78mNc6gIYQ/
	Cz84wO5n8xKjTxyTHBpgB/85ouvMDro43WMOuwGri9N58jyCwrx2/xfyI3A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxu67a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:47:48 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so803848a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533267; x=1798138067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rF6JrPntEh9pIXhXfhRjZLTEAU3zdGzHEIJr1G3wFpM=;
        b=Y5HrL09iyhh1kZT6eDm+Iuuv0oGWhw7n06dcVUcLUt+tkzj4Gi2BiHYVVIBn7J+7Wa
         zGSmKLof1Z5+IRfRsjZNf9NyPBMzqmNlYBszTnjzI3cpZb4Q8G2m6GD6Fvj0iXYMlMBs
         haIDLqx0oRezJeijNGgALPFRfI6KKAQdnrYbtctSPrRZCDYye34zmRdieafIt78Z7qJH
         D97zPj35XmzCQtwhTleiRna0l3loCIEn/9B01sWNpUdYckkttqHdjPpNxE3C8sNB5f4A
         nI9YQz+xlZ8KgHzOuAXb8g0qNllEzC0h2qxLjrHoMPSDPzsYel3twTw9KrzrpMpzykNf
         u+kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533267; x=1798138067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rF6JrPntEh9pIXhXfhRjZLTEAU3zdGzHEIJr1G3wFpM=;
        b=1DRDwoh+HkiCdOUEoZykLteYbUraLiLEbRPghOtNFLQLcj9iG05/YZ79v1oPBke+z6
         uev3VEvQN3+oVEvlRQYPO+EZZZcUowwMX5H+IgKwTwSE6bDBLyN1Ky8vzYNsgofZfz2X
         7seG14TeW+hx5IDlv6jQb1ioZShdUm9nn14NjsApI/8wkusARY5cDsbXxP4smhwKOsML
         2Yj996PyHSDXFuuIjwmqeiaQSvqf0olUYnilKvkMaFF/xYQ8pQD30W0+s82HWUAeeoyu
         Ddx6EEQXmJ5NXWWexRMRSKYD2URZtW3OOn9hKpQQRg/Hh7EYBmsuETxofmaE9lsLBe1q
         WUDg==
X-Forwarded-Encrypted: i=1; AL+hErFJUg2YR/oAStReHjKPhvC4PmEYHVeLKQGcSLXccxCVOie9r+5M0lVlwByItJbzB8au1QzwEXf43NA9jkOx@vger.kernel.org
X-Gm-Message-State: AB4q+uFc6oVWlcTyCOnfoesPQaE2kghhroFjQ0S2z08KBKXAzMSE9Gb5
	Iv8cQLlewT33qQKxBdVZZPKHlRmCIZQM+gVmOa67avBXMBBEkQzT4vh2bom1M9m2zvIGMxVryce
	ZDAq2pr5LRGfWfr/XtlhYOcX2jt5EHHnTbGxwz15Hx7lDs4j2KzExM2LiDH9u1a+74we8
X-Gm-Gg: AZFdTZffMAFjVWqj538WkTFTzOWANMsE2uVK2/IXLBJBBY+9J2/ZNXcFK+RypMTkhju
	H4OYpmxRjmW7H5zLl5IjZFmo2W1P/SzV1XKeYfBzJiiBF4q7AuICWGEWCwEfYaVtj5SOkV2EYG7
	Oym7COXccUt/VzYVvHtZpkIJsWpY+7tIbib5PCa02QAJL70fZX6rTNGsltFtgUhIutx4lEb8lxa
	krDf8tnZ8QWgooXaxJ7pv2PQDKt+0bq504S2oe07DCJPArvfJkkJBpR3YB7IXMv8+70a8QjCPa9
	PQUNK1zLp7TJ/E0G1lWe/HtqLyfjPN+l3rkw2t2KYmbDvcyTQRdSMRQOzkqE6eK5UKMFi0yeu03
	/QdQNyKG040bSybGT5QabgM7z33B57dJfZKk0Ae/AshBtSxVFRxeKflD9DMe9j5Mit6JerI7IGg
	wXh55puzty2trB
X-Received: by 2002:a17:90b:39ab:b0:3b9:5a57:2f9b with SMTP id 98e67ed59e1d1-3b9701f7364mr2109549a91.19.1797533266928;
        Thu, 17 Dec 2026 10:47:46 -0800 (PST)
X-Received: by 2002:a17:90b:39ab:b0:3b9:5a57:2f9b with SMTP id 98e67ed59e1d1-3b9701f7364mr2109526a91.19.1797533266333;
        Thu, 17 Dec 2026 10:47:46 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:47:45 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 07/36] media: qcom: av1e: Set up the firmware memory and device
Date: Fri, 18 Dec 2026 00:15:55 +0530
Message-ID: <20261217184700.2460913-8-dipayaan.roy@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b242e54 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=58PjalbSfxmeGYn6zRIA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: 0CWkpLIveoXTeOboSbNhAFVnIJMDtyhz
X-Proofpoint-GUID: 0CWkpLIveoXTeOboSbNhAFVnIJMDtyhz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX5Bo6PsNT8inR
 f5ebyyzFo4XCPBj0D37eGzb3+paiaB0eqCaYbRK7YMQt4kNm91N+Zn4FQgoE5kflqFua8KQF/1l
 AhxYxplaRIi1LyON9BsXcIOjFy+Rtu4g0iExuFg4RWqtfhK+YGCkeIxEQ76lAgwfXpYhZPLB7gI
 eeCXmcv0BlY9Lz5StScWELXbp2G+b+OewhN2YPsVvCzFp4R2REI1OriqfekrdVktB3bO8ShQCKE
 JsW2Nwfkzk6c0wB7uK6/JTTy9SxFveV0Y+zezy4MF1j2naly06RqN5mVMt9W85/JYenVl1kvPcI
 bgZUw8fFr9DcwTQkQo3o1WJ60hG59wvJCR9rOHOyU4OfMOHaXVgLdPfg3pbQLdehHjhaGhyKT06
 W5stHBVFXFjlDGStcMl6zwsvJTwXEXbg43VsjtTFG1SzTzkcB4YI4eqzIdtryS78aW4QGtQYNGX
 ycJ8CEiSs0FvGdvf3Qw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXy7TO4T/aFo0s
 dtfOYoqCbFNeohv36eDYDXmYhKZV2mAKJiSpDpamRBjEtpw9ZMIiPouJe3RWs5Eoh7L2qZXjPdn
 zrd/Xauc+KPuomXEx5R03S6I093DE/Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

The AV1E firmware is loaded into a reserved memory region and handled by
TZ PAS. Get the region and allocate the PAS context at probe, deferring
the probe until TZ PAS is available.

When Linux runs at EL2 it owns the SMMU, and the firmware stream has its
own SID described by the "video-firmware" child node. Register that child
so that it gets an IOMMU domain, the carveout is mapped in it when the
firmware is loaded.

The AV1E context bank and the HFI addresses are 32 bit. Set a 32 bit
DMA mask, maximum segment size and segment boundary, so that the DMA
API only hands out IOVAs the firmware can use.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/Kconfig      |   3 +
 drivers/media/platform/qcom/av1e/Makefile     |   3 +-
 drivers/media/platform/qcom/av1e/av1e_core.h  |  10 ++
 .../media/platform/qcom/av1e/av1e_firmware.c  | 119 ++++++++++++++++++
 .../media/platform/qcom/av1e/av1e_firmware.h  |  14 +++
 drivers/media/platform/qcom/av1e/av1e_probe.c |  27 +++-
 6 files changed, 174 insertions(+), 2 deletions(-)
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_firmware.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_firmware.h

diff --git a/drivers/media/platform/qcom/av1e/Kconfig b/drivers/media/platform/qcom/av1e/Kconfig
index 8eb2a4aca172..fffc710ec0d9 100644
--- a/drivers/media/platform/qcom/av1e/Kconfig
+++ b/drivers/media/platform/qcom/av1e/Kconfig
@@ -3,7 +3,10 @@ config VIDEO_QCOM_AV1E
 	tristate "Qualcomm AV1E V4L2 encoder driver"
 	depends on VIDEO_DEV
 	depends on ARCH_QCOM || COMPILE_TEST
+	depends on IOMMU_DMA || COMPILE_TEST
 	depends on PM
+	select QCOM_SCM
+	select QCOM_PAS
 	select PM_OPP
 	help
 	  This is a V4L2 stateful memory-to-memory driver for the Qualcomm
diff --git a/drivers/media/platform/qcom/av1e/Makefile b/drivers/media/platform/qcom/av1e/Makefile
index 1d941e462a7d..deb8de9474da 100644
--- a/drivers/media/platform/qcom/av1e/Makefile
+++ b/drivers/media/platform/qcom/av1e/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
-qcom-av1e-y += av1e_probe.o \
+qcom-av1e-y += av1e_firmware.o \
+             av1e_probe.o \
              av1e_session.o \
              av1e_vidc.o
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 7f6c2094b478..a4c4fdad51c0 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -6,12 +6,15 @@
 #ifndef __AV1E_CORE_H__
 #define __AV1E_CORE_H__
 
+#include <linux/dma-mapping.h>
 #include <linux/reset.h>
 #include <media/v4l2-device.h>
 
 struct dev_pm_domain_list;
 struct device;
 struct icc_bulk_data;
+struct iommu_domain;
+struct qcom_pas_context;
 
 /* Clocks, named in av1e_clk_names[] */
 #define AV1E_NUM_CLKS				10
@@ -37,6 +40,10 @@ enum av1e_icc_path {
  * @clock_tbl/@clk_count: clocks named in av1e_clk_names[]
  * @resets: block resets named in av1e_reset_names[]
  * @pmdomain_tbl/@pd_dev: AV1ECC core GDSC, switched by hand.
+ * @fw_dev: "video-firmware" child device on its own SID, used for the TZ
+ *	carveout mapping when Linux owns the SMMU (EL2). NULL otherwise.
+ * @fw_iommu_domain: @fw_dev IOMMU domain, carveout mapped at IOVA 0
+ * @pas_ctx: TZ PAS context for the firmware image
  */
 struct av1e_core {
 	struct device *dev;
@@ -51,6 +58,9 @@ struct av1e_core {
 	struct reset_control_bulk_data *resets;
 	struct dev_pm_domain_list *pmdomain_tbl;
 	struct device *pd_dev;
+	struct device *fw_dev;
+	struct iommu_domain *fw_iommu_domain;
+	struct qcom_pas_context *pas_ctx;
 };
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_firmware.c b/drivers/media/platform/qcom/av1e/av1e_firmware.c
new file mode 100644
index 000000000000..7fec5f6ad1ac
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_firmware.c
@@ -0,0 +1,119 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/*
+ * Firmware handling through TZ PAS.
+ *
+ * When Linux runs at EL2 it owns the SMMU, and the carveout has to be mapped
+ * for the firmware stream (DT "video-firmware" child, its own SID) before TZ
+ * releases the core from reset, as qcom_q6v5_pas does for remoteprocs.
+ */
+
+#include <linux/dma-mapping.h>
+#include <linux/firmware/qcom/qcom_pas.h>
+#include <linux/iommu.h>
+#include <linux/of.h>
+#include <linux/of_device.h>
+#include <linux/of_reserved_mem.h>
+#include <linux/platform_device.h>
+
+#include "av1e_core.h"
+#include "av1e_firmware.h"
+
+/* Glymur TZ PAS ID */
+#define AV1E_PAS_ID				42
+
+/*
+ * Register the "video-firmware" child and give the firmware SID a paging
+ * domain of its own. The default one may be an identity domain.
+ */
+static int av1e_fw_dev_init(struct av1e_core *core)
+{
+	struct platform_device_info info = {};
+	struct iommu_domain *domain;
+	struct platform_device *pdev;
+	struct device_node *np;
+	int ret;
+
+	np = of_get_child_by_name(core->dev->of_node, "video-firmware");
+	if (!np)
+		return 0;
+
+	info.fwnode = of_fwnode_handle(np);
+	info.parent = core->dev;
+	info.name = np->name;
+	info.dma_mask = DMA_BIT_MASK(32);
+
+	pdev = platform_device_register_full(&info);
+	of_node_put(np);
+	if (IS_ERR(pdev))
+		return PTR_ERR(pdev);
+
+	ret = of_dma_configure(&pdev->dev, pdev->dev.of_node, true);
+	if (ret)
+		goto err_unregister;
+
+	domain = iommu_paging_domain_alloc(&pdev->dev);
+	if (IS_ERR(domain)) {
+		ret = PTR_ERR(domain);
+		goto err_unregister;
+	}
+
+	ret = iommu_attach_device(domain, &pdev->dev);
+	if (ret)
+		goto err_domain_free;
+
+	core->fw_dev = &pdev->dev;
+	core->fw_iommu_domain = domain;
+
+	return 0;
+
+err_domain_free:
+	iommu_domain_free(domain);
+err_unregister:
+	platform_device_unregister(pdev);
+
+	return ret;
+}
+
+/* Called from probe once TZ PAS is available: firmware child and PAS context */
+int av1e_fw_init(struct av1e_core *core)
+{
+	struct resource res;
+	int ret;
+
+	ret = of_reserved_mem_region_to_resource(core->dev->of_node, 0, &res);
+	if (ret)
+		return ret;
+
+	ret = av1e_fw_dev_init(core);
+	if (ret)
+		return ret;
+
+	core->pas_ctx = devm_qcom_pas_context_alloc(core->dev, AV1E_PAS_ID,
+						    res.start, resource_size(&res));
+	if (IS_ERR(core->pas_ctx)) {
+		ret = PTR_ERR(core->pas_ctx);
+		core->pas_ctx = NULL;
+		av1e_fw_deinit(core);
+		return ret;
+	}
+
+	core->pas_ctx->use_tzmem = !!core->fw_dev;
+
+	return 0;
+}
+
+void av1e_fw_deinit(struct av1e_core *core)
+{
+	if (!core->fw_dev)
+		return;
+
+	iommu_detach_device(core->fw_iommu_domain, core->fw_dev);
+	iommu_domain_free(core->fw_iommu_domain);
+	platform_device_unregister(to_platform_device(core->fw_dev));
+	core->fw_dev = NULL;
+	core->fw_iommu_domain = NULL;
+}
diff --git a/drivers/media/platform/qcom/av1e/av1e_firmware.h b/drivers/media/platform/qcom/av1e/av1e_firmware.h
new file mode 100644
index 000000000000..54d798a6bbfe
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_firmware.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __AV1E_FIRMWARE_H__
+#define __AV1E_FIRMWARE_H__
+
+struct av1e_core;
+
+int av1e_fw_init(struct av1e_core *core);
+void av1e_fw_deinit(struct av1e_core *core);
+
+#endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index e3a2925b8e16..d245d5299832 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -4,6 +4,8 @@
  */
 
 #include <linux/clk.h>
+#include <linux/dma-mapping.h>
+#include <linux/firmware/qcom/qcom_pas.h>
 #include <linux/interconnect.h>
 #include <linux/module.h>
 #include <linux/of.h>
@@ -13,6 +15,7 @@
 #include <linux/reset.h>
 
 #include "av1e_core.h"
+#include "av1e_firmware.h"
 #include "av1e_vidc.h"
 
 static int av1e_init_icc(struct av1e_core *core)
@@ -207,6 +210,8 @@ static void av1e_remove(struct platform_device *pdev)
 
 	v4l2_device_unregister(&core->v4l2_dev);
 
+	av1e_fw_deinit(core);
+
 	v4l2_device_put(&core->v4l2_dev);
 }
 
@@ -245,11 +250,29 @@ static int av1e_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_free;
 
+	/* The AV1E context bank and all HFI addresses are 32 bit */
+	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(32));
+	if (ret)
+		goto err_free;
+
+	dma_set_max_seg_size(dev, DMA_BIT_MASK(32));
+	dma_set_seg_boundary(dev, DMA_BIT_MASK(32));
+
+	/* TZ PAS may not be up yet */
+	if (!qcom_pas_is_available()) {
+		ret = -EPROBE_DEFER;
+		goto err_free;
+	}
+
+	ret = av1e_fw_init(core);
+	if (ret)
+		goto err_free;
+
 	platform_set_drvdata(pdev, core);
 
 	ret = v4l2_device_register(dev, &core->v4l2_dev);
 	if (ret)
-		goto err_free;
+		goto err_fw_deinit;
 
 	ret = av1e_register_video_device(core);
 	if (ret)
@@ -262,6 +285,8 @@ static int av1e_probe(struct platform_device *pdev)
 
 err_v4l2_unreg:
 	v4l2_device_unregister(&core->v4l2_dev);
+err_fw_deinit:
+	av1e_fw_deinit(core);
 err_free:
 	kfree(core);
 
-- 
2.43.0

