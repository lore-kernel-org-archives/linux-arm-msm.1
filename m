Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528077;
	b=nXiRMP4FR2qzs0pZ02JkAh3nyUtKajCAZFTy1fd8nqpEIJ3u3rZ8EAetkjGygLxfiNuA
	 bVs4Dddv0C+uJu+Cr1lewLoMlGrbSXcmZ4IbusdGrZqe5RYSmNLVXLfYeKzNIpgO97ch6
	 eqdYST0vEEJjQMEevvg+J+u0g+HW+wL4xNtiTbWNHV+XkhNFxQYjmDQ1y0nWzf4Yu0j/s
	 syZHqSLDf3cMTOF7YksEKefMkXp7Bgky5cCy4iQnrCjIja7pLyEA9UbOXxUpF0139UjTL
	 o/WwUAoxwdbVqwS7NEgYmNtiPmUXUj0nzsq3GDnrfk8TCw01aFZMYBo82fusMOhk8aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528077;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=924SAd4FKtA9JQeJ1+3a6Y5ikkCedTLY66tLq3vvWdw=;
	b=rq58lQyn70JtO0MFK3yoSDxknS8DthL21x+hSzW7JCGW7SmmH/Thlp2rcHbSRCn+Z4Yf
	 gm5kHBVP7vLydVWT8BchEkHryI3gYv0JN6RHTKSMZepMQMpK7yU+UemX9ncnYcKiaDZTD
	 +6bFiW08kfa/DaNg8QLio59MVeIMK4Kd97P/0CoUBdozz2ZRY7H/8akJJpeWH0WSz5e+u
	 q3DqFQHDKNzAw6P1KKEWi94oj8UtWlm5hMCE2syt1BM42bjtfoWv0RW+Gllcb2hkgdFjq
	 b6jRKGYCJjGYSiXxq0pheQv46lUgMtdE0zTG76YBIFxWqbv5k2iZX3VeTI9AQ5ywEEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KXmcYoG8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GOOU1kmN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57CAB606A682
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57CAB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KXmcYoG8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GOOU1kmN
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mZg52743452
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:07:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	924SAd4FKtA9JQeJ1+3a6Y5ikkCedTLY66tLq3vvWdw=; b=KXmcYoG8r8nUBoLL
	lEVsUTvY++JP4YRa6Iy8H0F5MNGY6bwrtnAXY47Kmt+j54w1b6bulIOqeRap+ITy
	Z/gGpaTC2wpv3lESfMHjGIkpW2yf0VnPIRoUPCth0hQhocipVvKm0LsU0f87/uMa
	e4TSDUeqEiwJHszHtfPUQPdOxy+1wFI3hVCvWeY4EQIec7UM1vwFW2F3v6KVA5Qt
	GB/OqBWOh+XOydtNIX0hjS7L/ulGgKPtUa61aQq1HgY0j5421pAyMR3e0oRvwcIm
	AoBMhvOjbB6ArWizAFwUBOaxen9rAk7Iz0O9s/W16ZRVtfVU26S+7qgHb4LHWv8M
	xPQiAQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jum1rugr3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:07:56 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb94cdd277so5349842a91.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 23:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798528075; x=1799132875; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=924SAd4FKtA9JQeJ1+3a6Y5ikkCedTLY66tLq3vvWdw=;
        b=GOOU1kmNoI2+6C9pHQvoQShYV1Tay82ZELg3WVkZGUtP5i6wyKY+57w+P8fWE+hhRG
         QSULeUYAX0dIn7BVknP3892SJBKKO2H9ubjurTy2TNYWlBEokSbawUTpoqRM84kYWDrx
         xr47wAxDk3pgDkU1wbWfGj5MwnbONuHErk78GCoK5FVxkglIUdzTWpyWxqXlOV7JzFw1
         IEQGdmvDVz6yavzmp9Eu1AW8b8l0RiOFsoe634Fzyy4LD5weKYa8036MGqHEb5Nsz4R5
         JpZS1hYmsz4EGCGNlcfza0YR0vdfUqJfHFjnlCeMaNK6kaiJ3V6wrRrCiIbjdjJYm1AH
         qnaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528075; x=1799132875;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=924SAd4FKtA9JQeJ1+3a6Y5ikkCedTLY66tLq3vvWdw=;
        b=goDFLA1z7aIvOwvv5zFe0xiTn+/YOnU9JzEnXS5V0U5xAonzpUYSIHQlMjtSjnfADt
         2wejpgoBOGPYLOpMdz3jM9A+u7xWs7xI5eT4WkRXkGPApHpf/KZJuaGXPGwt9DhQ6uWj
         RRjNXTeEq/FEP+NKv2hH/+HPF79az4FxNpPTH9XUXdHRws4qe9xYZAgUY/pc7JYOtnvW
         qtKkOvEyeNigd9NO4Hg2QNmDHvhr62tmapr62wvlprbS33of8Vg0iyV1hrpF9OivF+my
         p5jyFulRaCUpvj5X3M2Ox1txEXfeLD05d2mJxMI8FlYbW1VYYfUM683WfQLWrVFCG/Tl
         Dq+g==
