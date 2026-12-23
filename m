Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016331;
	b=Ps4U2BRsydzaX9gryFUBjAaqCujcXT02lFIR+ai7ElMGBlJ+hj6eGNQ4619+l+0r3IwV
	 M7QzBopyckfylVjIQNVw3hRCOpiFNK2Yu9exP/NOQXvT5YupR9MKBFzAH3FMSVAqMFTy+
	 5ENooVkbXXuqnr6uySnqmK1kwL7iHCoxIaYnErWaJOBi+eqKG5SZrMBQa4Umo90X6bdHA
	 S3A90iSGwmQ9iD1ZtuJYm6vl7WtGCE1ohcl9ueGpGj/Xq2wMQSAKoPs3DOEHx2Yq5I3ok
	 gAD4CnMRMBGxOYEIYVPD3+HJnJzw1q3e/0a9tMRxRdsmuTixee2+Sv4DSxIg526Upyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oVLM3hliGysrjEm0UO0d5Lyr7s3m2M5QR2uv4+YCobg=;
	b=VGGfQ27c7YtdJi6RO2VR/BNCYKqM8ifBEUY/xYSK+/1c4ekeMVeL7it2j1gIlEHRYzF3
	 d9Ezxl/92pTTLptBuI3ogwGau1rKNjwiAEreS7zY+elQEHQYFeElWFXwbzOfpPHvVhx+H
	 tOoH7RjTL+8z0tgGIEaHV1+yqg5Hm4JeaBoY7GvBVcsQPWoS7GqZBbLOzHTozE0QyZY0Z
	 m9eoKGwyLLYoLDnLAZJl0p5DqJqkTX8y9wQyQ2SpE5VXFUmzVTz97nV0lAMkTjc8PFRiZ
	 mN7smzCp4c1zSVBR3tMNWN3HZi/yYYLajOy2El5UoGFc+uhyACBkR6P78zvldtbRHKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QAbPKWe/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dzefg9je;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A1BD606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A1BD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QAbPKWe/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dzefg9je
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN8m6Ss3175438
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:58:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oVLM3hliGysrjEm0UO0d5Lyr7s3m2M5QR2uv4+YCobg=; b=QAbPKWe/6JoeYGDp
	u2YldB5RyqiGT8BZY0hutQONKw0YHqTeN4vYbR95AQ0RTGUf7eBzKcMz6nZdz5E/
	mbKAjOS/kAJW4EV6q5D9p3vexqnzHzJ7+xhiRtM3bcTFbRDnRwCDRJl87hQXivxj
	EjyVMsQ3zvZ37bN/IwTnT3KxZE+sN1shbhza1dG3MN2IyHvQpBM6RZ1LSiyxQNcb
	ilV3ZeZBFcAhHxmUbRcldfE3Wgq+qLNOG9WTudqoNpyBiyoBfIE1v8Uo7yVO84rH
	/cT7PP6+guHWYg4y3oUE01n06ALbr5zJqe6r4o+VqkvWq7YvKHjSw+02rasxsTWX
	8Y8ScA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yr1ae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:58:50 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f72c98ec39so17355055ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016330; x=1798621130; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oVLM3hliGysrjEm0UO0d5Lyr7s3m2M5QR2uv4+YCobg=;
        b=dzefg9jeE80XHO0A6SKh10kNu/xMcb50EzfQ4tKtK4AWZGmI3sSip7rwbHP1JFr5/a
         /3lsfZc8F742vcxveBYhWuiqWByUnde4v0+7A6RvSfpbCThuKyADyE5QOJzp0vB5GGPq
         o8oP/vwF7M92DGPP2f85rT1mFoxiXHEzeXsx1c+xN20yPdRKYCdNRleyj+pADGUmf8dN
         KdXQ3KwqJ31YzUT9SwfvQZf5008i7xt2uIwRuWpBM0s8rlZMpBhRDL0gwF5yxvjL3FoK
         6UOlYzC52OZP58scilKMAsoF20mfcu+3GFWQiVPvf2QzLqgOEpt9V8Em9R4/O3W7fNyW
         QFIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016330; x=1798621130;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oVLM3hliGysrjEm0UO0d5Lyr7s3m2M5QR2uv4+YCobg=;
        b=WUg2V3ElU7zuO+Sam1oMaXDzy0ZlQU7KMpO1kXsQc9+iXRRFBzdv+F4dbKNiRTOYlf
         TXL0COP/Mk9sol+Jz4HY72VdxpJLYLbjS1PxSVKya4MQz9lrGfz4Cfm6g0syAuUunJFO
         Q239Tpa5Ty/wUCY+aS6RhgzvW2b1RIet+VYss/6nZpj9WXQJc/YCHlhYl6EqsNy1DMcB
         mmsZ1l8ZJF7Z1dy86TYRlk9yw2T6O3DzZSDeI2P6dPgNrSvNCPwMexSkpdFZf89BZEnY
         vty6p6SWn85WHOY/NtMSVUIvs1FZlHx16lyFnxsNuPdWDybaKqXILtpzAdxGa95UaB0I
         I6/w==
