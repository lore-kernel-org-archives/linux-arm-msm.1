Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379588;
	b=24mAd/P88o9UrZvVlGEru2r/TWXW7SvIOQw7CStv6mOWl5a8923UqMyj5/G/dIEs3lAV
	 2Q6dJSNDOU6gdoEe4Fmcd9cyPh6c7z8uNaslUw56LgPuaWK62YCkXPcV3GZ9+uNZZdD28
	 XxiRgO5J84pJfFiwCLJ/a4nopMvWSa+FX5v5qfpL8LYNnFsYVxVcFLU+/T8YmSgIuioc5
	 fKiK98BL+dQZZ1XiyycoqUb/hZEMYc0xgCGduUI8lkv0dIsKh+IEJPONX7opfO0JN42JL
	 RCMJHrPrbBXLtOoSradiP7PePX7p96c7o9FqTSKcVyrPFApENAL7PC5T6Z5Xb9w6GPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379588;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=o/4lqmwuGDYpoikrNpuj96kUDxw4rAsGw5KyfbM1Oss=;
	b=yQcO32WKc2boA67CFnKDnszOVJDJMECvSTbCulJu//sbqqo9qIHqXJOeaKA6cGuwTnBP
	 ZLous3dns592vmGjj/DQCkvADQNlCV9Ma11i68aWhEew9OKrbolv3XObYR0wd5eUnRg8b
	 sES9IiKAgd5zieG0to++6XdP9+pO4oR26duvb0VF3+t1z8RB/in24Pk5+jKeCdWG4SaJ5
	 jxvMuJ9Y5i9dsnEZCaDjSVPadFoAwGtdmmHGxBmPBvch5pOpqa4mq4Z+EbiA09KsL6fgC
	 mWosWumi/uzCNBw1l8iPG8SvI5i9K33MYszzcHaJ2irjR2iHIsSBCzvdiT1U70DEi8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mmBMZpF+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d0HCzCK1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27149606A332
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 10:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27149606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mmBMZpF+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d0HCzCK1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GHv6053042
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 10:19:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o/4lqmwuGDYpoikrNpuj96kUDxw4rAsGw5KyfbM1Oss=; b=mmBMZpF+0GFKkOpI
	7gM6szMjw7PkG1yUfSQE6dYehhckV26S4LYXZJ2UiA9JxQL5Yrjai5341lfPwAPZ
	TYM8leMmcywnmotLKUxV6F3ZOSytOEN7gKgIxrzBKXAlX31J/CFc7o15vHHljXPd
	7Ay4H5AUKlLl4arf3vO3Lm1qYzvYZhQkDgV4IZ215O3VGvHcwASzJ3J0QVs280Dq
	ttlvEt8fv9nOk7S71/i2OUSFce7gdZnL7mw0ngypXXo7IU4m3g9RcUHKsSVszme1
	RqPWjW4/4lG20HosPYVh5h5Qm+LuuWoklmd4BEroho8tYspcwVZnC9JVjIfmBA1p
	yMt3Vw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7prw6c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 10:19:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844cb60so140437285a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 02:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796379586; x=1796984386; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o/4lqmwuGDYpoikrNpuj96kUDxw4rAsGw5KyfbM1Oss=;
        b=d0HCzCK1LorMrf/knSEXZzH1YJHhU+7ezA9khMSO1Tszq93vlp6mmNhZYDI1/hQV57
         9cF5m43al1V1UrEZUPxqLNpZbTGWZj/TGi16GCUGqY/PsXCtzfYDodceukD9Xz1w5Nj3
         gbZyDSlYJjXangc0ut4lxf5tLc6iL+NsZcQpO2q+r908yxOSPx+CfChH952CKP7ZJv5U
         MVGmIBIT/DlsT05DTU8VrvQiKRsLN0Ud5poAuu0lply1b3FQ6vvbjQ1kLJXzvfXd3qph
         fry9/XYAkDjq767oiPgN14R2MYA5aRqaZvffc7ItZaOq4k1o5yuu53RaxoIaR/JtAmt2
         R71A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379586; x=1796984386;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o/4lqmwuGDYpoikrNpuj96kUDxw4rAsGw5KyfbM1Oss=;
        b=KWfG4ijPCoZICtYBVqc6WNq5g+hiw7fDyaiNX8IKVicLbC+tF39mYwpEWdLE4To1Qb
         4OGZY0m3l09lYCEm9/9P4Ucp91AgwkzXZAqPsBZMWZ8pk32kZmgNChCY7TiyjUNu133S
         cDLYRElW4EpCFqOZupZYxcjgnaDzD9Eh26bj8uPoJ5+XK8BACYGGarBy6b07NUrmAT7M
         annjuBszgwi+qu/FDJs53mlf/a7S1oNkY7R3hytSIH4Ne8L1XJzHH+xKmgujJrIHAAOA
         VAXnjHktsx1xkfVwPH1qftwIRy66617PSkzIQ+NIkSiWMZclAeW+UOtbSOVtj/LkZwtK
         u/kg==
