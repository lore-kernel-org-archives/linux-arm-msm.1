Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826151;
	b=rJoHmWqBXk0/vtBcrP3goCv8godbjpuxnhD1Wr34ZVlrQ7pyVG6YNX7+rj5JfE+sNd/F
	 InIQmqwzCbbBdMOiSBrVP5/bUHw1bQwceKyCdvP/CZdo80e8c4hoHoV5WkBNSrzPnVY+K
	 CUHSATDZBmIR4jGyBqoSP5HCL5MCjPfP2zNlCJy0WUPYJhZ0S0hhh0XigP8vl+h01vaN+
	 MXmzuHZoyoLosZGkaHRd4suOJINj4Oai84I8G4HP5oKcDl/oLGK0jbynBovuTemBIIve9
	 Fr8njRwr7ysugb63q4l8BLpRQ+biQj4+Mj/kr+nutLHLDjrsnL2oPatCm+eaV5ZEVog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826151;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eziAntuN32Mz7hJwpsoAI/06peGNtjcsbaJVeb+k04w=;
	b=n2b9fVxluUmuIMME8d1NEUGBg8RdpzlPSW0hBP6q5h6LBr4iwqG8rpAqFbGJcE9RM1Jb
	 MMmySLMdshlUw5rcKLXWHabjSugsyX7R3r/486SP+oEqu3HshMgoHaV6u7MkpPtRUcBle
	 OnUZI3xnhMp6d754JHzMM8zx8tF7reTXToYQ0r9Hj9Ocg/TCgZw+JYacZ6axZg4JHC76p
	 WPgSu4vZhXgPq18BVT6AeCaBg/s367i659rRn7g/c2ij+fB506pDLWSxd9Mw/LvOpX1oS
	 YYZsm20T+N4VB8rFQ0rOY8ZnULaoFALXxyHxHSLVZiYqGHdFZDfEO8jLkG9zXQC6SUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BjQ9h/oK";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmRsPkpP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FCE606A335
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FCE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BjQ9h/oK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmRsPkpP
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASlfV3088605
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:22:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=eziAntuN32M
	z7hJwpsoAI/06peGNtjcsbaJVeb+k04w=; b=BjQ9h/oKtTc3v9HvQ/geZx1s0C5
	XqujUa7mivG2UTgZffk7wLrLXPDbK4CWeiRiOwkHYAKKwN81lWsBjTSGb/b2HiKp
	Eo/qCpgnA9paQ/fImiLCQ/+i3ZuH41ZdoVEJw3Bpzd3FQNnXcsyhsf8CJPJgtIj4
	JycRSKKIz/3b2tkowL/TSYuhjDJ6k7cOrXZMvwCdm7U5aocc7Pc8uHb9tIwWW8EP
	welwzLtFI430IarsT4bQvhp3Jhhxwo3JrCgfYHofjolLgVOE6Ft8OYp8yZJOnaFq
	KdUoVzTAl+dWHMC40AXNQL9mB7FzcQ3u4O34wyOTNSbOVw/ZNuWSR05LWaQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173syuf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:22:29 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f053f95aadso11179695ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826148; x=1797430948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eziAntuN32Mz7hJwpsoAI/06peGNtjcsbaJVeb+k04w=;
        b=CmRsPkpPIARmKQfzYY0viC81FO5+CQ7x2mUjEu0jXaC4d5wuRdtKqd0g1jEGDT27tr
         KkVPQVjCZFcOAM+0P3rSclt/RxcmBQAsOTUpYMwHLVarsPt+Al13QGG+GOfp0Xj25Ja4
         7w0eq4CaELhC1nIm0yowZYB7O45sfTo2gyvRzf25m1hBu8SKODx4oKoAFeFeUSiPt7yf
         KmIIkxeYZ0eJqGpkTsZzAJtrQcH8U4KNCgkuA0ZU4ZPrIrF0MjwCvkkqofFcJrezgZLz
         62brmeo/hedagJ7wu7+VYKiiFx4OSouoDEztqzjAw1Kqnc10ojQGc/wku9hRPuUzfzsp
         XGew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826148; x=1797430948;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eziAntuN32Mz7hJwpsoAI/06peGNtjcsbaJVeb+k04w=;
        b=FcXiy7T87/7rKyf07BaUlSZUeee9StM7Fxv9902LkYG13xkLvwvO7rLOndUN/Wub9W
         LB9qMu2ViGmO5CccFfRjL6MnSWmp5KpH8+4tCkVxSUY0zePnkRAlmM20F92gqrfcv3oR
         xdQ7IF/bBTugKsb29bV5TAYo2buBPnc0QvrCYeXzL9QF142x+tRSUjZ7IOxFoqDF2oVE
         v0TGLfU+y67mmhbY2xsiiUYbMZeGSFS8qRVMvfr5Vuc5LA9t78l0QmAMNow7kZBeaYUw
         hPns6fnKLTMPWQfPr7piHAnMTFZTJZdJyHRtWyP0+QoEPyz7PitH1h7hXy1UZcLViDSp
         E3Ng==
