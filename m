Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501874;
	b=G5zeOStWVkheqVvVDuboABcETEIbSm03Kh4UvttPCOrKg0x2nxMnWCe7+GTd8EJA1mhq
	 aY1HY1DGLVyiIwMLb1SyYyhaIAxtEOk/bF5Z1JTpsniz+kT3gdBxuWCyQn1geqVqGTb9Z
	 3+x8tcfMiVNEOVFZPxzuA8qv9LV4pXQ/lYHwpOSUg5ZGei1xHT7Gap3Y+WC1my8kCGUFu
	 nKld+VZrkq7LbKsrvANCqObUd5SQVoEY9gwAtfgAoJYUnQNd6VeZHvTc24YJp/xsVU8wF
	 GNxXobV2xzO1C4pzKaOgnaAyA38f5ToWhXm0+kDgIkcpqtr7G1ORjSUoNLJFx4OZDZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501874;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EDGG3jdE0w3XzNni58YLGnJBElKe2OrL098NRnuSqNg=;
	b=hs5tht9jNsbWpygdosdG9+SVL1LjwJBKgJBL9Wr2T5MPEykfEtkR1OFgUEZAiDH8yWq7
	 QBk9SqjsJGcy5t/him3gJn7wRuSgxfE2d7xQjaQ5DXSUpbuzXCP1AS4rzI36p2SHnt/ME
	 5Co6pqmkbZrVjRmjQVQEspRBXVBmvzeFL9N6+E2ka6jr5WjtbrQwFvzCSwoKA7YVhxiti
	 IW/Fewm8p6m2Fh7RaRv2vyBxZMF1Ju8Ldlr7TImt3eqf6p4jVz8RkD0PzDqm92ByESRu3
	 K2BUnAVM7z0u+9b2vK5WrsTioMskB4QlTTN1htvzKn2bDybMCTLwPhT5fS+8gYXc8ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="T9/YO5Hj";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cln863Sd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBEB606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEBEB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T9/YO5Hj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cln863Sd
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bh0I2773855
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:04:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EDGG3jdE0w3XzNni58YLGnJBElKe2OrL098NRnuSqNg=; b=T9/YO5HjqZcCL68H
	tjywCdvYXe0MJU7zNgpbomoeS6iNzxe7Frq5GHQSscDET0XyKXDFbbrR//1bUXgZ
	fX3aoWogU9bRIRDjhk15McGHXo6FiCckin9lg+aAYRBAGu2Zk+BZPQ6TpVahhUjA
	7z0R2ifE/zDuNki/dLHh/RkTDotd8iEVG6VYD34jXRcPnvUI8456JRSHwmYAvJqY
	BCdzPh58lsqfx3xQP3wdWKJybcemmiQOLQLTFR43Gaqy4GZj0WirdSum0M5wEOUF
	tkOSUjKD1VGAdaXhuCoGbWkp16qQg8iClvGaKNilDhgFMsAE6gYRQvncqvpU98rd
	jdAUTw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygnrr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:04:33 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f040c6e0ceso6909085ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501872; x=1798106672; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDGG3jdE0w3XzNni58YLGnJBElKe2OrL098NRnuSqNg=;
        b=Cln863Sd07X+VPKFkPFjatLkK+ftTna+58zWZf1kW3qaatM5ZtB/L7bYcjO/vIcLxZ
         nzuKQJGnQuVCLB5DtZ+fBSZz/WR9zjaaDCbeLNlsEooUOVp3HSiSI4rKeNOMGcU/gvLd
         +2XUeamNslkJPYpkBaJXKR83SatDx7vaKLKoiAlqkEGLjPPb8hBaqxHsMrdV7bwcCKpI
         BSveDCUv2CcKq6G09zAwrQph8PHqXS9q9AGTwcy8QsLCalQFRcwmAgsH9B4Jn38nx+CI
         4g6cHLUBzJnDgVItrTWXSH9ZFWZhk72HKlVRRSngjIqwdINlwhnp7MkbXYX2WGoUZRY1
         AJ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501872; x=1798106672;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EDGG3jdE0w3XzNni58YLGnJBElKe2OrL098NRnuSqNg=;
        b=R0CDSvWLFJNgCzZV09gOB/+CTVveT0WbyeHzI4N/t4sYyAP9qDrGT2yegDJCqLJb6A
         2PZnzzHFyn8PdEPGBplCmzn8BY6lRsM4SIS5cewdkWIoWTWRSn7hlYwLZcHT+7NNY6N0
         AmaFXgjomlxuXdIzDLh9qcGab/V1QF436n5UgvwDrve1T82YQq/8iDMW6nG6g12b4394
         isXBwhLm554yMUSCdU3fPauIavyyGm91JSKmGxBmZuN1gfEVgB84gwbbloRRcmexvHfo
         R2/00/3w8LIoUq8dSUa6kXiRSDCvIB8M4yw7zCPnYt5q+MMXi4gNkKplVUCVsmlYrqtc
         NyLw==
