Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896957;
	b=vYlQ/fJGWJke6Lm68oDFtpSEFJ7PAmW9rNLjq+VaSjH1wp44t5t1kZxXkf2ku/lxIj0Q
	 VLsyX/HVcYs+JEtVoqaqaSExZSbskAZQFaClZLiZZYdav8GvtbxuHsrbwiktSVTQ9vi/K
	 0yU7RqihMpu39cH388pIU8NLNbIl8sQh5XcWWX9wm87LMwSE1p01IZiAyim2qD6Do/fXK
	 ubiGntnuyxRbGcl/bcC4lPyOHu1sjrCYzGDkBuCKJUggASTWmHouPENWL0wBZZmbvrsx8
	 02+jpjqP0LbCKiHtf9Xe0pj7vW+3XXzlBuwb1o9PRCmox2v1ZG2/8E8CJ3Lbzh8UR3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896957;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iqJFSpf7EEIsAZLziIRBwsRjNx3b7CEOYV5fxL/rKos=;
	b=jzuVjzqRIet0swZdLtBXlhKuNXmJr+Ie7HbPTEDV+Egw+BgdXL5rGLOvTVt1A4ZleENZ
	 W1MZ67CBHoyvcgf5MBk5cfOxr6RlT1ljsr6jgASAwzUICiZ4h/iYRV2mKYNVRz45l3+co
	 bGCMosFlLjdiJ59w18IIIJs5xrTy3qm4pbLfl6pmyk499Wk7VUhh9JSZCY54Ij7haX11u
	 u7VLbZCh4r7kaaN8kfjesnjYuy0OB/tgzGmc8uTvu0+WbFIBBXHbvvT5gTzqhHyOmZMm9
	 qG1cCb3iPwOLGAWL89NapYR6gWClO+gOEgIL9MtWSdR3d0OZ2aYAl9kiIOFZdP2ncdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JjUspMr9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="j9Sy+/dO";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EFA606C27B
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9EFA606C27B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JjUspMr9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j9Sy+/dO
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7Ga443135513
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:02:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=iqJFSpf7EEIsAZLziIRBws
	RjNx3b7CEOYV5fxL/rKos=; b=JjUspMr9qSpIFGVqit/oqMz/bv774h39vKEBLU
	098E8x0tgVgY6TM/RSbULt3psBi8g/YMU3N2Djy89mLMB76Hbwcp8u8u9coijEV1
	6m+cQOCUSpdNP5A0ir6q7Z4kXMqeNHR9zKJmhZXhxPSnD2exB+VrQOOoXJhX1AE3
	tzHu+WXB5dCeKTPFhAKZ1d499P3KZmHxUYHdFupUSc4+LsUDkUJ4WCAvXJbhIlPl
	/6P8jmYg/Z3W2n7Pda1L4nmA45rI3Ay/HnAHAEt7+rjpMFlUjy8JeiVyXQPiA2QC
	5pRVia0fPF7HW/I9pH96t/dtb/IOaDhSgSTSqfK2oOPGQadg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523m9n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:02:22 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f045e399acso21381115ad.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796896942; x=1797501742; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iqJFSpf7EEIsAZLziIRBwsRjNx3b7CEOYV5fxL/rKos=;
        b=j9Sy+/dODphmKI4hcy7UVHwhRp2oCjfDraEtH3AGZFU1iSXgrVt+aSGEwr9XWnZ2n0
         9GzGtdNTXLvJjKQeTe/iBW/p294+QsfxHHhVh59diEOfyGho4zry7VSoquZH28HTCZnF
         Vf6ZDdjsNSgWQ1lGPinFeVAqKauG8YMIDUnhN+OLsK7/kFnRVaCSa/5hqThG0ZTB9GZD
         Zc+1flI6D2wt+hd9b3zYZRBAJyNTsJ+snebtvPkN+lb+XnpeGIOpSS8nHpgmyd98YycC
         eXWK1ecBDFm1TykAIGKFQnhsutln/gf+fea24NXMPjNa1N1QZi2L5ycfw4gSpMPMVkep
         jEpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896942; x=1797501742;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iqJFSpf7EEIsAZLziIRBwsRjNx3b7CEOYV5fxL/rKos=;
        b=k4v6YPU0v9pbdrYtZ7WpdmSkGNjCvC7GEacNBVMtL2lWwNw95vDuELCKTgXaMvPKB2
         QeowtnC3OqVcZbc0pi69q9tvGvMTkzUoqloY5pmBTc9Ar9kH4RFK663acejToG6xtIMH
         WK2Q1flHaJ19rjDA5eR6SBGpIfmbd0YJTdNL1PUemUkC5yxoUoRBuIUfSKPTkuCG84PX
         L+UiFBanshO03bEwBmbck4nuIHs6nqLM5hbsFI5NYFxdCowiS+Lis6cjBJl51u/qDR+J
         wKWApMpSF1IPM/HQPQBOBmBB0DOpwN22KedLpobPC9e3oi8GcUybUAuzWNa2SPF/w9JI
         rMSQ==
