Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937123;
	b=psANbG1BbT0BqUODc1hP8Qd3jBDRkvqqESIUOEvQ6dIEPT/75S+oruwKWUx1ZmMXCDdX
	 O50fkl2kSfSIuETf9XuVAvK7nwl4yr69dGxoV9AZ4bdXffZvyEPoHpELoFpPXbrEbHbx2
	 yhDXtybrvxAd5tlzG+NM7W2xOBk798t6AMvyp3nG+ew3hVuVjpNCesX1KzqiE8ceWsG56
	 fOrLytio5cv0uPKU8KlTxNAJc0ZZou2lF/8NFtHjpLwYkqNLP3fbaEWrUYnsf/Fk5bqZu
	 m7sAbignjCVWHmkdD35QszacQwXGVdTBIz4Qpsr9su4+s9DEQwSGTlEwjuJeXBYmcAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ablr5FAs//4VmLDa2TgKyKXIM6rDvO38vCrG6VZ/sYo=;
	b=UxPZZHOEf39lJ8u2CXJkdDtQZxVwRY5TklwstbR5vQru+YkioXomZU8Z+tRqw8xh+0uQ
	 d6Mkz1S1cAAXXMVUVs1vZNkhJ5u31GezNL1c6Au1Y+zu+rNufydEOQI278X5nyluHWSsL
	 /o4RQiIXxLqX8beEHqDhR3epuqKyfEb7Uf5REN/MO9o7ek4j0aTiimOl8SHlNYjwl/zzV
	 1HyiV9oWQHT4ne6HP6eOZdKwp9zmGWRYjnS4DovIv8eU6iKFItsiTyUMmEZ/KcWNxUgoG
	 DVoHTx/HGXMVpkTj6R22wkPT7v95L4l5ElQhzBKHM04K9E5cWfKAgiE/ayrq2PEpkJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g6MB24iu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gomH3GKb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8284606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 10:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8284606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g6MB24iu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gomH3GKb
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9C76r2794443
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 10:58:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ablr5FAs//4VmLDa2TgKyKXIM6rDvO38vCrG6VZ/sYo=; b=g6MB24iuYUfg9S0/
	p3aEMGAxOZJTp2pMles+6UNiWnhobZ8i8m3/dkhJNTy77OqnOUpbgyBGj++s7h/e
	FfmfVqXjw7IGXOSBuZgRss4lo1E15rvVB7JqAh+LX1j4dOvJzt8bmTjvFdPs3g6B
	vgtz0/BTNh7gkBiMS0F6s7rtEfovzJzAJ0BjKnLMdEJ7c4972wuN1GxnRD8TPkGv
	5NSRqYwTiHW9QWIshKPbYiaEjglHiktvz1A8caFZZArrUoRw+70ukA4IDRA9VJpD
	gDyGq1DAFfOpM5QTzvb+j0Z9B2cLP72A8sadjuyUSA1HSnCgxmPRmIkeXxXhyTsj
	tO0lQQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqaw6jmrq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 10:58:41 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0ac2d8225so8352605ad.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 02:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797937121; x=1798541921; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ablr5FAs//4VmLDa2TgKyKXIM6rDvO38vCrG6VZ/sYo=;
        b=gomH3GKbyNdnn1YIXtJU1iMLLNwsxkkU3f0xQRto3xA0Xvf4+WokZPBCwHkZ6sSz1a
         IUBIJuJlEQTKg/bjkndTvpiv8J2pMpUW6fMlIO1Hf9XyO5AAFwudrtQGTJLEq9FSJbQe
         5nWi82nJPlUF744jJIzCiMhnxNfJzUUOvo41v7I/UqVkUOh38Rw+TMaACp1DvJLL/y81
         EHO3bVM/MjtGOGip5lMPumdAP1ACzWQ+KkFMiiQwOc7aNTE1kmxgJIU73xKAUwMVRgm7
         65rpIdL13wFPTO7znU3UWLPI8SnU7OoYhJXK2fthbwmaybx94uCL2gB+zGN9xMW9JcC9
         5JOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937121; x=1798541921;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ablr5FAs//4VmLDa2TgKyKXIM6rDvO38vCrG6VZ/sYo=;
        b=imcOO+SAlg2skCaKscgvNns9adc5Bxm6LE/kXdA2ic3Y/bKEFYfsSqiGp+Ew4axMhP
         mK+TV5zzXc0TMUlWQ2J7gKqInSi7IT3JaO5Jxjbgamptil+nYfAWstCvNTQsvEhQTPi5
         2FlaPdqVkKHAJ2Dhwt9ci8c9qcQ/zVi4ktaSK1faGwCDLGLlxDlaAGGuPB98kdjZan7j
         jLnaNNqUyB/blahu0ywj827VAimw06WV9gyeoepZl6De5ZfYF93UaskOHTlqLqW8e7X3
         Q0+H9CUBqizAcjZFra1m3IdSOGRAH/UhLm9cW31SjzkY1RkziurJu9vWhYZyyY3CK7YK
         jhAQ==
