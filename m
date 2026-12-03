Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300591;
	b=pseNCUgf3JLQblj8Vx+wM0GSSNTUzoXpx5nkU+6Ja/kd84ZEOeXD2FgwEDq6OtX3TQe3
	 XsAd/yFKQjFvJnq+Waqzhw9FowvDAk7aNjNgt8zPGuabl0EXUkx+vanZK/CBFKXfuHLr2
	 kLF9FNdFCihxaCnLFGyONxXYbQ5D6VnjmD+w4p4+XyygHvdM6YGmBBZXCpNuGYoSLzheA
	 3mLIz/f2z9H1xpbZ/blNMWzCiFPj7kw87TFfHuWQfQT+esM+BThavFwUNozR9Khs3aH/1
	 PB/ncG/kKRZwatxEa7Q48Hs23kQTAWp3FwwuLyxQNmhFnIQf8ETQrwhhIWPnEpt4lfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xD7HdFGParrgV54yLYp33xNog3vH236Fr3L4ZbQ5oO8=;
	b=BG22IKqoMBRO9NphdkrHasQJtLKuH+qtLO2xDU0f8ndpfZXS65lO0sEAaHe0QgNHqh7/
	 NoQWUTYmzD+wFvttsPj0/aOtJ0H2O41FUtwBWQwrUmK6SDmEG85bT1SzdjM5x69k0A1cr
	 x4f4ih3Zn9d2+PxXOtZpqSn5vYJGyF2O+9ouZpqx6//Cg31z/8q+5AulLXXyqenOY/zdI
	 /EuM+5T8jjrNxtyIdmQo7g1Xuad1iiGFWsgwyplTvDSyZKqumyQwpZYc2+QeF+4ZJj9I6
	 H52vTVHkAJur+O0OA+nFFe5+UqIKTwID22VGYoNIk66Q66mLzkLL9+jib2nGDPSxklg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f3sQPvTp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=acOuXjIM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33A4606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E33A4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f3sQPvTp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=acOuXjIM
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGE1b3603766
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 12:23:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xD7HdFGParrgV54yLYp33xNog3vH236Fr3L4ZbQ5oO8=; b=f3sQPvTp3OydA6FX
	Xxfy9ZLkbCr2/NeDi2/rocAjKZD5jz66AT02/43irIPH+Fp16wzOiSN60wgBwpJf
	5ZJKR/8RNlViMXf4EEHldW/CqTFs7wfNEpaMmi+MNyCVlWVPmd1dX/m1LWWGMNP0
	h73d5sUL/NtS2u4MIu6dfeZ5xa11gjT4qQE2lNoLRRzgf+FFPNWnmOCVhc6p7Oib
	3pDRL8O4ACWkgkEymFskraFbpm9wnirsF+kKpK8Rog9ckNpyODvYDpIVA/7OS+ZU
	jF7/m97w2VE+QlIjBy24Rht04U2d43ebxwtQQJzO7OCo0r3kmIH1cj+RRHzTKBOY
	2MrcSA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c997p4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:23:10 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so8445200a91.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:23:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300590; x=1796905390; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xD7HdFGParrgV54yLYp33xNog3vH236Fr3L4ZbQ5oO8=;
        b=acOuXjIMJZ1PaWDl5TNdNNmG829uP+zODH+fSs/+XrHe6ghJk5KL8bDKdFICHZf9JZ
         jW+/XCPd4hxDyhK7VoexSytmKXMjZiUCnjMGhCgr1n/apgEIed3G0NF5w6Z7asRCHuSB
         GwFGYHxT9IUpOxnPzM7dv0MAqBzQcTpmyMmBfoHtAL5bEnMLIW3LeXD2apXcI+uatasB
         GWxk4+pP/63Dvp58jfd3TOsnw4YrAWyLw5bbiHXw+RcbIPYSn93/MK+70ZdplaZKG/Jf
         aorxatQHQI5wmfFLRxK/LMJ2iznOYSqAuwDtn0ToMF4L7tDa1J6ajvroC49QkkLGU9hz
         X3Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300590; x=1796905390;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xD7HdFGParrgV54yLYp33xNog3vH236Fr3L4ZbQ5oO8=;
        b=bvxITxHXT1siG7ZcUKxeKb2mZGqrEGqY8U7gQGw85CzntUTRO6xBdCZ9B5AKQR+tcb
         lE2Y+GsK8AB9e1065gfnnIvOJd7vlqWWnmeGqk9a6xhygPHkqItwZd0XzhPBKHG22wJA
         zWIGXMY1P5yMCmd0B0mpo+O9tuz8c3CqM12yD2sOlDIgB2JPnvl+pYFtDd5A1uV5kHn6
         BhF+t9RQaHgR3Ob/6vTwY3SAYkNq5luG6QTwsf7i8cQCLNd/hwh6HM7H4RYhpdD29iUm
         aerjaZ6z170tLytd/3WpQEzjKtdTi/za23amYygfpazYlgAZR6oJKCrEZuHFCgact8Nu
         thoA==
