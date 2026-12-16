Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441452;
	b=Q1gseHDlwcdRN4VFBt+Un0QILDBFqrEWNX/REdBjrJifFKq0ycroCPYqvZgTSidstOwL
	 vCxqzSDWU16FVbsFgDx2LRE5MaBue/F09dPDcTYzfYMRujaDZZyi1wAUlSiMx5NzOdqcx
	 LMhu+33PfULtuMzevad7rSfX5JST5Cd0rEk3M4iIkOb4mnqN/NTIsGTv5rck9i/Ap3LSH
	 oSKLi2zDFcQJafiBFm1xgLn3x+SR/CrUxbYtbNrXGKPvY4fA2rXYzW7i7peLHpOCe/aUf
	 z4ezrQIQl/UcmgeXQkXrQTaed/CWEutgv6PcvsHQ90VN37FWIH0/WbwKnKCUxDyEC6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JdWumO3zGP5SR8U1y6EjSbkHEhxPq5X+MuxdUSI9GyE=;
	b=W6NtCSJWXOBPMpUyxbYt0yyJCT+1E8inYV60sNipgkcQny+KvBZNATP/ASH3mDzfNTVR
	 04P30kT3mh1gGXncQZZzsptC4xN55vEdQcvzOWX5y5oRc4OO3aVmPM8iTgFzXOqnimKTS
	 lbGRJL3qkcNchKrya63TkjV6uEB9ZTXvLJg0NNQvpu/ufRFIp3C3kGZzeq1e8Ub3YcfM1
	 dyCCYnDJ26aIiUFiBnzY8h+7oT+BAfuoBDQKzY1b85XmQTZjUw/f/0dpLXLWhK9Q7znMX
	 PQZl9uCjk+ruiqJffutJwqza87+06MxvjsoY4/JWAKU0JoR3umI8clz3lS8XkIgsdAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lkCMSbwd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GVuOtVy4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E259606A33A
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E259606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lkCMSbwd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GVuOtVy4
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFowVW667564
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:17:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JdWumO3zGP5SR8U1y6EjSbkHEhxPq5X+MuxdUSI9GyE=; b=lkCMSbwdGxcBxyKE
	jbAp61XZo/ceSjVCgnxwmPxiAmLhyktdfhyz8COJEQjuIU5oiJIIq2mjttWym+3S
	GZg+2ErjfXh3PKkDu8D43wXpUPCTMRHtgxNbVwc5YFW9E/sIHuWjhSo5NqZhe+tz
	Vh+6Wf+aLNvo8gLUvZEe98BbfR7m0lWprPRlrQUiw32g7Nserq5OQWn4sQhCoQq+
	nAdfTuVjNOfKm3xmM5QsUFhLAjCwH0BudgWOy6+gkujiALFw4E8/yaUk+ybAsGtr
	Y8X0f08JFmz2n3l/SCmmWCwhPP7HV07fLdQf3q4hVQm69H+4kaPad0uMu434ge6j
	S+aI1A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscssjk2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:17:31 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso2043014a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441451; x=1798046251; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JdWumO3zGP5SR8U1y6EjSbkHEhxPq5X+MuxdUSI9GyE=;
        b=GVuOtVy4D9JaRjr9bI8Xbn0gKXVHViHUS0cvObFVrRGSctTw9iWXUgtVlW1nsOnaAC
         6aYH1CWDykPXQOcuZ9AZF6V8FzHjtH/ntdHB14jH4eSJ6kHh5MtgcC4s/xVFfxpsoTjP
         pqi1q3sbTJgCYW6JNT6qkpK8cHubu/hZTNYhpwEDN5c1cHYAp3YLxe6KyhNFS4nbvexl
         A/GjcXmufUF90hgsBqzGZwvhLCfxqw34NHDhxshgmkL/49jAidR/1jLq1/yQG3DbfT4T
         a0UOZZwBdPMAGzUp0FjEuzrYCJpPQrrXoOl1+geQNNgehJ+eeONw066i5tSKXkbFUo3e
         Kxxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441451; x=1798046251;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JdWumO3zGP5SR8U1y6EjSbkHEhxPq5X+MuxdUSI9GyE=;
        b=eiYOMmv85Tei8/vXIxQhrY+OHIUMDQQkA2cOmvtxiuZMuPMxqvCZggpajtQg2Y4363
         N14d/gjnAbK7S1pkV53kHaFtutLswrmRxb1vlb0/aqOxqn1HcOa0UymWNvcWQCQD5jtC
         fife43eZAzsc2RyRPEsgopHPJNR2BqGcdOOOaQ4FjGkKvqvi2naoJIe7inWSVbkA0NSv
         5zPVUWeioHvQYe6Z+UPb1HChzQEy+AlVcBJXOGAr3QvM3w7e9DS3G+4Aq8V1VUm2XxKV
         oxft+pgiJj6ZAtWl48PzEBd/363597GVD3Q4SkTV7H41e6hBOPoaaDZT7qqcn3OrHlQv
         piLA==