X-Gm-Message-State: AB4q+uGY+Nqukx2r9BKmlK1/TLNJL+kjJCK8dPR0gTTrR6R7Z7q50075
	WZR3UTBMY6DNiA8CYEOnUbX9zaJTXxu5LwYLPgbGoRD+HJWbgk/RKAG3qM3+ogKKiS3q48Twrn2
	+Z51EqBTKF5XAqJRKs/3IrZt7vEZKOpP8BmPhvCiWBS38J5FhB4+w0Vvaolr7ZFIyF8gr
X-Gm-Gg: AZFdTZcTN9HKkoIq/B5knrDJawqE3e81TJe1t6tr1LR+suGvQyvuzHt4WmmFhVMg9cJ
	zav5RLKzGVivVuYukizaQu7uBlQ1IECi9LQ11DkeWn9LAgPSSniYe0PES6HZeFX7nopmccZZXtd
	9+U5gAynaMDJ7A9ZvAKrjQDCF7Ee/KCKyeryDWo9UOhLUGM4vqbu/PRRKi3bPYwKUsLwoeRgx4L
	hPT+6k5+MhV0VnOCm8kSf4AYHzJBOHvu5+Hqkso+V0m+i8W+GISyKwisJMZg8JUBe2DrFbAnhY4
	VT/oOmXHCRiV6o2trgwtfvcqnG6gKaCgNgH6ztgzVwJbuvWpaMJ0bfn2YU3D38epNVuvk1CJTzR
	/7rnkDf3KTKMvKl7ovgOBLtbthtsPvpj71FTNeaSeZ8P0+sPvtsB3tjVn3ko6fjTRd3g7iNfYST
	mwQfLsYiC/9V6aaOYK
X-Received: by 2002:a17:902:d484:b0:2f4:98fd:922b with SMTP id d9443c01a7336-2f771d46757mr15369665ad.6.1797937120746;
        Tue, 22 Dec 2026 02:58:40 -0800 (PST)
X-Received: by 2002:a17:902:d484:b0:2f4:98fd:922b with SMTP id d9443c01a7336-2f771d46757mr15369435ad.6.1797937120232;
        Tue, 22 Dec 2026 02:58:40 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e6667esm36723925ad.62.2026.12.22.02.58.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:58:39 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 18:58:16 +0800
Subject: [PATCH v3 1/3] dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy: add
 SA8797P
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
Message-Id: <20261222-qcom-sgmii-scmi-sa8797p-v3-1-eed7fbaed20a@oss.qualcomm.com>
References: <20261222-qcom-sgmii-scmi-sa8797p-v3-0-eed7fbaed20a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom-sgmii-scmi-sa8797p-v3-0-eed7fbaed20a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797937110; l=2850;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=51ZJP0IO/uCd9+UqvsyiHYnkWjOzeb19Ix3ZbXq0ENw=;
 b=wEaftk3E+FJMrfZKqqk2bjBOydbC8ogS0WyMN1rm/0R6V/y2inXryyasvUrzryNlOfHT9Rns7
 wL5p1MoWfAvAyO3E2J2U3+g/Ynmwszd4q/bz/+6nqsAVecoT0gA+d06
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Authority-Analysis: v=2.4 cv=SPbXx+vH c=1 sm=1 tr=0 ts=6b2a57e1 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=cEEe8-twDia8o9xtgNsA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX2pdo+lUVzQ/p
 lSxRGqJ7YbguVGsqcpHwCjeowIfkZDxh0uvJCrOOYuqEoCV/isnniJMWGzvucB1t+Qc6IwKFQYx
 WlQ7uTK3haGFVHkFFVskMuFQgl29IRU=
