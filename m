Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567322;
	b=sj0QH4MfdJVtV/jR1dL+rYvti6rNzihMoaCbk2SRMV8tubmvOFTh0XCgcigbUneHa0m9
	 sR+oiuSCERevMlBn2OurUyoFhfggzHaG840iVpz1oupySRAU5dBaQ3W6zUcArzdESgUew
	 TKeL/zUhXnKUqfIlB3soC3MrKhYh9Vk8u9DzmNp48WInr1napp48pj04BIyITRGp0JFIu
	 XCA7KDJoBlDBqZV6xyg0bHCBfAtXlvieUunwtqAyomDnEbVGMsrdmvZpykNSs50cgEtYo
	 uPJQ4g9P/dmNOmxoORlphDgl33MSsr50dfp9XZiVWq3V8mBcZJSK2CejjiShY7txqhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567322;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FqkloyCA6FGYx2CdVcrCDL/Ncz4RxQ4rLMTwy4UJC38=;
	b=sTI1IQ7+/jatDPUzAl1Wn8xw6B3U0rS4fR3JpknDKRLYGmPh7jT1HMqL589DQ0hb/03W
	 r9za9XheRKmzQEnJxznz3HWlOYi8psVVspHixg+mwDN8kwIbKjGpXJqxu3XZrn9NTLibj
	 8PYqRwHj6GwfSMVQ4YXiNTG2Wa7xyrE/ccDbcXYbuaiugvf4NJFRKszpLeR2ao10BqCXw
	 SOF7gDwdcwnCmVMidtsWkmdt6RlGJgv6PLYmlTMfy0K4zoS4vw2mRRCiwrDjjTdZRTOiH
	 hAL2MDhdC+BEIpiQTNufmg6+g4U8bjQ65wxk3bHjCrxjbHEMUCVb4tB4o0a98mYPXUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pvpyf8Z3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2JzELmi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BDE606A33D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01BDE606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pvpyf8Z3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2JzELmi
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3dsqw2327940
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:15:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FqkloyCA6FGYx2CdVcrCDL/Ncz4RxQ4rLMTwy4UJC38=; b=Pvpyf8Z3PQ13nImE
	EriVjJqfVBex7vHVlQ1Dnw+cm5VETzFwWVyjNnLAp6QZsBY+aegVHSOUQkRVAn+f
	SJGmnJbezV7hRDM6fBiK2LogvHWlB2lHLMRRXa9uTuVxoDhlys1semHfemX70C4e
	YtwEJNeC01RFhU9QEhOJbGrElZryw/rCZGTeNl/XMz9qFoOH0aQkG5bXE7/Ta4iP
	uP0GLP9k0l0uCnoU3YReZoKeAwrPhhs5BDLfGDBHDK1y6fiM6/XkpiSsS8olto2/
	aQCI56FRvn7IedwqvqZSBzxctnsuQXnArHDXuC43Hfpfo23dIMEjKsUr5nXOXfyb
	043/0A==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s3y36-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:15:20 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b620482f57so1084870c88.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 20:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797567320; x=1798172120; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FqkloyCA6FGYx2CdVcrCDL/Ncz4RxQ4rLMTwy4UJC38=;
        b=g2JzELmiCxTU+mQQxL1e9OSNlpn1z5Le3tIBJNEEzqNnSKWYom8l23aelWrYZ9J6Cw
         79x2iOXHRNKFOWKgfdVyNxpT/5ke6nQ3eJdeu4smLnsMWsNh74b2WFaica5QyagFNSLq
         RmgTcVDOtQnp6RvKeSXs1gbEUVKvtggpZ7/yny9qGAZ+k+u+LTnscztRO08StyBOOPjZ
         SzK4EguSKydim8SGs4fHOyJWBUrB+JhnOO1Vjfq92yEIxhELEnQBuNJQQhBfWjB0r+y3
         4HcUQsAuog6CxPR3FDQ4QiupLEDLuEmJ+vChbnIzKgkmVUismDTOQGAdPxSZbAAC/IOF
         75gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567320; x=1798172120;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FqkloyCA6FGYx2CdVcrCDL/Ncz4RxQ4rLMTwy4UJC38=;
        b=fzdyCnQRoSfpmb40cM2zyqG/k04Fa49oMX8TM+QU2AfsOUUfy1pclRFSANSRxrKWS2
         h5DMUHq4SEU08Ff/FBq5TS4CQCmMmcALXw72id8d9NOBbord2qZ7FRcoULoJmDiD7PnI
         xjUBtEIzC2ajMod7N8t8Vi9ZYoTakUyQwqgZc/kEea4MiNrLT9FbuZXHil8XuxMxEdjS
         QaKkZfdHSZZyc8S2Lyg4NR7AH3EUHUinQXNU2fXQHiGM24H+KJInpvF2VbwjslzRBOq7
         bwOm7JkaOqHwbAIWzms+U+kAOOxONNJVEcU2Rwg7zCQ3tL5pt0GaJ2XZC8U6KX0p+vFb
         iyzg==
