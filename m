Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042180;
	b=r82HrlkX7vbdicmevwWqaUIiXi9Vz2eL/2z3K3M10Fc1DPIBquhth4sx9XIYs/HNWJMY
	 PCEv7mArzJuyfwjX5IYVaFG9lV9yodloS+e16dOp+0kWurw/3t7GTrDg2hq3jUQKddkVz
	 P54sfnTCUURJWAAwBqmbzp77yaQt1YsQ3NjEqWtEzyCRXl99NX/fVI39arM6sRajHsR5S
	 vhJen8dFD/DTG4MYEJmZ77+P01Ymx9S47Yve4hHoXlE4QO3QXvW0hNnsxH/J7DjLnde5L
	 Tp9VeUMFDgIVZ09LAhM1/ioMN5XJlXredk6CXNFJB6wWr4hSG0ppF7KA3i1/EJyu7Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
	b=YN2wNJdm83/DSVqJhibxyjjal7j2+HosVtN0n0kg4x8+CE/DagASzaoPbhhZeIgIk5NN
	 +vNQwWpLu5g0OoKm1SfogZhRAf4TuA+aKu7E78Uv9xQ21KtS4NDfy16JaScs7OF+i6L7b
	 iahPkxDYkuaM9IhjndXP3qlwtD4iuFKLY75QspDKn0Kiht3qR2xHDe6vW30+1+1MR2S1v
	 KxbGsv0VPeB1Q5XdFFDSFEhKLmqqahuwgORfYXRa3g5AoIpwyZgMS75e6Feu1iY3B7EFT
	 nlOVLwaU9m50weaPYEkIDolDDJzyJf0JVrKm88qNi/XlbDt0N7J2UPxxOlh4FTzwYOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZUxLL4w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="il/kn7VF";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AEF5606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:36:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AEF5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZUxLL4w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=il/kn7VF
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V9W0367291
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:36:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=; b=AZUxLL4w3ayW/Wlo
	c6LO9/i3yHY9LHM3wj8bzo5pgRKI2B9KznJpJFmkRiO96pm/OXKN04umMUC+J5lr
	q0xOpKLP67UucWcg+x/WzbQM585SPF0Fkqxi5Xz1kwHkWw7d+DulAs5z+bBOhvZ1
	7hj9eHSY37xVgJNMLiFetByVCzyIoAZZIq2wm0OQH4OgCznm9P6QSTQ4fsue/YH1
	OUlTZ/CTK11vL2aoAxvnb9H0vpzt0w44QEtWxWbZIe+RiCb+GwNlXToAsNtQR38A
	chk7oCmxSMLM0lZPhNyswtwWgXweqZzgCgmpVjTQJviLuzNpctciVrhrG8/p/u0K
	CtG3xA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1t4ag-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:36:17 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so6583310a12.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042177; x=1796646977; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
        b=il/kn7VF0+TC5mcJT8COBfc4eZ5ML9yL2klDhpoArpZYbszuUPWqNHcHQpmBpl1nW8
         N9bui7sQJGvD0ipWct44bomg4VF+vjgiBq7GA8bkLNQjtobw4vuVB3Io/FjYPEiyhbcK
         7J+IhXr4hHtg4AmujQDPZeKDk7PQ3PTuxgOv0Gh1X+DSJkkErYRiCZ07Glilpz+vK2Qa
         dPdi3TH0zQ1324wFqQnQPX+CVw7j2hwtCwmVvZJqd0QyBKlRRzDfwJUDjRhQGnNhOZlq
         XesML29ryJHd8vneSMhpOQmGoywUMnHVtm9NRgcxvrrowORfTsHI/LMnzGNhM9Vo/MQU
         FuDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042177; x=1796646977;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
        b=CHmjEuzS1Fgj8vmnsLTa7l+T9XkG5753WUpuyZ7+Dnjz39awo+15lCNIQmjFzFH36B
         XtLz9hN7vohGX0qCnlr6vQtwWfjBksUXsUP9TF9g/hzokniN0ZfPbFJ/gk2C5+lX1Nqj
         HruybkfQyHibQ+e4mNvjyt92BzAteoPJNcoSFKGlyx3kaMcf125ZvKxEHroQCv3ec6+U
         98UJM8Glo1TB+pL3q6um6lXQ5QKT8tEgWx2z5UNY9kDXgyCFwifIdx0Ox9BDS8enXa98
         56n1kGSd1fGgz93/GyTHSMDVnp21BIztbL+CiEnq7xnMbhYSZGRJ92ZDeWjXU0o28gkc
         S4Yg==
X-Gm-Message-State: APuU4Z8u7kL8fJTeTslUCJJ90GbymFDyKsRzY40XUwHNsFgcF4nrkUQ3
	X+Jl1L+8vk+hdrBiu5RFxiIgjlALyK5hZJh/5TlEtouv/28pXyxCDfRtwS8PfjylcEnHfTl/Ryt
	PqQgnKtJ8wbTV1Wd7UVcUXpt8u45XwBlgJ9XGGPqu8D7BKbq3kgSkyeKRw9CmefNPWiW5
