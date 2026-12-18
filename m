Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588680;
	b=M5/WDqdhqLCGDmLjc64/BO8TDNKXsx9imWjQq6ifkWwSdiit7aKb2ISxevCea8yP0MyB
	 MaU+05AVZG86mxnf1fULOBRWpSUoTNy7px5auDOGe2KkeUdanf+rL665cKWikFyTnajDN
	 i4QKJlY6RwyL5s5fb+ogk5Ngkyn93njvr+tTJb2ccgG1FxXe1+F/GclvUgv2+wc+0Amfp
	 CFIaGAuzoIVBzbnIXrYQxgZUDSinzmVntoKidvF7LyKZ3MSQW+Qm2c21SOQf10/O91abs
	 0n3+MXZxW3p8VaUG9YEF8N+LFFjMqQT4MsUt2lJh0Q3e0akdD75TOaw3itNK0f2TYqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588680;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=e9d3OPycWMdHdxzdGNQjfrnC4yYm6B4upRqIBXf87qw=;
	b=V/1RKJuWyeOqPnQH3kBl7DGyZPtnInuZ5cJo+UkF46Jf9gQ4hNBWqBguV+wvBoTIbraw
	 Ibtq4Kfq/z+HeC9tkRs3euDBSLFlOQEWfWXXe6AaMcD1aJaopgk7XEp9P7Y6pUAMCi4Ln
	 zvBJQj5rbq+cNietbI5UsrDL4G1+nvdcSnEgE7ApC7oy+CCD2VcbgeQIeHLdY+EQYe18Y
	 3vHQzYFzwMubUS7Ys/LIIICdOZ8/WYLeuzuNglOxunz9v4Opw55huwLAY8OIZFwmtpMGx
	 YmsgpPIiNOjgviVNwWeT9PrIkUQFSGhC0ZBuFiDFaCgYi338btQe5hc+yNGAxOQQOGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aJhIXD4u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W5PejCpu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 183F2606A687
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 183F2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aJhIXD4u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W5PejCpu
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7u8479506
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e9d3OPycWMdHdxzdGNQjfrnC4yYm6B4upRqIBXf87qw=; b=aJhIXD4uJdxd/lqH
	Y2oLpRYhHtaiuZMP2U499qtX3txFqaB5HBPPmNpKYTj52wkpWSCUpI6kSMJhxZYo
	3NF0VnmDrkvPRqHBYaxckCnhBmdi4JaXe3QqciCFzfoltSv9OgB9snnCIOOsrhzW
	tG4TsKidb/K8IUJVxeeX6HZmbaQXKOA60oYp+CzetOnww5EXZtIgbppvQ1caOb2i
	GI+Vup7WVleQzBcn805GCJYLcf/BwNVdi/mzMaDH1lg5borXkCLMfByGheptGKG5
	MxikQCZmjdABblGry1Wk+KGi/aWg38rabp5dg8sHXeEaDd5DaStJUnLlQ4i8196M
	iqFcVA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb50m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:18 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a37bdbae0so373078185a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588678; x=1798193478; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9d3OPycWMdHdxzdGNQjfrnC4yYm6B4upRqIBXf87qw=;
        b=W5PejCpuHqnIz7F4mjzgmFt2HYc4aujBawvUVOlz3o6VVrRftwEQ99L3ADER5StmaM
         ZoukQonyJN8s5JWMyJONLse2gd5zqu4qeWaca0WhXbG4W/lwPNtKNyLiVNJbd1ru2XqU
         pYsa8F4j9jZSaCpNRZfmZlG4AXIvB0JjPVZgq4WYBuqAf2eREjb/lwd8IGPqxmDq+Ubq
         jQ0WIDiobOOtOVl2s69Vm+9dqQE7r7imYFC99rCjpqoCU/i14An4TPl1p1BzoMOr43cs
         PF8BchK7hATIT6co8BJ58E0GQdxkZ/SH4RniwMInsgMwOIITlQtqxMDRFujXvi2xds51
         txsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588678; x=1798193478;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e9d3OPycWMdHdxzdGNQjfrnC4yYm6B4upRqIBXf87qw=;
        b=Jelt6QnjcB4FoYBe+boPcGwwWeM7t/nMrY7MXEYB2Q/a26cG1YPsgGdLZscMz8KlVw
         ImS0RaWHhYwuvtWPCeAFpatGkMfslsijJrIknxMGUFggyGlRg2elH1N/pdx9g/80ttth
         nV23cHHeL1tuPp7hzJF3R5VIjQdromq3Wf67qz93H9HDf2NVwtiFJFnBo3O0ITd+gI07
         oAYcdMwZjT/z650QFJqQaIFUeQq7cI1Ibe056b2MCGgGUzwGm1mDX1qiw3v5GZxw6yTX
         PJ/PXiI5tjhmZGLf/HNmnIisx1lhk0hcRXh9PLpIHWvavDDT0yQb+14uSP8uBN6UusNV
         5zpQ==