X-Gm-Message-State: AB4q+uEpx4xNUG8y9RPRTGHs4sbgHC5kx/1L62oaasgL5xtZtYHm1oka
	nngBIHG0KUNHy4chH5FyFkG/yD1mJwwiQiGqj8gv257N5qLmZj0VYNepfr+6l/pIMhvdjooJ5vO
	oaNCPRilA/4kMdjtVLvd2xe27BduYNKzOYWKKDxqUP4HWEwqFXuSmCVw1L/dJ5+RUCK5L
X-Gm-Gg: AZFdTZd1JGsZaUl7dj5FF6d47J2NcnUIcCRNOyMd2FmbDcdNx7It12ooD5Pd9Ne3N9z
	H+9O2O4g1H7OYBh7ImDMmaVb42XYbvY6icAQLOPXkBkjEwsIA+jJxI5ehFCG64+EZqzhcfSqN0R
	hU64Z086dqNdP3dtyKr+7CvQmOmv3fFSHSIeip4wsVhqWjg1YKoKuVF2VB1xXCX6j16/JKUfnII
	bJyzzxC9h/XnqqW01W34Gdo9tMzVz236WeW8DuOnrx2fnqTFV8Q0FwN61kBAxlkHf43A3a5r5wg
	/XgY8zktGECVOqISELRKutWDTWf2a+leDMd4Hg0TTdsRZ5UHJZNQFHptUv/iYC+rY2TNiv/76Kr
	wsxmSfI9kL8cQwjqPwmKPG6qemhBVq/n8Ti5ijFZ7xqphQRYlwVNQj9Ug8l+NGjsnRGm2ZX8Nq9
	RE7msD1ICXb+g9C3KX4Rx+Izr3Z9HOMRJV5gy0
X-Received: by 2002:a05:701a:cb96:10b0:1b7:86d3:3c0d with SMTP id a92af1059eb24-1bc09e42467mr3731890c88.9.1797567319844;
        Thu, 17 Dec 2026 20:15:19 -0800 (PST)
X-Received: by 2002:a05:701a:cb96:10b0:1b7:86d3:3c0d with SMTP id a92af1059eb24-1bc09e42467mr3731871c88.9.1797567319144;
        Thu, 17 Dec 2026 20:15:19 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bf3f4d4bf2sm138587c88.13.2026.12.17.20.15.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:15:18 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 20:15:13 -0800
