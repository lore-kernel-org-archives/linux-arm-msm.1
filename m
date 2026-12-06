Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558215;
	b=Be4D4hWn0OE39wCVXbRdLt9dswtTQqtKMPwIS1vwVGLQj8FQLbhDTf4gyQIooqBuOa4p
	 G60PBAltDHB5IABJ71Ls1r/1PDcmIwD687BFinI9f2wjtAQ5U/LW6Ylm1vuTGWGpbQBmB
	 jq9pRMdvuIba65MwLTm4SIYyyF1KBE4eMTzcdCr1ChSNNqI69ejgEhiwwZfGSHgJrjNq9
	 4cjlD15RlEjms3E1FZbrWSBFps668zcD0XZ5HqwA5BHO1Pb1y1Z+SvDlkr4qXduHelJ/r
	 Ue6mziYCKpS+Np75I33NJmbnnzIMgHcZM1O4QICYzhuREhD8vXdUvCVnITisvx8nDHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N52RZzqa6vHjnyhf8y/NdyYp+6pCdyM2CCQ2OP8ikEE=;
	b=Prsd4GSw8OxwxUUnERjCVxNNUjwLVPMV5rSgAMpwl+j8EYrY71FdRdvFAk3SWNly/AFc
	 6f0eAqjGOOAdSLsZjczT8Xvp8SxcXErM9NOnFFLn15Lvk5N2H1XDb1gex+eE9RiYwR6tx
	 qY5iRdbLC77YUElM8LP3kkNyA7HYkUHfQ1nTHif7nzDQVijBrb5YyCVP/Ktqrf9l19TFU
	 OBE35ssqVzaYwjY9Rz5/wGFwDh6maSo+lBxhNeUY5xLNIS3xcBqTuTyUOiZCdRyHJy2Uc
	 IZwBJVTmsaT+3qSiamQStsxiNL8YqYCvrchnkSGQqnqHR7lJqLaVvmAhNTxgtFdExGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qqn8cPA2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ll4sDhJ8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671FE606A338
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 11:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 671FE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qqn8cPA2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ll4sDhJ8
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AKvVC1175586
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 11:56:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N52RZzqa6vHjnyhf8y/NdyYp+6pCdyM2CCQ2OP8ikEE=; b=Qqn8cPA2msdza+y8
	QLbrC19HpWapwo3XLXgoxmYfl2M0Hz7Sa12TpTsHGu2SFR6nmP9AC7geQBbJa6pM
	xKUdaMdXildHtb9McgOqAZ9V7Sm0TTLn0dwRd8xGC1v6HyeB+4vYjFStFEcOSGLJ
	ktmxQAxarRp+n2D2MKnnJ/udmBK5vMMQRqrFBBoemxh96D2xgn9dlAz1dpblESF0
	Ju6cl73O3S/Q5w3kMiDxjbnX5fv1in793hHzwO729EwO4v/ED5ZMEFG0gnatnMuj
	NvDPRRnQkvdvScHj+ifm9rqPFxuY3HZiazMVwRmJGxFsbACvGjeZx/M4D98i7g5F
	013BBQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh3fm0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 11:56:48 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so5265107eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 03:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796558207; x=1797163007; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N52RZzqa6vHjnyhf8y/NdyYp+6pCdyM2CCQ2OP8ikEE=;
        b=Ll4sDhJ80i0+hF6o0T4NcSUCrA6LfvPOpFcdlgyAio6poJF7C0PvSLnb/dLp11wqS/
         h9+DX3nMCnEChfHdJaAKI3BzCWQSFYU3UPQ/m9fVvHK7nr1L/PBOh5So4wR7AEKTy0kR
         zKGiNVWgt+B1QO0nbETGdT+gv3jRwztXuzb29Hg+D4935wH++nGt0lCDW4JSmABhol2e
         UKq4JTpMZjlD7O1fDo7phn0kPAAR/UvzNPgTiGVsJxX3gM6QX7r9Qe5JlnpSS8CgCwjC
         dwo2KcS8yrGUI3XrXvIWT7O5Gj/BNoglJd7qgqipX4PmFE4tpgtFsQmp3n1FngKPTIyP
         Iivw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558207; x=1797163007;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N52RZzqa6vHjnyhf8y/NdyYp+6pCdyM2CCQ2OP8ikEE=;
        b=UAS8utbHa+fGVZ9OPK/4BTroHEtrqyFrsQ8xhXKw0wNn+pjcTfzByC5UJCUXLXpQde
         zfwCYH4U6VcSOtGPxOvH0mlIFVzplDBMgry1UJQJuiMA2tnpecy+G2rBmjny8u4pFT6K
         lYccmzPdx8Fr/eU5it9di+3gyfUkou3hUdmfPP6AWP3PbIYUirbo7df5M7q5WjUNV/9X
         VSd7P2uDv/YpyMoTXI+LnJEqsC7Jq8JlX9GccLp6o7mxXwARk0wqh5q2jPAWej5NYTMQ
         zrWNteLlfGj9D36mkXXswVT1gXKcrRtb1idY5as5xLi3x+8ktB6bww5o2ZNyWVgIz/9d
         vEDg==