X-Forwarded-Encrypted: i=1; AL+hErHsUz5TIfp73cyODjzxcqpNEDRVGs/4M8Vgx0vMP2DOrjUml240U95Nj8//oS9yb4Rhv0FHH5oS1dQUFoOz@vger.kernel.org
X-Gm-Message-State: AB4q+uGKqb+QzaDFkvl7jEmxqKr//BWHcXTBuSbbwc+UCuixDMbiiIsE
	ujh4gwXDGBJjrFmhL4TOcgVwRdO+Cp/WFtbMbJecsNUXaGGJ9FdEfysPFUjyiiLErhM8Bi0XN/s
	bN9XFbJnHeWnQKRYWdt3DsZqUOfGKOJCxgxUe1bx5L1BCIf64Nu4gauEr34+aqEKlZRrv
X-Gm-Gg: AZFdTZdNcjeirbjgZvx+OMaNnrQaecTlVuW/76kB1MQrWqpoBjZluwT3Wq4E6PSIKiO
	ihsMZbXsbCqrSfEUNCgqOqA7eawDF4Gdzp88M4eSNGZBCNoWaVcMTR54GEtAeoDVT511dWCakBN
	FuhMwCodUmd8+OFmiEz1dZ0FDAZJnwtibmrHPKU+RNdyNfOgjShDB6qeume1DSS7bgrIQ95NJ71
	36NHu5csfv/n8gUIQxGm9jfrVMoa6EoDoPu5i3xXcgVU3p7ZG/Mu+jg8+IpoXjioAwYt9OTi4re
	hl0jbFbrWh0zI8TSHNx0yo4ATU3jjxTW5rgQSTLxQy7HDQRvUKp3QkhFuNVsZWMHzClhK3F35KF
	2MpG+ZqDl2FKHc7vgBfhjl3jusIxJhH8agUtFAk/RWysBjsa4SzSPoIn1z6zS0Q6T+9tJngXer7
	vj9bycpv3D5llu4gOmxApJqL41lnLKhHtMCjxs9l7A+mGZ89Cd5g==
X-Received: by 2002:a17:903:2ac4:b0:2f5:3332:7be3 with SMTP id d9443c01a7336-2f5488dc8b0mr12922085ad.6.1797501872485;
        Thu, 17 Dec 2026 02:04:32 -0800 (PST)
X-Received: by 2002:a17:903:2ac4:b0:2f5:3332:7be3 with SMTP id d9443c01a7336-2f5488dc8b0mr12921685ad.6.1797501871983;
        Thu, 17 Dec 2026 02:04:31 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:31 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:28 +0800
Subject: [PATCH v27 5/8] coresight: etr: add a new function to retrieve the
 CTCU device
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
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-5-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501832; l=2348;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=4lXN3qezWhtj9uVELdB0aePAbtZvzrbWMQz7/yskOeA=;
 b=0bH34ytsY5L/1Or72fpI85oHiA2xgrd34YCHR7IGCMeSfAzURHQxksQn0En6y00vfVc+/X3AT
 qxcABR0rYWlCfnZYefqonArMLbNqU6jROnmUuJlk20lLNgTxi0oQAZt
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23b3b1 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=FuIWbRVyn4pKkvqW11oA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfXx5V85uGvJ5bu
 RfJ9q1wo5O4krGi2UjP7O2lFDAh16MabpBReuiLbZVgyJZmAt42Zz5pBxt+4CYMjLyg3frwBm9C
 LxxEASYnkSO2FDG3wfNDEh4p0CGTSjg=
