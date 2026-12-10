Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890990;
	b=sIPtGEdEUyCgxtf3FiFyn9ER4QLqWUyd3s4LCNZ1c3q4u3cV1k1sXZnYR6B42bC84Blk
	 zBppyuC++lNW9M8omjvgqaV1tQecRouAp+pUUAQ9SKasyBHq07aaJuI/DmjRBR9mhWOQL
	 a9K8Pkdt01Nu2ugbJbNfeJyCbDUBXGeNjhfp1dpTeiOnwmhs6pnZ/ehZHqoak7CfESa4a
	 zYrowCS8rIhy6tuh5BPscDo9vm8R98OxI8G6HQ3X4lI3ddHKWZCAP1MgjkVePXZL+KBz6
	 ZfAaaQaC6/Pxg82BqF4zdMVYlf+vLXJnm5nEgQaAKPCUA4hyBgit8W65+RMRo/u1+xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890990;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c7s29thL9ZjtlLRlK/M97hWiFsjqk+694bSGYYDxNn0=;
	b=x/mjLVUON/+cGQL3/BETzxMcKu2CEb2BFk3PqdlziLOIuhPypCAaoU6NdP+7vMaTN8NG
	 yhMk2e0hXu+eYa4uEPlSpj1H0hg9AX/y4+vtQgTKKZqu2jcDQT3r8muyT8/brRPRadqYp
	 aSJaI/H43vAzaC3eAJyWCybTGJ1xNpcwvaOKr0TtG6g9QpDpoVP2M+4A00VCWnnW0I5EH
	 jcuiqSeXxAzldBz9IRJY3HlPShLPw6EF7Aeks8VAtAlZ0eCC93UHjeGpQ3DnluoIwkMjz
	 so/1/nexjllwjJbBVsUjqO1DYkPNJiin4CIPreoMD9pbvI7mXhQ1x8c/+Psf7PSfaeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PiuRe4RU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VlEc/oo4";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC88606A690
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EC88606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PiuRe4RU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VlEc/oo4
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7dk8V513181
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:23:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=c7s29thL9ZjtlLRlK/M97hWiFsjqk+694bS
	GYYDxNn0=; b=PiuRe4RU7Io3IOr71tkqf4ZdEBWxyah0wiQoSFQVprgMMJNH1cB
	Gm2kVaOexvbu+K9Zb8OjR5LTFdJPHvnkP7wW3c6PyqxFrdwIC5BRk9b/kPVWJghX
	eauZgd13RGWHX1lsXq/X5bRzOPsj9wkyWWQU6XHRDZClP3MSiCMlXiL1j8FMpNcu
	ZUMIUxbjP5RDtSM7S4oGxB+wLBj5J31K0znzPkBRu1qHRmlGWwO8u33xQDuX0Wh/
	VvDb5M2yR+Uybm2C5zEDXMvUsSXCpxGo6VGBDHeMVOqdj/u/h0OGeVbR4+pfy98Z
	zNnNb+rEa9aEP6U1BLN5+V+/0SSL/ZW7MtQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k2u00-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:23:01 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20fbb4420so7476185ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 00:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796890980; x=1797495780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c7s29thL9ZjtlLRlK/M97hWiFsjqk+694bSGYYDxNn0=;
        b=VlEc/oo4yTLn87bQNhf7oEiGWqopYLj69gL4vm9LI8j4mKqJUH//TxaBVaKhXSu7L5
         zqcWeW5Gn+BwjNE/7FgN029FwFYBLd/DH4T2K+3hBwbATgxH7/oQU77aoy6AjUMFwxFB
         oQIrhhJtPv9khieiA7NWhgBDxhpKBb68Nu75sY7aOm8RWnopYtFGzN2FaTGC832xJBCH
         +l0sMb9eZqcNCW6Ri6p7qEPawyetqFIA7+Pb0oWUFVGqZK73X1naauP9he32+732V8T/
         wGBrr1MWkE7AOi1MrGs0P2Twj/kb21ZelYieuBdZAQZX7eJWtvsGBRQi27cRY6hwHLAX
         W3JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890980; x=1797495780;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c7s29thL9ZjtlLRlK/M97hWiFsjqk+694bSGYYDxNn0=;
        b=lZqeIfbPC+2yFiytvMLEPurXc2ysqYcWtnGriQvuTDqtZIc1kKugGtwD+L16hWF072
         bdVcBXMf089HCxBS9uXGTQ9Bw5mueD+R/IsBl64VRUoeEJTt79ogInMFtdaDuLWmzujp
         b+snCxg49nG1GzEIAVZyvM5mEvD+3FIEfJtl6ijNOmblZw6ZmcCFPH4yME6Rg5wlxQbm
         Q86eWxUP6ufBvSjtlMOXtk55rkEDO47lDnGGhDhG9NH40swaf/ollsU6tcbJSkneClDS
         XlT1GuBX9AlGn/1Kw/noLuvUXM9FT5VU12xp9EbzH4R/0hLsKtau/WBMGmMAKNwXSBIW
         hJ9g==
