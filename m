Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594270;
	b=xYmxthGpyvDXVd/zCZkJgRk1qb4rH+ZuL/SNAnva8tK9QAVCEZgl6g0eZBGWcJvq21bP
	 7bhjHZNJaSkQimX8kg4JHY24uxpSlVh1aFXtEMwjsI66w7Jd75aNYojctqUtmUjqFqato
	 CrA7+yZOgD8T4nf8elu4FDUsM9PVCGCo4Fw4Sk7rj/YKetqGE4U+Yp8m6we3iJSqPYqUn
	 urED0Yw/ahcymyiNjCDmGK/23l5sQPRt8AOXIjBSlWAqNVdo3dzvd/VmyithKHY1xfw5G
	 o1AS5DpJsSWsLZq0k0GEDDT7f3pycMFjt81EMurCw6pM9e7JpAuBbGjJZ4XNmPrkjUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594270;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=;
	b=Cwi2kMoK2DaK+/1y30cZ+LNTMBL8dP/PQMLaXQXa7sDX+fFKHsOkOURPPVYg5dlv4fLD
	 SqaIMuzPU1WoOxy2PlLnXty4NODhvho9D9HTnIP8rWeG/g/xw84+Cg7KokiatMW3kKkMu
	 dxNqE0YGptzWvRwZJ44ifECBgbQ88syzLLihj2++Hz0nawEk99WCbGPIyDRmMk8HMEHni
	 /EQLm4n2YwJeeSEPFEcSBmU+qNchmetT9aD6RyoMGh9qTN3XKMbjQD9H6fswT6hZPetsy
	 bvhWBvFZqT4s0CD+dDS8A2NMwU34rXafldMzaYF3Pg1DMqO0OmslC290k8rY64mcGdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+Cu58HH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EGYCV2ky;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE37606A334
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE37606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+Cu58HH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EGYCV2ky
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfswY1523753
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:44:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=; b=S+Cu58HH6CTrwGw+
	Kjg+caYTaJ3M6FCmkehhHgyJflGX++SFhj8TOJ+u/iltVAJ3MrpUwUVJud9UxodJ
	9sSnwWb1HnlG/yjzxd3h7p6KwwvKebcygc/rRPQgvHHmMy1fCiJBC332eQ7e0Frh
	k5eDensAjT4EAKRhSAu4bYAMOS6HFl84FfIc49ohFPhnRndgH2YXxnsMpimLmhpd
	yN1K4Lku4n9tOIyPXmdkDRb0yDnH+OINEXBsOYZrrtyZQwgsW3w/SgkytrucRSGW
	Bztv1CnzjxtSbxw1pkxnVDHwJFI9oi2g79R9kMMFmu93xFKj0/rO6i8VZd/LbDSj
	6p2eJw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hueb1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:44:28 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso1757231a91.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594268; x=1798199068; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=;
        b=EGYCV2ky9bZVV29RkH1kDSGwwowYYGQivhNHnlgDlndEGZ3p57hevCF0NYscKoTcAP
         +R9hrtOcnTLC1xyBy4DSSJty8/E4nlJgBbDZkwN0f4bEA/zXFVjwkLVLWKQk3Cvh+gI0
         9hqZQff2OA7ah3RMf9ILntAUtbJhGNtICDgLHH8nOHJ+DW6XFkQJ1/u1OlF58m6M/kse
         usQJCuih8gDcjw6Bejtf5Z2JyznlveSMSRrK/UJJ7asUX5Z8G/48vwwgoW0htdNKEzgo
         k4rIzKQRDtibQHDxZJdZT3P+sIqAo3A1q40hQh50jIoyDT/yXffT65IKrBz5P7OgysZx
         FGhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594268; x=1798199068;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=;
        b=wASURfOzKEvQC57bzZYNxplY/dhGVQcGGSncFipsHQRRFApaGxhJ1kp6cM3P2a5CdM
         pNhZRR11UhOiUm5E/JmI20K2dQx5LG0afTQWB8jnoykgi5KATGMVHV8/o5tJMizCNaJA
         qvOyjUf8kSptxSVh8CT3SoBOaUC+1Eequz9p7QXdUEHxhLKCzlHq7lZIwH98CxDWGeW1
         5aKDBCIHPEnCWe80bAhfavO/i9t0Sm9ATgkUt7FAG/d8c8tAINr2g9GKSAiM3P9Aq4IZ
         zeZ3MTiVajVkOeR3o2soOT8dhaUxmLAj9SWlCFmjuWLfo+HqYoz0Vx1RmX2YrF9yOEmV
         2uKg==
