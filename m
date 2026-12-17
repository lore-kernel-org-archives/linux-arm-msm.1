Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533257;
	b=ZKpJm60xDVZ0ckK+LbdpOiJ287zUY/+DLStsrMK2o8X+XPn1aKzQpPyqZhZCXbKcrhL4
	 V1WJz2Bh13jL5xNV/bNutqhVmdHs+OADOGf+drpFFnBf96EHNfVDN2JhJD1M5iIlmRMEC
	 NvuIFqgpUTOT3V+df80nntqFl+hXNQ+UQpUJtPS9p3Iqz6vy3eyza4XE8/8kdhK3YsHsV
	 92ng3ODo0HJdK4coMtNHScZc8mLrAJdk8D7Jh0owYKTYfab1pgpv/RsHH0xrLszBCcQ8X
	 idVXqQclgI+jpjR4NeFNXnGSmGOfIk0SNDC7/jIP8M366bMXoHWNiSIz99w7edhtPkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0+7wVrBGj4RimAiQh09q9elJf6rH639eITLRawd7bpA=;
	b=23/qCVpjMUq4bY7eOynB2BVAA2WGYiUNxp5LjeBNz61FpZ2TUZQt/R4gtYBn2xQGT2Qc
	 L30X64ryzoC3P/5SWZeqd0e0hdaJQcdQ9LTQ42k9hBJW7afDEm4Tce41BkQ1l1ghCwZuN
	 59LiiTFkAn+tW/pgI8ojyGXMeowJBdbSbS6eTH0oX+gdl7BDWGw1eN3jAAtWQ4ytw8duV
	 vTMiF7LGWMZz/JEeMLxqOzu1tgyuTronMRfTc6f8Z3X51RXFIgWxSDQfr5+SmrGtNujJu
	 0egb9gh6jqgBkawbL88MT773SR0H8t7f7Ww9HovTXk76tSId3tY2zEY5JpGoKZ0OIcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZtXtB6i7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sgy9XD5s;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54449606A338
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54449606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZtXtB6i7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sgy9XD5s
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8hFh4074208
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:47:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=0+7wVrBGj4R
	imAiQh09q9elJf6rH639eITLRawd7bpA=; b=ZtXtB6i7J5HZlswurrVhFIv5nca
	Bw9YY5BkXzw04X4CQrtej7KTF3NCYmvfcCY1XV7DnstBfzR9f/3Ib+E0ICqGqK8e
	7vgaxkmGjSatx8U4DDLDDlTy4JB4iHW/HuUH1NejOG5DXeKRXNbbDy+/ee7S+vnM
	1hWsGt0ScKeGU1MkKCkHTqyKDHGl8kyEwWyPoG7TRZKQ1ZtIsTW/ELGmic6bBv3Z
	zxFUZF19s/tF/pgWpBMUNpaw053axkhTqpYo9xM0EJpUwGjqoc3avOnxtboY6Je/
	P8gLUHyGPyblKOwgiIfcSUAsV7DSmTxN+2JtIzC062rQs/ZiS5aJ+psNzmA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq693aw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:47:35 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0578f1d51so16133985ad.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533254; x=1798138054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0+7wVrBGj4RimAiQh09q9elJf6rH639eITLRawd7bpA=;
        b=Sgy9XD5spqgGq+aVs0lvzNfwFYmEWNXOQzdGzWMJSPR+JHQU4IHxHvKYEEOkvOBrFw
         tZ27N1JM3DNJohlbVc/RtCyxDDliL0uBzD+lS7FejAfsyEkl7G8HA8oVVqhN9CigFWwO
         r22YitPEC1Aqwb9f0GC79KEglcvNy4KOkIvw4Df+CaacupGKhy5hFqEi3t0CdQQoGH/k
         rgGhzncWNw4dPenHxAGgW/tqlkh+aSf7X9NtEWofNfauJjio31A0Ob1WdsFm21WDlIqP
         CNWbb8S9bLfgW+o1kq+mlgUgm/zo1DDQ6qBjaRv3m1ABNEKb6XUbyS7YXmYJWTdcTlbq
         JGGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533254; x=1798138054;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0+7wVrBGj4RimAiQh09q9elJf6rH639eITLRawd7bpA=;
        b=sLgqAM7QYsMLX+D/yyszAG81A/4gW6fVfOy6ge1NFHitHh4B2kFynFmAVs6BOiUMZ6
         RGkXkvAPLDSdWcoP1HjZcCElSnFX9DWUQV+2mMeSH+H9kWui1k97mnh/Ea5Nb5yc33l0
         6NrBzoL413Il3oxAjDbrdZa7bCTMfNP/eBACopUFZHpVW/r7R1NEsHwEgRDWQeZSjrq/
         zmeMs8ASrYTXQvLfVvHzKVi1jru2qAwKRFlpG7WcrXNJJSLFBuAPtJYhT93OIDcfC414
         pmsqyd4LkLhqcvAfdcy0hFUqOW45ahJ+QLjmWFeBy0qWjA5j4zz6BzOzkZzg3cVDLZ2k
         oT5Q==
