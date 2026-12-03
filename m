Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281178;
	b=seFXfBNfFsSGa7bpPEB/P/G2SHC6jQit1dk8iiTHAiu5ChA/JKq9WCwta2Q6N3YQl8Uf
	 omJtYSAtgKujptdwg0Drla9toOZ0CtULdENZSIt048M9bXiC0s88WmpuHu9tedtvrGm8X
	 CqBJG3WXXRpncYrWM7YRaRidLcGjG4gMv/EiAyCLi+o17XFWdvQNXYBiLCtJgHjtZpJ23
	 iuN4XalW17WqrnoT2kQ+d6zLxmnJiC1g+uFAgDQudAw/GuQawhuF54xz0RG2nTHFkaZ52
	 5ZSWJnog9DPfBxCPEB0B8VDxkkdBldM9ghnpzavTbG0L+f6FK/YMgzROQTZIJAtmrMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=02SMHsXJ4UuT7avTFECAsB9Bt7kJ2KPtaRE7mLP2JRI=;
	b=q/SvrWuB+AiOhETRPgnBMSm8Sdgc2zavJF9gXPIU2UHFFYrrUZtzzVutkYp4iXoht0XS
	 57wDbaUxoksjdwOkctuYld/6YYCiadyaxj5sZuGnxU5fg7QKdZhJdlUrHkxuRDfJ86CcS
	 MNf0ZKX4dl4HEjueo+AAVR0CGCzw909F5uWKQkD+jw1LI46tmSwTecoAImohyuKrSudoZ
	 Uc7HRNoP3nLnzm1+9UzZAmX0V8z2xZ7HWqKUb0trGTm6kJRxR+Ad+shoZHdZtmigRAnb/
	 RqFo4lzvAWDz8adBkBLAiUGCGyjxLETFky6KhU2ttLdupFb4PATgw2YIVDR9l1lUFCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KQBD92Qd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bA0Xitus;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164E6606A330
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 06:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 164E6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KQBD92Qd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bA0Xitus
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36juH42837697
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 06:59:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	02SMHsXJ4UuT7avTFECAsB9Bt7kJ2KPtaRE7mLP2JRI=; b=KQBD92Qd8cpU6WX5
	Pysu7NOFg4rlIfsWlEgwpYeovKGo1gamP4DX9AXDyWRmqMEy+EkQI9fV30M5CtmF
	/y8sOrRZvbgYsjtI/3I1pIGKtRNgvosv42DxN6LHyrTGtBWwJZ2LUUTymVziotZz
	PFqUVG841uO6OdSe5MleG5ybIRRvpYhnrv6DrFDBZ0XyrCcwagRFv3iaGsDSzMXm
	e3YDe3ljTA9wwlamqFmAAD+re4O+yZYMB9jhGNw9JBHEaxhqA2I/7EsCIO4yH6Tx
	KFL9SlE9om4WJhIryGUdUP9GA1izHxf6PoGdp9OklZZzcczVl8pC32weDeGJ2fd2
	yvuzSA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y78emp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:59:36 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so11721358a91.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 22:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796281176; x=1796885976; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02SMHsXJ4UuT7avTFECAsB9Bt7kJ2KPtaRE7mLP2JRI=;
        b=bA0XitusfXFbl43wzk+G4bszsXt2xCA5I/npY7sOW4WSv6YV4GNwjLOAUWDu8aman/
         ZI6gj66JPLYpZut3RXCdJg5Ocr5M2F3ofUjez3IB2mAmnzwa4v44RpN+Imp5g7njo+th
         AA/3kUEFKmG9V3LarwX7m3O5FkaI9FvJ2kK8aNo46MbbGZw2hpCC+AqciO6C9sRf1nrx
         FAHcKa/Naw7QcOhhtrNv2DGXaU1upDQY/rD1H7TH4ZNDxlxOVj+fLpynwem8RSVEjcGq
         Kta4SYDtA0b/5WbWe+cJf4eWZts3zWJe2cGvI3o8FIxQvR8Pe/lsda9/R5q/OQz4RDCP
         cZWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281176; x=1796885976;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=02SMHsXJ4UuT7avTFECAsB9Bt7kJ2KPtaRE7mLP2JRI=;
        b=Ft7zzAT0w4nJR6td1/PValVF00tMXiiaq71NuMebpnS15uHYwMcNb8Wpj0DPSrEIMb
         G+eJyjS5uE9Pk/43Z3mbezY921uZUTmqhYZ2Tts6SDmOlv0Ry332+4ylRRR2bafHwhIc
         l21VBliJF6dJRDU9+xatkasWY8Jj+ox0KRa5W62xUQr8BfWeYIHp8j5f17hw4Ggjwa1L
         U+t81itnkPERmbhVue9MXQjFLNjb0M6lBPkoMc5DPWlLHvEXhcgvqttUU4/uS+7KZBTT
         2pG1d3jqJXPlCkoStuxk+FVYac8TD2YdES47L3XJnL+TSIRcNYuCttTlI76e0w2AiIOW
         6EDw==
