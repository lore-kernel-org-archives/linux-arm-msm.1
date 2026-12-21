Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871734;
	b=ls4uifM+6DZGOVTFJdrnsJXCAUr240B4fc/yWK02H7sdaoWdER9BXAE7k8ls5X9+CT39
	 OIwhHC/ZPxM+RlsLVWqvdrI3NYu/YIYgQMsBStpE5/0BdFtPIzxzBnnevkkf8jhYbizyv
	 vXURv+eklJrAmg74cofPQ3DjTDiiy5TKxWCALYVW3C0O4FN2ps94VHCk7cFu80CKFQ6t/
	 sjJc11m+WYXseKjfru6GA0echhoy4rj0X3Dr7esvZU4fVUL41qe4zNgKlN7YpJYRoF8Vd
	 OQTTEUTxTxVkj4HUbFBuVsruskZ/457Yv+dA3DLt6tPduIHXYcU0cgBtzi6DIlvp+ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871734;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9Zhd76XMu/MCgjcVuDip5ApVcPJTl6SwwK2n2Vf26d0=;
	b=2EBML95S1WyNuhvEzm7EkGK2ls2PbtE3kkNO9wzjo/zC0CawNJn46BotKGA7lap9O303
	 WrXUM9IohAAZvoSFtCwFxAqItnFOb0c880q+odpJoJBqn37BVMt5eLeBavCt9ACy3Jhp0
	 7fTWGyUlc/HlzWG8HnSqhAwmYQhi7XhBhYguHQ8RHooTT4V/tBCblGNqzJqdBM94VcVe2
	 Xdb00+7UckH/BBsUCePcM+6psOJ+9Kida7GBZ5hYMgGRykfT6B62xptMXP/knpiFYUAj6
	 4Qh6KpKjiJh65sfPxkhY+m7cLlO9lL4pNO+gZ5QQI5O8NBmcxGee2RMTMqlf3tCwwnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nvlnzBD9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sg++Zlfn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C03A4606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 16:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C03A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nvlnzBD9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sg++Zlfn
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQXoh3826660
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 16:48:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=9Zhd76XMu/MCgjcVuDip5A
	pVcPJTl6SwwK2n2Vf26d0=; b=nvlnzBD9xOvb1DwaJl9EVo3N9KjADjt0s+FJ4p
	teT2y71NJA0D2lByzLm3UIpgbG+krpXncdlsmi6HITswp31qFAX7u14lDA5bCdpg
	HkVjOMLPh3Fmi7WgSdrKnlAgEBjWEGIVrSAauftVUp2Yzq8z5ioaGGwMctPOQqP1
	yybRe8QMA+8nPwX46Cx/M//UXUazH2KxDfkFwVVZQS9dA1MCytgHwYHs2ql1ytWL
	X5fLtgfHnnh8ShePibBGvLlzFdEKRmA6+0SnGYw7YlAPIXezDZEaHjbDJr3u1AEi
	230k/NNauvWRvN4A9/1y/odGU7gxRN/Xifswfmf4tvYl2UnQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq62prfm8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 16:48:52 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0ac2d8225so41825185ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797871732; x=1798476532; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9Zhd76XMu/MCgjcVuDip5ApVcPJTl6SwwK2n2Vf26d0=;
        b=Sg++ZlfnivEX5Fm2xdmy++L9V3cGVBKQ9Fvi2OP233K8eIM+SoE4mWB+F5ZaTds/bA
         7/APbUrwrwK7iO3cZ5AhfShpNAlIQB9nmYAyTy1OLr4INNXxWxWXfslZjq+nxt0jQSTA
         I07NH1sZ12hzvgrd0f2cy55IiXxzlQuGiM5BePRSxspytYFKY68wSI4q4kJ+MzACb1O1
         +V1VKIuyDR0PTcxxoyOKD33YJd4CKFiZz96Fr+LVPh/kiVbrrXae15AZs6Gm7uP3xD79
         Mlk006trZNb71uM82qa7+NmOygiqgzfneni2jfS5UtLmuQ1vww44LxEITH+OLhgZzxNb
         tROA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871732; x=1798476532;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9Zhd76XMu/MCgjcVuDip5ApVcPJTl6SwwK2n2Vf26d0=;
        b=P+GCNJcwVFRc47FrJq/TOZdNZDzUp5aeKhKMBY7fA3u7O+lLaStmSlO+JtK5dDdunW
         txmMx9Ehj/Ecc3Rp4YnjEuZ7IIVxcGRLxa2OcjFT6Nz2/gA8Yn4jO9W2yVROK5/df5lm
         yRg9onglhCXZOgniCPrxkMjx39lMPUKPwVEDbldQC8WcXP87zj3Y+IpgK+Cjrlyqa+dG
         5Wt/WPdFwYIyN0AP7LXOPAJZqdvKgnTYxP3C6zK+b6x867j53Xz2QoF4JM1Dl8HmquMe
         PniTKND52qFj/ra5tURZHAQa/5V7xrGW7ZycO/Owk4XZcr85cQVfI/ZKjefCYp5mquLt
         iV6w==