X-Forwarded-Encrypted: i=1; AL+hErHUDDEZ5/IQuksIphUmR6pv+G9IS/CYyV0z08H4QwBKS9c0QVTNW5Ckm/jmia6kVveNSkl3z11Sf2LwCs/S@vger.kernel.org
X-Gm-Message-State: AB4q+uEAszJLeBeU4qzGC0ENGHZzEE3rNPpBycEla6iGFMfCGUkjuOgU
	pLrzrbQvnxZ3/FAdSRydMHb3p73apOL1WYtTLT3TOXS2WrqzpMzGsVXPf2X1GskipFSJ/oYeO1h
	cN3NoSds0wnMV+p9JVneZUj8HFHfW9SH3gimFr/O9MMW1tEMAFnSRtZiN1vSbsoj1ypKm
X-Gm-Gg: AZFdTZcTPi/ATNHEHoQJqWMMZftgEcfPBZIgeANNlmxnDqvV8HH3lMHwvZoQPuZIRSg
	xpa/Fu/GIoZ9D6RU9CD/ZCrRB474WOlO/zWo+hGX2QopwxVMw88yHYZHvRsrh25RledGwRZwQRZ
	Ch/kTlg3MEaXoW3B6NdsLL9mvIu6585wW+6xX7FQxMZAzZ3+qD9bUhG8xOy9t/nSu5rdhDqoIL/
	3OBxUgo567l8Bu4pEj29oDYrLYSzb5OzPCrWQ7TOOFdoKVxiqzZMmi16SdjzfNnyv8Y6hBInpZW
	cS8bM5eHxqHzHWAMXZe8hVim59trlSp5TlLN7fOgd+gP8+v4YWDvNC7Fpyy0UYOnkvqJRsqtHae
	TIRUR/5uhftbEui2t3PuVmyng5BzJ7nYdgXgiTo9AB/4EEKgtI6COuNSw9wT9E7cmL58F8WSY4i
	FdVPCGUMRoM/9Q
X-Received: by 2002:a17:902:e747:b0:2f5:5c5d:c21c with SMTP id d9443c01a7336-2f55c5dc369mr14357335ad.6.1797533254308;
        Thu, 17 Dec 2026 10:47:34 -0800 (PST)
X-Received: by 2002:a17:902:e747:b0:2f5:5c5d:c21c with SMTP id d9443c01a7336-2f55c5dc369mr14356975ad.6.1797533253805;
        Thu, 17 Dec 2026 10:47:33 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.47.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:47:33 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 05/36] media: qcom: av1e: Get the interconnect paths
Date: Fri, 18 Dec 2026 00:15:53 +0530
Message-ID: <20261217184700.2460913-6-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX27C6XfBkHZ+l
 bkJ28tIGcObuY25X1lz+5ke3BZjkk6deqk20adEUR4K9KVew1OLZWDi0H6YGeybnn8z9CEYYNWA
 VtDFksotHX36fFon9/GeOxzN2zYLoMObu9uKWpwxkjeHO4EcQmI8mJ+ACeP+Ok/RrAs4gHRWPXv
 Vw7/vimpElxpHCo48dKKTn9Lu8jqs2qQc8qM83j4x4kEf16pOzkicSenK6qkngcICTR3nc9ewnB
 uKHU04Bl0BC7EXGQxabEc66fon/TUm62E7WyNTZ1AZkUpQe+Tc6vdcnxMT5Z8NfgzMUvwvtt/g0
 Z0LuvB7DE8xN/v28wrL8sRwg2PW3w14S+hctoTG63U1jUUmoNun2dfOFO86F4zzuTSjtE1gq0r6
 kKkAnrZoVET0upqLHtJf8PZq9AUMdoJHQhwqbATqOPrtfMObkfPuKOXqAtMAh5K/K/k+2Tm9QKT
 pTLcCh8KJ+rYXMHAYsQ==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b242e47 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=uK6bkYECGZ2e_7I4Au4A:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXyhkMktFchCLE
 RZovSnayitQbAj2ZiHMGP6SDCLcy+8c+Be5JX7eLy2OakOA7I694KOHIgI+14KEvZTEb8TylBPS
 rLhk4GTc+wfj9JLdan3q5hQMp7kpoUQ=