X-Forwarded-Encrypted: i=1; AL+hErGaajPPzeoV6k/Go/Xy470q5CfFlbdtzpZNhdNcCj9gzK/RCfIZg/shmLBq0FVTpifpm7HWB3FWjVPoitTs@vger.kernel.org
X-Gm-Message-State: AB4q+uG9D7X/QF3vfwI4ZorcxZsqR4dUh/ogZ3FQ3ySrwqjhAuZkAifn
	HQX6T4ZyBBV/Iq9I8h6v5etQwWebqf5T2SNtJ5tQ781IHpLIFs5jxNwyPIe0LP2cign/BAmcUIN
	wM9RjsLt50ifW1cBjavoLyqkT0g2DJfWG4gT0TK9gRfHABqB/XSzfi92g8e5WY1hX8NcK
X-Gm-Gg: AZFdTZfDdO5Q6wQAgSMX8V+Wm4O2OW6OhbWchyNh8TpYl79Qpp+HEeLV2DLUGScCC1a
	kOtV85JnnQGormUb5w3QBeoLTh/XfAcwjiTdRVUCIwBLAiDDbG4tv52xxX2I2ph5VB7WZ0eHaMJ
	KzN0FMyjXSZF6BIGEVt4dXH18g6FNtUNPAd8ZmOk9Ur7FVW66bKDAs6QEwGQcyfvjZtyjlRHdYb
	M6rhjvKWd/hW/njw6QIaPfrFBNlMjnpeTVQwWnd2s5E58/4Lv422NtlbgLnOojPc3hSRqU7sC3c
	04Tllo3nup2AAkyQrv68QbrOaszqIZUrJGaSwFOSh/S0K6of1yAdw0iVyk53Ozng0lMWEcvQ6Pr
	vGaRgtGxUw7tPI76NjiPlMYwEDZ77xl19nS+zPn7UsivpMV8YWzl/vcIzSBkW/sftE7rDXcd69d
	DSVk1w7Zv2gr6Up+kR
X-Received: by 2002:a17:90b:3c83:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3bbbb42112dmr14045864a91.20.1798528075181;
        Mon, 28 Dec 2026 23:07:55 -0800 (PST)
X-Received: by 2002:a17:90b:3c83:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3bbbb42112dmr14045851a91.20.1798528074650;
        Mon, 28 Dec 2026 23:07:54 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm26890961a91.1.2026.12.28.23.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:07:54 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 12:37:19 +0530
Subject: [PATCH RFC v2 1/6] dt-bindings: firmware: qcom: Document TrustZone
 diagnostic log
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
Message-Id: <20261229-qcom_secure_log_rfc-v2-1-e04302779d2d@oss.qualcomm.com>
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX2V38MFWG0V0v
 WuPeUkuQR4mXe7rIduadt9BV1NOIdWrSAbaSidxsTOrB0hv/m3X74t04HYa8WavTYjQK7Ce8whO
 soPVkt0AdBkNEqFzMNmiB4v8sVsjqO2qdFjOYHebccKv077dDPI9cLD9l2bgj30IerMjSXDulyg
 V1XsfUBq35CAVRpIuPECJeCxrLllaDBEWn5OSWdGhwJslqymLPb1DSxg00avWHcRnZ3KzmSm4Y4
 yKHKR7BkSp4Az5biLShaaOzb6d9WBp8dybjAyDElx3W6mii8Ctq+7rrk5c0ubhHVi+SQRJUK1fL
 5WyENzqpz3UUwU+poxUZjkZi4Wd/CiQVRnryI1xa7TwLJjF9rIxjeWaAwGMdhUp7Hk2KRQkWeVc
 gXMPVqyH1MzfCULKCwzNujC9d7EF0v/ZKhXQbHxMW7Uracsqhea1AXMD/YENuC+bH/zccW4CpjP
 IAfvqn0Grx7L6kC9avA==
