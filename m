Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876267;
	b=FpZpvjLGH1dZZ7xkfrQMweQKvBu4O/iF88FpD9lEY9+J7a9MCrrRDxr74lzszjOCgNI9
	 4rSADqya8DEcqerUSsxCidrrSDCB1hSOZRsQny6SKDvGM4rL+I9VkmEeCqX6LuuU2hZo6
	 ShD5XUhME66rJm64XRmTC9yPQPjySe2To9VyjlcjseWfMYpSp7423HIRGVTC8V2uedeia
	 iccqLGTaG0W7XT9ROYtia5dLxDDGkbynUNAuGoVLCDqP3pUVhFn/srIR/j7aVA13RcN74
	 yB/wDGO5p8HNct+QLta51u5dVcsJ8hcMqGAOOT7oaeHWd2aIdsCrTENkmLAl+wT3H/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876267;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=or4Mwh4c4yR7LOmQAVvz2qZze5EAO3lHIGE6p/MNKwQ=;
	b=jmkQH/LbY9wVEvDatLzdr38BTH7/gpLlZit9aLn+4Z+mOo3T6hpoo2oMstCnWtq3TZX7
	 IWEPkUFHSWdv4sjKywNvn9HnceU+VR4xpxoA+dyrC9mKAnvX0AIMgLrp4Fb8q27ZC4Z5G
	 61rdC8kElcAiXbIYjNpodmwvLLTX8qyrt1ynEKSxcGNg3rs/bsP7ZWTcxNPfrLtm01I89
	 DsfW+lH9BYdQykZowcKWnfm2sIHoma7gWKVZjxy3HJ7b4lC/YaCMRIofVcCNQExV/m4tA
	 WJUvuzaKGHwY7Py+9oE41E2VkC1yq4C+2W/Rlz0fK03spR6kTMA50mlztvNBx7oKWqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b3jSUg/7";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="AwPT/eAJ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9BEB606A65B
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9BEB606A65B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b3jSUg/7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AwPT/eAJ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQxji1569736
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	or4Mwh4c4yR7LOmQAVvz2qZze5EAO3lHIGE6p/MNKwQ=; b=b3jSUg/7zIMTEpgw
	LJS9BVQcaTujqFHwW+ZUWkCIjGsRs61g/6M6uRY52k35vGi8RQYmbBB3kWSYdl5u
	lN7DC9KjOt1A5i2C/9qDZ/TR+wDGZzfIKZXVi+tlv9oMVLs9YQSChmC1OT7P/4Bz
	60PQ28pVl3OgtOhpdHVI2mwKvm4Vq1Cux0KMsvb5MuurTxe5YarMF1U9mmyVDZEe
	F1o7jhrFDaCVLoUCG9GMrYkYU9KuFpjdgErny2ezLa5+l4Ju/gbQsj5qcY70/Hl7
	g+Upy8OeWR05uvEwTbizaULoQYtUl9V7S3EYOA/H2QkjYQSoU/Btk5QasoUSv9O3
	0vwRVw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rjc7e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:26 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f596583959so333305ad.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797876265; x=1798481065; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=or4Mwh4c4yR7LOmQAVvz2qZze5EAO3lHIGE6p/MNKwQ=;
        b=AwPT/eAJ/tnU+dO87h5XvUIer3phubvjEezhmlI9PLCBF/kO4eumv+npMGSZgkjVvQ
         7G/zqiWRFb67sR8a2heIs9vVL0eUr+moEfwSI3P/VYtbPUtx0+0I9pEfvH5hwr7FAgS6
         wahAxEZFTWkteUH2FmB+IOJJote/LnT4sdfGJVVIWxWduxz7swISG/xMucHxh7857fUi
         lsMSoBX5h1oUTNz/I9e7qyF0W35QIpeZg+3q+88J3Qh/gtFdVpC9LPMd1QWGgHnOpbQb
         PxUUS1I7IzUVy2P5OKq6BtYxe2HB9QwEYU08g5OsDCevMZp09AINiEWLN4MLLszOnOvI
         vKew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876265; x=1798481065;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=or4Mwh4c4yR7LOmQAVvz2qZze5EAO3lHIGE6p/MNKwQ=;
        b=UOupJe2SZQwEefyZR+U57AGxz2zbtLSjo9TpYP/7Iuk+4Dq1XwmBSM3Vj41vrZHldd
         2Q0/f6Ov3x57c3oBxUBICEIWWs0GJHVBQmfEaPv1LtOyd0hPamods5x3kg64jxcUfoRx
         +47Krc3skPORDIsrjQbhw73pY/wVUBs6TYsSguOdTyMN9jHzZ5gWFs312MjysvFO6dhq
         cnqfqthQA7Kkk0kx3apVWFf6e3dJdh5S9cmR274/+xgVfgtgXHxAMlvokDZpQ191pjkx
         o0I7WBJ01/esTJrIFuR0rM/X8oKRpmrdL3VcVorolgrxmuxUd7e7Afuw1z25QDll3/jz
         Pa3g==
