Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370836;
	b=xKhJacOdXJnIZ7DaNOaTnRR2l3zr/6UFW4PRIw375VgNnai7hk3K/nCBCoupgWIdgoIR
	 YcWM6L6qIp59EUPniLn2yDPGsmi6L0gpVhWjb5rPCpSl0jwz4bkZpeBVXoTB5k2XReMBx
	 vjXItesqosDYRE/9z4gLWfW5fTKTpsYgm4OOHRSbcdSs6kJsgHtnjTmmNwObbvqEEjn9N
	 yrCIVA2HmEgB49yFqEQPwpl+fDylYxSUpSy+eWt6IvdV00esnKf1rhMru420XCOWonji1
	 DXxRI4padg/D6k9n3+ubvDDua/DtOUY/SrZF3GDoR3d76bkGuzXdM+FC5qEbqH5nRnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370836;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5WFHWc7kDG/f+2tSphmcQmip6Qu5BPK7Sh/6CcM+5Qs=;
	b=1NUquarqgc1eECtJLLggxiKHPnQ1goVyKHZ9XtENEK4AgcZxe6yrsCUV+qOh1+Vy4PUk
	 LfAId1ljIxvyM8roWB9CsmqzoOYuIBabEHpbek/aw0Ob3wloyVyrFTSktVJxW59YdN7Tp
	 EK31Xy9gVgFNevxe5ieyJjf5yXqRcGme6p3d/h22zf+qI6VSAKR01t9B/A4KloM6d29JU
	 iw+49aTki3Uyw8UO4uRvn00y+9VSt2Q7qPk2akdO6d96DR+Okb4cSllzad6wFYartxBsL
	 CuRY5UIq1htW7X/VLyGMBicr3QLwE0My0xTEuIO59P1ioIJXR+jcy8i3ZUIage5KotQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="mrvQmvd/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SSFji8ET;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BD6606A6B4
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 07:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7BD6606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mrvQmvd/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SSFji8ET
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GI4i2911628
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 07:53:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5WFHWc7kDG/
	f+2tSphmcQmip6Qu5BPK7Sh/6CcM+5Qs=; b=mrvQmvd/uRyv4ChQ6Ap/B/jAQqK
	3I4c1Hjl0mGqBsYy8e51AyhrkcXOQA7/I0CKIDf9bfSzTPclNCHKEGBUDnECmWlp
	G33k7W1LEfZvyNXcHjBR/bKvkdme6gRBjjhVQ4Z4EgAukeEyey1dmy/FAw2IE8ox
	GXhBZbxoxKv/fx2Q4pt/IK0oUXbZHnht48tcj20frTAyAvDrq0lG7qel4G4jRRyS
	ZR7xITLUb6t70WAGCC7x45Fr4cmtq0TY0CcrZERa+XRYPXTw4Mvf1Gv8KvLlIrV0
	0qJ4blp6DdQcH5Vm+5X6fm5d7tfGzlOEimXmeBklNpAalrcGpImHa+UiKxw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qreq0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:55 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-98a9c848bf0so112363241.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 23:53:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370834; x=1796975634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5WFHWc7kDG/f+2tSphmcQmip6Qu5BPK7Sh/6CcM+5Qs=;
        b=SSFji8ETwNhBwMmUrNmuPTV9rN/Flb/7ZLrxKsERUgP/TLI6qjTTS6BvUj21FPMGiH
         V0nITAD1cwbHDAPk4f6Xk+kqmnDdMTltpH449SegJFgQZfoS7SGOg+t7X0WChSpU6moK
         laLsSydV0CP57TEcOhQCT/WwiSUiHXi/D1mXbamfcNDPEThKUZ/27lAQmz3y1A6Bb/Kr
         bz2WGNmm56FzPMtDFfhsHAk0C9Vws8+bqZ7kG3f/2uxCIvdL4XBAmgwH6USvyT549eQO
         xb9QWChgvIjeNELQ7TWSeN3QV/ylV18Ss/8Oxy1xXw4NUkrSPU6cmC5w2xhKgexNrPQB
         YfdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370834; x=1796975634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5WFHWc7kDG/f+2tSphmcQmip6Qu5BPK7Sh/6CcM+5Qs=;
        b=J5w8G+T7L/tYxZ7WDGwjHHJPcmy7LClF9v2GZNYQhM/MfbbXPE2TmIIYOrk3RGHgGc
         D+Yt2XoW0tXWZz+eiji8MOlV0SEAGj14WQYG1L9KDFxrJEa46PI2vdatTWgsT8q/YyBe
         KB+9P/OKBaks6vObSo9KQ8Zy9tHOMRkD1CrUws2dZoVZ+2Ax7eFUlaqZFRgnfmnOZt4z
         m0NYsfoKjiyIIWbxzlCR1l8S/7927QXYwn+56TVXxwf8lidCEJXHpZzo9Sd5v/biy61d
         I11u4RS1esMwHQM5tKFv38lZNHwLJby/osq1z3UYMScet9IARqkvzpvWoqpxYJw/SqCa
         7olA==
X-Forwarded-Encrypted: i=1; AL+hErHydBXJpB+8B6Efct/JYUDGIX8lQ7xr+RlwMEe1obsrQHQd6gGlApnUNDCR8UbtSisyP4UMH3bahhMf/TFh@vger.kernel.org
X-Gm-Message-State: APuU4Z8H6gw4+IhMprGYtSNlnnql9ZFuuWCJgJ7J/YD7X3vsqEeUWMSY
	CUGHsPUhzUZsgSE15jDrz9cfjWUIKVxrfm7GALWhRHrNKZQ5/DBekSCFA6BfjcmnC4VD+DgHYJU
	IFhJXw4k+ZW3GQfHfgCqKZg17WziHhQ97zw0TtsJfX2hvPBQuKlE+EuJNK9eQL+rmHbZJ