X-Gm-Message-State: AB4q+uGsw+LANclPzvviD4HCbgNo11NMkCgk5Ew5LSv/Kop0qA8idjQM
	znF3SIyGTjDDLqU11UbH7KCdwW8051jVq8aca7S6guWJmIN5vzlBzdpUMkYk0QTI/6nGrxvhafq
	IV2+ZOU2I7HovTCX/5Z7NT3MsVud3oQYuixQaxN4UQnoCUpU5GqQxtK3EQQOQJGvThloG
X-Gm-Gg: AZFdTZdxxdQHXksDDhjq483478wPceFLdwI73ZWq29CUYM2WVET2kqmk2lpXBE2nnZn
	/HEJkthDVFmODwl4VNQaIst+Lpgioe39uEKli0vcU+/LQvxnsn2N1kXggvsdMeLFCz8JYfwp+S/
	8erVz3S9/7yNw/P18XmCGFF8WWr/imiO6AHM+y6raPu8zeHEegka0t799QEUh8NI/QnEQCdJO94
	IPuBfIvQ4HMF7nnDyj+walyMoGwM84XFxIy/yp1mC18QwHWyNcCMoqy06mHc5ubie+BAtVQ+s0w
	S8yy7nXuPLmXtJ3k48nts5We/c+kBJI3aPtbFOLQ9AdbFBwYQn95sFzNm1Qlma4hcoWy0k9CBhf
	azPdw7nFvPKQgaCfM1Q05xBZ+oEGmDAZ7e/EkkAqJOMyXZ6RDo3E0OM+FgTdb8OkIIla96zzolt
	VWxEaMaxKS
X-Received: by 2002:a05:7300:14c2:b0:386:b12f:c693 with SMTP id 5a478bee46e88-3875221805dmr8738375eec.39.1796558207317;
        Sun, 06 Dec 2026 03:56:47 -0800 (PST)
X-Received: by 2002:a05:7300:14c2:b0:386:b12f:c693 with SMTP id 5a478bee46e88-3875221805dmr8738359eec.39.1796558206748;
        Sun, 06 Dec 2026 03:56:46 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm30568621eec.26.2026.12.06.03.56.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:56:46 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 17:26:29 +0530
