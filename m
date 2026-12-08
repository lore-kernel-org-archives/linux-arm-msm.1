Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737565;
	b=osuOZRUVKHRt2zakMU8j/j7vOiBJ/dwDMgZoq5utU11xgq8htc96rF96HQNwQhuX5ZL0
	 gNohIDkfGKRQmTpbUMFOcZw68pAsQmTS9rsLY+CBMU4HCE/iK+hflMSyHEt11Wi86o+JH
	 hcdwNsXj3Xq2YiMdO1xSq9R0ThQE9mi3LCcB5a7otWqA82n7FQkdIBX0hpTfzsL095tyD
	 Nqn13yXX7ddGr8tl+jIVaffhkfdd4GM2uSA18YiS0hJ3bMffMISSkEQZgDBJ4bVSAGTiy
	 ZObt7+sRp1QfTmaGlCG8NDW4TYpGIAc/g0F9IcYnlkfnIWJR1Fx7cD1b8nGDScnf59A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737565;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7cRxCFF2n8LOyV4RJBqulQrOymHL3bSvWr1zX4LJ5LA=;
	b=vTPUztZOPKV92QvIhGV12sreMOzyDvefrWuUO2Mb3gHW6H8OM3l6tNWQuJ/VTfI9CxbP
	 Q2UV727HlKw931RmMwgW1XgrphMOVKF3aq68zytZlxAq6Tdvpg5MkAA/1VbkLQUSTHxuJ
	 ulQZgXO1wwB41WrKKwhYZUWIe8RHME2T2HD5FtWfYprUbjyPAXhGJygD6btnO6Tv386xi
	 QieilwvSNzltcrvj2NcEyDlw+jSrRfFaf5Z8tt4MxN2WVjIypH7d+fMJAxSwkvm2gWNDj
	 7B7M9dT5rjYSlYyv3ApQVM0aAbzBvpqgAAJWQKBkkTQXwJ00BuiPA4hwqA3sd1j/0bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YrOiqtwA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OeQPcscE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D5A606A335
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 13:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9D5A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YrOiqtwA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OeQPcscE
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBGxw2219530
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 13:46:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=7cRxCFF2n8LOyV4RJBqulQ
	rOymHL3bSvWr1zX4LJ5LA=; b=YrOiqtwAWb0BivFuDOWQt/YWEfJL04ApyJDwWU
	TYY5/j4B/a2/qYVzLBDwIplZZBRK+ZFYXIQ+nQxzTtRuzkkEqQ3pAYZ9WvhYIJM3
	/tM9SnD7QWqXk7m4z+9RRexFcQAENe8eXZ9JUzfCVKRqyOB1QSgMOxhdA/DK4UhR
	ffkE/Thu69N2iYmoI26NV9adKswcZetb1Gnu7WpljvBz4vM4HkDYuyrZXhFIqlVb
	2XQ7MP59TWQRx1WVw4Au56xaT0JH2AyRiV95V+1tGDtl1Dx9d1mZRar0NAXHUVVF
	pk1pn7Y4ltcOU9KxmFSibma4t+gw7CyyH/Aphk1HkzbbJ7xQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp9a5d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 13:46:04 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso3957894a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 05:46:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796737563; x=1797342363; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7cRxCFF2n8LOyV4RJBqulQrOymHL3bSvWr1zX4LJ5LA=;
        b=OeQPcscEnHh+s1tLVliX0CpbZj/PZ0tEDanU04xFC3QyDc5LLJxYDGX4oTlV7cXRZi
         useUPqvU6G/K5h+1XvZHn/E6mEXMSVg9/apFQRCA326KF3SycYHaut1P92sfPckoQsfa
         n6S7LrCuK7v1yVJSu9dTNq+xfNhT+YH0xHgC/XK/BEzBMkgzsTs/zkqrQMwQcbc5unYT
         uYDWMwSjA3uB4EDYf2MDBJBNho90QFVS71+SMJuJDHVoirWZxIgaDdlmBZEBBLv1GXtT
         LmE70ObxHJtv4z4Tcg55lmt3Rb7UJa0yvAiCVPNY5TTJt12PIbVeSFa9p2WKbzs/qbWR
         qLyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737563; x=1797342363;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7cRxCFF2n8LOyV4RJBqulQrOymHL3bSvWr1zX4LJ5LA=;
        b=vVTXcgAVY/9Cn+JlpUINxdQXdmsLWKddVsyAwaEEwSVUsP2eOXQRUEFDj9ho1PkE8b
         0g3k/C1fga4huomUkvh1ijh/5ToTrzAsf6oXxW5lc3qK7Kr3X8cZNzE6svEAZi2lc2pW
         WfzFsB3ZPK67hXoDMdt+onP4kLRjem9JKNOMcKw8uUlZq59mU59B2GKkGmfB+lkpmcWv
         P0OLP3Sctn6tcBhrvoaGtcq6FxZrEwfUv5xMgHPqovFS7uU0GF2ygq+OPpdtuFZ/IItd
         oKle1UjZFG9Gve8mRAWYFL5KuCJMg3Xy3qtPpRLN0V3yPJXkYtgroGmYTKzcVb0t9fSu
         k7Kg==
