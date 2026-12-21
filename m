Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879658;
	b=XL8UvfkNHhKwLhsRgyPj4onwCennxyNLntFERvc6xH+GvJlqUk9Pc0/2sHiNjZcfh1eP
	 rufUwnwEGqyTRS8tsANq10V/5Y4anRlAW6sImrcZNMUmf1v+6X4+UQnel/5Q/apmu/A2g
	 IHQoc8ni0nyWR3i4x89BcDtsS0Vwo0lHukffEqnD1alM7AH2tXGWmsBt5asJFs0ncp1gR
	 GZI80Eo5zOK3AOrMgW4XA85UIebmlzhdDdg9/PHLp26EpHw9gGXAXFsSSxSEQ54hztRoW
	 f/XcgFsC2Dbw3qN5sAyhjWB9MmtI5XNhIjg/aBjGtWcGmQzPq4RwFhbnjRlQ2Mwv1kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RRqWQrJ5XyTJwHnMcQQMnRFP/mZCuUA/NzS7Vdir/48=;
	b=s4T5hKeTQ1NqTzoVemWZwLS9q1lFW89eiIMePpk/s+1L/ViiojwOrUgElauq2ZCLtjNX
	 H92bTmZfPZN3n3wSDlPyzZHEOhO4oaRUoP7J9hc4UTXgtHMOySDRVpciJA8Ty+jdR05Hp
	 l/RRY5gJDdK74z8fEhxm9JlBGFNQIEFa8bxQw2KO908ZUaFQWfPzAO1s0YC35OhMZY9ld
	 PjaDN37qa/PlZl35n/DGwJ/cCRVEbvZkUe45GERU6ivcxKQqegSO9F/aWmRIMz10k2E8Y
	 6M5eux8TF2g6aKDR/g9gLwTO762GiqhB/7+HPSINlKYq03redUlU9sOstQsFFtwDaCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DBH0lOEY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LXmzdkbn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA29E608DA81
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA29E608DA81
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DBH0lOEY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LXmzdkbn
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQokb3996788
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:00:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RRqWQrJ5XyTJwHnMcQQMnRFP/mZCuUA/NzS7Vdir/48=; b=DBH0lOEYUoDBVOb5
	ww1O/33/ueOGPJLehEdnNgCD/hrcytsdsWofRN+1DYsWcKWoH9UiIcpYaaiCXFSP
	RE7nvFAsQNUBBfH10f6t4Xn0O3FJMUKN35ZlQwrSUWkIv0Mve8+ChjO40K+iXDM0
	xSi3EWsRAzC9iS1vpXbarOKy1Yb6XX/gHY1zjC7RUEyFs4S5uEsN13ysCQXnejBR
	xQ7c9AlQVedkJUZ3krcHv6d0JKWPUaGwu+OUHssc/IrXcYalqjN7HanyIQSgbo/b
	Ki5TPr9tH3JBqdqWluvqTuh1ajt7bpgIC8Ech7EmoXlMK8hv4Gz3jkrZ5qGHyNiC
	BlsEWA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyhp96-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:00:56 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f75b246980so2996715ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:00:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797879656; x=1798484456; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RRqWQrJ5XyTJwHnMcQQMnRFP/mZCuUA/NzS7Vdir/48=;
        b=LXmzdkbnhOgAeQLL1L0Kea+Jv2xae9EVpQo0UQ+Ynz4fzp9IkXkLIY2GxofcZpWIyf
         NwyNWyQc0uHLOlFZRQEaegjiomtRH2l5Ga3thYM1HlMO86G68P4ZNZFxvXjNEn9NZ/oM
         TX0k1JipZc8ZI1It5tOdRZnAQaYi2AhxAvz+ZTZNA2GNs4Q6Mz3PlDVV7moEQE8d5xaR
         S0b9+zBIyvukdLfGtFZqDx60voqnL/BpLGzqEVumtk6Vb67ASwWBrhOal4wraU28OTuL
         9l1/AZbqM18DoQwPnZuwQ7UXo9JFsTsiqbXSPYrRzAyDQL46pWbaoadDcD6DvCcta82M
         K2VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797879656; x=1798484456;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RRqWQrJ5XyTJwHnMcQQMnRFP/mZCuUA/NzS7Vdir/48=;
        b=nNCSpaboZglqmwtPJ8Gu76tkEIGZ8iisgYSc4sK6mdCF9nlMg6oh/Y0ZgIjhckmhdp
         /UXJOrjtFz4TWjSd+670KoKgWSpZRomPYAXDDceLacUr3sC3wBO4zW43qKQlBIcKkhuw
         nP6HkCivuTA/di2v6aBTvVSG0OGAIOSc7YwiIc5WnrX/Zp9Zxygw9UZwBzUUV+YxiJ9P
         J9f2n+sQBJQhT25QXyFTCsgQLWQlzNpFVksRycpUtlbcFCya6FqzYYS65TFU5a+pqZgm
         eZs1QdNUqh2JpFbM4zoxxVP+ufwvomaXxuGeiEaMLor/APfsWuB6HAHQG4jiEzGpfGjF
         ayXw==
