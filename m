Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316838;
	b=MjjPq15GrMbqxAPGfpwxcvCmxR17hiDBZfWNg/8Pa197YKNpnZ4tTh4pWPyCS3K7li+B
	 qNpsVbzZHiBchniE17sMh8jaSb56vJ3V8VRpTfyoRkPdvvIjOcRCi4Dw2RdkfZQ9wRxhZ
	 bOzp5lP2pgoAwk09Nf1GfBUNSc3T2kFPu/e2dk5kC0ID+hiX22XDBvmDyZ+tLiQ+tC2mr
	 3vGPysGw5gtOR7gu9lNsNAFIhtwkhdoJCCGMgiOO3Lc6hlTUj+F4JHMtcqCsOWOmETOYp
	 maFSA7tbq1cE3Ca3Uau9fSBIBQFFoGB0h/sFzbqqCCSxl6tzoHQtPk2YPMYLtLd+iaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316838;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XPMEuhnbb3l0OvckDt4G3LXWZahf/Lmg9TPD3qOqJ9o=;
	b=X7rQo2JmFYexAlFFuM2Nsd2vqk7oR4cr6yq0ktStty0kdx4lVnUXg5Lcj9thL+wPrIi5
	 ugLuKMq+p3zIicb8s6rTk/K2R7uNFz2oGAaqQXF+x5I9/CAI9RW8fu0faCxKapCn3Wmk3
	 qpmn/wYJfKMzMDvd1YdL+bpgJyCvfEl17GS20JzknlHkWfRJUz8HAxUhmm6gzoiO+VKml
	 9KsARYu6+yaLfbJf4fFW2c2f6JJ97ovFdfRe/+FXozgAV7czc9/zTgr2v/3sicuHDYQqR
	 h7M5uIDgcRGT0HGdsM3PXYxmdshyp46QQ/qSDebq75bMnY2ESQ1rxTF6br9aQmAE4Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GYotfP+C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pdz19ys2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA4D60A3830
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BA4D60A3830
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GYotfP+C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pdz19ys2
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmMcI3444767
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 16:53:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XPMEuhnbb3l0OvckDt4G3LXWZahf/Lmg9TPD3qOqJ9o=; b=GYotfP+Ctx7zKFBQ
	NSgVzvzGaEb2c7gOMRkSv0ylXcM5wtyDtroM5pj+BUT2Z0yCfzTwNJeAvJt2TA8H
	rnPeVMFYxO/+dNFvh0L0rN6+ngVPN5LfP6D9GU3i0icDA4VY5Oiv0Zx+hD3HMDE1
	sZREENJdBaVKyBCTpfTSzI7Yw4VEAhowfr3txe7mISPEIUDJM3abq5KJWOdgQAlM
	oNP+QkkrR21hdRBhsgXJzdi2bkTEjl19nqwAKix5/6j64+zjxTiBb0awQdE1OB0g
	2jWWA5Y0cUWfvzAvz7Oe7U0THuXPj9GdAuU9RpcLojd/bePcf6LX5/JBz84kdq+z
	u1pN2Q==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28gawge-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 16:53:57 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2d60dcf2aso36484137.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316837; x=1796921637; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XPMEuhnbb3l0OvckDt4G3LXWZahf/Lmg9TPD3qOqJ9o=;
        b=Pdz19ys26ovBazrHrATUmPizqwsWh0C7X0+FKhVhlJSe1ElhDnoEJAmtwVQa9vbil3
         AKdLp0Qph9HnPLxnR1UqO3QaLnxioOKXAVkCITejbdNiZecq73cipKcccWA4n82vlu5n
         BpVQfD3SH8noz0HnC1WswXvP5OntANeJH1uE7pO4aYP1yegjE9TCMSwDkYq2X2wsSNKp
         K7EAu+FV2GLv7gS30l801U5xhVg+XK5Dm2zS9ysvN7waoP/GxJB5o/XFQNciJeazWa3a
         Rx1V+Ol1DbJ2F1JKbR63xYjVEMUM1OtDqVaXrXBxSyFSfrjqkR6/smBMMWvAuBw5JjUb
         kL9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316837; x=1796921637;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XPMEuhnbb3l0OvckDt4G3LXWZahf/Lmg9TPD3qOqJ9o=;
        b=ZAHxiD6jGh4X9NW7RNMYA0nvOUzziTkI9WzEZqDu/kd2j3ctomKv1sI5sTJNM1tD4R
         0iC+x+qbd03gTAgS1E/pkpT3zu2Qt/FlDw2XJWPAi4zOltGrL4cFqucrC0lX9+Kyc+Cz
         iDstXo+os4sBduzaQjuUvP2/D0DDPl+PM2gL4P0XaCXH/zNbDwZbSsCbqDHl8/evmG5v
         2017TsCAkGSGLOhgGVWhR4CSww6UF3/XgkZwIYnru6aV7OiHxIT4J6Z4GgigRLBE6sGY
         NImqcTJWQtPtQrY8FRcWTU3GWbathMKdhI1Ujq226SdzuKaMQr5y0heSpYI5GvByjrKJ
         aiuw==
