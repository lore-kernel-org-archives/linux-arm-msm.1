Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207915;
	b=hX5qpPJdVwTAT9TecvwFUmrUfYjWTIwS4wPWrLDW8AcC9Fp84aVEZcKyRp/PzcKFchV/
	 zilbm0G7I+FM3L7i/wX3AY0n7oTXdj37AYjesnHUIBcrhaQyzjRAXlbNKAFRjcjaW1l0Z
	 ge1wbgUNZZfQ0cqiP5+GNA9bu4Ct+rTEBh8PKMypzQFNZ4OnLRtL3E7Dw0GmfO37/o1tN
	 1Dr5sIT+U8OXuoc3Ig/OzQbIbSWeMYv+BjkbSNv6sk1zfeLp10/N2VTQ6vMyUshZkhZei
	 PGRtHbLU0eKW657qfRX/Q5dS/Gj/bSUvx1XtLqvRjftVZy1QFawTifYDTqwiuDc0/SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207915;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0qQPmYuOADxrUOwZYlmdQ79UNmTHJO2jFRgZlam8zGY=;
	b=O8a7xo7uGaCjJm6Id5d0fbI7ZVfk+veAAfZ2Yv/EQQi+1s/2ku5usqeBbtdGlWI2GvJZ
	 wF0WwabdnZswJS5+njmvCqXJLqBwUouSt48HyjPEEFw29h+Ovc5qi+W47dL3UfKG0mNb1
	 hhveMOGM0fo9k2VmDaMvHQidCZErn6pkkX1URFGjoaN+d9gUf+kCG9JnoDMMWPDuIaVTE
	 lzk0vb+y2Add51kqCnTlADP6yFhcPdABOEaDIRXawMTJrvJ3gANGjmXJ0U6t1b0ulV+UI
	 cVZR0MRp3PwiKyM5na3qNuExmFdhe/NdOGAlN/QJcrJvVMDie5HFVEnSFfUAtlu72NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AMYwqk1E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X+SSfpV3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08948606A686
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08948606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AMYwqk1E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X+SSfpV3
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pAWC2383079
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:38:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0qQPmYuOADxrUOwZYlmdQ7
	9UNmTHJO2jFRgZlam8zGY=; b=AMYwqk1E7OIccHmdvGxA5ML/IIx3mFVg/xxg3a
	t3BK2YIX71bG7h6yQTExZEd4JlZVJy3mRb7Fi84VynANAmbtbqe8qhiWZwHSf1BT
	rnzfj8DfRWSi/MDTIdRAF1RTdIrGtlriHruxzPQLyBJEZ3U5ep1YrCkXg9Htmn4q
	u+5k4TPxF2EtUl1YEtbCOlPZqTG3U+Oob8sM7ySIKSf4YhcwqktbIFVUCFb1dt8T
	YXjd4GL7i27oqx9EsdPSZz354/W3ffu4JtIwdvAdCB8OEZD8DpWkRUNJYoczvoNi
	nALkWT6STC4mAHLcg1St+JIpBfV2H6ViEI9/JBD6Pth9tx8w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jwnq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:38:32 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso15133004eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207912; x=1796812712; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0qQPmYuOADxrUOwZYlmdQ79UNmTHJO2jFRgZlam8zGY=;
        b=X+SSfpV301GP9EaD9jrfZBkjk0FaEN5tU/LzdzaBmVpIwBflDjLIB3Reyk+GtyF+Q7
         eb+m4gfKzztK/iguyCBKckL3LB3jFFD0Fu0I7Z146m2ZjGgfZJA9FQ/GccN2BdVK9NxP
         WGApwy+FV6ZOcbXVSUnSVLSTKN6AbTp2EhQUoKdrot4QEL8I/1kbTQwiOtD3/eIq+yqu
         BLcy7Hch119ORMUJKrqDeHtV7FSTn1+DkwgAkQNBnv7q5yO3vyD3AOa4l1uLOB9oCqOL
         VGVxMi+Lr+NkQcyheYjk4lTueBtq2VZKiVhQfdJm9q0XXZ2TRiKdWvxqOMygiie/atv5
         FA0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207912; x=1796812712;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0qQPmYuOADxrUOwZYlmdQ79UNmTHJO2jFRgZlam8zGY=;
        b=yauxoLDz3M7PFceQCYokRBj7LEXHPLRMr4IZgBLjw+27QgZxAw9yysU/9UmhTlXHqk
         /YTdiu3a/SRzTxS85JiiRIehEfuVsCYdC088ZpGeU3C+4QzTMd1Cj3uPJV3iAeHTR52N
         /4ovaypc4RfjqEHzPSScTW1DC+sBJNgvS5d66UhdlLCBS54t4uZZ2iLE7m4CO7i+C6mJ
         +1n1H5rO3LPMp1FthkXtSx+jTnU474L3gRISAIyMn+PZ80BEhvgXJsfD2a4vuyLopOWP
         t5aap61Hw/6lwUka9BkA0E35A5x4AK0mGcIi67Gu6jJeo4zg1C1UyolpeqAyzyANgT0K
         u2IA==
