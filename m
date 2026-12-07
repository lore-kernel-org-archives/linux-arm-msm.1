Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654677;
	b=SUfOSi4MMxJc7OyxYoT/WaqWZX8oiAexET0ehO0IMVeLq2lXrIFkUHpi5P0aUL+WhsAT
	 1ZvpFXChnwptzS/01bS/5BSL8hexipjoeknPiWaZ7QyO5ukJx437WX1p+BOcCxRbKAhWD
	 Aq+dbBBLZ8hS2C64wJWq30rQzmZ88ch6QiEkNYrS0nGc8u5IY138qUYqhYWCIcrMGOZZK
	 8qiP12rOBnxuAbhRFrEdkSt6NI4iNpg09uWIuGnYnUecV0KzVP7hJ571Zfufv3Da4UPF5
	 mFdD/HWd3Bwcm8+Sl8UcITMhmnS/kRfj6E91/yrkt4q599f2zlJn8fzRY23DXendfCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=60bU5tTitbk7UWKMctJY21ORT88pctynXILduWmWPu4=;
	b=oVi4JW8nqNFzjLRqu40L9Ia/LOINxJ8pKVT78OAttsbku8yrtxAijmsdU7lddlP20pKH
	 2TUbRmTyvt3nFvhHEtlSVgqHI/mQu+vpNpJKd1aMM1V+5Zxy8PuXad/1Kh1CaCOqyMpuq
	 rsFw5U/BpC+OCbht86CeuggkpKdZ65L/AUwdq4CsitRA/KCf/Tv0ozUOpHvxxRVlDqKNF
	 x8zvPrlxpsAm1LrCG9YJPktImkF7o9ABt0GvdGnLO0APz6IoauNosxQLTPVIdOP/KY7N/
	 o325AAnYpMGpWiWHCgt8LpHrnFuM8fSmUN/3CS6obUjiQ19TYSU/3LRusQDzoe68lXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VXDtXH7Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UED0TqyF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533ED606A33F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 14:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 533ED606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VXDtXH7Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UED0TqyF
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7CxYKF1751327
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 14:44:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	60bU5tTitbk7UWKMctJY21ORT88pctynXILduWmWPu4=; b=VXDtXH7ZFqGQp299
	8V8LtE/yf+5j/rT7BV4X6TxVK38vWgwA1Z5imTIqh2YI3OhBtS7x31VgrrJEc2hf
	S7H70O+Ined6RWmfrZB4kXsgbO4LmNONfgqOqQwdSfhEjzE4aV6rIl7OHxDnaXD4
	OqMfx+oIr5jEwVxTlsL2bFiLDPZxVyEIrJeQEDaJubTW/jU8CdAzzLPqTD4ZWbkV
	dMY5RPgskThKAk1iSVXb19OZN72z4HZOtjecWKdhhyFLweUTFdlqqXc8zBRYnQjH
	At9/dKOOhJ1eWsRbBqPEbKm/2O1gBzZNdILiH9I6pIjytVD5Mi8KHZiaD6ZUxCPG
	CBA1RQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vrbw4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 14:44:36 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so4894996a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 06:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796654675; x=1797259475; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=60bU5tTitbk7UWKMctJY21ORT88pctynXILduWmWPu4=;
        b=UED0TqyFE+pSm5rifjKQsqIPhEiN86FRtyzN6ttxaD9SoSPk+w9Zo/ZFtWuenqJ81W
         Td4fizsrlFovkQ4to0/NPgDLOAE6ttC77t2my/GtxLnRL1CEGdG66qiSUjmvUFXJ57Rq
         RiiafrUhDAaMdprOQBKatjP2qoHPA3F0+89djgUaIp4f0wKj5npANf9k8UmdgKUDdvyJ
         WdWLJZYuNpNzHsTVk5brHtK4J4NmXxozR6BGrT1P6+heZZTO5pdqkDlmc+wCXgFu9PLT
         PCxYjSD9g1itTX3UXLJu7aRbNr2qtgRc6zY6VNua4ONjI1+zESOpqRlBsOPEb47TInhF
         UMzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654675; x=1797259475;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=60bU5tTitbk7UWKMctJY21ORT88pctynXILduWmWPu4=;
        b=Gqi3u0eyir9yfwoevTJRucbt73yJpo9lSFVrYUE9jUChX6zXoVmtPER2LmEn6wYkv7
         3m/mNpPOxjO54t8hhuLHSOFuH1NDeLUTWwJKFabvmG9oQ/i/JhfWg0dumowPPJS+mi8u
         iS24hcAv8SI2XAhpRO7rhCk63NyRti/Akibrg42wx1lNA4adrxKeWpBguUXgin2Z9jgh
         XqBZ3X1tT0s2zA37LTs7PwcT4eWAofCr68hm9DeffstbDILQkxQkwwuxdiixmDp5ZJm+
         NIshGa0jTPbMcO+5AFsco0AyYODYR/mUZeBN5enhffx4eZCJJdBl1VpER9kk2QaWZUjn
         WbUA==