X-Gm-Message-State: AB4q+uHBsIMBTHoJiDQravf4z0KcpsWAX/ZhKgnlxSXu85gWOAdR0/GT
	cj0qG2hjoCx9GfVq1UPBdMl/uJqd+mi84dMfnAmDJxzNiVgUTJPU+lwxj/Y+sRbZCAuOoGmVm6M
	qWQIRNdrtDY5kCdAS2Bbt6Cx/E+RAgpPNbW3rhNegZ9HsLYHvs5P6iEIEAUOgmBAPTMqUBFJ+Qj
	lP
X-Gm-Gg: AZFdTZfJkZTFkRouTUO5FEwT6q2jni9vXlKs63q/Knl+Kxm2fUJG51qQ2JxjYkN+75K
	/i7+IfbNWCeswA3RODcoGJUGjFn5S1t94S/7BWhpQoZxqEOJn6vQjhx2qgUaJGrWnS4Ac/JnKI+
	pn4qTcpwpjOcGNeLZF4oSuCYFoOfnpqrIMG+wOicI9ewFqlvv+VGah4pGEf3/iGmfozPgxt4Ani
	IxH3GY4fUOsEYBVTdrZPT8UxYLsIF7p3zUblFw+X4KDYi0So5OjEZZOqGgj3QrpYoniVqW4IaxI
	/Crnq/X8P7KWpTjWYpk0jke4MlPaGehdCyJrDO3wbLT0dI7g6znT/Fc6YGbnBm9Wa3u5KFNOFb4
	/0ySLoZy0rwMCP8U6U35/iTAQ8AbToWeUL0K6FmCe1ma3GvHixoJf35h6v5bOYOkdprDw+Dx2DR
	O/PcDXdIBeFg==
X-Received: by 2002:a17:903:468c:b0:2ed:edf:4e7b with SMTP id d9443c01a7336-2f42c5565b6mr59085405ad.38.1796896941497;
        Thu, 10 Dec 2026 02:02:21 -0800 (PST)
X-Received: by 2002:a17:903:468c:b0:2ed:edf:4e7b with SMTP id d9443c01a7336-2f42c5565b6mr59084905ad.38.1796896940893;
        Thu, 10 Dec 2026 02:02:20 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1747951fasm3361220a12.7.2026.12.10.02.02.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:02:20 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:32:15 +0530
Subject: [PATCH v2] FROMLIST: remoteproc: qcom: Fix coredump segment
 addresses for relocatable firmware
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
Message-Id: <20261210-adsp_ss_dumps_parse-v2-1-20e8c88538ff@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAKZ4GmsC/32NUQ6CMBBEr0L22xK6QRS/uIchTaWLNBFau9JoS
 O9u5QD+TPImmTcbMAVLDJdig0DRsnVLBjwUMEx6uZOwJjNghY3EqhXasFfMyqyzZ+V1YBKNQdK
 6HRtCgrz0gUb73q3XPvNk+eXCZz+J8tf+90UppLidKzyaujYtnTrHXD5X/RjcPJc5oE8pfQE62
 xBBvQAAAA==
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-GUID: 58YrneBp90Rk1ydOgGz9NffM4Bv5ztmH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX65O47Hr6icWd
 LWBrN2/frceqpGWswI3ud9lNfcF1f/OBGVcW2m+Wb7EO+lPpVzhIrzrabTo+UZw0mnHaOzpPvCO
 QXkbQ9JvPY6wdqv8XZbeQLtzqGUQhQ0pbdl665aL2MxHsmbz+fcP1MdxhPZrUal9M5DfrtmhSLS
 QFyPXrkLsfqWq2M95VKC3sSay+r+rHjseXJjDuUwBco8LGsl/nCMPdwze3UBiovPTtujO/Zmp8r
 z4ZbS+q2OTVbNWv8y+/bLyIzoVA//Yd2W8HkMU3US/ddXN1wkXmDWTYlPTXZ9Auooc30KG3N7Mu
 WZ54xVJASSUPLVjTZgGWvH3Ega8wRK7t+Lz1lc9YsVZzmkefOaTe3tzFdgDVJzqpH2myYQpRrJ5
 IIkfXShfkgo1h6tmMZX4YP0ACMHdVoymCDcEsy2EIezvVOzCwq1I/+rxnsCtsEtTVOQVZK1KODG
 WnKZ62gLwyZR4zLbyKg==
