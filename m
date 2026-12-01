Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129698;
	b=CdbhhbB+TzNvcdixyJAQfBZZg2bn1JfvOPZeHCGNOPjF6NN4MgA6j94VjRdHP9tVoN4L
	 WaQlLGDtQ0fnlaQIkhoBbeF659XoB5KO/LVfAanNBerqpjqZWqAJZmxVU/aa8dD3zEjlp
	 9w/cqIBYGwIlrZ8r+XTlvmWLSh7BZJzTZw85bKca1rUJG4pYtD8Jam9vAOLhE/eewDLbw
	 3JLm5P1Y8nmko9t3hG9xamw06yDuqg3oPXvBtPViDHbI8/klk2ex1fkw09j3XryGGZYIP
	 qamJ0dD8olhlc2zpBTr1yDAdQFSU10MtzNrL6fE/KeS7ed0m1o8HicTghjNGIyLBwqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129698;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ison/NYUvX1FZvJluEIyo46eTu9wPsXeZTymPiAuZLs=;
	b=UMneaKiyCahkMFAvMiKFweaoXE1hiaQsQnXCkA/KlTbWsz3egqXpBg6zOIRHagN3I5yX
	 FqaOmoIojkzS0FkXi8YDk8p6BThgSsF1opwSzcBphFiAAQ+ISnGFZDzB3rDe5vtHSYptC
	 AMittV4oKBFgvWJituznBDzB1LXBPZsJa+IIAEKw1ZGUNwPehO/ctvZYMKwrQ7PTowEmP
	 7cInZM/dVdz3YeaPH1Ehac5te8kp8NNdzb0uqslOSOmh6A6TLEFW3obGbRFXB/g+lCfYH
	 6WuhixwMP4OVO/W6hnLIXnqFOTZzm406JTAE4oC9scA0VJiJGNb/TbweyduEtAp8FbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dmKOtKbW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cV4uc96Q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA13E606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA13E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dmKOtKbW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cV4uc96Q
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQADZ455633
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:54:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ison/NYUvX1FZvJluEIyo4
	6eTu9wPsXeZTymPiAuZLs=; b=dmKOtKbWjcNNj/uwEu5YdCJBWT4tAxXOKvP79o
	du/Sx5r8brtfFpzs4czPLi/6ULXfnFl9WB7R6JDQ8URJYgUIlmxfq1U0Hlf5dtEN
	2SLs+Ms0SpJGTw5WxF5VUqBIkyPjFl9uzMvXBM7oG3671i7LCxg13qUAVTB7mIn1
	cbSAeYp5/EQ95VAxY+zIV/ewDwLu19cIG/qUoM0VNQHmK3OnKAG+4MjxtI1VIRtu
	VsQD0+0H59r9+QyWZD2x9scY61QTf4OH4y1ovmMVL2ky1Y7fR6IPJ80bM7wyo1MA
	zD0EHPA4TeEQPWsTWWVDODT7Pu+yPD1loHhQ70k/6aMEnx7g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth1vhq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:54:56 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so3713950a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:54:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129696; x=1796734496; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ison/NYUvX1FZvJluEIyo46eTu9wPsXeZTymPiAuZLs=;
        b=cV4uc96Q7NoZK46y+KEWO87aDhTbYpevsRUpcG7/crWTHPUmZmX6ecpOy8P7nSwk0s
         cxMGdwqvDaPRLeSt2DvozwJ21CVbyhXPlX5HHA/8w6hn5SS24qzgzuXEbe4l2Ea9ZJm2
         a7YDlLLRm2SIOIrAE537hpi53jl+93wHlLdiow8cKNnZkur43rOys9cFsNYAO3SS49xl
         WGDobm6XH1BnFOzt9agE4BiZeuNLIkXte1KNIGiNV2izphECxAusUi8o0mMJt2fAkxqS
         rIM18VqvYkAvWu6IbqizjtKjy+h9ox5IVoqp1Grhbf6VAfzCJIFK5s7HaVOnGwewL1sB
         vVTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129696; x=1796734496;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ison/NYUvX1FZvJluEIyo46eTu9wPsXeZTymPiAuZLs=;
        b=CO4dLorppWQIHoJlZvxwuPmoaMUbp5Vrdr2o5ZJW4jMct3dgARPbjWNYVRYJKIKgzc
         AwtNfhY+Qklv0xd1V57xuHcwkj5FcA9Cq72IfwyAoqVviUHoU77ERWNp6bV0nC3Q5R2V
         Ubp0wEhT6XNXd+0hiOG/1o3vF0V9HIHk/k36IraQ8Fsvs7ly7aFy0uHMFNeXV0/7rN6A
         s7G46smedBRmNvOzW79ppsJzVYEX6JShBJqbLnVSczoWY8xOwcvWeIHYPnfBUf7tuvE8
         m1Nt7vkYaqTsjGVqjG5GDnr3JwiLTR4D4orN0gUK6YW7heMCWjU01u6BZPvu9kRxWWhO
         j87g==
X-Gm-Message-State: APuU4Z/x+oW/huHLPt5YV62/+96K2VyqoM5P2ukEsuy7bvg/pYypSOmG
	TGFazf1pUMZqwlyeJR/UlHxxf8Qwrm35o7Rzqn9l9Gov/fmVDstwZX6T9S5XZUCjLfFRQf0uKEq
	CLGDCwOLGApWK3zwLG/eXbZyPKy4GYC1uAO2GVIEtwVkmVypD7jLD2yr5m2FLX7u7Fk9e
