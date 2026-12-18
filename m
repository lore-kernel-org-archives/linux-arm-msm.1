Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588678;
	b=bGX5YOpQwl+6h6YRUamBv026AOW8cux1qHOBZQiyC9+e1pPnqdm7OjHO8ozDeON6aofh
	 SYvs/uGfTZSiXY+8odfy6H4+iIF9WgNQkToLCosMHkURfUtVsGaG3zt6O3wDu0sxji11j
	 N9AnwuRyW96sSztJ5ZKXeO6YTaPZzeO+ECqEH3jtNL+BslJLdxtf6ZPFmwvmAWNvX/WFQ
	 y/A+6Bk2dEAow1pUnMReXiswPPVuqk2QitD8EV00feKfEpW/ZI+WWvOFavOruBmTyQIM2
	 JJMw00Kb8mczUVctv/JpSk2GNBELsSte9RiYvHmbimp5t+4jwuvJJ1GZNCA5NXL/kaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZjpevwZe+yMl938qMDsvaQKNKkWedz+lpc82WidB4Cw=;
	b=HE3G9AHVpgih1uE903m1/bkUzqFYc3GFM/cYz/S8YSDnC9spVGj3IPKfVAIxSbiXsOPm
	 RaLdSzFwg1U/Y6uIPcoiPmbCZKGvoqSPET4NLT8LZIXOYovSzxSFYc4einq+zIjZgck+u
	 W/JxuRsLyFJKCSBa9wl8NvIfJGEnqtQk7pzAKX+TUpbAaqWsqndRiWT6di91w8ZDuL++y
	 zv964HswpJqMQPfurfSaIjbCDwWRijBZQfA+rB+f7hfT2P+QhTOUWRx0qEV7yEQXNwI+3
	 EkAZvk1hk1rjRp14ZAYDDkWj///uqip6Mp3rUBR7Zn6ZrY6RRcs9S1tHqyJo8di+3eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="SXVE0c/o";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eZaeNbae;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07602606A69D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07602606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SXVE0c/o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eZaeNbae
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pv331844570
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZjpevwZe+yMl938qMDsvaQKNKkWedz+lpc82WidB4Cw=; b=SXVE0c/owrYLmpP4
	Z//5oh2GoqMeZnMZPzPJCH/iZR4rY/64u+HCysef2oJwlT3+vxHxHTK+PrAbsqeV
	gjj1eMsZmbsHzFtaXgS4vLOifa7/hRXR6kpfZPVqqWVXwX6Er8yfKMyNvcpdXTYc
	g7vq17ADuQS1wZ4rWVEI3Kdi0j21fAO4q9TIhjdn0f0ZS2CskZgKPDHHjHjeSKKe
	tri2aevFJpgwBHkFUCyJhxvjnEjulwnBB2mS0LjXiLdW1hf7pufnSTONNqFd7UBN
	IHmeDA3SDuoEjt024ekwu06w2/2Bc7vPEt+HRxW8aXFYwjW+M1ILCKWTWohSnlb8
	nePsXw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0xmk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:16 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d3232fso303807985a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588675; x=1798193475; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZjpevwZe+yMl938qMDsvaQKNKkWedz+lpc82WidB4Cw=;
        b=eZaeNbaeHjJwIGejMD2siWvVfIkBy7IhTzs9yQ6Fzu/mJ62Cortwk8/RVnwap6nfDV
         C/yoJlWieBOT6FqJ/clyI1PytVdeEjn87sdhNNWSaxmmrlw6pmgPwJcMSTbuVEawHnrg
         Gpg8J6yzeU3eFFFMGQV51P2BjrM61V1ytIWEZBuVzwmmUE39aXfD2JEJdDn6J4xKOJ+4
         nifKU0Me2Hlv5uVUWfymBNRvnb2+SP1LUK9Ageg5wTuOzOiruFsjGktUCVGxtmP9w36N
         Q5YoBuxWatzb4v4fmRSiReXHcxzNYHolbaYoKwyoz2oFW0RknERiEYp1PMnh69XqWQ4T
         GHSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588675; x=1798193475;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZjpevwZe+yMl938qMDsvaQKNKkWedz+lpc82WidB4Cw=;
        b=pBf3Rm4AQ89seZY00WZwKH1181b385HejS48aghlPkFqPjpADRuf3p519lCLpVhrOJ
         vt38g2j4afypf4SeKK+rhsjb2RmXZk/4RglNtva6oJcZaeynguWxEHFNzTMgGZ24rpFV
         OK1Vp3kwBLgmSUS6L3XdqB0YG41M3LmlpiufuO44sZd+WB76gOp0Nc5SajOEQte/4jH6
         P2dyMp+j3pk47PhUfnSd4+N6Du+ixPUYPdkWomix+lMrOkAvH2Br9cdnbFFyUnh3TbPA
         33//XUas7GfAAzsnpSvCY0+bg2J3qyGvRjejEEpff7YbxcWmIZ/IZg/Fo5b6x8AFtl6h
         xKiA==
