Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379591;
	b=wvU+Pwr4ZlRZdJc3greF5bComDXsod3uaesTVdbQUu9porQqZck0tQt4WGZOnXmYEBAe
	 U944WtG9bQObFnHfjoqbPOsB6ddkQxF7jZinQSkU4BzMDRGFwUYQnMALWIpnWfFLbvfa1
	 U6SPcztMc0RQXb8cxIz2YEx4MC96ytFlge6fRML3sdv0klm0tvuQdVmGIZCjX8WPYPI/h
	 eH8tqjkLzeqlOCl1dA+RY/YU5y4XrZi+8z6L6Jv/0kYJdK25BZb6Kh+JRKUOB0plti56S
	 H2Tz+q+qZszh3dEstF/O0iInoT9ha9Vb4IQjrZYKREdXf7JRKYWBKVRHm8UlC3HKbkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YVo9Sf/GviZHQVc5fgB/uEb8jN3ZgIpWHrppjEUL14k=;
	b=nHTiz4i86lzpndiL6U9GfVyGia/XY6eeik5Wx6BR1MaE/tI/jZyu4SI5omVk47w4haB0
	 V/gdyjV+jNsZCAWCVivKooANIvPBaulA0anGuPfVJyVdCeuGoa25mKPwRUj0qm9PVKWGd
	 /EEQ3Z4LZMwEYUE4a5QfbfwPx1kQuLmG4BdyGc1tzbm9vrCnXJlMCiJvVpvcq7aKdiGij
	 ml8ezh1TJZVdfmSMB/wNC8E34SDMSML694vX2imjqqU8anIVnbeaMCCr6vRUqOiDavwjK
	 WjTopExpioBCYLuiftPygMODbAJPfluBjjqVQHv1h4HjpEC8IDneyZmCIkNSqm+PQWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ECyr9zjZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aA1OkpOG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBF2606A6A1
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 10:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECBF2606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ECyr9zjZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aA1OkpOG
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GPhQ053478
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 10:19:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YVo9Sf/GviZHQVc5fgB/uEb8jN3ZgIpWHrppjEUL14k=; b=ECyr9zjZ953dbHM0
	Zw7lMaD5Nej2OKfK7U0lKWbj+9kDvuM2k1YLthQZtBzGKahI94szeSP9m5ALacW3
	SIgPVQ5hkD78Ms+i2k7ILTkJimQ9K6RTfJnUKaRjptloAYo54RJMSEfyj/IOktoq
	eAfYOxjoV+ApmywXktmhiA7mrGjz8t4KkBzBxoQ7Mjw1LdVdj98nb2Abln7W+SwH
	rKW2uhGlhaP+6RrcPFs12PXS+Wik9rF/HL0ZR95RbL01gWowOtdh5xUdc4iJKinR
	eP8xZv2pAQ2jFslOwYPcLIbIU0pvMPpby/kGmtGWIESgXClr8//GwO6fzojYAMTf
	PHbThQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7prw6k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 10:19:49 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-946038e22f5so155094785a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 02:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796379589; x=1796984389; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YVo9Sf/GviZHQVc5fgB/uEb8jN3ZgIpWHrppjEUL14k=;
        b=aA1OkpOGzqRX89AwSKBzR4ug5uEMHkdEacNh/9MF8xlUla0LiQR6S4s+lIoq31F/cH
         b3nLUj+sO5ZrIBE1bXkE4n5DPAiilTIey4tPGcyKqfe4cESvpz5rBY4gOfdarNZSA+d+
         9MoyJbTszyzOjtsf/xJlZL2AgavCUgJKW7LHKrHTc5QXMV6lMg9EGOXR/RQXB7DGP51X
         D6w+OY2VYd5+8sFN959PgacPPpimj4t8DxmU7JbStYH9Tjfihwwz92dssNr6iBuGAXoR
         Cc9/eBe+NAgE54Hcuct21o4PWp81wYFmutDlxD3DD6CFZ+2/QYQvKn7eRarLxEjXasmJ
         XJ3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379589; x=1796984389;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YVo9Sf/GviZHQVc5fgB/uEb8jN3ZgIpWHrppjEUL14k=;
        b=XDJL7oDQBN3ADeTKEHsNUH7iqkYkPqMMycr7XsmpYaiP1tlZmZ3JiX0R6Xi6RFnVg1
         76z3RAJJ9bGE05tS1x4HzDI3Ykl7QE2TMmu/ab2xia1Dj/lC1dB9rZO5VMm0knwpTcQa
         H8I1hGf+8d1TEbtl8ey6eQdDgKVjIy3pnQPQ+B9PxnL0TV9ajmICl9qhoJkI3EcTW2P/
         tkICcKDLu5GlB94m1uVhSJQnFElYm9+HwSdN77x2TYVOJQ7J6+mhRuStkTzBqBzpvkSr
         C+yRWSAYxbDCDGgrHa9dS52i0W81Lj0VX8xdf30smwZIKoGHcMoGiULtTdbUSqc0+hLH
         BD2A==
