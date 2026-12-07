Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657532;
	b=1VdF4qywT5kC+780OF6pnyKWzp2mCUGQoPQyUxodE4Pv+lQjGUNIjTwn59bqsvRIo+pT
	 ziDswRP9D+WTdpHTknWK3RQDc11tQIALoz/1qbzn0peAZM6D6t6Z+uo7gYOj6loRSjz8c
	 oigP66q3Bt6QnZCJWn+ZiJ28+t9Bkb3+Z3+jWHgc7C8HDqlreFKb2K93jcew9CNhrL0wp
	 IrmzxEeMhhzHOTSF7xWn0XyOFAIhNfc4hNxuZD8A1rDl2blCGEuhcf919Rc76SjN8DVdU
	 e6Yet3I5Cqg5w8XXbfqRTdMG++poYf7++eO/XTWq3WBWLgGVEbPrGMLI14g9thG2TFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657532;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lh7AlKIwD3KYc7omCChQ7z05x2EMjpOwFhXXrblTJLw=;
	b=tFDBjtMQ8IlmRoyCHd/r99QG7ls5n9fpt9BKAxcR6Ms7PPXKwMPTkUPoF5IQsLJNDuXv
	 3KHlaQK//zlCJIeR6rApgUQ0uB3XVhN9JW1kvgXYIxpjuz6w28MRfMHt8FL0bUwaqxxNy
	 gmGtJ0938dTUtM1pMN69cyfGbAwebb74f8splE+YXNdtywKifnL6C99m5UApBG0wWm0Qh
	 /CfHqLkuvqwKZSeH4Mi4TPQXMQ+Q1JmcBbzaBm+WDY4vxmn/NsqEWlyRAII5cMHZa3o3V
	 L44BfwVbRbEbrDswoWGPJTnEeylPFLAyljFEzgHvmUwusuYsOf+Kqei4Dmr/lJAs7Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gboq31tx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Gnwng/Ba";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7534F606A682
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 15:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7534F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gboq31tx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gnwng/Ba
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FUwXS4028423
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 15:32:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lh7AlKIwD3KYc7omCChQ7z05x2EMjpOwFhXXrblTJLw=; b=gboq31txj9KHEmC6
	Txig97sFzf32aSNklMbMYB66oX4WJDglnlS6bCTwMQ5Vai8m41MlR/xQdon2lp/C
	lw8ThWJoY/hSAGxKTuT79haULW3JckFw9uX7GjktvAjTitlgD2JRb4D1Twn8v7sR
	fzAAQYiHR8llRl/Ezo4sEHTuAZteWEdChN4Cdw2dtZBlBC27uSsr3qKtOWGOX0k4
	uxrkmPO9oM0SDCr+PVelGuiqkfbdfat10r1aLr7RQTGRlFKaOtCmWSbk9U/XNWR2
	pG0rx8o6bJksVeTLx8KX2ASXdFtLgvLaN/WVOIrq7qCtKztaN2Llk4FFTI6P44sH
	5NbVZg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e8p1s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 15:32:08 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a92c98adcso369912185a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 07:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657528; x=1797262328; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lh7AlKIwD3KYc7omCChQ7z05x2EMjpOwFhXXrblTJLw=;
        b=Gnwng/BapGRKGyidkBLav5VjHZdHCKvcIBUNoDk2LgbH3Dxr9fxckbEatr/y1RsM/S
         NnRLrzuvBN63SjImg3e9hOGuY2eFNOkqq8MSQ2N3B6loFxUDX2tJWLwKa78wok7e414P
         Z4SZpnXwW+7QhFio7e0YdD9fQRL6yHYFC4p3Z4NSljryaQNvBn2Y/A2BY8JMOwtXxDHL
         MYQUdoJH1RpKhYqOM4kTgGF7KCVRP7d5N2tce3YdBatDXi3Zpv5lD5X/2ZS3i1lR1eEr
         D6yfJQG+ZomS9t/FnvyjLvpS0JS5+i/aV7O7Xkt4puofg5eNJ1IAm7kExupFDZhdUuxV
         R2Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657528; x=1797262328;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lh7AlKIwD3KYc7omCChQ7z05x2EMjpOwFhXXrblTJLw=;
        b=fFX4uH6pHQvaE+j10+VjyNy9N1wERRalj/VEcu77/xxdYEwHUsokguthfGnk+/rjZ2
         fy41CF9GKNiepFwzPccbe1huTQOcF5Nl4PtOuzIItVAqpjR3Kl1LA+fOoVTMxjxkOvlw
         kRrnIHLnp0Tu6Q70yuahQxWZvpVnBC86qEOFTzu7UrHB873zwi9i2xabeivP4ySOkyz8
         gzBMuj9bxfsgVNLhv0B2/HNP8AIEi9ESaEKoK0rZ2xvAvo0S7XYfp2yRLvoGAS5ALgYC
         Y/sj1yhO+5vYSyYK/kI6sU5aWeRgRuPhjStpDfsIpuS0d4TW7FmnLZ29ksObUE1G1PZ6
         iPcA==
