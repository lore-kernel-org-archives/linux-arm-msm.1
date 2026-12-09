Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828008;
	b=Q0EGu8fjtXQIXlbz+62iJCvRnCCBQtWDfvtYlJwBCeFEv55VQSO3/gRefC4AIM+Tlpk4
	 851lKLVHWufF51yTIuEFuvAHVnzJq0ZEEEpRXoWJ9sxMrv/lDxevzwxNXzZyQBZvKYFdB
	 dWm3M9cvpvTAWmU62lzL4hdW1/U/o7iQpiScB3AF3bxvDERw5v3KvJkHPCgsv7rhvdZ/W
	 aXJXIgb5GOQFZdoKd7/6fM8UUJuIYQnQbrVi7dpJ1myp5BKjMbhqegb2zJZnc2bq+Y5sX
	 4kLXF/UmcTwBkrOejHXsOrNlc/eYqqGbJnJGy6nD9NhWj3HeuCXaurpe4X0p4WM96MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828008;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=awj9EjaXq4tAdLPBvFBjqNLjtNoC2HoxyR/lYVK+DV0=;
	b=VO0M1B/iWRwTG+U4ylZhiTSvg/2ZzaGrpUThSMc/I/7G7z71z+gw8Dh2OfsIYPaOO9Mw
	 UV+fiMbbsIKpJG6kK0McGUdwneu+5ByZ9CHhEwOlFugrX90wJDu8rlZNr3zgdhPM7dNKY
	 KbtmoQcZptl9OInfYFbd4rT5ocF9yVveiumXEGgIxh3QlMkoGht9JOIWHzezcf9s1GWCB
	 yN4ej1SC88A9EYjcbDxSnoA9xfi+FtyRZ3VwefrTG+iXpkkvgV71N6Ri5dZWrW2+5Xki9
	 WBtSr+0KMme4/5d/Pe0j+WpRcAgqPEJzZIhBs3rmz6giY9IvPaOsERGcawU/qsoURVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="mCW5/tUZ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i4xUVFIL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B2C606A6BC
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31B2C606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mCW5/tUZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i4xUVFIL
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASmUq3088616
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:53:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	awj9EjaXq4tAdLPBvFBjqNLjtNoC2HoxyR/lYVK+DV0=; b=mCW5/tUZdnss0uXk
	oXWbqkMC/t99JUzzjKRLn4s72oJ2g4JAAy5oaTU1iNKJ7BDhKMRPzZ/ThV87gYhn
	28UgvgXJ25l1116yOptLYSXdObYj0WEOeqaX4j3EFZGrHVOnDlSluIpGJ0OHMyc+
	lgZScDNqu1v5OtVFHcEaSuQtC+H3zQxzpXObdLV58+/+VDfvpHC7eBELvUTiyv08
	TsSR934I5v9LMGaH9qIyZoBw4XqQmCAdDesFFg8kUJ9oJEq2/IWsB4/x9p0YMOsB
	av4N/IpLGNvkVePedCsxCM4C1/dagkOqm7z5CWuzcem0lhzTmF+eR8JcXCEq2A67
	DO8Rlg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173t49m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:53:26 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536720195ebso15717471cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828006; x=1797432806; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awj9EjaXq4tAdLPBvFBjqNLjtNoC2HoxyR/lYVK+DV0=;
        b=i4xUVFILMsZJciou8Gt1RhiREtPOmgbER1hu6THDuwoAE7EYxSPqyYCVpOyF97ZjyE
         Lpmh+08dZkSJN/VVbkPu1KnFRhvg2O5koE6wyRl5Fdoe1T1ngEEm0PLL3Ujkvoo/Uo1m
         b5CbnXroreV8mDqRwWQlz+3LqNmdYX/54cowwezLxPXLiwsKioehwtX1/c+/co9oShpP
         7v9eV1ACwm2bXqKBXR+edYmQcqCUfjgoDw5oYsXaJ2s+wB2MeA09F8r5YT7XySj5/A83
         eeLAAjz0DDAPGK0Gt2r5gid7cZ8ka6Vj3P65+2v0JPnjtcgDHmwABNxpvLAUxD5K5fnJ
         cXZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828006; x=1797432806;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=awj9EjaXq4tAdLPBvFBjqNLjtNoC2HoxyR/lYVK+DV0=;
        b=UIvRde9PHivwhhpV5uOf8s+1toVa4t4ECenuVp4qC3U8jolDCnv8c1pD3PHib4LeO5
         3skip72OyQbQfm64wMujQHD+3ELAr1MeFNi3qeVPaJRSAI2HRwGfhVrbDcEFBIcv7qPd
         PRczyxAWV6/DCiI8HDDUQXg3tax3hWb71dYHYh5/VIqxKhz9BSeoza/rvZPN6HHEwNaM
         KcyHm25MQ3Jr14QJiUQNqHivaD4mLEcouHwS4OdX7/Fnj3kbL+L568Hmpy3AP787xCM5
         VQlZYp0/4cbzxq76Uobp2qoA1fqlKOxvFGiYzUcz0pFxbP1BN33Rk/U7uMGL48egzwNS
         Xghw==
