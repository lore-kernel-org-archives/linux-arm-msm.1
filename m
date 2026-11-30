Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074470;
	b=fhI0SaiIgsf2Cjuwv+H1MBIw+SZRdkM7nPFq1oNI6gqSTEAKJ9zZf57DXdnlKJtBtK+S
	 CNoWcbgXnJmsPPgJcHB68Z8eapsAA3Ep7DsfcGRVfwq7qcRkmV2fm2dcLAsQ9BWUVhYXe
	 0LPtnS6U19ReWCjNzZ7ymPYlzPylpRiMs8kODhpX7gNiSMTylhqvxl+mD9DDZmp/KHD+2
	 K/LLn8S1tg4GhmWkGXbcxPuTLWwiqPMvqj695CknK7T0HuIhtRjckD95pvT7JgOclt3ug
	 bk3lokuCQeXHBI4e9S/benBoUBYUyutH8PT9mOE+7t8A8uSIurA0ezZbO6OqEzi3pLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074470;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pgpswKcER676zpYiXLDHf4xTd0Aobg0yZWrjIxR3kQU=;
	b=3BCCutPBAOZIIzn4sfQr9TLdTOG9ZScKYHA+yFqNUp9Q4rUJHfBe0B+8oznPojpHtX18
	 n9piETgjiMcZVXyf6RZSaHLtUS2Ue8Ppap0jF2BguozKiwZNppf90f5Lj9ujwUAxYWRnu
	 /vf8pkbBOiTkog3XkjagOy5t/LdTYnCP5VJ/S8QTSKT0t3YnCnHfTiZoBI6UQuENlgG3i
	 VR8HloxKFxblV3e6Hxx55OzqTxBhySPWrZ4jy5nvFG2BKwKliH2C7zOmSCHLYHFpg4XOi
	 7VC5JbbEUZq/2VTchl+FoRd+zGXNeZ2f3huz5a0KAlv2wnPrIAwHOp+d/iUNaQVK99Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YXELndv7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WDGakyAH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A70606A32D
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80A70606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YXELndv7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WDGakyAH
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQOaj2820474
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:34:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pgpswKcER676zpYiXLDHf4xTd0Aobg0yZWrjIxR3kQU=; b=YXELndv7aUTG7vPt
	l5W3B7RFwogrD+pWWmwoD9CdJipZmUraszN6nYNhcwHtA7n6Nqor5B+41XCPcu8s
	Et/K/AWboClDqoZjvepDVr+Ig2y2Z1TkcKMMIuE7IV6+bI+R+yegrP8EGCEYt1uD
	pAG/9fedX1rS9uJkfTe/sDkOnTpPxTOXmE3O0Zc4sQTeYRHjEbYQBPdt1+C6nN8o
	YOqNfuSR0bVMP7SYAYaC4ZcTaROa1fFY90efmSXXhZ5Z8m0LwwNSRv9bpj3bfiqd
	NaUpxSE5/9h6SuPT2tVlm8SzhwQovjJaQRE9u0YbR/l1SyobdxhGbHE8hHwVbmnz
	YXcn1w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dtqqb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:34:29 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869accaac2so7034295eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074469; x=1796679269; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pgpswKcER676zpYiXLDHf4xTd0Aobg0yZWrjIxR3kQU=;
        b=WDGakyAH/x/4JyZIzOieuOuXlw7KfbmQPHQ/FGuFtHNMos17N+WrAVYnnF9zrPBLz8
         RgtT9Lq2sPlqldKz7zM79GbFenVYjmBN7vpI2dj05sZVf4uNo/HowbrwWdYbstQKPkmj
         GNV3rkUc5Q3VrsqEZJ4ZkdEV6G2/+fNUiySn8UdVcJxCheGGX7wyujx7479p+g4c+F/y
         XqgntXzH25XymP/2/WjK7pH2uPDfy3YbhYUxSPAX1HO/Grt42t4cWUAbgLSeiYYTGWD2
         S1ANl99PQoearEGkT2imdAvJPW86en9TRlkGbZWoUs3Al9qJAzc2OrT5GoBx3ZkBK2d9
         GnJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074469; x=1796679269;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pgpswKcER676zpYiXLDHf4xTd0Aobg0yZWrjIxR3kQU=;
        b=Xqeb/hylEU6FJu3KWM8ocY3XhpJfF3V8Vp8D0DICWJn3IBX3tQnpGzmZup0bhH0AbE
         Jk2aQb0o3IWSJp0qW+MQckXu6T0XqwL1g7e8FIEqcQo1iDZM7tTyGUxVYQ3nUHMGfpC5
         pyfZGqfIuLEAVZXfHipkOJf5z5E7WprHNZgwBXraHZWZkWy6wNArbGca9GV3nFhdMLhG
         0zHYhFak13kF6DSYqwm5DfyFYwxyvo5eiuNbEgesBijTx+QZXt+jEV16ltsrfQrztr33
         n44GZv+G58Vfp7qVbMSkRb9JjF+yu/rMBdIqo2xW8smHtJbHDo/gZ0EFt4Im1X3XAHTC
         z/Sw==
