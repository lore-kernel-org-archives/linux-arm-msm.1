Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906036;
	b=A8BPf3mTclHygIjWBuPeZFsY8Dg5ySJtCe3R1QYr15xcSg/DOL+u6LTyl2CaAyTpkXi1
	 JalOmz1+lPUNuRVxg+3mUYwgFvhXiChAUnyUF6xZJdCohHKvhy/0pqqHh1Gg3CYfld9xA
	 khtDQHkgBa527fySxa/joZNl/jHG1rbk5EmkZf21gFVb5xnkNuBwSz8vMGuAYE6xrX+Kf
	 Q4cTc7OUgWpMIv6HHGig3drCwvp3g0vNs1wxRzaIjBHPEKUrsujproaabf/QSfnl4qntU
	 TebhJOLwMVJ6b7+LVXWwlXK0v+pRY2JljB+qUoyspl6L/yoxLHtmf7bscmbmUmQSTWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906036;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=;
	b=QRXRQaUbJXjsKAzVMJNfvfaF8eNKnfwExS/WVEAoKYG8Zs9k231pRUdBpQoIWmSGSkLu
	 wMP/6qPSIJStFPeMKAIN8Is4QDCu0oPPLcv9JYX0TiCjm7mv1hjbsdsyL+izOBdjYsFHS
	 1o+fBs0iTid9dxzyrJ/o39lWMQH8BPzLtnPhgZQLJLyjx0FS7FLdy36ahhy8pABRzJvDL
	 rViZtwDNByXBxuuxQGjs62U0g/gBIovPV9KUK1RFZOw0FvBs2FJjBu+nK1q8YfzlA+Xfi
	 tpoR4xpLunxk/Dci/P7ecn3t7d2DmUt6BzRbzs/0WO2A96h0SuYrXZKxlY3hqXKe5mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JZ7qZeqV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F6B9p3HX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F53606A680
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96F53606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JZ7qZeqV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F6B9p3HX
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J6EW3177979
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:33:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=; b=JZ7qZeqVC2PVT4C9
	Kii44BS7va4ZSkNcgAoWBn+JDZxs+H3xV+4IkToJG1JEER68eyIMMjc9QWjh0luo
	jSaCa8XdbEQj1HgPK/BIo3zMP+qiDeNFC0qElswlNIoEheeauw4uYng+8oBTU/gb
	HBiHSonNrMEfPrPM0E4pkjC6SISwedYknEdDj0bW3Xg2SkIlECvDPNURbcRylYEh
	dc9SkdhT3bYQONCkpfwJ3hB1YGUOPnc4/P6cmMvZNrfHVvWFTfMfkBLXmMCjbtZz
	UTsLYDhXFGRlLDqI12YnvGV2E29DAdcXk/cEtcfa+pmsmx5P5V62dLBJ/LdBjlvq
	OyAX+w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8h496-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:33:54 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d2c49c3d9so7834321cf.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906034; x=1797510834; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=;
        b=F6B9p3HXi1/Q50uTqtnJQMSlJzKOYNmRRfUgl2A89dh9A+APE9nicPfnW6atfkUQk+
         ctOL/fe+6GDwmMezp/kQkyKYZuMbhMswLrr1ud3cCy8UM0+1Ewlvws8CpQh68SXjC0Oc
         h8pak+JyMzgFutaCn4QMPYI9RY055bkRo/pFx1zsjuuKlVRiVPGNO1YccdjaHlwi2yRw
         ma8d5AyADu5V7B717UMSLIdzPxH290bI4xJue1Gaj+pgbD9vs6NpQhrHqN7qKdf2kjpa
         iInU9+8Dr5hn7BHMU8IZbOJy3wtEw++WsQb88tnnSI1g+gaSsTgyE7NcT6CvLa6zN+lk
         bUJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906034; x=1797510834;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=;
        b=zFz7vsMw6MnzsyWGitmFER7K/mPJMzZzoinKBUXhlsk+iWwnwj82dJlGQ3pLu9BV+/
         JKVT7QI2bx96NB6qr93qsl4OyMPVCyxucfDPyDBsCVL78FF+ihg0AgNciELjra1T5u4O
         Fd+OyNHe8VV77tIcSu+1lMwi15IApPiz80LSq+mOuwrrfLmrI+BEMVhpDFiom4m8yO/u
         f8Bc8ffXxkmlgrKqEzzSf9nyITJhx59PjCqHi+b7O50Qx3e7LAgPYHYXSjQ9mgrAnwK7
         cWgfHEFydkbAqSPgEOUM+OqLc7E6VrF9heQ8tqvNAto+GFd7mDU7JQCttm7Gl83Ttb/j
         kCBQ==