X-Forwarded-Encrypted: i=1; AL+hErHrjDahrOIrFg/YEp2Td8q80tKQb/FGv/9KyPbuKeWDVmjkZ82tRt6NYSxEKu8+GezTqyGsMmygjpuneo8w@vger.kernel.org
X-Gm-Message-State: APuU4Z+niPHBkl+ffcbUITNrRTPiEGgC/UOuQjIh48s7s6GdIBqEv65z
	WRxMPIIvWt30vhP1U7/4KDEr4iyh93y8LYam4TPsy63PHJ/l7kiXuqfYyF6nnjrizTwXpoRPfNI
	EohT3OtrAQQWCECjRgBj3McBwOMMjuLKG7cN2gjlSEs2DDx04Lt/yctIU5zpWLuWtNWRS
X-Gm-Gg: AZFdTZfEgX/hiF3wveL/kPzZhVWzHhvfWAB1mCNFjWIuGL9U+Zj9C1/BKpJT22J8bdf
	pRDk0hwa4XclHV6Syf/GWC7lASwYPF/b70dLL8OWGdhiSOSnYBU+BBYFeaLOs+oJLrBQevGPi3d
	RJWZLJLRqwcHVpqUc55ksmMHPSEvFsV/Vv3eLfw+kU+MF0zpcuW+5OzhchLsBVzPvKrTq6t4eR4
	wzlOFB/9ONAq1yTOuY/T3s5LeSLkUHs3dB3IVVLaIv9gYN5IPaMZPMrb29EMei0R0LozNrvtmVL
	mt6gvf25Rzg3D1WWUjtCvy//zo4AmaaEpJzdaeQxoOmy5NdNibp4NSPc4EyymMccDWRJqn84V/O
	ZPQq+ZPt1XwyO1XHT7gvqY+uC3+bplcBi7r356z7POGDyr13SCE0EylnyQQVMch6YfGa0aqsWUg
	OUoA7OJ2rsJ0KduzYVkR3Ac9zaQIZlNlvfSkmDkrmW92UZIXT2LDdA7Pp6GpwdgraZB/TmXH82w
	pwtwb6cwTkbT27K/RKAT/j5b2Fb
X-Received: by 2002:a05:622a:1e91:b0:536:9980:9a66 with SMTP id d75a77b69052e-55e7d9f058cmr41916301cf.41.1796828005932;
        Wed, 09 Dec 2026 06:53:25 -0800 (PST)
X-Received: by 2002:a05:622a:1e91:b0:536:9980:9a66 with SMTP id d75a77b69052e-55e7d9f058cmr41915681cf.41.1796828005258;
        Wed, 09 Dec 2026 06:53:25 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm39616375e9.15.2026.12.09.06.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:24 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 15:53:18 +0100
Subject: [PATCH v8 4/8] i2c: qcom-cci: Detect capabilities from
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
Message-Id: <20261209-cci-imp-v8-4-4f8457a4e6d3@oss.qualcomm.com>
References: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
In-Reply-To: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: _ZQXBP2gZMYZKnQwccWdRdh4bkcQ4b6k
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b196b67 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=lNH6V7c_2qqbs7OJHXcA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX8KfaPqzv0btj
 kEl2cYWCG90xw1Ot4VqS+dlOCeZ/UpbXDy1QQ0k5v8mboNwzos/NJ5JR2td84VGqXT/g59ZqrgQ
 jymo8cR1kTCJRJN1s2N19BBLZ+HywFI=
X-Proofpoint-ORIG-GUID: _ZQXBP2gZMYZKnQwccWdRdh4bkcQ4b6k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX8BoPujpTa4qy
 kBbh+fshcC5qjhftwcszuUqMePmCtfHo6bXDTib9OWDytYAmHayiyaKwhkRoIahMkgIuHzXuvmP
 8zM2rFqGBwXFb9VXD2Zv173SDx1v/qWR38TtsFTV8T2lXE0AVEDh2b7/6ibX38bVRcTqCElGfSr
 kkg3BI7htlN7BDODUYlyWyYhJY4dF/uXeVf1domJkJfx2FcaovChUMnKp80u1SYX7l5wJO3GaSp
 6izO1yIWwMuUxFvtSqPrAZXYEY5U2ltPeJw6/BWHXYlDGMGx/YkFcY0Q18PDNMiBlbE3GBVQYMa
 1kCMj4b+si/KNfmiav57Iu/W6F3asvJeynasKF52R+P4j+2LjX8YoeagDbUlV0oNbRv9UyA+C/P
 fhKWJitNT1DAE2E60k5p02FJNMkv8kMsSLOhHmN2nmJLXDgUAXKN9paBHr9/j3UWx/hepE1rNxB
 +w4KzCxVZesFsivwX0w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090056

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
index 75d8c0dc2f4136127a32a9cb73bda8cdf7dc9cc5..46eed2d85f1b3e73a5e07a872dd7de9c6c239136 100644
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
 
@@ -851,7 +931,7 @@ static void cci_remove(struct platform_device *pdev)
 	struct cci *cci = platform_get_drvdata(pdev);
 	int i;
 
-	for (i = 0; i < cci->data->num_masters; i++) {
+	for (i = 0; i < cci->num_masters; i++) {
 		if (cci->master[i].cci) {
 			i2c_del_adapter(&cci->master[i].adap);
 			cci_halt(cci, i);
@@ -859,51 +939,20 @@ static void cci_remove(struct platform_device *pdev)
 	}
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

