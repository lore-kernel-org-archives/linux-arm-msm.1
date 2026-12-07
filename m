Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657537;
	b=JrWVvLlgS+CwOFKrNL4b5P82z80KijfPa1tpY4O4Lm8IIS+NVe6fJYFONRCZZFtUJXRD
	 CeVGM5ll93uDuU0ISegP0grWQZ990LSI4es4Zcg1DQ95xLrFTbhdKo790NiGv522tXKwn
	 fecOVtIMYAsvxfjpAceGdFxujBV6CfFIUAV8QorBxpE+Cl3eCP1vdW3j/VtScHnL3tTXQ
	 8qA6w6uN8hg954ucFbN71paPRmdCrK94dnK8OYdTfj98r/WzX4LUUTZ3LEdCeJJLFCvuR
	 WWvqZ7H7ugAs+eI8lsCW6AmAQ63ruCI0tajSg32whyLJlNeAYFqD6VDZBlPdR295rVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657537;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3prOwnoCXqfSJqyqUxF1LmCTvkd8wYD0ukmHqB2uvWg=;
	b=Fr0h0truW/fj0T/+qhysBAjYqtnMz02IsnrRwJjBBCN8etdlvE6fNoioP9cN3VZWTwaY
	 iO7BbMshkxhU1BuBvN89APp3fGfiyhPXjgT+p3m4Q4VyT2OLRtnmAi4HGabcBkjbnWvEL
	 KVfsfgfhG2NY+Wib5JGgfWpdRLuJOxANMzhF8obbyKXFYbAnMnA20MU+bfXCl186SyudM
	 zM+8BQOCOli5FkPvSVm9cSqFjBCBSHvI99Msr2rBZWHd32SirsRjpQUnkQlK3DWYYeypT
	 pcEb75nK34MILPBsWaMHV3yT0CWuCNB0rPftwhHCbUZIpQNP3chlJeWzk8ZIL3iTI3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fV8cKL/n";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HFJZ6ne5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F79606A68E
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 15:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44F79606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fV8cKL/n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HFJZ6ne5
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FUuLh267628
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 15:32:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3prOwnoCXqfSJqyqUxF1LmCTvkd8wYD0ukmHqB2uvWg=; b=fV8cKL/n3Rlf0z/n
	HtK+uYU47nkPEw0oZU9dxGflmDU+kboOZh4IHeS0cUANunb/OzSfySrUQ5LUTkQe
	aioB2iYZ3bzpN62oOiADypEaRMv3ktwh4scPA5+bXAU0GWsAGK/duK4LGlaP1Kc/
	06w/axmQQWtDojGUNNNVstS3S3MYDnDLidOV7Kr45npWgbciX3Kk4UhUlPX7zAwF
	wEpNc2Z7GvRTSF/cBxFdtT5E/HdSWNfpUbVcNz9V8wumbW75c3RdgfZnvUFvLj8R
	3p0pUg5VS4K+eBKA7dCLs6lZP+VtWAM2uS96jC0tngqvjhOfLbbU0cHpeO2REmlV
	2+IY8A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew923y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 15:32:14 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2373e9b4so379582985a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 07:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657534; x=1797262334; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3prOwnoCXqfSJqyqUxF1LmCTvkd8wYD0ukmHqB2uvWg=;
        b=HFJZ6ne5gQ8emGsxkhewGhrtOS/cmthnTbi4jR2hazXZQN96XTCeQiy8ioyzw7exP1
         DB8nSTHdrELTESHzBmo435kB8eNNxCp0iBQt7wnBx/grIQueqfEiw9v0lK/kTterG1Nj
         zta4gauQYpPd/c7njNUk5QkzRVOrZQV5h+f7lTW/TQNhTdV/Kk8rmOBvpa9V2dEOO9nv
         2Vmto0kGdLF55MxUzQ6RnJToo/iyiARGzHYZ18NEo8Caiz/3YCqlQW4rwn7OIUrCL/Ps
         QjN0oP7sJJxsWXXWZxg/3PA4hhVpTNAcog197sVb2sMNXCjUkOBlTR6g3SFWIR80nehF
         4bhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657534; x=1797262334;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3prOwnoCXqfSJqyqUxF1LmCTvkd8wYD0ukmHqB2uvWg=;
        b=2LiGir59wIE3RtNILrf+RTF6YkJ8pqpyBhlMYee8j4wwya86JjtXPyAT62eInwDHfp
         DWdPvryFwH8q/WtEdDA0tOr0NgUxx1CGcSjaP8rj/KrLetzYhWKVLPi8ezaXFWNUCMbe
         f8xPuSwvFFmP+mVkgs1STZ2IXD3MRcy8JZ1CSX2f/Puc1EcNXNlY+HTDEy7+cHzEHRyW
         0LvOtPDbaEbmweckgpZ33S3GpjKfejrVQyrpF8mg8klPaziad0mo76meQea5KmCjoHDQ
         YL4l9tse2XA/wS6BSc6y3+3XT1HbZpcN+lPDFWyTDT9mTHeh7crFOG4B48iPZHiHQM9u
         LJiA==
