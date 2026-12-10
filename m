Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906029;
	b=R++j4FYtFvzN7ToGH0Ft11u3rRPLOq9xzFN2nSkdSEhZr1rHtf5IbrGEufgttd3aZGwF
	 KmkLnhXN3p3fWjyxNnbxhjH2u1pM6xUrp6WR1cZADuB7lre0fUdDqoiDRUoKuH4ph0Fqu
	 vDntcDTX/ai/j1/x5en8Bk2un0+hpx248KsoxVaE7goBFKwedM2Erpy1VIOVfBRHO82Xg
	 FVoZ0bJ1JMV/+PDuISwqba95CAU46mIfUhqjLo4qnARxLft4+mxZRiacnbyHJrCwkFhjR
	 qaZWajf1QXYGZ+E3TKG7J33ukfWsxtKTQeqOV4V8NOR/mrg3M8WBAdtCYt4S5OK9PWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906029;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NJAWZ/g2X6LIo8qZjtvJxMvqC4p/QxxWTCbOXDxPNYA=;
	b=x5JUmhUnYtGJZ95DBOP1q1ZAQuCN8mFfIiSJFMkqPmUgoDYr9sNuQ3Aqsc+tTKQIJz63
	 k2BYf+e4LMAzH711ExLFZwVSO8LezKpdn98zJSxQOeHzU2JvGV78pwoLtcAU6Cydr1G7T
	 3/DetoFOImPmvsWp/IlENRhvmVRxssSz5DiLau+b+ZGGhPVFToOBliICKDiQV2cG6A+el
	 BYskJQyg5jTuyuuOC+y8zGUhk3UyCAD7H4uhOnzb8/2p1BTwbmcf9mRx+4MGpTDQJRfLA
	 oaMPR2NxMDGDrrjYzeRZYJwUT6ljJtfPCNsxIrzE92ps72F607wy8Rum/NPH8pynkrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Clh64R+U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UCRmVBSU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48513606A681
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48513606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Clh64R+U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UCRmVBSU
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8YHZU513247
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:33:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NJAWZ/g2X6LIo8qZjtvJxMvqC4p/QxxWTCbOXDxPNYA=; b=Clh64R+Ur3//WU/i
	U96H34nI7H3gkaaYek12UpLVI56Fi4gi3eMwCkF1AG28TuSlMzdEkSrCkyihT6/y
	RxobVwkLvPEzNWp3x44M1E/m4EcuBFEj3vZNChMkBdCgY+xL1ATdK07sy3GFmSRg
	yIAsrON7TvrgslQSMwtHww/01PJ+36V8PUFbQ0Io2cFqJFyAPBEPo6vnrnikRfyK
	q/GgRuxpSYmTkkVzUYlbK9K+V3mZdkFvutJHXGOo8vVll4a/Oip+StM//dn3FYVS
	5vz1F2dCiMdMGW4tzx0VVLoVf2qPHIvqnPdh97FBu+J2ptG85TukU+kuE55Uqj57
	vx/caA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k3r86-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:33:48 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e2a69fd42so34891241cf.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:33:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906028; x=1797510828; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NJAWZ/g2X6LIo8qZjtvJxMvqC4p/QxxWTCbOXDxPNYA=;
        b=UCRmVBSUTedwtKdQyW7y5wHCkr9qHZqelCHFxuH02xEo0tVLig5dCdwlaXrLe+UPk9
         spqwv92ScGJF6LLTErcB9MBHpEACnA5GtG7kgXb/3OAnpxt8FCZkd/UocwdovVXczJg8
         xeAiqUBhqwrm2L0zd2/JfhOCM30BqgU0fLjqH5Ot6yDioAqW80C2+/bKH1+ItsIX2g8F
         tWpx5Zf0RAoRBRIvVk625WZY4KW4cyOElsrHIjA+YgPfsaUDhbyc3u7q5WtgG2rcJosz
         Ou3SX5WbTx6vUYSmey5knvQ33uI5cCXGapdipsLL9nfFwRIzzEyQnQmcxCO9/NVRk3Wx
         9O3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906028; x=1797510828;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJAWZ/g2X6LIo8qZjtvJxMvqC4p/QxxWTCbOXDxPNYA=;
        b=bepEGoqcCYOvBJ1RBQrGWqd6ZC6df3WiuIwx6N3KzGO4xW4nzrEmHBYuJOkGzTM7t5
         nk3/bScgmpvlBMOIXxwLwKOknfg3h8taiweB/xNFVqH/zQfSo89sYNe58oaMMHGkHX8J
         ODUcxo/PS63MG7bhKBRVtof3HJC4DEhwPxJm5ygPcXH7rH2SQfgD/JJgj9+AedZgALoO
         8XYqGjvX6aguqneESXXDu4nUvarKMZHwxNI6sj8dmPef8ZBJVNpqG1DbmTeMVMEx091q
         VPDRudB95aQ3z5FEpr+zY+KxGY3hA/yOkJZdKIPfMxH1Fi/WGb4n77XbEtoVbk0A0FX5
         7vDw==