X-Gm-Message-State: AB4q+uGF2wR41YGbzfDsg9CuTq/+lJ4dk2lmdeA7/s1nNmRyBTSPLdV/
	8VSkw18QNJYMwTCm+Tq70qwHrWD9lVRfl28DZNZPvEObpEW8yAZ538/sa6WyGdfrhjO9WDvNaNo
	AWYaBLMSHlyH7kykQ1AjuEShuEPNRhnPodNxI4eFDJSxMFylSSs7E+t1fS4NLqdqJL5q4
X-Gm-Gg: AZFdTZeU1v+KG1SQP29WhsIe9gpiZQqfFMdfm9uPgBKX5pNN5rwm9UwWsR/psr705GO
	4QIzYsfPANXN5NvZY3LA4htT+Vno+AxrYZEwXeMtH/N7S0K8e66sC+9roCUlYudIj4OhuW352ib
	vh8wrmvtk4x170MDYY7dPp2re/4HP6HRZYbDDS7/7+uATNpeM625eLPyCvZPRin8mRq9Bhwg+Hg
	dlBR0g6Pjay/g1pQihCR4HSB0ySvi1nsg1qCJkWHhl7C3FzEM9qS9AdZoNrhLinkuvLqD3DOr/I
	NRfg5PaCBrTrR5sJvzHJFybsTevOY6hA4sW+s1ogfKzqPC7mXWFEgcNe+XHsDRCj3cdNKnCdVBO
	KkK7akH5PXzLdrqUhQ+60ZhVqOCvjeBXQ9Dk5o+o2pzU11vZZUNEdtRY1iTThgnYrUhtwp/awJI
	P067/tArM7TzRQSMlqgw==
X-Received: by 2002:a17:902:cec7:b0:2f7:2bd5:6de5 with SMTP id d9443c01a7336-2f7655f4961mr4877645ad.22.1797879655701;
        Mon, 21 Dec 2026 11:00:55 -0800 (PST)
X-Received: by 2002:a17:902:cec7:b0:2f7:2bd5:6de5 with SMTP id d9443c01a7336-2f7655f4961mr4877405ad.22.1797879654903;
        Mon, 21 Dec 2026 11:00:54 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm41978945ad.28.2026.12.21.11.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:00:54 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 00:30:42 +0530
Subject: [PATCH v4 2/3] PCI: qcom: Implement .reset_root_port() for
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
Message-Id: <20261222-pcie-controller-reset-v4-2-e95dc45e9ea2@oss.qualcomm.com>
References: <20261222-pcie-controller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com>
In-Reply-To: <20261222-pcie-controller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797879643; l=3299;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=hTogyYdhekgdIhNL1YecFUMttDo6eZQgZeGRr70dcC4=;
 b=AJx7Ocs1NXypvxBC6PXQXyS3oDOljQlcpinuedbzmYry94+hTO6kY1Bq47KDVmavq6HeMm2xg
 15WbiwSeavQD3kaO0wv7W6s1ppR15bUqQQfjVUQks6LhhWobpCvHhnT
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX11rfV2PCmRxq
 QYo5N4l7a+s/qRsO7WUydzoHT+8SUOUIadeJDLNs68khRKYXVNEe717ERj0iEqtmsCNOWM/KywE
 sCfBpeV90C3iK2QprgRAVXvxdDgOW2w=