X-Forwarded-Encrypted: i=1; AL+hErGNzjWB+7lBylZmgo21Af/1/m492dQ3P2ox1THdwaNd++cczoxz5R4ax8MnEGlMn59FEsZNT0IXZ/H9p8zJ@vger.kernel.org
X-Gm-Message-State: APuU4Z/r8L56yTwjoMrqoSL0bMQS70b/owqOnklt1BFWUOQSXElDzHiH
	5a1jPJachDAQpr3yyWP9D8zuZcw7+YUHm3/yT3511qibfWJt3RzuuXnotqpbibyKFIp7bsHKaw1
	lcOE+83cU9tOk8Dcbsqf+wpILpHeEYWivtBGx+pnud+LQGHd1yc9J/xYRx1F4J6mO74+sGjIVWa
	nhvGY=
X-Gm-Gg: AZFdTZdtXx1ar7ZgIsx8vW2v+rmKVe6FBVa0XCgsFwArRaHFOO+qnWmIrKKnsu0Lh8y
	3hrs9geRpX3MEg5VtCKBAzhiKV/Nb4BqBvaxRAICekmtOCu5Qu9Y4D5xhJe26XJTuDx0e1kWl4a
	ss5cVY3JVLtUEtu+pUlgaaAZ3Yt+BqS9VRHsVATMmQN1oAywpqjkODkAAepRQedPeIh+IF4aRR2
	TPBRQSmpJoNqVlbmxKz/QXb3egNy5E2WPhj6YzVMwvFakUN9PlQnkl+o0wGzf06NaRdv+MvyRQ/
	rggvWK9ab/yea+Phihw2yMzBRRHoHEM37muf3cYF9l1Xb4cLYCxjmB3d+FoWUy2lwZSA0grDiwa
	7a/DNjfON9nWozuBNG+xgzfU9KnhBU3ABP+uEJM1ArOF0ARHqbrcrfwS6nVLsImN8hFFgtTQRZI
	+R4LAnVlyR/zRxUwfQQwSN6ScLQDRE72Lgm2+MP4CE5ZcqICPnQWpqNntKc3RsXZpyUuD5vkOid
	JNiX6z2uGSxS0uhpy/ivkIe1nL0
X-Received: by 2002:a05:620a:4385:b0:93f:2236:a61 with SMTP id af79cd13be357-94a82ddc571mr1632981385a.61.1796657533377;
        Mon, 07 Dec 2026 07:32:13 -0800 (PST)
X-Received: by 2002:a05:620a:4385:b0:93f:2236:a61 with SMTP id af79cd13be357-94a82ddc571mr1632971685a.61.1796657532682;
        Mon, 07 Dec 2026 07:32:12 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:44f0:75fc:4e29:8379])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm407962345e9.8.2026.12.07.07.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:11 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:32:07 +0100
