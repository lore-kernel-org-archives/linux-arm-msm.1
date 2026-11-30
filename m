Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035040;
	b=ZE/PJlocIyJ31y6em76zFfRFsv3AV2TPTgMZfvsT+LHu99Nz8bpcX0ffTH+gdcWnDb9I
	 j/vvqFEkAo7Pxek4z+VFkMfOnPVymcaqSgxjBAgs7GNnEmSKLUSa9mS8Jk/Mew1hCofu3
	 /36YczG8jNG00QnCpcMvZkCMVRJnv87Q0WIPVSxxijg1NqFhz3cKGwmD57spN4pE2X6dy
	 Vg+I7apHNf8pxWC1xLhpDVDkCopWHa5tK77XP6TrZB5J7Pg6sIk/h+XzpvS++v84PXOD2
	 y20+fD9N6+xcUOQQiDZasVE9Xh0040/xtQHfqvgRYubU0FA1Alx4QNSrPmWtQ0BDMcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JyrGnVDurJQHBFbiLz/JNeOuZROJ4mZ7uyHBLGcZTPw=;
	b=sdfcDa5s2Tfa3bIY/v3Y5lVU3mdvnHWmw88bwX/TrYcAiqlAZSEyENtIMWPGAMYdwbUd
	 yzuH/KHPuucFkTTEpx6usWIFckaCE16SMnscmoAKs6pVBdSTUg13kJjuvEI9n3l1z0D3i
	 ddoV0alFHFU16BuLN5Z/D/mip2FpuFG7hP9q7+zqm3rRAm9HdlSq34gNnhe+IswjSnfYI
	 Ys8esBl5ZYqarqI5ddFZCMhX2B6qjMgSRACYq+bXSIomb5tfRjsRJ6JmiNIvR+46vKfhK
	 uWcD9C0kBxclclxEFGheGzETXsFxBsqn7E38eos35mESGWOxxpy0rleU9Bnr4I+bAOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=earoUZEL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=el0DTOyQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA847606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA847606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=earoUZEL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=el0DTOyQ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V3CP2004166
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:37:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JyrGnVDurJQHBFbiLz/JNeOuZROJ4mZ7uyHBLGcZTPw=; b=earoUZELDscBQNCN
	+AOps+u0sXBgy8mfO1pow1Op56k/5Xc7OTM0jmsOCJ07vJgWk0tyIINtK86a69UY
	hslGnUwuB10YlQkWMFZ1RTfnPug+dZTaycPumLZPcYTTHhsatOB/3nTw8URyZDWz
	sL4dnr+HLUt4MTj7s0X3dPHkQkjCM6IXfWqJ20i1000rIg1uixL8Ima7R6p36rR5
	fxWoar8IoAo2D+qNRfzFSKdjxfK92Eu+yXCRcSjj5R7Zim44/fUAg5KK8wUkzC0d
	DtJK/hMFsJR3MARj0x/hdMKrINvDIAJTYHMhRGnb5CAEYoL5EymR6lCnP4qCIw4S
	zwMcYQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gw37-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:37:18 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93909014c85so79619985a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 02:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035038; x=1796639838; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JyrGnVDurJQHBFbiLz/JNeOuZROJ4mZ7uyHBLGcZTPw=;
        b=el0DTOyQ9744S/dc8Mbpc+UO+trI/39RiWBligi8wKeBCUutd4Ldi710k81yss96BV
         qaSQEGzP89BgWMQIEhRyWU+aThxLf/pIBA6K+gcGGyTWBUX1DugxmQfGpZGShi+x3q3G
         O+0ik5S8vgAt53IBEz5nU2BiNvq5CoiLfjh9obHjSWlmrl0vnuhE8c11ik+50zHJv2tT
         aUT8hKvVXdfDXqNXrtsxiZfrjhnTK7FYRbHyq4Bq8yLnqWpffruWz5/DW28uNTUiD02t
         XFLCuMH4q7oA6SR6pFa3dXiiuz9YQgikwzgIG1x1zblJbc3zM7NXC7BVw6Ti/f5k8hs/
         m1BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035038; x=1796639838;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JyrGnVDurJQHBFbiLz/JNeOuZROJ4mZ7uyHBLGcZTPw=;
        b=CZN7AaqBWg+oTZt6upZGEb94HHWZvjXZTtazSQtBUvhvXViiRWLYmk6YZQkYwz5U3+
         u9rq5geDI2BmTBWd6M/B0xT/xwbLQ3DfgVY7txrj7xJrTK5E9l4sJLr+2zpLe9Ecm4ML
         SuZoT/jC3+mm5BeFxkdsF8LsNSN5XCoNzSakdnzBLhdGt/g7Y2304KqVOU1/W5iO623I
         2CafeDeBcJyOqHmzm0bQuUa5LRlA5T/wkIAggqiviAAQ7Ob86Pg9DxT2AGX8fqnOebMK
         S67/zsH0Cen0NY5RATN+U0sT70gQE49PNxqfHmrrL5s3wGQ6rKszuq5X41prbhjxKIXq
         vDDg==
