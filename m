Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379587;
	b=k6Y5FPqJuOzuuSjh1w2p7nvDczlFhrSCT8Y9uoq+J99WevF6n9r4aaC8dt1P5QG0iAQE
	 ulGUn5AUqjTKV/act1BjGOArGydlTI+aPiUHTZG/V/9X9UhOyLTPFNU/gnEkgHeQGcrTr
	 IvKC5rUFCfRctIprIO3GKqJRzouAuYcWlryycWezlNF9aISo25mguA6ONt7OlYVHFlj3w
	 5nFTK6Il69Ys2QTD8CeNZFNobBLvHnxGGCElBKEDNVu4p3UMZbZ3zaOYzFII8FVDWYfXl
	 5vuD6S+EPd8hW0Gn1sZaBgpaJ6UhP1nvhmPYLEoNNCe9fHqexWuF17qq7p7UJW+AXAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lh7AlKIwD3KYc7omCChQ7z05x2EMjpOwFhXXrblTJLw=;
	b=PvQwne7QGGIVuuUwQhVrIyRo3egiH6MKkAUdXsUK5n6q9JU7ajrU/tm+0LIEjWguyL3q
	 l5dd/4gHDewqaIbPZQOmUS82KBffffh61l+V4Ml6+e/chdeH382/2rLlT34CscMCKT2nj
	 WoXtxSlDXHErU1ZjqcWIhed5DQ89QLnNzL6SpXSfwFUK9hPpl5LqJqkZVh0IPNxalRQt2
	 Q2VI2lhfOns+B9lkhg85lr+s4AaMzlk9VmVuJP3aFGJfUg/xyPBkpYMDMq1pihi3beVcF
	 +i+Vhdj/2/yapCFJ6LAQBtWlblCwsfH2mjj9bguAOkE1zrR+ZgpBLEtCeUbKFMFCMyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EkM8iO1H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bMgLl0MQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F50606A339
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 10:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6F50606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EkM8iO1H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bMgLl0MQ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45K1tf1546884
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 10:19:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lh7AlKIwD3KYc7omCChQ7z05x2EMjpOwFhXXrblTJLw=; b=EkM8iO1HP41J5lU9
	GY/PjV3nuvh1er4I6Tv0QqzrUsa7TUvui/Zd78DK4vO1l3lwQ15/HMBIBGHEFmhO
	pYpFpmSNRErD/gXzzdWRqG1nMkyC+9FKvLQNx7CT8Ift20nfg4eqAo0YX4zXi0xE
	fEIVWBaRe1fBUayW1ZKGyAf9x12FG00XLA8C0ZyUw1avY9ZIqn4LLi9ijJ2XjzrL
	VaEdfU4TUPm2XpO4fScEzWloNVRykF7YvT63DSsazViIA9fNzRTA6TSSZEA5DV2M
	dR2QiIYd2n8lXWRc0KESXVRT0sVbDinKkl318S4/b6Ly48+5YlabALPmTr4s9G8X
	h9j71w==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8ngwbj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 10:19:45 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92111028a03so15559836d6.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 02:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796379585; x=1796984385; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lh7AlKIwD3KYc7omCChQ7z05x2EMjpOwFhXXrblTJLw=;
        b=bMgLl0MQUNHnm42Mw20l/qO0qVyG5hm/k5dTW7bt6TSGG3rh7XGE05sE4dQGeJfKgq
         IDZ97zAmfd6eES4aHmrtF2Lg5LLnRXJILa291H6Zmgxd47eS4FMEji6EZ8yP9QpXHFA3
         7u5LR932vMYHDoTtFEXp427oaQEHoV67MsG2DTK2uxEGAbVHDDT6oIwgDm6IW4ByvQxc
         8+5zD7b0EvgXjXh0M84YxuUOfVNoSJmkDoqhHADGWO5SRB+WaPBRNuoZyY9T7E2/pnEl
         2e89ElXkXJo2ljqD6tCJjjdbW4VbVgmxKxhi27wkA/yV+jJ18afr3wpM0nsiOuiWMiG0
         pl9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379585; x=1796984385;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lh7AlKIwD3KYc7omCChQ7z05x2EMjpOwFhXXrblTJLw=;
        b=qtfUYhRqdoN6V9h/oa9EItvPi6pX5TD69XBYcYF01gsEWDFbdR8jY29E+sSFKUJQKO
         pKlURwWwZowxK3hdXE0FFmxxbDMK/Ywg/gkE4IC3LxKQTJqfC4P+SGzGmEq+NAinEtyi
         3C7uwYcwwi/N9M7KRUQZ9vXC/fXDXvOimQgir7dlO6aiBMD4LpKjWDxblQU8PR7Gg6n3
         jlmeaR4BsE3lNzAOy12Gv4XwtwQMSBa0A8YKO3Q14gTPeGygSlrq91d8dHGlbTmCxRe/
         GAPNRuQSKB00qEri93TJ9IS4VNWolZYdn0JNe3K/esLqXPpGbBBDMdExVG8m/MgL82Em
         i14A==