X-Forwarded-Encrypted: i=1; AL+hErFFz6waarz2cSKQ6x1plycjn5xcWI93Ejl2N7Jq/tw3mSGKVrUYBlRQ5wVS8PrwweP5jtXTipYcaNKzB8DT@vger.kernel.org
X-Gm-Message-State: AB4q+uHenS0UlKTNy6NHAkCpjNm6T71ZzOfTGxLqEgmn896uUz0CZAeD
	esVbj5jqp6xMi1xNLmnFqmZPXIzKi8Cs1uiGqyTWrgtjDE6pc/TdwrOdWPrCW401hmFGbG5K2a2
	O1ZeF7ZQlfHmOWwHcdkwe5WGoFfrP/ILuwEaeWlJNdrsVw00MA5umHDJILSerN/imX1Q0
X-Gm-Gg: AZFdTZfwcw4PrgFK0ORAJg9MlRPhfbdkyHfFdevRd/mUXAXblNPA8gKj/n+8pgPCtYC
	tWo11j7bfOblH3408KmhU9U4fGczcX+Ww8mIJ+TqV80uBqJvAbPZbWn8iVCTq+G705BUGb2H+ra
	0S1fa3nANy7bAYqjuriXGTdNjVe9vHNBw/bBb+GgpmoWqgpXMsNXYv+QFFRTEM0qQ6TwG9Uu6yL
	Fe0pdeIch/WjJSLDvUyzphXkY10YmQXMcI/gMaJUfVcRIKY2bqS9d61zdYU5Oid/XAh7CNjanN1
	crDMLO6GH1at5/P6tT6ax+EyrMuq6PL9GXmVrSJsGgJavrYbvc96n0QBTrGVzTLJdNXqiddaaD3
	1atxEn2MikUy56sJLX8x2WsjZ0aFgxTYkYq6JeccYHUy8Q55f/47/uoDALepuc/9gGPQUIrKJas
	iZRLSsDQ==
X-Received: by 2002:a17:903:324d:b0:2e8:3d48:4d80 with SMTP id d9443c01a7336-2f42c436158mr28562325ad.45.1796826148092;
        Wed, 09 Dec 2026 06:22:28 -0800 (PST)
X-Received: by 2002:a17:903:324d:b0:2e8:3d48:4d80 with SMTP id d9443c01a7336-2f42c436158mr28561965ad.45.1796826147486;
        Wed, 09 Dec 2026 06:22:27 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:27 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 6/7] usb: dwc3: qcom: Support firmware-managed resource states for power management
Date: Wed,  9 Dec 2026 19:51:51 +0530
Message-Id: <20261209142152.3389756-7-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-GUID: Y8IvHTUg2i70c0YTrotQE1Aw1jLPkZT6
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b196425 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=E4PWLy23ICGMF0Juu78A:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX+lfqe0RthU5c
 CviSZfpbI0fYiJaihIaKZ+Oz/oS7eMteNnIXQmgrYJARCQYSKORm3OnuSmHAYmuuGqpziJUanYJ
 fSPLy6X1xJ3xoPIFvNH1oHXpMFKh0QY=