X-Forwarded-Encrypted: i=1; AL+hErGdtZCFnoI3Zif8Qniz2kBslTpn4EVjcZURyXN+Lxx17sX//zpUXoGfZK6tF3AnX6uTbv+iHK0EGNitSg0a@vger.kernel.org
X-Gm-Message-State: APuU4Z+io1EXt0hDniuBE121Vq8Y/+6GJAMaM0//7cEBCm9bSFSgKYz6
	9kqI+fJUqPZtJ4lH1f68Z/XpTHdIaTFmaDt2DsqguPR716kInQAZJmLFJC/APXrrovvdORpV7HK
	U1fSAKrm/mE0wC6uP+Fn7X4UVjpV2HOHXzuDDp0z2y7Tel0Z4sYoFegoq0vjpcFmU3feW
X-Gm-Gg: AZFdTZcyyN8ApdpVLAyxa6H6FQFtHI+yMQH69RrrPXmKWB8urb61nPBa7neFY5v8tz3
	37UwMacRPCdOvvyNCnkHExGkjWXU7WivZZJRuKUZCu/Zk/SYSEkAp7YW6disB6PX7xwr8L/z+Ny
	Job52dBJs6EHvFo0lyAcpepxno06N4Bzg2c3vFLhGDVfRIb2UbbgIvUrvbRPZdoA0aeH7WHPXVS
	dyehT5sdWLQrrdQgqd7lGwz9UmowBm7KccpFgr5IDYCibBbOK7gk0Gw2eCWnlkwK0xDuLjkLdnD
	JbyFipHzDax3dnrhbtVzom5PbcI0il9DXQxNlNHyovckW5v2N3DTPY/AobsLqdtUXeNw+GQS6RG
	tObfwf60B0PNLDlrUNhg+2SouLs2EsbZRuUlHKEZ0HNJ6vxaceOX5ZkD58Me2bqOVjW4E3tehYw
	s74E+wt0pRT7lAqgWbRA25F9a5qdcHZSMsf2crH8yP5bymlmK849acg64iNYh/JYsB40LZpWfo9
	thAyj3Te/Jz5pLdSDr/PyR6l3ks
X-Received: by 2002:a05:620a:a28b:10b0:93c:8544:6ad8 with SMTP id af79cd13be357-94a03274957mr2455498885a.28.1796035038052;
        Mon, 30 Nov 2026 02:37:18 -0800 (PST)
X-Received: by 2002:a05:620a:a28b:10b0:93c:8544:6ad8 with SMTP id af79cd13be357-94a03274957mr2455495885a.28.1796035037536;
        Mon, 30 Nov 2026 02:37:17 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm486441005e9.7.2026.11.30.02.37.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:16 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:36:58 +0100
Subject: [PATCH v5 2/7] i2c: qcom-cci: Handle and report queue
 overflow/underflow interrupts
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
Message-Id: <20261130-cci-imp-v5-2-d2ac891f2bc6@oss.qualcomm.com>
References: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
In-Reply-To: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: hV2ua75jKaRZMuXJm66dCjQUfjcIffBd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX2Lt5YOBYgpex
 y5lLCYU/SVJOLeIyuFDkxhxlTcGJfautRJ0Oi5o1Y/egLiewCZQDKB7rEXVLXYQgh/URKSpC2wZ
 5AEJNYNmuEu/g2ji/vFhCJlmJdRhmEE=
