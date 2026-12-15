Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329246;
	b=A4LZcAErQnQfYBWDXOZfC53IzGB55Dz/MjQGqC+nZvwXpn4YkqhG8MFittr5tzbS5XC4
	 aziPqhPgufeDs4PyQ5CskHj5ouIWAKP/W87tKnVWCNFFFMB7Ul0sZoVJamZP9qAcTzPXw
	 YE2dtWINpa7yk4/50205WLqtoatgBYCakBjlx6VNxILWuiqEt6O6jWQuUbXRW+81JcJwE
	 ME1fJCf8NGa933IeKCyaq1RouNlN6LgsfTJMZIpPGAXiq5YXnTarInK9lPnh80gggN6VO
	 V4Mr5qlQNb6iTJbBsWQ9UCq16L8BgOY675bM5St7CJETlnIW45RcT0bNnq3xxdF4yQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329246;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5+a/AQZ435r6vAIVxZ0niZCr5qVLfaGChAQw1Gc+x1s=;
	b=AxARCA5zwq+p3T8R1hEjIhG548FUwjKZyumT9SFB44lwPzvbHhPH9z52APug0zR6jsGI
	 z+JQ+cqSLHJ3dRI/wGNIG5klK6It440jzZTIbXg51N/03ZlJOaX7Mj+RkKQQUkHYxvnDq
	 w+e9zXMky/taYVhXIu4VVr7uNiam9vM9YHBwF6SkjQszYZMgjGS66NYK6N3YJ7feG12w1
	 aiuMPREmuK/bSwWoSFKuU3VBR508mjXXIERBaWU5xD02ISJ2HE5cETcUfbLo6kTUkDxM6
	 m7F7YdS/KbH0TguPUkDXe44xcx0/I/x9Dl0+iIW2IwTsUuOLcjyEbewgKZGG+EP1d2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3itSn70;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g8VgpVz9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3753606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3753606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3itSn70;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g8VgpVz9
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9KYkM2932270
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:07:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5+a/AQZ435r6vAIVxZ0niZCr5qVLfaGChAQw1Gc+x1s=; b=e3itSn70gpyznAmM
	d4u7EJ+aJtn1hKRLgum7sCo4oeI4DKkSSCFL4yhQ41j3LKhU9d7ARjAR5HRu1z50
	a/XyLmsoXu4UZZPnOTrXKVkf40iBAJ/KAy5hncQFWXVgd0ESz0KaCX53HBdE7biY
	TwcETeTow3UXp5zJFPgyR+UgQdv7x3Tu3QKCTZMABhaxqoFrFKz6fpByOupGTTXj
	zzsTSvfRqG04UgbWgjK0eCyJs7a+h9ULbsVCqhD+JNHYuD9zmijgXTXjsmm1aANJ
	vlngUG7YeTZWA2MtC4l1f7XvwCiIQGZDLlEVuNUdtf0iS4I7pl5jQPF4NR39c/Rj
	tXO5hQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd51mjj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:07:24 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923e8c7d8ebso6324366d6.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329244; x=1797934044; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5+a/AQZ435r6vAIVxZ0niZCr5qVLfaGChAQw1Gc+x1s=;
        b=g8VgpVz9lptRU0mi4qYsZ+aTisKZYPScosKNUZCQQKQVXvMdeBv7sqQkhev1d4t+R8
         sEqb7UFsaw+lgk+lWI5OX93hCaIstMuPltskmkukWkL2IfOuMvFjKLVMKs1KBz5DRgnl
         crJfFkHwrPlWRmbdJQJlaJPseY3gLCpUa9NZ2gGE5wSl2vOI2McJWc8dV/iFjGDs09YB
         kXCXAiZsGscIuzsBqgqngt43Lcu2yHh75Oa5+bRKxHdu1LtlwckfNng0DbXZTSH9nprO
         1YJ52EVmSYbTPPmhXRXp0i5h0ejRl+Ltu4TaOMLbiUfeXf0qKGjEC+B2qGQwau+SJmxW
         jdPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329244; x=1797934044;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5+a/AQZ435r6vAIVxZ0niZCr5qVLfaGChAQw1Gc+x1s=;
        b=SfxVka098Z0Kr8l/5HXlTN3o/HfAslqRaAq4v7xdBqlBhvfr9AN7JCE+GZTuQ/CVKs
         sLbviWsBfxAssrZhv4dzT98WJiXLcLrGdHcUoY18QVyA3DUNH6aS7YOxXBQOi+Mm0A/3
         c5JO+OIQTKotEg/rHrbm2Q5ULAXD6YqsL/FWAc403p4Wo5ZppOoXemx33MDv5IaH8QM3
         A12ZI+dI3Den+MbuhrqVPRHnTGL1Z4EaFaudHxj/XESfpnZaw0UnAMgQdHUFjqffJkBT
         9+2qOLtRyM8zOJrgmCpCQ6j5NPQQRCIrOtPz7dUes4FSlbGWoPauHXK3CVQOJN6RJsZn
         uSmQ==