X-Forwarded-Encrypted: i=1; AL+hErHxTtLRm6y1KhQZJ+Mzn/JaU2i58dKQTRfuPyYzY5N1f1fKcunn/Dhb58tL0WmM488WpRYRus46Bmg4i5w2@vger.kernel.org
X-Gm-Message-State: APuU4Z/j0LkHcdPaYjCHFLJgB7hQJot9Ej5i9x+eVYGda/YRQx4/frJ7
	U4L+K3yklH1QEtf3Xe59AeYHEcXiwVfwtZyqHbLGgzxknHPpkp2KkjBPDJJtA6MTfHmB2zIfPWU
	KWssUlRrO74WJuL/OytHasBYnyR7ggq683oaawJcIc63Icp3zDJNhI2ao5sb/0S11bjrF
X-Gm-Gg: AZFdTZdnrg/j8rqOxZ334beq41MJ8JmJGLnSatalvCCte1sgOov6/o1/Dw4f17GPHWc
	KxPbKtcvUV/xC+nTjFGJKd3r1vrGF9yVOZqOfdDkUIWi6uSo7wJytCw12GXWmAha7UvsnZ4OYma
	G1NJ+cFIs+QK2taD8lTQFBhw03q0YrdCTBCT9dVttamsfg1EUP1OBu7PLiU7P8YHPWTlgPdSE8S
	HmabfIdYe6Lpp82ExB+pwlRb1oj2tkVvDlZioCVssw4SLmjxWEr+t5tQEyn0Rr9Ikc0JzJCV3hy
	y2WM0UNyGtnUKWpfwVLPXbmMPAzWAhNG63toqOiqLh0uwQ48+jppPssy2iTpQAX9ShpkUddr7qp
	0kEZXzMOo58b/2UiJpxVW6yW3Uwp26Kqtl93nR6A9zoYug4Vo6DS3G4oyoR9RrJYAaIOdUQK/i0
	Hka86oIw==
X-Received: by 2002:a17:90b:3e81:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b41c92a1cdmr40942478a91.26.1796300589411;
        Thu, 03 Dec 2026 04:23:09 -0800 (PST)
X-Received: by 2002:a17:90b:3e81:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b41c92a1cdmr40942446a91.26.1796300588908;
        Thu, 03 Dec 2026 04:23:08 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.23.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:23:08 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:25 +0530
