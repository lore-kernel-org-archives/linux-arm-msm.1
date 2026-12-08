Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737571;
	b=D8Sq+UrzzX95e30s9O/3ctBMu6nZa5fc74va7V4a+xDNhB17toPwJMwcoz/av7WJXSqh
	 HUdghGS1ClNhQwa2ICREXg+8yA/iGjlvHRgfmuI5MMPcXV+WoLOv3np1VV1dVSWVgz03G
	 2iFrfYaosGdzVxMiRwamHMaZv3HKz6g/P43VR29x6O7jCQRMefH57fsjR4sbrG/oYg/jb
	 zGgt7/fcgJUrhjwtZOZOecKYHHaEWWg/pEDGi7xkVcoSdsktpdwaQTPBH0rXMqe0DW/Y7
	 83e5mJh3E3+cx81rAPm5ZyRWTmeTS762HtU879HqA812bWWoo7HTya1t10rMHKx4/Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
	b=StTWsu3L+iUmoxiBG4KEEpVuNQfCbchbgxpXj4xxsCgk9q1WGpaFfkNa5fhLfN1efwjA
	 Yi/mAMaz1LoIajUuzY3U3ZHW5GlFpU8GPIMi4laXN56f9HRXcgUr/xrKtam8mJqANtvX5
	 zYGjB3/4kE196VyZslwxevsv5ft8ZbNugSZdKpWNp1WqTXA1WK9qQoDwzfUY38FA3xbi1
	 fqTZMS2y0F9vmz0UXriyj/d3nZ+FPRiwZGkcIjDngRvR/1dq7zRnBdBfGAkPvqCSgVetR
	 I/KQuBlRFjnx1Hy6SykdYoZBAUa3dZaekXBTwtg6Ozw7KK30YvV7WerIA/p9bSS9biw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGGtCg3o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gQ1xtzHP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D61B3606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 13:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D61B3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGGtCg3o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gQ1xtzHP
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBBXK2435160
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 13:46:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=; b=ZGGtCg3o1vkoMGYG
	MLFiODUNXfe/I43stsjoTpijRLPiDqzBdKNOaHV9TOQAQeaNOYKehyMQXkTOSnHR
	3LxML8TauCZOEz/Ksk5jbBXSQKf78vn2cpKD5P8Pgdk0c7XDEM8+KTniOEBRunDq
	v4VELQUREOigcUmRPIUROOf3QVKufHkaNV1IqvBvNw8i/eLFsubG+wmfp1vpHYYm
	f4MrFtpOKAkf/ngehF93NrZbYuGfKN93fEyflaXkyZ5wjQDGj6iLGfwW5GtYp38z
	dBSUykCi/7jSa84U53NGi6nL5xlrjObMYvFPbGK0xwXC3HmAm5Q3s1Uz2ZNsSUaf
	ST2ptg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3es53t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 13:46:09 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso835528a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 05:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796737569; x=1797342369; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
        b=gQ1xtzHPdRAuN7KGQ8BecQ6+0zOCXWGWZn/IYg+k5bLiz38vJRYTah/NdAAEex3Wqn
         jr1sowRVvVJCJSMNRP7TADKcaxewf0BHD+18DSjr9wNsHnlEd9YI8SNhUk3Bi57+0x7O
         tedFlQeo7/IB6/+2Ty42NFA7mu3kHV6hNFXpkkMMVus2wQFJnLzPDDoUKSI+MJ3sWhBw
         pIHH8Oo9UIWqa4vpneKj3ON5mlzzbQHx313+7iLiaF2P8OEPamu7NgiJVYE6YxNrxHrI
         mAuLRJeA6+6k0Ap9cgWif0nLo+Yp9ianJoN0pwVeJ8E08/6hCWVC0C+PM2MjI0K3hj9T
         9y8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737569; x=1797342369;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
        b=Pdk4E8aFocwkprvtk6r7Sgs+nSvOrfz5aCPskLgGOquySv5T+lKOvTtZ8IxtnyKd1q
         o7y3sXZ37J8DTD/eW0YOORiSjlPYnP/9/tDAbDksGtnDZDh1NVT9Llc6PUHyw8GEUQ/q
         //jquMDt70LYW/c/t/0i0wMu9pONf/8qoPe9FlfC6I6m9CJTyxEgFa3gPYgWvTgkeDkF
         q6I1aD+V5Mj5UcbIKw7uQJ01nT9LU9Ma96XzgaYyGsXC0+P3fCrA1ASv/AcTxs4JpfZl
         56voZvcOpIriKXXc7uwfuUjf7mZhDBgX3py77THZTYhB6GZyt6T032EQnbg3f9N/3zlu
         m7Kg==
