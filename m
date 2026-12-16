Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407417;
	b=mw7fNwZfdu4CMgwch+JWGHRIlm2uOipXOlNSrBzpDuSzHQLOYGocOXDRiMOrpcdL51hh
	 7qLfYw/vJosiyY+xloHOFqjxLXx0UWDUZkMqfssSlUDNXtr3/GnZdYJqyuFyy9RMPCnka
	 +A6pGCNfyHm5uZcHReTXaXLXQUG0RPnj4G4jrXAuKstRMi+O8tCWjye8zyhex5NJgxReJ
	 AEXMcsanSbstT7YxVH6N9p2UD1WqYAKENyjPL24Rd7WO35VLM1FWNR/OIdJZyJHZsNQqY
	 NBSGgM63Tz11tcJGXz4Y8hjO5036FqTJzlpAwgY81VlABQ06QB05udg0/JIGsVEthvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407417;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AYNIcFA9Lovv6rURCwkgC3CYW67J4JvvdvZbW8PGhwY=;
	b=tBSO/4kDIuqG1fHhVMmOTVSNymmEqJRVsu1d5RWU6VYtavIP+FxfqrJE6khmEBmSTB5C
	 wS4EfZYqXqzmTx4A4ENbwMhOegZ47kxFdQRaEldnVSjzIQSss4hsy9sl8zFsEiNLCMhni
	 QB+wnVKs+xnxIx2lT1erj043nyn7HeJ0GafUTB+6bTtWBV1zOccMw+di6H+HiWl1qYwM6
	 CcfXse2mwFmnSyqp1JcTWnPSOwUUHtS/+UlRCKTWlmw/Cl4BtlXZ7hWfv/PljmpK4UuMf
	 oPDrdi/8VUTptFtsnODsOHxhemqKxvH2rHX9FlF/9zZOGYpiAaKhVBncN5AjvKYW1WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNxjftJD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WIwHi5ao;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 823A2606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 823A2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNxjftJD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WIwHi5ao
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bKc41744674
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:50:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AYNIcFA9Lovv6rURCwkgC3CYW67J4JvvdvZbW8PGhwY=; b=mNxjftJDkpa8BpRg
	sr2yEUC+VLMlk7EsX1tSMiHvrwhtAT0wcxggaF5NHcHe4fYYI7U+KBaXAWF9skSL
	71UHoZrgvY5QSrqwKxbSVOMB+zF0mAB0pZv8i59YwI14/mrXM/pk/Y/HukZ+Iwg2
	iORKcJt2qiqzl1Fpe4NW5/+eCYVOF+H4yaNiptBw/fmDaScNprd4zErTDXb0ftt/
	Q7B9T4XoSMELOr48YyFQ1WBlGnpJKjOfnWO9fD8t/Y3E3Hi082cxb0fc+Pui04IQ
	gOQLSLl4e/cXW91Ym+S9j5/CopB+K7/6BWa89CnV5b4Ru6BCtmTg4b5RB7AZkiZv
	iOWgbQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcftkgt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:50:15 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1aee7d628so41808a12.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 23:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407414; x=1798012214; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AYNIcFA9Lovv6rURCwkgC3CYW67J4JvvdvZbW8PGhwY=;
        b=WIwHi5aoSutGlW2YthvC7tSMQMiJuXkTSnJoM9zzhpsM3fA5pt91HGdXfdDEuzzGrZ
         Shd6ZCi9U6abROAJM0/EPmgM5Zrz+g6zGUSlv6V2JLfk4ML6nXMS5JG+9OXqSXjqDxLq
         VtXsJkOZp1xgePCDl+XLQPlHIN7iqDfZYF86lWbMkrv0DBYVatHjyDCHKOwmqQ6wxSvW
         wxKVZQWawFNT5Z2GGgLiYCBoJYKxNNC/cAg8JnQR4zvsjSK61Qu7q6Fnq/NJe9h/fNzN
         nfVYoji9cfOep3lQib53fJlJFOftgBgN0V2TgNpPcMgjA1GDsWmmEld+0iVj+KY2Ycn9
         13Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407414; x=1798012214;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYNIcFA9Lovv6rURCwkgC3CYW67J4JvvdvZbW8PGhwY=;
        b=PLWMkDKK1/TP4m6rd9MXN9MyPO3EBVzfoqODSR0Kj/CYgEp146qzhQrhETQRL/9U/K
         dBF/yb/4pkW8iZG9ASrcA8muwJ5MKYTGhTWLGKHBiPUuOUtNMKpefxpR6R9IZyyYgYrp
         S87iwMKuNaASRHwd5gc2YjLN6qbLkEVyVb7VY55P5Z4ztXH51GUqEgjH0VjkYvGYKfdp
         GJ98PqReZmpSpXRG/N01Vp59A6SSjSkob3V99vEXO3mSqCFtCjDSNSbJiez3dTflq09N
         kxGsWlMqxnPLyzyK/sPICyE6ODmA6KyeH6JRjl5iFE8eooUjouZIeKTOTA2UJ9zYssp3
         m5gw==
