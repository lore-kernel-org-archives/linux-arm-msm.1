Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379596;
	b=C0Udul5a0ZUc22hWE7J9i2gdD96bi2ZUGfN/3H3oFpZmy/WmUQjGMwRjRxXHsh3LVMcd
	 kZ4Uw+DG+3rAEgbVvzQ5xQjz1nb85Wg1SDSIbMaEaPCqHLAx8h1+rSLrI3Bi27QpuOOKC
	 NfvQFhgH9OchY0rMscB0czzpCUI5LelznjqVxDaS0uedHcS36l0W5vgLgs6fv9ZaCc+4+
	 uUcbK3mATqOzceeNxOUj8LcHj4QmIod0f307L7gL2S+xRzkevR2rfU6b286A+wJyLVS9u
	 mKtcMR//feuJxuiTpyutpZMlYvg3vKsG63KVL6SNpkwvojzeomasDZ4nqD65IYbvy9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TDM3fT+XjDmtZ0DKJnJQb9i39qqUFy86PiwlNNlBLPc=;
	b=t45UYhM0z9pKy0Cd8VULIcyKIBEqmNsIFc1GnuqMzt+9vY3e3qNwOgr5motYKqqhXNdb
	 bRfG6xIJxqJ+rZcLDu8kLwTye/eAt7dGUUblDGYhY5MAMkRx1VWBfhMoh67Ye2i/khthn
	 pcq1MPxhQQUidcgUZo74iHki1LloWoDjAKwHPZ7YnidTug6J4W+7zom8LuWF6ubMPSi/b
	 d3S//6uZ5PUDQo6ZnU7x1H8V1JQLWaUMoTh1aRNLIeJfL/24fk9muPYAfZB2Lp5boTwuk
	 zD+ggrBordVuAD43MExu3BBqJsqI1HLn73oW93n8b6BR4wm7o+2gTNh/+a8MXN5gKzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYPD6PFL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jPZYBtd8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 825B9606A6B0
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 10:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 825B9606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYPD6PFL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jPZYBtd8
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45JWhs2777982
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 10:19:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TDM3fT+XjDmtZ0DKJnJQb9i39qqUFy86PiwlNNlBLPc=; b=OYPD6PFLXfVViakR
	9vTnPHRaIG3Yx8QO3yFTQrOg3wgKakoQj0zQSVBqGMFBdQPBpaGsW5vzNhq6n5DM
	bD3YvisQADRpbEx7EbPHfRYQyDkbNxYB3dlDylb0qdFt7zkj4Y++jPpJRfM3avOC
	v9cr3p7E++q9/HKeCfE9qXnfZ5gsO5lp7hkyxBbdJ6IuDneBUWCsJrmKnk72BvrG
	hrhHpLKrLVX48b8Al7AewMX1S/mPEJxWF4Vu3/rIGsq9x/p1luB2GZ1LAFP7m6rl
	JHwYAk4EvUyMpw4oJ/p6VWK1pbwZwqg9AOyEldfplJYC1vyVBBG1akVB4T3zxids
	D6pOqg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s0w50-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 10:19:54 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93909014c85so104753485a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 02:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796379594; x=1796984394; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TDM3fT+XjDmtZ0DKJnJQb9i39qqUFy86PiwlNNlBLPc=;
        b=jPZYBtd8k29LRhb5M9TV4ts7pVUHVPDaD1MbmwCrSOHI/Es5lYlARERlMo+zb6uSSF
         k6LePNnMnFj8vKO07hbIkus033FFMXpob+lqgzRCDyfTZeprFF+qAPGxl8sJrk/OPFfM
         miyLwNtwT4NEWyAMRkjuxT+77ztDRDw9f0Z+w9NpqMhr1trrIHpYdijG8jEZZyz31LbV
         mr30joAF41Uvlx1DxI4fQdJWRqnFVQ3sKEadm51N2cLVHpPZjeBVExlgtEtPDcviiWqD
         cgfUHU886yiUVI5mhTZHeA+RC8zg9nhTAyN2VxPqWBSEE6crR+jw9b4zKDgcG0GDZ6Mb
         S9+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379594; x=1796984394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TDM3fT+XjDmtZ0DKJnJQb9i39qqUFy86PiwlNNlBLPc=;
        b=OwMPsa9HgFti9ZPRRnG1010/Z0dJ9NLaLSf8YwDJKPsFkcO8XlpN8Go12646z9NlNX
         BnIV/07VkHLQwyVLQLoAejzfVCrAxuBGfrXeX/y/hIf80KbogmqW4cmILKxUyXA2V4UM
         J+uCKm75MsgJV/FuaORqYIJfgG9Otq/yamoTKMxetAu5I9YfvKXuXwi7iie+ER+DKW+7
         xZzFeRo4IfVsnCucJFq/2FVBnyjZ+jPO/mZKQ7wY4epGK0g5zM6Kqu/35iMjAfeWwBF6
         XI/qFrhK/OloE8fH751RRIUunLogbyhwlk+EVUSfciXsp9gwRpdLek5BjnaHkNZnn8bT
         7/Yw==
