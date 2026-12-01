Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164456;
	b=gUn8F3GfMD4It5TYFOGsIzaFBF3izToSdzc0660TtXl7RAlwRoK1iwS2USh1QEo9spLh
	 3/wPXtDYHdRv9C/hNIDE/V0r3+euApPAf5jAvlzQ/ElDeESnClZzmD4J674t9X7lY66kQ
	 ps0NEkYPZRSxKyZL61UY64oSq8YHnerNCTtgn2hfXSiwdwCQqQuYQ6dXWe72IJXxx8Xfo
	 DucSDhNpPa1nTEJucDeFvzxeioEayTZb1cmuoBAwUBl+oqvww4qdwYpHUg+Y8Lge24mes
	 0QQCAiBM7WAn2niif42YDnVLr+khecYu2o6dcdnjMj7EK3PuSFIdm8nyowlcxqvGmrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164456;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wtCAlvqXGG1plWVcjXmyp0V/6isDqfdilc7qpZLULLI=;
	b=NtmnL8b5VTJgxqCwGWzKojUjQEEmUb+ewa/dgyCLDv4rFe5BpTRN2o+cAIRFbdFmsuzR
	 B+AOkjwZqMmmJrIyyNjAe+dUYL2ZbVRr4u3HdoIX6PgXvGDxG67zQxOVZKMBY8SNtZ9/7
	 U61kYYbbG5+kc6KbT7jwCk9v5PMet3rJkwSCIW/WLChc37m8A4w9ixRXUsh4mlTMYsmz1
	 xpC2PX93DX+eacUl10a6CPSMn9ZrAfCOCnPSq3r0S4BXTLowS9L3ehbflgdcuk4q8ZM46
	 hzTfPvsqomP8/+QQypfKSx/BKaKX+KY21S4wHapTbefSQOMW1cVDAAJBIrn3gRwbHgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MW0YhF9n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GL3ELBuZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BE5606A32A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 22:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64BE5606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MW0YhF9n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GL3ELBuZ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1J0rNH2540046
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 22:34:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wtCAlvqXGG1plWVcjXmyp0V/6isDqfdilc7qpZLULLI=; b=MW0YhF9n4XLR6NdZ
	r1XRIfMrye5GgvQTdqGBIIMPOyO7fm55NddLJaFvAzPtg6AK5zYRi8nBe34u/37U
	teN75EBMc4dmzQPncZlX6Xs9OdUwlv6w+c5xRf8NDxWUX0OL2hWyFyeAYQsZdBWP
	paxyDCIgwAGuN8YXieaYkCBdQxeWphgxb/ZorzYHgO318d/e2qth9O/QOc2f7HHa
	lFYqDNGKVV166nojfrevZa+Otp7X1VY2j7Lm8P2x0n0bXUOEZmF+MyjcCVHSIE3a
	eFUng0AFqIyatraQ7Robd3iGJZZhEQXSiZeDWZpHq4W9K2AQgX5iRt/usT7zE959
	Qikl/Q==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vh7kp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 22:34:15 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386ad819860so8634370eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 14:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796164455; x=1796769255; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wtCAlvqXGG1plWVcjXmyp0V/6isDqfdilc7qpZLULLI=;
        b=GL3ELBuZLD4nilT5fU5c2uHfwQ1c3uCBa/N0wFT1n/NxpOhcf427b2otPYQLMl5/Gl
         1Uov71jmSFsBjm7xbl7XMErC+DxjLImA20QQCo97xK1LV3MRK/FRr5dfVcM0bTMt0Ihw
         1jVY8nVLhr6nUbIHIY2maJIcDdn2IUdmqa6cQTrQTT2Aj+rf3WtC6BbuUCMVsv7rSVqQ
         PC6CzAjVKJ4M7r+GTmSGQ8fSHZH2wNBFqX28WOML1hEDJIHZUPFvzNaXNzqPfLbbaEX6
         7Q1RzkL9V0enhhtjN98p6G8sp3JziH+6HblMZPtqwR2tGNcEQr/xWoQobDm9kuhoKtb+
         G3iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164455; x=1796769255;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wtCAlvqXGG1plWVcjXmyp0V/6isDqfdilc7qpZLULLI=;
        b=hA22OIPWuAtvJurlRD3xjMScvyZhnwfUfzk0d2YdXV1LrG2LnCPohk2x+3WvB3kLH3
         Q0GxMUQ8afF7+fLgfMGXEdXSHmrC4Zzvit5MZJeSvuZVM0FAsOSOMSuWSkFXKr9ZDRBo
         bJ6S9zzWLct80K9smdu3hXrtkIqfwW0Owb8MoLF3+LJfUtEurmmq1e0gae+v/Y4QZ9O6
         IKXMiXzL3o7LIBYPWGSdOt2/O5ALHesGR0cjxNWdcHIAYPUPVTK9s1Lf12ssmQmw58Ff
         Xq/YlZ62mye5r3UWyL1QmQ70qGRsrJUn2igYV2SS6yH4o/2172OFhdsGFZ9L/MhTyQJ9
         TmJw==
