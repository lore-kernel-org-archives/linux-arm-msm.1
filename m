Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654674;
	b=C37FNVY9ywuMnyMGC/pSsecrTgeCxW6M1b9TszDzoO7ZjSVrsPUXySLpEj+TU0prp0WG
	 WJy3PdGxCgqHwcd4SqbPgRN8fPk49FMhOTVHTfegwEv7MNZZu9mn5ozOQY0EmaWDC/Lfo
	 n9DS2MGAbcPFkD2ms9Rh4Eioat4YFJOKmJTHFWSKomFeeWNFdvoKFOWq3zxbt5SQOxzwJ
	 uwUpHCZPlo8i8w2xjWAHTv6f2s5s/1zhZnZ7v4JqLC6Vt/yi7vi4315Oz2Kiy98oGUx49
	 zl+7y/MHycnz/UJXST+2VyRipfa2XyWT+cDxHsE36OTY7Ldz4YKuJzK2qoR5wohpftQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654674;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0ZJqO701kP8LeqrOoRdPyOJW9HC5t1x9bjyCZpZNgkw=;
	b=HzzAOft9iOWBu5kaEbZIB5hJ4Wv9hfOsyeVvCelcF2UAdOnV/k3a5IO34feYm1+GPTsz
	 m1pMG2/323qT/KFi9qNZlX+HaY4w/E0Cg1fGKwtekcPtrQgvUheDUflKfGu+ppMwotNny
	 o4sxy0FgJDNJa0Azodrg1kY+j+Bt+taHsY9rwY4vkBCaQHJj2wT6bhXOBUaD3hhhT9Atl
	 g7JPztSAQ7SpS8VstliBqYc6yiru/mdyFRMeJe3V03/Gkf3eK0aqfXASiAUNvQPU43gRL
	 YAmzM7gIs6NDC2pcOVq/XGJ++fXdidiCP+N4GGnol+jE8u2SArTdLaUS3VDUNRNstLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EvkSgieK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kDUrTRWR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577A0606A322
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 14:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 577A0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EvkSgieK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kDUrTRWR
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7B7obT3530075
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 14:44:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0ZJqO701kP8LeqrOoRdPyO
	JW9HC5t1x9bjyCZpZNgkw=; b=EvkSgieKiwJmqyKtQhnvlVt24zgF9oG6lxnmGS
	XUiZeOCkabgrJ1DpasvYJfD+ayzQvkNJZlA8W3rYPVSrpIWbHlVlL5Up5YSZJobG
	e/fTx5u/BwLRaHQFDflbHaotS+esH2Swgr5TRj02Y/jihXO+sBiHfflGJRelYS1H
	s9HN1lEM13Hwptk7ThtxIGNJ0rxHFY1smMM4nyFSdf4lzGEx6AzjxZ76vwU0QiQj
	YkJPEAkGpHqEVm8EqubDHMQ8SoJaraFpoojZddK4FZKb5L1GcigWo6djWZEQqaRT
	ZI1a0g+J/OuvIT9AQzYWLOA1Zz0hoUFUlf9P/JR3sd9Z+5WA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh0umf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 14:44:32 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so408848b3a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 06:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796654671; x=1797259471; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0ZJqO701kP8LeqrOoRdPyOJW9HC5t1x9bjyCZpZNgkw=;
        b=kDUrTRWRSPkNCE9d2KcS8rZMWT9vZ95jObjSCeXHgPWwa0hH0ML25YI/Z13AACqZs4
         gGqqbSq9GN/1CfvA5mZQPV+OzeEk3hNGuoHOF0SgfnUZXbraAqFKC1AH3d+o8AnAS6Az
         HeyXpLrxeFrQXpHnlHYzpJ3Eg80Mtprjdvk7MYCsvYk4E/ZCCuHhRiJMkjlaSJhknBU5
         7paqoAKWp3qQkDAYVCUG6TngmkKg3jAMObfYtBK+IDFk0bE1OlEVlxZYMe39CMApuT0o
         2iHw4wQUIY3RzN0maPBRRypV4PDOgRWdTFEM645k8QooicAa4C/FJUsbgqHXfLUnjoL/
         AILQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654671; x=1797259471;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0ZJqO701kP8LeqrOoRdPyOJW9HC5t1x9bjyCZpZNgkw=;
        b=CvOrCNLQpz6wXypoU0tivmKGuWxczsT6U4EDZxcrj81k2O0v0dpZprfFrZMcJM1ITj
         cIvOpqB+anM/3RtI14LeBpheWMo0OGhI3fvMNUrwea06gRttBDARBdZlUTYLNiy7cMdy
         uYvwM1bSDhEW0MwMaLT7bAYOGgLu2k94HeR0a6edTV+RnNDkW+yCSAHzTMULuyCjrLnd
         G3FaXHBBpM2bd1bwoIn+rBfvkv1VVDE1pClt0Z8prhnKzUlMpC2K4OIXqoVYd5cxUPn4
         nVj27FPrRMio7HPjJ+7UH+gSp6l4E2bLrFfWAIm7qQRHzVSNTvK49cPdlQDgUtVIeJiZ
         SxxA==