X-Forwarded-Encrypted: i=1; AL+hErFcFKbXS1AUAL1D4BpufUKY3snJqxqqZS1K89+7+by7WuEUrh1ELbWPW+87BiaVH31rNG5G44tbDCPoTwie@vger.kernel.org
X-Gm-Message-State: APuU4Z8nthnVDkyRdTBg3vGO5yNd9maTbJEGj9ELltj0EivD+qZZA3aq
	oWbi68SBlFfWo9QCAU+TFdryP0WbAua11z+SHGdVVHzIbzhXHpcJzdOks2CvWqzbjlRgJ/Ss9Yt
	/aEZPqzqt8dL4zex3R/HPovvLU9j5ou6yD9sbvV+Y6enZzD7PXAVoqU/KhCJTFFIkfLmb
X-Gm-Gg: AZFdTZfprosAelyNUUaCsTg1HqmVlaVNEguzupOTqZZx7dTqst8jW2nNX9VjdaFmW7S
	tViwnnz0WsAp8D99Zjj2mP0KvJY/cjRjtrNmkUsydpKs/+/JeRg/5zUUOW+67++v3YAmEze9xX3
	e6Oi2R3jECEcNDUXZbr8pVEgDszvMVR+VjwhGlQD/pC8KqTWFG2jNJrIHa5l1r4rlazFKM4U+nI
	3doe/AHm4AF8d0nsdfWY9u59zuF3pdN57utmfjxfA65Wd7yb51QtQAIoq4CpLziIHVWrk6807VN
	qIrhemf1tqQLKUX6PaZQd3wd5hwvUgtQFAvZ8BOwWkaf+TVnjBJkJEQUUKPEBw7RhEliCkWIA7j
	IpwZc35YvK3ffGjH7QwZX1Qg97aET8U8Jvp7NRpwVfomi+vJAQkxjNzYesWrfsNyk9Hoku2tApL
	gYDN7KwFBfLZuECxoz18K4ndsZRZeMn1OWeRtvIYun/cx+3UwqK64acK8ziN50h4sfBzrE18IUV
	k0oeY9UnOGnqetZnFFHVjWuUlOG
X-Received: by 2002:a67:e115:0:b0:7cc:115:ddf4 with SMTP id ada2fe7eead31-7d73961ffdfmr24502141137.25.1796316836682;
        Thu, 03 Dec 2026 08:53:56 -0800 (PST)
X-Received: by 2002:a67:e115:0:b0:7cc:115:ddf4 with SMTP id ada2fe7eead31-7d73961ffdfmr24502115137.25.1796316836125;
        Thu, 03 Dec 2026 08:53:56 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:55 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:47 +0100