Subject: [PATCH v3 4/6] soc: qcom: ice: Add runtime PM support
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
Message-Id: <20261203-qcom_ice_pm_enable-v3-4-86f79ce468b5@oss.qualcomm.com>
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b115f2e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=imgcadgUv0ZqNOYUEoUA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: fMzto76_CVZa8xTjMfrU6zMslu8JmIPF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX2MZoebs+jniS
 Lj8OAhaKU69rL+QexXzc9PGxNP9ch8ZE5NmOSfDG8a2NSN9qQAmCFjE/bZUjhyeqd6+vnEycnKA
 FznADEfut1hD5Q/QgDaURpYtSp70T6w9IBHu/Tscrqa/qLGz2e5u7eS6ETPMmm/SeUEKUQP/8c6
 M8l7tgNcVMz00BptSVg3N9lpJUVMvEJNK80jtAXSmfJc5GbneFqDe+LecWWdKMmBdhYapfEyz7B
 HTK+VFPyJkgf1xDG/NcVKybQqyWsQXnugYiENy8U6poyeHTxZ2VPJMg3sFrwLo7bUCow5fMkLFk
 o4m+wZXoSILppLDepsrbUk90yVIg9f8tsCT9GnYwAMU8TZyTC8EA4aVXbcu3DV+abqUTycXLVCD
 oRDLiy6ZrvCXScM+157e0vBlwAs69a98svIyqOwQBT0wk4xTVznD36IX6iznRVbHrb0R4ukJQLQ
 kWfIImq+0Ivp5vmf6mw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfXzarR8Rgqilq2
 H/NLVoc1aw+ydA4oeCU3DkxtQoYwoShgnpGlkrU0AHD4TlGYs5HpO9S83EktkyvuE6Of/p9gCGE
 N5kL5HgQEZR4gm7MT3f7eLA2RfRSX3k=
X-Proofpoint-GUID: fMzto76_CVZa8xTjMfrU6zMslu8JmIPF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

Ice driver currently enables its clocks during probe and keeps them
prepared/enabled even after probe is complete. On targets where ICE
exists as separate DT node and storage consumers reference it through
"qcom,ice", leaves ICE clock voted while the system is idle.

To mitigate this, add runtime PM callbacks to gate the core and iface
clocks. During probe, enable the clocks to read the ICE version/fuse
state, and then disable clocks and mark runtime PM state as suspended.

For legacy binding, keep clock ownership with the storage consumer dev
as it created the ICE instance.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 73 ++++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 62 insertions(+), 11 deletions(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index beeaa6708206..ea4a79c98b23 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -16,6 +16,7 @@
 #include <linux/of.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
 #include <linux/xarray.h>
 
 #include <linux/firmware/qcom/qcom_scm.h>
@@ -316,7 +317,7 @@ int qcom_ice_enable(struct qcom_ice *ice)
 }
 EXPORT_SYMBOL_GPL(qcom_ice_enable);
 
-int qcom_ice_resume(struct qcom_ice *ice)
+static int qcom_ice_enable_clocks(struct qcom_ice *ice)
 {
 	struct device *dev = ice->dev;
 	int err;
@@ -333,6 +334,24 @@ int qcom_ice_resume(struct qcom_ice *ice)
 		clk_disable_unprepare(ice->core_clk);
 		return err;
 	}