X-Forwarded-Encrypted: i=1; AL+hErExJQw83WxA9esGnZnySKg0RAP6Z9c4ZTZQczv5OodtNQYzqZnMDEt0vENCfSR7UvkR1/5Ob1k6rdxvnPVR@vger.kernel.org
X-Gm-Message-State: APuU4Z9YNkL/RVeWaU2E2vwSnb167FZ/soGU7VoVpXjZZOG7rMDyfF8o
	AhS7WSvMceFiVxpFed6kViP6dGAKw7+762T78iYqRXa4Gy7F8ACztcM6FaccSOool+vlJOgvSH2
	4TT2uWf8fEdFCMeemFQAE9KjGGm3q5Q8CA3L+/vFyopfyD1h1EUtcFZdPeeM1uzwgnLrg
X-Gm-Gg: AZFdTZe5O37v2mgwheVFHO//BL46lBg4M2k1hkWaTKx5tB0ddHxuIwu5mkfvHruaAPd
	0Z92vMNxE3Pvf4eH+mj7J/gWpQx9ipJNTOXC/6NaY2o+Vlvpgqy6r9uywhLb0uv3jTmN7DOHrll
	caO2Vt01XT2Isw+QhwHm3zkHFw4/S1w6/sFzB0HfEA/ihgyrm4WCW1wPOXKwn5pb2EPF3DPgyli
	25I9OJ4UNi4mJv/A2db/IBIHr74fhyTQUX+XtMbV4LdJICzbWxxoc7Fpz0qKt5vtVKVxxRlQIDY
	nfeaNW8FCYmDfJD+hIg6IxaH+S4xAfqaiHhcmrvnA2J4DnPLQpovRxoDmNizBNRYIKuzoEuM+Re
	uqjPLViBkqOG86F74mxOpGAeYinNIWmLU2nMqqqfUZqWwBT1XK6zFes3vMo/ZPTHdC8cv1ucmZJ
	I+z154vuykew==
X-Received: by 2002:a05:7301:fd07:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38570844f7cmr33255815eec.11.1796074468618;
        Mon, 30 Nov 2026 13:34:28 -0800 (PST)
X-Received: by 2002:a05:7301:fd07:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38570844f7cmr33255798eec.11.1796074468070;
        Mon, 30 Nov 2026 13:34:28 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm26852218eec.12.2026.11.30.13.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:34:27 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:03:56 +0530