X-Proofpoint-ORIG-GUID: r0TnkPmZxlPiDe7OFnU5xJsAZysFtGvV
X-Proofpoint-GUID: r0TnkPmZxlPiDe7OFnU5xJsAZysFtGvV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfXxnaQ18hgX2Iu
 1p5mup5qV4PsmNZzloGkXw77bX8Ws+gItf4kLTmMwlWbh7CItSK2XeLTRNoFir87yQuow9UmAUN
 kn2YUtfr5iT7/edYkaQ2ZH+g9fTJ0DEBSDGFV38Ib35qZQz7Wqvsmog1sXLMJTB5aT4eAo034mj
 cicOSe8zgBXwzh2PX9GcCax53fyICIy2kHKsIatqCoJzIJW9w1KzykMsQIFV1moQNlYcPwIa05r
 pqceeOtbmpCn9JUy6SmMm3L/Fspt1r6Os9k3CgoVO4AWQDKe0QABUe2KbNEwmvc4yaFZIMbhy40
 FhqRlgD+P2tNBFYxkITHtdi/3qlEWlNJMf3kBoNTdG6DiYehq6PraKahDexG5/jTmqPcQftCJz+
 wU0a3fY4Y1tQf7xSjoEDqX/zJiXbi6rXjqn+okBWzr3SRzSJfMGbj4oceWWX6GmgeEp/UUVMxCV
 Ct0gW03esgEY62PRZQQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220027

SA8797P has a firmware-managed SerDes PHY like SA8255P, but it supports
different interface modes and its firmware exposes two performance
domains: one used only by 5GBASE-R and one used by the other modes. It
is not compatible with SA8255P, so add a separate compatible.

Add the SA8797P compatible to the existing binding. Require both
domains and their names on SA8797P, and keep a single unnamed domain
on SA8255P.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 .../bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml | 45 ++++++++++++++++++++--
 1 file changed, 42 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
index 4cbf1c271440..e98a959f8676 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
@@ -11,18 +11,30 @@ maintainers:
 
 description:
   The SerDes PHY sits between the MAC and the external PHY and provides
-  separate Rx Tx lines.
+  separate Rx Tx lines. On SA8797P the SerDes has two performance domains,
+  one used only by 5GBASE-R and one used by every other interface mode.
 
 properties:
   compatible:
-    const: qcom,sa8255p-dwmac-sgmii-phy
+    enum:
+      - qcom,sa8255p-dwmac-sgmii-phy
+      - qcom,sa8797p-dwmac-sgmii-phy
 
   reg:
     items:
       - description: serdes
 
   power-domains:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: SerDes performance domain, used by all interface modes
+          except 5GBASE-R
+      - description: 5G SerDes performance domain, used by 5GBASE-R
+
+  power-domain-names:
+    items:
+      - const: serdes
+      - const: serdes-5g
 
   "#phy-cells":
     const: 0
@@ -33,6 +45,24 @@ required:
   - "#phy-cells"
   - power-domains
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sa8797p-dwmac-sgmii-phy
+    then:
+      properties:
+        power-domains:
+          minItems: 2
+      required:
+        - power-domain-names
+    else:
+      properties:
+        power-domains:
+          maxItems: 1
+        power-domain-names: false
+
 additionalProperties: false
 
 examples:
@@ -43,3 +73,12 @@ examples:
         #phy-cells = <0>;
         power-domains = <&scmi7_dvfs 0>;
     };
+
+  - |
+    phy@88f8000 {
+        compatible = "qcom,sa8797p-dwmac-sgmii-phy";
+        reg = <0x088f8000 0xe10>;
+        #phy-cells = <0>;
+        power-domains = <&scmi_perf 0>, <&scmi_perf 1>;
+        power-domain-names = "serdes", "serdes-5g";
+    };

-- 
2.34.1