X-Gm-Message-State: AB4q+uEaf2uP4zX7ALTGanXHpwMoAQlTpDlphhupGkeJejimVkj7rtXQ
	pFxWJ7qPweIaElGFunK1aPIXUlg60hbflIFmEjIJk/5jEMo7DoEyN80WCDfi7J9XPtKs60ypABB
	Cq5e/N3AG1wV24xldLfIowc8dzTm5/thgrm3bmmL2dUxRxQUug+GvxdHAQ41wF55vTTc5
X-Gm-Gg: AZFdTZdOPAU5jw0U4WG9yZvOr5anp4CivU3rXVvpeg+P1U5FclRDxDuhht20B9tF+PQ
	5UsWs4xS740J0bltijN4nDExVdolWF4mQKHcNl/7TvhOHaKwNs8TJQjYyq85Su9R7VW6p9qq+G+
	v4KpWqjUU+2ooNzHAsmtD5aMgxc8Gtwz3HvnULH9WOF8FuPSb3inxA0c17K/NVlit9umgPJPNgL
	aixjwLaoKYFSVOOfrDwiYg7OoW78+uGVjvNcFyIGjsvX5wdpaEqP9dBQHDYBkGDUjDjmi0yBTKm
	E6NhnsrQxXTWbHvcP8tLv2krt5vLdZ63Cm1sw6C1I0TWKf7rbl042pyEqj6FFjykfJZxPcHKTiK
	K1aO7V5twLMd/5nFFkCgyd+V/W25zhzJML8zskKmYZRTJzYjkjW2PMDTEMSZetwwv6mR0HeNuzv
	DWJ91v8su3eM5RLSUzonmxy6RTmm7vc5AnALsWRioB3O47e39eCUDl+LDumx9n/d84vLoqUBj4k
	nDAbA==
X-Received: by 2002:a17:90a:2cc5:b0:3b9:576f:17e9 with SMTP id 98e67ed59e1d1-3b9576f1bcfmr106837a91.6.1797407414181;
        Tue, 15 Dec 2026 23:50:14 -0800 (PST)
X-Received: by 2002:a17:90a:2cc5:b0:3b9:576f:17e9 with SMTP id 98e67ed59e1d1-3b9576f1bcfmr106819a91.6.1797407413561;
        Tue, 15 Dec 2026 23:50:13 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm4368956b3a.38.2026.12.15.23.50.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:50:13 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH 3/7] arm64: dts: qcom: Introduce monaco-embedded.dtsi as a placeholder