Subject: [PATCH v8 1/9] ASoC: dt-bindings: qcom: Add Shikra RX and VA macro
 codecs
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
Message-Id: <20261201-add_shikra_support-v8-1-5e56d0ad3810@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
In-Reply-To: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074455; l=2759;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=1wWU/fHvgrdslnFoPP/V15JOViW3cYARtHoBh8ReS+E=;
 b=Hs21QreZ1Ik8v41Byju3ba+eYdh95PTI0tpqhxip1ehUN2q1og+zhe6VZWXslvVzJghARex7s
 9XzvTRFPMOiBSh0TBZ/6Dy3qLdPA2bhj8d0LwsHUG5Ygq2IxKYTaBrt
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-ORIG-GUID: QofvedpuClE8oX6VzCLjzrH8oiT5IHEh
X-Proofpoint-GUID: QofvedpuClE8oX6VzCLjzrH8oiT5IHEh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX+32oSOxFJVMM
 tYWMFTen2rzxioejmlQP3Jh2CkVg2PbIrOiiB1eidchbvWUkkw11EODSvNFh4bf0M4X6pOTL9gX
 WYjOv1/6WW2Yh0mlmIGq43/uD84S/MKIp/e+YmF2q5gw1M7Y7f19qgpUytAXDohH9D6ITRqUIbQ
 PGexk93+wAqZHdYtWAT1jZAHOY1NMboHgUFcwfR9+vFVyy/C+YD1BKwKjH4eJlToq71zMstY1lq
 SZBytURB9rqdmboZlOnX5/g4CBR5R0CSi006l5IGV+j4EkkJUpv68U/UcCPaafFKoMukYKpL+Tx
 78pwomN9GGKUByRP/6w4Q1kSTUSIHHV75HyAY4EU3S/as+LiyZF7voIfll5TKEx+5TchnFiGeQl
 BayFjrBWADGfT0qUtlwYE37aME0siHdF8lxlvayhe85wx4P91Bslt2C0S1AIYuTSAIkyUkJwxM2
 0/4A6cvC/8khthL0vFA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX1MIx/esNE++C
 R66t6Y/Mx8YnR5vm9Zi1meT448R2VuhCy8/VRIsiaIeYGwuWB6VHg8xczXY4+xLHO6W1VAUSnzQ
 dZsfKDxU7bSEgPmSOi1oqDDnGr2Dfh4=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0debe5 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=enWoqSm7ZukIuFDY9bkA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

Document compatibles for Qualcomm shikra rx and va macro codecs.
This SoC does not provide macro and dcodec clock so reflect that in
the bindings.

Shikra integrates LPASS codec version 4.0, which is not backwards
compatible with the already described compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 .../devicetree/bindings/sound/qcom,lpass-rx-macro.yaml  | 16 ++++++++++++++++
 .../devicetree/bindings/sound/qcom,lpass-va-macro.yaml  | 17 +++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index 5e1940fc3e9f..4dd3e4be8051 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
@@ -14,6 +14,7 @@ properties:
     oneOf:
       - enum:
           - qcom,sc7280-lpass-rx-macro
+          - qcom,shikra-lpass-rx-macro
           - qcom,sm6115-lpass-rx-macro
           - qcom,sm8250-lpass-rx-macro
           - qcom,sm8450-lpass-rx-macro
@@ -143,6 +144,21 @@ allOf:
             - const: dcodec
             - const: fsgen
 
+  - if:
+      properties:
+        compatible:
+          enum:
+            - qcom,shikra-lpass-rx-macro
+    then:
+      properties:
+        clocks:
+          maxItems: 3
+        clock-names:
+          items:
+            - const: mclk
+            - const: npl
+            - const: fsgen
+
 unevaluatedProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
index a5466e61b0b1..eeefe2171c57 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
@@ -14,6 +14,7 @@ properties:
     oneOf:
       - enum:
           - qcom,sc7280-lpass-va-macro
+          - qcom,shikra-lpass-va-macro
           - qcom,sm6115-lpass-va-macro
           - qcom,sm8250-lpass-va-macro
           - qcom,sm8450-lpass-va-macro
@@ -171,6 +172,22 @@ allOf:
             - const: macro
             - const: dcodec
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,shikra-lpass-va-macro
+    then:
+      properties:
+        clocks:
+          minItems: 2
+          maxItems: 2
+        clock-names:
+          items:
+            - const: mclk
+            - const: npl
+
 unevaluatedProperties: false
 
 examples:

-- 
2.34.1