Subject: [PATCH v5 3/4] rtc: Add Qualcomm GIO RTC driver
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
Message-Id: <20261217-gio-framework-rtc-driver-2026-10-12-v5-3-28d08690b655@oss.qualcomm.com>
References: <20261217-gio-framework-rtc-driver-2026-10-12-v5-0-28d08690b655@oss.qualcomm.com>
In-Reply-To: <20261217-gio-framework-rtc-driver-2026-10-12-v5-0-28d08690b655@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797567313; l=7185;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=ZhmCyb9V8aHlDgZhutgzpYo13EOIXkEMig72sIqXCfo=;
 b=4FsrzqMShhP9HhN8E2p67kyAA6unVrUkoXSYaxqT4aj+Cn7lM81qOhvoifFSI+DxaXGHgtGbh
 XfwbNIG1JVhCQf3XgnyFBA1bFBvalVkc2DM2tIVyGnIreTd0fNvxMSp
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-ORIG-GUID: vW2UHbWhGhddvqYTt6ElM2oyiTLt7eIn
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b24b358 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=ZQGgO5RXrHoI7YDIf3sA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: vW2UHbWhGhddvqYTt6ElM2oyiTLt7eIn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNiBTYWx0ZWRfXyQEF/3UToj+9
 fng17FKgu5AcS0G/E5HB4hQmowMHXItWuik4rCCsf9jhiCfhW8ky0O0A6ldfZWsM/23migMWzHp
 5Xljdt9pa41IDJukyYKcrMuxxAnr/BBVDkfs9l5ZIM6TH+ZoMlG5/Pf4KWTWfs5JZs5q3n60UOy
 BZjl6OfcqBCbTyjMB4uUKDlB5kAwbJ8lJHSdJPJ++ykJChEuXVtblQiTMRuAfGnVFKVyGeK9voP
 MPCXsktu4BGmj/Dz5DZju2+oOJ0qSjQLUkN3nyLlM+Jc44GVhpCCpgToaqPfh61Y7d5HPhe1Kr3
 GDs1uBmNzlv8LgyHBDTHf3ysnJsvH2x58aYZ5bPZ0rMu12LwvRuUSbRO1CWNl3ONLXXFR3gmnLn
 HnciBZJjyDWzECZB/nNYNaV0Om+q8TbBcRrw6DBVOdFPBV+hYoOwEWNC0PGTfW2wUolmdc/W3xE
 LgEExaXdUaerQpgK61A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNiBTYWx0ZWRfXwsdz1W9UT3xZ
 hOCAIedSPGOOI3XEa7ULKGq0K+ju/h653ZnWRm4PaFe7TD4e5CzCj84Ym1vzltKm4VzXDUZLJHb
 UHZDpEFdFv0FRwR04PUKNHa8Sw4ib10=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180016

On the Glymur platform, the GIO (General I/O) interface communicates
with the SoCCP battery-management firmware and provides a set of TAD
(Time-Alarm-Device) registers for reading and writing RTC time. The
platform also includes registers for configuring an alarm timer and
initiating device boot-up into different power stages, such as:
charging only or fully powered-on system, based on the applied power
source (AC/DC). However, repurposing this alarm timer has very limited
value for an RTC driver because it does not expose an interrupt when
the timer expires.

Add an auxiliary RTC driver that corresponds to the auxiliary device
created by the GIO driver, "pmic_gio.rtc", which manages the RTC timer
by accessing to the TAD real-time register block through the regmap
interface exposed by the GIO device.

Tested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com> # Zenbook A16
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/rtc/Kconfig        |  11 ++++
 drivers/rtc/Makefile       |   1 +
 drivers/rtc/rtc-qcom-gio.c | 144 +++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 156 insertions(+)

diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig
index 73ec9230edfd..3fc264a4ff45 100644
--- a/drivers/rtc/Kconfig
+++ b/drivers/rtc/Kconfig
@@ -1863,6 +1863,17 @@ config RTC_DRV_PM8XXX
 	  To compile this driver as a module, choose M here: the
 	  module will be called rtc-pm8xxx.
 
+config RTC_DRV_QCOM_GIO
+	tristate "Qualcomm GIO RTC driver"
+	depends on QCOM_PMIC_GIO
+	help
+	  Say y here to support the real-time clock exposed in Qualcomm
+	  SoCCP battery management firmware through the GIO (General I/O)
+	  interface.
+
+	  This driver can also be built as a module. If so, the module will
+	  be called rtc-qcom-gio.
+
 config RTC_DRV_TEGRA
 	tristate "NVIDIA Tegra Internal RTC driver"
 	depends on ARCH_TEGRA || COMPILE_TEST
