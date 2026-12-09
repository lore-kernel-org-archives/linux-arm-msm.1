Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828006;
	b=Z8GBe0qtqQE+qu6xzzTBs7ZW6/27W+yrvr4VunNz2eGx0iUXhOA7jSy2cKwGWPj7MfE4
	 0v3SLr/UkZMkuWVgwe4kYla91zsOKBP5UgDG/yYE/gFIXuAb6/chpAQZ4+8xE7u+/Or5B
	 9p5sYlIZRM2gbU224RlwbyTs1oyEbDWsO5MyFbC0TGOIM9DhO/Rm+K09xbMSppW820JGL
	 JJvidlAwoB9veq+RFhgNYB2mzsd5hLq5uAmm1T2C7FXPR0KDmbGZ79rdxEpwiaQMwLYi4
	 GlPTCD1AA1ZfuItY3iqL2sfqdCucC0VJUHvvQfSevqmbWTsglTvQoc2+u76JjmKQFvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828006;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=;
	b=GFGr+weKlDtegUKeP3AG81RLrXIQ2yqbg3YWpGupsKr25bBN3MDaO0XciKALpBA4dR8p
	 a2qWIqn8TZiAjzH/IYNQU+s2hL+zZenaLINSNlJvfafAHZ+FIwx0+/39XC4c6LV4fvXRS
	 kycW1JbuN2Fuo22byWsAY3HO3mfkPQ2P1I95FmBLm7OfJJsbbRFbVvWnUAtXkogVhRqUC
	 AYNuqQMxc7qlLdaUKfQtBtQ4vdFHp6rMMEjSVeWBhb8IcSjqc+2WIjpnL7EyuyO8lCxte
	 Auhn6Nsv0AKISrC4xrybW6qB+uFDYFGyCYAxVacuVxxVscX5pNfUNQR8+zIyV5jhHiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gR8aTmNC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QlqTHBEA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3757760A2635
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3757760A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gR8aTmNC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QlqTHBEA
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASmqY3088619
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:53:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=; b=gR8aTmNCgg2+iiPc
	IpvStBp7olvFwXcA0b/l1P6wFMLX2ROxUdwyN2EvPYFEegmhLYZOE1sizjSUpeSd
	kyS+GlVOsZpl9CvjK2LrMQJRaA8FliZGEZ1v8zHdEZnRqh+c9eNwKD1l/bbhplPe
	kwEOyYXlfidN083mQ9ZTgLtWDJqQJUC8SONpbnBJU/vZtw1F3iMGD8C2vc3mbXmH
	+Zt39oWCCxrpffvyI89CTDmyTx0Spm+jkSnodjS688b/BPfbimkv67cSH2UN/2QK
	/HHGPMMcy0FUKV+OA3NeSuvc5hYPORpvj+Lu8i6M/clj8U2CPnatekm+FWRy4X2E
	ZDFTuA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173t49d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:53:25 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d53d0bd3dso16237731cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828005; x=1797432805; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=;
        b=QlqTHBEAYTNatzN0R+KX9G76+paFj8xehWPUNzoktSbLRPNI3FYYMtBGGQh1Np/v7O
         t2iTr0KhAPzUU0WJfKv6gLJcJx8YV7Cm1F6/9Ms3STdEG1IW70svmpkp0jzpDPLtKDQX
         9zx19BkYjpD58bL9bcMgqRbU1FAdrV/jitOfjd14nAS8DKnHBJ0qojfOAjOFPWa1WRiF
         PrS72I7IcpwiImcmRqYMXJ4D+JYd7jxwkbr7gDy2IjkKo7GNAIay3znDTAtmBuhIzKCa
         HnS0B60ljKGSjKLeEb7dpR4JqD0XaLDDPoqa2ci9yrv5PU65b/2j/uDRM+4CLKFxFhSZ
         FqRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828005; x=1797432805;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=;
        b=iE+6jl0+k9IGUVc6QmHnYO/enk/bFV0rIwRdRSJiBkI52Dt83GXvRGlyIa9Sgsd3um
         gYwwRLC0aB/ACCf88MFi9S27WSi/nyAwmtygkmZSEKYjtbmag5Byw31G5L6lH8ymtHI3
         ePdWzFwtb+lN2l/wzOG+NB/kE2SVn5CQg/8iIpGi/cBAtLjZqV0i93aVGd5WUV49koMr
         ue05ccDYZ3FfMZ2Ut/cMjL7+aI1AwBvqSxWNsN0VHJMYi1YXdsyIomnKahPx/+LGOQye
         TTJPnUlFi3YHeN0p+C+mHS1j9kQcV1DGDJsxYKobMDuK4NC3CDzdS7Y0xGvRTn0t7/05
         ispw==
X-Forwarded-Encrypted: i=1; AL+hErEGj8H/crcdh7tMdN2mqjAMDkRlCioVfxQ0t5iHn+LxAXrqcGW+Eh1Wpcl81G4gmKUfkW9gprWng7GI8zsG@vger.kernel.org
X-Gm-Message-State: APuU4Z8YOVq9Uo+ze1BSxf+lsFuQ4bS8duh+lmY8Gutvakz8PEwpg4pe
	eZryVHuxUEbMuSMO1UzRyj2k0lkoYbKVM8ZFa3JTWrs5HDVjP3/lRjLXTt773oqr3leeUxpZgQb
	CnHUaPaEGUnZZpylO/ipbyKnDQRoHBiap0cKR8c9I2wd7z5XMkTApTbWbt3dnuzjSAqMe