X-Forwarded-Encrypted: i=1; AL+hErEv4w2lL4pxEWne6UxAVLCNweRYAH9O3QtfZyN5T3MvfFLyvhqaOGkDOCbl5gF02PuJaPm1SCWTTXXG23q/@vger.kernel.org
X-Gm-Message-State: AB4q+uFSYmthhK6KmPr2GsaKBbSzuF15jchb3VEa6GBszkG6V+nGa5Lp
	RWYurGjqCo52Y/+Kkbpgdqf5N9RNxEEljyfKrNwReha7NGSyw0gp9gFbim4KQGdxRrGkwlMxABW
	VYFqDN7zzaklZMV+wGKKeb5OwLKZS/On9a5GeRJ7yeyftlupYrzQLafnr2jZqXo/hl9CC
X-Gm-Gg: AZFdTZd9qarnTlfH9lTYJh2DSGMblDTKm3moPnb1z0VZYcb7WnnFJA8TB8cWU49sbuX
	kjowSOd4eyoSM/zHnp3Lt7kZ5jI0BLrL1Qs+4VlWWU4vWSr16ZR2UvqD6ln4wbFbEni7kgqm7fn
	yMEcDelVBdTNb1iSvA2QuC9gvwJyn7t5cChVsszyK7ijrk12SXKbdt/b37ddpBnMRpFlLpX2ETg
	niLxrDZPLMrtxH62trqxVZs9uBnMTNRIUO9s+yX9IsFqfMbvLcqnHT3nfSZZjOucgw0jDACDUhw
	1hQ9SY4KoUtMssslG5aGaUBoaWLYMNNnCIG2gsGX4aoiLTuAiiEczk0X4tOvPsdHuLpNDVLlqTM
	AX3zY/5HqGrrAzoPju+7a9sWZetSzeQeBpKUu7I/b3xmg71OPjwX6AW+dDHhMIgUWFLdr//XG5Y
	xYVnUvYIw7
X-Received: by 2002:a17:902:f78d:b0:2f7:20ac:dc77 with SMTP id d9443c01a7336-2f720ace03fmr41036525ad.50.1797876265441;
        Mon, 21 Dec 2026 10:04:25 -0800 (PST)
X-Received: by 2002:a17:902:f78d:b0:2f7:20ac:dc77 with SMTP id d9443c01a7336-2f720ace03fmr41036305ad.50.1797876264972;
        Mon, 21 Dec 2026 10:04:24 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm50245655ad.21.2026.12.21.10.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:04:24 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:34:11 +0530