X-Proofpoint-ORIG-GUID: A9EC4Qo43qGlNuBy2CJhteycrFXPVySz
X-Proofpoint-GUID: A9EC4Qo43qGlNuBy2CJhteycrFXPVySz
X-Authority-Analysis: v=2.4 cv=c4Q+0h9l c=1 sm=1 tr=0 ts=6b335c4c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=ll6eEwBeLtD6ROshoHEA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX3oP1p/4CUFg4
 hGusoiFtjMXORiQBe2UrJQU5hEMsetOohyaS6r9fPbZ8ufV5JsRJbCUnAfBjyXW/5jG5LzDDcVb
 K1KAxYKqq709bnJbgoPNwKiGgkuSRdA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290028

Qualcomm TrustZone firmware maintains a diagnostic log buffer whose
physical address is published through IMEM. Document the IMEM location
containing the diagnostic buffer address and the size of the
firmware-owned buffer.

This allows the operating system to locate the diagnostic buffer without
allocating or registering it.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 .../devicetree/bindings/firmware/qcom,tz-log.yaml  | 62 ++++++++++++++++++++++
 .../devicetree/bindings/sram/qcom,imem.yaml        |  3 ++
 Documentation/devicetree/bindings/sram/sram.yaml   |  3 ++
 3 files changed, 68 insertions(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,tz-log.yaml b/Documentation/devicetree/bindings/firmware/qcom,tz-log.yaml
new file mode 100644
index 000000000000..3055bd548cf6
--- /dev/null
+++ b/Documentation/devicetree/bindings/firmware/qcom,tz-log.yaml
@@ -0,0 +1,62 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/firmware/qcom,tz-log.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm TrustZone diagnostic log pointer
+
+maintainers:
+  - Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
+
+description: |
+  Qualcomm secure firmware publishes the physical address of its TrustZone
+  diagnostic buffer in a 64-bit little-endian word in IMEM. The diagnostic
+  buffer is owned and populated by secure firmware.
+
+  This node is a child of the IMEM SRAM node. It describes the pointer slot
+  and the size of the firmware-owned buffer it points to.
+
+properties:
+  $nodename:
+    pattern: "^tz-log@[0-9a-f]+$"
+
+  compatible:
+    const: qcom,tz-log
+
+  reg:
+    description: IMEM pointer slot, relative to the parent SRAM.
+    items:
+      - items:
+          - description: Offset within IMEM.
+          - const: 8
+
+  qcom,tz-log-size:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Size in bytes of the firmware-owned TZ diagnostic buffer.
+    minimum: 1
+
+required:
+  - compatible
+  - reg
+  - qcom,tz-log-size
+
+additionalProperties: false
+
+examples:
+  - |
+    sram@14680000 {
+        compatible = "qcom,kaanapali-imem", "mmio-sram", "simple-mfd";
+        reg = <0x14680000 0x1000>;
+        ranges = <0 0x14680000 0x1000>;
+        no-memory-wc;
+
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        tz-log@720 {
+            compatible = "qcom,tz-log";
+            reg = <0x720 0x8>;
+            qcom,tz-log-size = <0x3000>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/sram/qcom,imem.yaml b/Documentation/devicetree/bindings/sram/qcom,imem.yaml
index 2f120376a8f4..e12c4fdd1d48 100644
--- a/Documentation/devicetree/bindings/sram/qcom,imem.yaml
+++ b/Documentation/devicetree/bindings/sram/qcom,imem.yaml
@@ -66,6 +66,9 @@ properties:
     $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
 
 patternProperties:
+  "^tz-log@[0-9a-f]+$":
+    $ref: /schemas/firmware/qcom,tz-log.yaml#
+
   "^minidump-sram@[0-9a-f]+$":
     type: object
     description:
diff --git a/Documentation/devicetree/bindings/sram/sram.yaml b/Documentation/devicetree/bindings/sram/sram.yaml
index b09a70b3d576..09295306427f 100644
--- a/Documentation/devicetree/bindings/sram/sram.yaml
+++ b/Documentation/devicetree/bindings/sram/sram.yaml
@@ -75,6 +75,9 @@ properties:
     type: boolean
 
 patternProperties:
+  "^tz-log@[0-9a-f]+$":
+    $ref: /schemas/firmware/qcom,tz-log.yaml#
+
   "^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$":
     type: object
     description:

-- 
2.34.1