X-Gm-Gg: AZFdTZdb4rCibKsa+uFe1GPRSiT7E62QCZnwtJHPINXijZHct9+O/5PJonzeg0YLHqM
	rahtVZ5wLM+XSnRX5JO+pJWA0xqYkfikFFyQ9D/tfVABIG21pF54MBxNgcWf1jP4F6lUWTmh1ms
	2MLcnHvKPyCYCPSmIqilRuWorXaO3YROFcZ+6GzoCxXY+92HOQT1KCDPORInrmUWQ6ZXdJvEGyb
	I1mgmw8tvjoEudvXE+o2vd4KOt+cjTDliEpMB5zT1cr0V6IDLja1pWxR6xJ4mGrDqRk3U+Kvod/
	SggCH2wmKQ20EOLXMUjMtEqiz1oUxH3TBqH1nqdkcABFOl4SiwqKm24b7WcCDSxZUOx4R/tQ4DB
	ntLyzQJnphE4dXDoaLUpC4We5Kx20nrYO48u5cPU8tuvTgIy/vkN8eIt0f3NvHhnTirms2edNxu
	v/hZhMnS30X2HTSoJ0ULJJlEIAgXIopoYDo5H/c6GP8S3ozqHj8YtZE4J2l0xZWjU+5/h1msRgV
	HP1zQ0xOd8vxiVVASZ6MgXjeoXs
X-Received: by 2002:a05:622b:190:b0:55e:6ee6:d0b8 with SMTP id d75a77b69052e-55e6ee6da5bmr50845861cf.25.1796828004388;
        Wed, 09 Dec 2026 06:53:24 -0800 (PST)
X-Received: by 2002:a05:622b:190:b0:55e:6ee6:d0b8 with SMTP id d75a77b69052e-55e6ee6da5bmr50845391cf.25.1796828003799;
        Wed, 09 Dec 2026 06:53:23 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm39616375e9.15.2026.12.09.06.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:22 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 15:53:17 +0100
Subject: [PATCH v8 3/8] i2c: qcom-cci: Handle and report queue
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
Message-Id: <20261209-cci-imp-v8-3-4f8457a4e6d3@oss.qualcomm.com>
References: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
In-Reply-To: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: lZQ4nKPohBAkKQsSktaBxk3ZXrUuJI8H
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b196b65 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=evMMxQzpuMoYWPS4nqgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX52Zn+x3LVeZZ
 6EKOtSUfrsAnDkfYsLRajL5BgWz9qh8LJGp+CeukxZhTgz++4XuxguiNdO2ntdqBq5KGsBGIwI6
 joQWfg+9MPvMxJBwVejhihsrKUYjyzU=
X-Proofpoint-ORIG-GUID: lZQ4nKPohBAkKQsSktaBxk3ZXrUuJI8H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXwZgtOS2PLOjY
 FZGc60dLNH2CmyxkZeSsuW5I5d7p0Xmr+pTysbAKbWGJpt3COeDbFlpI8o7GbPfrYSTHTKuB2Af
 QvFT0XEQuIjaJofqUftZ8vMgNRbE2tLixFxQ9HtN2Wqx9X3olZhoOEBPnK/aoXnyesrUQlJ87OZ
 qj0kjd8kQMEHGQyfb4OQ3bqCu8+hRtttOxKF7VW58glWzMDQGUd8GGu/U/BwqlkvvGAPkJ8YC0T
 9/+3gj+eXDV6B8/h1UMoCv4cH3auhlr7kz/IqZRQqm849IXPAOhL6CTuCia9N1bwwsujo9jOOHX
 VZ1p5wsxTePBviImwIQhw6ohlz5DVkeGc7nD+F7BvH6z1In/DPpCC03QLhXmWdoIh7suUKP7Weu
 i1AnuDxrfELnbfrln3YTkowzGD3FRAozGS9Ynts4CeTzUeNRuYT6iMGSzQjj7OaEx6XTf/sgKRA
 f0Ot7nm50eZZlsiQqXA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090056

CCI_IRQ_STATUS_0_I2C_Mx_ERROR aggregates the per-queue overflow and
underflow bits together with NACK_ERR. Only NACK_ERR was decoded, the
remaining bits were reported as a generic -EIO and halted the queue,
with no way to tell a FIFO overflow from an underflow in the logs.

Decode the individual overflow/underflow bits for each queue and
report them with dev_warn_ratelimited() as such errors are not
expected in normal operation.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index fa328143459f1b80678001e06f6b6d6239877581..75d8c0dc2f4136127a32a9cb73bda8cdf7dc9cc5 100644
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
@@ -196,6 +204,15 @@ static irqreturn_t cci_isr(int irq, void *dev)
 		else
 			cci->master[0].status = -EIO;
 
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 underflow\n");
+
 		writel(CCI_HALT_REQ_I2C_M0_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
 	}
@@ -207,6 +224,15 @@ static irqreturn_t cci_isr(int irq, void *dev)
 		else
 			cci->master[1].status = -EIO;
 
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 underflow\n");
+
 		writel(CCI_HALT_REQ_I2C_M1_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
 	}

-- 
2.34.1