X-Forwarded-Encrypted: i=1; AL+hErHsiL6cfIBTbzHxoMbDR51SGwB+TBwT4sf2kcmasDSIIvOffPlWkMztBtFBlrqeuExbrvTfQbl4SDw5cLKZ@vger.kernel.org
X-Gm-Message-State: APuU4Z9N0wTqw75ur/DoNqAYnZ7k5vES490DznbIzwDAG+kOWb9EnmAj
	RHH7z6V4nb1epwcYKattreb61KsKEl4ydRlOfYjDoEI4NSoAg3xShYZsjn3fsm/o0U3FNjfXySO
	OZjXP58z+etSIIBGF7TGqxm5F8aEtkD3EF5TiZ6QcST81Wij61LtLaGT0x6oiBoRIrAcXufKMwg
	/EVMM=
X-Gm-Gg: AZFdTZdPnr32lrYkngE4SvTiNwW46jtP9rjDBQdSNG+WTPm6JXknJDdWkkpkE9ADNcN
	QfR8pwzmuerdPq7+Bw239LQjNU0l8kV1ANHY4xHw9sMWtC16eKXH8DOy4EFuFAa1Y5ejdszfxaB
	MNvwg7plYcCubUF4Jo0DQR0PfJ2bioUBX4SKY/HZ4Pib7TgbLPb+fSOoseDV6+zQqWAZ7pv1AgX
	vcfLmIfEx4G7Xr+u6b7q/2uq/0tXOsXuLUcPfNan71XEFAxpAuuA9O2EKkKTcUblEo4znhG7GT0
	eez4UG97ezsPlz1SSp/8rmnLMR74Ia1pxZYrajPavkspK5nt++HGaW8AHB0A/a+8C81WKABV6RV
	OSeKNd4hBEj0RjKS2+my1M27ZdUtDSo8B7YbJauGcTjaMt6LW0pnAeFbRDW18qyZ3K1d2TLpzHW
	C0ZbYAZOkjObMW83PpIL7iCiwvkWRfxF/RAi4ksBM5Bb2NxdnqCyi4bSiCq1Anz1kW5GkVV8+NG
	DEmlpJSdB8xoMyCfE++AR8gJ2Qe
X-Received: by 2002:a05:622a:348:b0:533:3af3:43b9 with SMTP id d75a77b69052e-55e7da3d565mr85249971cf.44.1796906033651;
        Thu, 10 Dec 2026 04:33:53 -0800 (PST)
X-Received: by 2002:a05:622a:348:b0:533:3af3:43b9 with SMTP id d75a77b69052e-55e7da3d565mr85249491cf.44.1796906032849;
        Thu, 10 Dec 2026 04:33:52 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm53704295e9.10.2026.12.10.04.33.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:33:52 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:33:46 +0100
Subject: [PATCH v9 6/7] i2c: qcom-cci: Extend i2c read limits based on CCI
 revision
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
Message-Id: <20261210-cci-imp-v9-6-2c876d45ebe9@oss.qualcomm.com>
References: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
In-Reply-To: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a9c32 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=aws9h2sAfGIhmysyGwIA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: E5EOWcXvKdECocRUR9zjJ3lnIdqBL3EY
X-Proofpoint-ORIG-GUID: E5EOWcXvKdECocRUR9zjJ3lnIdqBL3EY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX1xP062FxUQqj
 Hd8PMxt0XJFqrxypdbwkepVwMe3my6OzvPvcn9nx1M79hZ3L1hM6J22NOnnHQ3MD7354bullQAU
 dDIFQecbQ23ieatIIhlVxHe1lOTbjJJPsgGlQUOK8BwY51HPruZezc/Kbr4sAIEUIvs2a/qIzRZ
 cySc6xib0ykq9u3LYtDq5/vItz3ULJsQG3UtaUm2hb9yd9dSSg86i2V9vpXNc/hbJLlXKdlVEzj
 4FWDke3aEVObGIhSg9TKuLYV3vz8ZRLcT10PbnDwE57CJzTsMrmYa4BT/xpUB74aAHoue+kCnqP
 A8UJaQC0YnbNIKfjW2h6ScUe6GxbdGPofSLEXzABheUO4x/41mRBZZ+DFi5gnyt8kDKsplrm7nI
 c4arXqQteAKTWPQSOF9j0iZbsbWSKr/Vcb3Q9ApShoFOClbV3S9Xe+UZzVM3bCMc14kKDdmjfKE
 NG/14/XzQpEu7DpcgAA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX5K3t2lPU6EVC
 V1kjKprj4zpIE86IHHKOlW0/uH+wk0TkIMF2rqaTGZf11eH0eycGq43EdpdAb9PE1mQWNT/zWbv
 Pm28NYQjqOqLMQ5DgfMp8JuyLNPFi08=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049