X-Proofpoint-GUID: ejzMzkyT9hS5z7gXkYEEQtmsuQ8GejDM
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b297768 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=D9RK1Tbca2cjtwMP74QA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX3rtGHyjEe9HI
 FO2ceE4aXQJ8P+imsicvb4wkTvxPw8VpX3UeQGKx2TQ4xusxJ8Trc1XWYuEuD3Io3llmocHoHb0
 TzznACBrYYURCSbcPYv3KeFhfOWEre3DBvBkrv0Z19jHWwNeia9r78pk8sJlUP3HbeThlPkfpCC
 PHUM2g7fVPQVVkTz9g/l0KRAsmiiAIrjHtZ1qeZle1ItqujJ/gJQkeeC9gtdEHP4e068g1TInUL
 ooGzUX4tTZi5s3FpICkly/TLHsQmj5vPp3rVgHnP6vMNY1OqSSGLFglT5WA+RZWjsdykVy16BK9
 XTcqMRURxtBWNerrx8F5Z3Njj9qecXaKzLzyIBrrxD/ie/BhK3kuPlWjuecneXuBW/0QfoYv/D0
 Gy57db7U+XiM31N5JM0eoJJG6cNXXdKS4us+KUdtAz5NcFJiac6eN/mXnnAp+NQktAFjQHQBXXH
 90CTaEOyUGKc8f1INpQ==
X-Proofpoint-ORIG-GUID: ejzMzkyT9hS5z7gXkYEEQtmsuQ8GejDM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210043

During PCIe recovery events, such as a fatal AER event or other
platform-specific PCIe failures, the controller may enter a state that
requires a full reset before normal link operation can be restored.

On firmware-managed PCIe controllers, Linux does not control the PHY,
clocks, resets, or LTSSM state directly. Instead, these resources are
managed by firmware through the power-domain framework.

Implement the reset_root_port() callback by performing a Runtime PM
power cycle of the controller. This allows firmware to reset and
reinitialize the hardware before bringing the controller back online.

Mask the chained MSI handler(s) before the power cycle to avoid DBI
accesses while the controller is off, then reinitialize the DWC MSI
configuration and restore the handler(s) after resume.

The callback is only registered when CONFIG_PM_SLEEP is enabled, as the
required PM support is unavailable otherwise.

This enables Root Port reset and recovery support for firmware-managed
controllers.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom.c | 41 ++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index a890acd3ddb1..23acb564ae8a 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -1874,6 +1874,43 @@ static int qcom_pcie_set_max_opp(struct device *dev)
 	return ret;
 }
 
+/*
+ * Reset for firmware-managed controllers: mask the MSI parent IRQ(s),
+ * power-cycle via runtime PM, then reprogram DWC MSI registers and unmask
+ * on resume.
+ */
+static int qcom_pcie_fw_reset_root_port(struct pci_host_bridge *bridge,
+					struct pci_dev *pdev)
+{
+	struct pci_config_window *cfg = bridge->sysdata;
+	struct device *dev = bridge->dev.parent;
+	struct dw_pcie_rp *pp = cfg->priv;
+	int ret;
+
+	if (pp->use_imsi_rx)
+		dw_pcie_mask_msi(pp);
+
+	ret = pm_runtime_force_suspend(dev);
+	if (ret) {
+		dev_err(dev, "Failed to force runtime suspend for reset: %d\n", ret);
+		goto unmask_msi;
+	}
+
+	ret = pm_runtime_force_resume(dev);
+	if (ret) {
+		dev_err(dev, "Failed to force runtime resume after reset: %d\n", ret);
+		return ret;
+	}
+
+	dw_pcie_msi_init(pp);
+
+unmask_msi:
+	if (pp->use_imsi_rx)
+		dw_pcie_unmask_msi(pp);
+
+	return ret;
+}
+
 /*
  * Qcom PCIe controllers only support one Root Port per controller instance. So
  * this function ignores the 'pci_dev' associated with the Root Port and just
@@ -2061,6 +2098,8 @@ static int qcom_pcie_ecam_host_init(struct pci_config_window *cfg)
 	/* Stash pcie so qcom_pcie_shutdown() can mask the MSI IRQ(s) later */
 	platform_set_drvdata(to_platform_device(dev), pcie);
 
+	cfg->priv = pp;
+
 	return devm_add_action_or_reset(dev, qcom_pci_free_msi, pp);
 }
 
@@ -2322,6 +2361,8 @@ static int qcom_pcie_probe(struct platform_device *pdev)
 		bridge->sysdata = cfg;
 		bridge->ops = (struct pci_ops *)&pci_qcom_ecam_ops.pci_ops;
 		bridge->msi_domain = true;
+		if (IS_ENABLED(CONFIG_PM_SLEEP))
+			bridge->reset_root_port = qcom_pcie_fw_reset_root_port;
 
 		ret = pci_host_probe(bridge);
 		if (ret)

-- 
2.43.0