X-Forwarded-Encrypted: i=1; AL+hErGCcj/PgoNJgXxipL3CSxNWWANuXAFqakbmZmSId4R4i4WvNENIJJo46F5nDP6o2uEr+JbCaprTXdHgEyp0@vger.kernel.org
X-Gm-Message-State: AB4q+uECBeaGIWGQyhIU9DR9hdGko1L/K3Qdw9a+6En7IuBmbxPMybIx
	H8mKCI2xbIVyRE6KzDFXuT9hKZUtfwrSy3T0zCMEtdaPflzmVXVYWSGFFljFrBbzqDYcELfx3bK
	xYtloudnlIwZJkBB4gVI33LZp9G+oXULWpOV2tpZQGEFNIhS43ACn7UIULCQ3RwrtepZ6
X-Gm-Gg: AZFdTZdtwCo5nDOukYKEKJQgd4SxE0fzEp2LxbUpDlltQGhcJEw6wapnPBp/5vDBOx4
	M9hccxOPX0klnhlwgeK1SH+RPlr2iVIjKm4eIuAYJ/LWm0k0d2q5wwDRLDpMEG7qxuTZGJBXf9o
	9nBXbN1r9kNHtk3zCU4hodoUv3zeOtpNXjzuvVel729LBsEel230QEjyyyKdK6m92YHoiXeyNhy
	PmEv0e1MSWpCbX+tdBnmr9M/PNXRX7XTEiGPLQ0bagkSs3HtahZsa1pJHLBB1UMc9lYHPAtwhwP
	wxtlyv84jdeV6NVhvRqSUD57Xj3A1ESO13e3ZGzCmpCt+/gUqmE6WJ0fTaxTTrAvXcSBH4oVjqU
	i+ZRgGOHjnR0DsXPCrHjrxiunEGVqye4jgJQpvbO7LuwPQZmmsRBLI/ZypXK0lVEhAGlLO2xnWD
	/KmQUPIDZGbVGN06J9Hj4PehxKFI98JSlAFSBWZZLgKxH4dY9sUfyhryY=
X-Received: by 2002:ad4:4ee4:0:b0:923:e754:d7e6 with SMTP id 6a1803df08f44-923fc160391mr174124116d6.54.1797329243684;
        Tue, 15 Dec 2026 02:07:23 -0800 (PST)
X-Received: by 2002:ad4:4ee4:0:b0:923:e754:d7e6 with SMTP id 6a1803df08f44-923fc160391mr174123776d6.54.1797329243206;
        Tue, 15 Dec 2026 02:07:23 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924269d6111sm7282006d6.7.2026.12.15.02.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:07:22 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:06:51 +0800
Subject: [PATCH v2 3/5] media: qcom: camss: vfe: Add support for VFE 900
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
Message-Id: <20261215-nord-v2-3-eba48ff9413d@oss.qualcomm.com>
References: <20261215-nord-v2-0-eba48ff9413d@oss.qualcomm.com>
In-Reply-To: <20261215-nord-v2-0-eba48ff9413d@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329219; l=8462;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=UwVcIOqA2pp2ue6SexVdL874deTkPNsXabvtcfCCiFc=;
 b=A5zOBhhn3OYbmZjCcuJQ4ToTWZAQ33UneqQoiVyrUOJxHlbQc4nOCI3tp2Wm4uP5GkTGDlCXG
 8lLYsCA5tWtAYZoq9GnQJjtcAzf9+oabRu3Obeu8Kr1RI/zKjiRyFA/
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b21115c cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=dxflWE1pKZC5DUHSKu0A:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX6UkEG9vjTUi3
 jMCf9VNMRnRL+YMhkYZV0UU4BGn5GdXgsjIEcx2tx4rTLh2yVVkjEd2SRSCsjGQaUZsU7TyuoIF
 XZ4BYzmR0PkoHAK+qxRGxvCMJ7OnMYlTANPRfN+dU5ZqjJUrb+rYSy9zYVcFpdX5q/32t2o8/yw
 n/DXGBrcy83xQ++bJvy+Jb+IirIYqQWxBb2k903hwFDusuS4yrlM5Jqeic6Qgr8ZoTYZ4xZdbrD
 oXygqSRXMKNOYKy4SmL0fNUwQyYJllInS2/+W+Reox/MiMawEnwb9pWtMGo0FPRTOYbe03xVsPq
 b2pnHx1KLj5dBeyYmFIJl1tOsp6JGQHvCklnMJ3Mw/+dzWcX+brfVivrkxaCmN/n076UK1mrFiN
 mvKFtQbd+0LgF+jSYJNUDo2aIHdAQ11BUB6o2SlAmkCME3ukQgVf5KbxHkTEAcpbHxEzi06tedl
 Ms6cpry04GDPuFh4jhA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX/Sr+jNkCpUbG
 5hm0LLmWo4Yytgh136d9Nx+Kk8VsJ3xsT/0BDwqkzHyib5fjEuVC4QtONdD+HpPSlL+GtzukCfu
 TUiK1+2zbwKZ56JodyeZX7AKVsB8dl4=
