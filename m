Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245156;
	b=3tfetopb7rajWI0DCMIw5RX4C6DjDGcFKJIgr/IGB7qe/6q36CckfpMSJ8JOgNmx0kG4
	 FUW1gz8d5yslolpTE6cPaAEvUBpYrf//u6znl+s18FubF00laL/7FW19TCRtVic+ijnqt
	 CaLIMwpAlc7+29is472ciXJXCZ0sYAvKh7gximMcl0uSQxnhyVN5S9RXBQ50b/7RCAytz
	 MbAAI6c7XvdzOImzNrJuLjC3HSmeaxVOKQIvFKr52NOCf1LEPlp5Ox9TjLxwOl+1NcgpF
	 bUT7hnBMSkM1KMBM4VYwZdvUt9hzsCcaw9ONCyYknGX+iKZC79Uyc+upXsp/U0pdH6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245156;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RTHsc/vmBjCacK5Vd+SpTeXjEt2wmfzUSXVu6lzsJhs=;
	b=mYLmjFqDOjrEsfNO6HORhNUNUHK1rOv2Yna2hOa96LNp7rXN2F+oh0D3QWt9zAZxvHpn
	 x2X/1H+oxZLg2ZUWxKl6G6wF7G15hlmUBbts1hTo5X1s2tygtGjWLGFk476dr8QdoBbfW
	 NZbIw/SxdHwHHcyFyfW/m/w7boTEWNYbK8W61hZtDPVzufuR4y4bO3fldFCkykcLxZ6t+
	 AoyxsDiQRNgOckrtwwgMIKsCo80NSTbYGIK5ct68CL56YcTp9IIpBR8sbJTF7RcCNbcgQ
	 Q0mWNpZXA+tXSrYnFSEZbPeY4qApNOXMN760CfJoez+eN0DJnyztpyZkjsrb2wWOadw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VJz6e3Xo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDlu9Ekc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41146606A6A0
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41146606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VJz6e3Xo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDlu9Ekc
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAhCXD2706996
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:45:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RTHsc/vmBjCacK5Vd+SpTeXjEt2wmfzUSXVu6lzsJhs=; b=VJz6e3XosQ7qG1OP
	Fykjgq2vZrhknls95l9CT/VQlypfsTpX0j+PIAS/LtnDAk5+0EEsyZ+Rwb9mT2qZ
	a8zxMCnAa7ubyir52A8y8whZD5xgc3zibgdQ4IfE4AjZwgFU+8F7YaItRzQXSJu5
	l9XtyhHQSyVzGS6lJa43MXX9dDUgCDa285yB9KR6814qIYiOxp0tP8MUddYWScVj
	Y1grG0g1WljQ03C7AgyIBHY5rQM4SIHYZUwyWPflZtL7VDCjRSpMl1ytXurfIqz4
	1fag9GcpId0pXuu/WNFBAoTk/PUervW7FvtNtvihNNP3hAPFCy+THV4RuUJQOoMB
	fDsWAw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gs56h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:45:55 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1ba3fb3d7so570044a12.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245154; x=1797849954; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RTHsc/vmBjCacK5Vd+SpTeXjEt2wmfzUSXVu6lzsJhs=;
        b=eDlu9Ekcar6rUH2e6/SJogWEin4hcIAp5lgC37jnvt7PbL8plKxHWPh6buGBtx8XZo
         ObowdiSnHB6dPgawMJGu+9eF0YTlkmH1+DGZRaMwvfQvOcTDkLv2CrTDLsnJuV1vvEbM
         iow87gca+wWTz5Bn5494kNrh7kHNZAFNT06R5ovo/W1P3QLbuKr9L2CpHnh68N/1Lhqo
         pyh2wA81tDNxwm7kh2gV8QpbqIvuAW/16rGDGQnzHL3Zy+A/wPzUVebbw+FpX0mFxeGL
         OdOzRLFiT3A5mgXMLc2cMy4gIS63i+rs3CTDY0o5yvmlGLYm09zueqgSL/if8nBnetw4
         MmNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245154; x=1797849954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTHsc/vmBjCacK5Vd+SpTeXjEt2wmfzUSXVu6lzsJhs=;
        b=yBrwBMJdCVXF6uBwDNivo2aNA91aWu1ETGK4uai7sShQX7wQxZuAHoiS1nGTeoP6IE
         m1TT3rx1GUe9LejifubUVvN6Ypvf1+kzzL0xURi1DlPxYttetX8m3XhpyxPqusVMp6Up
         jyXskC1jJa9I0dnAEEWZLHGUc6aEXIiOZMfv+JyWeIJEQRLNEjzbyf2244buVKHTvkIS
         4WEI19mAt1EAMJ8uMX68XlSbbb3h5BwehxtMkGp7BjbBnGo5y/BzF5cDx3C2jytRgkHK
         3uibcUyxYZdAcwP0wwIdymzx4zjYms6bZk2lLcEt6UmMeRSqOBXFMXsdK1lYrMmUyKZO
         r4gA==