X-Forwarded-Encrypted: i=1; AL+hErEXJkg75YheBOgQAdp4b4jFTB7mIUx5ckoRt7RQYWrAfo7VnyId7ccKeVnJC/OhYT6thPWOgNReotxCJOv5@vger.kernel.org
X-Gm-Message-State: APuU4Z+pzms8TnBM0xMOi8VCH8rv3gNt3WlApmp+RNL8Wt7Nr5gEovxo
	JP/4ygcPvi7Vz5lUnUdcX3rTLkuZn0JwyUWF4BXArl4iS/akHy8qYqRt4G8kWBwAITNLt8ZwJk2
	+gbEeiFRmGHnALEu+fJQ4dgvpAmwQxK1VqfJQOL9EoL95NtrkC+EQTEQN48ES3g260o6L
X-Gm-Gg: AZFdTZdeznAW38JFTYUT8jWpK44gSrNpViWF1SS8ZQQi/vsIL44PWCdqnWVY9LMmOoq
	F/CrFq0WfYDEDj9yUvqRX/rp5uoC6O6IWwBR7QN6kZVamZYdoGuD5Y+KqI2x01fl/vsoKWWYpq/
	6JNCxTORZVxsI+QMPlNy7ZKlnjGC6Mfs9R0Fz7s2l8IjZheh0BezkL2lP5iTQlj0uiqefxl4Rd+
	eDyhw4z5a4bQSF6sT121qfRVR9SdxEJ1DeVXnIHSSHlyrGXrHwjr6KKBXk9QZ6o+uDBHRbmhQ6N
	mZAYbTjUz3A/DzmOGy75KZfYunPgp/9sRuOb/Z1Sq1Wm3ScziU7OeVfZ//XaYCOLT6haaFXuLYq
	QJWFFV2NRMxhf1hlhFo/sPVteB3LNkjg+peXHbxsM/JqSy5nqV3FDbXKQIqQj3YMPy9/potVDOX
	fAe6N9r/PE5MXlaxPlOPdskfQEK30O7FRe7eFOv763hQAnSOdOEVoSixVR0KnnFre4rLESbeU+z
	9ZFOJNvVSIg518tv4yngKlOwNxE
X-Received: by 2002:a05:620a:4688:b0:949:74d8:4706 with SMTP id af79cd13be357-94a82f27744mr213280085a.72.1796379593591;
        Fri, 04 Dec 2026 02:19:53 -0800 (PST)
X-Received: by 2002:a05:620a:4688:b0:949:74d8:4706 with SMTP id af79cd13be357-94a82f27744mr213277585a.72.1796379593129;
        Fri, 04 Dec 2026 02:19:53 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm48049005e9.8.2026.12.04.02.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:19:52 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:19:46 +0100
Subject: [PATCH v6 7/7] i2c: qcom-cci: Build command words with
 FIELD_PREP()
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
Message-Id: <20261204-cci-imp-v6-7-bed67559c66a@oss.qualcomm.com>
References: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
In-Reply-To: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX+ZoCJIFCtRm8
 97WBmj/TTYOoGh7Yve0kQub7Lgyqn9r2GzBE4YHgbYTj3gMhIEErBkfoHw+Hp5AUH+ts7Ca1TDz
 KQkbzpb4DwaAdL1dLcQvTNGijQq4oBBOo8AYYAaPKyDoebM9UcABwrj4Vk9bpdwRbBrBBf//qtw
 u8oovmS7qUWy6TwAh8CGoX0dq+/QYNN8FWgKD1tlX+SH1h53LMXLXHRjostscv+qjnidrvg/riw
 ng4RdgGrRxX1N5vnwj2TxbIl1wlQ0IoXqDVsHHORUA/aNEci3kswJNeEEUY16Or6w8npmirmDHC
 fuSUKF2sQxlEo/DtJehgqNam15+cMoxigmIeh3cNNmeeOPphFjDkGi0oewHRZ0Fs9kbZklOockp
 bi56DX8lpSgnY1oFHLMuzomAdppeeCcvyMmshn2S5XtyNL3E5Q6WI/1qvORcLflr7JPmg5kgJyT
 xDVBg3W8Dk4i5pyZzqg==