X-Forwarded-Encrypted: i=1; AL+hErH12t29AukSzPSR75V1hnjViZ/SG/mXSasijQIB9wntywTFfqICsEOYFK9L6UEt1j2I4r/zijzj+zdmd7x3@vger.kernel.org
X-Gm-Message-State: AB4q+uFgL3wq33+IiDs1ikE8YpMmw43po+mZ0H0NzfU0upkBXUtPkt+N
	vJ4J3Yir2GrWOyX8WP8gBkOpMVSZUCuzNPK5ATDqNEPa5IkPx5V8r/gIk2bmfXt8m/PvWHOhXB+
	upwT7XtSi5V7mlQb5q/HTqgE0E2MsaMYRH5rX+k5EddiylTtUH9cKN+ztl6J3Zs4J1DHb
X-Gm-Gg: AZFdTZemeLNEg7/CPpgIDRgGufO0Mi9aDAeehV99lq2BvJ/6nrlqoY/+S60j3EbwDiT
	PcYryiHV8oVboyyXpJWRUkvvMrmA1uZf0wIKIPyBezfPIg78tlkqNXZEPrh+tVafwEMQ+0w4bER
	pfpfCfraf3CbvWoiSp4ydSJ/DGaEaeuV1i2aSldqF5aLSzcDaf9ONYYL8RZbWEQjr+jZiopOE8q
	9lonBacnslepsoyRfHz8oeaaslw7Nq8DGZzsa4WPisxVJpo+/1P8G1ZCZSuuCmuMlO21ayX0Jp7
	KgE+rRvC21Kv3IFESM75B4+uewUdioITNASw/dyPYfHyt3tw/CmXlZPnei0lwz83jHflwpPdFMO
	V8UIu9Ri4ESyJptB/SAwu6k5/EIav19L9tqgwgsAwmaJVDtYgN4wJBUcvMIMu4hPBpueGIpmpTY
	EL/hOgKv8=
X-Received: by 2002:a17:90b:4ec6:b0:3ad:1b31:92d8 with SMTP id 98e67ed59e1d1-3b5e066c4fdmr11949611a91.60.1796737563296;
        Tue, 08 Dec 2026 05:46:03 -0800 (PST)
X-Received: by 2002:a17:90b:4ec6:b0:3ad:1b31:92d8 with SMTP id 98e67ed59e1d1-3b5e066c4fdmr11949581a91.60.1796737562745;
        Tue, 08 Dec 2026 05:46:02 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd406afsm4692217a91.12.2026.12.08.05.45.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:46:02 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Subject: [PATCH v3 0/2] arm64: dts: qcom: Add PCIe support for Nord GearVM
 platforms
Date: Tue, 08 Dec 2026 19:15:54 +0530
Message-Id: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABIKGGsC/yXMQQqDMBBA0avIrB2YRgjBq5QuamZsx0Uiia1C8
 O5GXb7F/wWyJJUMfVMgyV+zxlDRtQ347zt8BJWrwZCxD0MOQ0yMs1fBcUVe0HjrOia2NBDUak4
 y6nYdn6/b+TdM4pdzA/t+AOYyFptzAAAA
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
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737557; l=2125;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=aSwxSfVl79B7MqFFr2ATl3CG2dJnaJInUPxd42MVZwE=;
 b=5JOHjcT05L755r8A8JVSs/4cLGwN04Oi10gou54+KhPZE2xGKTYHI7nwIC2x52u9dkUadQI4h
 NdPa/g291NZAg5G6X8KyutA6VT9f8aHSffYOsKsFtx+Ki6lB82CbvTj
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX8iHxIjlO1iUb
 6anLzdrA6zY1i6zHlAjlzWSAQnMiFtdYha46PNikXdf6BuKxgKzoxfSvsgvqzcO0np3iQRxTml3
 JHazYCKQni7uTF0elkWy5iL7clNqrxs=
X-Proofpoint-GUID: NXWuSIKslbeaFrcKG1lj4hH2x54lGtKx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfXz7AGXXHxKGqu
 f72+1TSWlRDSkhmbOOqOG1HNXZnrGWZGBLACIxRpnQ/gxJ7DuVKZ89ngg0jXlWBAeyh1plv/J8B
 BaYrZsOUJlh1OJ8wnFLZlH19WBAevlnUlTM0k/1GMMFokeOsy87jXGwedYODOd+wDE2ij4LixtG
 IIR1Vl4s6MEp1HbEAVFGMsXs1vbzAlZRjoTMCYNFlFdEdQF5d4Bh9+RdYFxHfRIbeGfdv/3QoyQ
 ILvigX35ugVaPGOhbuFZETjXLAS35SlmuWpJL5Zr2lRRC84iOEJ3qL9yfIyx4RI7hxrU4Rm40H8
 rLDt/zVb7CgOe9UBi9JfQXcoqDVpvxYfh8Bl/TUomlPE1Isbszot9AVGsDOlniSr38B9AFhLj8Z
 4c9eyFnXMiWxesjGXBGd2j3oE/3jbfmg15jS+AvOD4DqjhvsLM+FTWfuZxsOs7zhR00IxgsWJ9V
 aVvsO9auxGPUceJwmiQ==
X-Proofpoint-ORIG-GUID: NXWuSIKslbeaFrcKG1lj4hH2x54lGtKx
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b180a1c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=QN75CjHGRuF__t6-RjEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080047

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
Mrinmay Sarkar (2):
      dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord firmware-managed PCIe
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