X-Forwarded-Encrypted: i=1; AL+hErHrqPqcs9HYVEBESRh8KG03/rP4Qua5t7eTK6bxARzuHM6+L2IbtxrxiXDHRfDaeqAxom2EnAbIU5Y2usEV@vger.kernel.org
X-Gm-Message-State: APuU4Z9Rb8xPkuq7i/p97OLkQp7stMdyLCOzBr66pPpY2pm1R/SeHRBN
	EOh4kCADGqKyn/vUgBbkKbaYut/vjx5uu5xfv1DQr7q5oVTMtm9L24zzwP4lVTpaGzYvgTB46X+
	Z1VXUxViwGHY6Lgswcmi6canbsjnV5wwXLCCq60JUGDKaBgudxC5VtnrZqLQHile2r0xn
X-Gm-Gg: AZFdTZeq2PW+03h23RIX5aR/TfSGPbJIKVJq4QF1Jd2CAjvT7XmnzG+L3gPSeoBk2TV
	3cyBA2JxF06NG5DWEtFIZolHKYaW0EwOs9w4x6lubypa+na0qnWnrc3dS+irgWEM54kya4Thl4t
	hMa9IK3Q5WINme8POd+dpeAuHad9QbK933mf/k55n7Ltsv2x5uVRbQltohJvvm8mfH23uOUBqVH
	6rmdAr+JjhqMCQHIfSk6kLIAd3pfYsIB9cAYkLJutaLVXwHWlaOP5xFtb2oCXSWKJgZjqf9HZLt
	m4v7vyLpszYCForNl9AghvE0CTPqVNa+LCmdsDdUY/k82lOwA8H47/tBkPM5vW5OfA4UMnGtV1a
	mz3MX8PIaczR6XiWmwBDQRqUkTGK9o3zhvxKrISYPHbPJRQz3J2Brzy4SCZuYN9fEkI25rlOJFH
	3piYuWAbYS9JPySeVFXhcWBXpsbOBIpE3og6TAU19HGUOgMbG0TQ==
X-Received: by 2002:a05:6a20:258b:b0:414:1abc:6ea5 with SMTP id adf61e73a8af0-4233e540b87mr5354389637.2.1797245153947;
        Mon, 14 Dec 2026 02:45:53 -0800 (PST)
X-Received: by 2002:a05:6a20:258b:b0:414:1abc:6ea5 with SMTP id adf61e73a8af0-4233e540b87mr5354349637.2.1797245153474;
        Mon, 14 Dec 2026 02:45:53 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd84fsm3237735a12.7.2026.12.14.02.45.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:45:53 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:45:27 +0800
Subject: [PATCH v25 1/8] coresight: core: refactor ctcu_get_active_port and
 make it generic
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
Message-Id: <20261214-enable-byte-cntr-for-ctcu-v25-1-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245140; l=3915;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=3Uwqt9nIi15hYmZdsAGB4OcxBt2OFIZh7OxWXtCF4X8=;
 b=yCPoWO3eAYTxaMrrfuMeGI6dyCKdJWIqQ5oZriXwsgB0cO4gRdIOKAZRV7r0FOPEO+AILNA6M
 w0WGZMIBkqRAE4z02RVcEeUFHV5zrk7tLJNl1bVCPasnVejD4SoNf9r
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX2aRUvQ8vZVf1
 nZuLza9sSeO4+1moTOXYERNfxl5FPnhMtCyG8luHqxhvOl2XcxrZ7BwBJIksQEISMIInQ4Ewvdf
 yI1gFc/X9JFjuNM3Usm2MLKRVHtWePVJLJW3lsVRak34m7nhft6kV6AwzfZstjtb1Ua0ydJwOnM
 jreWyXfLKHNmiwOf2nX8hjKspI6X2ZR8T6hXpGDDRTfziwKgbg+InCZ3yZdewBF8q/Zuop/9URw
 pTIpDWNJoQ42hHWmNafYgXnK9zpRYDc/p36pSTo4B77ksPQL5HI1uRpe/vlPmuc+aSa21G327we
 zvMGJf7a+oCC7f53x6eQlTZfq6lDR87GHxF3R23W3nMhHiKF01Gj7fpZIOawlFKut6ibmbzt/TB
 mXohxUj85tQ8wgyu8kUqsnK1yR+bFm1edCujF3j2dsNnfRvGQ49bem/CdCXBWgqKHhzQx5K5CMt
 tpZhkOJ79o4ClQvyvrQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX+X40y0/8FEF4
 a0zbIvUO/fpVh8rORk3eOIRxOrOeiCqWdS1b/vmbeRjYX5+B4ex4ug1h6en6en9W0vJHoULQ2Td
 WDymuoBIzZgPga4RzJbq9vapewy3GH8=