X-Forwarded-Encrypted: i=1; AL+hErHzAffPORLeTW/GgYd4RtIOdd/32YizPwdW4YUwm9LK8EVFgj/e3xYyYT/QsAZ6kz4DIA6SW+n8VyK9FqqO@vger.kernel.org
X-Gm-Message-State: AB4q+uFP0KSFVe9JoNjZgSFMMQ1iVDg/AtSxwCPsALS2v/JKyQoJceao
	49WjuY51T/jFahahRUeQHNyTBuUgvmry7CLNVmGzU8yy6KzfFLYH45lAWDQwICT6Chuc6KKgTuV
	PFd0NJPBmK4HVLqb3VEUikEaHJIKJUpQhVMhoQFU2cZL5GLnY9a+yqo1tsW9yx6mlxKt3
X-Gm-Gg: AZFdTZdlcT5Dvm3pq2e50E3vkKmiKJP0u810rGYSp+8Gb0Hu4p4XRZAu2LiA8S5XFS/
	7B/+aaxy3G09397uB+4BRnlOADGZK4JIpJwAeL05TIVv/VT8HweeEYEX3U1q4C9e8jPh2Sv9HiK
	22Ok91smisbdfFasckw1mv40RudpwYyJILkEebtRPj8RgVDB91Bva3gkr/ELvu3/NiYsLOP+34C
	siu5PPZf30o1x88DEYIDpiqEgoz3mZUQGjk5LwR3tY+7c6dq2GxqFWGePrNF7Sk24dnEhMYizLy
	0aMy00DbT2E9W3IE5GoCB0DvmPofRXBXr8X1+0Oy+xS3CNyi97C/Idj1tTSajmYK7LygasfMids
	Of+w5318onbAwU/DusaOA8dUCundiqraTXIpiWMdqZ52ajBgTPZrv7prI9Qp0Dxoqz0xzVdED8D
	wyAD05eB1FSBzZVQ==
X-Received: by 2002:a17:90b:52cf:b0:3a8:32f2:f4a5 with SMTP id 98e67ed59e1d1-3b9701e9296mr3602152a91.53.1797594268158;
        Fri, 18 Dec 2026 03:44:28 -0800 (PST)
X-Received: by 2002:a17:90b:52cf:b0:3a8:32f2:f4a5 with SMTP id 98e67ed59e1d1-3b9701e9296mr3602109a91.53.1797594267407;
        Fri, 18 Dec 2026 03:44:27 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22102515a91.6.2026.12.18.03.44.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:44:27 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:02 +0530
Subject: [PATCH v9 3/7] dt-bindings: mfd: pm8008: Add mode constants for
 PM8010 regulators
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
Message-Id: <20261218-pm8010_i2c_support-v9-3-d2559081e265@oss.qualcomm.com>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
In-Reply-To: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594247; l=4084;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=cj4EG01bn4sNWXVaJicoyNGdMjeFyFQnS7lnqL2iqWU=;
 b=aKHAxQlk2YBDpjBiugExo75H7NM89wyASq7scYHx96zPi6VSmfOVb/qZg7EKj9TU+x1SgfbCE
 xuyojBLOhTOBVe/9bUBNM26OVLlc6vvK/Jm58dxSd64jUdxP0h2NgEi
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251c9c cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=yNR6ONQkNle-ALBSLl0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: 15zDZlfY7tyUdp14Jkaz3K0t5ju7z_1z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX/5DMmzC/Eul3
 esylQ+PJBGM6UMPLeO8BymmH2TXu/pzYad1FLLdP2WjMduxCeANEOzQ1bmYYKBZ/koMpuapGKOp
 S5NGWL805cZ+y578OsND1aIfU1NIrIznzztwW/PyX1CqxrZiYou5Dqq5V89WCLYzHQMmdEvzjvM
 hlobWje8i5KJCC285b2kn2qsdMi9ZIfUw07q9ICF8dMG6BNlXN4I2IpdxGtVhIobHrb+40kR2+b
 8TpbPJ2rFsuWaSHa05D0anNz1rN2KZCmF6dHxKK0kfzNGXpLq0aZcG/dZQpp1Of1nvIiAM8d9f0
 s2FOXjDtEUA2kRqmUMReIFRL5oulF61fBubEtUMPmshsm4LM/KhquQPCRVskTW/EMEXgvvTLBMw
 dP9uWHYsuRqsRTjSXmR/wwyYBo9wcx3M8o9b+l/sn74f5i1uVXMVYM1+6T5YYMCNNifq6E7dKWD
 DDuvvh2p/UQ4MSQ7Tkg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX+u7EYXp+scP2
 hybDPaQcStVh2k6nXEARNeaLhAA3D9197Z5eModC3CDw09yAS5bRkTyGsNGvfcs2yhhtGSdI9Kj
 7osdBT3S2ifNZqrLILuBgcbaH08w96c=