Subject: [PATCH v2 1/4] dt-bindings: pwm: Add Qualcomm Shikra PWM
 controller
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
Message-Id: <20261221-pwm_qcom_shikra-v2-1-128cf98b2ad6@oss.qualcomm.com>
References: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
In-Reply-To: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX5rHbszMcGgHR
 F8DVwf+k8bfWoPnGcDgsT+vMP/HXzdNfrNjn5WTehX3aWfr41F8Pvf2w3WUo+CwI6ialCqDiJnU
 OaAKFmZ0uUfLgv6XcD60WWSvzXlv3Iqaus9JLKli0kC8sme99VSQ2IFxxgbCIzeDHSP8xzstit3
 fg2vY85MBOeQgTECEGlTpttJHloQwDWFWXl2DIz9lW9IyGn9NXuzg97XDiRY0ydusKIz4C71Meb
 f0/s5z76urDXwPw20blpkFxIxKoMEa9M3QMaO8zaR86vnjp2DWcPhMfOGMWoSYrjCgpGCj/POY1
 f+Z0arZCb/eKjN9yZw0y1aAULWHqkxCo2K9Mb5qMZ8l4kDBs6OEQGJkVbCMvi08jlw2uSojacvG
 2mMBBYXnNghvxDySrLKbQLuojYJIikci9ShvjRsOHbsW9cCyQGYG6P5rjOBfoq8H0fJUwlLE5XV
 wN1EXj+Mli1p/DpbXGw==
X-Proofpoint-GUID: MFd5hvzH9rx_EPgscDjXjM5RbIkcHjmz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX6KZFVnXpaV/G
 oHFGaZN+ZeoaR7ES/vahMO5BtlSP6pWgzbtbBn8ujTl5uTEAO5NE1k97DdBVXFQa8vSO+/KigUh
 6ZV8Tqmi8+QE1Vj0q2p9G4e6nz3Jb+E=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b296a2a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=CNHkx-WQ1zOwUfSxGOYA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: MFd5hvzH9rx_EPgscDjXjM5RbIkcHjmz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041

Document the Pulse Width Modulation (PWM) controller on Qualcomm Shikra
SoCs. The controller has ten PWM channels in a single register region.
The channels share an output-enable register, an AHB clock and a PWM
core clock.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 .../devicetree/bindings/pwm/qcom,shikra-pwm.yaml   | 79 ++++++++++++++++++++++
 1 file changed, 79 insertions(+)

diff --git a/Documentation/devicetree/bindings/pwm/qcom,shikra-pwm.yaml b/Documentation/devicetree/bindings/pwm/qcom,shikra-pwm.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..5ae9f2e1b48aca75bd9a3ed880825fc53ae80bdc
--- /dev/null
+++ b/Documentation/devicetree/bindings/pwm/qcom,shikra-pwm.yaml
@@ -0,0 +1,79 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pwm/qcom,shikra-pwm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Shikra PWM controller
+
+maintainers:
+  - Taniya Das <taniya.das@oss.qualcomm.com>
+
+description: |
+  The Qualcomm PWM (Pulse Width Modulation) block on Shikra contains
+  10 independent PWM channels in a single register region. The channels
+  share an output-enable register, an AHB clock and a PWM core clock.
+  The first cell of a consumer PWM specifier selects the channel
+  (0 through 9).
+
+  The PWM source input clock, pwm_core, is given by:
+
+    F_PWM_CLK = 19.2 MHz / N
+
+  where N is an integer from 1 through 512. The output frequency range
+  for a given PWM source clock is:
+
+    f_out(max) = F_PWM_CLK / 2
+    f_out(min) = F_PWM_CLK / 65536
+
+allOf:
+  - $ref: pwm.yaml#
+
+properties:
+  compatible:
+    const: qcom,shikra-pwm
+
+  reg:
+    maxItems: 1
+    description: Register region covering the shared control and all PWM channels.
+
+  clocks:
+    items:
+      - description: AHB bus clock for the PWM block.
+      - description: Gate clock shared by every frame (pwm_core).
+
+  clock-names:
+    items:
+      - const: ahb
+      - const: core
+
+  "#pwm-cells":
+    const: 3
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - "#pwm-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,shikra-gcc.h>
+
+    / {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        pwm@4700000 {
+            compatible = "qcom,shikra-pwm";
+            reg = <0x0 0x04700000 0x0 0xa01c>;
+            clocks = <&gcc GCC_PDM_AHB_CLK>, <&gcc GCC_PWM0_XO512_CLK>;
+            clock-names = "ahb", "core";
+            assigned-clocks = <&gcc GCC_PWM0_XO512_CLK>;
+            assigned-clock-rates = <9600000>;
+            #pwm-cells = <3>;
+        };
+    };

-- 
2.34.1