Date: Wed, 16 Dec 2026 13:19:50 +0530
Message-Id: <20261216-monaco-gearvm-dts-v1-3-39a5230075c0@oss.qualcomm.com>
In-Reply-To: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b2242b7 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=B_4i2mNSNnvwaCToDK0A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: aNbF9zsuhAVt_6aMzoHXt76-E9rC8-Xk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX85Zd195UWD9y
 1l5/fmKBWR0KMlIz3e22nWUsOiPhtL7pggxJYiLa/ddw9+TmlEnhqZFuN22+/fj2LKWWVhBXShR
 bbxNP/ABl2ZcnXCDmdZ1mIkzsOV+2W97Z3/cf8uCIB1ibhWjOwXrWZbAmS75KAyDu+JNsXc5WFc
 Ddy+kRTd+oIi1DBjvFimXx86s4i5T4FNZeh5PxxH/oREG4FecknQ0k2kUy5lBjdsauAlMCpSoNY
 5K6yUbDczPfOVptpQe+6TZy0Vb6Nf11hRkCBoQF2aTZEgrjf8+L0718cUIQS0EMfm9emUBljkjV
 gcA6bf87phAqcwL8BNyU4exFHG4qdOSVP60KjD+wIIYtHKESzxDypIZArPUtPFmh9XK9kM8N91K
 PtjlvApNXP9I4unYIi8qsNOLeO9leRos95NHSjha2pbvnN8Hnei3jGgLCvi1K7gaEfeB/U4fyQf
 gIxdH+A/peb2JHrYyNw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfXwt+mQBwflHY5
 iXGw8Gr0+DkzvGSrQ9YmRXy23uTsxGOcJjOAFpmxnhuOzncG1A71D4Aies71qAwFCiVpt9tIlnD
 /InQN2E00MxuhUmzQrNOBM1tBqV/8lg=
X-Proofpoint-ORIG-GUID: aNbF9zsuhAVt_6aMzoHXt76-E9rC8-Xk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

Monaco is a Qualcomm SoC family with two variants: the Embedded variant,
where platform resources such as clocks, regulators and interconnects are
managed by the operating system, and the GearVM variant, where they are
managed by a VM acting as SCMI server. The current monaco.dtsi covers the
Embedded variant only.

Introduce monaco-embedded.dtsi as a placeholder and switch the existing
Monaco boards to it. Later changes will move the Embedded variant settings
into it, so that monaco.dtsi can be shared with the GearVM variant.

No functional change.

Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-ac-evk.dts     | 2 +-
 arch/arm64/boot/dts/qcom/monaco-embedded.dtsi  | 6 ++++++
 arch/arm64/boot/dts/qcom/monaco-evk.dts        | 2 +-
 arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi | 2 +-
 arch/arm64/boot/dts/qcom/qcs8300-ride.dts      | 2 +-
 5 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
index 395489c65242..e138b592114f 100644
--- a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
@@ -10,7 +10,7 @@
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 
-#include "monaco.dtsi"
+#include "monaco-embedded.dtsi"
 #include "monaco-pmics.dtsi"
 
 / {
diff --git a/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi b/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi
new file mode 100644
index 000000000000..c2bb55cb9583
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi
@@ -0,0 +1,6 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "monaco.dtsi"
diff --git a/arch/arm64/boot/dts/qcom/monaco-evk.dts b/arch/arm64/boot/dts/qcom/monaco-evk.dts
index 539c9c80a808..6906b13213af 100644
--- a/arch/arm64/boot/dts/qcom/monaco-evk.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-evk.dts
@@ -10,7 +10,7 @@
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 
-#include "monaco.dtsi"
+#include "monaco-embedded.dtsi"
 #include "monaco-pmics.dtsi"
 
 / {
diff --git a/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi b/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
index dc2ef7e5b061..d74dc2f1f395 100644
--- a/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
@@ -5,7 +5,7 @@
 
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 
-#include "monaco.dtsi"
+#include "monaco-embedded.dtsi"
 #include "monaco-pmics.dtsi"
 
 / {
diff --git a/arch/arm64/boot/dts/qcom/qcs8300-ride.dts b/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
index be850a23472f..f464bb0dcfb6 100644
--- a/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
@@ -8,7 +8,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 
-#include "monaco.dtsi"
+#include "monaco-embedded.dtsi"
 #include "monaco-pmics.dtsi"
 / {
 	model = "Qualcomm Technologies, Inc. QCS8300 Ride";

-- 
2.34.1

