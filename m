Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657539;
	b=g7gDODRubQapI7OYjxHKuOhpMDMLRhkV5/+6ncKWBm11Eyo16QKrfAPELk5q70lIBao7
	 Ouftfb+kz95vWwbMg98k6LfVH3C2C4emcdzzYUAwMiaM9tE54PLz/wDJkWGCZ5GlhYlX6
	 ++H6SLkJiT6e2BtwMp2JIGbcfwgXyeo4tu4Wt5xw5JC6+TC1FA1/LuQ/xfnBGnsCkdDPB
	 935cIMUwk5/lXP5eAeeWqYKTVvNn1mhbz1VVYB626iQFNNvHA8wFJ/QKkywCv2BfjmChv
	 dJCPbbScb3IlxaTg1WgIHcINs6jfjbRnRjuwzSeZmp6xokV+l/b3lk5+Ts70K7Rxp8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657539;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/qIbEHBU3A5mgTLKKJ5f1R4lY2a7WCGnI5Jwuqb8cbM=;
	b=TSx8H8K6iFNj9/ytOT5/xz4qYb+NLoFHl2k+U+MXlwu18+g9tzGTcDJm/X4kiFwC3hhS
	 KBTUye18RODmcpAd+t+fQ+wBdZjSUVh8dAdFxmtFiXMlhaTzbRay0j0iZ1ZbvgvG7ZpY7
	 nU+3l/KFqzOw5DBFqrvO5qvJwN6DffAG59lDuVC61O1TF028LoDixniRBlgSTbN66f2NW
	 B2X9P0POGiRS4lGN6q5ag2YnXSehRjv/459GYawPTx91Pt6GHaekAEaliSR+REEEoywEe
	 t13q9RWBRshgUMJjzPODMt1n7LIcYuz5oly2j0ALR7GD/ik+7UNpOTHjylLhuL3RVDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqm9T1NK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hSSe/Zy/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ADD4606A33B
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 15:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ADD4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqm9T1NK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hSSe/Zy/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FV3TC2089773
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 15:32:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/qIbEHBU3A5mgTLKKJ5f1R4lY2a7WCGnI5Jwuqb8cbM=; b=oqm9T1NKuH55j3/x
	T5rk6dCdPywNt9F0uHqGzOj0LrbOQyKAmM0dqHdNbZICF+USvDyPWF8KRj2wREx8
	Dot4/Cm+y51BoeAM57gASeP1br/cZZIYEdlIL0xeuKOutLxxW5dwKfC9c7r0U9rR
	7ThnoAO/5hD2LrfrDL89UIMkCcnSmre2sxtwH15to9vSCBKMbTSDP/1g7mq2FN0t
	TMZY/hQ7WUBZmhO1bz+abN6lCtkiwKfopE0gBU11XCBnZTeaMMC9JTuMVUSRur+b
	FRNl0yl5CN+L8qQt4q2RKjNeL+9uimthd0Kox036MPkzspm2ENAgxM5h0RYQGhZy
	+8jhng==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vrkrw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 15:32:17 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844cb60so621335785a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 07:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657537; x=1797262337; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/qIbEHBU3A5mgTLKKJ5f1R4lY2a7WCGnI5Jwuqb8cbM=;
        b=hSSe/Zy/N0G5mfbPaTwpv4xuk3efOJSxdTy6X2x9YOntlNEyKl4N8geEebzZu3Wn7D
         MuqOaJrXBQzUVJ2fLhXjC7p8eU/HQHT1d36OO0XIPRIEai51ZiIc9PbFIRn5ocoI/ghs
         xKQkwCmBdg1ZCyNlWcsEzpsYQSf9dBnfMTkGfRslWgoGOjRO7S1LTOLLadW+QL54TSwW
         D88NDXFSuayB+1YMtIVUQiqy6sEsk4qvSDYqZA1V3l8mme2Lxur/i6ZVu3r8qfbfhZjP
         /dmFiI9Y5rPI+1gOZtOt4d6gMKua1NwkmGsvu+xu78ZMQtm0GDAGMtFEQW938qd+64Sn
         ApwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657537; x=1797262337;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/qIbEHBU3A5mgTLKKJ5f1R4lY2a7WCGnI5Jwuqb8cbM=;
        b=J0Jxf9vMzM9TCk9qvkLBOHewU96zxfiWYdlToxif1iBkmY/Ud+nvfZ8oxEymtZP83i
         MH2nhGBevcH1edLFUkGoe9a10PUFh5dMTP5ZXSF4dAgSFWxABH9UaMjgHhXs6cZQMXDL
         84vULkaKFUlP15p7lktqc3L4zpJ2l7uwGQB/1bclFU2Ogn2ErEYcTVOP5EwizAf9RgZy
         XlWELErbo8jE5SV9K4seYFip/9ryjq1N8YY/5J7t9I0us6+o14wnXYbcTu0SssnBm4HD
         HgTzN3wuIKdRN2PsTcBqus878KVSb6GOIQoe1xsA1C8uwCmFxyRdWTHwb1Zus3ts8M58
         FnMA==