X-Gm-Message-State: APuU4Z/Z5DSNdua+OFoq+V1ZzsZCVQ5IvIEeDjzH9lQiwOD8fHFugFjX
	yXT1e/5Tdc78fg+8CXAsRAXZDpQbNPoLNbkjFN0EI2H12awehSPmb+JxzPXOKxBDAbhrTBZcZB2
	hWLL3C1DRCCdT33PMGnXwpdOXp5mTzTDNW/Vo/xXwphtmV9fPI6sFmYtYIfDi/k+IlaEP
X-Gm-Gg: AZFdTZeAPSPiBJPXSfaBI3Cr0eKJql5WR3T3eqPI77RNzDW26kLmOqxgqQkG/w+7vdg
	7m4fKEGTPNjDQ8krnKrdo5jjveKj5is7LUd0oT2fotwtwjNYhvhzxfLMEFZwWt2wO3E7Ys1xD+f
	JMDQdwbBV3BHn8jTWlJMFEcmhPIT0/gEy8lcllkpVHejbhdJAMdW5a7+1GdzZPytfbjTfCp0i2u
	WTiEWMuzUYVPjgZrAoaBT6B4PMTHR2sDBtyBrTxcJeYDYTwd5PgypGFegB4Co9dwjl8RXukB86x
	/ilK9l+bLejCuXjQnfybjQVVYOzy3D60LVOduaZlZ5Wr17lJBGpNTIE9FVHeye3VA+OXiCEc7td
	h0cJlCV9iIdJUXFV3to46hZdFvT0N6kAYcxZcOxh2o/2yYAwhykMTLeNzXXDxyGI37c+ATxFQQ2
	oOzCoM49u6gK58Vi8pE0HmSdiyxBEBInfdBrFSreIRmwIMHToXEvkENHIt1BiE4jqzQ4uFU/xq0
	CXoQYaiISA=
X-Received: by 2002:a05:693c:8209:b0:383:e7af:c28d with SMTP id 5a478bee46e88-3856f14d5b2mr38449048eec.9.1796207911436;
        Wed, 02 Dec 2026 02:38:31 -0800 (PST)
X-Received: by 2002:a05:693c:8209:b0:383:e7af:c28d with SMTP id 5a478bee46e88-3856f14d5b2mr38449020eec.9.1796207910914;
        Wed, 02 Dec 2026 02:38:30 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm131322296eec.21.2026.12.02.02.38.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:38:30 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 16:08:08 +0530
Subject: [PATCH] watchdog: qcom: Trigger the watchdog bite on panic for IPQ
 SoCs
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
Message-Id: <20261202-ipq_wdt_reset-v1-1-30097dfb735c@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAA/1D2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQ2MD3cyCwvjylJL4otTi1BLd5CRzA8vUFGNTY8s0JaCegqLUtMwKsHn
 RsRB+cWlSVmpyCcgQpdpaANUSSmdxAAAA
X-Change-ID: 20261130-ipq_wdt_reset-cb709ed3539f
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
        Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0ff528 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=FJw_GP7n30f3BJNM8ysA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfXzh7gQGsz2YOt
 PguSFtY7GfmjncuAhsenAMhKwJwzaQIrhxBe7QWv9KraT8Q073l2WCKZ/+Y9mhtLLkJuwjEle/X
 +9WwYL7v4DF59k1VZ14QXqrJZrjyxGM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX0todEaSjFGWV
 7jMAepc17sIjASY/f9WTGdFKxgIWQFwMZnNh92pbm7ELJ36h1vxCSHSNGhMkF5LCSXQrBT5xGC4
 RYf3VmsdyRPpBKxYqKXSoIT9evXZwC+rk4GdpcRGYQGjyxE380FIfVmw0VT9n9BI+C6NdR+gABn
 5W5Cfp6NLA7530lOzZb5evqT9RHnTiKJVI4GU0M3fzmQap+wEU05VYAYsFWQW78WWOBTAGSSBw5
 +/IFn2K9LVu+fZCK4bGtrjyWGyCJySvYebXHXhGPEEb7G738TRqULmLjzR3lcSu1mPi+LpIn+J/
 dwMBt2ZPjlpkKaIftztVuhYtnRibA86/5OLQS1o7QZzzP9T7gisTAZRZygDE3QSplLTJLaQlgpT
 YZxJ3BP8/ipBFy+4mznqEkD1TJcmwkbtIGro35BQ9ewe9U6NLDDNf0ETfnmZN5RkDz2peiVLliL
 GPtvvlfGmkWQdFiSAaw==
X-Proofpoint-ORIG-GUID: yqvc39wB6Wqq6rwxuUUFVJhLEXUp-M74
X-Proofpoint-GUID: yqvc39wB6Wqq6rwxuUUFVJhLEXUp-M74
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020042

