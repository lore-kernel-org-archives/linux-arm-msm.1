Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644119;
	b=hsW6m6ThYjxEhGxeSp9xlkr+rWlqlESYoPvRtuw5qdqmRT5a0RpUh/gmQxYLSECDsuMf
	 rLYke83lJCjwZcop2HItXMZSNKTPU6/9iWz0AnPiYgZQ/c6lhOhQdfmxYQgMqaFmoF5fR
	 f57VmzXyAcrmgvW2HcU1q/QifZC8G04jAX5G471JwtdcCLVpWVmDcMT17pOUu12pJ96rs
	 PnKw0rAcSsPX3ATHbUMqvDvPKasH4lWv1pxKnOqKhosHHHNbWm6NsQk1CtBpq1q2VM5QD
	 Yf8E/5UFt8j3iPU7JjQRMJhvZbNApmIJlAN8gM55jbojjBJQCPsYIeOggZ8l6YCRJ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644119;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=leJhfPTELu1HmzFT6qO/qW/gXmx8ZiSaCgkyHzm9kms=;
	b=b0qEfwW5RMH+hO/KA5IoIM3FfJmPYsdeT4aPKP6+AyZfsCwrrlCRMItXx0UdWuVUtBXz
	 7Df54qcllew57JA9usW84hjPINXV7CjdwNh8V1iW6XEQUGNmgkaNYyLNDIoNHuXjGgHow
	 jDlSP8sMV8pxe5+mHFP7jG+BYGxvKz7teYJ4DhsgEscmPs7llvcDseGUzolKxVG1fJJIL
	 8d6iUSbk34WAWmFYvwoRmfr892A5QrwtVmlKwGCEXN4eyKwihk/k5a/kMIyaLaQcQlTyT
	 mRDQEadaOQF3sso2xhvcv0NA9eqwq9kS6BKVO+0IafrwecMhMZo/qH1W7/q7x1EXQpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jsvy3D8p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OnnIFza+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1EA606A32F
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E1EA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jsvy3D8p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OnnIFza+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINS7Tf2674498
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:35:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	leJhfPTELu1HmzFT6qO/qW/gXmx8ZiSaCgkyHzm9kms=; b=Jsvy3D8p8EvR+Lts
	UOxSEIfySkM2hYRfiincu39eXjCjgVw5x5HNFfDHb6uYHaBXoNzLnZPcdvmM7sSh
	rhI8STo+RnXyKa92PKcmf8lwxN4FQNjBsP5JYLYG87wz8BvmvqcOC3ZdPb+fAZTE
	2rxDwhfA9bvNcm935fVxjrj2sQBg7nJeAj9C2vAu/9q4uCAIGQCdV4A67MBLuchN
	ZVb+ax7JfE7YqrDAF8e6nJZW1TxNjLcCqxPZ2rclIZGVQg0RZe7oW2hEOXBNLzqy
	G3GPD2azsPR3QN1/N572SqMfzTjG55vSFTr0qo+o/snpJAE2CIfaY2DE9aTI7U37
	ChyKcA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1t8k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:35:17 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd652c0385bso1824161a12.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644116; x=1798248916; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=leJhfPTELu1HmzFT6qO/qW/gXmx8ZiSaCgkyHzm9kms=;
        b=OnnIFza+x1Ss6a3or025Lz8Vijio/fFlpQQkuvWcuoOKuufgJjYNnkSkshppAn/5gu
         tAsdYFqbH8FpkKMDxa24ajznmFytvdLz/g8V2KbMTdyJSDjF5IkiU1WSccsztDxTEdi2
         vdvlFyIMc57JMuGM4zyEFaXz8d6LgFTMm6Yq+T4lXOLH03umoTqhdWl9967GXiWj+hui
         1lM/2MkCmn6dPYEbINiyVbhYyr4nzZVpfWgR0jacmVAvF/DmlraCjLx1INuUkpJ92X9W
         QbfQmf4+rTz4IBq0ekbFsGYjZTNx88bud8TbM+9WydW/2uDV4ikjAFm/4qUjXnewL6L+
         hOEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644116; x=1798248916;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=leJhfPTELu1HmzFT6qO/qW/gXmx8ZiSaCgkyHzm9kms=;
        b=rjWDxC4uMlnsk2ekQjjUUbr4GHfrh3XwLvGzzVn37kcIJLx1rBBD+BeEz19+wXHSUs
         Z8uHWH/29AQOA5rGq88Ep9Kicr8DPXtCnW0eLDTPtG7gqItg3HgOQmMqIzDfEfS/wkBe
         2gqMWiDVLC7Ewswf4pe3vqFdvDtZS+a0TiSA44zf3pxH/Q7laTR8j8smK4tnfBwieIRG
         jH+OPrSIUm3AI696l0xarfmpefMMjSasK7cbLoMMnRn4UyIFHvCGv3zADG80lp/rXuxr
         /MwScXusJkpRk2qsk4ZmQ2CiufstBRanNl83j0ijxZoMGQ/y9CACdIC0Ki4jw2ixihLV
         6pSg==