X-Forwarded-Encrypted: i=1; AL+hErFzVHuB00dCjxY2YKnRZL1RaUsMXPW4pVNuTwQi/hIXnTZ/1A0LjvqCH2miAK1LrOgFfkjNXTrDATBBWqOD@vger.kernel.org
X-Gm-Message-State: AB4q+uGewZa4Cbzw7Gd5jD0Kzgwhvr/q/+xKAt21e52avLVSZT4GTKm5
	eokmDbvX76ITmICLNRdFiwv/WBFMZh9a2gzcOD/PuUtUt2OA1KLd89Jeko8ps95SYtK6mAs2dxh
	XH2w2aFxWUMXTqcAke9UwQSy+DLqjssU7OPezLQaxpsRq4+RQF2Z0hVq8Twr36jK3LgCW
X-Gm-Gg: AZFdTZcqdyTLvXQZjOeBKtL+aWCtLK264WhSxPRD7W+8S6k06VrSQMd/ZWM9mrPYKZz
	r3cgOq8rB4jXpvMBZbSvzZvDz/Gmw5PTYopCtyU2v9iHBYV2NWiroM7J+y32+CCU61AB4xc0co7
	ZaAQHQ1+f6I+axpYKd3afyjQmsmOLnFvpQ1xBrQFTiiQ4e/mXfao5cClhMjPO5r/umCKUobbJA3
	SYibgrFwzZzN3IONdyHnmBBcl9HrIWOl0cPpn3sGxp3YbtKva6askQcEMc+p/2nT1NRJojfYLN0
	t3LoO5qao9XrPVDm41E4eEkQckJMsJIscBVoFtRq+kCGtxJOmgwj3HghIyKT0t2jqKgyPl0k8/6
	aHPMfxYAhQ4pG3DmhIfvBEA3EvjjzpHm9sRguYfpD8u1TUXnN5For/C+P73h7wD5f5FuOwKnknU
	46ZJd1A+E=
X-Received: by 2002:a17:90b:2b4d:b0:3b3:a6b0:8991 with SMTP id 98e67ed59e1d1-3b5e06ef022mr12285751a91.60.1796737568422;
        Tue, 08 Dec 2026 05:46:08 -0800 (PST)
X-Received: by 2002:a17:90b:2b4d:b0:3b3:a6b0:8991 with SMTP id 98e67ed59e1d1-3b5e06ef022mr12285741a91.60.1796737567910;
        Tue, 08 Dec 2026 05:46:07 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd406afsm4692217a91.12.2026.12.08.05.46.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:46:07 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:15:55 +0530
Subject: [PATCH v3 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord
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
Message-Id: <20261208-nord-pcie-fw-dt-v3-1-b77d42b85550@oss.qualcomm.com>
References: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
In-Reply-To: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737557; l=2086;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=HYZfgnFBQ7sFyZySO4GNSwqcTzN9S72HF9RGut6wuHQ=;
 b=S9OBwKRhpNoxqmfIn0vuVybUZ51Cr7V3ttgYugd2PBCcyC6r2vHjWFiEgPaZoBWZkLOyQ91+E
 PvY9RR/Z2NkDbZ2VuQfz6sgBw+rD6tAKgeuntOLJIxX/YEh9m0KvaNv
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-GUID: E4CSbJfxFWM9zO7o3qwyq2n9vEJwW0Jd
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b180a21 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=32A4OutYTLkuvZnKZToA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfXz+I67YhbnK2R
 /wpVioCYidoaleNJF3MpO310HE3zuL+gWoTYn+XOyjbgzWLWh7bUNA7OjsUACzZtFoky2yoBvaf
 bXm2YS6MS8eyrMJgQ4YhTux1v1HYZoU=
X-Proofpoint-ORIG-GUID: E4CSbJfxFWM9zO7o3qwyq2n9vEJwW0Jd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX5SIcV4nNOGVS
 uouc/q5lLaTj6uLMY0CEI3+dvnKJ9084Ynam8sUSEoBr3OUswwbf7J6RyItMJKeJEzOkILr4egC
 Rg9o1Rb1SGqYJhsDUKw0N7PgST0IEqb3jSBVX3ccN4OzZqaTx8uxr+FTY8PV5LCK9IkeIQSWZLB
 FjaSAMzO1rb92HDGP6xxuMTY/f1DOMQTMZdO8LQ+Owpu5dCQndzps9rTqISn60g6rgac9R0hPEq
 35g6fXO65Qu3+9PhaQPv/ZXa4jpXG+E9vkM+ONI5Tr1W/F0DT3uBVhhjj8wLfJNKxpVUgKyPkyo
 95dPM2mQhxfPMPig8PmRk9GgaQ9HeDrkyLxXJr0RNb75HI+k3x3ZkbUMhde20kZrC6uDJ1FS9vQ
 WQfdzuT7GtkJ29fEuidpTtzdE6RuLclfELpeNvWH97Dm4L9RDs4iuZWliaydjbEFGpQsFjqE3JV
 a0JksVTpWkDFJnHAPIQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080047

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