X-Forwarded-Encrypted: i=1; AL+hErEcjJmnRXNZO/8h00e3zJBcyJEDArhGDUFDnHw1ESK9dV4sPK77HGzwgNTqo1dUf4oltkE5GMmxRWC29B1W@vger.kernel.org
X-Gm-Message-State: APuU4Z9zYIjAcVXQCAN8ikh3dHa19pzyV1csUGbyqwSPV/CU20YWYuxn
	6XFODFKG0eShcf34UD7n2Ywn17N6vM9+AIZPACs7IkPXJg0aN9yLVdLgfRS1TghPycRuzhkjfSB
	Mx+5Aoi4HC3HFEj6euuebjPWINNq2WFJDo6p+gXWL0vg7T5HeIK0kerZiHGvacNkGCkpQ
X-Gm-Gg: AZFdTZdWADV2x9IUqhNdg54QjZIgyVidElI4vTg6PUx5UX5faAgZWa2lSnU54w66B2o
	9DWvtFK+hUJtqPE6OqmuicroQJIOGEiaObtOvviXm1y5vl/kB6QnVKVSiKkxH9kSL/y155bodtL
	4P7xmQSFa1CQCoz8zEs/l/qwP9nXuN70JrAYZpBwc1/NqBORX9JI4cjgHG8E8tlDxdnfFhPjSDN
	tI0UarVHt9l1+7kgcJdIV/SUsB0W6QGz0dxKgmG/bNqN+J50rk7i4lIdaePPwegBxxxvdgq46GO
	fXF7ZSB7gs1DBjPFxTFAczaDKxmLMrfVizKv6gbriO0iwqDwq41j7+u+4FwOu4mmcn9dH3IiPAU
	xp4autkNJaRfEAFwms6Z4/IyTs58KB3xNmjQRyeiWtW2O4FX9jWshS/vw0nTtqKy1GSxKHf/YNO
	kX/iRvLXO4/OHHjc6Od9Gi9/u+j6VPlVq+Vve7PAf4uTI3JfV3PZMIi0PXAT4DKG7a0abl5UI7g
	t0Pq48eX2FC5K3/SxDqTSO048Se
X-Received: by 2002:a05:620a:4008:b0:947:8344:17a7 with SMTP id af79cd13be357-94a82698eedmr233028985a.11.1796379588955;
        Fri, 04 Dec 2026 02:19:48 -0800 (PST)
X-Received: by 2002:a05:620a:4008:b0:947:8344:17a7 with SMTP id af79cd13be357-94a82698eedmr233025085a.11.1796379588445;
        Fri, 04 Dec 2026 02:19:48 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm48049005e9.8.2026.12.04.02.19.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:19:47 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:19:43 +0100
