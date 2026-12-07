Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666538;
	b=k6tvrK+Gdkw2CFCIhyOuEhdmo5dU/Wh5K1Iat0HI5HuxK03DmPnBKVS9MhE6HJCz3Cy4
	 9iPlsmZXxNQcK4m/Xg2mLs9ePrjGOhHQwFlMRVo8b3DWq5pPKadUTjfJkzErVnVzkm+RQ
	 qTli3HB6bZi8osTFsUJAaVLCHkNETKt9Z13Vlro56eKxWIE5eykUzSVYqmgzfyw2BZHg7
	 VyQ718EOBJ6DWVHtNos9Ov25W4e2MIn+TkqKV7EpIvrBlMQYj1A26C0mhn1JgCaj27jJD
	 LrzICmjzs9Sq5erQ/LtqguKkgVyS9cuw1EHNPSfMdPK2E6r54+JQF8twF/1DpMLJmRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666538;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZSRy8e9K16aKWG1O52js63rmYXdAw814vrcbkdd4ld4=;
	b=rC9Sh4F5rDiy79dkrMLDS7PQTvCoGt3RazC+J6PhZIFFfEwF1MCTR8KjRdE/asqKJd2+
	 qmzg0+zJl6t1uscIgwd5TVJWwmr4FFEUIHSP5mSTbN6CRlcYTCuqILPmAFz9uF4F3w3X6
	 tWbZklf5k4ztvY8AR86iicD0BganN1XMtWpq2h0hvPU9d7m3VN06z196bz2EB5Zl80QYm
	 6Z1CXAFvMDj3+Zb4bu9yxNO4TBYcbLbIeAQspcxdIIqsdRGRv1MRatZRzkD19Lk+6wc4D
	 xVldmB4lDnzMzLizgDlReegDqmOfcJltaz0yQ6D9sLb8T7nvD8K3HF7hH9Xvhb+2s4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j3Bxw1LZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BclQLD5d;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82E1606A338
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 18:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82E1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j3Bxw1LZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BclQLD5d
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV4Gm405716
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 18:02:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZSRy8e9K16aKWG1O52js63rmYXdAw814vrcbkdd4ld4=; b=j3Bxw1LZUHCKpDl1
	2iXFwCiGgWNM9to71BDqLCkKMcOkVlmh5lX0b5L64RF0Rit7E+nJTOHUyhKxlGbL
	lm7jyHOSxfSG2Rv9lRe25j9TV9UJyIZ0GPKe+e9zqxCbEmTqJG9Z4Ad04yXX0Pz+
	rklxIcVvPpRj7MTXWfXFLunIJPHNpGubrt9oFJm7xH5a0n365cbl9lMq6IwhQ8G+
	sWaRKdZ4TTA/692HXaM0NLZRXgp9uAMgk2TJ+Um20wKQlaJ4QN3simCyuntxRn8u
	UI7B9yT9JjFKFJvtZB0N8o4dcXIUjt+UHhDkQPjDv7CDAFGFcgX7UW5lJCg80CjQ
	unBqFA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew9u80-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 18:02:17 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso3206125a91.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666536; x=1797271336; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZSRy8e9K16aKWG1O52js63rmYXdAw814vrcbkdd4ld4=;
        b=BclQLD5d8SRALMJfFmsYT45U5DW0Sh1arvmcQHVHzD4EvApFehLua277H8T8h0MiOX
         yXSwEWCAlGXWf5l2uRDZv/iw7XrOOj3AHOx5GmTMl7mMz7YRme4J9ZSW5z0yIT4rL0oD
         k7TR5SWEXJsxYnOHKR+WRJ4nUg6Uzq+Jf5NoWgTA1KK1hL8RxUcdOffM9Pu4TrHsiQNz
         6Rydhkz7s3aY4qTBXrNtGHNgPycoaI6dSu9PuYbRmzTeTpKRsKkS9QINSiLqPI73l/ta
         fiA4T7ETyKVslA2B0fFs9JX8YvKCqUyvr+nteZgWJ6oirypsGrVauBp0/HRz5LLot3Im
         TIiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666536; x=1797271336;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSRy8e9K16aKWG1O52js63rmYXdAw814vrcbkdd4ld4=;
        b=a5X3UqKqOgOnim88ZAEryNr8L24k8wULST1k/yF6S6w1yPv9zuAWGJLWRBk/YbZlMd
         VN2xPDOld2Y2em9xSuBO/HpVlPHKYPnfjskhy1rqSZ+yE8NuWGQ5OmLX/Evco1JsrbmV
         XYm5WsSPueF3xUHxRUDB6TY2ep8ZTJEFh3UuRW7Bz0szZPU9uTnMHWKL/lOG7s9w/8MK
         AcQPNV6Xdfb8d6RXfEkghqQA4AiqqGp/tOcm2rM+FEXhxae6O8ZPBvejBy9X0SjDzguY
         Odhd+I6jRlWm+TjDfFHYwNymhz4NkzqCAq6/ddUgYEiQQVR1ai3HVavMor/YnALoxIlB
         UhJw==