diff --git a/drivers/rtc/Makefile b/drivers/rtc/Makefile
index 46f1a0fc2416..9cb76aac7897 100644
--- a/drivers/rtc/Makefile
+++ b/drivers/rtc/Makefile
@@ -142,6 +142,7 @@ obj-$(CONFIG_RTC_DRV_PM8XXX)	+= rtc-pm8xxx.o
 obj-$(CONFIG_RTC_DRV_POLARFIRE_SOC)	+= rtc-mpfs.o
 obj-$(CONFIG_RTC_DRV_PS3)	+= rtc-ps3.o
 obj-$(CONFIG_RTC_DRV_PXA)	+= rtc-pxa.o
+obj-$(CONFIG_RTC_DRV_QCOM_GIO)	+= rtc-qcom-gio.o
 obj-$(CONFIG_RTC_DRV_R7301)	+= rtc-r7301.o
 obj-$(CONFIG_RTC_DRV_R9701)	+= rtc-r9701.o
 obj-$(CONFIG_RTC_DRV_RPI)	+= rtc-raspberrypi.o
diff --git a/drivers/rtc/rtc-qcom-gio.c b/drivers/rtc/rtc-qcom-gio.c
new file mode 100644
index 000000000000..91326d0c64c2
--- /dev/null
+++ b/drivers/rtc/rtc-qcom-gio.c
@@ -0,0 +1,144 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/device.h>
+#include <linux/module.h>
+#include <linux/regmap.h>
+#include <linux/rtc.h>
+#include <linux/soc/qcom/pmic_gio.h>
+#include <linux/soc/qcom/pmic_gio_regs.h>
+
+struct tad_rt {
+	u32 ymd;
+#define RT_YMD_DAY		GENMASK(31, 24)
+#define RT_YMD_MONTH		GENMASK(23, 16)
+#define RT_YMD_YEAR		GENMASK(15, 0)
+
+	u32 hms;
+#define RT_HMS_VALID		GENMASK(31, 24)
+#define RT_HMS_SEC		GENMASK(23, 16)
+#define RT_HMS_MINUTE		GENMASK(15, 8)
+#define RT_HMS_HOUR		GENMASK(7, 0)
+
+	u32 ms_tz;
+	u32 daylight;
+} __packed;
+
+static_assert(sizeof(struct tad_rt) == GIO_SVC_TAD_RT_SIZE);
+
+struct rtc_qcom_gio {
+	struct regmap *regmap;
+	struct rtc_device *rtc;
+};
+
+static int rtc_qcom_gio_read_time(struct device *dev, struct rtc_time *tm)
+{
+	struct rtc_qcom_gio *rtc = dev_get_drvdata(dev);
+	struct tad_rt rt;
+	int ret;
+
+	ret = regmap_bulk_read(rtc->regmap, GIO_SVC_TAD_RT_ADDR, &rt,
+			       sizeof(rt) / PMIC_GIO_REG_GRANULARITY);
+	if (ret)
+		return ret;
+
+	/*
+	 * VALID is set by the firmware once the RTC time has been programmed.
+	 * However, the firmware can be configured (via the
+	 * force-time-valid-flag-false devicetree property) to always report
+	 * VALID as cleared, as a workaround to make Windows resynchronize the
+	 * time after a BIOS to OS handover. A cleared VALID bit therefore does
+	 * not mean the time was never set or that the returned values are
+	 * wrong, so don't fail the read; only dump the registers for debugging.
+	 */
+	if (!FIELD_GET(RT_HMS_VALID, rt.hms))
+		dev_dbg(dev, "RTC registers: ymd=%#010x hms=%#010x\n", rt.ymd, rt.hms);
+
+	tm->tm_year = FIELD_GET(RT_YMD_YEAR, rt.ymd) - 1900;
+	tm->tm_mon = FIELD_GET(RT_YMD_MONTH, rt.ymd) - 1;
+	tm->tm_mday = FIELD_GET(RT_YMD_DAY, rt.ymd);
+	tm->tm_hour = FIELD_GET(RT_HMS_HOUR, rt.hms);
+	tm->tm_min = FIELD_GET(RT_HMS_MINUTE, rt.hms);
+	tm->tm_sec = FIELD_GET(RT_HMS_SEC, rt.hms);
+
+	return 0;
+}
+
+static int rtc_qcom_gio_set_time(struct device *dev, struct rtc_time *tm)
+{
+	struct rtc_qcom_gio *rtc = dev_get_drvdata(dev);
+	struct tad_rt rt = {};
+
+	/*
+	 * The firmware requires the whole TAD_RT block to be written in a
+	 * single transaction. Leave ms_tz and daylight zeroed, which
+	 * represents a UTC time without any daylight saving adjustment, as
+	 * the RTC time is always kept in UTC.
+	 */
+	rt.ymd = FIELD_PREP(RT_YMD_DAY, tm->tm_mday) |
+		 FIELD_PREP(RT_YMD_MONTH, tm->tm_mon + 1) |
+		 FIELD_PREP(RT_YMD_YEAR, tm->tm_year + 1900);
+
+	rt.hms = FIELD_PREP(RT_HMS_VALID, 1) |
+		 FIELD_PREP(RT_HMS_SEC, tm->tm_sec) |
+		 FIELD_PREP(RT_HMS_MINUTE, tm->tm_min) |
+		 FIELD_PREP(RT_HMS_HOUR, tm->tm_hour);
+
+	return regmap_bulk_write(rtc->regmap, GIO_SVC_TAD_RT_ADDR, &rt,
+				 sizeof(rt) / PMIC_GIO_REG_GRANULARITY);
+}
+
+static const struct rtc_class_ops rtc_qcom_gio_ops = {
+	.read_time = rtc_qcom_gio_read_time,
+	.set_time = rtc_qcom_gio_set_time,
+};
+
+static int rtc_qcom_gio_probe(struct auxiliary_device *adev,
+			      const struct auxiliary_device_id *id)
+{
+	struct device *dev = &adev->dev;
+	struct rtc_qcom_gio *rtc;
+
+	rtc = devm_kzalloc(dev, sizeof(*rtc), GFP_KERNEL);
+	if (!rtc)
+		return -ENOMEM;
+
+	rtc->regmap = dev_get_regmap(dev->parent, NULL);
+	if (!rtc->regmap)
+		return -ENODEV;
+
+	dev_set_drvdata(dev, rtc);
+
+	rtc->rtc = devm_rtc_allocate_device(dev);
+	if (IS_ERR(rtc->rtc))
+		return PTR_ERR(rtc->rtc);
+
+	rtc->rtc->ops = &rtc_qcom_gio_ops;
+	rtc->rtc->range_min = RTC_TIMESTAMP_BEGIN_2000;
+	rtc->rtc->range_max = RTC_TIMESTAMP_END_2099;
+	clear_bit(RTC_FEATURE_UPDATE_INTERRUPT, rtc->rtc->features);
+
+	return devm_rtc_register_device(rtc->rtc);
+}
+
+static const struct auxiliary_device_id rtc_qcom_gio_id_table[] = {
+	{ .name = "pmic_gio.rtc", },
+	{},
+};
+MODULE_DEVICE_TABLE(auxiliary, rtc_qcom_gio_id_table);
+
+static struct auxiliary_driver rtc_qcom_gio_driver = {
+	.name = "rtc_qcom_gio",
+	.probe = rtc_qcom_gio_probe,
+	.id_table = rtc_qcom_gio_id_table,
+};
+
+module_auxiliary_driver(rtc_qcom_gio_driver);
+
+MODULE_DESCRIPTION("Qualcomm GIO RTC driver");
+MODULE_LICENSE("GPL");

-- 
2.43.0