X-Forwarded-Encrypted: i=1; AL+hErFiey+FjSOnZqIyzC9kSJZt1k4Uhqn52w8E7H9h8Y8kfd8VV3qYKJoj/SpSBhx4x8ZOBjy6YkoA9DoUguky@vger.kernel.org
X-Gm-Message-State: APuU4Z9dyIthGNpgfJXMfDVr4hFnU2mzJ/KesNxE0AmtFNxBxsE70dFK
	GA3Z/+q2VkY7rFYdyUJTVxUZUAVoJ+gYpCOnYxDJPB0oPmvcE8SYXJ1V0jUbY8skgotKIPpvYcK
	axNGstSsSRJ2vxY6gkMq8fGwGgsijxcCPaRixKiCFZb2RC0QfmvIGjgmfUNRWt99YiBfwo6LlpQ
	mldQk=
X-Gm-Gg: AZFdTZcfmpPsbP9NCX18z6LSnidOHPitVQPLLppxlCHFXyMihwBYTrpp+xADno0OSbZ
	uaaCJkzbBWtf9IWCzGJMjPicCusTppEMlrxbMlafmBvf86rLRDIxvX6aEFMcIxLACPXUlsoNhnm
	wT9KUheTMWEunmB74JoYSxnPnXbgbv9vuha540XiGcBW+V9heI6Kc+khKiM/Tjxk4bpnzf5OZWk
	ODejsTh5P4O6QVPcMLg+mlAmWgFhnrLfEe8xTwTwQe6wvI2FXd5QZKEAbcbhVcq/Bxnbz+9q+zA
	esGjhbsltiJtLWlCtbb3NV6eE8kU2TFolMaVPVl/KMB07B3+34r7xQ51Y6BAt1GBD2A5RK6lmAU
	L7crvRGN1gGILkvu76nAnjt5rmvNJTjoamoH/Mbcot69+FB7bnnFMCkS9DD4upnvQW4zS4zxJgp
	oXNCmfpCwH/ayHUFepF8Fe1RKR8EUlgJ0pZ3lOy/Vgz0aZh8Jex+2jFee5sp4D+2zEr4y7PPeJG
	919AeYhmklWBX7Th0gsYpZNft3u
X-Received: by 2002:a05:620a:40d1:b0:94a:a93a:d6d1 with SMTP id af79cd13be357-94aa93ad7e1mr434160885a.5.1796657527707;
        Mon, 07 Dec 2026 07:32:07 -0800 (PST)
X-Received: by 2002:a05:620a:40d1:b0:94a:a93a:d6d1 with SMTP id af79cd13be357-94aa93ad7e1mr434154985a.5.1796657527173;
        Mon, 07 Dec 2026 07:32:07 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:44f0:75fc:4e29:8379])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm407962345e9.8.2026.12.07.07.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:06 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:32:03 +0100
Subject: [PATCH v7 1/7] i2c: qcom-cci: Factor out write command queue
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
Message-Id: <20261207-cci-imp-v7-1-7a2f2752758f@oss.qualcomm.com>
References: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
In-Reply-To: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: BYSCmUqliLBcJ1IaO5vCln4pzhQwwyZm
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16d178 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=EKMQ_w68-2WzcSmJptwA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX4rjkVVDmM/qe
 UVA2R2tEmT25WBf5oUgJYPrLefzUcL3QHxypRkvgPO+SqY7wgtAcqrisl9PwGLNecEvq+SZL4qB
 1KZu8RztIDlR3Yx9a6acRZ01V4EinMc/qtSz/4EA/UYIT6nbb/1rbiB0m3VLdl1VXMIXaciBN7c
 Ekl88gYKZjAnOzD2wkoslt7wfLW3GToXNLBDVckZAKSwsPLrECcj6Sw5CTyIgE8ePyCuWUNzmzV
 6UOKpd+63lwjZQqx4VRZlasiJU+rKHk6Te/XJcZYl52pXTLgJAh6c/vXTYvWLKV7tjfq8Ch9cLi
 ms0I+zqkGQNRythB7LJ9a42HsSHmmvS2t+1bBd4vsuVbWHC9pNapD2b2LVsfOGRUh+qF9wnWb0N
 DBOsjWPbslka49lFZG2Bh9sGw8t2BuCQsl24G2Fc3tGbXLf275wnUqb2u+3Vtw0wBa5SX6lwOnG
 9p+ri08RyBSo7OX8qbQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX4JoWxL6TgGOF
 0WTIB8CkcD/sLtvjwocgKfXdCOQbBgjdeYGogstKMd6mkQBGCga5NnJ1acn0FfZc7+LJKqxNX5k
 ceWOAOO9BC7dJIfQTftlw8AJvtAGK2U=
X-Proofpoint-GUID: BYSCmUqliLBcJ1IaO5vCln4pzhQwwyZm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070051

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