X-Forwarded-Encrypted: i=1; AL+hErF+lPeAWW3lf/nbd6jMAtevvdNWfPaP+PiXQswknsQprGZVyRV/PZ0SAtXHnshTIjfCERHbquN6klAEgh6M@vger.kernel.org
X-Gm-Message-State: AB4q+uH3RxQQEU1tA4NF770qac+75rv9BQ8ouxWAAUFSKVxklzgeILJr
	9sz9hzswehkF2YwE9iHW71GXS13ka4dqjgvcDDzxoqYfvXsTtSZwMHldBNrrY8QKKFm/CTqthY9
	SnQXjc/bGRfxZ2QBub99AGl1oZofyc3ueO8/4/snKfCjohHN2QtOPNM7A+7hrdSNRiit2
X-Gm-Gg: AZFdTZe6ksoANtDyYaq3T0GUdd5LTz3YP2KzWmBu0xBOdn5/UeOWan1wULA8nW2X9Qa
	tL47rBkHRPbKC2ddfuoGJDB1IfXbnJBp/zWD4rP3LODEn4cG/Jlo55aOShR6cUVH+NXbi/dzPS/
	9TnXdjluxCpZImYzsmWlfw8guiRx+0XqhWrP11rsdePaC8jIWL+Q6BZBhD2Cly2UQCSnXqApDiH
	0y3PY7o8tFet0tErTr9aL3xaQ8mWkk3r9f/Uo8hnhP9IWnABBB93U5aggmV8ILJ1IslXGKc2Fpq
	2jVCT+VNJ8rft9Hjxmrt9N7PqDm/tz4znxCSRJVcK48l6XgCxFkpg62j/hVMppL5lB9TfwG5MHW
	4AimjBpsVDRKiG2RwE7P0BVFvAL5srLLxU8tYDjG+O+BDqdawNKdYU+A5z4S+poeSNUP7/Y7V2k
	GdWRq16hg6TdRRpDI0Xg==
X-Received: by 2002:a17:902:f684:b0:2f7:2041:54b2 with SMTP id d9443c01a7336-2f7204155cbmr37540135ad.9.1797871731492;
        Mon, 21 Dec 2026 08:48:51 -0800 (PST)
X-Received: by 2002:a17:902:f684:b0:2f7:2041:54b2 with SMTP id d9443c01a7336-2f7204155cbmr37539765ad.9.1797871730857;
        Mon, 21 Dec 2026 08:48:50 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7bfsm48988945ad.37.2026.12.21.08.48.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:48:50 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Subject: [PATCH v6 0/3] arm64: dts: qcom: Add PCIe support for Nord GearVM
 platforms
Date: Mon, 21 Dec 2026 22:18:40 +0530
Message-Id: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGhYKWsC/3XOQQ6CMBAF0KuQri0pLS3gynsYF7TTSo1QbAE1h
 LtbcGOibib5yZ83M6OgvdUB7ZMZeT3ZYF0Xg9glSDV1d9bYQsyIEioySkrcOQ+4V1Zjc8cwYKp
 EyYCAIJKguNV7bexjE4+ndw6jvGg1rMzaaGwYnH9uJye29v7rE8MEy6KAnMqSc04OLoT0NtZX5
 do2jQOtR6b8g8mybyaPjGFUQi6MrAD+MPyT+fENj0xVUGAs04Yr/oNZluUFfzTCiFUBAAA=
X-Change-ID: 20261208-nord-pcie-fw-dt-2c683d0d60b0
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871724; l=2873;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=99MpLgNLaFGu8uux1DvMps9hXF77v/3EDShp4mLHgNM=;
 b=i0HBi0ZmTikVd+F1Zc4YB8IJ41LK0QRDBrAQpKyABQg/GG34jLx3fNV6UEqDxcjoBVAEip1FF
 hMyPqxDahrvAnn1LKapjE654Xa/j7dbhNb+NoLFXJ1tWNLHVPpjvn61
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-GUID: LB1WGy99D3vq3qYrCcC_C7q9DyPJ-89P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfXx8aOAqIqbpRW
 VLAXi1vu4ar3WeJJ9owJCSafnzZz8MTwqCFOr2WKEIRomA8QgUjdE/8XrHxTmSmgweR+M0zN5L7
 BHYZ8ZvBDoXPedHTle59dMDQRqXHlJw=