Subject: [PATCH v4 12/14] media: qcom: camss: vfe-gen3: Report the address
 of the current frame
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
Message-Id: <20261203-camss-hw-ts-v4-12-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: iVEkhRIEd1-RUh-2dYFJiu8QZxEXyJAS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX5rbsRdaWlZI6
 HEBmbO4RPWkJKxWumtwJdBDwFVVz2j+NJYe9EcQyVsUEinhfKKAWLC2xCmXvzIx7sxTe+kA6qJq
 NLmzx/o8OdDRsnTF6lxQm9gpTrn2DYGGuNoEzwQ2VYuCkpXSnuvK8s3cw3yAtocUUGNCn+b/jwT
 +Qs0tdN/dfL+J7/EpAvva3ka18AAsNp057OgXaIXJ8PnJwwTfCRdcA02Z89xCLwrhCXCMtROTYp
 vIEDzVEWTyx4U1z4j/Tev1lx16o3RGfVzepbvZekgGilppiQv2GIOQlI7XurB2OTiO1VMQBP06H
 q/Bob8mIR+BJcDx3FyuSkMk9mW2K3JtCCBqYVFRJsyfdu/HTAn1iAYJd1gNy0NkJ9oxQRR8j2HL
 H7jfuDIBTYDHvqOLPSsqgcYZTYbza3wZvBsu98MliLMjAiCK/1rLYYo+Ioq0BOcxGXvrw6K8Ivs
 ztvUsUVSXApvy5kUong==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX4HsT9xhdtkam
 vQ+bmqwr07KhKlygpZgdau2ZDK1x9c4M9ERm87IE0YiDouJKVjqI5370E4eiUQFUT4/A5wIogQ1
 kkaiXJGHvdtF9blKKP1Drii8cJTCz+Y=
X-Proofpoint-GUID: iVEkhRIEd1-RUh-2dYFJiu8QZxEXyJAS
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b119ea5 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=X4QFdrT7htE23z50KzsA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

Titan gen3 write masters report the start address of the frame they are
writing in their address status block. Implement the operation reading
it.

Extract the shift the write master expects on an address while here, so
the readback can undo it.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-gen3.c | 36 +++++++++++++++++++---
 1 file changed, 32 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
index 22579617def78457d057e5ba413ae481843a18ad..34e4af8cf471703653afdc6d5ae33150c27011fa 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
@@ -70,6 +70,16 @@
 #define VFE_BUS_WM_MMU_PREFETCH_CFG(n)		(BUS_REG_BASE + 0x260 + (n) * 0x100)
 #define VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(n)	(BUS_REG_BASE + 0x264 + (n) * 0x100)
 
+/*
+ * What the write master reports about the addresses it is using:
+ * 0: Start of the frame it finished last, written at buf done
+ * 1: Same for the frame header
+ * 2: How many addresses are still queued up in hardware
+ * 3: Start of the frame it is writing, written when that frame starts
+ */
+#define VFE_BUS_WM_ADDR_STATUS(n, k)	(BUS_REG_BASE + 0x270 + (k) * 4 + (n) * 0x100)
+#define		ADDR_STATUS_CURR_FRAME		3
+
 static void vfe_wm_start(struct vfe_device *vfe, u8 wm, struct vfe_line *line)
 {
 	struct v4l2_pix_format_mplane *pix =
@@ -118,20 +128,37 @@ static void vfe_wm_stop(struct vfe_device *vfe, u8 wm)
 	writel(0, vfe->base + VFE_BUS_WM_CFG(wm));
 }
 
+/* How the write master wants a buffer address presented to it */
+static u32 vfe_wm_addr(struct vfe_device *vfe, u32 addr)
+{
+	return IS_VFE_690(vfe) ? addr : addr >> 8;
+}
+
 static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
 			  struct vfe_line *line)
 {
 	wm = RDI_WM(wm);
 
-	if (IS_VFE_690(vfe))
-		writel(addr, vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
-	else
-		writel((addr >> 8), vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
+	writel(vfe_wm_addr(vfe, addr), vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
 
 	dev_dbg(vfe->camss->dev, "wm:%d, image buf addr:0x%x\n",
 		wm, addr);
 }
 
+/* The address the write master reports for the frame it is filling */
+static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 wm)
+{
+	u32 addr;
+
+	wm = RDI_WM(wm);
+
+	addr = readl_relaxed(vfe->base +
+			     VFE_BUS_WM_ADDR_STATUS(wm, ADDR_STATUS_CURR_FRAME));
+
+	/* Inverse of vfe_wm_addr(), so a programmed address reads back as is */
+	return IS_VFE_690(vfe) ? addr : addr << 8;
+}
+
 static void vfe_reg_update(struct vfe_device *vfe, enum vfe_line_id line_id)
 {
 	int port_id = line_id;
@@ -189,5 +216,6 @@ const struct vfe_hw_ops vfe_ops_gen3 = {
 	.vfe_wm_start = vfe_wm_start,
 	.vfe_wm_stop = vfe_wm_stop,
 	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_curr_addr = vfe_wm_curr_addr,
 	.vfe_wm_update = vfe_wm_update,
 };

-- 
2.34.1