X-Forwarded-Encrypted: i=1; AL+hErFq8DnXE6m7uy6VivlivmcxaPm2sZ5otQX2q7Li6gcUUritKrknf8UmzKys6Pi+99DhprrbMdu6YnoT24A6@vger.kernel.org
X-Gm-Message-State: APuU4Z9Wr/g+znbDgA5pZcI+Qpe5X9P5wl5Pt8gX9RsHkcr+aUy5essC
	BNU8SBQvlMUhR5cqRWT0WWNDppZCJD/p/FWdoX1z4Zl1TbYd9jSGZY2aNCJ3XwYXSG2eFEFxHuC
	dDcgHYfOPN0EQG+a95zTOuCJ8/nPol8mZsyCRJ++d0blerVMOjOusifM9jCSBaFpsoPfN
X-Gm-Gg: AZFdTZdvr+pgop/GnaPihnwyc0MTKvDMtz04jHf7zg45f/LfYO3/k+Vg2AMeTFDYbCf
	AEN+CRM3nAZ/0dAaRfnoXzltpAXPkOkydHeQnMkftyuICeaf1k50+cmV/vPisxzeWPcJJ/yBz97
	Rb7qPTprtoA7+AbJLVd/2z8L88vWR1EFOzUEj0lIqd6NK+T3Uf1JTPR2wUErebq9YrboP1CIQaW
	Sy62jWVU5Mt51BONm64OZiU8WJYAuLqU/ciy07nvkqisFXPuWdoXP/xuoZAv0fZlSfTukhfJ/hU
	6nJoOLY7beUgpU43ifKrra92tA3yPxp8JbM07JT+y6tjrnakF9f2P8/uwVe7mogg4v5b/ZybV4L
	TeKR4pFpy/EyTQ0e1xO6r/PaEV2ffXTfFvon4jUbRyOMoxtNKaOU8gF5dI/iH/MgO9kgr6RaBn6
	IPf04MyAs=
X-Received: by 2002:a05:693c:65c3:b0:386:e9bb:d9d3 with SMTP id 5a478bee46e88-386e9bbda7dmr15561788eec.28.1796164454794;
        Tue, 01 Dec 2026 14:34:14 -0800 (PST)
X-Received: by 2002:a05:693c:65c3:b0:386:e9bb:d9d3 with SMTP id 5a478bee46e88-386e9bbda7dmr15561768eec.28.1796164454266;
        Tue, 01 Dec 2026 14:34:14 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm48570539eec.4.2026.12.01.14.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:34:13 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 04:03:39 +0530