X-Gm-Message-State: AB4q+uG05Lsd7UN/YOOOBynUU4XqpHGgD0MxLFUuLynwxYrZ8c7o94cB
	J2/otAQGP4cH/xXEtwzziK4eECPIudC3AEEh1fMVtGth5C3sjMWSXeq7sinvPM2RNNR0vihekNw
	nVwwSp0lmZf0JzsSsX+M6qRLgAKu8nH+N/LAKeTjlsDIDe8sEjgRq6k4Hv1HEpH7Y+T/7
X-Gm-Gg: AZFdTZfEX8Hj2DkAyJfS0rcXFCMCFzXkZDW5UN0UJzzURtEkyrt6Mnf7d8nlCFOGdhS
	lBbzitbd2nrDvONP63A67w7cnHqmFp4LgJfQaRYaOPDKBh4y0neA6jlYkS5MlLtnytRDdSMJH1T
	tOs8x0MwsrHi4MFkIAfFSLwQ6di3/c8F2zTd5GWXP21fcwKnBejAdDYKcFEapx7KgNkgYrUKA0d
	hj4t+U2dYkGdEYsbwf9x3DjZYskdfqIqLergLiXy6Z4P4cxuVbWRvDb9KPy3R9x6dDtgQbbP0D9
	QoU2sBUmMWNb8spMxcObx82SS2ijh06foGhKjwkPNU5VdrV0MQ/1QbwitY4fG5QLjkLjQLs25tn
	s7U1Wp4JBuX/uHtD8l3gUUETXMiqYYSi6TvuA6BGa2baoab/eA7Sd2hs9fhZCcG07JfjDKfWjGL
	YBDw5YTA==
X-Received: by 2002:a17:90b:534b:b0:3b3:c6b1:2277 with SMTP id 98e67ed59e1d1-3b5e066acf3mr7258804a91.32.1796654670962;
        Mon, 07 Dec 2026 06:44:30 -0800 (PST)
X-Received: by 2002:a17:90b:534b:b0:3b3:c6b1:2277 with SMTP id 98e67ed59e1d1-3b5e066acf3mr7258773a91.32.1796654670372;
        Mon, 07 Dec 2026 06:44:30 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22838870a91.1.2026.12.07.06.44.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:44:30 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Subject: [PATCH v3 0/2] PCI: qcom: Add support for firmware-managed PCIe
 controller recovery
Date: Mon, 07 Dec 2026 20:14:23 +0530
Message-Id: <20261207-pcie-controller-reset-v3-0-1c9217745e70@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEfGFmsC/yXMQQrCQAxG4auUrA3UEafWq4iLmv5qpMyUZBSh9
 O6OuvwW7y3kMIXTsVnI8FLXnCp2m4bkPqQbWMdqCm2I29B2PIuCJadieZpgbHAUDuNw6KPs+4i
 Oajsbrvr+fU/nv/15eUDKd0br+gEZFNTWeQAAAA==