+
+	return 0;
+}
+
+static void qcom_ice_disable_clocks(struct qcom_ice *ice)
+{
+	clk_disable_unprepare(ice->iface_clk);
+	clk_disable_unprepare(ice->core_clk);
+}
+
+int qcom_ice_resume(struct qcom_ice *ice)
+{
+	int err;
+
+	err = qcom_ice_enable_clocks(ice);
+	if (err)
+		return err;
+
 	qcom_ice_hwkm_init(ice);
 
 	err = qcom_ice_wait_bist_status(ice);
@@ -348,14 +367,23 @@ EXPORT_SYMBOL_GPL(qcom_ice_resume);
 
 int qcom_ice_suspend(struct qcom_ice *ice)
 {
-	clk_disable_unprepare(ice->iface_clk);
-	clk_disable_unprepare(ice->core_clk);
 	ice->hwkm_init_complete = false;
+	qcom_ice_disable_clocks(ice);
 
 	return 0;
 }
 EXPORT_SYMBOL_GPL(qcom_ice_suspend);
 
+static int qcom_ice_runtime_resume(struct device *dev)
+{
+	return qcom_ice_resume(dev_get_drvdata(dev));
+}
+
+static int qcom_ice_runtime_suspend(struct device *dev)
+{
+	return qcom_ice_suspend(dev_get_drvdata(dev));
+}
+
 static unsigned int translate_hwkm_slot(struct qcom_ice *ice, unsigned int slot)
 {
 	return ice->hwkm_version == QCOM_ICE_HWKM_V1 ? slot : slot * 2;
@@ -579,6 +607,7 @@ static struct qcom_ice *qcom_ice_create(struct device *dev,
 					void __iomem *base)
 {
 	struct qcom_ice *engine;
+	int err;
 
 	if (!qcom_scm_is_available())
 		return ERR_PTR(-EPROBE_DEFER);
@@ -599,25 +628,31 @@ static struct qcom_ice *qcom_ice_create(struct device *dev,
 	 * Legacy DT binding uses different clk names for each consumer,
 	 * so lets try those first. If none of those are a match, it means
 	 * the we only have one clock and it is part of the dedicated DT node.
-	 * Also, enable the clock before we check what HW version the driver
-	 * supports.
 	 */
-	engine->core_clk = devm_clk_get_optional_enabled(dev, "ice_core_clk");
+	engine->core_clk = devm_clk_get_optional(dev, "ice_core_clk");
 	if (!engine->core_clk)
-		engine->core_clk = devm_clk_get_optional_enabled(dev, "ice");
+		engine->core_clk = devm_clk_get_optional(dev, "ice");
 	if (!engine->core_clk)
-		engine->core_clk = devm_clk_get_optional_enabled(dev, "core");
+		engine->core_clk = devm_clk_get_optional(dev, "core");
 	if (!engine->core_clk)
-		engine->core_clk = devm_clk_get_enabled(dev, NULL);
+		engine->core_clk = devm_clk_get(dev, NULL);
 	if (IS_ERR(engine->core_clk))
 		return ERR_CAST(engine->core_clk);
 
-	engine->iface_clk = devm_clk_get_optional_enabled(dev, "iface");
+	engine->iface_clk = devm_clk_get_optional(dev, "iface");
 	if (IS_ERR(engine->iface_clk))
 		return ERR_CAST(engine->iface_clk);
 
-	if (!qcom_ice_check_supported(engine))
+	err = qcom_ice_enable_clocks(engine);
+	if (err)
+		return ERR_PTR(err);
+
+	if (!qcom_ice_check_supported(engine)) {
+		qcom_ice_disable_clocks(engine);
 		return ERR_PTR(-EOPNOTSUPP);
+	}
+
+	qcom_ice_disable_clocks(engine);
 
 	dev_dbg(dev, "Registered Qualcomm Inline Crypto Engine\n");
 
@@ -753,6 +788,7 @@ static int qcom_ice_probe(struct platform_device *pdev)
 	unsigned long phandle = pdev->dev.of_node->phandle;
 	struct qcom_ice *engine;
 	void __iomem *base;
+	int err;
 
 	guard(mutex)(&ice_mutex);
 
@@ -771,6 +807,15 @@ static int qcom_ice_probe(struct platform_device *pdev)
 		return PTR_ERR(engine);
 	}
 
+	platform_set_drvdata(pdev, engine);
+	pm_runtime_set_suspended(&pdev->dev);
+
+	err = devm_pm_runtime_enable(&pdev->dev);
+	if (err) {
+		xa_store(&ice_handles, phandle, ERR_PTR(err), GFP_KERNEL);
+		return err;
+	}
+
 	xa_store(&ice_handles, phandle, engine, GFP_KERNEL);
 
 	return 0;
@@ -790,12 +835,18 @@ static const struct of_device_id qcom_ice_of_match_table[] = {
 };
 MODULE_DEVICE_TABLE(of, qcom_ice_of_match_table);
 
+static const struct dev_pm_ops qcom_ice_pm_ops = {
+	RUNTIME_PM_OPS(qcom_ice_runtime_suspend, qcom_ice_runtime_resume, NULL)
+	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
+};
+
 static struct platform_driver qcom_ice_driver = {
 	.probe	= qcom_ice_probe,
 	.remove	= qcom_ice_remove,
 	.driver = {
 		.name = "qcom-ice",
 		.of_match_table = qcom_ice_of_match_table,
+		.pm = pm_ptr(&qcom_ice_pm_ops),
 	},
 };
 

-- 
2.34.1

