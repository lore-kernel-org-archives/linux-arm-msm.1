Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042174;
	b=WQpVShBop2GYDgQhSQUDu+q/1HnmR3tu62S2r7jariIeLXpu/R45G0H1GK8rjaGILuKc
	 SVSUlMMefQvBPN5+Vp3+79pu+4aEQ7dZfAR4p4CB0vKasbIg2AdTeDYZ0Q5EpU8N2jQBQ
	 SpkHzAnJAV+aF5L4xAwEF4VxNr+/OFQ17hysuR2rnuil9EMv3dvspBhJoqVqptuIHm42u
	 3dOlTLyUlawocfh3jn2RwgeBnKw/bp1HGbRjv9+IIJMVK3wC1cQDK8+Q0yycYYLduM/tZ
	 3hqcOZahV8QkWlAy/wiJ2XqC3bIfDh396SskWm46oZQJfy7Gd1fZIzPr7FohQ0uE3vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042174;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2Zc/dF4fyqFQ3ZriYnhInCkS2afyQp3WHwuq0MPj0Tw=;
	b=GUX+G8q4K7F+PNGN9mcavVPkglqAXsajOBrsDec9S4Ed3cSzRj5vq7EaEtnDrr1XkZDB
	 +8U7iaktxwWTiueL+Nso2A6iQsi68IPL3iYcaX9FhdhrvmkG13BQ6we43c61kWRPb5pdG
	 tYFrhghicJfy5nFlS+Ubc4jNKGzUbRAyEgKG6WH8Hi2B4ckeps7FuJqeQ33/XnANCgmrp
	 p1kudtKTSqCjBO3ELaYq91pton5gAiwLuv80AvmGysluYNKuIersdoJAJ0rynRCzq+zTm
	 TlZZtW3wv+HxWFj+JIf0JR2da8RGrJb8Nrvq/scZpD+gAt8NzIdDYlFgq0E8D4e61bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jf61f0KD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HFrdSwFy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A11606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A11606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jf61f0KD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HFrdSwFy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V5Xt3018066
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:36:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=2Zc/dF4fyqFQ3ZriYnhInC
	kS2afyQp3WHwuq0MPj0Tw=; b=Jf61f0KDLDdO90SGwKsIRBq6ozONrmhDLo7F4V
	/7hzo9x9ffTR/VDRj5ZApl6o0WzFH41C0LDkyy53a81fjIKJ5giiRlK+Bvyq4frb
	sqZaj7buMrPmTwV3PEJkiACle3m7+Gsbh6B+OGBqwRgnjG2Ir/H9G+6hUjmIXPDB
	bDActShZclefpu7aCTM2n7V/DU42HlgJ/ACEm/FSpOK1d80x0CIZiBMv7jqy2OWr
	y1xIqnaCxy1pfS3xkxm8CnbrHQMHpes+axZNP2wHpnSF86aKWkEKHN5UTT+0wjR7
	cw3xxH2HiS91jRBZ40XxaSwCDPmYJ2qB5KFuDG6yTlHXQ0Hg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qphp44-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:36:12 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdea3a64d1bso5081887a12.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042171; x=1796646971; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2Zc/dF4fyqFQ3ZriYnhInCkS2afyQp3WHwuq0MPj0Tw=;
        b=HFrdSwFyIJNUfI8NiHQUg59C17KeJNoBWUqSNPDfBwJbDOTvQJs0Vdo0Snsf3V49Q8
         WoA6wYvfKGLgw4oh6TsB8PTL4Gn4N7uWzvevTYuG+VAhfQLssHgA3O+ewabwisAxOdb8
         OrnAVJUze5J/YgHHwTwlGqp+9Fgqc8xBls4MsBsHFrvnazucUPLQGaeWmrLejQlaaqtw
         ddiStPqsrHcFOJdnikPDZ6SUzYjw1eBgXhmFT0xEGwUZysMgmimIQVQ2IrBiaZkehjdM
         zZLPPNGUAcU4QlpWGScGwCqqbRpPOoqjQ8NPgCNRINx2KJRLRNDI4nJfEgKFyoCXGZ+k
         9fAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042171; x=1796646971;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2Zc/dF4fyqFQ3ZriYnhInCkS2afyQp3WHwuq0MPj0Tw=;
        b=VM8YqAzCSUwKywH8LW22kdi3hsV0798Mlu4FerblTwbsCQ5/3vjc5ARuHkJhHY9KWH
         5uDrldQmW9NGkJ9CXPHs6ixIDhJNdQfwEjNM0+JEi8O+Z+EAe+kmtZ37nF2+7OvvE1le
         a8/BtAMgrrEE7qo/cNV8gfTDf40qta+9cYqDcW+wrlNhMC8b0eiBvxgrPSXly1yoApQr
         w6KLRombiqZuc9IEl6z55O3/RNyTjtZWmHrvHrh9Jg7fciXowliDlEZF5LfCd9P306mI
         Y5cNW/s9UyXWGja7jNWODjgYHq4Qx8st+W9EvkmJgGSTlNYA4C3Dfp09P7XdcDdsxUvX
         L0qw==
X-Gm-Message-State: APuU4Z8uBFGDMd8jmmBHD3ZZQ1pim10SAvb3rgwBrvAfV8Aa5GqRUgLV
	FSQf83eQZ/e6axCug2fh6xkgKrmkXzNUQLsXfPQZWU1sgOuTsFzytTQqJW3dfH8oE6kxV8yXxUi
	/6GDPb6Z5Z5tsngPHhCTGGZVIrEwJ2O8z6tbH7F39xVCrbVZGQQbL+wX7aNomn2X/+S+2
