Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022754;
	b=zeiOhFCqyd7fILv12XrYOX90H/07qfE4wYScGp6kwT+Q1GY2M8jFYXdWh/T7UFicLqpN
	 Z7jfIHkiTT4VZ1Dr38lPslRy0VuKN+pYGqDWjtZTaY/u0Utm9QVSPY4p3iKVZ4f36wOAp
	 iREueTBSvM5Lso6rPqyCjnzy9rhwQmiSQrLQ7lEr7//YrkqAukXSGODfLi/LJnUG46Xc2
	 0DszEII+r6yPjmmaTtNN9tM8RQC3oc8e70HRivjaZJXn2fHxU9z8e6XcEkWxYd+3TIiwF
	 zH8CHLnTzzOqNQuwNzOsKrWyzSah5qIINY8qBpEjjFAD3nlxH7RJtFiL3f91/AayDsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022754;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VLX5MZp8x1rpfaZfQUd21QKZP969PXKxCHaOHeOkAX4=;
	b=b9qY5e4lQuqAevJVMAOnFsLA+ly8FyoaRSJmbN93tq8LAXvOuff9t8TxdeC3YeHbRHoN
	 KnuBxvqxUKPK1WKc227aIdpj6VZerBmoUE1u8uIgRuvZo6fG0ZR7L42IytAG705PSRUvq
	 l6jg85hA8zkkgVmZc9/Af3WSlfmAttR65iUYf0+G2be7J0lvQcZ6siIGXsbVtl6Zl2z7Q
	 FQtFWQeIoiudrMntngRE5e+tGmU0xurox1xMcrbGdX7B5TTOVm3V73cg1UtQ+CWG5ZbVd
	 vnXx/2htg35J0IZSQ1GcslHsOQZRgheKksl4meAPyxhP7qBvS6Pdt3gBOgMsh67e89w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Iiv9Z+68;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LU2skwKW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071B7606A693
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 071B7606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Iiv9Z+68;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LU2skwKW
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GKnm2039616
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:12:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VLX5MZp8x1rpfaZfQUd21QKZP969PXKxCHaOHeOkAX4=; b=Iiv9Z+68gdGw+nJQ
	OXdX1XEcUp3fu+e3SFK0oq3vofqHDM/PP9mIQ41ga8eXtf6sDXxQCOlQsca8xYSd
	FqZ0a9OaCsvx8D0vHEbzet+wLMbNTw0KXKesWm80UdMKHVJIHhh+tmkIwcN71WUQ
	t5RO71A6glyj/1Zz2V/30AKT2xfpzO9VcY3kSsZTaKvbC861MjBjnyqky4VZAw9N
	uMKs1heoDE5/JpZvxc46deXrIJGoirnRqqvZQlUYH4/RNgexmIeEMYm60BT4ttSk
	FigrQOsu73U5F4uW62geVQnXkf3rOlWMek4y43EeX2rD6R6enT780fmqokfbdWmR
	eVe9sQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qurdbu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:12:32 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-89fb6a45c48so7683064b3a.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 23:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022752; x=1796627552; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VLX5MZp8x1rpfaZfQUd21QKZP969PXKxCHaOHeOkAX4=;
        b=LU2skwKW8zWI+d5ywQo1tJ8lTNmHsQMF8w4H+EPBaFqqXcuDIkExAPe0IgWdHtvpZQ
         M2fZRKIgfuJLIZbamPSMQ3dN3s9EoRdvvAR58y2YhhaCseVYRU07efscBhZMgTB23lYy
         87zeZnCfUSYjBdHqTaFaO76RVpgq9avKX68LmSAa4ffqGDdVL23Q/cbsuqNzZdMhc2G6
         kXCEFeFVML9CIElGDSOxFFKmQlplxiSWJb5UOkaQn15pIx6ErLqqU+py7at4olpdKG3m
         CQ8BhB4E9VbYfewOg3wuDZ3l8f2SILyw5KWGJMOdtaBh/qE7JzF6I+w09X9R4HlQ07XT
         giQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022752; x=1796627552;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VLX5MZp8x1rpfaZfQUd21QKZP969PXKxCHaOHeOkAX4=;
        b=EcA/PKlNlIaTjo++7uIKISWUh+rEdTno7ybzw1uBUVdqq0TV1ZwR2flh28sGOXUVzP
         S3RXW/SqUg04N9L4LIbJuwnQtw1Igaq6b7ZBUHdcdgD36kolL2UW8uqDcXB/WhYfZP5p
         7LDrB23fAR8ZTBAiGo28kpGJUPzvdpVRwQU2RafWXK1APFfbWDCuo/BCh2Xol78RhmSU
         WT1tPmYCh/cEdahR9bSJMqZJkKqca99Wk9Bk2vQapwTTfs5PTjvw7toqs1NTj0izLvkY
         CijWFrfJLx31dNxKBNzYPRreVe/VmF0fFzLaSA+7jnCzwrZ24TjeJZDOVLlVc1CPk9kd
         KsjQ==
