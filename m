Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398395;
	b=I2g4BJ3qfbj9cgp/QnyWmeUULtJKG0pdVELUyvI30Liykq4p+1VuhYGLm76iUllwvvk5
	 HX55BDKgwV5Phl9GPD+Gr1vdl4ES1jnzCYt8CJIYzWnVhkgkPsgvaxbJF7q2u8TLNF1vO
	 30q8KtlniwvhXCoEuCxnrUfg7q0Pu9gu3OFMrEMy0lW9pU0kSNvSFle4hP1qEurWoZtO9
	 RVpblczsaOsByVTMuaIaoxcIqyYoRd0bwhZDjrz004PxGRL6MwmHbTEij+slpm0qManCd
	 mV65F/rGrNf0bTURW5+f+cy1LzLBsl9x5q9h/+muW1T8xAAGN9wUQ4L+IYikl7M3MPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398395;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G5LNK9NF0Kpr89zQ4ka9qCWhEyGTgd5dWPdm+hht/Uk=;
	b=j3bb4kC6n1WoUpIo8BPZK36cyqB975t7L28Ii2QAkxAuLWSID2kohFum8Pr2wjDBdth7
	 MjzJQ/UsW2MuKjkvIaa0DVFoUlrbTy6QjbjFL58G6NgW6py2fg0j5X9UjkR4Y37qnsPGJ
	 5zL9ZXOLx1fpmIo3QSpnKVg7YnArfuDLH5p/OuMQtWL/ScZ3e7KsZDzSdUFkhfq1ONNQm
	 +he3Jt5u28QXI2x5wmxL1qLcIW6hWPOGaBhKFVI/gl6N1N6rpCkpNLsrdVYmonn9wnUtN
	 bSRJ2WeWe2LeCC5OCNRNlN+MoJuj4Kt9BvrolZN+1QSG5C/EGO/bUlQaE8VY7e6a94w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBrNpwvk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SrxXL5DI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D8E606A33A
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D8E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBrNpwvk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SrxXL5DI
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bMQ92549625
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:19:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	G5LNK9NF0Kpr89zQ4ka9qCWhEyGTgd5dWPdm+hht/Uk=; b=ZBrNpwvkYe/XUD37
	ZGMkxmgLylmlzWbFXR+8t9mR6FBotHFZYQKI1EcDs77tw8FQf6ucWlAtNR/+9riv
	rItQ0N2G9Szlh2LOVRtUna3tR62B1vZkV1gD+LivQvQwJcSG/zzjw3WrO3JeQed9
	lS3iJI5GaSFD04ZWpLk9pbjj7OMVshd62c1pgyMJVPhqcEE/DVAZwpqRtYQn85Is
	b6XoTP4Q/VyKl40pARjkxqExAAJIvlzSAC+csgfgopjJK5vTRGwGMpaR5tmF/91T
	0FPzQaRc48S+XK/UoDpY7Xj/h91SBZ0co3rp5vdYZhgtVWgaggmGDkJZUa6cX6MJ
	peTDnQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh0ud5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:19:53 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so1206621a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 21:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398393; x=1798003193; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5LNK9NF0Kpr89zQ4ka9qCWhEyGTgd5dWPdm+hht/Uk=;
        b=SrxXL5DI5WW4LakJsNqhvpg45NdosISrbCozgEZ+PdOrzAkN/dZOkoMWB1SXrkVKIS
         7ZDYTNBP7Che0QMkb5I/kN+K3RvA8+3ssM6GbjZJLGX7gGJP6q+/WVOpt+GOz8hseLbL
         CLNn9Bnbt8dzCnXDi/Iop2w62ZaCycJO2Gkn0nI6arR7VdWFSEtdMHRJJ0rI3WpjwBB0
         TjeASwODT4vgUM9NX9dSWfbLb11Oa47W/A9/R4YkMvekV8X3GymC/OOPVFMiIW952K+X
         q8xgt8QCEULBw0itEj17YBMgChlWmKJD8oGMuMkS3ImY9mLYhanCyKijCojPPUumm31k
         +CEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398393; x=1798003193;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5LNK9NF0Kpr89zQ4ka9qCWhEyGTgd5dWPdm+hht/Uk=;
        b=RaXXHTkjjRVjxW79ZJUNcS+eCAaHv9v3D452vZ2jHAFPa0gT5Nh0hUcostqoydsw6R
         NKbvUvFohkI4L6RskS6N6pDq10OL2HvqWrvBNfkaq57tzPjeCylh5GBXQvN3mhkVrG9g
         zF7ujRWBAyqhOKKDHgwlLgoh8e+ksi6jW7HpO38zuZuim0Wvj8tPOsroA9Oq7idzgvEL
         37I1+rP3ViRXbLRFjrmoyIiHrg2jpyIcjKz0aFlWUcrKCvOnhhCeK3iOElG3109OvGLh
         z6TYYfdK7m+RMsxWGiRW/gRMhPUo+zL0w4WnbwDh5lBTYdGSqwXWsbTCSOPO84pvLBIB
         mSxw==