X-Forwarded-Encrypted: i=1; AL+hErFI8En1U3mBxnHdBCuS+eyyY9Dhg1dWi/cJVbrhsEXAYXoyW6Erat9uyjmYcdBX2Hz+9g8yjCDpPcaA1jhc@vger.kernel.org
X-Gm-Message-State: APuU4Z/NqFosv23LjhvubGKNoNLB5d1lwhSazzx215eYINPutLqm9bnV
	s5YUGhi8FXivnEZZWTiDEU2IYRq6bF+6QwcRsQOAxuKXW/l1mFEwbSzTzFt/F7SVWfQNsDbdNMW
	3nGsBlGEJ/cq62lZe7VB8Bxbt1tzUfczux6AN0DLgj8AKwJSvH/t8Yh51lbKq/zYc79KC
X-Gm-Gg: AZFdTZc5RiZGpEsCpBqFsUvRal7wXHtLwO3m9SQqvlirAvVWExLJNzi8YhkCdCZNI6F
	6SjYhDqujmzk3vP4Of8JcSRUSBSAv2uz1/hXOM6bLsxZ+okpcgjsjnKiqiC5EsikEHGhUtTwt5U
	lRKOK6i5cHdMIyxUJjx35iCn8q1rFivI+90lKf+L6E52JoOQa9aCHoIVgWXNRPZZbqpb2mXR47Z
	U3oauF1zjvQAHgO4218m0ZpDzNPripYmElx6bdjez3M0k4A2wdvcQ93BIoupmZ1swSJ0iju95DM
	Ji7hXuJkgooCSkwlAUqIZMRFvnVCF/nnJKjOgckQNL2Z6UEm19KwkM1pC8VDsnr4QzVwiWnn7Lp
	J+ujkrGf8ef/oEvS1ELWYI1ha3XpgZJ/NTki7p+Vbk3Z38XBbjLx/4WU7rXk5o3XnCZMJlchEmW
	YEVW3RtT5MfUVwCSaZ8IlwevJ2XvQe81nqLqBYta1F9T0PHQQaSsYxqhcZ8ZuhWTyWyIOHHMn56
	XUCiZ+iTGeIzKHa4+Y7uG6ThC1B
X-Received: by 2002:a05:620a:1721:b0:949:6f45:8244 with SMTP id af79cd13be357-94a72353fbbmr761869885a.40.1796379586350;
        Fri, 04 Dec 2026 02:19:46 -0800 (PST)
X-Received: by 2002:a05:620a:1721:b0:949:6f45:8244 with SMTP id af79cd13be357-94a72353fbbmr761868185a.40.1796379585851;
        Fri, 04 Dec 2026 02:19:45 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm48049005e9.8.2026.12.04.02.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:19:45 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:19:41 +0100
Subject: [PATCH v6 2/7] i2c: qcom-cci: Handle and report queue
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
Message-Id: <20261204-cci-imp-v6-2-bed67559c66a@oss.qualcomm.com>
References: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
In-Reply-To: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX+cfCHcklUezU
 RCwjvVDWBp14duozUgED9VZJTBOoZ0o+wiEh4SebkQEPB1Ks/eAXDViG7EfDfa9uBHcLBWAfISc
 D4djQDpvbHuyYcNUFlXPd6NKsA0PQWpJZ/KRIRbFt2lk9zp7frwb9XRKfFdCzKtVY9UWiA1SvQ4
 uBc96A18dkbz+HEvV1M1q6W28JtlfnEbnh8el2j9gaHSGY5JQBNZ0q/mVKF3wxTNfGGHdnYeDtE
 HDIrFrjTOS9DALu6vugmldAcHwUfc/FzjOYad1DnWbL/fOF00PsKX3vA73TmDFPsFKD22ZIWc5g
 hEkcA297rLU19xgzIcFLWxIMnRd6p1Uv5gZgu6S06pRoUzM3zykaehz1tnpXlSAHyWdPuT+Gr89
 gt8rvEy0skcKn8X0isyUNfFZOltKQVKo9RNhxJ2HrCDaAMqxIEtPMdiLkRyTRuSwRXHVVU2jytN
 FSZjB+KmSnKrrtvo6gw==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b1293c3 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=L19FZshse16xndK5FkAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX1/oIX49m3utC
 /Z1M4IYTEHBmfYKMvBN9eVntJrCrwFUqltmLhhS18F5eSdVpNZz4zkGyFCO3pEcom3u5Hwo20EA
 0lsbwgdsJm6JkRGCq/RRkOhCIQO1XoI=
X-Proofpoint-ORIG-GUID: xiQrMtUMFHv8atNSIRy0oFSe-SSXUYgV
X-Proofpoint-GUID: xiQrMtUMFHv8atNSIRy0oFSe-SSXUYgV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040040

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
index 991744ab5ae766f8a311979c2dee07698c3f6451..f138ddb91e4d9e8f863865e7ad551e8e3c45d1b0 100644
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