X-Forwarded-Encrypted: i=1; AL+hErGk6AZVyNdXwRATTXvVfY450Ww5fyS0kRSAsgi1VbiDX4hESl3LuIwkdqTGHdr+UHoVylKZaZvwqGkHLC0d@vger.kernel.org
X-Gm-Message-State: APuU4Z/O2CaEiyrwRYrQ8b/mS5QngzRiKMmBMVu94XF12T7eDbwT+K/I
	DGq2cMrKDMEn2P+nxlBsZXWBxrnVer302n6Da2a47x5d/toNMs3A/4FfxTcNfMJ0cQ2U2I5JtOg
	qtYluFw9ThjmNYOMbWgKsyXQqrRg5FYqlhWRy8Q9OqL4sSkdCKkSAJJ+YyvFLNXKqF28/
X-Gm-Gg: AZFdTZdeoIF+5zkwYsvsICZ1UK5ZoovpIou9K1H+5tj+iYm6uHy/aq5erFqHjNbNdCn
	mkYUmmG8ZPRGO2jXzZF1hMqJL5OswxwONpahJQBXC/bEfqYwqJIcQRaJF7UIrVspaJNvQhSnNKj
	2hTKr8BbtmMDZSNHkDOCax6Mo7/UloeLRwp9e9vGj7f+TzwSCrxnjWt5G6U51DRLeCHuzApGdZt
	Z98mJlCKE9wxYOhJ4XtjTZ+Y+bArMouFdL3gnaP3Wi6kFPlmPKMtgC5wl7rRO1Z6Czc7k3PwxA5
	sB9WBqm3uXsgr8vENjr2MXN23gzjRpUlhGSqHQeHwHbG4JKVbW6wVDzC9qSK1rn9p1cvfpS/IF5
	+JnuaXV0vewrZczYlkm5s38EPb4FseuN+LKdunaUCewz/aIYJKb8FP7TnpIzpSOuhROn1K8IfsK
	/lD8Nh/imutthmJaJ2PCplH64zuUFNNGLpUUo=
X-Received: by 2002:a05:6a00:1818:b0:89e:261c:448b with SMTP id d2e1a72fcca58-8c87cb46a15mr30238327b3a.34.1796022751564;
        Sun, 29 Nov 2026 23:12:31 -0800 (PST)
X-Received: by 2002:a05:6a00:1818:b0:89e:261c:448b with SMTP id d2e1a72fcca58-8c87cb46a15mr30238300b3a.34.1796022751032;
        Sun, 29 Nov 2026 23:12:31 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm17842394b3a.36.2026.11.29.23.12.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:12:30 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:11:31 +0800