X-Forwarded-Encrypted: i=1; AL+hErFvJwdOI2ssfzOTbNTlvJoNpVfJ/GqeCMAg6J+YUWZ/zcKl6zHOUFsYlln97yXbSatgP4NwHsRqsQ9nF+Fs@vger.kernel.org
X-Gm-Message-State: AB4q+uH/sF4nfrfwomko42WX+/eR4R0ASYHlHzUQUuYAh4B7PAwmsPUc
	Mmw6F19Y2GvVuNLmyh3J5O0K6Io1S2cv/oeRFvEBbRQRRjd2QkCcwu7N0RxiCdJCVefnXGHJdBx
	JApN36nSTy3N0i08RN2oeq6j48WkgFLqB9Km1hcEjjoPapOkzg0mKTEgVAV8N28SYlNyL
X-Gm-Gg: AZFdTZcUYrK+zWcNxbvVyaNMCOpWv6w5clHUlEAGEvGK1BMa1oXh4x35r3i2SRhZEJf
	k47wsgUkmYF41FFb5BeHDnlQIXo9S32GKaOkLB10xowFCpvJ8XTPVPGAOATyqV1l8AlSbeOut/5
	DB5VCibpi2UmdQiKM4jodiuOc2iZP66JvCGjx+L2uiULX7jd1fOXA72dmra5hL8h+MzRDUOBI32
	dy5qN6TIj0ocLdS8dYNbsyKYFwIPnBj9iWWc3m2/VOWb+PFUUlxFylxR/O9w1LZTpDiJ1LKZQk2
	LlmOcHNoujEh4BdLQkZ1lXD4sQV5EzZSK5cZM04yVluUjoBtdyp673rMDXMq79gISKv7VloJs8y
	kcvHhXJT8wFW7lLWMu9mQNsk1qS37AEYZetu4PorwZf71b9hmmD37BLhMjwiIE0mKR+tQz77Xpd
	PjvGOz3qkiUh/UuaIcdaBTZ4YROxiCMCeFQuGh436SXa0lHRpx7zzfw6940S6DzZ5u2TX3Owhuk
	nzQIMiTyGmWq9iZ7FsVfBaE1ssuyYf0PxD9n3k=
X-Received: by 2002:a05:620a:a181:10b0:949:6193:acc5 with SMTP id af79cd13be357-94f13945b43mr665329185a.74.1797588675258;
        Fri, 18 Dec 2026 02:11:15 -0800 (PST)
X-Received: by 2002:a05:620a:a181:10b0:949:6193:acc5 with SMTP id af79cd13be357-94f13945b43mr665325385a.74.1797588674645;
        Fri, 18 Dec 2026 02:11:14 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:13 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:09 +0100
Subject: [PATCH v10 6/9] i2c: qcom-cci: Detect capabilities from
 CCI_HW_VERSION at runtime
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
Message-Id: <20261218-cci-imp-v10-6-a84394fc76ee@oss.qualcomm.com>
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
X-Proofpoint-GUID: Vvu9kqcT3yrUnvWZykhT8fY9AY7IBJ2D
X-Proofpoint-ORIG-GUID: Vvu9kqcT3yrUnvWZykhT8fY9AY7IBJ2D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX+k4H2A9D5rhb
 gDuZoLyoZOFQ32ZrXg0THcV21rFgckewx/g46FzRp8cen5Kk6ylD01Zol4JKGhdeE4Y1UpDHBfo
 lTc1fAtqP3Ae4ifqV3dogEngZEcQehxhrCOG6WMvuLfiIA+2sH0M5dn8itFMjjELKgZvD+uj/Ol
 q97KOZFI4U7DUmXtNBBs1oilXmNuv2ICg1don3Uq5DTGZB/nFu34+KrfKVBPhO8woypmok/nVq2
 bZrQj0GoUCcsmA3i8EC/OyAA1PlJkDdzTxk/DLz1OMgXT60PndIGHe5pC45o7UedV1OA0zvNFby
 LRmP9pjn4IeC73ohZCGp+Txxb00Jk5wy13ukqpXUGq3tZRyU2IMaW7rYVLtdfCTKrTO/CDHf0wv
 YiAr6tKCkeTK6xqwG9lyFY0jdwHZTr5fhYKUzFa/qb38e3aX+D3RgunaN5duCTesspOzAa4TUID
 X1bbs3MUrabX27hhrsQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX7piBgglcZwfK
 mKPwfdbi9dzdfWlQJmd1VRvZq3PwVdDVBXXuR3Vd6ybQs45is6T0Qstg2Fjvgkcb1aZW7qrk2ac
 2ZXq2FGDTW3cVfTBXYzfmChpgifMi9s=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2506c4 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=lNH6V7c_2qqbs7OJHXcA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