X-Forwarded-Encrypted: i=1; AL+hErG4nLwotLzokFWBjPVKjmLRzu12ZUIdDH0DvHPj5ZZtn8fGY9SNoT1f0EXCNcjaCpQVERJ6x4gZW6QPhuCo@vger.kernel.org
X-Gm-Message-State: AB4q+uGKaISIPCgZ98QWllrlB9XvodUfq+Zqakqsiu1kwhePFyKZzljd
	2Di1p7Zx3O3Lt1tJWdqhEoud0gf5VdKpAyJGskKZahjdlmoS/57qjq+uxwx9/QH/7w1WUMw7o+L
	FW9HCUT0MDdVj1Yn3KaE7aRE05rZP5n945QaAbFmLcT7pK9kQOdDA4+FKggPNBP1xMVF1
X-Gm-Gg: AZFdTZflmr3frj4sA/rVNhCfPCkolxEFO01FpnDMj8czGdV1IJxMJZ84QHM9l8aOo5E
	3947FLeTtaRMEmSOQq3vAdtxGtZVj4YZNYaFSvMtxZL7hhHUSvqs5nXpgifDVjUaSdeXXoVfAh/
	krQHktoVZHDAlSO8IV+ucn2A4a3A1DU5St1I6ZsBsxX8MPhr+aX2L20k+QaGW6wspIRlDOKTpy3
	/Tm7L0ff7zusS37huEtuiEyoMqNrZFWQ3/FUnE7hbhq9uoas78qyAE+WLN+bB4HRYlLGUtRGiik
	vnjhVO4TPGuqa8Hg8obZt0UdzOX5WXh0f8eopwcr3AZP2K+0khkTeps6Sk3GajDxOyxgWKiVWY1
	F9rOvg1mSvkMLDmitwvmxQI+v00vkGknpFmzF8eQr1UIGOVLoD59ko4JVu1rvuPAA6qYWA+j87G
	Y5Dg5gZgN0VGxYwE5TtsF2BXBvi53GeeVxW8YnsESHmH70/Vtgow==
X-Received: by 2002:a17:90b:1dc7:b0:3b5:7d1d:883d with SMTP id 98e67ed59e1d1-3b94c9ea93amr761040a91.39.1797398393147;
        Tue, 15 Dec 2026 21:19:53 -0800 (PST)
X-Received: by 2002:a17:90b:1dc7:b0:3b5:7d1d:883d with SMTP id 98e67ed59e1d1-3b94c9ea93amr761018a91.39.1797398392621;
        Tue, 15 Dec 2026 21:19:52 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.19.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:19:51 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:55 +0800
Subject: [PATCH v26 5/8] coresight: etr: add a new function to retrieve the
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
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-5-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398355; l=2348;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=6aRdXEKlHDlIfrZPFddCCOo1sATPSExuLAVL/zD66s0=;
 b=6o03fjXHKctSkyZYyquOEtIEv6UAQ91MpumCSZ8Icv2QZRI3Qladz+V4h4j6IxluKXZMbl0Dl
 afGy/WHkyimCjdvsXZExxI83qTShdSb4TXCvfGT7gnSy9kFDOugsG8K
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: OV_skJ7KkAb3GnFVUgnsLRJqJVNu7DM8
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b221f79 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=FuIWbRVyn4pKkvqW11oA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: OV_skJ7KkAb3GnFVUgnsLRJqJVNu7DM8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX4VgweQCen1/L
 nkk4uOzHNJurbFLSRCb0UOJxV409syyVmCRv7ZA5JyW8l4C5W4aQm7UWwUvPrFLswRC0YDBuFs6
 sCwF2eZSlf2fL3Ozx5ZWyJUl6H6ehPY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX4YlPLc/2T5u8
 aeCMC3fG3GSd9AAdMIurc3ccUFj6FTqXbmZc12+I8tq5YS/LiHoJMcstZeocqKtfTyiv6t8aZYE
 gSumLVytHY5EEwEBO7A23M5oQqZpudI4r97ksgCvdOx0/F5Xa7FXq52acPeYvAN5aZKaje1lzLe
 iQlkjTPl5Rd+LvAlZBQFlcd/pEuX83Kaq3ACTvYK4dqSlSuEae7tQmD4Y3yVMQW5p/Q3Jw2r/5M
 0mizFS+qXA1bN1//3RRqERiLDkaakfLWc/xTewmZctnwKNXEin64tIrs1qtrNFsvHaYHMBffPWm
 7HOUGa0QtTXzWhtLIKzyXIT05KTPY3Xr+qEqas17n+atLCb8UnMcqnw08vMvMu7hOhvy1vqyodP
 G4amvNKQRwkmc+/jUW6jhjsj973KH7BOSPEaixGU75ZdU35v84FlRPHBpMZ68AK8xFil0l+0WVk
 FzwWS2pNAgu6b2CxrMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020

Add tmc_etr_get_ctcu_device function to find the ptr of the
coresight_device of the CTCU device if the CTCU device is connected to
the TMC ETR device.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 24 ++++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h     |  1 +
 2 files changed, 25 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index d9073d3890a2..73310a44eec8 100644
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