Subject: [PATCH RFC 1/2] firmware: qcom: Introduce qcom_secure_log
 interface to display QTEE logs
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
Message-Id: <20261202-qcom_secure_log_rfc-v1-1-9eaf98f14605@oss.qualcomm.com>
References: <20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com>
In-Reply-To: <20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4OSBTYWx0ZWRfX6OijlShAoWLS
 kvLgeJs2t8Uww7vTZ9iMuxfxTuTty3ZHnq2Pb886u3qKhC1T1keOEe39vqSv8OjQjtVoK7ZM+ot
 /Jat2ThXC7r6pjawJchFqFWkiWSIr9RUpYoAMBXprgNg5wjMz/A5z5jrzXt6CxafUNvW4tZr8xW
 +GUYGuRFJjsmyQE07lR+fdLPKMenHIXsy7FNc3Muom8OX5pUvkWV02X/j2u8fiXRknZ3YBdSItp
 8xub38kkJr+Bkq9CB+a/tPfSQGWnK6IYzoJyDss7kTIdx058rkG3Wp/9haG5ui1QtXX7unsSqep
 z52yDX2LoNtMJznadrwjrQ/RQVi/xCJ/0NbXPqnLePhiDSz7l4aixCcAl1IQ2KwELW2aZrSKVqV
 TVnr5AUjU7xL9YvjUwcPZcpZWhKXqBDcHcaUxmXDWhocMkgxo63K0v9N1EIRIra281VqNHA2V6Z
 VgK+p28WUoPmkY6u7/Q==
X-Proofpoint-ORIG-GUID: oXf9_WfyDmW5bFBVxYKk_tjT84o-PMDh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4OSBTYWx0ZWRfX2ssGM0NTkEID
 JWUU40wCpjT6RnmmKMsnT75wq6GJEwTNjc/k5L19+FYWusIo21Q73hDJnCPdeHqlyVaZcEGBVhX
 6xAo3Th5C4rxf6/TtZ/2SFPaxftWdSI=
X-Proofpoint-GUID: oXf9_WfyDmW5bFBVxYKk_tjT84o-PMDh
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0f4b67 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=J-B01EpuFb0DIIHfsR0A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010089

Define an interface to basically map TZ diag ocimem physical address as
per soc family and ioremap further to map region for userspace access.
The ocimem address is roughly same over targets(few possible values
only) and hence, maintaining machine compatible list and size for target
family.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/firmware/qcom/Kconfig           |   8 ++
 drivers/firmware/qcom/Makefile          |   1 +
 drivers/firmware/qcom/qcom_secure_log.c | 228 ++++++++++++++++++++++++++++++++
 3 files changed, 237 insertions(+)

diff --git a/drivers/firmware/qcom/Kconfig b/drivers/firmware/qcom/Kconfig
index 3ad22f8fc3e5..8ca173677c64 100644
--- a/drivers/firmware/qcom/Kconfig
+++ b/drivers/firmware/qcom/Kconfig
@@ -46,6 +46,14 @@ config QCOM_TZMEM_MODE_SHMBRIDGE
 	  With this selected, all buffers passed to the TrustZone must be allocated
 	  using the TZMem allocator or else the TrustZone will refuse to use them.
 
+config QCOM_SECURE_LOG
+	tristate "Qualcomm secure-world log userspace interface"
+	depends on ARCH_QCOM || COMPILE_TEST
+	help
+	  Provide a provisional userspace ABI for Qualcomm secure-world log
+	  buffers. Userspace is expected to mmap supported log regions and
+	  parse the firmware log format.
+
 config QCOM_QSEECOM
 	bool "Qualcomm QSEECOM interface driver"
 	depends on QCOM_SCM=y
diff --git a/drivers/firmware/qcom/Makefile b/drivers/firmware/qcom/Makefile
index 88ce74d74c3e..bec90e13d0cb 100644
--- a/drivers/firmware/qcom/Makefile
+++ b/drivers/firmware/qcom/Makefile
@@ -7,6 +7,7 @@ obj-$(CONFIG_QCOM_SCM)		+= qcom-scm.o
 qcom-scm-objs += qcom_scm.o qcom_scm-smc.o qcom_scm-legacy.o
 CFLAGS_qcom_scm-smc.o := -I$(src)
 obj-$(CONFIG_QCOM_TZMEM)	+= qcom_tzmem.o