X-Proofpoint-ORIG-GUID: hzTzgNG94fyRbg5ZEOY5Xfifc0K20cHz
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fc8e3 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=lyq7_Muqgj1vGRpOYO0A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: hzTzgNG94fyRbg5ZEOY5Xfifc0K20cHz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140042

Remove ctcu_get_active_port from CTCU module and add it to the core
framework.

The port number is crucial for the CTCU device to identify which ETR
it serves. With the port number we can correctly get required parameters
of the CTCU device in TMC module.

Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-core.c      | 27 +++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-ctcu-core.c | 21 ++----------------
 drivers/hwtracing/coresight/coresight-priv.h      |  2 ++
 3 files changed, 31 insertions(+), 19 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-core.c b/drivers/hwtracing/coresight/coresight-core.c
index fc06756f2783..1bbc863cb4bd 100644
--- a/drivers/hwtracing/coresight/coresight-core.c
+++ b/drivers/hwtracing/coresight/coresight-core.c
@@ -773,6 +773,33 @@ struct coresight_device *coresight_get_sink(struct coresight_path *path)
 }
 EXPORT_SYMBOL_GPL(coresight_get_sink);
 
+/**
+ * coresight_get_in_port: Find the input port number at @remote where the @csdev
+ * device is connected to.
+ *
+ * @csdev: csdev of the device.
+ * @remote: csdev of the remote device which is connected to @csdev.
+ *
+ * Return: port number upon success or -EINVAL for fail.
+ */
+int coresight_get_in_port(struct coresight_device *csdev,
+			  struct coresight_device *remote)
+{
+	struct coresight_platform_data *pdata = remote->pdata;
+	int i;
+
+	for (i = 0; i < pdata->nr_inconns; ++i) {
+		if (!pdata->in_conns[i])
+			continue;
+
+		if (pdata->in_conns[i]->src_dev == csdev)
+			return pdata->in_conns[i]->dest_port;
+	}
+
+	return -EINVAL;
+}
+EXPORT_SYMBOL_GPL(coresight_get_in_port);
+
 u32 coresight_get_sink_id(struct coresight_device *csdev)
 {
 	if (!csdev->ea)
diff --git a/drivers/hwtracing/coresight/coresight-ctcu-core.c b/drivers/hwtracing/coresight/coresight-ctcu-core.c
index 1f7c5eaf1f8d..d3aea32f822b 100644
--- a/drivers/hwtracing/coresight/coresight-ctcu-core.c
+++ b/drivers/hwtracing/coresight/coresight-ctcu-core.c
@@ -116,23 +116,6 @@ static int __ctcu_set_etr_traceid(struct coresight_device *csdev, u8 traceid, in
 	return 0;
 }
 
-/*
- * Searching the sink device from helper's view in case there are multiple helper devices
- * connected to the sink device.
- */
-static int ctcu_get_active_port(struct coresight_device *sink, struct coresight_device *helper)
-{
-	struct coresight_platform_data *pdata = helper->pdata;
-	int i;
-
-	for (i = 0; i < pdata->nr_inconns; ++i) {
-		if (pdata->in_conns[i]->src_dev == sink)
-			return pdata->in_conns[i]->dest_port;
-	}
-
-	return -EINVAL;
-}
-
 static int ctcu_set_etr_traceid(struct coresight_device *csdev, struct coresight_path *path,
 				bool enable)
 {
@@ -145,8 +128,8 @@ static int ctcu_set_etr_traceid(struct coresight_device *csdev, struct coresight
 		return -EINVAL;
 	}
 
-	port_num = ctcu_get_active_port(sink, csdev);
-	if (port_num < 0)
+	port_num = coresight_get_in_port(sink, csdev);
+	if (port_num < 0 || port_num >= ETR_MAX_NUM)
 		return -EINVAL;
 
 	dev_dbg(&csdev->dev, "traceid is %d\n", traceid);
diff --git a/drivers/hwtracing/coresight/coresight-priv.h b/drivers/hwtracing/coresight/coresight-priv.h
index edec5a7d2be3..fb0028b5517e 100644
--- a/drivers/hwtracing/coresight/coresight-priv.h
+++ b/drivers/hwtracing/coresight/coresight-priv.h
@@ -156,6 +156,8 @@ void coresight_remove_links(struct coresight_device *orig,
 u32 coresight_get_sink_id(struct coresight_device *csdev);
 int coresight_path_assign_trace_id(struct coresight_path *path,
 				   enum cs_mode mode);
+int coresight_get_in_port(struct coresight_device *csdev,
+			  struct coresight_device *remote);
 
 #if IS_ENABLED(CONFIG_CORESIGHT_SOURCE_ETM3X)
 int etm_readl_cp14(u32 off, unsigned int *val);

-- 
2.34.1