X-Proofpoint-ORIG-GUID: Y8IvHTUg2i70c0YTrotQE1Aw1jLPkZT6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX5XKZlCRkpuuc
 OP8XVwEwTVTtnlujVWUTLRacTrUnYs0CNDlSlj6znVTF3ElEaTFp3IpB4mPpZCpSHUkAmX5wPES
 iN5R6AVqCmBQqnkchCxJQx5R0Fx/KOrSyHH29jZaXRomrULJdAVS4losZG3zX5AaQAxFGgOWgaj
 1Mx84nEmi/Bh6OmQqn27CU6uS7nnxKe90/pZAz8wlHSYCsA3/f9U8gWc6xsrrhpHljlG5jrFolW
 w2VxOMSx+TOWFEVNW85sahsSvLRQcDNuPnawvmo2e1B56wotjG6u8y31UazQyQKtPs7CL9ITM9t
 qGe0QM+22cYHQ8bOVtHfKVcyBEFbBs4IISnwWykZPcWXE1eNzuKzo7FJIL+JCVrlcZ/foa7Hp9o
 +HsIwmXeo7F9JDSGRtGmMJBfZp5YFUYcO6IYoQscHxc+vGxyeWyiL8UcR8NwO7yvK0wPjUAyrwA
 K86E1l4Wny+t2oXfxsA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090054

Add support for firmware-managed resource handling in the Qualcomm
DWC3 USB controller driver. On platforms such as SA8255P, controller
resources are abstracted and managed collectively by firmware, and are
exposed to Linux through SCMI-backed power domains.

On SA8255P, resources such as clocks, regulators, resets, TLMM and
interconnects are controlled by firmware. The driver communicates with
firmware through two power domains:

  - "power": controls power supply (GDSC) to the USB controller
  - "bus": controls clocks and interconnects used for data transfer.
    Register accesses through the controller require the "power"
    domain to be enabled.

The clock and interconnect handling in the suspend, resume, probe and
remove paths is moved behind dwc3_qcom_resources_enable() and
dwc3_qcom_resources_disable(). They enable or disable the clocks and
interconnect paths on existing platforms, and vote the two domains on
or off when the resources are firmware-managed. The interconnect paths
are not requested for firmware-managed platforms.

The domains are voted on and off directly through runtime PM, whose
usage counting keeps each domain enabled for as long as it is required;
the driver does not attempt to track or infer any aggregate device power
state, nor does it assume what state firmware or the bootloader left the
domains in before probe.

Runtime suspend/resume vote only the "bus" domain, since the "power"
domain must remain enabled for hardware accesses that can occur while
runtime suspended. System suspend/resume vote both domains.

If system suspend is entered while the device is already runtime
suspended, only the "power" vote is still held, so system suspend
drops just that one. System resume then votes both domains back on,
which keeps the votes balanced across the cycle.

The domains are attached with devm_pm_domain_attach_list() and
PD_FLAG_NO_DEV_LINK, because runtime suspend and system suspend require
different supplier states. Runtime suspend releases only the "bus"
domain while retaining the "power" domain, whereas system suspend
releases both domains. Ordinary device-links would couple both
suppliers to the same consumer runtime PM state and therefore cannot
express the required policy. The driver consequently manages the
runtime PM references for the attached domains explicitly.

pm_runtime_put_sync() drops the domain usage count even when it
returns an error, so failures to vote a domain off are only reported.
Failing suspend on them would leave the driver thinking the votes are
still held and unbalance the next resume/suspend pair.

Enable firmware-managed resource handling for the "qcom,sa8255p-dwc3"
compatible while maintaining backward compatibility with existing
platforms that use direct resource control.

The probe error path now disables the resources through the common
helper, which also disables the interconnect paths. Clear the path
handles when dwc3_qcom_interconnect_init() fails, so the unwind does not
touch handles that were already released or never obtained.