X-Forwarded-Encrypted: i=1; AL+hErEK2ITkZtnnMZ+f7Y7kc8EUYBgqoisv2D3VpbzFxDW9mL0ramH6u1xWVk2RsNh4YO3PxNGfWcllBIPJt3FF@vger.kernel.org
X-Gm-Message-State: AB4q+uEuO8Dlci/j+9BstogZUtGCZWBoi0MP+mrEL4EzV4MlYKqS7rv2
	BGu3R6jMeeT0dKgjJFKG+5ch2YAEmnHWv3RZo3YsIJk64fobD4Un3t3tQfwAKiGVPeSHNYqRUZ6
	bXOiy60y5koUFZYJnV/rsURKdLnt6qYSZnyVTvoU5hwly3gPlLQUOirCmyUrs2LqeT5Xb
X-Gm-Gg: AZFdTZeWMYaNBSLBoWt83RtiKQM0rwLO/+Q9VrJ1+uLpKY3jVG7kzwTfOL6Z1f3Gtvm
	t6Paq730Jrj3lVCq644dTQ3it7+ejDwcArzN1+G18Wn+1BQ4zRU8eudzhGnLbQXgG5/XC/PMKz6
	euA4CZyUpjKi/m6XSIUOrzNpwVciKFCSOLi8PCZOCi9ld5acQ7BGmyVOvLGPU4msLMadN7vvpew
	fFVxRU1a76Dv37OMa8831rtCU0KZcDcjcqlN32rk6a6vh1TbZTJLugVnoo8J+gfUcvhs/qhz3/q
	J2Ni7tUzmT+KkkkU5BsB9ek+UafhrjCTbB90/aMivkmDChP8GDfW0yVBOGf6K2eZnkzZPfK+tlE
	nA4JqkYSO6NJIHet7wJPmUkXz+EbcVULWQLUNC/XNmwvRN+AyUQ9upVll9/XSHPSo4COMn0FS0f
	rAhPLKV7TvMph1qxiUMQTQTI4ikacEuBGtMigMfD00MGJHnaDtBQ==
X-Received: by 2002:a17:902:d58a:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f77236eebemr42648315ad.45.1798016329905;
        Wed, 23 Dec 2026 00:58:49 -0800 (PST)
X-Received: by 2002:a17:902:d58a:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f77236eebemr42648125ad.45.1798016329275;
        Wed, 23 Dec 2026 00:58:49 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:58:48 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:02 +0800
Subject: [PATCH 1/9] dt-bindings: sram: qcom,imem: Add dump-table-sram
 subnode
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
Message-Id: <20261223-memory_dump-v1-1-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016320; l=4478;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=gu6hCqzS07rC5uTZpadZ5wF2VFqb4Y8gKU23T276nHE=;
 b=wHb4L5iUDE5MumpT+yJB5AJT7YP6uvxhxrDuRpFjUSHy4mvH7WvYmQo+TzjfWilm3QBFQ1kt9
 ek/XbUifdysCFyZn8CeUd7IJPUAj3tsKsZLXs9et/TjsR8mgq7cGrM8
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-GUID: dt7Axdkrjqe_7fJpLjXD68N_BsBQlDiQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX7X9GRPxoEtKX
 9CdbWOCoiNTFxVJNjt1R+LpdAJ5ab0wDwfeJO5fQucTNUKgHMculfTfllEOAZTGOXCvmk/yG2gR
 Bz/V+rEBW1k1zbqi4gBZVLtZEbjamohABfzToDHm6t9C5kF+zrJR+S+kj2zZrtFu4Ti/Nxfh/TP
 vY5TbSGuzncK6VdLYW7MhMNaTO+8UCPZeyyoFEOLie50HYrd1g4vNTwwa7TTKBmCBsHlOYVBh3I
 aGE2qrWHSiMIRk9C13fw01wQWhMIvDGu5Kj7LGwVmS+EDG0NtCeoivRJGAr1sS/B8KXaN9wMNUu
 tqiiS96hlxqWc4JulGP6UZ5/UaJyC3kCcF3el+A3kSSb6U4rKV9mkYomam+qEVemk7OkFB8KjO1
 8qHzbgs+ETZArBcvK+XPYbDtD0n6tz+1DcbX4PLtke2y5NblSd4/kcBRFlwBxJ8ANSwVU9AiMbs
 iJerlBNKFaRVK+lPxkw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX/I2tl6UDiVUw
 aQWyDc9Dfea+pw1pSjNg3aRjTbtG1I9F6apjKZrbzkACeJ3CsoPNT10a7lRGaYRZjiJSq/nCAMv
 bPL/igYqQX60FGSSsZKYR42Ixsj/LQE=