X-Forwarded-Encrypted: i=1; AL+hErHZGq8T//mnktCNODlfNt9OF8s5RnssrMSZmAPnEDbOFxvRNdxmtjX4zc2wr+Y3BivJaf78G+ho0g38Jx1+@vger.kernel.org
X-Gm-Message-State: AB4q+uGfIWgbhcp0QK/WRCjvvvuQ4rWuOtJRtdT1pLHdbzE5NSnYQSX6
	STQiL2k0szuQu6E31B+aVGk22K2UcIXpD8i+aR4pCdRXxYpBIYP+1mYb4IazKKhmDD5yzL87fhv
	u9DeZPszr2O0K15m0V7FIM/+i62lE9alxJKd3rUGySm9ZGiEY3v9S5E/aAciXo43SeVsQ
X-Gm-Gg: AZFdTZd4LPhyPDrx+0p2t0y20oAGO9s1qBum8ETdWkaM0y4n6R9nz5NbS6FAN4nUsdB
	1uizbgz5pMaOFJJInP0UbIgPIj+erR8xU0AtByeK8N3UD6Xws4u9SqIKqV8Y9dD2XntYiO0enOf
	ryyD0tEUQeJgLKYDwiowYtlNbsHJT8+lJNPG+mfd93isaITbKTcKtDLLJVWraO1SPdNWvlcN/fC
	1quCJpyf1Q9Zr24OOh1CA3vZo+eMA4EFQaPJ1TgA1coJzd/axogqR+liXqb8184o61yTUIL3bBZ
	/3UbQJRRK+AbzPu/hPTYecsaewfM79+hAyKxffu29lWVw7LqCrN9lMIg/R/T55ESN34RAgzcG0t
	Epoq11Yark3YKARXFKc1+FnXjIgZKEYAU/Ybx3gu4b2ia6+Ny8H1LUHrwVw3DwFtWhBOicI02iA
	xvj4ZiSBbHZEn2O6vSGQ==
X-Received: by 2002:a17:90b:2681:b0:3b5:29e:11b0 with SMTP id 98e67ed59e1d1-3b945ee47fcmr2806933a91.17.1797441450502;
        Wed, 16 Dec 2026 09:17:30 -0800 (PST)
X-Received: by 2002:a17:90b:2681:b0:3b5:29e:11b0 with SMTP id 98e67ed59e1d1-3b945ee47fcmr2806901a91.17.1797441450001;
        Wed, 16 Dec 2026 09:17:30 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:17:29 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:14 +0530
Subject: [PATCH v4 6/7] soc: qcom: ice: Distinguish legacy and standalone
 ICE instances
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-6-2c5ffbbcb1a0@oss.qualcomm.com>
References: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
In-Reply-To: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Satya Tangirala <satyat@google.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Avri Altman <avri.altman@sandisk.com>,
        Anjana Hari <anjana.hari@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22c7ab cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=dvM3yqK1JUlnHtMH7MIA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: eHkxDx8p_SX7znDth-SD--_J75DGffV1