Subject: [PATCH v6 4/7] i2c: qcom-cci: Add burst write support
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
Message-Id: <20261204-cci-imp-v6-4-bed67559c66a@oss.qualcomm.com>
References: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
In-Reply-To: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX/GHRuAs2738D
 rIUJS0wTm9LDIZNQcoG/J/y0OloYQeorwJRm8dnqTY8iwgXmVPYSMExhpHar2FMKvE4eUT2LfRT
 uRNcPhsydxxBMeUD5l/9H9Aj5/M54No+TcdDEt0jDpi7Gcb+6DfXYn9Yoi4w1a9T5jLwSxJDCIF
 UzZLU0jvvakZE5CvXNqEjEEPuQrLtLSO+vUSH9rsYtuBz/XWl7EPc+Kq4/Ic6pGzUelGgZMGyM/
 XVM62NgH9EElghmE6l4uM5AVe7M5Epd/Wlj5527ZEFDNXTUt897QrKCfz1YQXGf3WhohKVt8MqK
 SrrDw/zaWHTLGJEgJWY2OpGXWCPRIZp/XNJsm6laqcFNsw8tS7VYzWaW83WO91hbqDom/P8nm9m
 JNZrO1Dpvi4lHFRfUxQPeo3x54WcHhsGq6NbbdiOM9PnmbAHcRans78aP5ijhCsobJkRfKeSScl
 nnmpWLF8yww0n4WpZlQ==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b1293c5 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=Yp3SuMTfTe4RQKdpiVsA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfXyiKgF/owM3d3
 tltr37ACQKr1Cmtf3OwLObAqUvmCGusiDTYsTJaMEgdMG1LZPFwU7WySJ1PrqMqBAL5FCLcTcx0
 NPinyS7D5qexVUF2yxXbwy+M8VCXYAE=
X-Proofpoint-ORIG-GUID: CnEcPbLjUKMSZ4E5TMqIonD8CdIGGv6H
X-Proofpoint-GUID: CnEcPbLjUKMSZ4E5TMqIonD8CdIGGv6H
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040040

A single CCI_I2C_WRITE command can only carry up to 11 bytes,
so every i2c write was capped at that size via i2c max_write
quirk.

CCI v1.2 introduces burst mode support, where consecutive
write commands (marked as burst) run back-to-back as a single
transfer.

Use this in cci_i2c_write() to allow longer writes across the
whole queue instead of a single command's payload, and raise
max_write_len accordingly for every CCI revision that supports
burst mode.

unlock/lock commands are required to ensure the commands for
a given transfer are executed atomically.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 43 +++++++++++++++++++++++++++++++--------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 5265f0d1a234dcdf33a67032e31d735f5e32b1bf..6bcb34eb006c8936640f7016c3731cd9a950d8a3 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -83,18 +83,30 @@
 #define CCI_IRQ_STATUS_0_I2C_M1_ERROR		0x60ee6000
 
 #define CCI_TIMEOUT	(msecs_to_jiffies(100))
+#define CCI_XFER_TIMEOUT (msecs_to_jiffies(500)) /* Sized for the worst case */
+
 #define NUM_MASTERS	2
 #define NUM_QUEUES	2
 
 #define CCI_I2C_SET_PARAM	1
+#define CCI_I2C_LOCK		6
+#define CCI_I2C_UNLOCK		7
 #define CCI_I2C_REPORT		8
 #define CCI_I2C_WRITE		9
 #define CCI_I2C_READ		10
 
+#define CCI_I2C_REPORT_IRQ_EN	BIT(8)
+
 #define CCI_I2C_WRITE_WC	3
+#define CCI_I2C_WRITE_MAX_LEN	(CCI_I2C_WRITE_WC * sizeof(u32) - 1)
 #define CCI_I2C_WRITE_NWORDS(len) DIV_ROUND_UP((len) + 1, sizeof(u32))
+#define CCI_I2C_WRITE_BURST	0xf
+#define CCI_I2C_BURST_OVERHEAD	4 /* LOCK + SET_PARAM + UNLOCK + REPORT */
 