X-Gm-Message-State: AB4q+uF+b4sqBqx+hM5ggWg5IhqoUPVxTLF2Idw+ndl8Qw4wi+6kJiLK
	VE24o3RWS5kvTPR+rIkatg//tfVEhSRnutKx8+SqGDH3Lt3oWeIGS/bXSEIcXPcjKoRpsTTPQLl
	UDj7L1OxnHV/SFF16zp0dWnbf2HMVQy5ATz/DBcwSzbuk/tnnT4Xi+4HG1+TjaJdCKVz9
X-Gm-Gg: AZFdTZfH4azDipbzMpYgzvNLLmsWu7jXbi1TtLyu2VR2DcMgh2QMoTi8vmxF+L2ZCYy
	NwlU3OH+uHKqQtcB2p4Sojkg5+eFv5nKA4oZ5D8IPtEmeB3ZPB27F9p6MCliNXyp9wYHUOTjEu+
	4ob2QgJiNbJeOSXpuXIO77tL0H9Y/fAe9j1E/sPoJgUVoHoId7sg9z2AAcwxOU15J2+2oyJAXU6
	mrvDtbJN+XXuELlOF3DHF6pFWVr8kTPUTp6ihgcX89Qt52kQRoYbrCmT/aN6XjMBXFW81sj8G+1
	FWsi18pBppvFrIe0EZMEpTNjMs7Rs9YWs1rm8CHK1BAyqUDJAT9lOlNM0tN2MNqE5h2/MnibVnp
	jjS431pOXZ3ymGBl4QFC2EGwvORhnnLoaF3sP3ladulE9gZ2pkgCfg7+l8NYnu2sGgXsinXAeJo
	dlz6FWUg==
X-Received: by 2002:a17:90b:53c8:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b5e0691245mr9679349a91.40.1796654675201;
        Mon, 07 Dec 2026 06:44:35 -0800 (PST)
X-Received: by 2002:a17:90b:53c8:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b5e0691245mr9679309a91.40.1796654674522;
        Mon, 07 Dec 2026 06:44:34 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22838870a91.1.2026.12.07.06.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:44:34 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 20:14:24 +0530
Subject: [PATCH v3 1/2] PCI: qcom: Implement .reset_root_port() for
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
Message-Id: <20261207-pcie-controller-reset-v3-1-1c9217745e70@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796654666; l=3039;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=LUVxk1YFtl4l+LO87gOD/NLSBv5CZdPiEH7Wdfp/lr4=;
 b=dyt4gFtlYlBcExrcPsP711zBMBEcx/gjIIo/R5ybhFT6EHd/VSHl4WLl1C7/s0dSfurU3/8wK
 A5t/9GVTjogDELk5f/K0WuYCMu0ODl52OtXbCdBE796HeUUIDXLlPeb
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b16c654 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=_Z1ICBCpGxnOzRxCLNAA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfXxur8Kt92UlJF
 vTgCuxA3j65oS3ixib6fY6v1ERA9TjNMnNLKfxNrbV//TQLNDno14mf1MckvkC8X7AnTSm5ZXgY
 TSaBR9Eqih5I1GcYH7n400U5yEq49k/BNj1j+C4uGuFiRR4SYThl9d81BImq69ZE68zg4qBZu14
 H0TAeKKQJolgAGb3RP+TVoflfiuKPOxhI1AyMlpIWlugB9EhbGRSN5pFStUmSHpDcAkMN+UDnmS
 eNGaPToVT9MBKS+pBl9WoK6j/A9EPiXNYo5rLpSOcDl7QdTYvPyxdC8hQqbsI9K/p7P8BwWDS66
 NmbP3Qj7BG5MOn/1N0eD976BR1vW9zZFAYEBJVTvSYSXaDyxOz/47yDf5KL+ttjs6S4K54eyBfI
 cznqDo2fgEfXI3FuMZF6e6wulo7norzr46l/2/o6Qodbbty6IVp6I0lUhf1oZ/JLAZADXbBKMZ5
 14eUFfFKFJvouNdYGWA==