X-Proofpoint-ORIG-GUID: dt7Axdkrjqe_7fJpLjXD68N_BsBQlDiQ
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2b8d4a cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=196c7ihjzv_Z-bOiH08A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1011 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230032

After a crash that ends in a warm reset, the Qualcomm firmware
locates the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size. Their offsets
depend on the SoC's SRAM layout.

Add a qcom,dump-table binding describing these two locations as the
"reg" entries (table base address, then total size), and allow it as
a dump-table-sram@<offset> subnode of qcom,imem.

The firmware parses dump table entries in one of two layouts, 48 or
56 bytes per entry, depending on the SoC. Express this with a generic
fallback compatible, qcom,dump-table-48 or qcom,dump-table-56, behind
the SoC-specific one.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 .../bindings/soc/qcom/qcom,dump-table.yaml         | 66 ++++++++++++++++++++++
 .../devicetree/bindings/sram/qcom,imem.yaml        | 13 +++++
 2 files changed, 79 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,dump-table.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,dump-table.yaml
new file mode 100644
index 000000000000..78d8a4ceffd0
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,dump-table.yaml
@@ -0,0 +1,66 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/qcom/qcom,dump-table.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm dump table IMEM region
+
+maintainers:
+  - Jie Gan <jie.gan@oss.qualcomm.com>
+  - Yushan Li <yushan.li@oss.qualcomm.com>
+
+description:
+  Region in Qualcomm IMEM used to expose the location of the dump table and
+  its total size to firmware after a crash. The fallback compatible tells
+  which entry layout the firmware parses, 48 or 56 bytes per entry.
+
+properties:
+  compatible:
+    oneOf:
+      - items:
+          - enum:
+              - qcom,eliza-dump-table
+              - qcom,hamoa-dump-table
+              - qcom,kaanapali-dump-table
+              - qcom,kodiak-dump-table
+              - qcom,lemans-dump-table
+              - qcom,monaco-dump-table
+              - qcom,shikra-dump-table
+              - qcom,sm8750-dump-table
+              - qcom,talos-dump-table
+          - const: qcom,dump-table-48
+      - items:
+          - enum:
+              - qcom,glymur-dump-table
+              - qcom,nord-dump-table
+          - const: qcom,dump-table-56
+
+  reg:
+    items:
+      - description: IMEM location used to publish the dump table base address.
+      - description: IMEM location used to publish the total dump table size.
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    sram@146d8000 {
+        compatible = "qcom,sa8775p-imem", "syscon", "simple-mfd";
+        reg = <0x146d8000 0x1000>;
+        ranges = <0 0x146d8000 0x1000>;
+
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        dump-table-sram@10 {
+            compatible = "qcom,lemans-dump-table",
+                         "qcom,dump-table-48";
+            reg = <0x10 0x8>,
+                  <0x734 0x8>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/sram/qcom,imem.yaml b/Documentation/devicetree/bindings/sram/qcom,imem.yaml
index 2f120376a8f4..537dec2ef8e0 100644
--- a/Documentation/devicetree/bindings/sram/qcom,imem.yaml
+++ b/Documentation/devicetree/bindings/sram/qcom,imem.yaml
@@ -66,6 +66,12 @@ properties:
     $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
 
 patternProperties:
+  "^dump-table-sram@[0-9a-f]+$":
+    $ref: /schemas/soc/qcom/qcom,dump-table.yaml#
+    description:
+      Region used to expose the Qualcomm dump table location
+      and total dump table size to firmware after a crash.
+
   "^minidump-sram@[0-9a-f]+$":
     type: object
     description:
@@ -140,6 +146,13 @@ examples:
             #address-cells = <1>;
             #size-cells = <1>;
 
+            dump-table-sram@10 {
+                compatible = "qcom,lemans-dump-table",
+                             "qcom,dump-table-48";
+                reg = <0x10 0x8>,
+                      <0x734 0x8>;
+            };
+
             pil-reloc@94c {
                 compatible = "qcom,pil-reloc-info";
                 reg = <0x94c 0xc8>;

-- 
2.43.0