X-Proofpoint-GUID: 15zDZlfY7tyUdp14Jkaz3K0t5ju7z_1z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

Add macros for the raw mode values to be used by the PM8010
regulator-allowed-modes and regulator-initial-mode device tree
properties. Document the values in the binding and note that they
apply only to the I2C-connected PM8010 (qcom,pm8010-i2c), since
qcom,pm8010-rpmh-regulators uses a different set of mode constants.

Also constrain the regulator-allowed-modes and regulator-initial-mode
properties in the qcom,pm8008 binding to the values of these new macros.
Mode voting is supported in HW only for LDO1 and LDO2 of PM8010, so add
constraints to reflect this too.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../devicetree/bindings/mfd/qcom,pm8008.yaml       | 40 +++++++++++++++++++++-
 .../dt-bindings/regulator/qcom,pm8008-regulator.h  | 22 ++++++++++++
 2 files changed, 61 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 2701aa755f31..19db1cec4621 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -82,9 +82,32 @@ properties:
     type: object
     additionalProperties: false
     patternProperties:
-      "^ldo[1-7]$":
+      "^ldo[1-2]$":
         type: object
         $ref: /schemas/regulator/regulator.yaml#
+
+        properties:
+          regulator-allowed-modes:
+            description:
+              Values are defined in
+              include/dt-bindings/regulator/qcom,pm8008-regulator.h. 0
+              selects PM8010_REGULATOR_MODE_LPM (low power mode) and 1
+              selects PM8010_REGULATOR_MODE_NPM (normal power mode).
+            items:
+              enum: [ 0, 1 ]
+          regulator-initial-mode:
+            description:
+              See regulator-allowed-modes above for the meaning of 0 and 1.
+            enum: [ 0, 1 ]
+        unevaluatedProperties: false
+
+      "^ldo[3-7]$":
+        type: object
+        $ref: /schemas/regulator/regulator.yaml#
+
+        properties:
+          regulator-allowed-modes: false
+          regulator-initial-mode: false
         unevaluatedProperties: false
 
 required:
@@ -103,6 +126,21 @@ required:
   - "#interrupt-cells"
   - "#thermal-sensor-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,pm8008
+    then:
+      properties:
+        regulators:
+          patternProperties:
+            "^ldo[1-2]$":
+              properties:
+                regulator-allowed-modes: false
+                regulator-initial-mode: false
+
 additionalProperties: false
 
 examples:
diff --git a/include/dt-bindings/regulator/qcom,pm8008-regulator.h b/include/dt-bindings/regulator/qcom,pm8008-regulator.h
new file mode 100644
index 000000000000..4b4b41c2a78a
--- /dev/null
+++ b/include/dt-bindings/regulator/qcom,pm8008-regulator.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+/* Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries. */
+
+#ifndef __QCOM_PM8008_REGULATOR_H
+#define __QCOM_PM8008_REGULATOR_H
+
+/*
+ * These constants may be used to specify modes for the regulator-allowed-modes
+ * and regulator-initial-mode device tree properties of LDO1 and LDO2 on the
+ * I2C-connected PM8010 (compatible = "qcom,pm8010-i2c"). They do not apply to
+ * qcom,pm8010-rpmh-regulators, which uses the RPMH_REGULATOR_MODE_* constants
+ * from include/dt-bindings/regulator/qcom,rpmh-regulator.h instead.
+ *
+ * PM8010_REGULATOR_MODE_LPM: Low power mode in which a small load current
+ *				is allowed.
+ * PM8010_REGULATOR_MODE_NPM: Normal power mode in which the full rated
+ *				current of the LDO is allowed.
+ */
+#define PM8010_REGULATOR_MODE_LPM		0
+#define PM8010_REGULATOR_MODE_NPM		1
+
+#endif

-- 
2.43.0