Subject: [PATCH v4 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
 hardware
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
Message-Id: <20261206-qcom_spel_driver_upstream-v4-1-168697736e95@oss.qualcomm.com>
References: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
In-Reply-To: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796558197; l=3987;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=HVI9EbzEsBB6ESWH6uGZXUndO/V7OEJfigFoHvUg/lM=;
 b=WpZvgjgi6C2dMpTAo/U53VOr5EXmoclj/oqmAjTEs78rIhNDgfp4Qy4w6rUBC0JN+p8NsM9b9
 FYKVdiNRuRSDRROpKqTaByvj6zwf6S5rkmPq/jUWXLhLwV1bOI9HT8d
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX32VyqggKHFnt
 t92+0Dl4B5gIZJm6tcCrBWu4EuoWT6iwz5CpU8Iqw2fRroveqWgmR1kmy9Xb88RyIG6DeVwKlM7
 vA6+uwfJWzFQMfKF02B+eIH22vm/Ey5W4PxOMBeI16WZ5CPHP729MbSGR9jj8FmpQtULjh7/vUy
 hxmPmjF1B55iBB741Vu9zmEXndjIEMY+iN5weGReZXgy1LWgxDHEVi47p6rg6y0XV3aWHo9AtqT
 Pql2gdH3lzpsyWCzgbdxPFsoIX+Z3pjpuj1H0XNyPxt4EssqaMuICwn8R342IEC6jYhv4Ol6iBo
 9GBZlFeEyWi39QGA3yMAxb1eLRVDx59hhHd19uXO/mF+KMpmc+aDaQdBNg8/R34v/R5ADfFW9bx
 DDOlnLbL9AgsD8zQ3WU7TIwhkgheB+GIMS6xk9XpnDysmmI0fNWasSpg5I4N23yBpja14xrCZ96
 5eDH+6k9TOuLqQx/cTA==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b154d80 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=1jCPeVIQljjuBcNLk_MA:9
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: JhNEbKdSMm9QogYnA1OmzXV8SILS_Nn8
X-Proofpoint-GUID: JhNEbKdSMm9QogYnA1OmzXV8SILS_Nn8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX03IopY2FUctR
 sYl6JXjBKcYrDck2qbqtmrF0kA89th4eFh9wmayTw2S8iVHM2vN+al3y7uAGl1ScAl78gyJP7q2
 qoDGFD+C/Q03MPLjkLjf/cHf7BsonMY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060038

The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block
that provides power monitoring and limiting capabilities for various
power domains in Qualcomm SoCs.

SPEL enforces power consumption limits to prevent thermal overload,
maintain system stability, and comply with platform power budgets.
It provides:
- Hardware-enforced power capping with configurable power limits
- Time window controls for power averaging
- Energy counter monitoring for each power domain
- Automatic throttling when power limits are exceeded

The hardware supports multiple power domains including system (SYS), SoC,
CPU clusters, GPU, memory, and peripheral subsystems. Each domain can have
independent power limits and monitoring.

Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
---
 .../bindings/soc/qcom/qcom,glymur-spel.yaml        | 63 ++++++++++++++++++++++
 MAINTAINERS                                        |  6 +++
 2 files changed, 69 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
new file mode 100644
index 000000000000..ebc77b47b01e
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
@@ -0,0 +1,63 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/qcom/qcom,glymur-spel.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Glymur SoC Power and Electrical Limits (SPEL)
+
+maintainers:
+  - Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
+
+description: |
+  The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block that
+  provides power monitoring and limiting capabilities for various power domains
+  in Qualcomm SoCs.
+
+  SPEL enforces power consumption limits to prevent thermal overload, maintain
+  system stability, and comply with platform power budgets. It provides
+    - Hardware-enforced power capping with configurable power limits
+    - Time window controls for power averaging
+    - Energy counter monitoring for each power domain
+    - Automatic throttling when power limits are exceeded
+
+  The hardware supports multiple power domains including system (SYS), SoC,
+  CPU clusters, GPU, memory, and peripheral subsystems. Each domain can have
+  independent power limits and monitoring.
+
+properties:
+  compatible:
+    const: qcom,glymur-spel
+
+  reg:
+    maxItems: 3
+
+  reg-names:
+    items:
+      - const: config
+      - const: constraints
+      - const: nodes
+
+required:
+  - compatible
+  - reg
+  - reg-names
+
+additionalProperties: false
+
+examples:
+  - |
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        power-limits@ef3b000 {
+            compatible = "qcom,glymur-spel";
+            reg = <0x0 0x0ef3b000 0x0 0x1000>,
+                  <0x0 0x0ef3d000 0x0 0x1000>,
+                  <0x0 0x0ef3e000 0x0 0x1000>;
+            reg-names = "config",
+                        "constraints",
+                        "nodes";
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index bb36b126e531..d256df53948d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23534,6 +23534,12 @@ F:	Documentation/networking/device_drivers/cellular/qualcomm/rmnet.rst
 F:	drivers/net/ethernet/qualcomm/rmnet/
 F:	include/linux/if_rmnet.h
 
+QUALCOMM SPEL POWERCAP DRIVER
+M:	Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
+L:	linux-arm-msm@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
+
 QUALCOMM SPMI CONTROLLER (PMIC ARBITER) DRIVER
 M:	Abel Vesa <abelvesa@kernel.org>
 M:	David Collins <david.collins@oss.qualcomm.com>

-- 
2.43.0