X-Proofpoint-GUID: hV2ua75jKaRZMuXJm66dCjQUfjcIffBd
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d51de cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=L19FZshse16xndK5FkAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX6dbP+6Kjxdzw
 Tg36vItny1a3LozGlCfbxFcXvLpn02b0bR2s73TB+yAlG3UwxWk8hI19i2mpw7mG8bM+1rm/sXi
 0VnN9EHhp4XBuT1AaRisjBl/WQFfuLsbifI7WLoR9GUC/hUCUIHWLGsa+IefG4uAvZ7zJS8GZEr
 6tVAg85mqVBcnvNY4uwbNUDIq0bphb5dOEwPpQLDmJ/rYx6agwNEP1Qpohr68b9oMz/baGbL4UP
 c7Ju13/S6UvccsQae4mUzfFea+2BEmwX46bI9YoOUTC63kk4JDXQOTj9bMmYcR2/ws5xnmxg2S2
 NBp1N8r40htitdBTrPJsyq4O3uwKih4+D6AylIlij6zoC/pwv5sZb3JGGnoFbHnET365+iHbjqK
 wMjHMRwy9w1E1unm+zkDhbybtDlvaIg7a+CbK72mgXJn0MyonJz+UC/gODy9eIE2+8AF5ZnoqRr
 fJeJzsU4oVrlaSup3bQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

CCI_IRQ_STATUS_0_I2C_Mx_ERROR aggregates the per-queue overflow and
underflow bits together with NACK_ERR, and all of them were
handled the same way: report -EIO and halt the queue. There was no
way to tell a NACK apart from a FIFO overflow/underflow in the logs.

Decode the individual overflow/underflow bits for each queue and
report them with dev_warn_ratelimited() as such errors are not
expected in normal operation.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 34 ++++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index baad17d8ec358535da9710c656facb3b28a087a2..fff71c5e4ea544f5d4c57916f25eaced74fc3aa1 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -55,10 +55,18 @@
 #define CCI_IRQ_STATUS_0			0xc0c
 #define CCI_IRQ_STATUS_0_I2C_M0_RD_DONE		BIT(0)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0_REPORT	BIT(4)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW	BIT(5)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW	BIT(6)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q1_REPORT	BIT(8)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW	BIT(9)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW	BIT(10)
 #define CCI_IRQ_STATUS_0_I2C_M1_RD_DONE		BIT(12)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0_REPORT	BIT(16)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW	BIT(17)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW	BIT(18)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q1_REPORT	BIT(20)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW	BIT(21)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q1_OVERFLOW	BIT(22)
 #define CCI_IRQ_STATUS_0_RST_DONE_ACK		BIT(24)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0Q1_HALT_ACK	BIT(25)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0Q1_HALT_ACK	BIT(26)
@@ -190,22 +198,40 @@ static irqreturn_t cci_isr(int irq, void *dev)
 		writel(reset, cci->base + CCI_RESET_CMD);
 
 	if (unlikely(val & CCI_IRQ_STATUS_0_I2C_M0_ERROR)) {
+		cci->master[0].status = -EIO;
+
 		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_NACK_ERR ||
 			val & CCI_IRQ_STATUS_0_I2C_M0_Q1_NACK_ERR)
 			cci->master[0].status = -ENXIO;
-		else
-			cci->master[0].status = -EIO;
+
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 underflow\n");
 
 		writel(CCI_HALT_REQ_I2C_M0_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
 	}
 
 	if (unlikely(val & CCI_IRQ_STATUS_0_I2C_M1_ERROR)) {
+		cci->master[1].status = -EIO;
+
 		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_NACK_ERR ||
 			val & CCI_IRQ_STATUS_0_I2C_M1_Q1_NACK_ERR)
 			cci->master[1].status = -ENXIO;
-		else
-			cci->master[1].status = -EIO;
+
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 underflow\n");
 
 		writel(CCI_HALT_REQ_I2C_M1_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;

-- 
2.34.1