X-Proofpoint-GUID: ZemJV-rkV13n41sxRG0xyi66nInPsGkS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfX4LShtfH9H/ha
 ze3W/UiNBy/FqMKWwosh3SBf5+gBGHqS5+6FVxxWMejyFiz9UwNGSxz4+5LYFhPFdyF7TlGtkx5
 gAQQxYbxHNJo3WOb7twLEGxzAw5+yP4=
X-Proofpoint-ORIG-GUID: ZemJV-rkV13n41sxRG0xyi66nInPsGkS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070048

During PCIe recovery events, such as a fatal AER event or other
platform-specific PCIe failures, the controller may enter a state that
requires a full reset before normal link operation can be restored.

On firmware-managed PCIe controllers, Linux does not control the PHY,
clocks, resets, or LTSSM state directly. Instead, these resources are
managed by firmware through the power-domain framework.

Implement the reset_root_port() callback by performing a Runtime PM
power cycle of the controller. This allows firmware to reset and
reinitialize the hardware before bringing the controller back online.

Since controller state is lost across the power cycle, reinitialize the
DWC MSI configuration after resume.

The callback is only registered when CONFIG_PM_SLEEP is enabled, as the
required PM support is unavailable otherwise.

This enables Root Port reset and recovery support for firmware-managed
controllers.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom.c | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index a890acd3ddb1..c1e0ffa912e3 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -1874,6 +1874,35 @@ static int qcom_pcie_set_max_opp(struct device *dev)
 	return ret;
 }
 
+/*
+ * Reset for firmware-managed controllers: power-cycle via runtime PM and
+ * reprogram DWC MSI registers on resume.
+ */
+static int qcom_pcie_fw_reset_root_port(struct pci_host_bridge *bridge,
+					struct pci_dev *pdev)
+{
+	struct pci_config_window *cfg = bridge->sysdata;
+	struct device *dev = bridge->dev.parent;
+	struct dw_pcie_rp *pp = cfg->priv;
+	int ret;
+
+	ret = pm_runtime_force_suspend(dev);
+	if (ret) {
+		dev_err(dev, "Failed to force runtime suspend for reset: %d\n", ret);
+		return ret;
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
+	return 0;
+}
+
 /*
  * Qcom PCIe controllers only support one Root Port per controller instance. So
  * this function ignores the 'pci_dev' associated with the Root Port and just
@@ -2061,6 +2090,8 @@ static int qcom_pcie_ecam_host_init(struct pci_config_window *cfg)
 	/* Stash pcie so qcom_pcie_shutdown() can mask the MSI IRQ(s) later */
 	platform_set_drvdata(to_platform_device(dev), pcie);
 
+	cfg->priv = pp;
+
 	return devm_add_action_or_reset(dev, qcom_pci_free_msi, pp);
 }
 
@@ -2322,6 +2353,8 @@ static int qcom_pcie_probe(struct platform_device *pdev)
 		bridge->sysdata = cfg;
 		bridge->ops = (struct pci_ops *)&pci_qcom_ecam_ops.pci_ops;
 		bridge->msi_domain = true;
+		if (IS_ENABLED(CONFIG_PM_SLEEP))
+			bridge->reset_root_port = qcom_pcie_fw_reset_root_port;
 
 		ret = pci_host_probe(bridge);
 		if (ret)

-- 
2.43.0