X-Proofpoint-ORIG-GUID: 58YrneBp90Rk1ydOgGz9NffM4Bv5ztmH
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a78ae cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BVzSwJXnUA1uiihHsbYA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX7d7kyixYhA0E
 Px7McOvKucbslUYphYK8krJ8Q7DUcG+z9FCqufXGBf0erFEzyJBXEtOgjmPZLy8bfxVIhKQTtVb
 ny7NIV+VuSrKdwh+7SGoyoiEVw6I2z0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100039

For relocatable Qualcomm firmware images, the loader places the image at
a runtime physical address that may differ from the ELF-linked base.
Coredump segments are registered using ELF-linked addresses, which the
coredump framework writes verbatim into the output ELF's p_paddr and
p_vaddr fields.

Debuggers rely on these fields to correlate segment data with symbols for
stack unwinding and variable inspection. With a relocated image the
coredump carries stale link-time addresses, making post-mortem analysis
produce wrong symbol lookups or fail entirely.

Register each coredump segment at its actual runtime physical address.
Update da_to_va() in all affected drivers to match the new segment base.
Apply the same correction to the MSS driver, which open-codes the same
pattern independently.

Fixes: dcb57ed43d9e ("remoteproc: qcom: Register segments for core dump")
Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
---
Changes in v2:
- Reword the commit text (Mukesh)
- Add Fixes tag and respective bug commit. (Mukesh)
- Link to v1: https://lore.kernel.org/r/20261209-adsp_ss_dumps_parse-v1-1-b8025d44d9e7@oss.qualcomm.com
---
 drivers/remoteproc/qcom_common.c    | 44 +++++++++++++++++++++++++++++++++----
 drivers/remoteproc/qcom_common.h    |  3 ++-
 drivers/remoteproc/qcom_q6v5_adsp.c |  4 ++--
 drivers/remoteproc/qcom_q6v5_mss.c  | 23 +++++++++++++++++--
 drivers/remoteproc/qcom_q6v5_pas.c  |  4 ++--
 drivers/remoteproc/qcom_q6v5_wcss.c | 12 ++++++++--
 drivers/remoteproc/qcom_wcnss.c     | 12 ++++++++--
 7 files changed, 87 insertions(+), 15 deletions(-)

diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
index 5294e327f158..eb387b9a808e 100644
--- a/drivers/remoteproc/qcom_common.c
+++ b/drivers/remoteproc/qcom_common.c
@@ -287,17 +287,32 @@ EXPORT_SYMBOL_GPL(qcom_remove_glink_subdev);
  * qcom_register_dump_segments() - register segments for coredump
  * @rproc:	remoteproc handle
  * @fw:		firmware header
+ * @mem_phys:	physical base address of the firmware memory region
  *
- * Register all segments of the ELF in the remoteproc coredump segment list
+ * Register all loadable ELF segments in the remoteproc coredump list.
+ *
+ * For relocatable images the ELF p_paddr values are link-time placeholders
+ * that only carry meaning relative to each other; the firmware is placed at
+ * mem_phys and each segment's actual physical address is computed as
+ * mem_phys + (p_paddr - min_p_paddr).  Using the linked addresses directly
+ * would produce a coredump ELF whose p_paddr/p_vaddr fields do not match the
+ * runtime layout, causing debuggers to map symbols at wrong addresses.
+ *
+ * For non-relocatable images mem_phys equals the ELF base, so p_paddr is
+ * already the runtime address and no adjustment is needed.
  *
  * Return: 0 on success, negative errno on failure.
  */
 int qcom_register_dump_segments(struct rproc *rproc,
-				const struct firmware *fw)
+				const struct firmware *fw,
+				phys_addr_t mem_phys)
 {
 	const struct elf32_phdr *phdrs;
 	const struct elf32_phdr *phdr;
 	const struct elf32_hdr *ehdr;
+	phys_addr_t min_addr = PHYS_ADDR_MAX;
+	bool relocatable = false;
+	phys_addr_t da;
 	int ret;
 	int i;
 
@@ -316,8 +331,29 @@ int qcom_register_dump_segments(struct rproc *rproc,
 		if (!phdr->p_memsz)
 			continue;
 
-		ret = rproc_coredump_add_segment(rproc, phdr->p_paddr,
-						 phdr->p_memsz);
+		if (phdr->p_flags & QCOM_MDT_RELOCATABLE)
+			relocatable = true;
+
+		if (phdr->p_paddr < min_addr)
+			min_addr = phdr->p_paddr;
+	}
+
+	for (i = 0; i < ehdr->e_phnum; i++) {
+		phdr = &phdrs[i];
+
+		if (phdr->p_type != PT_LOAD)
+			continue;
+
+		if ((phdr->p_flags & QCOM_MDT_TYPE_MASK) == QCOM_MDT_TYPE_HASH)
+			continue;
+
+		if (!phdr->p_memsz)
+			continue;
+
+		da = relocatable ? mem_phys + (phdr->p_paddr - min_addr)
+				 : phdr->p_paddr;
+
+		ret = rproc_coredump_add_segment(rproc, da, phdr->p_memsz);
 		if (ret)
 			return ret;
 	}
diff --git a/drivers/remoteproc/qcom_common.h b/drivers/remoteproc/qcom_common.h
index b0e7e336d363..7ba1e3fe1315 100644
--- a/drivers/remoteproc/qcom_common.h
+++ b/drivers/remoteproc/qcom_common.h
@@ -50,7 +50,8 @@ void qcom_add_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink,
 			   const char *ssr_name);
 void qcom_remove_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink);
 