+obj-$(CONFIG_QCOM_SECURE_LOG)	+= qcom_secure_log.o
 obj-$(CONFIG_QCOM_QSEECOM)	+= qcom_qseecom.o
 obj-$(CONFIG_QCOM_QSEECOM_UEFISECAPP) += qcom_qseecom_uefisecapp.o
 obj-$(CONFIG_QCOM_PAS)		+= qcom_pas.o
diff --git a/drivers/firmware/qcom/qcom_secure_log.c b/drivers/firmware/qcom/qcom_secure_log.c
new file mode 100644
index 000000000000..7760ad46bd29
--- /dev/null
+++ b/drivers/firmware/qcom/qcom_secure_log.c
@@ -0,0 +1,228 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Qualcomm secure-world log userspace interface
+ *
+ * Copyright (c) 2026 Qualcomm Innovation Center, Inc. All rights reserved.
+ */
+
+#include <linux/fs.h>
+#include <linux/io.h>
+#include <linux/kernel.h>
+#include <linux/miscdevice.h>
+#include <linux/mm.h>
+#include <linux/module.h>
+#include <linux/of.h>
+
+#define QCOM_SECURE_LOG_SIZE		0x3000
+
+/**
+ * struct qcom_secure_log_config - target-specific secure log configuration
+ * @compatibles: NULL-terminated root machine compatible string list
+ * @imem_phys: physical IMEM address that stores the TZ diagnostic buffer base
+ * @size: TZ diagnostic buffer size
+ */
+struct qcom_secure_log_config {
+	const char * const *compatibles;
+	phys_addr_t imem_phys;
+	size_t size;
+};
+
+/**
+ * struct qcom_secure_log - secure-log device state
+ * @miscdev: userspace miscdevice
+ * @config: selected target-specific secure log configuration
+ * @imem_base: mapping of the IMEM pointer area
+ * @tz_diag_base: kernel mapping of the TZ diagnostic buffer
+ * @tz_diag_phys: physical start of the TZ diagnostic buffer
+ */
+struct qcom_secure_log {
+	struct miscdevice miscdev;
+	const struct qcom_secure_log_config *config;
+	void __iomem *imem_base;
+	void __iomem *tz_diag_base;
+	phys_addr_t tz_diag_phys;
+};
+
+static const char * const qcom_secure_log_c125720[] = {
+	"qcom,qcs8300",
+	NULL,
+};
+
+static const char * const qcom_secure_log_146bf720[] = {
+	"qcom,sm8150",
+	NULL,
+};
+
+static const char * const qcom_secure_log_14680720[] = {
+	"qcom,lanai",
+	"qcom,sm8750",
+	"qcom,kaanapali",
+	"qcom,hawi",
+	NULL,
+};
+
+static const char * const qcom_secure_log_146aa720[] = {
+	"qcom,qcm6490",
+	"qcom,hamoa",
+	NULL,
+};
+
+static const char * const qcom_secure_log_c11e720[] = {
+	"qcom,shikra",
+	NULL,
+};
+
+static const struct qcom_secure_log_config qcom_secure_log_configs[] = {
+	{
+		.compatibles = qcom_secure_log_c125720,
+		.imem_phys = 0x0c125720,
+		.size = QCOM_SECURE_LOG_SIZE,
+	},
+	{
+		.compatibles = qcom_secure_log_146bf720,
+		.imem_phys = 0x146bf720,
+		.size = QCOM_SECURE_LOG_SIZE,
+	},
+	{
+		.compatibles = qcom_secure_log_14680720,
+		.imem_phys = 0x14680720,
+		.size = QCOM_SECURE_LOG_SIZE,
+	},
+	{
+		.compatibles = qcom_secure_log_146aa720,
+		.imem_phys = 0x146aa720,
+		.size = QCOM_SECURE_LOG_SIZE,
+	},
+	{
+		.compatibles = qcom_secure_log_c11e720,
+		.imem_phys = 0x0c11e720,
+		.size = QCOM_SECURE_LOG_SIZE,
+	},
+};
+
+static struct qcom_secure_log qcom_secure_log;
+
+static int qcom_secure_log_mmap(struct file *file, struct vm_area_struct *vma)
+{
+	struct qcom_secure_log *log = container_of(file->private_data,
+						  struct qcom_secure_log,
+						  miscdev);
+	unsigned long size = vma->vm_end - vma->vm_start;
+
+	if (vma->vm_flags & VM_WRITE)
+		return -EPERM;
+
+	if (vma->vm_pgoff)
+		return -EINVAL;
+
+	if (size != log->config->size)
+		return -EINVAL;
+
+	vm_flags_clear(vma, VM_MAYWRITE);
+	vm_flags_set(vma, VM_IO | VM_DONTDUMP | VM_DONTEXPAND);
+	vma->vm_page_prot = pgprot_noncached(vma->vm_page_prot);
+
+	return remap_pfn_range(vma, vma->vm_start, PHYS_PFN(log->tz_diag_phys),
+			       size, vma->vm_page_prot);
+}
+
+static const struct file_operations qcom_secure_log_fops = {
+	.owner = THIS_MODULE,
+	.mmap = qcom_secure_log_mmap,
+	.llseek = noop_llseek,
+};
+
+static const struct qcom_secure_log_config *qcom_secure_log_find_config(void)
+{
+	const struct qcom_secure_log_config *config;
+	const char * const *compatible;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(qcom_secure_log_configs); i++) {
+		config = &qcom_secure_log_configs[i];
+
+		for (compatible = config->compatibles; *compatible; compatible++) {
+			if (of_machine_is_compatible(*compatible))
+				return config;
+		}
+	}
+
+	return NULL;
+}
+
+static int qcom_secure_log_init_tz_diag(struct qcom_secure_log *log)
+{
+	phys_addr_t tz_diag_phys;
+
+	log->config = qcom_secure_log_find_config();
+	if (!log->config)
+		return -ENODEV;
+
+	log->imem_base = ioremap(log->config->imem_phys, log->config->size);
+	if (!log->imem_base)
+		return -ENOMEM;
+
+	tz_diag_phys = readl_relaxed(log->imem_base);
+	if (!tz_diag_phys || !PAGE_ALIGNED(tz_diag_phys))
+		goto err_unmap_imem;
+
+	log->tz_diag_base = ioremap(tz_diag_phys, log->config->size);
+	if (!log->tz_diag_base)
+		goto err_unmap_imem;
+
+	log->tz_diag_phys = tz_diag_phys;
+
+	return 0;
+
+err_unmap_imem:
+	iounmap(log->imem_base);
+	log->imem_base = NULL;
+	return -ENODEV;
+}
+
+static void qcom_secure_log_release_tz_diag(struct qcom_secure_log *log)
+{
+	if (log->tz_diag_base)
+		iounmap(log->tz_diag_base);
+
+	if (log->imem_base)
+		iounmap(log->imem_base);
+}
+
+static int __init qcom_secure_log_init(void)
+{
+	struct qcom_secure_log *log = &qcom_secure_log;
+	int ret;
+
+	ret = qcom_secure_log_init_tz_diag(log);
+	if (ret)
+		goto err_release_tz_diag;
+
+	log->miscdev.minor = MISC_DYNAMIC_MINOR;
+	log->miscdev.name = "secure_log";
+	log->miscdev.fops = &qcom_secure_log_fops;
+
+	ret = misc_register(&log->miscdev);
+	if (ret)
+		goto err_release_tz_diag;
+
+	return 0;
+
+err_release_tz_diag:
+	qcom_secure_log_release_tz_diag(log);
+	return ret;
+}
+
+static void __exit qcom_secure_log_exit(void)
+{
+	struct qcom_secure_log *log = &qcom_secure_log;
+
+	misc_deregister(&log->miscdev);
+	qcom_secure_log_release_tz_diag(log);
+}
+
+module_init(qcom_secure_log_init);
+module_exit(qcom_secure_log_exit);
+
+MODULE_DESCRIPTION("Qualcomm TZ diagnostic log");
+MODULE_LICENSE("GPL");

-- 
2.34.1

