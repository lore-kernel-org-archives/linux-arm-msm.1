Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879649;
	b=Z4FZGIlViPUcMVf5AddnOYOOXzkjzOxO8F6ooYdrsBz0BEEbhZCzB/HQRr5//EFvLtrX
	 pOeWLMk3mPjf4sT7pL3FSrWbNKeE2VhohwjQYy6vKn6nmA5aijptUQJhK3OhtR+J4cd8F
	 KDYjDXU7ath4QHmj4IKQuITWjmVtaW01xK3GLuTwNV9wFKTHhmmfKXIWVbnqWlf9P2pZy
	 qxxHi3SkcwkNWMrdpf1ZXkv8AoabGXPoPV2qn+chjZrkZjndIISzK1HhH4sHUg9VyLKxm
	 spnaKnjFP9qde3fOyaegklSthAysfIcK28x8ey4frqF56gL+r2kia7FJCKbEf8CwNMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0Dx1zzohUyv05ZvmtlyFTwyDdaMRTawLnu0L7OQT4oY=;
	b=ZZieYHuSI1yfCUsdxovWpaC1G7geljj51ITNdnyj67Oe0H0Oo0yx8zolF6mLHfIFryVK
	 +xL6KH1cHbKt3LRdNollG4KOL/JViPQv46nAuLC3TMRYWK7OnIbp/K79foC23jw5in6Ii
	 98x+j/AihmV7M7pPzgtDV6Fw8OJpts1JY1PJiTMYTHmAy7bjKai20ATEDE2EYTh1u7yaE
	 sPkctnahxCrnclw448+hkwN1GGi7wb63VJYd76bdWJxt75TfE4loOBj2ypukM49Hb70H9
	 imyLDUQjc7tV8ppN/X+nvWmpiB3q9EzSAF80HHiGS3pPF9XUkEeCT0UdQEM+dCnyPvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kockBJ9t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UYcX7D72;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AC46074FA2
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38AC46074FA2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kockBJ9t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UYcX7D72
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQKY4874404
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:00:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0Dx1zzohUyv05ZvmtlyFTw
	yDdaMRTawLnu0L7OQT4oY=; b=kockBJ9tsqtsYYI7FNlhh6uj1dgdZvGZhJ1G0B
	Ujjtjt4InEurAwusxSVz7B7m4CQ7dUBg2rsjUQO0Op8ikOcBa7mgK6SvynDglJXc
	88LpQRczgQtzKauSYVyJJ9sbE3Gy4H8hX3mC7OYbcPgqOZuwM6oL5gb3/ArLZCAw
	bGTBCDX4UnSePRxKZ2E5S1giFJkE/pVOGSc+w0bSch6+ZcQ03QqjdCe/SqMFkVMb
	2lPMSc2X6aXrCJRl6FUD0tGSty75SYTI5pWF5mIQZoOpTjh7HdNpdidzVrW0AtG1
	CNYajt58KOPHCL4QNs0zoLLaBY4fugCUsftUrql31Ybf3SYw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu1rrd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:00:48 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f71b09ea9eso1344205ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797879648; x=1798484448; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0Dx1zzohUyv05ZvmtlyFTwyDdaMRTawLnu0L7OQT4oY=;
        b=UYcX7D72dTz1nCyRVItifktjfGkMLm+rXvFgODSajzTuQHIyjk47oaNq39B0RJymCz
         y0sn30rUpkJQY7p0No9gjVR3zjKgHn20Kd9VGs/AB7QPgYKP9jgpi2YmKwvOdwVg0Gwq
         ZjOyobSTMYOeQeu/PAwnO+yIH4l0U9jITH2k2McPLlwSB5l41R+uJ66Dfcf+AvmIy5r1
         lyqiuOlLLlMhVCn9U9VEbM1/xZ0R3onsm0MIJWpBozMmparqb/fHvktNMSVmdHri1++5
         8bLlthpBGxrZyOkIYxapTqgWjTBU6QUxa3db+f0HmwYGkSPNTbYelHAmQY8TFfacIcU7
         ul2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797879648; x=1798484448;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0Dx1zzohUyv05ZvmtlyFTwyDdaMRTawLnu0L7OQT4oY=;
        b=Pi1eidqv314mbA3qn0m6J3eeR143WRv503XpBBfjbSssYeTOf54Ot35kgmSVavTzDG
         2Iaue5qJ7f9IrxZCxT9EBaNKxq5s593K/ZFDW8SMZdYZP6IVi2uEN55JDsW2D7cKFuLZ
         7n0diQHQ9Jp8/fN4xM6SRhm41jHVNB0Jw/x44+sqon7zjZHs+NMODmJWAOUIEHEf6IZG
         QlxyVEy/Vw2z3QA/eXbWuzQriri6HUakYKeKBxFh0euQD5tKU0sWo1Ilkk6Xh5i1Kjv1
         qJF+2dH4VZCnlcCwhhhM07F28xz96FPu9+vFGVbv/YiX/+SYI2rUxONsnEAUu0brEiAD
         Us+g==
