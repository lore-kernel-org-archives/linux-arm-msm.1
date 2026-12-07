Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654681;
	b=iiFGWwJ+zYzjp7KLngpnSwMLv//atbahMf+8CIakSmusZ4yA7VNGnBtqSIhtwtRcFgT9
	 kSd95gL4aWf+cA8WbLZCoxpSW6xmvBmatvf6jXZ1caP+fT3cjFmVCzTH5632zr90zDd0e
	 1UmoR7KgjNCDQlxBL7+kPGIcOJi6ZgXMlhrNzpPRzaWu2jrJedlnTlvF30zcKtvuucI4B
	 i7Zvgs1J1b0mUybg5GDNxIzH4dfUXmB2AX/KDBva3db6q8sEMIyfoj9X0OTbdAA/gwaVy
	 wnKU8Z7ivONreJyBFJ7JZN4UkNKpVQYLtR62I7UA6OehpdnA2gxL5wnCQkjPztiqQfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654681;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mAu6PB5kWHcNVcQEaGqiwNSfKU/xMLCtmddrbOXbcpU=;
	b=GREahvJbJK0i1Uz4WT8105BaKt/kZC/1/tJHPSJQHC0gyTWxNLdD/vl2agXmrt06o0TR
	 wmDvFs2bmf1fAOhAQufAmoI8ZY2SHRAcemybcx3D9vaoBxTLqhM5HCVW2Fl1hLPrCI7gX
	 zCGG4xD+cGTcAhtAg3Av0LgQOYS/gxJbTptiN1qPA6SgAp481CflSys8Vltxv6dMAgvdn
	 7u9troDez31imyelQ2H7cMtYONmpqIHtAyb+uRZ9Vr90p2r3tOMFSerg9RjhIHnsCGouA
	 cEx0Gvnyx34KMgPmPU3ZjweUu/xIQ8l/Bz0HnVfXh68JoNKngZCA2dX5UE0ytmwXLAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VH9DQZjT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="LTKe/qIh";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C236606A322
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 14:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C236606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VH9DQZjT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LTKe/qIh
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQA6J4162314
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 14:44:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mAu6PB5kWHcNVcQEaGqiwNSfKU/xMLCtmddrbOXbcpU=; b=VH9DQZjTE3jbK7UF
	iFFh7yDYegBqS177OuCxNtD8grRGCsYgERnZJbqrg9xFiWnG95uuiF5aAimFvCD3
	5P4HpgnVwWbtN6SdBCBcJYJKlwWk6ZvwcNQ1kX+phS94mlK+rHwmz9X8tte1rF6l
	Ma3eYuUzj1OwFWxqUr+GkWEy+yeqahVqwz3cItOgEI0AP0D2YbH0SJIYtMdMfOIg
	OmPkjGCa53ka31J11YN0nyqVlpWwWCl4XIjP7PC1ie+oMo/yIRf6T0aehCWLp/+e
	OvwwrCJGs47jIxmyn1fIQvtK/i7RV76ZGh6p2Z3hWwxH5jPR0X4dbLTlz8PEJwN3
	1vMAtw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt13j1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 14:44:40 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso1819193a12.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 06:44:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796654679; x=1797259479; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mAu6PB5kWHcNVcQEaGqiwNSfKU/xMLCtmddrbOXbcpU=;
        b=LTKe/qIhQCfAUR1gDFOZWkcj/YND0cWXT4ivjjqBk/ITLkNGPJrpilYEQCIlVYNPq8
         5Iyri2s536RmwCBZmZqMhyHTE5WnvXIaO+uuqXB2jG+l/8luzbs+JSNjkfX6h8FFgvuA
         AMIDRhkc7fqDuKkhz1ObriASg5/3MA0t2CsxBmMY9vTHiEY6vgX2LI71kNmOfr9RLVwN
         enKmMWYSoxaAw+G2XKtd+0eatL/4iREvg7/0Aai1UsQIcVGIwJZYHbAhV027AeB+Ks5E
         DCw3vfDiYzaPN3mCb0K6MQqm/EANf4icWVCNcFNrjVnfDzmaJRjN42UilPMtU9YUw7vn
         KZzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654679; x=1797259479;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mAu6PB5kWHcNVcQEaGqiwNSfKU/xMLCtmddrbOXbcpU=;
        b=bf0hM7baNjrAp7pCiw82ptGHfWt/gMV4jiY5//oVy1Ce23VIVqTNYf0p7xsQVDX9i7
         jHc9/ikXkpUDcqve4v5OpswBgpQSgudHWPWJyC/QvYtRQKSim0zbH6zA9SVUWmp2kBIL
         rmCOc/fxqcEssztTJx1JhXU6vFQFtKPcU1CPLUo/BdWfAIS5WO+wEu8h9kZEawkGSHgS
         IZjrYzLQeEcBxkthlKJxLYJ2+/oxaoC4GFjecmbQEJKdV3b9RUDwfiknuh/FgP8baBhP
         e+kq39G1G7Yaff2lseV982B5bWNd4fuGjQrj3oUjLTZFq2SqdQOzVSi+xyAScYwKJX5V
         sleg==
X-Gm-Message-State: AB4q+uESqZzRnz1YpTBsptDuPLQR9CTQhhQBRpG3vbEVQffYwmo4hmEb
	hMPyejV7tdPwDd2St4oY64eo6VNP9ySiY/QADmuSHs65RFPfPwC04GucEQ457FCW8S/0aHWqBcI
	W20++SM0y8qHRPGSvSECCyQXSIFD6y5Cjto6brFcXUYtuJbPITt3kXB4xjo05Zk4sxQZj