Co-developed-by: Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Signed-off-by: Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 244 +++++++++++++++++++++++++++++++----
 1 file changed, 222 insertions(+), 22 deletions(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index 7ce007085e68..fa4a410ab7e7 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -13,6 +13,7 @@
 #include <linux/kernel.h>
 #include <linux/interconnect.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
 #include <linux/phy/phy.h>
 #include <linux/usb/of.h>
 #include <linux/reset.h>
@@ -72,6 +73,7 @@ struct dwc3_qcom_port {
 
 struct dwc3_qcom_priv_data {
 	bool power_lost_in_suspend;
+	bool fw_managed;
 };
 
 struct dwc3_qcom {
@@ -95,10 +97,26 @@ struct dwc3_qcom {
 	bool			has_eusb2_phy;
 
 	bool			power_lost_in_suspend;
+
+	bool			fw_managed;
+	struct dev_pm_domain_list *pd_list;
+};
+
+/* Firmware-managed power domains, indexed in pd_list->pd_devs[] */
+enum dwc3_qcom_pd {
+	DWC3_QCOM_PD_POWER,
+	DWC3_QCOM_PD_BUS,
+	DWC3_QCOM_NUM_PD,
+};
+
+static const char * const dwc3_qcom_pd_names[] = {
+	[DWC3_QCOM_PD_POWER]	= "power",
+	[DWC3_QCOM_PD_BUS]	= "bus",
 };
 
 static const struct dwc3_qcom_priv_data sa8255p_dwc3_qcom_priv_data = {
 	.power_lost_in_suspend	= true,
+	.fw_managed		= true,
 };
 
 #define to_dwc3_qcom(d) container_of((d), struct dwc3_qcom, dwc)
@@ -172,6 +190,164 @@ static int dwc3_qcom_interconnect_disable(struct dwc3_qcom *qcom)
 	return ret;
 }
 
+/*
+ * Firmware-managed resources
+ *
+ * Firmware owns the clocks, interconnects and GDSC and exposes them as two
+ * power domains:
+ * - DWC3_QCOM_PD_POWER ("power"): the GDSC supplying the controller
+ * - DWC3_QCOM_PD_BUS ("bus"): clocks and interconnects, which also need
+ *   "power" to be on for register accesses to succeed
+ *
+ * The domains are voted directly from the PM callbacks. The driver does not
+ * mirror the aggregate state, as the real state lives in firmware.
+ */
+
+/**
+ * dwc3_qcom_domain_attach() - Attach power domains
+ * @qcom: Pointer to the dwc3_qcom structure
+ *
+ * Attaches power domains for firmware managed resource handling. The
+ * domains are detached automatically when the driver is unbound.
+ * Returns 0 on success, negative error code on failure.
+ */
+static int dwc3_qcom_domain_attach(struct dwc3_qcom *qcom)
+{
+	struct dev_pm_domain_attach_data pd_data = {
+		/* Runtime and system suspend need different supplier states */
+		.pd_flags	= PD_FLAG_NO_DEV_LINK,
+		.pd_names	= dwc3_qcom_pd_names,
+		.num_pd_names	= DWC3_QCOM_NUM_PD,
+	};
+	struct device *dev = qcom->dev;
+	int ret;
+
+	ret = devm_pm_domain_attach_list(dev, &pd_data, &qcom->pd_list);
+	if (ret != pd_data.num_pd_names) {
+		dev_err(dev, "domain attach failed (%d)\n", ret);
+		return ret < 0 ? ret : -ENODEV;
+	}
+
+	return 0;
+}
+
+/**
+ * dwc3_qcom_power_domain_put() - Vote the power domain off
+ * @qcom: Pointer to the dwc3_qcom structure
+ *
+ * pm_runtime_put_sync() drops the usage count even on error, so only warn.
+ * Failing the caller would make it think the vote is still held and
+ * unbalance the next get/put pair.
+ */
+static void dwc3_qcom_power_domain_put(struct dwc3_qcom *qcom)
+{
+	int ret;
+
+	ret = pm_runtime_put_sync(qcom->pd_list->pd_devs[DWC3_QCOM_PD_POWER]);
+	if (ret < 0)
+		dev_warn(qcom->dev, "failed to disable power domain: %d\n", ret);
+}
+
+/**
+ * dwc3_qcom_domains_get() - Vote the firmware-managed domains on
+ * @qcom: Pointer to the dwc3_qcom structure
+ * @bus_only: If true, leave the power domain untouched and only vote bus
+ *
+ * Each call must be paired with dwc3_qcom_domains_put() using the same
+ * @bus_only. Runtime PM usage counting keeps a domain on for as long as it
+ * is needed, regardless of the state firmware left it in.
+ * Returns 0 on success, negative error code on failure.
+ */
+static int dwc3_qcom_domains_get(struct dwc3_qcom *qcom, bool bus_only)
+{
+	struct device *power_dev = qcom->pd_list->pd_devs[DWC3_QCOM_PD_POWER];
+	struct device *bus_dev = qcom->pd_list->pd_devs[DWC3_QCOM_PD_BUS];
+	int ret;
+
+	if (!bus_only) {
+		ret = pm_runtime_resume_and_get(power_dev);
+		if (ret) {
+			dev_err(qcom->dev, "failed to enable power domain: %d\n", ret);
+			return ret;
+		}
+	}
+
+	ret = pm_runtime_resume_and_get(bus_dev);
+	if (ret) {
+		dev_err(qcom->dev, "failed to enable bus domain: %d\n", ret);
+		if (!bus_only)
+			pm_runtime_put_sync(power_dev);
+		return ret;
+	}
+
+	return 0;
+}
+
+/**
+ * dwc3_qcom_domains_put() - Vote the firmware-managed domains off
+ * @qcom: Pointer to the dwc3_qcom structure
+ * @bus_only: If true, leave the power domain untouched and only vote bus
+ *
+ * Bus is released before power, as bus accesses need power to be on.
+ */
+static void dwc3_qcom_domains_put(struct dwc3_qcom *qcom, bool bus_only)
+{
+	int ret;
+
+	ret = pm_runtime_put_sync(qcom->pd_list->pd_devs[DWC3_QCOM_PD_BUS]);
+	if (ret < 0)
+		dev_warn(qcom->dev, "failed to disable bus domain: %d\n", ret);
+
+	if (!bus_only)
+		dwc3_qcom_power_domain_put(qcom);
+}
+
+/**
+ * dwc3_qcom_resources_enable() - Enable clocks and interconnect, or vote domains on
+ * @qcom: Pointer to the dwc3_qcom structure
+ * @bus_only: Firmware-managed only: leave the power domain untouched
+ *
+ * Returns 0 on success, negative error code on failure.
+ */
+static int dwc3_qcom_resources_enable(struct dwc3_qcom *qcom, bool bus_only)
+{
+	int ret;
+
+	if (qcom->fw_managed)
+		return dwc3_qcom_domains_get(qcom, bus_only);
+
+	ret = clk_bulk_prepare_enable(qcom->num_clocks, qcom->clks);
+	if (ret < 0)
+		return ret;
+
+	ret = dwc3_qcom_interconnect_enable(qcom);
+	if (ret)
+		dev_warn(qcom->dev, "failed to enable interconnect: %d\n", ret);
+
+	return 0;
+}
+
+/**
+ * dwc3_qcom_resources_disable() - Undo dwc3_qcom_resources_enable()
+ * @qcom: Pointer to the dwc3_qcom structure
+ * @bus_only: Firmware-managed only: leave the power domain untouched
+ */
+static void dwc3_qcom_resources_disable(struct dwc3_qcom *qcom, bool bus_only)
+{
+	int ret;
+
+	if (qcom->fw_managed) {
+		dwc3_qcom_domains_put(qcom, bus_only);
+		return;
+	}
+
+	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
+
+	ret = dwc3_qcom_interconnect_disable(qcom);
+	if (ret)
+		dev_warn(qcom->dev, "failed to disable interconnect: %d\n", ret);
+}
+
 /**
  * dwc3_qcom_interconnect_init() - Get interconnect path handles
  * and set bandwidth.
@@ -184,10 +360,16 @@ static int dwc3_qcom_interconnect_init(struct dwc3_qcom *qcom)
 	struct device *dev = qcom->dev;
 	int ret;
 
+	/* Interconnects are managed by firmware */
+	if (qcom->fw_managed)
+		return 0;
+
 	qcom->icc_path_ddr = of_icc_get(dev, "usb-ddr");
 	if (IS_ERR(qcom->icc_path_ddr)) {
-		return dev_err_probe(dev, PTR_ERR(qcom->icc_path_ddr),
-				     "failed to get usb-ddr path\n");
+		ret = dev_err_probe(dev, PTR_ERR(qcom->icc_path_ddr),
+				    "failed to get usb-ddr path\n");
+		qcom->icc_path_ddr = NULL;
+		return ret;
 	}
 
 	qcom->icc_path_apps = of_icc_get(dev, "apps-usb");
@@ -222,6 +404,9 @@ static int dwc3_qcom_interconnect_init(struct dwc3_qcom *qcom)
 	icc_put(qcom->icc_path_apps);
 put_path_ddr:
 	icc_put(qcom->icc_path_ddr);
+	/* Leave no stale handles for the error unwind to disable */
+	qcom->icc_path_ddr = NULL;
+	qcom->icc_path_apps = NULL;
 	return ret;
 }
 
@@ -391,7 +576,7 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
 {
 	bool wakeup = dwc3_qcom_wakeup_enabled(qcom, msg);
 	u32 val;
-	int i, ret;
+	int i;
 
 	if (qcom->is_suspended) {
 		/*
@@ -401,6 +586,15 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
 		 */
 		if (dwc3_qcom_is_host(qcom) && !wakeup)
 			dwc3_qcom_disable_interrupts(qcom);
+
+		/*
+		 * Runtime suspend dropped only the bus domain. System suspend
+		 * must drop the power domain too, so that system resume, which
+		 * votes both domains back on, stays balanced.
+		 */
+		if (qcom->fw_managed && !PMSG_IS_AUTO(msg))
+			dwc3_qcom_power_domain_put(qcom);
+
 		return 0;
 	}
 
@@ -417,11 +611,9 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
 					i + 1);
 		}
 	}