X-Proofpoint-ORIG-GUID: eHkxDx8p_SX7znDth-SD--_J75DGffV1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX8TLdel8d7IUa
 QWFTXXB9rkXaQDj0tbzeFxl0XNtx/zTkks5w9f34zUoCakpxgRMH735XFhc371WvGfqU94XVJEl
 o/1SPFaWPeJvDkToTQ1CsUZzxS+WRG90TgTefH5TJxCnN3skqNb4xkCjw+AHrM3X4/F5/ZLPbh0
 X1+WQCSngTAHScUjKjkTQyb6RS/cF+G7rykB0gT2rT1HvR+c+GHz50w0ZfTqVLxfNy2H+VNoHYU
 Ss0H3ynzbP6IUXbeYbnZoHLwT0X02PLe78+wkByASA1FbwgOTlZzjMGrfMMlkypCCRwCTpLkTtd
 0Dpy47L8j2dTRjoeVMulZDGusVD8xgSJ1a8TEQUxu0INfGraGJe1M4I10V3egM2f91z5/5XHDsc
 VVNKEpXAbxTUbjiQzoXraAZ2FkrLkw4mK0d3+fEqqUBjGgKcH4Qv8hLNLN1DA6fXR4D3mwPKWQD
 BEL37fciZ2D4XpigXHQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX+iINkx40dbJW
 G2oP8ImosfIhSDkRjEM24MatJQRZk2feWjw7vdnKpSCwrMDBqUJI4iNInyQE2N7t7+u9atNsfbj
 xBkAXsunwHkR3Q7475QO2T67qfZJ0iU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

Legacy ICE create an ICE instance using the storage device, while
standalone ICE implementation use a separately probed ICE device. Record
which path created each instance so that their PM ownership can be
handled separately.

This prepares the driver to distinguish PM ownership in the following
runtime PM change.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index d2e1dd88219c..b1c5bd4fb797 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -110,6 +110,7 @@ struct qcom_ice {
 
 	struct clk *core_clk;
 	struct clk *iface_clk;
+	bool legacy;
 	bool use_hwkm;
 	bool hwkm_init_complete;
 	u8 hwkm_version;
@@ -576,7 +577,8 @@ int qcom_ice_import_key(struct qcom_ice *ice,
 EXPORT_SYMBOL_GPL(qcom_ice_import_key);
 
 static struct qcom_ice *qcom_ice_create(struct device *dev,
-					void __iomem *base)
+					void __iomem *base,
+					bool legacy)
 {
 	struct qcom_ice *engine;
 
@@ -594,6 +596,7 @@ static struct qcom_ice *qcom_ice_create(struct device *dev,
 
 	engine->dev = dev;
 	engine->base = base;
+	engine->legacy = legacy;
 
 	/*
 	 * Legacy DT binding uses different clk names for each consumer,
@@ -660,7 +663,7 @@ static struct qcom_ice *of_qcom_ice_get(struct device *dev)
 			return ERR_CAST(base);
 
 		/* create ICE instance using consumer dev */
-		return qcom_ice_create(&pdev->dev, base);
+		return qcom_ice_create(&pdev->dev, base, true);
 	}
 
 	guard(mutex)(&ice_mutex);
@@ -764,7 +767,7 @@ static int qcom_ice_probe(struct platform_device *pdev)
 		return PTR_ERR(base);
 	}
 
-	engine = qcom_ice_create(&pdev->dev, base);
+	engine = qcom_ice_create(&pdev->dev, base, false);
 	if (IS_ERR(engine)) {
 		/* Store the error pointer for devm_of_qcom_ice_get() */
 		xa_store(&ice_handles, phandle, engine, GFP_KERNEL);

-- 
2.34.1