X-Gm-Gg: AZFdTZd5wMdGM3qhWv+IaS+hvFADp7xiozoB5L+o9TCRnNUfAoiollZNUj+Qqa+qrlE
	lRI3Bm/aZua8KNPXsegyaWUtM41Rye2wdy7jZsxlk0k/d8lBidxXAMrImWPkMY0dEqnQ448kJ6B
	lOk1jOY5K4PPLerWyRx6rjMwz5/wQO0WFybG3os9V7hqESONGgaarg6qTqXp6bcLC4yA4uaw6Tz
	RM0OxO6yBToIlCik4PLVmWyPwYvDfeK43QEJcNFcJ32VXk2zqGlZUJIEphVCjxKPU8MxnpQL8Xn
	EnDeKI6MGByMxzk608oz0f1TP/ukAhOemj77Dspz/4lIm4wrXgG9/+JB0FV3REqEzdUg57Ecuwl
	m1GCDtSbIqmh/tV99rY6igM9/kF8Ya8irv7vJF4CkvsiHBgHWRraqUGZf6fgpXPZy2dvp0c6Lib
	bCEJf0t+s=
X-Received: by 2002:a17:90a:e7d0:b0:3ac:929e:691 with SMTP id 98e67ed59e1d1-3b41c8d5a52mr35102129a91.17.1796129696176;
        Tue, 01 Dec 2026 04:54:56 -0800 (PST)
X-Received: by 2002:a17:90a:e7d0:b0:3ac:929e:691 with SMTP id 98e67ed59e1d1-3b41c8d5a52mr35102097a91.17.1796129695623;
        Tue, 01 Dec 2026 04:54:55 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb1b66sm59601135a91.1.2026.12.01.04.54.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:54:55 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Subject: [PATCH v2 0/2] arm64: dts: qcom: Add PCIe support for Nord GearVM
 platforms
Date: Tue, 01 Dec 2026 18:24:46 +0530
Message-Id: <20261201-nord-pcie-fw-dt-v2-0-fde9a08b1385@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJbDDmsC/3WNwQ6CMBBEf4X07JJuIUg8+R+GA3QXqVGKXUAN4
 d8tePYyyUtm3ixKODgWdUoWFXh24nwfwRwSZbu6vzI4iqyMNgVipqH3gWCwjqF9AY1AZY0lF2X
 e5EbF1RC4de/deKl+LFNzYztumq3RORl9+OyXM269//YZQQPikXRGTA3asxdJn1N9t/7xSGOoa
 l3XL5mNqf3HAAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796129690; l=1567;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=4R/HuXwsAO4pkd7veN5cBdZvmSBjY7UMPoHnuxkRkCU=;
 b=KTuxXUDnoj5BV2uK8+CzqKkdlYuFgRF+kJB1FKD3Baa+LZfifnBS12JmsHTc8/9uRWOss6ucw
 4MPyBAXK7xMCCmGumyjyr8nwG38yyJdVeFnaz/PpILfgKRJHUlbDZY1
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-ORIG-GUID: nL6QJ_pGuSxccDF7__dKbN4V8uz_QyUC
X-Proofpoint-GUID: nL6QJ_pGuSxccDF7__dKbN4V8uz_QyUC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfXzk9zH5Ttdpgr
 aKtCGqz/0F+KUs9hFCgkUzOlUl7EhEChPHh0mp+WiycPbEZim0/9J4fDd5f0ldRQqv4l1FU3kDx
 BXp6Ain4ExrAF/yxeNsgyFVOH3LW92A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX8JfWLmx188bT
 cOhrQ548Pv5CR0e72/bt/gqn2QdcFACFXzW699FxEOW4wsp1w+tVQhlzZAakyYkWdAhOcRLB9CN
 tLHYHp8l+I/hdc40I6wOKR20ibjhTsnpEi2Zxvouq3GI8yN+1w1RD+gDB/dpN7f4quO+FrxfCAn
 rj9kyS5rZsd9KASwYxKS8Yc3WW4D1SgEL19ClCGTbgGXVUNZfObpsBJ/f8EZDgqlqzjtr5Zlydy
 ArCRfK6U8yYVR/gYp4uVIhOPbkWTsVNXOvK/Wx6jo05ELS/MDvQDjzOcyOQQmvHY4WmRqvjL8Dc
 tdfKXgNYiRqBCnVg9B1FmEggdnp+8mcm0CTPicAf/vf3R0h8vtSinJrqeTpCgweRvvP9c7J/sp5
 KQyS037TbmW8ZIm8poEKFbLo0J6JzthlJJzKowW+dmc2Muo1vnY3zb7PEvwVNGQu73mTT2kvRw2
 RALVDy+QFXc9PPG4dyw==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ec3a0 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=E5eVi-bR_aSOTfPJQPUA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010051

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
Changes in v2:
- nord-gearvm: Use PCI bus address 0x0 for the I/O space ranges of
  pcie0-3 instead of matching the CPU address (Sashiko AI review).
- Link to v1: https://patch.msgid.link/20261130-nord-pcie-fw-dt-v1-0-117d03dedb1c@oss.qualcomm.com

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