On IPQ5424, IPQ5210 and IPQ9650, the secure firmware collects the CPU
context only in the non-secure watchdog bite flow. Today the watchdog
restart handler is registered with priority 0, the lowest, so it runs
only after the PSCI restart handler (129). So on panic, the system always
resets through PSCI SYSTEM_RESET and the CPU context is lost.

For these SoCs, register the restart handler with the highest priority
(255), so that it gets executed before the PSCI restart handler, and
trigger the watchdog bite only when a panic is in progress. Regular
reboots return early from the handler and continue to the PSCI restart
handler, as before. The watchdog is no longer used as a fallback if the
PSCI reset fails, which is not expected on these SoCs.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 drivers/watchdog/qcom-wdt.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/watchdog/qcom-wdt.c b/drivers/watchdog/qcom-wdt.c
index 289e79d8943e..f26b66401ec5 100644
--- a/drivers/watchdog/qcom-wdt.c
+++ b/drivers/watchdog/qcom-wdt.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
+#include <linux/panic.h>
 #include <linux/platform_device.h>
 #include <linux/watchdog.h>
 
@@ -45,6 +46,7 @@ struct qcom_wdt_match_data {
 	u32 max_tick_count;
 	u32 wdt_reason_val;
 	u32 powerunder_reason_val;
+	bool bite_on_panic;
 };
 
 struct qcom_wdt {
@@ -52,6 +54,7 @@ struct qcom_wdt {
 	unsigned long		rate;
 	void __iomem		*base;
 	const u32		*layout;
+	bool			bite_on_panic;
 };
 
 static void __iomem *wdt_addr(struct qcom_wdt *wdt, enum wdt_reg reg)
@@ -123,6 +126,9 @@ static int qcom_wdt_restart(struct watchdog_device *wdd, unsigned long action,
 	struct qcom_wdt *wdt = to_qcom_wdt(wdd);
 	u32 timeout;
 
+	if (wdt->bite_on_panic && !panic_in_progress())
+		return 0;
+
 	/*
 	 * Trigger watchdog bite:
 	 *    Setup BITE_TIME to be 128ms, and enable WDT.
@@ -186,12 +192,20 @@ static const struct qcom_wdt_match_data match_data_apcs_tmr = {
 	.max_tick_count = 0x10000000U,
 };
 
+static const struct qcom_wdt_match_data match_data_ipq5210 = {
+	.offset = reg_offset_data_kpss,
+	.pretimeout = true,
+	.max_tick_count = 0xFFFFFU,
+	.bite_on_panic = true,
+};
+
 static const struct qcom_wdt_match_data match_data_ipq5424 = {
 	.offset = reg_offset_data_kpss,
 	.pretimeout = true,
 	.max_tick_count = 0xFFFFFU,
 	.wdt_reason_val = 5,
 	.powerunder_reason_val = 1,
+	.bite_on_panic = true,
 };
 
 static const struct qcom_wdt_match_data match_data_ipq9574 = {
@@ -326,6 +340,7 @@ static int qcom_wdt_probe(struct platform_device *pdev)
 	wdt->wdd.max_timeout = data->max_tick_count / wdt->rate;
 	wdt->wdd.parent = dev;
 	wdt->layout = data->offset;
+	wdt->bite_on_panic = data->bite_on_panic;
 
 	ret = qcom_wdt_get_bootstatus(dev, wdt, data);
 	if (ret)
@@ -350,6 +365,15 @@ static int qcom_wdt_probe(struct platform_device *pdev)
 		set_bit(WDOG_HW_RUNNING, &wdt->wdd.status);
 	}
 
+	/*
+	 * On some IPQ SoCs, the system is restarted via the watchdog bite on
+	 * panic instead of PSCI to collect the CPU context. Register the
+	 * restart handler with the highest priority so that it runs ahead of
+	 * the PSCI restart handler.
+	 */
+	if (wdt->bite_on_panic)
+		watchdog_set_restart_priority(&wdt->wdd, 255);
+
 	ret = devm_watchdog_register_device(dev, &wdt->wdd);
 	if (ret)
 		return ret;
@@ -383,9 +407,11 @@ static const struct dev_pm_ops qcom_wdt_pm_ops = {
 };
 
 static const struct of_device_id qcom_wdt_of_table[] = {
+	{ .compatible = "qcom,apss-wdt-ipq5210", .data = &match_data_ipq5210 },
 	{ .compatible = "qcom,apss-wdt-ipq5332", .data = &match_data_ipq9574 },
 	{ .compatible = "qcom,apss-wdt-ipq5424", .data = &match_data_ipq5424 },
 	{ .compatible = "qcom,apss-wdt-ipq9574", .data = &match_data_ipq9574 },
+	{ .compatible = "qcom,apss-wdt-ipq9650", .data = &match_data_ipq5210 },
 	{ .compatible = "qcom,kpss-timer", .data = &match_data_apcs_tmr },
 	{ .compatible = "qcom,scss-timer", .data = &match_data_apcs_tmr },
 	{ .compatible = "qcom,kpss-wdt", .data = &match_data_kpss },

---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261130-ipq_wdt_reset-cb709ed3539f

Best regards,
--  
Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>