X-Forwarded-Encrypted: i=1; AL+hErFU3RwvjYDzrgJSSLoalHqAYhPjD6IQZtCSb+guZYHXUvBsZe39jXjM2loA/HeWdEE67dlOdovytAEq6hGJ@vger.kernel.org
X-Gm-Message-State: AB4q+uG1BVBdmh/l07MTMTlVm4fJ6XnxTCibjYQe4BA7fqbnesxTZzvP
	IvPnPLpwq/khJp7E0XV3NWFcGZLS9zNaGx/Qjn8GRheXLR1fC5HCtkK/F4DjhpOxUdBAhCilsUX
	px826LfDl9H7a3B7pFlmI+rCXYW80cZpX5UMtNgOeyM3GORv/ezE5L6yNd6C0OS4bg+qO
X-Gm-Gg: AZFdTZfDwJz7es3TkUwBKdc6VMqLU3PjrWzDslxQr/a/CzWmMmSxxbh+eJ6Cr27t902
	7AHUtD0iypxGBp9t0IVF7voZgWDL5BNNBsu5q/8BFxZ4DFCcQyO81RIDpR46xcFssXO/WdMGP1Q
	TLvMGrwrRZQ4VylEtafCFauyYy9QjQEeLzd4SegZssqXtv+voZOd0W3w3gFfGCB0WGffeyIPoqb
	Dv+OLkfOnYkA331k5U5p00gxmeJTex57T+qyXdR15N4rVeVVoRnCDk4f2TLoK17PWUI5SMxmmv2
	MNlmy0AIAR/MCXuC37Mb/TGuNj0+EMoV4UJ3BIv5QL+NXy7O5B+Xjnwwi7Y78nZfNRH/AUOsHbB
	VoQVDNBYDFYNwvphuSvb06K3wWP3qdvMDl+QxoTGft7rnkWolkAmgftykjP2thGqH69UWggTqAc
	IWNenhcNBx+H4AoE0IYkYv8ktCkyc8iFM4
X-Received: by 2002:a17:902:d541:b0:2f1:3f2a:d2a8 with SMTP id d9443c01a7336-2f457362d06mr14055575ad.29.1796890980135;
        Thu, 10 Dec 2026 00:23:00 -0800 (PST)
X-Received: by 2002:a17:902:d541:b0:2f1:3f2a:d2a8 with SMTP id d9443c01a7336-2f457362d06mr14055305ad.29.1796890979433;
        Thu, 10 Dec 2026 00:22:59 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de24fsm34269105ad.51.2026.12.10.00.22.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:22:59 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2] PCI: qcom: Mask PARF_INT_ALL_3 events on Nord
Date: Thu, 10 Dec 2026 16:22:49 +0800
Message-ID: <20261210082249.828845-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: -c_ljTSwT1smBCfrFSi5BHAVGTPEQkDx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX5SkPhQ9gz2ny
 oDTgAA1GB7y/RENXO+DtGFzPYeBv7EiqGMQEBUM9uVU6B5pZUm9p5ohUWWQrq1XG2qhDOwqHn2G
 Jxhx1lIBXK/fBuXyMgbKGCNYQhmiW9g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfXw8pcpokoH3J7
 5i9gHBCCoWCbCwHIJMNpTJcJ3Px0NEQAhKzbd+nLd9Thk1rvIU/W/JzZvZuiZc8evvRWCRzyfV9
 qMax0lT8X10aajhD711dfiprOuY+x2Z1YpBBxqwsNCxR2dB/4JynqEACqsVMm9Jf4UPdKGNHW4B
 qWbTDa0FIDc5kFxnwNn/9ORn+cZYMdthKd0DQJX+R6J+9m7C0yOgmEvEDrx0rVsvXcoleHYtvTc
 oiSHYojq/ENS0rhmVuFh5pC+5eLHXKX5Ah08gbgNJZn62R+QcmASio3U533AcJTnxXvihZoreNN
 AxjE3c9HL5YzdwfXqrZ2+7RenvjgThObrbMswRfJcYcEqS5TyvpwgCt3VDRsb2RUn7sR6d2Xq59
 LRd63FtbPoY655ixn+W/GR/n+7v0w9EyfLAfh1qi1gfI4g1/RA6F++j8JfZILALfXYi1jfKa/s4
 WeI5UnFiYi5z4ZPFgjw==