X-Proofpoint-ORIG-GUID: i2znqB5_M-ANlZVQWcp-wzPQCmd21uy3
X-Proofpoint-GUID: i2znqB5_M-ANlZVQWcp-wzPQCmd21uy3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150040

Add support for the VFE 900 found on the Nord SoC. It is programmed
like VFE 1080, but the bus write registers are at different offsets,
the CGC override of the full IFE is split over two registers, and the
address registers take byte addresses instead of 256 byte units.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/Makefile        |   1 +
 drivers/media/platform/qcom/camss/camss-vfe-900.c | 210 ++++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss-vfe.h     |   1 +
 3 files changed, 212 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/Makefile b/drivers/media/platform/qcom/camss/Makefile
index f8b455f285e022675750d022b57b2f0a2beb8e44..837aa877cc7757a51e47c2ee8dd0d8684c06572f 100644
--- a/drivers/media/platform/qcom/camss/Makefile
+++ b/drivers/media/platform/qcom/camss/Makefile
@@ -27,6 +27,7 @@ qcom-camss-objs += \
 		camss-vfe-340.o \
 		camss-vfe-480.o \
 		camss-vfe-680.o \
+		camss-vfe-900.o \
 		camss-vfe-1080.o \
 		camss-vfe-gen1.o \
 		camss-vfe-gen3.o \