In theory, every SoC integrating a CCI revision that differs from
an existing one should introduce a dedicated compatible string.
In practice, most CCI instances still fall back to the msm8996
compat (v1.4.0), one of the oldest supported versions. In order
to take advantage of capabilities introduced in later versions,
such as larger queues (v1.6.0) or threshold IRQ support (v1.7.0),
we need to properly distinguish the different variants.

Replace the static per-compatible cci_data definitions with a
version-sorted capability table keyed by (hw_major, hw_minor).
During probe, read CCI hardware revision register and select
the newest capability entry whose version is less than or equal
to the detected hardware revision. This allows revisions to
automatically inherit the closest supported capability set
without requiring additional compatible strings.

Several compatibles that currently fall back to the msm8996
configuration (e.g. sdm845, sm8250 and sm8450) will now resolve
to the corresponding capability tier, gaining access to their
larger queue sizes instead of the conservative msm8996 defaults.

- v1.2.x CCI increase I2C write payload + burst write support
- v1.6.x CCI has increased queue sizes (64,16) -> (128,32)
- v1.7.x CCI introduces threshold IRQs (leveraged later)
- v1.10.x CCI increase queue 0 size (128) -> (1024)

The number of masters is not a property of the CCI revision, so it
no longer belongs to the capability table: derive it from the master
nodes described in the device tree instead. Picking the core clock
rate now depends on that count and on the capability set, so it is
programmed once the hardware version has been read.

Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 165 ++++++++++++++++++++++++--------------
 1 file changed, 107 insertions(+), 58 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 95143175fe56eb6f6ad464ae88af06736ab80912..5d35c2edff2ab58bbe8d76809c04b3b0442d1ad0 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -2,6 +2,7 @@
 // Copyright (c) 2012-2016, The Linux Foundation. All rights reserved.
 // Copyright (c) 2017-2022 Linaro Limited.
 
+#include <linux/bitfield.h>
 #include <linux/clk.h>
 #include <linux/completion.h>
 #include <linux/i2c.h>
@@ -14,6 +15,10 @@
 #include <linux/pm_opp.h>
 
 #define CCI_HW_VERSION				0x0
+#define CCI_HW_VERSION_MAJOR_MASK		GENMASK(31, 28)
+#define CCI_HW_VERSION_MINOR_MASK		GENMASK(27, 16)
+#define CCI_HW_VERSION_STEP_MASK		GENMASK(15, 0)
+#define QCOM_CCI_VERSION(major, minor)		.hw_major = (major), .hw_minor = (minor)
 #define CCI_RESET_CMD				0x004
 #define CCI_RESET_CMD_MASK			0x0f73f3f7
 #define CCI_RESET_CMD_M0_MASK			0x000003f1