X-Forwarded-Encrypted: i=1; AL+hErHL2rmFsEaJNDcO6qilsfZfQBsZS8Byjzj+7DVZkrctcdJp+E/mOWSkjlzuciDDowqRTmuSTjAVFjDEhuMX@vger.kernel.org
X-Gm-Message-State: APuU4Z80lZGQZD4ow6yU/00S3YZ/xJu4oTmhPZrTVS53CAOc0BofVw0j
	wsvmhs/Sl3KK75DOCNcUYW4tHXm+RmF217tS8dy1h4hEVL0fOu6BkbA9u9+ejxE+/3c3VwZUBf3
	e0T87j7ld0wL1MSFZccbokopnz9fQwkTnzNxL0tM0OAb+Z4lefUTfmYoNhxFPW3q/9knpVgSTfd
	YCfBo=
X-Gm-Gg: AZFdTZfZSnDWxs6FkUEK2iWu3DcnwCx8mCNll2ja1dY2i7WAFXE/OSiDkIBrjXHq1lj
	3zP48lKNhBDRWbC+moECs+eQt3MTGtUcTwGYeAhCmWpLabvmpMevnydp5/6F/yMUTndje6SEAf7
	7hzc8mKFSrZ/LQep9ZcQzsrMnSegp+NwEeEVHah+URXLf/rBJ+gBK2ht4GvCi0uqr0VmfsqC3dP
	SLrndBkJpWCVeWNAWSK8iOOH5QOJzobXfT0kFqnA2gSygcL/BtO41FYFCknEkkWg0rbD9d1bdK8
	JNoYrQKTZbfTWq8aSZdiLnJUxORseyQ4dzceVc8SNp90MST0v2mVEpLOhqM3ifvBwo3zrpZp2uy
	sndI75fAosaaqKbrsrai7RZ2DGDdBDEN6eQuPkwOChF3OljjGnFsUMplZHMJvk+0oqcfESAG41a
	elaTpAhzisWOc71IMBsExGVByINsJsoQ4eh341BWIh1AkGc2hGpWY/BRuKXaAK9zhL/diGG781n
	HPTQnXM3t3xB08xHzmS/grAT1ff
X-Received: by 2002:a05:620a:28d3:b0:949:ca77:6d7a with SMTP id af79cd13be357-94a72355a90mr2118563185a.41.1796657536530;
        Mon, 07 Dec 2026 07:32:16 -0800 (PST)
X-Received: by 2002:a05:620a:28d3:b0:949:ca77:6d7a with SMTP id af79cd13be357-94a72355a90mr2118554685a.41.1796657535880;
        Mon, 07 Dec 2026 07:32:15 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:44f0:75fc:4e29:8379])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm407962345e9.8.2026.12.07.07.32.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:14 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:32:09 +0100