Subject: [PATCH v2 3/8] coresight: tmc: factor out common ETR probe
 initialisation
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
Message-Id: <20261130-introduce-qcom-qecp-feature-v2-3-dff9ae87327b@oss.qualcomm.com>
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
In-Reply-To: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022725; l=5940;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=OaUeDFlDMnOQ400hBbHqihjFwmjEI3LkX1J0k3ptzKM=;
 b=9ElrM5s5plC+VtqDzHtw0CnVwxkw9+qfzUVwjF+MLsVGJratSfYPJOAXqQbwgF27GFIqX1RXN
 ZJlvv6zqkcnBmNPRxDtokC2hUW3eeyyxw3dR78NX4/u/p/tKqjvQzLi
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: onrHHzsBQuEADwPRbGDQtQ0MU9mYvuB9
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d21e0 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=mLp6BA_F2S4cr3UhA4AA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX3mRn8SjFcakL
 pTxwEN3h0R62s81RHWoITpy3BWhFPq2xbp0mbe0sCW1CRtx+2AaJfk+mVWvsIpdnvKZjgdwiOSu
 sg/C3dHvzIifOw+g0IcMye6EV4tAzWZs7d5Fbk7wU9lMFZenzK62/HSAZdJShHXLamsl/v1/BTb
 BxvgyDZNNTkXoFsamLgpDvYuxprIzyqza1mHXq5BQniOpYzq8xVUt3Wk7aNSmGZdMt3rSr9zNis
 /AkQL/QHQvpXAhog6yxus332zfSRESfhZdx3mry/lJWIZksg3XEOySyg3HmMyHnCQDmgVfVQyzY
 McpXoQVAwklmMi/MQ7aK0o6WPBlZRMsFuKrDhyLGqc5McTo3jMRL69hZKTNseQ6ANAIF1J7vA/f
 ZH1wRnjzNjTidHs4Lz/O+MNVHWBOrbKcr1KLwpwaoOOoQk8d/XKXryA/DIwWIA8d2CL2K7gta4x
 e/CpQxbrwf7L0o6Fhjw==
X-Proofpoint-ORIG-GUID: onrHHzsBQuEADwPRbGDQtQ0MU9mYvuB9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX5Xway/LyZ/rM
 9UVJxaT7U/ngfgBtqRC6Fo+AZATQOKr5iYrWuIIDUUZmqSu3V9D86tjKrdWM6r954Jhs4K6aiL/
 W4o/U+WpnZySwg56NGn+XLGNW1UnMro=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028

The TMC ETR probe mixes configuration that needs access to the TMC
registers, the AUTHSTATUS check and the PID based unadvertised
capabilities, with configuration derived only from DEVID and the
firmware properties: the buffer and AXI burst sizes, scatter-gather
support, the DMA mask and the perf buffer IDR.

Move the latter into tmc_etr_probe_common() and leave
tmc_etr_setup_caps() with the register based checks only. The buffer
and burst sizes are now set together with the rest of the ETR
configuration, after the reserved region lookup, which does not depend
on them.

This allows an ETR whose registers are not accessible by the kernel to
share the common ETR initialisation.

No functional change intended.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c | 101 ++++++++++++++---------
 1 file changed, 60 insertions(+), 41 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 0ef4b817b297..ad2c99eae5ae 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -601,7 +601,7 @@ static bool tmc_etr_can_use_sg(struct device *dev)
 		return fwnode_property_present(dev->fwnode, "arm,scatter-gather");
 	} else if (is_acpi_device_node(dev->fwnode)) {
 		/*
-		 * TMC_DEVID_NOSCAT test in tmc_etr_setup_caps(), has already ensured
+		 * TMC_DEVID_NOSCAT test in tmc_etr_probe_common(), has already ensured
 		 * this property is only checked for Coresight SoC 400 TMC configured
 		 * as ETR.
 		 */
@@ -676,12 +676,11 @@ static void tmc_get_reserved_region(struct device *parent)
 	drvdata->crash_mdata.size  = resource_size(&res);
 }
 