-int qcom_register_dump_segments(struct rproc *rproc, const struct firmware *fw);
+int qcom_register_dump_segments(struct rproc *rproc, const struct firmware *fw,
+				phys_addr_t mem_phys);
 
 void qcom_add_smd_subdev(struct rproc *rproc, struct qcom_rproc_subdev *smd);
 void qcom_remove_smd_subdev(struct rproc *rproc, struct qcom_rproc_subdev *smd);
diff --git a/drivers/remoteproc/qcom_q6v5_adsp.c b/drivers/remoteproc/qcom_q6v5_adsp.c
index 23fabf4ce84d..29d7bf0ef61e 100644
--- a/drivers/remoteproc/qcom_q6v5_adsp.c
+++ b/drivers/remoteproc/qcom_q6v5_adsp.c
@@ -488,7 +488,7 @@ static void *adsp_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *is_iom
 	struct qcom_adsp *adsp = rproc->priv;
 	int offset;
 
-	offset = da - adsp->mem_reloc;
+	offset = da - adsp->mem_phys;
 	if (offset < 0 || offset + len > adsp->mem_size)
 		return NULL;
 
@@ -500,7 +500,7 @@ static int adsp_parse_firmware(struct rproc *rproc, const struct firmware *fw)
 	struct qcom_adsp *adsp = rproc->priv;
 	int ret;
 