X-Gm-Gg: AZFdTZc5dehXiAGfmot8Rv9R43EvN98Y7tbvCoawabY+jbejw20cHV5ONkeK1KI+hN+
	lXqPJy2VVfKP8uAX0ZANG2oBTbbSZJ/mGL5uMlo8ylcUqBKqVwhoJnoBx+eX6WtQyCBoQX0J1jV
	R++9FoVfO91A78KqJF1VvytlCbxHB2GjlH3YQDNd7LaBo4vtfBeXAausimSOY1eHW0fs4zlaNtw
	ZQLZkcVJ6cm3XXdPBqnVSRrQvswcx8FhzNUSQ5egLQYuCAnoS1yt4wOiOHuMcbUCW5jdp5MQ6R4
	xbkd0nHc4xB6hCKBv6gLgHkHZnxwLJb1EOvOm+ZPSR466q9oqcKHh282W0p87r45QTUrR65jlS4
	4H1RfzgnPds0ahFDWnxyoJi5uWUKxTvBxfDg8WB4N8Z1qJQq1epZuqcAErNJZm/GJ7A579RLOUG
	wygRSOcA==
X-Received: by 2002:a17:90b:1c86:b0:3b0:934c:5e41 with SMTP id 98e67ed59e1d1-3b5e06a2337mr6959572a91.29.1796654679265;
        Mon, 07 Dec 2026 06:44:39 -0800 (PST)
X-Received: by 2002:a17:90b:1c86:b0:3b0:934c:5e41 with SMTP id 98e67ed59e1d1-3b5e06a2337mr6959529a91.29.1796654678685;
        Mon, 07 Dec 2026 06:44:38 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22838870a91.1.2026.12.07.06.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:44:38 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 20:14:25 +0530
Subject: [PATCH v3 2/2] PCI: qcom: Reinitialize MSI on resume for
 firmware-managed controllers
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
Message-Id: <20261207-pcie-controller-reset-v3-2-1c9217745e70@oss.qualcomm.com>
References: <20261207-pcie-controller-reset-v3-0-1c9217745e70@oss.qualcomm.com>
In-Reply-To: <20261207-pcie-controller-reset-v3-0-1c9217745e70@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796654666; l=1381;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=75BFQ3y+IdAkcKvUlf4f+iDdpBej0ehBRJtsWqdMi50=;
 b=0Vz9qo6aGCvG8OocMFWI1TcNV6uUUDYSf7wAhQo3uqkIjMO8CAQsuQHXmtrhEaTo1VeelFE82
 IWoYui164D0D5jgZTGQlyInClfLeqUzFmTMMTqYdEdNboFbHpD+3Tzm
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfX9xsA8K0zzWgZ
 JWRb24oUcOiRPSHLx9i857EOF2PkCgyfCmCZrCcJXdQCZXsT3RL51Rl9DSFIQlqKBCv+VfhZX3b
 pJHdxmjHcgesvRTqz0JgWjzEMWWXYKg=
X-Proofpoint-GUID: DSY3I1iRJTNbPctdx2tP-je77Cmj_ShU
X-Proofpoint-ORIG-GUID: DSY3I1iRJTNbPctdx2tP-je77Cmj_ShU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfX6RMn1zU18b0g
 9Q1/VeNm7Gv2+Vb8dpF7McqiulY5ZBB8f+tS4w2IQAwqPwSxIT+ujEfXG4Pqp7hLU9/lNxSG6Ie
 O5/q8kcLXrCwWxUrfRvsQGlhL0FwkGyLc08YMoyaMqki431Kc1X5aEaYI7W/UFMUHThF1miLx+b
 f3QjxEAcInaEt8l2G0mjl2ZFPOemlvuXBryUsWHi9TeduKL7jW/Wh9VIwYqrKFzV5agJ6RfpKM4
 zUPX04cg0wjyh9OJtjQTZGhfpPsfeVmdOwMvuytGqLk2u+/AreI17SWJ90y4nuslrRlfVqStsu0
 aO2KVDAkHl3bLHsnaWL/ET/L0CMKqj+8+vjt6iA+1da3KUH52Z8J8W3XJWpzQdGCPrF7DFZlf+n
 blGHFRpmKLV9qXBv361y3F9dN0JVjqADM7KgbqZwZGdtRUmj5HU/FfT1ivHGgsH5vTh4yx+kA0W
 g2oUvciNg4UUmXI+vUA==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16c658 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=VdY5-eERFFFFdNr3g4sA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070048

On firmware-managed PCIe controllers, hardware context is lost across
system suspend. While firmware reinitializes the controller through
the power domain framework during resume, the DesignWare MSI registers
are not preserved across the power cycle and must be reprogrammed by
the driver.

Reinitialize the DesignWare MSI configuration during resume for
firmware-managed controllers to restore MSI functionality after
the controller is power-cycled.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index c1e0ffa912e3..d2f731530495 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -2600,13 +2600,15 @@ static int qcom_pcie_resume_noirq(struct device *dev)
 	int ret;
 	const struct qcom_pcie_cfg *pcie_cfg = of_device_get_match_data(dev);
 
-	if (pcie_cfg && pcie_cfg->firmware_managed)
-		return 0;
-
 	pcie = dev_get_drvdata(dev);
 	if (!pcie)
 		return 0;
 
+	if (pcie_cfg && pcie_cfg->firmware_managed) {
+		dw_pcie_msi_init(&pcie->pci->pp);
+		return 0;
+	}
+
 	if (pcie->pci->suspended) {
 		if (pcie->use_pm_opp) {
 			ret = qcom_pcie_set_max_opp(dev);

-- 
2.43.0