X-Forwarded-Encrypted: i=1; AL+hErH+qPNKGY8Ub+vZgSNnaLpy1DFnkaOks37sxZ8OB2un5A+62BWGbI23TUHFrF8KsRXJq19Du4SUr2/RsmaA@vger.kernel.org
X-Gm-Message-State: APuU4Z8fVPyaI2+PzcwqI2GKVZcGnUWhQ4bSyZhDyJcs22k1QhxyqV7I
	ehJBuXc/SAV++pNvSquutoZ7gyPQFDC4S3zr6yI51WRGoyXN2hCJKXP0FtraSzDm5k72uTWNWeW
	WnKDWqw6wIYemjBOxHaA3Aix0tY0li6+KZ0PZz6DXy9wbwJZOLpDRh871ZTpUSGTVUAvt
X-Gm-Gg: AZFdTZeZqjGkJiMpPvO4d3SfSUQJuNSVykZUZem1A6E0aKrKICxO2RezdlfB2mVmh+t
	o08JdI7tRemXjEFAv9Umf/jHGq89NSpz+G7GI+MnZihbgRZqUy6wups/JCcK3jJBS4cy7cR/xYR
	SJaR9FUCPJoi7Sc1YaaBnV+YDhexVyvabCr+6FUN+11oh5U5PMndBxjOpSoZSgiA8cA1al7imt1
	agx3YVUCBG5vW89lZQPjN5qs9rk2bum+jO/MRiQqR2o+MY4rEqXGsVz1jTIagFjp/Ejw+P/T/2i
	goETNMbCajOqKqaoornZ7iQHibH1foBnfzGQrEqK37jlklGu9LimaZjhud498fMdZMfrvzJcKkQ
	JGWkCGnAnK3ianPnjc4FbAgR2ZAPzkLtmpi9wteKyDX/RUvp53kQdTeuhLiHGMuDanU56WlFAm5
	QQ27zhajE=
X-Received: by 2002:a17:90b:586e:b0:3b5:7edc:2f7b with SMTP id 98e67ed59e1d1-3b57edc307bmr12327185a91.45.1796281175721;
        Wed, 02 Dec 2026 22:59:35 -0800 (PST)
X-Received: by 2002:a17:90b:586e:b0:3b5:7edc:2f7b with SMTP id 98e67ed59e1d1-3b57edc307bmr12327157a91.45.1796281175207;
        Wed, 02 Dec 2026 22:59:35 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm2886842a91.7.2026.12.02.22.59.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:59:34 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 12:29:06 +0530