-	ret = qcom_register_dump_segments(rproc, fw);
+	ret = qcom_register_dump_segments(rproc, fw, adsp->mem_phys);
 	if (ret) {
 		dev_err(&rproc->dev, "Error in registering dump segments\n");
 		return ret;
diff --git a/drivers/remoteproc/qcom_q6v5_mss.c b/drivers/remoteproc/qcom_q6v5_mss.c
index dd052a62b858..2e2d35817bbe 100644
--- a/drivers/remoteproc/qcom_q6v5_mss.c
+++ b/drivers/remoteproc/qcom_q6v5_mss.c
@@ -1633,7 +1633,7 @@ static void qcom_q6v5_dump_segment(struct rproc *rproc,
 {
 	int ret = 0;
 	struct q6v5 *qproc = rproc->priv;
-	int offset = segment->da - qproc->mpss_reloc;
+	int offset = segment->da - qproc->mpss_phys;
 	void *ptr = NULL;
 
 	/* Unlock mba before copying segments */
@@ -1737,6 +1737,9 @@ static int qcom_q6v5_register_dump_segments(struct rproc *rproc,
 	const struct elf32_phdr *phdr;
 	const struct elf32_hdr *ehdr;
 	struct q6v5 *qproc = rproc->priv;
+	phys_addr_t min_addr = PHYS_ADDR_MAX;
+	bool relocatable = false;
+	phys_addr_t da;
 	unsigned long i;
 	int ret;
 
@@ -1759,7 +1762,23 @@ static int qcom_q6v5_register_dump_segments(struct rproc *rproc,
 		if (!q6v5_phdr_valid(phdr))
 			continue;
 
-		ret = rproc_coredump_add_custom_segment(rproc, phdr->p_paddr,
+		if (phdr->p_flags & QCOM_MDT_RELOCATABLE)
+			relocatable = true;
+
+		if (phdr->p_paddr < min_addr)
+			min_addr = phdr->p_paddr;
+	}
+
+	for (i = 0; i < ehdr->e_phnum; i++) {
+		phdr = &phdrs[i];
+
+		if (!q6v5_phdr_valid(phdr))
+			continue;
+
+		da = relocatable ? qproc->mpss_phys + (phdr->p_paddr - min_addr)
+				 : phdr->p_paddr;
+
+		ret = rproc_coredump_add_custom_segment(rproc, da,
 							phdr->p_memsz,
 							qcom_q6v5_dump_segment,
 							NULL);
diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index ff2483529d73..8a7bbb051939 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -475,7 +475,7 @@ static void *qcom_pas_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *is
 	struct qcom_pas *pas = rproc->priv;
 	int offset;
 
-	offset = da - pas->mem_reloc;
+	offset = da - pas->mem_phys;
 	if (offset < 0 || offset + len > pas->mem_size)
 		return NULL;
 
@@ -494,7 +494,7 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
 	size_t table_sz;
 	int ret;
 
-	ret = qcom_register_dump_segments(rproc, fw);
+	ret = qcom_register_dump_segments(rproc, fw, pas->mem_phys);
 	if (ret) {
 		dev_err(pas->dev, "Error in registering dump segments\n");
 		return ret;
diff --git a/drivers/remoteproc/qcom_q6v5_wcss.c b/drivers/remoteproc/qcom_q6v5_wcss.c
index b391724cfd08..5a5c6cb31e69 100644
--- a/drivers/remoteproc/qcom_q6v5_wcss.c
+++ b/drivers/remoteproc/qcom_q6v5_wcss.c
@@ -742,7 +742,7 @@ static void *q6v5_wcss_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *i
 	struct q6v5_wcss *wcss = rproc->priv;
 	int offset;
 
-	offset = da - wcss->mem_reloc;
+	offset = da - wcss->mem_phys;
 	if (offset < 0 || offset + len > wcss->mem_size)
 		return NULL;
 
@@ -773,13 +773,21 @@ static const struct rproc_ops q6v5_wcss_ipq8074_ops = {
 	.get_boot_addr = rproc_elf_get_boot_addr,
 };
 
+static int q6v5_wcss_register_dump_segments(struct rproc *rproc,
+					    const struct firmware *fw)
+{
+	struct q6v5_wcss *wcss = rproc->priv;
+
+	return qcom_register_dump_segments(rproc, fw, wcss->mem_phys);
+}
+
 static const struct rproc_ops q6v5_wcss_qcs404_ops = {
 	.start = q6v5_qcs404_wcss_start,
 	.stop = q6v5_wcss_stop,
 	.da_to_va = q6v5_wcss_da_to_va,
 	.load = q6v5_wcss_load,
 	.get_boot_addr = rproc_elf_get_boot_addr,
-	.parse_fw = qcom_register_dump_segments,
+	.parse_fw = q6v5_wcss_register_dump_segments,
 };
 
 static int q6v5_wcss_init_reset(struct q6v5_wcss *wcss,
diff --git a/drivers/remoteproc/qcom_wcnss.c b/drivers/remoteproc/qcom_wcnss.c
index 02f38fe29f20..e826a90f4b1f 100644
--- a/drivers/remoteproc/qcom_wcnss.c
+++ b/drivers/remoteproc/qcom_wcnss.c
@@ -323,18 +323,26 @@ static void *wcnss_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *is_io
 	struct qcom_wcnss *wcnss = rproc->priv;
 	int offset;
 
-	offset = da - wcnss->mem_reloc;
+	offset = da - wcnss->mem_phys;
 	if (offset < 0 || offset + len > wcnss->mem_size)
 		return NULL;
 
 	return (__force void *)wcnss->mem_region + offset;
 }
 
+static int wcnss_register_dump_segments(struct rproc *rproc,
+					const struct firmware *fw)
+{
+	struct qcom_wcnss *wcnss = rproc->priv;
+
+	return qcom_register_dump_segments(rproc, fw, wcnss->mem_phys);
+}
+
 static const struct rproc_ops wcnss_ops = {
 	.start = wcnss_start,
 	.stop = wcnss_stop,
 	.da_to_va = wcnss_da_to_va,
-	.parse_fw = qcom_register_dump_segments,
+	.parse_fw = wcnss_register_dump_segments,
 	.load = wcnss_load,
 };
 

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-adsp_ss_dumps_parse-6d2eaa9f6e2e

Best regards,
-- 
Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