X-Gm-Gg: AZFdTZetFg4HVtYsQb+fDaBp6iCvzCelMaKPUfOHi03TeUgz/Veklg3X6Ya6hsMnR11
	qkwiwcpXCesft56TFNhXkc0yCZFBM1Eosl3I89hpGQ7YbcsWJErHjF5VaIkfQRjetmrjnP1kE4x
	coGP3+4xlTHGmuLgOsu0o5CrhU4/mKv1MPmHgZCV8wLIuoNP0T10cwNJDk1JOy3OV7NZU9NC9rr
	fcfHinKuXJ95W3vSeiRIc8pYavwawRLuprMBEtgYb2owbKMFUH9+4paS+oZePpck3qmVKSxqK4Z
	IENwWtqta6RYceDaZbZeS6i5KGKAYtTIM9wchsV7aaOA+ll9ZPfo2A+vrqWXMZHmmi0Fh/QoTId
	azibV0XIU/o4lDuU9oAwTapQ2GURm2D96C6v+8h8bPrIaGOCxlnGDFRt7f5tH8BWLwSXGMtqfCM
	kkukoTyCc=
X-Received: by 2002:a17:90b:5109:b0:3b4:e3e:650 with SMTP id 98e67ed59e1d1-3b41c9c40a1mr33537037a91.67.1796042176868;
        Mon, 30 Nov 2026 04:36:16 -0800 (PST)
X-Received: by 2002:a17:90b:5109:b0:3b4:e3e:650 with SMTP id 98e67ed59e1d1-3b41c9c40a1mr33536996a91.67.1796042176348;
        Mon, 30 Nov 2026 04:36:16 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25665550a91.0.2026.11.30.04.36.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:36:16 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:06:03 +0530
Subject: [PATCH 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord
 firmware-managed PCIe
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
Message-Id: <20261130-nord-pcie-fw-dt-v1-1-117d03dedb1c@oss.qualcomm.com>
References: <20261130-nord-pcie-fw-dt-v1-0-117d03dedb1c@oss.qualcomm.com>
In-Reply-To: <20261130-nord-pcie-fw-dt-v1-0-117d03dedb1c@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796042165; l=2086;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=HYZfgnFBQ7sFyZySO4GNSwqcTzN9S72HF9RGut6wuHQ=;
 b=KNotjvhfUPlJkOw8Y1cEnbL5h1J4RdZ4pt9SIN+wUjIN/a4UyAHMAQNF2VtgMHIn5VxCq9M4g
 zGQIwGNJhVrAfkoYBakeE0Ck91pPV5ZHHqrHRhSjfwps8VeDqv26mWq
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d6dc2 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=32A4OutYTLkuvZnKZToA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: Os7QBkwcFMIt55PbvjfChugm-8YPxn6F
X-Proofpoint-GUID: Os7QBkwcFMIt55PbvjfChugm-8YPxn6F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX+WnZU/Jfz4SX
 2fc+7VkbyQ7ud1pTLrEEXtE3ax361XWgXaVc20wU8g3mcDrNN8izBM8Y5i9RHRh+6/1MbBWo8yU
 r0lazfEjfvH2arnDfzwklSVd2g7s3eUBk7g5ljEttTkNuokMA4N9RJT1R5pc7dawqiUrvNsXRWV
 HeV33IVo2hcYmP2M6F8cxcJi07Qm5BqITW53z04et1V5CopUYTd+gyukKp/lTO1u/GMS6fE3yjE
 Tn1mBmYbS8+3Ey7Fe3ASwvD1IeO6rPnGCxhx7I3Ffcl+DaBRiGDn/QAd7nhEBMKRfZNZDmLh8OU
 QHPnBcDakxvv4z8GN6TuTxHLw8rsVpSET8FLTf2KqvUn7oe7PXIsWKGv8QZbz9n63uTndTunlX4
 S92K+1+Ltj1njZk47idVCAqQiix2FLkyoFaBtUL2QEopZfQgG8AP/rA7CfqEtf4xa6zbMm2FADV
 GQpw4307VpRoayHIvOA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfXyGdEaaUpXIuO
 V3j+3+XUfeHouQr04ptM82WZTZRI/p3YMvAs812k2oNOPd0c1bIBJuBHpS26TlgJvWBkZEFgM41
 kjsUwFlukDSF6ee+E7pmVPkNS91HqXY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

Document the PCIe root complex on the Qualcomm Nord SoC when the
controller is managed by firmware and accessed through an ECAM region.

Nord's firmware-managed PCIe controller is compatible with the SA8255P
controller, so add "qcom,nord-pcie-fw" with "qcom,pcie-sa8255p" as a
fallback compatible and reuse the existing binding.

Nord exposes an I/O window in addition to the non-prefetchable and
prefetchable memory windows, so allow up to three "ranges" entries.
The controller also provides a "global" interrupt, so allow it as an
optional ninth interrupt after the MSI interrupts.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml        | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
index 1f2d098b8638..349099e300da 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
@@ -16,7 +16,12 @@ description:
 
 properties:
   compatible:
-    const: qcom,pcie-sa8255p
+    oneOf:
+      - const: qcom,pcie-sa8255p
+      - items:
+          - enum:
+              - qcom,nord-pcie-fw
+          - const: qcom,pcie-sa8255p
 
   reg:
     description:
@@ -30,15 +35,16 @@ properties:
     description:
       As described in IEEE Std 1275-1994, but must provide at least a
       definition of non-prefetchable memory. One or both of prefetchable Memory
-      may also be provided.
+      and IO Space may also be provided.
     minItems: 1
-    maxItems: 2
+    maxItems: 3
 
   interrupts:
     minItems: 8
-    maxItems: 8
+    maxItems: 9
 
   interrupt-names:
+    minItems: 8
     items:
       - const: msi0
       - const: msi1
@@ -48,6 +54,7 @@ properties:
       - const: msi5
       - const: msi6
       - const: msi7
+      - const: global
 
   power-domains:
     maxItems: 1

-- 
2.43.0