X-Forwarded-Encrypted: i=1; AL+hErFCYy+7NUAX5oKvp1B/DeYGCvDEykvzL7H5utddEDBR1Q462vOGT7AU7I0XtG3X+5ZiK7v6B4Mzubhw32HD@vger.kernel.org
X-Gm-Message-State: APuU4Z8fis1iKING2AZg1vVy/cPYNP06KCTX4UtnrSWfC630MpO5vKqg
	H90WfbzRkGu03Ln9vWFkicK5aobvbs8Tw0dhI9K1vf9wy0hAbWrwLkrE2l8ETXf5f51xgsX+9uI
	Iu3OoeI6+Pq9b2qZ+VVmZzoD1n8z7SEP4TnGH7jGYHjFn4a25j7x7hxmPYahe2fAZpe6m
X-Gm-Gg: AZFdTZfYmGK/IblWD4x43u/BQcjeJVAWkRf218SsKlzumgQyHgT2U1THH10YTazwTeJ
	agmVQl/gfFJR9zUcNo0NfquyGW6gEBUUu+P3ydDHi8ulAjjFn4tb3+BSvqZghd8T0Kv924QolxB
	fmETPdefW6a+oADNyMFwYKJBus38IdA7prcZCuQvUTsy8eAT/99pNDBICIxpM5IyC5Ol9XCock+
	K4LO+7rJTz7867j1+v27CWFEqQly4RsWiPSKF5N+EMX5iJgtHpAuG50G9LuPbCd+j7JN8/IVC9x
	2F0I7aY5ad+pWGZPltfD3thog8u6/iHJMDmhnA3t9K7nAIhl4gyJM/vEqToXaGecLFckhy9smeO
	hVgE/YmUmyB3rBYHO39VjICeSIMFlHSc2nH2Vpam1DI5BsLNBOyRqFcPgqjuJXkj3ReKmrVVGB4
	prpHRt6FZ+MYSTCQ1U0Czdh5aqsoLuweFlPrN5KzX7wziq1h9o/R0y+1mWhIg8f1bsFL3R/pfQc
	Mf9Ri6AGj0dhm67JV2vDAvj2eFg
X-Received: by 2002:a05:620a:3190:b0:93e:fc4e:c48d with SMTP id af79cd13be357-94a82de452fmr223822785a.61.1796379584928;
        Fri, 04 Dec 2026 02:19:44 -0800 (PST)
X-Received: by 2002:a05:620a:3190:b0:93e:fc4e:c48d with SMTP id af79cd13be357-94a82de452fmr223820585a.61.1796379584499;
        Fri, 04 Dec 2026 02:19:44 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm48049005e9.8.2026.12.04.02.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:19:43 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:19:40 +0100
