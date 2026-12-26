Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313943;
	b=q5Agv2eTf3aCDs+6QUClgOtiT+4P6cTaLFM1WkufkA2YZjMZlWP+kW1tXCOrUxJluBiQ
	 1kY3MSx8bQ14OMdJ4IVqJucfzZSF4J7nM1Nwv9m+BvSBAZXzgZB+KK+LUDcjTUzUthNkH
	 hCpiQ1pbgbwqXZDge9VV5S2SVIb2MWZPYhh9mPN8WyPRnVMaBKzV/YnmZ2+86J9fdE+UP
	 tiyWXtnWM6KY3XfIJGsV83CnZnA2r2j3LRqB/o/R8kz1RGDVmejtEPLJmW38NBLbnpqNn
	 6VTZAmtwAktRHrjctKN+E7JFFJmDR0MEIaEd6qqMiqgwoqXr8Mx0288nYcq45WKd4eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313943;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=;
	b=v2GBggiyV1RtX+IpQrZ4ZZ7L5FR8vi1mGbL74h9Xhn3QNJ+22h1u7fROJ+dYgE7B6S6O
	 qv/gn8FlrWn7f/2K9DrXUoliCdJdOKfPqgiGzGVZqk0xtw7nj+gLDJYx9Po2U6YhyrlH/
	 /5L28DdQjADITGcsAIGsyEqCrkSqtUqjqpPIhgZM7tw0phte30nhZO1D3ziMOknE0ckR3
	 z0NQeE7YnV9IUfuMIITgUNQVT4is0BmRHyh3WAwl77aTXyVfz+GsdGvrWLnfw72/vXTcG
	 80150JrL4JAr5HeO5nFu+zXjCnOzWZEmUu6O9YF1RFQqo1bVRCwx2YhfouONu8NljBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nQ58jaQC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XN6lcQ9l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC34606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 19:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBC34606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nQ58jaQC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XN6lcQ9l
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQGutRO2810910
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 19:39:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=; b=nQ58jaQCwrqAib1K
	WjweMMMGv0aXqC9qokb0lEfFdvSEGSNbQvAlbUFIT29WPt++LI+8f/5pL6BNqJRc
	nEozaE1Kbi5seNyo+vGqK+tADWSdHaSu2mDqGW0fF2HOuE53G3gKleqYCr7jLE5p
	A+Q2Pv8ApONKjP5IrH3Sqx7lI7zKzJapFsv5C5f+xDEyKS8V9HyTvAY7nPldEAdc
	fk/6CDfeYLREvJ8XG8R/uUrSQ+L0Fa7SfkGcC/n1N7pL+9ZDOpn6q/VCVOyPVZZS
	WzZFbWMBoI0Fctipb1bPpGlQzvPNH/eTLCdWlirDKl0WUP2yZIxGP83fmYNzzJl0
	kpiszQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39f9d4s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 19:39:02 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f76b869f9aso60389485ad.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 11:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798313941; x=1798918741; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=;
        b=XN6lcQ9lO02OqgXghqQ4Qui+H1pZRCCqwNCUXC+opHHRGo/OoLyGnB9JHH9qhXTnDN
         uo1og8UM11ZoVvmXSg2C0v1Ep2ylDsq6TOp/y+PhuWmiYlMisjKuRXQLq0FVVPy+H2Dm
         btwOCsatfnXX17MojGPQyKZ0jremYKnFYKGimRkalx5kH9L4oMwCVCgfMCimpFLUY5jR
         mJV6UJYC5TV+rUymsPxGTS44Tt6s3nTEsQhroGRNoVZBJr3Yc0Kv2Ac6i7xlYm3RP3A+
         WzoV9+VrbYGESKiyO2+mcSr+177UqWbKaOzljmupbUwpBNg7bNPquRzS+fxM8fxr9XHY
         XZdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313941; x=1798918741;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=;
        b=HsRglXA1DVAYSHDqI2UQ9M/qjh0UMlOTOHdNJfvNmlRHT59SgW1qMTqUbrucamSXUx
         bX3Nppw3XHdz+Ya/OqiDKbQufixWxMMmcOe9zHrEZ2bNJyibdTLUvf4HwiI61DGkhIyX
         GxlVbXUBI5hkeUdHZ0Xz8VNJ6fdHGX+UhkvR11MpLspoxH1euVYcu3r/oY8pCFWHOhYp
         8HMCQtCT9KBYS6WYpLdtTVSaB9LLLWlpGmspNqL1uxUFu+l60vzEXTKotcA/fcGSIdHs
         Q2OjYF0Ll8WbJt6pRo30xy2i+6oMyFr6E6n3yYa0qDW5lQbhOggsmrLNNwaog8txMOfS
         k3hw==
X-Gm-Message-State: AB4q+uHy5F8oGeGsFqSoTsgNxLw7e5O0TLO9T3cv+oPsqgTn5V6i3z/G
	aS2UsKW9/ex4eIn3E5nAPy4RX4uoAZOjkvD10Rg+Hjj7fNVfmx48PeWWARUnwScxzlZuHPLHm+j
	BAm8l35U8dGlYNEW1fpPTWtYUeN4EvevFU9C5JNG5D+JqYYVRO1cbBTxMG6BX0F4Dw/aR
