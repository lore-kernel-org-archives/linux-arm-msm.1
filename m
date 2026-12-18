Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588684;
	b=cRSV3qBqKhIldUI1M16uvvd7VzGCbMRqDo4wJCapLtaxBWgMqo8BJh8zTPS2BLK2AHHn
	 aXAnBvc59SSKNFd+Y7dryuGzpbHH/vvITh4zQyAiSlvmnBjXG4i8kQEr6eAGXOE8FfK3N
	 N2pDJFFUVk6EROe2OIvPszvHKtZ1GLFv1eVUC5WQvi3BQwW27KdgFDWkqqw6dI8tluPzw
	 1NQfhAaNUrmhk49WPNSftX1k0aFJiEdy2xLem1AQunvF/EPqVNSDcDXJivH2o4sgcB6NP
	 LBGRtwfB5NColi5t2yzDmy1wnO7WpVvMz7QeyUz6ROnwlO6o9v1kxLqk8dBbZshkQVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588684;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TD5ovLKwwBjCazj2vI5oy0LMDsduFZJYIj42U/m6dJM=;
	b=fqAAidEu1dJwL4ZBiB9flKOfY6UPXXzkJZG+WI84XLpas9Zjizftbli4U4AJl0CfDswf
	 xJ52HUxP5htFDzCzTnqlPWwA/D+5/t9/1ms1vcnQ9/YzlmDb86+qJ6cmITJd15nzTHJxb
	 Z6L4LZ5Lkbcq97U2dcn4lmFyphERjBQHvn3RqfIb70JrY685IiZBkicWM+u4Rr7pPeJVf
	 aHwo/oLM692676bIPX8NcSQV5ADpNEVYnzj4/9bXVQBk/kgj8I/CG2py7zgMiTJn+OLRV
	 egS2UzGjHDtVtDeYoiNhgOb9E7DjhXWdUTJNzO9sY+/LZJUrWTNjjyI01LgioR3FtqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EDZu/rRj";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L+1uBDe9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1199606A336
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1199606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EDZu/rRj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L+1uBDe9
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q6BD479389
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TD5ovLKwwBjCazj2vI5oy0LMDsduFZJYIj42U/m6dJM=; b=EDZu/rRjmi6QlNT5
	0bK6eYJ5YjUT+1qZDTmJKBKtMVu0nPNVW8HezhDc0zxwSfHkmpxpYhdSzhV95Tdg
	nwXPa4eXFDqnchFk5K1AdW1EBwR38jffLTn2Ps60zRRTNQvtiOPghs7729340jjl
	hritjDWoWjng56BnQrXCprjh8M7epHb0C7pzEtCQJ636EpeStZGThMsZAqXgHkpE
	yHfN4ZNEFHjSWgQNeAAXL/cJgVUeIqbewNW17aZ6IaOsEtH5JS4OBSgn4LaeDGf1
	9TmrKI1/qNTwKmwRMxKoc/KuUN7y/a/UdnJwOmpwBZGt2VNd9LSkiKQnBBSLuA+q
	08y2/Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb50f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:17 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c91069873so371893685a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588677; x=1798193477; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TD5ovLKwwBjCazj2vI5oy0LMDsduFZJYIj42U/m6dJM=;
        b=L+1uBDe9kMSTNyXGYnFge8UKotlG1UPW+AjxaKkF1DDX03KWCjYXc2CG+NP3oe9FBl
         GJ/dIer4Jxd8QTVQpRO/iZxJXnjg4pEgH2kGHRTxxbJknyq8x161xn/2Ye66lcQfiSi8
         SswOc4fuP07AnqVilI5c+xYRPy/oGLSwrCfdROOTgExqkrbvkQLHX3eFj2iN44MCEDjS
         IwIGkbqt8NJXR33XIlcuSDh8vtFBd7U7ESXF9WAwS9qETE1jtzMNTleYFtGN7octPfAa
         UjO6SNyryds+VqdrkOxka6IlUSTDPPapZBwcOexsIKzz43Q0n2vbRxAvhqVdVl5yQBAr
         cbhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588677; x=1798193477;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TD5ovLKwwBjCazj2vI5oy0LMDsduFZJYIj42U/m6dJM=;
        b=vqOx18TMeayaeTIB2t6Oa/8YWcRZiabSqrj+vMRy9/ioQLIKI00jDVkXFBXtcn8moj
         REWRQ0bq97N3Xc/hbWFCe1iR9sB6Zb/EvtoA4qWP7SAdX1BZsEbD52arKqWV7q6NAPDt
         voXDhmEuJ1pzyGXcdyj/CnsZrJa5D5hs5AmcPr1BPpqCr8GHxu/Ekyz+ddDa+XM5W/Qq
         H6X9+6jSa1Kujo4BvchAtVepZpRdaXCgKfJ676AGqKa6SjXsLM+Ig5wMe0VyfmOP84Rm
         kc2NK9PU2SqVrwaLP8mp3Kb7sNHqfF+hbUVI/bLRewmx3szxPwzVHGTQz5wfKyv1mL+l
         gBhw==