X-Change-ID: 20261207-pcie-controller-reset-2da896c596e7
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796654666; l=1615;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=GG99vBxPprhA4VRVwUHf2p00jIcCOdABQesPIr6mGjI=;
 b=1zEHu6fe7ahPlx8loQdUKAWMvXGvu7nsvaVhRAqW9sqpkpMeiDu8DD0wKwksag+jfU0ReFTAA
 hkCYU7WJ+QEAG7/m1vCjknZzJeoGx+r7IXnd9YLSiJrHtPL7xf+Qlx8
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-GUID: Wji8AWeLK2oHOuXI0nejTBE8J-6o2eew
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfX9QADUBIATEXG
 2ic7YZQUFyrGOMzmrhqv5W/E+FHjr+HnSEeOVlLTudE6VX2GqB5avXxg/OzuqtzZKQnGrcFc44a
 ot7ZfziyW9m4DbF25WEbcpjY49sb7tg=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b16c650 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=Vo1K_PxMkAQpuwCxzZIA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfXyGXJaaja5DDE
 4TCbSn63tv82fgUlmzW5aaN9DiyHLVsdWY5Z7NpUpCuqXzLLFdLJEefR1pt1H34zAa8MxWmNuIF
 C12o8ssd2BUzNrBgQIcZ3t3QwjqpIG3UG70oFiBbNWZ/YDd2rbiowWOyIYFKjE9DywplfPN9aKc
 kqcdabSYIp3aBJfTPBLtH6gRYzINs+rF7gbRGAZksEb0q+Qk+56JdOs47l1ErNO+k/0hVZj/mmn
 vl0h6CbM4kBKQPclFoVAGAp39tQW+L/t6cygOzyOPA0oW8lUp3LcUNY0LiqbOC0sA2iCrzmsFkB
 FHdRWtJBdzZK+5U19i5zpwz1RnSA8b5czZU6WcFtI8/KDXnDaaZI+XchekZQXFrGQ2mV8/IdyrP
 ScCO/YjfvSz5v2GcEBwIs+gmURg0OZOZsRSMAP8ick0RBCctOf/GDedLffbKcBG1aUQXxFAV8qi
 USG/7opd6rz7nhyhY+Q==
X-Proofpoint-ORIG-GUID: Wji8AWeLK2oHOuXI0nejTBE8J-6o2eew
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070048

This series adds recovery support for firmware-managed Qualcomm PCIe
controllers.

For these controllers, firmware manages resources such as PHY, clocks,
resets and LTSSM through the power-domain framework.

Patch 1 adds Root Port reset support by power-cycling the controller
through Runtime PM, allowing firmware to reset and reinitialize the
hardware.

Patch 2 restores the DesignWare MSI configuration after resume, as MSI
register contents are lost across the controller power cycle.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
Changes in v3:
- Rebase patch 1 on top of latest commit.
- Use struct qcom_pcie driver data in resume instead of overwriting it
  with cfg in probe, which broke qcom_pcie_shutdown() in patch 2.
- Link to v2: https://patch.msgid.link/20261127-pcie-controller-reset-v2-0-17467b64f5f5@oss.qualcomm.com

Changes in v2:
- Guard reset_root_port() registration with CONFIG_PM_SLEEP and mention
  the same in commit text too.
- Link to v1: https://patch.msgid.link/20261016-pcie-controller-reset-v1-0-51779736cf12@oss.qualcomm.com

---
Mrinmay Sarkar (2):
      PCI: qcom: Implement .reset_root_port() for firmware-managed controllers
      PCI: qcom: Reinitialize MSI on resume for firmware-managed controllers

 drivers/pci/controller/dwc/pcie-qcom.c | 41 +++++++++++++++++++++++++++++++---
 1 file changed, 38 insertions(+), 3 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-pcie-controller-reset-2da896c596e7

Best regards,
--  
Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