X-Forwarded-Encrypted: i=1; AL+hErHdY7lyN/vGb5upa+ty2sa+dIRbeDKE30U4IgtUle0vU6PUmyJ+euCaa1LoVUj3mmOQaT4bos6dNDI1E/46@vger.kernel.org
X-Gm-Message-State: AB4q+uHHXKPOwO9AWghnxC8EPdBlK0VNTsZoLipduDisRSp+7grT3WzS
	16zuKqSDYqKPgR89rlp6hrpYQnOwDM46CuLnWKX3vqX+Nt3XGEIp+A57LIAHthYvWPFJ/vsz/O1
	ZY13N5QibXP+LKk5x09W4JThhaXflPNZrmgpKD8jL03qibkPe9wsV8o7HHSe6j1ffd2mj
X-Gm-Gg: AZFdTZdr+8+hnrtsbbxV0mQE6dhnH5Inokn+4TJIxVoutoZzrrjYtleshZ5KItF9mdi
	y7PTWc8APeJXh8zr4DfMCuCCFPQ89M8J0oRS11AgPlODxaNyMtDz4rfAFCiVa7JnCtM1lGfg5wm
	eg4cbYCOK3i+bSwOpW+hpthWrV0qIgMNJtK52e042W9OjveZ4eMExiFOYo6mB28HypGS0U/nQ7E
	k/KW/bRq1gLgTIFQ8Dl0H+YeFKlsdfUBoLm+uGlZwiTfxhlAWPnYQXWsaWWn6wxNXeU+1W3xXiN
	Lmo/6Jg9iok3kjdhzPXY7NtLJA6GQaqG/6ULy3GllWGcXG8KsD7J0PnKMZwdqQqpEFUsybONmpl
	7jE66QmOemR9q+Wtf/PkFz2aAXF6YegN+MIVm6Jp+QMsROn0z6RXQj++UhrHFQCHLaaKvoj6y/B
	mCqnP21+ytocJhbPTcmjc=
X-Received: by 2002:a05:6a20:7d99:b0:428:53d7:1233 with SMTP id adf61e73a8af0-42cd14ab27amr166391637.74.1797644116190;
        Fri, 18 Dec 2026 17:35:16 -0800 (PST)
X-Received: by 2002:a05:6a20:7d99:b0:428:53d7:1233 with SMTP id adf61e73a8af0-42cd14ab27amr166350637.74.1797644115692;
        Fri, 18 Dec 2026 17:35:15 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:15 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:40 +0530
Subject: [PATCH v2 04/13] PCI: qcom-ep: Add MSI-X support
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
Message-Id: <20261219-nord_ep-v2-4-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Anvita T <anvita.t@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=3573;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=95XHMGw8CzqUOL1m6mkjmo49ozisyg+bJjctZF+8KLQ=;
 b=qg65rB1wMg+lveN55T8bntIkbB5UNbgNhnzGMuDS1K0nm07/V5ixYYbd51csU5RpZEeXav6ED
 JhA3IuGNLG/Biv0FCO+CDZvS/JQ/DOEVBNtn3sTyWQLrrkc1ngN+qyE
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25df55 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=VkfZPzEoNDJlzTjSGh4A:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: JsWY4OuVx2s9hRFK9DpNcIHkg1d_fDPo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXx50FWBfTHGF7
 pEkbWfvnwb59JWqPnRzqlWqI/7OvMJAFz7R/BmYn6Jl+PGsV+BBU5sWtzg1RCJRrgXsvUyMhJAq
 moqGg0+8pDyRH/R/Pi2/w2mqcslco26VbsU0TW9aMXZGrAuQhbEiI8P+uVyc2W+bT7q83jbcnhY
 6HQkMGS4SHNjtNBNKGV1drRgQkxYbBQsmLAVZcU09BWcEiS83zC4Byi4RKO9QVVqVn0aYBHsTrj
 edCOx1F0MQh0DrAKJA6mbtp4FFlmU+LI1Srp5LaWdx228b98uqQl8p64KHN1eC3Bnwu8/MQgpeu
 XeEibqrjVknqi4kdHtneK2MjVrNRGCoHf49nj2RZ3jZZdyYCg1URe/KL2rL/Gh8es/SghrP0zkn
 ZUIXZtZ3KSFAclSE88lCcqmGsRZx/jj+KBls4pG+5cPXZAlXKF62dX+E4XEoMX/RqguYneH9gS7
 ot3NRmhL0zb4f5gEKKA==