X-Proofpoint-ORIG-GUID: kVDSqEzcgwsLFQX7QjrslbLPAKfaIdb2
X-Proofpoint-GUID: kVDSqEzcgwsLFQX7QjrslbLPAKfaIdb2
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b1293ca cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=aws9h2sAfGIhmysyGwIA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX8qifU2EA4S8N
 vzy74EkRpRtBHf19+RhJXQdmvEKq4TwcGLFzWnTUU7A7U+qApaCpHnrZVcXHEp2BPqVC/fp6JA9
 d7ZkZToxMK+gZUNai+oTzEpiZc2rAXg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040040

Every command loaded into the CCI command queue has the same shape: a
4-bit opcode in the low nibble followed by an opcode specific payload.
That payload was open-coded as a bare shift at each site, which hides
how wide the fields actually are.

Describe the fields and use FIELD_PREP() instead. No functional change.

Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 3314ba8462d060c655533d41538817a95b3fcf1c..3829a3b10311bcce07ba8a687b4bf826c4656683 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -104,6 +104,11 @@
 #define NUM_MASTERS	2
 #define NUM_QUEUES	2
 
+#define CCI_I2C_CMD_OP		GENMASK(3, 0)
+#define CCI_I2C_PARAM_ADDR	GENMASK(10, 4)
+#define CCI_I2C_WRITE_LEN	GENMASK(7, 4)
+#define CCI_I2C_READ_LEN	GENMASK(19, 4)
+
 #define CCI_I2C_SET_PARAM	1
 #define CCI_I2C_LOCK		6
 #define CCI_I2C_UNLOCK		7
@@ -595,7 +600,7 @@ static int cci_validate_queue(struct cci *cci, u8 master, u8 queue)
 	if (!val)
 		return 0;
 
-	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_REPORT) | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
 	return cci_run_queue(cci, master, queue);
@@ -629,10 +634,12 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	if (ret < 0)
 		return ret;
 
-	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_SET_PARAM) |
+	      FIELD_PREP(CCI_I2C_PARAM_ADDR, addr);
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
-	val = CCI_I2C_READ | len << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_READ) |
+	      FIELD_PREP(CCI_I2C_READ_LEN, len);
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
 	val = readl(cci->base + CCI_I2C_Mm_Qn_CUR_WORD_CNT(master, queue));
@@ -709,7 +716,8 @@ static void cci_i2c_load_write(void __iomem *loadq, u8 *buf, u16 len, bool burst
 {
 	u32 cmd[CCI_I2C_WRITE_WC] = { };
 
-	cmd[0] = CCI_I2C_WRITE | (burst ? CCI_I2C_WRITE_BURST : len) << 4;
+	cmd[0] = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_WRITE) |
+		 FIELD_PREP(CCI_I2C_WRITE_LEN, burst ? CCI_I2C_WRITE_BURST : len);
 	memcpy((u8 *)cmd + 1, buf, len);
 	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
 }
@@ -737,9 +745,10 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 		return ret;
 
 	if (burst)
-		writel(CCI_I2C_LOCK, loadq);
+		writel(FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_LOCK), loadq);
 
-	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_SET_PARAM) |
+	      FIELD_PREP(CCI_I2C_PARAM_ADDR, addr);
 	writel(val, loadq);
 
 	do {
@@ -751,9 +760,9 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 	} while (len);
 
 	if (burst)
-		writel(CCI_I2C_UNLOCK, loadq);
+		writel(FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_UNLOCK), loadq);
 
-	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_REPORT) | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, loadq);
 
 	return cci_run_queue(cci, master, QUEUE_0);

-- 
2.34.1