X-Proofpoint-ORIG-GUID: CEinmTxSDbtHO3hr2Jks8knwHlLrwRmD
X-Proofpoint-GUID: CEinmTxSDbtHO3hr2Jks8knwHlLrwRmD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

AV1E has two interconnect paths: cpu-cfg for the register accesses and
video-mem for the DMA traffic of the encoder. Get both by name at
probe.

With this the clocks, resets, power domains and interconnects of the
binding are all taken at probe. No bandwidth is voted yet, that comes
with the power on.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_core.h  | 10 ++++++++++
 drivers/media/platform/qcom/av1e/av1e_probe.c | 18 ++++++++++++++++++
 2 files changed, 28 insertions(+)

diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 598b8d25be2d..3b26cdbeb9a5 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -10,6 +10,7 @@
 
 struct dev_pm_domain_list;
 struct device;
+struct icc_bulk_data;
 
 /* Clocks, named in av1e_clk_names[] */
 #define AV1E_NUM_CLKS				10
@@ -17,6 +18,13 @@ struct device;
 /* Block resets, named in av1e_reset_names[] */
 #define AV1E_NUM_RESETS				5
 
+/* core->icc_tbl[] index */
+enum av1e_icc_path {
+	AV1E_ICC_CPU_CFG,
+	AV1E_ICC_VIDEO_MEM,
+	AV1E_NUM_ICC,
+};
+
 /*
  * struct av1e_core - AV1E core
  *
@@ -24,6 +32,7 @@ struct device;
  * @ubwc_base: UBWC_RD block (DT "ubwc-rd", wrapper offset 0x40000)
  * @ps_base: Wave6 PS block (DT "ps", wrapper offset 0x100000). The register
  *	offsets are all relative to the wrapper.
+ * @icc_tbl: interconnect paths, indexed by enum av1e_icc_path
  * @clock_tbl/@clk_count: clocks named in av1e_clk_names[]
  * @resets: block resets named in av1e_reset_names[]
  * @pmdomain_tbl/@pd_dev: AV1ECC core GDSC, switched by hand.
@@ -33,6 +42,7 @@ struct av1e_core {
 	void __iomem *reg_base;
 	void __iomem *ubwc_base;
 	void __iomem *ps_base;
+	struct icc_bulk_data *icc_tbl;
 	struct clk_bulk_data *clock_tbl;
 	u32 clk_count;
 	struct reset_control_bulk_data *resets;
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index 7c8277f6ec6d..5e414890ad72 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/interconnect.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -13,6 +14,19 @@
 
 #include "av1e_core.h"
 
+static int av1e_init_icc(struct av1e_core *core)
+{
+	core->icc_tbl = devm_kcalloc(core->dev, AV1E_NUM_ICC, sizeof(*core->icc_tbl),
+				     GFP_KERNEL);
+	if (!core->icc_tbl)
+		return -ENOMEM;
+
+	core->icc_tbl[AV1E_ICC_CPU_CFG].name = "cpu-cfg";
+	core->icc_tbl[AV1E_ICC_VIDEO_MEM].name = "video-mem";
+
+	return devm_of_icc_bulk_get(core->dev, AV1E_NUM_ICC, core->icc_tbl);
+}
+
 /* Names from qcom,glymur-av1e.yaml, enabled in this order */
 static const char * const av1e_clk_names[AV1E_NUM_CLKS] = {
 	"axi",
@@ -158,6 +172,10 @@ static int av1e_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = av1e_init_icc(core);
+	if (ret)
+		return ret;
+
 	ret = av1e_init_power_domains(core);
 	if (ret)
 		return ret;
-- 
2.43.0