@@ -133,7 +138,8 @@ struct cci_master {
 };
 
 struct cci_data {
-	unsigned int num_masters;
+	u16 hw_major;
+	u16 hw_minor;
 	struct i2c_adapter_quirks quirks;
 	u16 queue_size[NUM_QUEUES];
 	/* Highest I2C mode supported by this variant. */
@@ -144,6 +150,7 @@ struct cci {
 	struct device *dev;
 	void __iomem *base;
 	unsigned int irq;
+	unsigned int num_masters;
 	const struct cci_data *data;
 	struct clk_bulk_data *clocks;
 	int nclocks;
@@ -245,7 +252,7 @@ static int cci_halt(struct cci *cci, u8 master_num)
 	struct cci_master *master;
 	u32 val;
 
-	if (master_num >= cci->data->num_masters) {
+	if (master_num >= cci->num_masters) {
 		dev_err(cci->dev, "Unsupported master idx (%u)\n", master_num);
 		return -EINVAL;
 	}
@@ -366,7 +373,7 @@ static int cci_init(struct cci *cci)
 
 	writel(val, cci->base + CCI_IRQ_MASK_0);
 
-	for (i = 0; i < cci->data->num_masters; i++) {
+	for (i = 0; i < cci->num_masters; i++) {
 		int mode = cci->master[i].mode;
 		const struct hw_params *hw;
 
@@ -616,7 +623,7 @@ static int cci_get_required_rate(struct cci *cci, unsigned long *rate)
 		if (clk_round_rate(cci->cci_clk, cci_clk_rates[ri]) != cci_clk_rates[ri])
 			continue;
 
-		for (int i = 0; i < cci->data->num_masters; i++) {
+		for (int i = 0; i < cci->num_masters; i++) {
 			int mode = cci->master[i].mode;
 
 			if (!cci->master[i].cci)
@@ -696,6 +703,81 @@ static void cci_put_of_node(void *data)
 	of_node_put(data);
 }
 
+/* Hardware capabilities, ascending by version major,minor */
+static const struct cci_data cci_hw_catalog[] = {
+	{
+		QCOM_CCI_VERSION(1, 0),
+		.max_mode = I2C_MODE_FAST,
+		.queue_size = { 64, 16 },
+		.quirks = {
+			.max_write_len = 10,
+			.max_read_len = 12,
+		},
+	},
+	{
+		QCOM_CCI_VERSION(1, 2),
+		.max_mode = I2C_MODE_FAST_PLUS,
+		.queue_size = { 64, 16 },
+		.quirks = {
+			.max_write_len = 11,
+			.max_read_len = 12,
+		},
+	},
+	{
+		QCOM_CCI_VERSION(1, 6),
+		.max_mode = I2C_MODE_FAST_PLUS,
+		.queue_size = { 128, 32 },
+		.quirks = {
+			.max_write_len = 11,
+			.max_read_len = 12,
+		},
+	},
+	{
+		QCOM_CCI_VERSION(1, 7),
+		.max_mode = I2C_MODE_FAST_PLUS,
+		.queue_size = { 128, 32 },
+		.quirks = {
+			.max_write_len = 11,
+			.max_read_len = 12,
+		},
+	},
+	{
+		QCOM_CCI_VERSION(1, 10),
+		.max_mode = I2C_MODE_FAST_PLUS,
+		.queue_size = { 1024, 32 },
+		.quirks = {
+			.max_write_len = 11,
+			.max_read_len = 12,
+		},
+	},
+};
+
+static void cci_detect_hw_caps(struct cci *cci, u32 hw_version)
+{
+	u8 major = FIELD_GET(CCI_HW_VERSION_MAJOR_MASK, hw_version);
+	u16 minor = FIELD_GET(CCI_HW_VERSION_MINOR_MASK, hw_version);
+	u16 step = FIELD_GET(CCI_HW_VERSION_STEP_MASK, hw_version);
+	const struct cci_data *data = &cci_hw_catalog[0];
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cci_hw_catalog); i++) {
+		if (cci_hw_catalog[i].hw_major > major ||
+		    (cci_hw_catalog[i].hw_major == major && cci_hw_catalog[i].hw_minor > minor))
+			break;
+		data = &cci_hw_catalog[i];
+	}
+
+	dev_dbg(cci->dev, "CCI HW version %u.%u.%u, using caps tier %u.%u\n",
+		major, minor, step, data->hw_major, data->hw_minor);
+
+	cci->data = data;
+
+	for (i = 0; i < cci->num_masters; i++) {
+		if (cci->master[i].cci)
+			cci->master[i].adap.quirks = &cci->data->quirks;
+	}
+}
+
 static int cci_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -710,9 +792,6 @@ static int cci_probe(struct platform_device *pdev)
 
 	cci->dev = dev;
 	platform_set_drvdata(pdev, cci);
-	cci->data = device_get_match_data(dev);
-	if (!cci->data)
-		return -ENOENT;
 
 	for_each_available_child_of_node_scoped(dev->of_node, child) {
 		struct cci_master *master;
@@ -724,14 +803,16 @@ static int cci_probe(struct platform_device *pdev)
 			continue;
 		}
 
-		if (idx >= cci->data->num_masters) {
+		if (idx >= NUM_MASTERS) {
 			dev_err(dev, "%pOF invalid 'reg' value: %u (max is %u)",
-				child, idx, cci->data->num_masters - 1);
+				child, idx, NUM_MASTERS - 1);
 			continue;
 		}
 
+		if (idx >= cci->num_masters)
+			cci->num_masters = idx + 1;
+
 		master = &cci->master[idx];
-		master->adap.quirks = &cci->data->quirks;
 		master->adap.algo = &cci_algo;
 		master->adap.dev.parent = dev;
 		master->adap.dev.of_node = of_node_get(child);
@@ -785,16 +866,14 @@ static int cci_probe(struct platform_device *pdev)
 	if (ret && ret != -ENODEV)
 		return dev_err_probe(dev, ret, "failed to add OPP table\n");
 
-	ret = cci_set_core_rate(cci);
-	if (ret)
-		return ret;
-
 	ret = cci_enable_clocks(cci);
 	if (ret < 0)
 		return ret;
 
-	/* Interrupt */
+	val = readl(cci->base + CCI_HW_VERSION);
+	cci_detect_hw_caps(cci, val);
 
+	/* Interrupt */
 	ret = platform_get_irq(pdev, 0);
 	if (ret < 0)
 		goto disable_clocks;
@@ -806,8 +885,9 @@ static int cci_probe(struct platform_device *pdev)
 		goto disable_clocks;
 	}
 
-	val = readl(cci->base + CCI_HW_VERSION);
-	dev_dbg(dev, "CCI HW version = 0x%08x", val);
+	ret = cci_set_core_rate(cci);
+	if (ret)
+		goto free_irq;
 
 	ret = cci_reset(cci);
 	if (ret < 0)
@@ -820,7 +900,7 @@ static int cci_probe(struct platform_device *pdev)
 
 	pm_runtime_use_autosuspend(dev);
 
-	for (i = 0; i < cci->data->num_masters; i++) {
+	for (i = 0; i < cci->num_masters; i++) {
 		if (!cci->master[i].cci)
 			continue;
 
@@ -859,7 +939,7 @@ static void cci_remove(struct platform_device *pdev)
 	/* Ensure the device is clocked before issuing the halt requests */
 	ret = pm_runtime_get_sync(cci->dev);
 
-	for (i = 0; i < cci->data->num_masters; i++) {
+	for (i = 0; i < cci->num_masters; i++) {
 		if (cci->master[i].cci) {
 			i2c_del_adapter(&cci->master[i].adap);
 			if (ret >= 0)
@@ -870,51 +950,20 @@ static void cci_remove(struct platform_device *pdev)
 	pm_runtime_put_sync(cci->dev);
 }
 
-static const struct cci_data cci_v1_data = {
-	.num_masters = 1,
-	.queue_size = { 64, 16 },
-	.quirks = {
-		.max_write_len = 10,
-		.max_read_len = 12,
-	},
-	.max_mode = I2C_MODE_FAST,
-};
-
-static const struct cci_data cci_v1_5_data = {
-	.num_masters = 2,
-	.queue_size = { 64, 16 },
-	.quirks = {
-		.max_write_len = 10,
-		.max_read_len = 12,
-	},
-	.max_mode = I2C_MODE_FAST,
-};
-
-static const struct cci_data cci_v2_data = {
-	.num_masters = 2,
-	.queue_size = { 64, 16 },
-	.quirks = {
-		.max_write_len = 11,
-		.max_read_len = 12,
-	},
-	.max_mode = I2C_MODE_FAST_PLUS,
-};
-
 static const struct of_device_id cci_dt_match[] = {
-	{ .compatible = "qcom,msm8226-cci", .data = &cci_v1_data},
-	{ .compatible = "qcom,msm8953-cci", .data = &cci_v2_data},
-	{ .compatible = "qcom,msm8974-cci", .data = &cci_v1_5_data},
-	{ .compatible = "qcom,msm8996-cci", .data = &cci_v2_data},
-
+	{ .compatible = "qcom,msm8226-cci" },
+	{ .compatible = "qcom,msm8953-cci" },
+	{ .compatible = "qcom,msm8974-cci" },
+	{ .compatible = "qcom,msm8996-cci" },
 
 	/*
 	 * Legacy compatibles kept for backwards compatibility.
 	 * Do not add any new ones unless they introduce a new config
 	 */
-	{ .compatible = "qcom,msm8916-cci", .data = &cci_v1_data},
-	{ .compatible = "qcom,sdm845-cci", .data = &cci_v2_data},
-	{ .compatible = "qcom,sm8250-cci", .data = &cci_v2_data},
-	{ .compatible = "qcom,sm8450-cci", .data = &cci_v2_data},
+	{ .compatible = "qcom,msm8916-cci" },
+	{ .compatible = "qcom,sdm845-cci" },
+	{ .compatible = "qcom,sm8250-cci" },
+	{ .compatible = "qcom,sm8450-cci" },
 	{}
 };
 MODULE_DEVICE_TABLE(of, cci_dt_match);

-- 
2.34.1