X-Proofpoint-ORIG-GUID: LB1WGy99D3vq3qYrCcC_C7q9DyPJ-89P
X-Authority-Analysis: v=2.4 cv=efqo7LEH c=1 sm=1 tr=0 ts=6b295874 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VQxoK0paFTOsteqDeRIA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX91TAUKLsKiTt
 eXFyBBM8f6XnsPKT8QS1vb5IyDXbamSaxFGO6x+RRi4HaoWfjnc7ncAmlNd0Y7V3lfWg7WX3r4l
 u+KT3RJhuP7z2WBB7w+5OYPzanglJw/SajvVhc+WV7+x6Q/Jgt8IZgJCGCe6OCQsP93cvrDZItH
 JBwA6M8VZ1U3fyG5V3bnxcQ7b+GYA6nwSuZ9205wFNB42tnB93l8lt/yuv71qhuXSKdsXZ/RKEn
 nsRsheQCZo/1lfTZfWB1G5eGlEZLlTJtzMuDnk5lE3fR08XuYizKxjvUb/jy+2rg47IXhSmzSOk
 EnoK0f5IJoU0YNEqYaHDu4yEIsOjA84/tLiBKIUjwBzKKSS7f0F76rg/Uy0CxJU3J3UGEKtYTiT
 BzIFLno5XVM1r1GGlLMQ+/kq72CZ4lXm0o7YaglPyzqGMCqeFLlaILOAXMJncLs/yb8wwgA9cGe
 G1uRsXEdrJ66mrIWLow==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0
 priorityscore=1501 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210040

This series adds device-tree support for firmware-managed PCIe
host controllers on Qualcomm Nord systems.

The firmware-managed PCIe implementation is compatible with the
SA8255P PCIe controller and is accessed through an ECAM region.
Update the PCIe binding to describe the Nord-specific compatible and
the optional resources required by the firmware-managed configuration.

With the binding in place, enable the PCIe controllers for Nord
GearVM systems.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
Changes in v6:
- Clarified the purpose of the global interrupt and update the commit
  message.
- Added reviewed-by tag in 2nd patch.
- Link to v5: https://patch.msgid.link/20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com

Changes in v5:
- dt-bindings: Split the optional "global" interrupt into a separate
  patch.
- Link to v4: https://patch.msgid.link/20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com

Changes in v4:
- dt-bindings: Use "qcom,pcie-sa8797p" instead of "qcom,nord-pcie-fw"
- dt-bindings: Reword the commit message and update the subject.
- nord-gearvm: Update the PCIe compatibles to "qcom,pcie-sa8797p".
- Link to v3: https://patch.msgid.link/20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com

Changes in v3:
- Drop the per-controller "ranges" overrides from nord-gearvm.dtsi and
  reuse the "ranges" from nord.dtsi for the GearVM variant.
- Add the 64-bit prefetchable memory window to the PCIe "ranges" in
  nord.dtsi, shared by the embedded and GearVM variants.
- Drop the soc@0 ranges/dma-ranges widening, already applied in
  commit af534dd07eb7 ("arm64: dts: qcom: nord: widen SoC bus to 40 bits").
- Rebase on next-20261207.
- Link to v2: https://patch.msgid.link/20261201-nord-pcie-fw-dt-v2-0-fde9a08b1385@oss.qualcomm.com

Changes in v2:
- nord-gearvm: Use PCI bus address 0x0 for the I/O space ranges of
  pcie0-3 instead of matching the CPU address (Sashiko AI review).
- Link to v1: https://patch.msgid.link/20261130-nord-pcie-fw-dt-v1-0-117d03dedb1c@oss.qualcomm.com

---
Mrinmay Sarkar (3):
      dt-bindings: PCI: qcom,pcie-sa8255p: Add optional global interrupt
      dt-bindings: PCI: qcom,pcie-sa8255p: Add compatible for SA8797P PCIe
      arm64: dts: qcom: nord: Enable PCIe controllers for GearVM variant

 .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml | 15 ++++++---
 arch/arm64/boot/dts/qcom/nord-gearvm.dtsi          | 36 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord-ride.dts             | 16 ++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi                 | 12 +++++---
 4 files changed, 71 insertions(+), 8 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261208-nord-pcie-fw-dt-2c683d0d60b0

Best regards,
--  
Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