Subject: [PATCH v6 1/7] i2c: qcom-cci: Factor out write command queue
 programming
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
Message-Id: <20261204-cci-imp-v6-1-bed67559c66a@oss.qualcomm.com>
References: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
In-Reply-To: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: cIFpawOisYlhN4gYcRVT8oY2wSJ_EaA-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfXxxifbO2yIJcN
 IxBM6ViYuCQNNeFICfI7SoDwXzoQd0JurMMftPLeVkqlV+0ICbJqhGuk0l07JIeICD7k4T7SV8G
 UdV8kEMU6q6AxmdQnqK3IPKuBY7BNCk=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b1293c1 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=EKMQ_w68-2WzcSmJptwA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX2fvpNNNx47g1
 JXNLECs35Tv1lHI58Cbb8bv5SQMmKTOIf/q6C9KuRFqakd18SX2VbCiYuwRqSBjXba6o0vcfB0M
 gmvm3A0kCjRWokSPz2KR1FoevvncvlOnHf8nj/x34MypJVOe87dIs47PQCSFQA50jJZg41NnnFC
 Uysjold9oeV26AOLoPQ8atth+l5i+kyOX0MbVpAk1qhl4CeqbGJcufcQ0rySybieCmPVIo6vJ7W
 aUHso2+9XQpRpdHEUrNj6N4XDNvAHJIevweVsEtbyUTIDs9a69SoS+Fyq7PLni004tD+Uh/YOKS
 zy4/y77WuvLl8LorY/sAEtq/ZQwGgBEZ38+L/lLjM8BFZSobnVPDqsbv3BjmEIw9VeFZwO56mHX
 nVjPJ/uyBCOOyH3huzb0mSPFzNZ1qbta0MkltxJKgVVBb7Zn4XAWDei/E2J6qMGwRr5JpaF/Ys+
 QwQiawCi7jdROF7LJmQ==
X-Proofpoint-GUID: cIFpawOisYlhN4gYcRVT8oY2wSJ_EaA-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040040

Factor out write-command queueing into a dedicated helper and replace
the manual byte-to-word packing code with iowrite32_rep().

The resulting code is easier to follow and will be reused by
upcoming burst-write support.

A command can only carry as many data bytes as fit in its words, so
validate the length before building one, and do so where an error can
still be returned. The I2C core already rejects a transfer longer than
the limit advertised through the adapter quirks, so this is only a
guard against building a command that would corrupt the queue.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 44 ++++++++++++++++++++++-----------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 476526b099c3504243fb5c9ee2031a68b8acc02c..991744ab5ae766f8a311979c2dee07698c3f6451 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -78,6 +78,9 @@
 #define CCI_I2C_WRITE		9
 #define CCI_I2C_READ		10
 
+#define CCI_I2C_WRITE_WC	3
+#define CCI_I2C_WRITE_NWORDS(len) DIV_ROUND_UP((len) + 1, sizeof(u32))
+
 #define CCI_I2C_REPORT_IRQ_EN	BIT(8)
 
 enum {
@@ -480,42 +483,45 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	return 0;
 }
 
+static void cci_i2c_load_write(u8 *buf, u16 len, void __iomem *loadq)
+{
+	u32 cmd[CCI_I2C_WRITE_WC] = { };
+
+	cmd[0] = CCI_I2C_WRITE | len << 4;
+	memcpy((u8 *)cmd + 1, buf, len);
+	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
+}
+
 static int cci_i2c_write(struct cci *cci, u16 master,
 			 u16 addr, u8 *buf, u16 len)
 {
-	u8 queue = QUEUE_0;
-	u8 load[12] = { 0 };
-	int i = 0, j, ret;
+	void __iomem *loadq = cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, QUEUE_0);
+	int ret;
 	u32 val;
 
+	dev_dbg(cci->dev, "master %d write: len=%u\n", master, len);
+
+	/* This condition should be guaranteed by the caller (i2c core) */
+	if (WARN_ON(len > cci->data->quirks.max_write_len))
+		return -EINVAL;
+
 	/*
 	 * Call validate queue to make sure queue is empty before starting.
 	 * This is to avoid overflow / underflow of queue.
 	 */
-	ret = cci_validate_queue(cci, master, queue);
+	ret = cci_validate_queue(cci, master, QUEUE_0);
 	if (ret < 0)
 		return ret;
 
 	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
-	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
-
-	load[i++] = CCI_I2C_WRITE | len << 4;
+	writel(val, loadq);
 
-	for (j = 0; j < len; j++)
-		load[i++] = buf[j];
-
-	for (j = 0; j < i; j += 4) {
-		val = load[j];
-		val |= load[j + 1] << 8;
-		val |= load[j + 2] << 16;
-		val |= load[j + 3] << 24;
-		writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
-	}
+	cci_i2c_load_write(buf, len, loadq);
 
 	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
-	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
+	writel(val, loadq);
 
-	return cci_run_queue(cci, master, queue);
+	return cci_run_queue(cci, master, QUEUE_0);
 }
 
 static int cci_xfer(struct i2c_adapter *adap, struct i2c_msg msgs[], int num)

-- 
2.34.1