X-Forwarded-Encrypted: i=1; AL+hErFtuYkxMcxhqCp/B1mLaE1kiFE6nZ3gBxxcupvMr4hAijI0PHz5qanFpzxGCpiKtKSL6mMhj2WmUfY+8oG0@vger.kernel.org
X-Gm-Message-State: AB4q+uGAC+WlmxK/3obk0QXDUjKUJEij1CtfGIgz23RnESt6PYK7FL6u
	UmgDFDzQ5S2m5KbsrUNRvexUS1z2H2iu1z1ZKhkT2L+0RS/ydLBrNikNufYglOpHfyW7/MLi9NO
	EMg2pmxT4zbtK4r078afdcqyraT8nwoIS68pUkXPy0ghJXsQne6t96GEUGBU6/KevVARh
X-Gm-Gg: AZFdTZcaENcn15YojOMKSjh+dCzG/d25NL5XC7A9aeuPSeAd1Csex9Wyb4h1Jtjy6JH
	DMYxGkLsMnkoI0tWXuIIqj8V86psHonABNhIKyowhFFecBcSQcXYctwOzs7kmVrNZjOulq3B/w2
	Alj/kuy4+4rqLyMUw6EHGeMaahxjBYhD/bsZtTMRhTkoDWAjEnnI026UT5ZMIeqKKeDUQxpMX/e
	7qJw1I41maj5ztEv1VaIFEl4pHKJTHJnaOmIU7hb4XkMmC6C0pXi6oHInPRu+pJuDH9H1myEWH9
	0I5KxhF1nDrzFDvUTnb6wpws2aPH2bAmuiv3GT5KySUpIC602S4joUxMoBRfNLWS4I2f6vOObXW
	3MmFZNVm13DI9fardsk6DxRL2Tz8R2B8ACYT8RKqEs0BPT0u908OkMcH6yG1CizgYx+HNy0IeMH
	pq5vxZykhIuw==
X-Received: by 2002:a17:90b:280e:b0:3b7:e57f:da78 with SMTP id 98e67ed59e1d1-3b7e57fe582mr5106789a91.25.1796666536279;
        Mon, 07 Dec 2026 10:02:16 -0800 (PST)
X-Received: by 2002:a17:90b:280e:b0:3b7:e57f:da78 with SMTP id 98e67ed59e1d1-3b7e57fe582mr5106743a91.25.1796666535721;
        Mon, 07 Dec 2026 10:02:15 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:15 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:39 +0530
Subject: [PATCH v9 1/9] ASoC: dt-bindings: qcom: Add Shikra RX and VA macro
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
Message-Id: <20261207-add_shikra_support-v9-1-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
In-Reply-To: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=2916;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=5utJkE2BiInX6PC06lJ4ZNS8ZlY2+uuBIKMGo/UOymY=;
 b=kQdS9yTwHfFkEzB/lwBK2Mq/Cxm5QoWqiBfgZH3uyg2kY32gJreZ9A8mPrIglfWorxQgXsN+X
 6ZiePJLauc/Ct/Q2XlDkKczpu/dYEOc6r2xgnRC67XR+cZIPQdzGdsX
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX286Vx1NibN2L
 i8DGGhrXqe/bzHg73b6+MYmMWY4iRcfDGbxIlGd9VrxFk93xH/lQLZt0LuhhnAG4PaXm46xQBqt
 Xtk+7tTm2LC8HFqnQq1Misu2R6O7D7MT1OD/x2HjNyfXx3i0V3t0IyywlFFIRRRXrZ4RwgOaIy2
 8RkDaln+6ZYJJgOu4Zv6psXoEJaDmQ6CSafI5tZJjcE5YXxCfbc1G6gvkYnWQ9ws6Bx9spVIXal
 fAdZWUrbiNWjKPFtIBjjp4jVLUzaaud2uFh/6ZinZdWcsUW3MXmnhcQzG9xrAUKYoPzOlYGeIzQ
 yaUP81aGmbBr0bQwiZAK9roZ7JeOWNie0O7UzHmxku9Z5u+6Oxd66KbiHhOe24372TzHViWqiBZ
 GHrYKgzos2/0Q5Fs8MQAY6dqLgg86rE6urjUkITjwjJba4cvsJMMVzVGt4QPTRKzlrvoHFACrkz
 ERJvWYNqW8T1DLOrXuA==
X-Proofpoint-ORIG-GUID: v_0KDUqV0-rJUMnUf4qFoQvMiBDSz5oi
X-Proofpoint-GUID: v_0KDUqV0-rJUMnUf4qFoQvMiBDSz5oi
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16f4a9 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=enWoqSm7ZukIuFDY9bkA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX5cIQteaFxCJ+
 uqTMX1bT9ZtkgC4dqNbEnUr/8G9CuKwiw4KOLrw5yp6jukXUNZNtjevKjvZFbQH0JC6MZ1oOUCM
 GnSUm0p5c7z+rxQJBbMTbpP9Tgu9coU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070061

Document compatibles for Qualcomm shikra rx and va macro codecs.
This SoC does not provide macro and dcodec clock so reflect that in
the bindings.

Shikra integrates LPASS codec version 4.0, which is not backwards
compatible with the already described compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 .../devicetree/bindings/sound/qcom,lpass-rx-macro.yaml  | 16 ++++++++++++++++
 .../devicetree/bindings/sound/qcom,lpass-va-macro.yaml  | 17 +++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index fc00ce1e739f..2c4792aa337c 100644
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
@@ -148,6 +149,21 @@ allOf:
                 - const: macro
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
index 3f8d0b4cbde2..e11bd006557d 100644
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
@@ -174,6 +175,22 @@ allOf:
             - items:   # for ADSP bypass based platforms
                 - const: mclk
 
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