-	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
 
-	ret = dwc3_qcom_interconnect_disable(qcom);
-	if (ret)
-		dev_warn(qcom->dev, "failed to disable interconnect: %d\n", ret);
+	/* Runtime suspend keeps power voted on; system suspend drops both. */
+	dwc3_qcom_resources_disable(qcom, PMSG_IS_AUTO(msg));
 
 	/*
 	 * The role is stable during suspend as role switching is done from a
@@ -472,13 +664,10 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 	if (dwc3_qcom_is_host(qcom) && wakeup)
 		dwc3_qcom_disable_interrupts(qcom);
 
-	ret = clk_bulk_prepare_enable(qcom->num_clocks, qcom->clks);
-	if (ret < 0)
-		return ret;
-
-	ret = dwc3_qcom_interconnect_enable(qcom);
+	/* Runtime resume re-votes bus only; system resume votes both. */
+	ret = dwc3_qcom_resources_enable(qcom, PMSG_IS_AUTO(msg));
 	if (ret)
-		dev_warn(qcom->dev, "failed to enable interconnect: %d\n", ret);
+		return ret;
 
 	/* Clear existing events from PHY related to L2 in/out */
 	for (i = 0; i < qcom->num_ports; i++) {
@@ -758,8 +947,10 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 	qcom->dev = &pdev->dev;
 
 	priv_data = of_device_get_match_data(dev);
-	if (priv_data)
+	if (priv_data) {
 		qcom->power_lost_in_suspend = priv_data->power_lost_in_suspend;
+		qcom->fw_managed = priv_data->fw_managed;
+	}
 
 	qcom->resets = devm_reset_control_array_get_optional_exclusive(dev);
 	if (IS_ERR(qcom->resets)) {
@@ -767,10 +958,16 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 				     "failed to get resets\n");
 	}
 