Subject: [PATCH v4 2/3] media: qcom: iris: Fix IRQ disable depth imbalance
 on watchdog interrupt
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
Message-Id: <20261203-fix-disable-irq-safely-v4-2-2774a9e036b2@oss.qualcomm.com>
References: <20261203-fix-disable-irq-safely-v4-0-2774a9e036b2@oss.qualcomm.com>
In-Reply-To: <20261203-fix-disable-irq-safely-v4-0-2774a9e036b2@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, stable@vger.kernel.org,
        Wangao Wang <wangao.wang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796281159; l=6024;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=3Qp+RmeT7HuPd39v82BlhYTfCXYut14MTiraX2nTiYs=;
 b=+ELiImvpJZRPp8VWoBhjXNA6clHXJZA+qDN79HmB+4fvTjHe/kQwKxjpy82jd/zzoMSNnxM7i
 y+cLZq05VjyAaBRBb3KsYOHlLKxMaNPb4N7lyLU8CDlC0/zyo4ryqHU
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX1McJRAfBCjYQ
 UkAC6DvM9PQeUj8ZqZpFiVmy3g7b6QxU5YcDorBfydHOjfqeDkMzw9VY2COn/Ta66InjlJBmnkV
 DAbR1KdxA5BN7vHDa4kgjR17RplnNOWmjy5AJlBSZqE52xWJD5YYPyMwkSuJ5X0gx+K+K4jKcxY
 KDXZmSVcMyl0BJuxsIt7CEc/dLXB4I9LiBtKM9ltdeL5tnJzoac10ujR6P5n6U7PMHNFG9h5AnO
 S0cBX1wu6P5X6TqIIvqumAlZKWmTXkDtf+zrOGyoKKatn7aXvezhzysVISI+IvKd1sgbXomhaVF
 ZQZFEsYrDag5iugSvleR2legYpc3/FL3T6ujlvqhu/ma47I9XfIvfje/pMd/WccDs+Hg4EO0f7q
 jOb1m9OyrqImW7ovEor7dQjMxSTb0IeyKF7d5oGOLne6lUcERGMPBldQpwZ6jQeNmXpHeK19/ju
 TU3nakwSOLflYwgDlzw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfXzutaxSP+B4Hp
 YMnaaSo2NuENIFqkKeMrvJVD+zP5oBlw1W4tYIKci/15bAOnQnhw1p5fFabM8VCAfK4CMNvLccs
 JB+UnK+dvobBNYyt9FP/4dv0UP/5n+U=
X-Proofpoint-ORIG-GUID: kB6ug80HFvMA7xVvtytFwr2_amZXFiqT
X-Proofpoint-GUID: kB6ug80HFvMA7xVvtytFwr2_amZXFiqT
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b111358 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=iPBTl0qi3TRRIXdJ6hQA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030027

Currently, the hard IRQ handler disables the IRQ for every interrupt
to keep the level triggered IRQ from firing again until the threaded
handler clears its source. The threaded handler then re-enables it for
non-watchdog interrupts. Instead of doing this manually, IRQF_ONESHOT
can be used, which keeps the IRQ masked until the threaded handler
completes.

If power-off runs after the hard handler disables the IRQ but before
the threaded handler updates core->intr_status, and the stale status
indicates a non-watchdog interrupt, power-off disables the IRQ again.
The watchdog handler does not re-enable the IRQ, so the two disables
are not balanced by the single enable in power-on.

Request the IRQ with IRQF_ONESHOT and remove the hard IRQ handler.
The watchdog interrupt stays asserted until the VPU is reset, so mask
it in the wrapper interrupt mask register when it fires to prevent
repeated triggering. The next power-on unmasks it again when it
initializes the interrupts. Power-off disables the IRQ once and
power-on enables it once.

Fixes: bb8a95aa038e ("media: iris: implement power management")
Cc: stable@vger.kernel.org
Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Tested-by: Wangao Wang <wangao.wang@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_common.c | 12 ++----------
 drivers/media/platform/qcom/iris/iris_hfi_common.h |  1 -
 drivers/media/platform/qcom/iris/iris_probe.c      |  5 +++--
 drivers/media/platform/qcom/iris/iris_vpu_common.c | 13 +++++++++++--
 drivers/media/platform/qcom/iris/iris_vpu_common.h |  1 +
 5 files changed, 17 insertions(+), 15 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
index dad906d03fdc..ed8d6e0368b4 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
@@ -90,13 +90,6 @@ int iris_hfi_core_init(struct iris_core *core)
 	return hfi_ops->sys_interframe_powercollapse(core);
 }
 