X-Forwarded-Encrypted: i=1; AL+hErFWhcqh3SXzjzRGeVSh1giJSjCukhw+8zfZtOFedVhN5j2NCjxsjrhRMC5OA9L5ic/sJXcYh0dM8wXJI95V@vger.kernel.org
X-Gm-Message-State: AB4q+uHmE/qVTFaYjNUA9ksb7U2xCgROyErSqYuX2MWAEhTsbGZOll/Y
	eAKwvv/tOf5fiqdy0Pp7C7mJKeE/LsTdlEaDXm6g2aNIyTB2j5ABhEsNt1HV5qhX98yJ52xCkvu
	hT16JduLkUO2Fh1r2FI+5c6sPuMIRXNxRiNBkJ8lns29v0CuQ6FZSvcU+/BHpMj8Uboyg
X-Gm-Gg: AZFdTZfwQb094z2XMTstrguzp8MSPXNAq+8QWYWf+eFWM3dCXLK1XM4HyIGGCpFGACL
	wPBqZ7ecR5nVbJkK78cHtjmFvLXlPf5rf17GPxb7xdRMy6cRX6FgDpMBDEvfrNu3i24VTFv8zaG
	R8+2hLlygzZ9qVbZoiZO7lGn83bda/G9VjQGR+Xx7FKt/JE85voV8MD66MclrresY1itXgP7Sh4
	9G9ScNOR2gfVriaCL7PFJRuW1Hhw/G+jgFu/xuyKz600G8VTMUqneuc9MP0WWyO2J+EpJRV4Z6O
	MLs/Ls1b0y6/EJIyksuwTVKmYAuQ3za3VVaHZR8kloXGDVqwigdxKQvSUW7yKVxvOhimIBrRdg1
	eK3G7vjOsSFBUwBlx7+bKmV7z4CnpcxZnagnuEltWlJCq8pWmu2LOEGky9UcT24W58B6+qaBaQk
	QR+GO+/djKL9/5d8qOM66JSxv/XeIXvrY4lGbV63m8cnrbMpVtxNZ4l+h7hrRsoJ/nEjb4dl4xQ
	VqO02A4AzIP5eYcncGMUTbSNdr6oQ3nM8C/ojg=
X-Received: by 2002:a05:620a:4547:b0:947:b201:faba with SMTP id af79cd13be357-9504eb6128emr328625285a.66.1797588676692;
        Fri, 18 Dec 2026 02:11:16 -0800 (PST)
X-Received: by 2002:a05:620a:4547:b0:947:b201:faba with SMTP id af79cd13be357-9504eb6128emr328618285a.66.1797588675998;
        Fri, 18 Dec 2026 02:11:15 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:15 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:10 +0100
Subject: [PATCH v10 7/9] i2c: qcom-cci: Add burst write support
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
Message-Id: <20261218-cci-imp-v10-7-a84394fc76ee@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX35qCxL0eJ8sN
 sYEHzV6RXypXVzp5zj9MvfqeUzrqAMZlq7L1m2i3NUa1uOoF4UxbRYIonoEaOJKJO6qmrcJTQeF
 CyNQjzJEyAjPnD0tzhM7TBfHs2KPOXcYXKgrszMQ9aA7fDAt7oywDPP9Tg6zOXuPeiIb5WHcWHG
 D8aGoG1lb/atcSDqCO9CusYB0ZGvpnSuxkiqe/iX8yeebobyrQFfItRLYGFdkEySkUtN9Rg5xEj
 aTf7q7jKrPvGPwS+cM1qwJNoRGbkthejw5dgOyJfnGfOMLfGDkM2YbZoWxZnfbtfxygfMfTFE1A
 Xq2tevwQy5o1w8H1uLO1rLRm8LNHAjn1s8MEjsrfRIqjTr3sfVm5v9XCD+MyHMx8H99C0pB7mrQ
 vIUxg2ng60z8mHJEwDb/vR6NhbLyn12wLEGRIVyKfY+zegWwWtOE+OafXT0iwsaTTvIm19IN/4d
 J732qs181y9538q36Uw==
X-Proofpoint-ORIG-GUID: IgpDTKkzLOKnq9KeLvkDEzRVsfCwwNKY
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b2506c5 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=Yp3SuMTfTe4RQKdpiVsA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX+UlH59TvmPBx
 pGqK01VPvAqt9Ej8VbvPx8IOUtnuMy6YznXAU1wiqXeIpmipyx/PKVU/1PTsfIf8Wwiyl7tvALQ
 7jN++Mi/CPCCsSM1+QNK/0jLLEjfJ6A=
X-Proofpoint-GUID: IgpDTKkzLOKnq9KeLvkDEzRVsfCwwNKY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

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
index 5d35c2edff2ab58bbe8d76809c04b3b0442d1ad0..96c8d86467c99674b39030f3efde2235dce83d11 100644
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
 	u8 cmd[CCI_I2C_WRITE_WC * sizeof(u32)] __aligned(sizeof(u32)) = { };
 
-	cmd[0] = CCI_I2C_WRITE | len << 4;
+	cmd[0] = CCI_I2C_WRITE | (burst ? CCI_I2C_WRITE_BURST : len) << 4;
 	memcpy(cmd + 1, buf, len);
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