X-Gm-Gg: AZFdTZfYbswodsWifdtxYPRcfH5pjOnESC5dFOPiC0dRUFI90poUn+LG63tYnprE4Hy
	DOd8qW+f8kreh8YLXOH4Hcr/MguUJ7yRD5eGoSw2tl1ND2FjoLKJZUEz7YEsJ6Eq6tECI7rp0cD
	BVWmPFXq8SuamNblsDBkS+s74L3RDuLtZc6iw7FiLQhdKunSewMg2EP45DU7HfSr/AaBLLZLRV6
	6lrPiXJ3Y+NzAKhf/tahrfV/HMr6w6cvHqnTwjG0Hjcl+PJZKRhs3ARXx94c3tkK7VodWo1r7g1
	mPmGqNv4Z24QNJw7rOd+T2EEG9xd8KH+QPscTYcYvf555U0KqbM4ECmFEknE+yM/yp6uI5ez0M5
	bptEhcCezv9afTgvq62CY5Hg/PKk+KOrwqIRx8IlbyCvRCj7JqVVQ5TecpzWGDSBtoLUV5LWkd+
	PqcZBs2B4=
X-Received: by 2002:a17:90a:d2cf:b0:3b0:9781:ee8b with SMTP id 98e67ed59e1d1-3b41c9e46b9mr34119783a91.26.1796042171401;
        Mon, 30 Nov 2026 04:36:11 -0800 (PST)
X-Received: by 2002:a17:90a:d2cf:b0:3b0:9781:ee8b with SMTP id 98e67ed59e1d1-3b41c9e46b9mr34119738a91.26.1796042170906;
        Mon, 30 Nov 2026 04:36:10 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25665550a91.0.2026.11.30.04.36.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:36:10 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: Add PCIe support for Nord GearVM
 platforms
Date: Mon, 30 Nov 2026 18:06:02 +0530
Message-Id: <20261130-nord-pcie-fw-dt-v1-0-117d03dedb1c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALJtDWsC/yXMTQqAIBBA4avErBtQC5GuEi1Kp5oWFtofRHfPa
 vkt3rsgUmCKUGUXBNo58uwTZJ6BHVs/ELJLBiWUlrIQ6OfgcLFM2B/oVnSmlYa0KbtSQaqWQD2
 f37Fufsetm8iu7wbu+wGNQtT/cwAAAA==
X-Change-ID: 20261130-nord-pcie-fw-dt-d8a18e684b42
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796042165; l=1308;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=jIuVJoTQa9gw5sfhEigAYMbUp53ewhZuvx3dPWzEfOw=;
 b=8YM1kUvoAaUpZ50GyLBB2Uq94AkEsBIj0I5/RZ6ffku01BZoY08RgLdff1jTVaUi9PePFLyrR
 FdnUkcrr7IMAy7EkhqhWbMwgdwG7vHtk/oYNB0BSubHuKqKsRCWbA2Y
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-ORIG-GUID: -Q-VsnBmHVhZiiKemOzyQv7Prrznr5kU
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d6dbc cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=E5eVi-bR_aSOTfPJQPUA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfXy01MGPvjAIRl
 HLUelGwP93TmTDwfnPeH5yD+raLzFWSb23pbeK26SZ7jvajIylvgz/kKxeJoBFHSVONg7qig+Sd
 UvZxZGOhK0MggelxVOTLMxe0L7+AYgk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX7JFVQJ0rMlTS
 1S+LS6Ssw4JiAK4cGet7Yef/kQLxU24K19VV8mTDk28L9Jm46MbJzvHZETX9hr/gcHhr1zLucSH
 klCJn8uMbU4YZZ/KYfvyxA6vIxCx+mhMvehpJ8/usqvfL7o7I+7htHdlRNfq31h6xqqvI51AHOS
 9YW5fWTerOWuzrMdex0On2DRAVmloZG0vS9Ln1+dQTBZHd35EcgdlayrYON3YPAeDsnFzwAPbk3
 +6/vGD+mph+BvZz+i3Ytw0fIfEAbVcBD3C8gI6JV8v+cSkHv2jKv8Z7CqQKpQWvb5Z7coGEHaWF
 qkZv7OFufSqJWTYjbIp58kU0U4z3fav3FvT5S0pjq2oLsw2mWD1eKcYGuhcu7+M/oQwtXw2tmUX
 u70nb0LZbXp7jPBH8AfviOVuS9t6kQHSZYUg8XaP7+TDglzSDENOUyQNr7+rXSSNPVae0lT3Y29
 mq6IucMejHch/5K4Hzw==
X-Proofpoint-GUID: -Q-VsnBmHVhZiiKemOzyQv7Prrznr5kU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

This series adds device-tree support for firmware-managed PCIe
host controllers on Qualcomm Nord systems.

The firmware-managed PCIe implementation is compatible with the
SA8255P PCIe controller and is accessed through an ECAM region.
Update the PCIe binding to describe the Nord-specific compatible and
the optional resources required by the firmware-managed configuration.

With the binding in place, enable the PCIe controllers for Nord
GearVM systems and expand the SoC address translation window to cover
PCIe host bridge resources.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
Mrinmay Sarkar (2):
      dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord firmware-managed PCIe
      arm64: dts: qcom: nord: Enable PCIe controllers for GearVM variant

 .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml | 15 +++++--
 arch/arm64/boot/dts/qcom/nord-gearvm.dtsi          | 48 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord-ride.dts             | 16 ++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi                 |  4 +-
 4 files changed, 77 insertions(+), 6 deletions(-)
---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261130-nord-pcie-fw-dt-d8a18e684b42

Best regards,
--  
Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