-#define CCI_I2C_REPORT_IRQ_EN	BIT(8)
+/* Largest write that can be bursted through a queue of @qsize words */
+#define CCI_I2C_BURST_MAX_LEN(qsize)					\
+	(((qsize) - CCI_I2C_BURST_OVERHEAD) / CCI_I2C_WRITE_WC *	\
+	 CCI_I2C_WRITE_MAX_LEN)
 
 enum {
 	I2C_MODE_STANDARD,
@@ -436,7 +448,7 @@ static int cci_run_queue(struct cci *cci, u8 master, u8 queue)
 	writel(val, cci->base + CCI_QUEUE_START);
 
 	if (!wait_for_completion_timeout(&cci->master[master].irq_complete,
-					 CCI_TIMEOUT)) {
+					 CCI_XFER_TIMEOUT)) {
 		dev_err(cci->dev, "master %d queue %d timeout\n",
 			master, queue);
 		cci_reset(cci);
@@ -516,11 +528,11 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	return 0;
 }
 
-static void cci_i2c_load_write(u8 *buf, u16 len, void __iomem *loadq)
+static void cci_i2c_load_write(void __iomem *loadq, u8 *buf, u16 len, bool burst)
 {
 	u32 cmd[CCI_I2C_WRITE_WC] = { };
 
-	cmd[0] = CCI_I2C_WRITE | len << 4;
+	cmd[0] = CCI_I2C_WRITE | (burst ? CCI_I2C_WRITE_BURST : len) << 4;
 	memcpy((u8 *)cmd + 1, buf, len);
 	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
 }
@@ -529,6 +541,7 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 			 u16 addr, u8 *buf, u16 len)
 {
 	void __iomem *loadq = cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, QUEUE_0);
+	bool burst = len > CCI_I2C_WRITE_MAX_LEN;
 	int ret;
 	u32 val;
 
@@ -546,10 +559,22 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 	if (ret < 0)
 		return ret;
 
+	if (burst)
+		writel(CCI_I2C_LOCK, loadq);
+
 	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
 	writel(val, loadq);
 
-	cci_i2c_load_write(buf, len, loadq);
+	do {
+		u16 to_write = min_t(u16, len, CCI_I2C_WRITE_MAX_LEN);
+
+		len -= to_write;
+		cci_i2c_load_write(loadq, buf, to_write, len > 0);
+		buf += to_write;
+	} while (len);
+
+	if (burst)
+		writel(CCI_I2C_UNLOCK, loadq);
 
 	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, loadq);
@@ -719,7 +744,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.max_mode = I2C_MODE_FAST_PLUS,
 		.queue_size = { 64, 16 },
 		.quirks = {
-			.max_write_len = 11,
+			.max_write_len = CCI_I2C_BURST_MAX_LEN(64),
 			.max_read_len = 12,
 		},
 	},
@@ -728,7 +753,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.max_mode = I2C_MODE_FAST_PLUS,
 		.queue_size = { 128, 32 },
 		.quirks = {
-			.max_write_len = 11,
+			.max_write_len = CCI_I2C_BURST_MAX_LEN(128),
 			.max_read_len = 12,
 		},
 	},
@@ -737,7 +762,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.max_mode = I2C_MODE_FAST_PLUS,
 		.queue_size = { 128, 32 },
 		.quirks = {
-			.max_write_len = 11,
+			.max_write_len = CCI_I2C_BURST_MAX_LEN(128),
 			.max_read_len = 12,
 		},
 	},
@@ -746,7 +771,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.max_mode = I2C_MODE_FAST_PLUS,
 		.queue_size = { 1024, 32 },
 		.quirks = {
-			.max_write_len = 11,
+			.max_write_len = CCI_I2C_BURST_MAX_LEN(1024),
 			.max_read_len = 12,
 		},
 	},

-- 
2.34.1