X-Proofpoint-ORIG-GUID: -c_ljTSwT1smBCfrFSi5BHAVGTPEQkDx
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a6165 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=99eW1dKVqNgVGU7KrsQA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100033

On Nord, the PARF_INT_ALL_3 interrupt group is unmasked out of reset
(PARF_INT_ALL_3_MASK reads 0x43fff), and its events are routed to the
same 'global' IRQ as PARF_INT_ALL. The driver neither handles nor clears
any of them, and the global IRQ handler only looks at
PARF_INT_ALL_STATUS.

Some endpoints send a Device Readiness Status (DRS) message after link
up, e.g. the SK hynix HFS001TFM9X186N NVMe drive (1c5c:1069). This
latches DRS_MSG_RECEIVED (bit 12) in PARF_INT_ALL_3_STATUS and keeps
the level triggered global IRQ asserted. The threaded handler then runs
in a tight loop with PARF_INT_ALL_STATUS reading 0, starving other work
and stalling the boot (RCU/SRCU stall warnings).

Mask all PARF_INT_ALL_3 events and clear any latched status on Nord in
qcom_pcie_host_init(), after ops->post_init() and before PERST# is
deasserted, so the mask is in place before the endpoint can send DRS.
PARF_INT_ALL_3_MASK is reset along with the controller core, so doing
it in qcom_pcie_host_init() covers every path that resets the core:
probe (before the global IRQ is requested), qcom_pcie_reset_root_port(),
and system resume through dw_pcie_resume_noirq().

Fixes: f75d2d64fff1 ("PCI: qcom: Add Nord PCIe controller support")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
Changes in v2:
- Mask and clear PARF_INT_ALL_3 in qcom_pcie_host_init() rather than in
  probe and qcom_pcie_reset_root_port(), so that system resume is covered
  too (PARF_INT_ALL_3_MASK reads back 0x43fff after s2idle on Nord RRD)
- Drop the qcom_pcie_enable_global_irq_events() helper and keep both
  PARF_INT_ALL_MASK writes where they were, so the global IRQ events are
  not unmasked before the handler is registered (Mani)
- Drop the code comment and reword the @mask_int_all_3 kernel-doc (Mani)
- Add Fixes tag (Mani)
- Link to v1: https://lore.kernel.org/all/20261114084700.907031-1-shengchao.guo@oss.qualcomm.com/

 drivers/pci/controller/dwc/pcie-qcom.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index a890acd3ddb1..37a279c9f12d 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -73,6 +73,8 @@
 #define PARF_DEVICE_TYPE			0x1000
 #define PARF_BDF_TO_SID_TABLE_N			0x2000
 #define PARF_BDF_TO_SID_CFG			0x2c00
+#define PARF_INT_ALL_3_MASK			0x2d8c
+#define PARF_INT_ALL_3_CLEAR			0x2d90
 
 /*
  * Outbound blocker range registers. The blocked range has a write pair
@@ -294,6 +296,8 @@ struct qcom_pcie_ops {
   * @override_no_snoop: Override NO_SNOOP attribute in TLP to enable cache
   * snooping
   * @firmware_managed: Set if the Root Complex is firmware managed
+  * @mask_int_all_3: Mask PARF_INT_ALL_3 events, which are unmasked by default
+  * and are not handled by the driver
   */
 struct qcom_pcie_cfg {
 	const struct qcom_pcie_ops *ops;
@@ -301,6 +305,7 @@ struct qcom_pcie_cfg {
 	bool firmware_managed;
 	bool no_l0s;
 	bool disable_cgc;
+	bool mask_int_all_3;
 };
 
 struct qcom_pcie_perst {
@@ -1522,6 +1527,11 @@ static int qcom_pcie_host_init(struct dw_pcie_rp *pp)
 			goto err_pwrctrl_power_off;
 	}
 
+	if (pcie->cfg->mask_int_all_3) {
+		writel_relaxed(0, pcie->parf + PARF_INT_ALL_3_MASK);
+		writel_relaxed(~0U, pcie->parf + PARF_INT_ALL_3_CLEAR);
+	}
+
 	qcom_pcie_clear_aspm_l0s(pcie->pci);
 	dw_pcie_remove_capability(pcie->pci, PCI_CAP_ID_MSIX);
 	dw_pcie_remove_ext_capability(pcie->pci, PCI_EXT_CAP_ID_DPC);
@@ -1741,6 +1751,7 @@ static const struct qcom_pcie_cfg cfg_nord = {
 	.override_no_snoop = true,
 	.no_l0s = true,
 	.disable_cgc = true,
+	.mask_int_all_3 = true,
 };
 
 static const struct qcom_pcie_cfg cfg_sc8280xp = {
-- 
2.43.0