-	ret = devm_clk_bulk_get_all(&pdev->dev, &qcom->clks);
-	if (ret < 0)
-		return dev_err_probe(dev, ret, "failed to get clocks\n");
-	qcom->num_clocks = ret;
+	if (!qcom->fw_managed) {
+		ret = devm_clk_bulk_get_all(&pdev->dev, &qcom->clks);
+		if (ret < 0)
+			return dev_err_probe(dev, ret, "failed to get clocks\n");
+		qcom->num_clocks = ret;
+	} else {
+		ret = dwc3_qcom_domain_attach(qcom);
+		if (ret)
+			return ret;
+	}
 
 	ret = reset_control_assert(qcom->resets);
 	if (ret) {
@@ -786,9 +983,12 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	ret = clk_bulk_prepare_enable(qcom->num_clocks, qcom->clks);
-	if (ret < 0)
+	/* Takes the votes whatever state firmware or the bootloader left */
+	ret = dwc3_qcom_resources_enable(qcom, false);
+	if (ret) {
+		reset_control_assert(qcom->resets);
 		return ret;
+	}
 
 	r = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (!r) {
@@ -877,7 +1077,7 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 	dwc3_core_remove(&qcom->dwc);
 clk_disable:
 	reset_control_assert(qcom->resets);
-	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
+	dwc3_qcom_resources_disable(qcom, false);
 
 	return ret;
 }
@@ -892,7 +1092,7 @@ static void dwc3_qcom_remove(struct platform_device *pdev)
 
 	dwc3_core_remove(&qcom->dwc);
 	reset_control_assert(qcom->resets);
-	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
+	dwc3_qcom_resources_disable(qcom, false);
 	dwc3_qcom_interconnect_exit(qcom);
 
 	pm_runtime_put_noidle(qcom->dev);
-- 
2.34.1