X-Forwarded-Encrypted: i=1; AL+hErF2ZpSOYjatKZX1qV9vbcKHiM0A32GvEJRejFSJQHkfIwMym5Qxvexvk4O+Hs0ILqPynju3gz+2eFM8A0QK@vger.kernel.org
X-Gm-Message-State: APuU4Z8F85RdiF3vTA5yxrfCnH640fKe6xywpWjtwDy0I7U732Gezf7F
	6vRvlFM1Vyx3naC1I7Thp5zhS7xQIGb7eM45NYwwkkMXw4+CmGObuMfQAYhYEbeHw4oKYIdYbNj
	toLdhvqaGp09OP9m6YDkWfkNGaiCExomgZmUb5Hyt6tEOnIMsHVj1A8btPAKeymXV+QYXVGESEU
	CdMNQ=
X-Gm-Gg: AZFdTZd52vbng2G9sMoDxaw8bAsLa1PAxSP/AkahlMzK+rWKUsaq0AYIJK6XScDqnUR
	uiCFCXQT7O15sxpPrBfws77DKUkV5j/a2OhV2KU106L/zjFAPEdHvsa+2pBuHz6V7ELkC/rABsJ
	AHk/Z80nB3sa7wCtaffvGQis48+LsQgEMAw4LwWMcztnvNx3Pwa//DD1EgaLgMXhHNm6lGuwqoZ
	r30JqtqEFylW/a6hhpUMEU5bv0s2fmQYhxaPSNMnak67cdBW3cNO9vOGccSsHuuR+7/TQ6INx/Y
	Lv9Hn36OhojfrN3DsxlZzx3HJgW9rWWHbEZ5nmQo5SuoIltTc14vTIG2YDbr47UPy+42OF8Q+LH
	Des+kh+/k+4+0DYA21VEsq3wa2WPB75jKrvcRkZVgWQgbLsj6B3TLbNr9AJV9IQnGwWZmQWuCT5
	fkBQoWnPkAH/JVV4e1w4VIm/Ftf9yFdfi2hgSVzlqpv5Y7aPwpzTn68A5+YiEIBPMfZG2AO7yUR
	UidMEFSWEHdWqojoCGuWQU+KC6P
X-Received: by 2002:a05:622a:1f85:b0:55d:2f53:9c5c with SMTP id d75a77b69052e-55e7da4dd14mr86235591cf.54.1796906027602;
        Thu, 10 Dec 2026 04:33:47 -0800 (PST)
X-Received: by 2002:a05:622a:1f85:b0:55d:2f53:9c5c with SMTP id d75a77b69052e-55e7da4dd14mr86235071cf.54.1796906026947;
        Thu, 10 Dec 2026 04:33:46 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm53704295e9.10.2026.12.10.04.33.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:33:46 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:33:42 +0100
Subject: [PATCH v9 2/7] i2c: qcom-cci: Factor out write command queue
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
Message-Id: <20261210-cci-imp-v9-2-2c876d45ebe9@oss.qualcomm.com>
References: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
In-Reply-To: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: 2EoJGRjOhgIQG-JMbRZ-z03kRAdN8vPZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX84xa7RjbE9GN
 ceS6PomrG+5j4IKQNXARm1XbyB3roFASyQfpUcLCoLsGGae3SE/LMEOSovvXhlp7YB6MkLUwQCu
 hC+wy8bzM98wncanjIB4m9Pw/p49kAw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX2zisYzvwGDuc
 eYUQ8+fXC37JSXuSO3OMkOjDQUwtZbjBawhyJYLz1GwZGphzUUBL2nu6lcSv94bB74KUKKr/kA3
 lXI8IGqyZwqOWtjmV5C0arWAx/ldz+8lL6DwK78TxR8Lsk76IAbLOfyr8rH74pHnj+0SDz3CodM
 eXXprD27shLsord/9qvy4aRq9j17DOJ8yJmu2FzbXxSKNxXLpPft2qJFBWx3KjwMSKSzglJBWq0
 s5rWtDh2ckj8tcG0b/Zd0K3Dp44SjH/7+2piQd2ZRn5qKBVOnlmXo0CybvgdPQ8CNub+Qqs2O7T
 HKwyis62j6LVaRl8mg9DMMgHXzVZsRWPsjQnK1lH/oxoSPF6I870SeBmZpRcu+Ly4bWBr9VMTOM
 oKPXB1dZW9eHSxdxPhtw712f1ChbCQ63jXyMJlG+CD29d9RHBzBFYLxrtnQSQZRKps3ih/UBU67
 W6plPayj5yS0/rBb9LA==
X-Proofpoint-ORIG-GUID: 2EoJGRjOhgIQG-JMbRZ-z03kRAdN8vPZ
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a9c2c cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=EKMQ_w68-2WzcSmJptwA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049

Factor out write-command queueing into a dedicated helper and replace
the manual byte-to-word packing code with iowrite32_rep().

The resulting code is easier to follow and will be reused by
upcoming burst-write support.

The command is built in a byte buffer rather than in an array of
host-endian words: iowrite32_rep() streams the buffer to the queue
without byte swapping, so the command header has to sit in its first
byte.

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
index 5d12624f0aa279280422d3104299a483cef64ce8..fa328143459f1b80678001e06f6b6d6239877581 100644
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
+	u8 cmd[CCI_I2C_WRITE_WC * sizeof(u32)] __aligned(sizeof(u32)) = { };
+
+	cmd[0] = CCI_I2C_WRITE | len << 4;
+	memcpy(cmd + 1, buf, len);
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