Subject: [PATCH v7 7/7] i2c: qcom-cci: Build command words with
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
Message-Id: <20261207-cci-imp-v7-7-7a2f2752758f@oss.qualcomm.com>
References: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
In-Reply-To: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b16d181 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=aws9h2sAfGIhmysyGwIA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX1saleDF8q5bk
 Pfa4TX8vDsxhuuMl66yDBp/QuFlFjdtTmJoHsPUJ2u66R8ZFHbz8loQrBg2+WBRQTmnifVS6in5
 eN3x2Vd0UnlfOA7AGvsO6KVyUojgnpjxLubJis/jhuf0C8rH/MK6RqH1FH3jKZbfWtLFyk1Bg7/
 ZjAH/xnwe8Tlz1wAnrO8nvOLLSgJDOfs/4ULP3gxCWYxoVWBu0YlnRT9/HpqCS7Ipei5V7Vwijw
 dgspu67exalYZZzYPW04UQPeRhUvTBEZ+1EARYiVgjbQauyEs1QtxgpopdC2AMYlPd4OnBhXSFz
 AxWnsGlpoFcEqVrXmifDcy3FG4y1bUu04rMVaYq81SI2WgIfZzm2Ej2E4NSUz0Pv8jVbjTOw7VH
 eyKtVmSiO9R/T3/xmmuPzVcXxSQfR8/WQHWwrAOvOlwOD3Dk3hIlA8bQUVcuwIGSckiDy/1BWI9
 F3qSvEYibiVRoanOybg==
X-Proofpoint-GUID: eXYlXauThu4-h5OaCfbJ-YYNjspQQgQn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfXzC2rNGBablQg
 jO+iOF7Pb0tNgdaV5vNbnYyoLNs0YJuBeHZI3iCMw7SZGbmzwn2FXJhl4LeBaETlJpa8m8Fcpka
 tjayeDIiMB4a5miayOy0O91/xF7+AkE=
X-Proofpoint-ORIG-GUID: eXYlXauThu4-h5OaCfbJ-YYNjspQQgQn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070051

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
index 2139eec319dc9e223eb2989f5930ee496767e1c1..071d82c02bfe558c05166a261e3002ec5def1ffa 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -107,6 +107,11 @@
 /* Masters whose waiter the interrupt handler has to wake up */
 #define CCI_WAKEUP_MASTER(m)	BIT(m)
 
+#define CCI_I2C_CMD_OP		GENMASK(3, 0)
+#define CCI_I2C_PARAM_ADDR	GENMASK(10, 4)
+#define CCI_I2C_WRITE_LEN	GENMASK(7, 4)
+#define CCI_I2C_READ_LEN	GENMASK(19, 4)
+
 #define CCI_I2C_SET_PARAM	1
 #define CCI_I2C_LOCK		6
 #define CCI_I2C_UNLOCK		7
@@ -612,7 +617,7 @@ static int cci_validate_queue(struct cci *cci, u8 master, u8 queue)
 	if (!val)
 		return 0;
 
-	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_REPORT) | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
 	return cci_run_queue(cci, master, queue);
@@ -645,10 +650,12 @@ static int cci_i2c_read(struct cci *cci, u16 master,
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
@@ -730,7 +737,8 @@ static void cci_i2c_load_write(void __iomem *loadq, u8 *buf, u16 len, bool burst
 {
 	u32 cmd[CCI_I2C_WRITE_WC] = { };
 
-	cmd[0] = CCI_I2C_WRITE | (burst ? CCI_I2C_WRITE_BURST : len) << 4;
+	cmd[0] = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_WRITE) |
+		 FIELD_PREP(CCI_I2C_WRITE_LEN, burst ? CCI_I2C_WRITE_BURST : len);
 	memcpy((u8 *)cmd + 1, buf, len);
 	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
 }
@@ -758,9 +766,10 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 		return ret;
 
 	if (burst)
-		writel(CCI_I2C_LOCK, loadq);
+		writel(FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_LOCK), loadq);
 
-	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_SET_PARAM) |
+	      FIELD_PREP(CCI_I2C_PARAM_ADDR, addr);
 	writel(val, loadq);
 
 	do {
@@ -772,9 +781,9 @@ static int cci_i2c_write(struct cci *cci, u16 master,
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