X-Forwarded-Encrypted: i=1; AL+hErGBA+3u23jJkioUVc5S8jVundl2W/8yWuiTlsrajhMBJDR289peHM01ZOVraPPx9GopiJpIuV04TVtJYTPs@vger.kernel.org
X-Gm-Message-State: AB4q+uEiR8Uusrqj3+pEJjty1PFB3EkkTKSgnWq9XU4LokR3F+hlmP/9
	LC1fAeI7hDZxnnHLDJE/+mpcVYcXq5nnZT2sSlh76qphPMmTG3GDlDE3K4lTHBEl2Afr3IdxNHy
	1WoG4mnwsSPzONk0uz12+6KHApF+a6ovsJ5jPfWGCZMLVipRRDFfDcj/T0OXtWXXWXLAP
X-Gm-Gg: AZFdTZdkx0EZQgnzspD2nymb2qc9HrYpA/eSbtxZqluVkjJ89Wmwc5Pc8IPYL7I8cDB
	2XK0q7wak0vBGmSVltVrkUi2JpIuR4ErODf4L3Vcmjqa2hVF6b1xMORwaEHt1mr/2vrx20hf0OR
	xi2+TbQ5dRV9hvDTq7rVKp+aIdtnLxb8vW7/c1l1x9KOBDSAKvp5tGUCWj5MwnhUFd/xWSw9LqW
	v2TsrnSK94MO7SFLiFnNkZSLxHNfbiTXTgRzglshW8K7RfBPUGnHMAU2wkhh8JwpiPldHsKDy6r
	vnNgYPP/7MxtP8V2Bgnq+VOgHElve6h3Ym7ikfp2zx7IqW/+ATLSegfBtNQwZRLR9KL0PT3UGOy
	7L3Ea+RAxxkmFZl1fXXZnqT/jr3re3g/a4vKM11m02Y5/DU3bw9mlk2VbwDj6Zv9eYWx7BYnczw
	iFN9vQgEkC5Yqw6Y5ro6pdiat75qyAvL/7Yp8U3sT4v4QUFSxtkPIZ80qdoglMv9Bfjy3vP+yHI
	r3tb2kGBhiPbkbkupKLwqssEr9DOd+l2NKx6O0=
X-Received: by 2002:a05:620a:288b:b0:94b:4841:66b5 with SMTP id af79cd13be357-94f0e97a3f5mr953323685a.3.1797588677967;
        Fri, 18 Dec 2026 02:11:17 -0800 (PST)
X-Received: by 2002:a05:620a:288b:b0:94b:4841:66b5 with SMTP id af79cd13be357-94f0e97a3f5mr953320185a.3.1797588677456;
        Fri, 18 Dec 2026 02:11:17 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:16 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:11 +0100
Subject: [PATCH v10 8/9] i2c: qcom-cci: Extend i2c read limits based on CCI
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
Message-Id: <20261218-cci-imp-v10-8-a84394fc76ee@oss.qualcomm.com>
References: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
In-Reply-To: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wolfram Sang <wsa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Todor Tomov <todor.too@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXyklczYuN8k34
 aaOz7E1u5Jqrg+0SpRXqp0eA9CwrIFgjvv4yuYujhudt+ixwfQJITLvmA1c4+MZcGnUQm0IT5TR
 7gb9sXteA4iUczfPKwBbnKHZW9XlbIrP1V76yL84mXOrALQ9KqVgkf9alwmOc+wNX7bZ9haDriI
 jTa5QVLbsP5uov+kTPFHXcUn5yH3cs/Bc6VkYQe+zmc0j8Kj4nK6SZo6LPhH/7PQhXDmKoC2HK5
 Vpuh6IPMvisyXr3IQcqhFyTsRTfudf/Exs9oBeJLfjYOvku2Mt4TwaaI0NSxhDbq/ezi+ufIh2D
 0c0hpnBkD8UXRmYg5JmBIQEkOvcXujsTPamUfVYMeLAsz4MXvIgOQev7+LO0HfMuX1i0NkNRIMq
 JLQn5tAPh9q9S9ze9czzddiCPHFXfNSm08u70mKvF5iWT8Fqx33Ch0mKWg2zEYfvNc8JZDAzELI
 RLB8v52NCHpOsgiTpfA==
X-Proofpoint-ORIG-GUID: 5iGN-5pKIf19kcWpEIiJ7fBbMiKvLhEV
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b2506c6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=tDstToJNDBJT-mDNIQYA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXwgauV2TdBAjw
 FP0EwHsgeAaxllxZyrwm29s4T4lZ7E7nQzHyZQZ+FB8R/Chvi3F6e2PH8LkqmadnUKOhuu6oB5H
 rdpg6evGJs/jB368mDC36941v/RfXdQ=
X-Proofpoint-GUID: 5iGN-5pKIf19kcWpEIiJ7fBbMiKvLhEV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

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
index 96c8d86467c99674b39030f3efde2235dce83d11..f3b84d022047eaec0bd05efbcdbed5b1f6156d33 100644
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