X-Gm-Message-State: AB4q+uHHyIhhvV8/uoK5WxWE5oVxuW5qALTZZA62yNDl9+Dsxtq7Qc5v
	6ijKbAgkpBk1RgmbROH4uwDhKFNw79T9i6rdofd3DpyS0C0pXE62yB0m0jktJsfAlGeoZLb0leg
	ilxAynU191a/zstOG/JwYYB2VxxX0nnUnyS48OBYENtUUrTscaKyKziC3Q8HnzgioS9HS
X-Gm-Gg: AZFdTZcYZZ3cxZbvnITRpZ3pirdiMGbfwpdxw17l3FeBL1zWzMMh9GyNCmVcKjbHAHn
	8SWLhj+EB5rLr6ReHb0n5sZAGmeXK7aWIKxfR9QbNBwAvAU9rplhQMSjXCXGYv7v72PMgpuNStW
	+ZhIJOjE/Y/+2tp/yOqmQCTJvzyEeUtqkoNz9ZF2Otdnu16L27KRBlCYj67msXlm+Ed7aHZoNhE
	TL/KXmuEnx4NuL78p/1XMkIrxFx/oogmgBs4HuzDM6btekuoEJI01OjkgNlmchTH/e77KEEfQCG
	txfz7A6T9BslTKsHyHqcuJ22EgGm3kp+ROsDnXqUcqWJ5cregeYL1vblq4pdgqJHIOQCn78CeTu
	fRqaPh8qZvei1Eaty3lMDybtLb4chmpH2UDi/YyyQKFkSllwomLEENniamEOkz2ltCqtfpsOrwJ
	rg6gf3oEDSzlXNZ7wVOg==
X-Received: by 2002:a17:902:e84b:b0:2f7:2723:668d with SMTP id d9443c01a7336-2f727236e35mr38503585ad.32.1797879647347;
        Mon, 21 Dec 2026 11:00:47 -0800 (PST)
X-Received: by 2002:a17:902:e84b:b0:2f7:2723:668d with SMTP id d9443c01a7336-2f727236e35mr38503285ad.32.1797879646843;
        Mon, 21 Dec 2026 11:00:46 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm41978945ad.28.2026.12.21.11.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:00:46 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Subject: [PATCH v4 0/3] PCI: qcom: Add support for firmware-managed PCIe
 controller recovery