diff --git a/drivers/media/platform/qcom/camss/camss-vfe-900.c b/drivers/media/platform/qcom/camss/camss-vfe-900.c
new file mode 100644
index 0000000000000000000000000000000000000000..de1dc90699aa8b3ac585c4135cb477cec025b9a7
--- /dev/null
+++ b/drivers/media/platform/qcom/camss/camss-vfe-900.c
@@ -0,0 +1,210 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * camss-vfe-900.c
+ *
+ * Qualcomm MSM Camera Subsystem - VFE (Video Front End) Module 900
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+
+#include "camss.h"
+#include "camss-vfe.h"
+
+/* VFE-900 Bus Register Base Addresses */
+#define BUS_REG_BASE				(vfe_is_lite(vfe) ? 0x400 : 0x700)
+
+#define VFE_BUS_WM_CGC_OVERRIDE			(BUS_REG_BASE + 0x08)
+#define		WM_CGC_OVERRIDE_ALL			(0xFFFFFFFF)
+#define		WM_CGC_OVERRIDE_LITE_ALL		(0xFF)
+
+#define VFE_BUS_WM_TEST_BUS_CTRL		(BUS_REG_BASE + 0x144)
+
+/* Clients 32-39, VFE lite has no such register */
+#define VFE_BUS_WM_CGC_OVERRIDE_1		(BUS_REG_BASE + 0x148)
+#define		WM_CGC_OVERRIDE_1_ALL			(0xFF)
+
+#define VFE_BUS_WM_CFG(n)			(BUS_REG_BASE + 0x800 + (n) * 0x100)
+#define		WM_CFG_EN				BIT(0)
+#define		WM_VIR_FRM_EN				BIT(1)
+#define		WM_CFG_MODE				BIT(16)
+#define VFE_BUS_WM_IMAGE_ADDR(n)		(BUS_REG_BASE + 0x804 + (n) * 0x100)
+#define VFE_BUS_WM_FRAME_INCR(n)		(BUS_REG_BASE + 0x808 + (n) * 0x100)
+#define VFE_BUS_WM_IMAGE_CFG_0(n)		(BUS_REG_BASE + 0x80C + (n) * 0x100)
+#define		WM_IMAGE_CFG_0_DEFAULT_WIDTH		(0xFFFF)
+#define VFE_BUS_WM_IMAGE_CFG_2(n)		(BUS_REG_BASE + 0x814 + (n) * 0x100)
+#define		WM_IMAGE_CFG_2_DEFAULT_STRIDE		(0xFFFF)
+#define VFE_BUS_WM_PACKER_CFG(n)		(BUS_REG_BASE + 0x818 + (n) * 0x100)
+
+#define VFE_BUS_WM_IRQ_SUBSAMPLE_PERIOD(n)	(BUS_REG_BASE + 0x830 + (n) * 0x100)
+#define VFE_BUS_WM_IRQ_SUBSAMPLE_PATTERN(n)	(BUS_REG_BASE + 0x834 + (n) * 0x100)
+
+/* VFE lite has no such registers */
+#define VFE_BUS_WM_FRAMEDROP_PERIOD(n)		(BUS_REG_BASE + 0x838 + (n) * 0x100)
+#define VFE_BUS_WM_FRAMEDROP_PATTERN(n)		(BUS_REG_BASE + 0x83C + (n) * 0x100)
+
+#define VFE_BUS_WM_MMU_PREFETCH_CFG(n)		(BUS_REG_BASE + 0x860 + (n) * 0x100)
+#define VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(n)	(BUS_REG_BASE + 0x864 + (n) * 0x100)
+
+/*
+ * IFE write master client IDs
+ *
+ * MAIN C0/C1/C2/UV		0-3
+ * PIXEL_RAW			4
+ * W_IR				5
+ * AI_1 C0/C1/C2/UV		6-9
+ * AI_2 C0/C1/C2/UV		10-13
+ * HV_DS16 / HV_DS4		14-15
+ * STATS BG_IR..BLTM		16-27
+ * RDI0				28
+ * RDI1				29
+ * RDI2				30
+ * ...
+ * RDI11			39
+ *
+ * IFE Lite write master client IDs
+ *
+ * RDI0			0
+ * RDI1			1
+ * RDI2			2
+ * RDI3			3
+ * GAMMA		4
+ * STATES_BE		5
+ */
+#define RDI_WM(n) ((vfe_is_lite(vfe) ? 0x0 : 0x1C) + (n))
+
+static void vfe_wm_start(struct vfe_device *vfe, u8 wm, struct vfe_line *line)
+{
+	struct v4l2_pix_format_mplane *pix =
+		&line->video_out.active_fmt.fmt.pix_mp;
+
+	wm = RDI_WM(wm);
+
+	/* no clock gating at bus input */
+	if (vfe_is_lite(vfe)) {
+		writel(WM_CGC_OVERRIDE_LITE_ALL,
+		       vfe->base + VFE_BUS_WM_CGC_OVERRIDE);
+	} else {
+		writel(WM_CGC_OVERRIDE_ALL, vfe->base + VFE_BUS_WM_CGC_OVERRIDE);
+		writel(WM_CGC_OVERRIDE_1_ALL,
+		       vfe->base + VFE_BUS_WM_CGC_OVERRIDE_1);
+	}
+
+	writel(0x0, vfe->base + VFE_BUS_WM_TEST_BUS_CTRL);
+
+	/* The address registers take a byte address on VFE 900 */
+	writel(ALIGN(pix->plane_fmt[0].bytesperline, 16) * pix->height,
+	       vfe->base + VFE_BUS_WM_FRAME_INCR(wm));
+	writel((WM_IMAGE_CFG_0_DEFAULT_WIDTH & 0xFFFF),
+	       vfe->base + VFE_BUS_WM_IMAGE_CFG_0(wm));
+	writel(WM_IMAGE_CFG_2_DEFAULT_STRIDE,
+	       vfe->base + VFE_BUS_WM_IMAGE_CFG_2(wm));
+	writel(0, vfe->base + VFE_BUS_WM_PACKER_CFG(wm));
+
+	/* no dropped frames, one irq per frame */
+	if (!vfe_is_lite(vfe)) {
+		writel(0, vfe->base + VFE_BUS_WM_FRAMEDROP_PERIOD(wm));
+		writel(1, vfe->base + VFE_BUS_WM_FRAMEDROP_PATTERN(wm));
+	}
+
+	writel(0, vfe->base + VFE_BUS_WM_IRQ_SUBSAMPLE_PERIOD(wm));
+	writel(1, vfe->base + VFE_BUS_WM_IRQ_SUBSAMPLE_PATTERN(wm));
+
+	writel(1, vfe->base + VFE_BUS_WM_MMU_PREFETCH_CFG(wm));
+	writel(0xFFFFFFFF, vfe->base + VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(wm));
+
+	writel(WM_CFG_EN | WM_CFG_MODE, vfe->base + VFE_BUS_WM_CFG(wm));
+}
+
+static void vfe_wm_stop(struct vfe_device *vfe, u8 wm)
+{
+	wm = RDI_WM(wm);
+	writel(0, vfe->base + VFE_BUS_WM_CFG(wm));
+}
+
+static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
+			  struct vfe_line *line)
+{
+	wm = RDI_WM(wm);
+	writel(addr, vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
+
+	dev_dbg(vfe->camss->dev, "wm:%d, image buf addr:0x%x\n", wm, addr);
+}
+
+static void vfe_reg_update(struct vfe_device *vfe, enum vfe_line_id line_id)
+{
+	int port_id = line_id;
+
+	camss_reg_update(vfe->camss, vfe->id, port_id, false);
+}
+
+static void vfe_reg_update_clear(struct vfe_device *vfe,
+				 enum vfe_line_id line_id)
+{
+	int port_id = line_id;
+
+	camss_reg_update(vfe->camss, vfe->id, port_id, true);
+}
+
+static void vfe_addr_update(struct vfe_device *vfe, enum vfe_line_id line_id)
+{
+	int port_id = line_id;
+
+	camss_addr_update(vfe->camss, vfe->id, port_id, false);
+}
+
+static void vfe_addr_update_clear(struct vfe_device *vfe, enum vfe_line_id line_id)
+{
+	int port_id = line_id;
+
+	camss_addr_update(vfe->camss, vfe->id, port_id, true);
+}
+
+static const struct camss_video_ops vfe_video_ops_900 = {
+	.queue_buffer = vfe_queue_buffer_v2,
+	.flush_buffers = vfe_flush_buffers,
+};
+
+static void vfe_subdev_init(struct device *dev, struct vfe_device *vfe)
+{
+	vfe->video_ops = vfe_video_ops_900;
+}
+
+static void vfe_global_reset(struct vfe_device *vfe)
+{
+	vfe_isr_reset_ack(vfe);
+}
+
+static irqreturn_t vfe_isr(int irq, void *dev)
+{
+	/* nop */
+	return IRQ_HANDLED;
+}
+
+static int vfe_halt(struct vfe_device *vfe)
+{
+	/* rely on vfe_disable_output() to stop the VFE */
+	return 0;
+}
+
+const struct vfe_hw_ops vfe_ops_900 = {
+	.addr_update = vfe_addr_update,
+	.addr_update_clear = vfe_addr_update_clear,
+	.global_reset = vfe_global_reset,
+	.hw_version = vfe_hw_version,
+	.isr = vfe_isr,
+	.pm_domain_off = vfe_pm_domain_off,
+	.pm_domain_on = vfe_pm_domain_on,
+	.reg_update = vfe_reg_update,
+	.reg_update_clear = vfe_reg_update_clear,
+	.subdev_init = vfe_subdev_init,
+	.vfe_disable = vfe_disable,
+	.vfe_enable = vfe_enable_v2,
+	.vfe_halt = vfe_halt,
+	.vfe_wm_start = vfe_wm_start,
+	.vfe_wm_stop = vfe_wm_stop,
+	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_update = vfe_wm_update,
+};
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/media/platform/qcom/camss/camss-vfe.h
index c37526caf9a6fc052c3f4ab4215e635167f6da95..a9dbbd2434cadc0d39644de6e607f9e5631f4632 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.h
+++ b/drivers/media/platform/qcom/camss/camss-vfe.h
@@ -252,6 +252,7 @@ extern const struct vfe_hw_ops vfe_ops_170;
 extern const struct vfe_hw_ops vfe_ops_340;
 extern const struct vfe_hw_ops vfe_ops_480;
 extern const struct vfe_hw_ops vfe_ops_680;
+extern const struct vfe_hw_ops vfe_ops_900;
 extern const struct vfe_hw_ops vfe_ops_1080;
 extern const struct vfe_hw_ops vfe_ops_gen3;
 

-- 
2.34.1