X-Gm-Gg: AZFdTZc6qKGlgwnenz5H8bYdW8aoueol61wt2LVMEPNbBbcXe+Q5mv1NMuNjciP8oFH
	yCmTJoTGVM//ZsIDPL6bo1/bnl5JmHTRa9SBpdoCfXt2o3IybDCaGIkm3Ooe1lfNUYi4yN+fxJw
	jmsIPAKVb6MKWxPoInUsFv9E008Jx0T6kFoOAULCU8PqrNEdinK1p7z7wVdEdmT3ZkD5WkCD0J9
	978GFw/a14ejVC6rpx0lpCjIzBrOPY720dP1chm++dgDXdDYERuRfi984QwWZWmgY//fwhHPmzo
	KvBvvfSoIqmAC2OJ5/npWyElBa5Im2+xL2ZizRGC+gu7COP+kjpNOKRwrgXaNpVbUHSh7EgAt/Z
	jvX9T52gG1MzgMIZd8kPeTPZgYlkgBDpt1bOJYSOB6aZQwVWQnO7l3b7bf+QVJhR9pV5yHxf/
X-Received: by 2002:a05:6102:644d:b0:7c3:fc96:fbdc with SMTP id ada2fe7eead31-7daec8df550mr745247137.37.1796370834062;
        Thu, 03 Dec 2026 23:53:54 -0800 (PST)
X-Received: by 2002:a05:6102:644d:b0:7c3:fc96:fbdc with SMTP id ada2fe7eead31-7daec8df550mr745226137.37.1796370833623;
        Thu, 03 Dec 2026 23:53:53 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:52 -0800 (PST)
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
Subject: [PATCH v2 05/10] media: qcom: cam-icc: add the SM8250 data
Date: Fri,  4 Dec 2026 09:53:34 +0200
Message-Id: <20261204075339.4077387-6-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Ne9zRGD4 c=1 sm=1 tr=0 ts=6b127193 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=6NGj1owJ4An1Qiry0JEA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX8QVAZhSngs8y
 9xSLqjvk2Nk2lQKnAKXfaMIPu1lLaoEzsanzVkT4Lkfq/qZKiFSADGTNnf8hhs0Kcn+0Jtllrsv
 iL11ttMRiaEclGn22dWP06/skbr2O0JjLeK4eOIGzOMbvjUXeakCl3w2ECNdwNVf7S4GOa4tEGx
 c3l8A3E8PhmFnGXoOL2YfePe6odjjzY1nx61y+WoVazTqo8SVqCLtXhONciWqRg9ooQHg2kc6Yd
 r2ekzksVbGkNwwc3GogS2by40pGBqNm/LsKWSbmHm9fjgxKV0ghdWAxDSwJydA2Cs3QahJ+d6JJ
 b30iXXOzONOHlER4NC+/vsO0xq89Y/8hn16wcsmRyBpW5NBvhuIpI2h+rJvn0byUYdWPZ3K10p1
 1q5IPBFC9EhL1HdIbV02IIMmmgQM1pQgr8GYEqOLF9gGCYJsORVK5BfURP9c8sUlcmTu2HYfNPB
 sRod+QnT1UvQDYcvcmw==
X-Proofpoint-ORIG-GUID: X_v-sKqBDxyPxRRtljkMUhtRL60YYun7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfXyV9M+UeUVY3P
 YtlCGrmKTZDbewmwQIBcJWatN1d1fXWu/PXFfyww3A43uUvbn93/TwWJUwap6Tqwt39tqnNhcwB
 +5XaTFqnc65+43YtD8WbaK27pz7kIf8=
X-Proofpoint-GUID: X_v-sKqBDxyPxRRtljkMUhtRL60YYun7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 phishscore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 malwarescore=0 clxscore=1015 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040031

Add the SM8250 camera NoC nodes, MMCX rail, static QoS settings and
error interrupt sources. The port list, the rail levels and the QoS
values are taken from the downstream camera driver of this SoC.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/cam-icc/Makefile  |   2 +-
 .../platform/qcom/cam-icc/qcom-cam-icc-core.c |   1 +
 .../platform/qcom/cam-icc/qcom-cam-icc-core.h |   2 +
 .../qcom/cam-icc/qcom-cam-icc-sm8250.c        | 127 ++++++++++++++++++
 4 files changed, 131 insertions(+), 1 deletion(-)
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
index dbfccdb30da3..05086221728f 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
@@ -534,6 +534,7 @@ static int qcom_cam_icc_opp_init(struct qcom_cam_icc *camnoc)
 }
 
 static const struct of_device_id qcom_cam_icc_of_match[] = {
+	{ .compatible = "qcom,sm8250-cam-icc", .data = &qcom_cam_icc_sm8250_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_cam_icc_of_match);
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
index eee7eb9c4c2d..eb2852978bd3 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
@@ -124,4 +124,6 @@ struct qcom_cam_icc_data {
 		.clear_off = QCOM_CAM_ICC_##_type##ERRCLR_LOW,		\
 	}
 
+extern const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data;
+
 #endif
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
new file mode 100644
index 000000000000..5a07bc61c704
--- /dev/null
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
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
+		.link = SLAVE_CAMNOC_AHB,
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
+static const struct qcom_cam_icc_erl sm8250_err_log = {
+	.base = 0x7000,
+	.sbm_mask = BIT(0),
+};
+
+const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data = {
+	.rate_clk	= "camnoc_axi",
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
-- 
2.34.1