Subject: [PATCH v7 5/7] i2c: qcom-cci: Extend i2c read limits based on CCI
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
Message-Id: <20261207-cci-imp-v7-5-7a2f2752758f@oss.qualcomm.com>
References: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
In-Reply-To: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX+o2Nt2do/0am
 B1gmDGMum3X1CgLwvG1CICC4V84Tnaodbuzv2Mcc96lVoQhrgETWPTusyqUfdKQhkVurvgj3Y1u
 M7ZVDXHdJgmZ8ph30Wf8gQBVd0AgJXCQCqhk/bpgxxSv5JUwmACKRhrE7pd095EGN89fza3fLTP
 7TUtZIKzsl/ZYK/0+5igclg2VhSMIVeNhT5p1iKKUciXfoSyKiEucpVQJ42gm7qrynLQ/yT7+y2
 GNtgaNUYX7xAAfuQXG+ZDt9o+4YqXt7bIq2MEPfb4LK5pYNzm4jNjr6hhV5m2BBh71kviu6e6xV
 gzh0uQlUaLjsfLCSLaxRyz+4Vy02W0wWmd5dTvTohMHLxhXnY8XZadhrlJoVJ9g56B4c+NfmZu8
 f3Bhp+dw0h8PR2+6IerRpAv5DyMEfZSlyZenFsK6RbYcP+XSVw+gyLSHUb1oHxM9I/pg+u/pApS
 uGpUNikFbsaC6KrgBRA==
X-Proofpoint-ORIG-GUID: p9rzhjFOKUqWb-CNQIPMswhZfNYCFg2K
X-Proofpoint-GUID: p9rzhjFOKUqWb-CNQIPMswhZfNYCFg2K
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16d17e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Q-BVT9UuQ3EDAlpGIL8A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX2lqJctYLJqMl
 v7vdvsCde1EUUw8d/iMif7y+lNfRO7FjoFZYwSFdLcBMK5SKQbY1Hl6wQj88uA+tfaBtfkkR0lh
 nXbQj581FnB0wG7GzR2pEIV9U7hmUz0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070051

max_read_len was hardcoded to 12 bytes for all CCI revisions, but
this does not reflect the actual hardware limits. Depending on the
CCI version, the maximum read size is either 14 bytes (16 - 2) or
254 bytes (256 - 2), corresponding to FIFO_SIZE - 2. Two FIFO
bytes are reserved by the hardware, with the first and last bytes
used for metadata such as slave ID/address reporting.

Add CCI_I2C_READ_MAX_LEN macro to derive max_read_len from each
revision's FIFO size instead of hardcoding it and adjust the
values according the hardware revisions.

Improve the FIFO read procedure, read the first word, discard
its ID-echo byte, then drain the remaining words in a plain loop.
Switch to readl_relaxed() for the FIFO reads, since the preceding
wait_for_completion_timeout() already orders them against the
hardware's completion interrupt.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 37 +++++++++++++++++--------------------
 1 file changed, 17 insertions(+), 20 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index e7c8a3969319a6df95450074172d33c2ed9358a7..ea5899073e3a276ea00ccad15b38ddc0b511a1b1 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -108,6 +108,9 @@
 	(((qsize) - CCI_I2C_BURST_OVERHEAD) / CCI_I2C_WRITE_WC *	\
 	 CCI_I2C_WRITE_MAX_LEN)
 
+/* The first and last bytes are reserved - not payload */
+#define CCI_I2C_READ_MAX_LEN(fsize) ((fsize) - 2)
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
@@ -736,7 +733,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 64, 16 },
 		.quirks = {
 			.max_write_len = 10,
-			.max_read_len = 12,
+			.max_read_len = CCI_I2C_READ_MAX_LEN(16),
 		},
 	},
 	{
@@ -745,7 +742,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 64, 16 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(64),
-			.max_read_len = 12,
+			.max_read_len = CCI_I2C_READ_MAX_LEN(16),
 		},
 	},
 	{
@@ -754,7 +751,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 128, 32 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(128),
-			.max_read_len = 12,
+			.max_read_len = CCI_I2C_READ_MAX_LEN(16),
 		},
 	},
 	{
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