Date: Tue, 22 Dec 2026 00:30:40 +0530
Message-Id: <20261222-pcie-controller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFh3KWsC/4WNTQ6CMBCFr0Jm7ZBSfiqsvIdhgWWUGqDYKURDu
 LsFD+DmJV/y3vtWYHKGGKpoBUeLYWPHANkpAt0144PQtIFBClkkUiictCHUdvTO9j05dMTkUbb
 NuSx0XhakIGwnR3fzPn6v9Y95vj1J+/1sb3SGvXWfQ7yke++fY0lRYKJLmSiV5aTExTLHr7npt
 R2GOATU27Z9AazI6wjTAAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797879643; l=2469;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=4heZZQwLzWq1qISSUptE3GCCUj1e3kHMHPPt87k9+3k=;
 b=6Gw87Z6n4HG2Z8FpJ+2ljMpwuHF9sAkaItd9CJS6aBBOucZaC/yRvhB3xCuMMH8NS76U6ALLQ
 ELls15gL6w6BpTAeN1hbBPA6eBT5NFgUAgu3D5X1IBU8o5ecMHcUH8H
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfXymrKnkk5ohRr
 yYlQLgTXlsAN3RSM5+dOAhHxXhLW5qNWIMU3SA/ZjZGpp6VJE9sDxtqumox3n6sFIvcHyvA8+XW
 7Rs5F8QZfPTkR3e9hTGlqf8iIRG55+BYt6jdWzby86gzNvykxA47f07LOZvR0hNgP0hmj3Hi1oG
 k9COXhs8MBiKhAwPlkYKMlWwBIG5dIc4CKcOxYB3URRcN1e4sqDzF07SHPZ4E0OuO5tngOrOFJu
 OCXiptphSqEeA6IZ4r/Jd2a76u5ZIfaKJH0r3CQ6sjhigmE6j1P4hGmFBnKyWubfc1gZ8qhjXBB
 hcuTDts73EvWvNpUF1htBrB3aYhoIxq8Nj9jhbYn6zwoCRqVTuDoQQZ7140UK424UCPM2vBlaFw
 aJePguvzKI5iaZvBVx0Jh0bxWvHlBurMlSvs4ljlm8iCG98tNjWjQE7CzVQBxxBdf6Wjpw6WKmD
 1EDkr84qIJrp3DGqePg==
X-Proofpoint-ORIG-GUID: nFXkgXjThGzK5uNfdfWcLs-1Ny0h7usD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX6doSRvIldooc
 qlk/MlCkrnIf7T+Y+8u83ScnYTW8rfXwh41j3MJHKkYKFtau97lK1AfRJy21tdXsBiY7jZH3Ert
 Loh8oIiz3IJqhUdK3UYXR+9Y5z4z+0g=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b297760 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=bO3nxO6J_sSa8RsG3WgA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: nFXkgXjThGzK5uNfdfWcLs-1Ny0h7usD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210043

This series adds recovery support for firmware-managed Qualcomm PCIe
controllers.

For these controllers, firmware manages resources such as PHY, clocks,
resets and LTSSM through the power-domain framework.

Patch 1 adds dw_pcie_unmask_msi(), the counterpart of
dw_pcie_mask_msi(), to restore the chained MSI handler(s) after a
controller power cycle.

Patch 2 adds Root Port reset support by power-cycling the controller
through Runtime PM, allowing firmware to reset and reinitialize the
hardware. The chained MSI handler(s) are masked across the power cycle
to avoid DBI accesses while the controller is off.

Patch 3 restores the DesignWare MSI configuration after resume, as MSI
register contents are lost across the controller power cycle.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
Changes in v4:
- Add dw_pcie_unmask_msi() as a counterpart of dw_pcie_mask_msi() (new
  patch 1).
- Mask the chained MSI handler(s) before the power cycle in
  .reset_root_port() and restore them after resume, so that DBI isn't
  accessed while the controller is powered off.
- Link to v3: https://patch.msgid.link/20261207-pcie-controller-reset-v3-0-1c9217745e70@oss.qualcomm.com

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
Mrinmay Sarkar (3):
      PCI: dwc: Add dw_pcie_unmask_msi() to restore chained MSI handlers
      PCI: qcom: Implement .reset_root_port() for firmware-managed controllers
      PCI: qcom: Reinitialize MSI on resume for firmware-managed controllers

 drivers/pci/controller/dwc/pcie-designware-host.c | 19 +++++++++
 drivers/pci/controller/dwc/pcie-designware.h      |  4 ++
 drivers/pci/controller/dwc/pcie-qcom.c            | 49 +++++++++++++++++++++--
 3 files changed, 69 insertions(+), 3 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-pcie-controller-reset-2da896c596e7

Best regards,
--  
Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