X-Proofpoint-ORIG-GUID: OfK08yWcbqFBRI6Z6J0cFj3r49xLJdlG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX3ly0YTDCp567
 eo8btXaaklb/ZlY/8N0OEBp7IHP2kIs09NtwIm/D8Wn64kmtPRfNhiOsWKnO+dJXiiPz+W6pUCJ
 FjD2UtLXg2FyUl5b0UfKTOaMsBZMouCwQUrPqLmcQ5lKlMe7dnZ87fGQmUh3o/fsCyOI+VJFJ4o
 S5TDtJ1H5L5zelN9dPqLufK+OiMkJLP/RrKNkeIX2cLg+GbsqR5W9Hy03eCtbI0khTIIJb1KpXG
 yuiyUIAW5ixh6s6ViDYDxvwN5sCPt5DHlKUwQhnRyrooRZjrVqe5JXRzoShSe0ECpgNhY82370X
 pyLsKg7ReMYefuyW6gdhr2xEkhmcXctEY1gOAXgdYS2ZkeAfMy5ZcG8aO9XaejbOV5sSoOjxui0
 4w39GRCHhHStVDT42KZJ1B0iSMlfDe2c4yss+32ZRZLnrJKD4qq+44mbMXuQp0ahqAM0UzgSNxU
 WXYImjUkzhO5MxBcG8A==
X-Proofpoint-GUID: OfK08yWcbqFBRI6Z6J0cFj3r49xLJdlG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170039

Add tmc_etr_get_ctcu_device function to find the ptr of the
coresight_device of the CTCU device if the CTCU device is connected to
the TMC ETR device.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 24 ++++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h     |  1 +
 2 files changed, 25 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 12384109fbda..569616f22999 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -865,6 +865,30 @@ tmc_etr_get_catu_device(struct tmc_drvdata *drvdata)
 }
 EXPORT_SYMBOL_GPL(tmc_etr_get_catu_device);
 
+/*
+ * TMC ETR could be connected to a CTCU device, which can provide ATID filter
+ * and byte-cntr service. This is represented by the output port of the TMC
+ * (ETR) connected to the input port of the CTCU.
+ *
+ * Returns	: coresight_device ptr for the CTCU device if a CTCU is found.
+ *		: NULL otherwise.
+ */
+struct coresight_device *
+tmc_etr_get_ctcu_device(struct tmc_drvdata *drvdata)
+{
+	struct coresight_device *etr = drvdata->csdev;
+	union coresight_dev_subtype ctcu_subtype = {
+		.helper_subtype = CORESIGHT_DEV_SUBTYPE_HELPER_CTCU
+	};
+
+	if (!IS_ENABLED(CONFIG_CORESIGHT_CTCU))
+		return NULL;
+
+	return coresight_find_output_type(etr->pdata, CORESIGHT_DEV_TYPE_HELPER,
+					  ctcu_subtype);
+}
+EXPORT_SYMBOL_GPL(tmc_etr_get_ctcu_device);
+
 static const struct etr_buf_operations *etr_buf_ops[] = {
 	[ETR_MODE_FLAT] = &etr_flat_buf_ops,
 	[ETR_MODE_ETR_SG] = &etr_sg_buf_ops,
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index e94bd74e7c08..6fc0b136bc05 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -476,6 +476,7 @@ static inline uint32_t find_crash_tracedata_crc(struct tmc_drvdata *drvdata,
 }
 
 struct coresight_device *tmc_etr_get_catu_device(struct tmc_drvdata *drvdata);
+struct coresight_device *tmc_etr_get_ctcu_device(struct tmc_drvdata *drvdata);
 
 void tmc_etr_set_catu_ops(const struct etr_buf_operations *catu);
 void tmc_etr_remove_catu_ops(void);

-- 
2.34.1