max_read_len was hardcoded to 12 bytes for all CCI revisions, which
is far below what the newer revisions can do. Starting with v1.7.0,
the read FIFO is 64 words deep (256 bytes), as confirmed by the reset
value of CCI_I2C_Mm_RD_THRESHOLD. A read occupies that FIFO with one
extra byte, the slave ID echoed back by the hardware ahead of the
payload, so up to 255 bytes can be read in one transfer.

Add a CCI_I2C_READ_MAX_LEN macro to derive max_read_len from the FIFO
size and raise the limit for the revisions whose FIFO depth is known.
The older revisions keep their current conservative limit.

Improve the FIFO read procedure, read the first word, discard
its ID-echo byte, then drain the remaining words in a plain loop.
Switch to readl_relaxed() for the FIFO reads, since the preceding
wait_for_completion_timeout() already orders them against the
hardware's completion interrupt.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 31 ++++++++++++++-----------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 188847b853c42674c662f07b3822ae7fb2781cfb..966a888e6daa084d05dd8dd2b5236edf90e57037 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -108,6 +108,9 @@
 	(((qsize) - CCI_I2C_BURST_OVERHEAD) / CCI_I2C_WRITE_WC *	\
 	 CCI_I2C_WRITE_MAX_LEN)
 
+/* A read occupies the FIFO with one extra byte, the slave ID echo */
+#define CCI_I2C_READ_MAX_LEN(fsize) ((fsize) - 1)
+
 enum {
 	I2C_MODE_STANDARD,
 	I2C_MODE_FAST,
@@ -481,7 +484,6 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	u32 val, words_read, words_exp;
 	u8 queue = QUEUE_1;
 	int i, index = 0, ret;
-	bool first = true;
 
 	/*
 	 * Call validate queue to make sure queue is empty before starting.
@@ -509,21 +511,16 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 		return -EIO;
 	}
 
-	do {
-		val = readl(cci->base + CCI_I2C_Mm_READ_DATA(master));
-
-		for (i = 0; i < 4 && index < len; i++) {
-			if (first) {
-				/* The LS byte of this register represents the
-				 * first byte read from the slave during a read
-				 * access.
-				 */
-				first = false;
-				continue;
-			}
+	/* The first byte of the read is the slave ID echo, not payload */
+	val = readl_relaxed(cci->base + CCI_I2C_Mm_READ_DATA(master));
+	for (i = 1; i < 4 && index < len; i++)
+		buf[index++] = (val >> (i * 8)) & 0xff;
+
+	while (--words_read) {
+		val = readl_relaxed(cci->base + CCI_I2C_Mm_READ_DATA(master));
+		for (i = 0; i < 4 && index < len; i++)
 			buf[index++] = (val >> (i * 8)) & 0xff;
-		}
-	} while (--words_read);
+	}
 
 	return 0;
 }
@@ -763,7 +760,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 128, 32 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(128),
-			.max_read_len = 12,
+			.max_read_len = CCI_I2C_READ_MAX_LEN(256),
 		},
 	},
 	{
@@ -772,7 +769,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 1024, 32 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(1024),
-			.max_read_len = 12,
+			.max_read_len = CCI_I2C_READ_MAX_LEN(256),
 		},
 	},
 };

-- 
2.34.1