-/* Detect and initialise the capabilities of a TMC ETR */
-static int tmc_etr_setup_caps(struct device *parent, u32 devid,
+/* Detect and initialise the unadvertised capabilities of a TMC ETR */
+static int tmc_etr_setup_caps(struct device *parent,
 			      struct csdev_access *access)
 {
-	int rc;
-	u32 tmc_pid, dma_mask = 0;
+	u32 tmc_pid;
 	struct tmc_drvdata *drvdata = dev_get_drvdata(parent);
 	void *dev_caps;
 
@@ -694,34 +693,7 @@ static int tmc_etr_setup_caps(struct device *parent, u32 devid,
 	/* Set the unadvertised capabilities */
 	tmc_etr_init_caps(drvdata, (u32)(unsigned long)dev_caps);
 
-	if (!(devid & TMC_DEVID_NOSCAT) && tmc_etr_can_use_sg(parent))
-		tmc_etr_set_cap(drvdata, TMC_ETR_SG);
-
-	/* Check if the AXI address width is available */
-	if (devid & TMC_DEVID_AXIAW_VALID)
-		dma_mask = ((devid >> TMC_DEVID_AXIAW_SHIFT) &
-				TMC_DEVID_AXIAW_MASK);
-
-	/*
-	 * Unless specified in the device configuration, ETR uses a 40-bit
-	 * AXI master in place of the embedded SRAM of ETB/ETF.
-	 */
-	switch (dma_mask) {
-	case 32:
-	case 40:
-	case 44:
-	case 48:
-	case 52:
-		dev_info(parent, "Detected dma mask %dbits\n", dma_mask);
-		break;
-	default:
-		dma_mask = 40;
-	}
-
-	rc = dma_set_mask_and_coherent(parent, DMA_BIT_MASK(dma_mask));
-	if (rc)
-		dev_err(parent, "Failed to setup DMA mask: %d\n", rc);
-	return rc;
+	return 0;
 }
 
 static u32 tmc_etr_get_default_buffer_size(struct device *dev)
@@ -748,6 +720,56 @@ static u32 tmc_etr_get_max_burst_size(struct device *dev)
 	return burst_size;
 }
 
+/*
+ * Initialise the TMC ETR configuration derived from @devid and the
+ * firmware properties: buffer and AXI burst sizes, scatter-gather
+ * support and DMA mask. The unadvertised capabilities must already be
+ * set with tmc_etr_init_caps().
+ */
+static int tmc_etr_probe_common(struct device *dev,
+				struct tmc_drvdata *drvdata, u32 devid)
+{
+	int rc;
+	u32 dma_mask = 0;
+
+	drvdata->size = tmc_etr_get_default_buffer_size(dev);
+	drvdata->max_burst_size = tmc_etr_get_max_burst_size(dev);
+
+	if (!(devid & TMC_DEVID_NOSCAT) && tmc_etr_can_use_sg(dev))
+		tmc_etr_set_cap(drvdata, TMC_ETR_SG);
+
+	/* Check if the AXI address width is available */
+	if (devid & TMC_DEVID_AXIAW_VALID)
+		dma_mask = ((devid >> TMC_DEVID_AXIAW_SHIFT) &
+				TMC_DEVID_AXIAW_MASK);
+
+	/*
+	 * Unless specified in the device configuration, ETR uses a 40-bit
+	 * AXI master in place of the embedded SRAM of ETB/ETF.
+	 */
+	switch (dma_mask) {
+	case 32:
+	case 40:
+	case 44:
+	case 48:
+	case 52:
+		dev_info(dev, "Detected dma mask %dbits\n", dma_mask);
+		break;
+	default:
+		dma_mask = 40;
+	}
+
+	rc = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(dma_mask));
+	if (rc) {
+		dev_err(dev, "Failed to setup DMA mask: %d\n", rc);
+		return rc;
+	}
+
+	idr_init(&drvdata->idr);
+	mutex_init(&drvdata->idr_mutex);
+	return 0;
+}
+
 static void register_crash_dev_interface(struct tmc_drvdata *drvdata,
 					 const char *name)
 {
@@ -805,12 +827,8 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 	drvdata->pid = -1;
 	drvdata->etr_mode = ETR_MODE_AUTO;
 
-	if (drvdata->config_type == TMC_CONFIG_TYPE_ETR) {
-		drvdata->size = tmc_etr_get_default_buffer_size(dev);
-		drvdata->max_burst_size = tmc_etr_get_max_burst_size(dev);
-	} else {
+	if (drvdata->config_type != TMC_CONFIG_TYPE_ETR)
 		drvdata->size = readl_relaxed(drvdata->base + TMC_RSZ) * 4;
-	}
 
 	tmc_get_reserved_region(dev);
 
@@ -829,11 +847,12 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		desc.type = CORESIGHT_DEV_TYPE_SINK;
 		desc.subtype.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_SYSMEM;
 		desc.ops = &tmc_etr_cs_ops;
-		ret = tmc_etr_setup_caps(dev, devid, &desc.access);
+		ret = tmc_etr_setup_caps(dev, &desc.access);
+		if (ret)
+			goto out;
+		ret = tmc_etr_probe_common(dev, drvdata, devid);
 		if (ret)
 			goto out;
-		idr_init(&drvdata->idr);
-		mutex_init(&drvdata->idr_mutex);
 		dev_list = "tmc_etr";
 		break;
 	case TMC_CONFIG_TYPE_ETF:

-- 
2.34.1