-irqreturn_t iris_hfi_isr(int irq, void *data)
-{
-	disable_irq_nosync(irq);
-
-	return IRQ_WAKE_THREAD;
-}
-
 irqreturn_t iris_hfi_isr_handler(int irq, void *data)
 {
 	struct iris_core *core = data;
@@ -107,14 +100,13 @@ irqreturn_t iris_hfi_isr_handler(int irq, void *data)
 	mutex_lock(&core->lock);
 	pm_runtime_mark_last_busy(core->dev);
 	iris_vpu_clear_interrupt(core);
+	if (iris_vpu_watchdog(core, core->intr_status))
+		iris_vpu_mask_watchdog_interrupt(core);
 	mutex_unlock(&core->lock);
 
 	if (core->hfi_sys_ops)
 		core->hfi_sys_ops->sys_hfi_response_handler(core);
 
-	if (!iris_vpu_watchdog(core, core->intr_status))
-		enable_irq(irq);
-
 	return IRQ_HANDLED;
 }
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.h b/drivers/media/platform/qcom/iris/iris_hfi_common.h
index 16099f9a25b6..366c9b81675c 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.h
@@ -157,7 +157,6 @@ int iris_hfi_core_init(struct iris_core *core);
 int iris_hfi_pm_suspend(struct iris_core *core);
 int iris_hfi_pm_resume(struct iris_core *core);
 
-irqreturn_t iris_hfi_isr(int irq, void *data);
 irqreturn_t iris_hfi_isr_handler(int irq, void *data);
 
 #endif
diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 343e44c6b9c4..cecd2282e29c 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -311,9 +311,10 @@ static int iris_probe(struct platform_device *pdev)
 	if (IS_ERR(core->ubwc_cfg))
 		return PTR_ERR(core->ubwc_cfg);
 
-	ret = devm_request_threaded_irq(core->dev, core->irq, iris_hfi_isr,
+	ret = devm_request_threaded_irq(core->dev, core->irq, NULL,
 					iris_hfi_isr_handler,
-					IRQF_TRIGGER_HIGH | IRQF_NO_AUTOEN,
+					IRQF_TRIGGER_HIGH | IRQF_NO_AUTOEN |
+					IRQF_ONESHOT,
 					"iris", core);
 	if (ret)
 		return ret;
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c b/drivers/media/platform/qcom/iris/iris_vpu_common.c
index 1e183fc4e58c..a1bab1fb236a 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
@@ -135,6 +135,16 @@ int iris_vpu_watchdog(struct iris_core *core, u32 intr_status)
 	return 0;
 }
 
+void iris_vpu_mask_watchdog_interrupt(struct iris_core *core)
+{
+	u32 wd_intr_mask = core->iris_platform_data->wd_intr_mask;
+	u32 mask_val;
+
+	mask_val = readl(core->reg_base + WRAPPER_INTR_MASK);
+	mask_val |= wd_intr_mask;
+	writel(mask_val, core->reg_base + WRAPPER_INTR_MASK);
+}
+
 int iris_vpu_prepare_pc(struct iris_core *core)
 {
 	u32 wfi_status, idle_status, pc_ready;
@@ -239,8 +249,7 @@ void iris_vpu_power_off(struct iris_core *core)
 	core->iris_platform_data->vpu_ops->power_off_controller(core);
 	iris_unset_icc_bw(core);
 
-	if (!iris_vpu_watchdog(core, core->intr_status))
-		disable_irq_nosync(core->irq);
+	disable_irq_nosync(core->irq);
 }
 
 int iris_vpu_power_on_controller(struct iris_core *core)
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.h b/drivers/media/platform/qcom/iris/iris_vpu_common.h
index a62b6184bde7..7ab77c786e35 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.h
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.h
@@ -32,6 +32,7 @@ int iris_vpu_boot_firmware(struct iris_core *core);
 void iris_vpu_raise_interrupt(struct iris_core *core);
 void iris_vpu_clear_interrupt(struct iris_core *core);
 int iris_vpu_watchdog(struct iris_core *core, u32 intr_status);
+void iris_vpu_mask_watchdog_interrupt(struct iris_core *core);
 int iris_vpu_prepare_pc(struct iris_core *core);
 int iris_vpu_power_on_controller(struct iris_core *core);
 int iris_vpu_power_on_hw(struct iris_core *core);

-- 
2.34.1