X-Gm-Gg: AZFdTZd2fQk5hd/QH0HlCb8VWZeXmGsumZwYCJHqCZ3TcHI9KiV1zS9xWdGXt/vW3B9
	Yr1D/3VGvfyEYRAKq1Ij+9yys0C00gUh5lV7zb7wCPFFZaNePEL8jWP29xnhSWb5eLgATsxezDW
	ian3r46lNAYj7j/V0NdtrRILW9GeGg2vkShiNlrUN+xsZK5c2y+/cPYhMhFyLDHDNiKSacwq1MU
	ulV64bdVbBUcJACaMOVjyblenJCUTLljK4FFUBUVObCNS34segHE3HKY+XS4lhxkRlmikVWpRix
	R248j1fyBktkpvGMNH9MIMb1KVoYkO6mvgo6tOaMlmN4RW1c4lUEuiroHnLfkMXdbx4SPBvhUTB
	cydKhku+yRS+SiSCduHMcH/tBVO/9n2vycK+ZDmZuDxM0TwskZKtdl/bBBP62DW0jjjANheCTQu
	BBOWwUlyN5ssuwYMiO5f4=
X-Received: by 2002:a17:902:ef12:b0:2f7:6c31:2784 with SMTP id d9443c01a7336-2f77233b4b8mr129488945ad.25.1798313941447;
        Sat, 26 Dec 2026 11:39:01 -0800 (PST)
X-Received: by 2002:a17:902:ef12:b0:2f7:6c31:2784 with SMTP id d9443c01a7336-2f77233b4b8mr129488775ad.25.1798313940969;
        Sat, 26 Dec 2026 11:39:00 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm73418445ad.47.2026.12.26.11.38.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:39:00 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 01:08:49 +0530
Subject: [PATCH v7 1/5] dt-bindings: mmc: Add dll-presets values for HS400
 and HS200 modes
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
Message-Id: <20261227-sdhci_dll_presets-v7-1-d1dce62f3ddd@oss.qualcomm.com>
References: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
In-Reply-To: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sachin Gupta <quic_sachgupt@quicinc.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798313931; l=2139;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=I8qHxzXbpWTJNc8PoDL46ncZYfMGt5XQbPeb6miIrHY=;
 b=CJ3QIbwJ5BePlod1agpzYvLqHmR3bs982TFagycesJF7MQgJIqOF1MYrPHILhHOdtCqmcvkFX
 CfMgJvTGbVBDEQPAVb52k2RKTHqpfBEjHBv3R7DsYmdgqvO+oam9rZ/
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Proofpoint-GUID: 8edDe5NiIyytmxW5emOacE1algGk6lnR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfX3VOd0UMDOJSW
 7tOvAPvCZwGj+vmXA++kYB02RRzfVY64g01klafz2IW3CA3F523EU6QxRgc6UbE09K+0/jvEzlX
 R4qe0wDlpp41gWJ1XCCQlbUD7qLSEBGny++eMhP2QUh3M38G91SNiyMopy4/o+LTWjJ1xAdc3MW
 ROeaHToqDhXdP5pGqFzQ0eQaVJ6m3eVRgKTqnHomtew7RTFjhujkcALYSRUQFkt/RD23KP2Db7v
 DlUKKRJpE5wYvhglzNjRDXECmTPJ80MnSUe19i6a1V7p8Ui0K2eGOLy6WhlGzQPJvNuV1dlSLk9
 4Cgm4Pegfoe77ddLj2XVTkgEt7qjFDN9WFewNkwTMp5yfmjRC+bcMXF33O3SKgPE0z1ImP4heRI
 5ddN/VQ+uuEWL13CZQHdIItNDARrT8ohBCoOlGErd7zPJAyeotA9W1A20LWXmNtXyrri0xTN/48
 UPcECZDDrF8Rs9ITTjg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfX2ydxB0kgla0h
 ZfceNulZ+P1bATdSnvwi2kEUEx2qVzVFpIZ1GZryozQKmw7NCO172MaXRg+a+YuoKAJJzd9+b3C
 RQHyN9OREyx1NPZvXi/I7LwsOu+V6YE=
X-Proofpoint-ORIG-GUID: 8edDe5NiIyytmxW5emOacE1algGk6lnR
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b3017d6 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=swFlU4AFZD9iDPeCbEIA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260078

Document the 'dll-presets' property for MMC device tree bindings.
The 'dll-presets' property defines the DLL configurations for HS400
and HS200 modes.

QC SoCs can have 0 to 4 SDHCI instances, and each one may need
different tuning.

Co-developed-by: Sachin Gupta <quic_sachgupt@quicinc.com>
Signed-off-by: Sachin Gupta <quic_sachgupt@quicinc.com>
Co-developed-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 .../devicetree/bindings/mmc/qcom,sdhci-msm.yaml    | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
index cc43a3ea1d41..798c2ea4582c 100644
--- a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
+++ b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
@@ -153,6 +153,28 @@ properties:
     description:
       phandle to the Inline Crypto Engine (ICE) hardware block for this controller.
 
+  qcom,dll-presets:
+    $ref: /schemas/types.yaml#/definitions/uint32-matrix
+    description:
+      Per bus speed mode DLL register presets for SDHC instances with the
+      artanis DLL. When present, these are used instead of
+      qcom,dll-config and qcom,ddr-config.
+    items:
+      - description: HS400 mode presets
+        items:
+          - description: DLL_CONFIG register value
+          - description: DLL_CONFIG_2 register value
+          - description: DLL_CONFIG_3 register value
+          - description: DLL_USER_CTRL register value
+          - description: DDR_CONFIG register value
+      - description: HS200 mode presets
+        items:
+          - description: DLL_CONFIG register value
+          - description: DLL_CONFIG_2 register value
+          - description: DLL_CONFIG_3 register value
+          - description: DLL_USER_CTRL register value
+          - description: DDR_CONFIG register value
+
   iommus:
     minItems: 1
     maxItems: 8

-- 
2.34.1