X-Proofpoint-ORIG-GUID: JsWY4OuVx2s9hRFK9DpNcIHkg1d_fDPo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX+XHmOG/NOGG+
 O/G6Ouw+G06hvTM2/oIo1znK17Q7py7PszDh+mW63ts6vJH/6hiL94ksc+N2pEyrfWZ0He6JWki
 pqog6TXo5poWuvxW3fAZzlJwi6jLOUk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005

From: Anvita T <anvita.t@oss.qualcomm.com>

The controller can signal interrupts using MSI-X in addition to MSI.
Add an MSI-X-capable pci_epc_features variant and let a SoC config select
it through a new ->epc_features pointer returned from ->get_features().
Route PCI_IRQ_MSIX requests in ->raise_irq() to
dw_pcie_ep_raise_msix_irq_doorbell().

When the controller's device tree provides a "msix" region, record it in
struct dw_pcie_ep so it is advertised to the endpoint function through the
EPC auxiliary-resource API, rather than the function reaching into this
controller's platform device.

No functional change for existing SoCs, which leave ->epc_features unset.

Signed-off-by: Anvita T <anvita.t@oss.qualcomm.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom-ep.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom-ep.c b/drivers/pci/controller/dwc/pcie-qcom-ep.c
index 2d7ddf8d173f..a95b86d08be7 100644
--- a/drivers/pci/controller/dwc/pcie-qcom-ep.c
+++ b/drivers/pci/controller/dwc/pcie-qcom-ep.c
@@ -170,12 +170,14 @@ enum qcom_pcie_ep_link_status {
  * @override_no_snoop: Override NO_SNOOP attribute in TLP to enable cache snooping
  * @disable_mhi_ram_parity_check: Disable MHI RAM data parity error check
  * @firmware_managed: Set if the controller is firmware managed
+ * @epc_features: EPC features to advertise; NULL selects the default set
  */
 struct qcom_pcie_ep_cfg {
 	bool hdma_support;
 	bool override_no_snoop;
 	bool disable_mhi_ram_parity_check;
 	bool firmware_managed;
+	const struct pci_epc_features *epc_features;
 };
 
 /**
@@ -611,6 +613,17 @@ static int qcom_pcie_ep_get_io_resources(struct platform_device *pdev,
 	if (IS_ERR(pcie_ep->mmio))
 		return PTR_ERR(pcie_ep->mmio);
 
+	/*
+	 * Optional MSI-X table region. When present, expose it to the endpoint
+	 * function via the EPC auxiliary-resource API instead of having the
+	 * function reach into this controller's platform device.
+	 */
+	res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "msix");
+	if (res) {
+		pci->ep.msix_phys = res->start;
+		pci->ep.msix_size = resource_size(res);
+	}
+
 	syscon = of_parse_phandle(dev->of_node, "qcom,perst-regs", 0);
 	if (!syscon) {
 		dev_dbg(dev, "PERST separation not available\n");
@@ -806,6 +819,8 @@ static int qcom_pcie_ep_raise_irq(struct dw_pcie_ep *ep, u8 func_no,
 		return dw_pcie_ep_raise_intx_irq(ep, func_no);
 	case PCI_IRQ_MSI:
 		return dw_pcie_ep_raise_msi_irq(ep, func_no, interrupt_num);
+	case PCI_IRQ_MSIX:
+		return dw_pcie_ep_raise_msix_irq_doorbell(ep, func_no, interrupt_num);
 	default:
 		dev_err(pci->dev, "Unknown IRQ type\n");
 		return -EINVAL;
@@ -852,9 +867,25 @@ static const struct pci_epc_features qcom_pcie_epc_features = {
 	.bar[BAR_2] = { .only_64bit = true, },
 };
 
+static const struct pci_epc_features qcom_pcie_epc_features_msix = {
+	DWC_EPC_COMMON_FEATURES,
+	.linkup_notifier = true,
+	.msi_capable = true,
+	.msix_capable = true,
+	.align = SZ_4K,
+	.bar[BAR_0] = { .only_64bit = true, },
+	.bar[BAR_2] = { .only_64bit = true, },
+};
+
 static const struct pci_epc_features *
 qcom_pcie_epc_get_features(struct dw_pcie_ep *pci_ep)
 {
+	struct dw_pcie *pci = to_dw_pcie_from_ep(pci_ep);
+	struct qcom_pcie_ep *pcie_ep = to_pcie_ep(pci);
+
+	if (pcie_ep->cfg && pcie_ep->cfg->epc_features)
+		return pcie_ep->cfg->epc_features;
+
 	return &qcom_pcie_epc_features;
 }
 

-- 
2.34.1

