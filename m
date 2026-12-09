Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815727;
	b=mB2G3egW6ZUnRYLvAbDRtATBNfdyE41J1X3UpICUlmbe8hfqImggk/ep5wby531+DDM+
	 UkO9yK6rNtXQuf58JKedsLoqqX+3ypqZy0pDa1O4xchrUzGAjp2QY6dGJem88YNZZWJ1C
	 x0ik8NgVy2pncBLEeXm0nVoPRj96/Fk79ioL5gAhVoHtPopX6kikTPnRq/C2z+pYmTIOt
	 y1uy7fPwhF5FGHFWNnarVC4QC8HYdMSEaMaOpIw/noakHV7T0EK4V8wpb3ujPk4HQVGIq
	 dmJ28Zo8iRwWknu8UPeRR8fnpXUWrYqzss+VtJjWaHmyo8jiKtEPTjC866UWfF/f96g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815727;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GBgwcC5YppidpL4bT84sCmVYSbIDXX4poihOPWx9BE4=;
	b=CHeBWDF6bxBklyq9SS1kKHETehg0nBF6x/CRt786Bk/LjSp0pIlQlMEczt7Tqk4SZ3U3
	 6Iio7igCK+Rx+UC6xtjCM2AFo0vYP8LaX6G+4GL6Sh4dQ4zowS5YvLQuVpHYm2zcOXRW7
	 OPRYiCGzXfSYNqf79NmYLhE0TSTkaRxzoIgZC8FBU6TU3EP58R6zrnxxAn1VTDqZU5/U7
	 qIxLXHsRgTYAc8Qy3/d94+BtG57RHICZ4dUhWe3WrqE7JrRhwqo17AgG0Iu4mozI5TJi7
	 LvcoC0AfhR9ziEJmkOBDph03dPwQ70fVCgqg6Er/HW2Tg1hpP50sS9EX05zxBweGoXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVHLukF7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PSx7jluG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB365606A680
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 11:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB365606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVHLukF7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PSx7jluG
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASBQX2324232
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 11:28:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GBgwcC5YppidpL4bT84sCmVYSbIDXX4poihOPWx9BE4=; b=gVHLukF7JNpZxnsc
	iK5QwKD93pn+4B7CY0T/H8TSiYfHgFAdTY12Zx5UA05RvIovKHWaBPat2eQmZpTU
	anU1ARkEiAdVfper4XwSb3bl/EmNIG/dcrZ2bSkSMVg+tsSynJRv59VkniGnpFsn
	v9DlVCawyw1jbJoNt8g+f7VzFS7l71rY4Uxot9Zusljvw9f7rrVDQ+FHBON/weKa
	AJiMpvT7ZsqaSPejMaB2Sg/r5lV5KhT6hrw84VqxU/vXJwElVvZabmHHo7XjgvRI
	E4fQgB408oaZ7nXBTGFRmUiLukiZMBEIBER0LkumjwF719Aebu41i5QQuTEXfNmH
	RpPgKA==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amh257-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:28:45 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c734afb8deso878416b6e.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 03:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815725; x=1797420525; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GBgwcC5YppidpL4bT84sCmVYSbIDXX4poihOPWx9BE4=;
        b=PSx7jluGScexTR20V7O3kyDqzzG5+hQ0h7WK8fUnLqJAqadeAaU8xtmywkDUApwnwP
         MXvYJvteJXWCq6H+pSQZ4HgHyVu9Zzsmw1YmdO2/NnXlFpl8w1f96Tnpi9QwPUrb31bt
         XtJRRhhfmN54bIfR5LkvcBnzP2/GGqv2jq8Uift2v7v9m/T+m1Riddshs64OIB6p6iqw
         tx3KN1BCfHr+G4KzIfyzw9EBoozxw846U6c9KLGzB540bxv2S4TdOPjw4kM92kAZ0IW9
         J39MMy1I3OtFxQanQZMnsyDwxI61iD5YrQHBp5eXKbtnQKEYTfo/pWu+Txi4gkPfF/Ui
         21Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815725; x=1797420525;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GBgwcC5YppidpL4bT84sCmVYSbIDXX4poihOPWx9BE4=;
        b=2k3Lo8Ck+dwymyxDdozhKWVfwS+UVCXrlzPDQ/1r48Rh8ACLu1as+Uh3c7cVYST+HU
         dq6MpEKFBUhvuHJAXllg2jyUUIvUNwgHONyo3ADWzIoibfcJrjfjlQ+YRUavzHXIjdm4
         QDGCcS+7wBVb1Xwn/8sGpIjA1G37LdUn1Oo+z2Y8rswe9mT6G9SO+0pDnWzHQTK92vFo
         EJlOi6tJ/9BI45O2QNQYSW7YTLLSelOxayxVipA1oc5ELcNtwZ31lnZsEUV7V355xWzv
         jvvv8NlVYD9IZciQGmnBKJSeZZdFQdfm9+io7Cth4rTj/5vnPfNUVwU8VParZP87ypfw
         gEng==
X-Forwarded-Encrypted: i=1; AL+hErEVXkcFOZngxMPYtoJiFQas9VDWR5QOIFudnvmxJS41O6MyzyYGEZ6m15vwMsk81kOcvOwJGbO9dbRo13Hi@vger.kernel.org
X-Gm-Message-State: AB4q+uFzQzPa3/ow0Rs7Ms70uAfNlrlhMbG6LuyvFFhhYjyIW2nFF6Bu
	INP6QrJg/hHRtHjtwMx6er46kI/xcR976RHZnc0doF95727q72YT4uhvJK9TV/51y15ZICtfuX5
	uVM9h9JLqsDLPCJe2cFsVd8ofSFJg4mjtZHIRHNVWTAN+HtzNw8+dF65OEmH6NaFOivzY
X-Gm-Gg: AZFdTZcIU/nhLWXTfatlZTkxgwisb/6b3OQw5zykKJZOMl4ECgk1Zx0mzT6Yu4RjhBh
	ahPAc9cvGGxnulO1sMPmYfxkjHp05q6NBKVgXLRXndcrCsmBbYYuA0oXzH9ESAiJeGhrfUAZcoX
	6rMMrp9cddRBk7aNovMBdrKIzeXN1Kf2QrYxul01whDUtMZUo+YYvrBRgXdjcHhXwolw6W+vEje
	bANHDMddSCSmM0j8wua94L9auLtn9uNZxKZr2NOYa2TuanJjpOlmgUPMk21Xk9HoJQSjbGs+f8Q
	UcdqWiRvjMf8MoeP2YVMq9usU9U5+BcRVVgXY4mvvOOwk7Q+LMe9XPiel119MjcInQTcnDFyMwg
	QVp+nHFwwfIMhzZkr5AzAXQG0LNShTwoANfob5XoEpm7KJvqgq8E3VO44Vc5EB6nj7Ubwo6K3kG
	r3Vlqv9Yu4vAWKxPv9dROy
X-Received: by 2002:a05:6808:e90:b0:567:e971:200c with SMTP id 5614622812f47-57f93eb698cmr1734450b6e.41.1796815725064;
        Wed, 09 Dec 2026 03:28:45 -0800 (PST)
X-Received: by 2002:a05:6808:e90:b0:567:e971:200c with SMTP id 5614622812f47-57f93eb698cmr1734424b6e.41.1796815724644;
        Wed, 09 Dec 2026 03:28:44 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc28c3sm1412365b6e.1.2026.12.09.03.28.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:28:44 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 03:28:34 -0800
Subject: [PATCH v3 1/5] dt-bindings: phy: qcom,sc8280xp-qmp-pcie-phy: Add
 vdda-refgen and refgen supply properties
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
Message-Id: <20261209-8300_8775_refgen_1208-v3-1-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Qiang Yu <qiang.yu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796815721; l=2617;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=tC+DhWy5GrKKQFg66yj3ykUmTaSicdmdOwBoFPrCQgg=;
 b=efyrsW//rPseL4CoSD1xBk7JWcIVDWc8WdkZDaphtkr8BBxIvLrLObifkxKmbcht4GMoISIXO
 zjjhuYffnMrD9e4edULAbwT35Rx3TQSQbm8sbx+pDX5vFZb8iWuGpev
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-ORIG-GUID: A4GA6X39bOJiLCPqxn3Y5N2IEOmZ6qYs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX1EOkl19oBahk
 4L4E/CxxoxDmJ5jVtwyfrgZ2zgPfOFLbqbwesQjHUAdqWgEb//a0mWkWNkhalqk2tsjntduDaNZ
 edCwoG7kTh02wGIpzo+NmIPVuMOSaDLZDSMqLaI8wOOjULD66r2RuFFJ16P3WxOfPQRwFjPnPEo
 FC5LFaSMDSm9cFjYC99omjTab/2PfhFcdG4AA8GaNL6+3kjR8RUssCqQDcUl4hkrOP3bP/vQ0MO
 nxVSOA2sQ3sMN2ylCUZoL/d6J+evLBevXKmxwTAF1SpRajfWXGsbgD2W2uaxTMykzfZtouSsInv
 nY2rySJS7WFix8mg87bSRCtoUz0s1BTjzPkJDZX5MgrZ2L/yCfTkhPXDsiGy79TJyvULCtN8sDE
 DNAtkart626wIR2ujGHQKdh8aCSK7rdlSkbmSLPT7aGZez+I0OMjdN5MelvKwBx3go6TX6+LbQu
 UZ9dS8uaa5Zag8IsdXA==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b193b6d cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=j8SX0d8mYuXCbLkEM1wA:9 a=QEXdDO2ut3YA:10
 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-GUID: A4GA6X39bOJiLCPqxn3Y5N2IEOmZ6qYs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX/+wX4EkbJq2B
 cTB5wDK88vD5HwcWn61uIl8X+FMfhDZlKR+xiPn24wCYjjzRDvNcbU5QBdfH6RZBtav9Vq/9445
 MXKghwmfNU3Xwyw/ciBn8O/GC1xmxJA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090042

From: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>

QCS8300 and SA8775p PCIe PHYs require dedicated vdda-refgen0p9,
vdda-refgen1p2 supplies for PHY and refgen supplies for QREF to provide a
stable reference clock. Without these supplies, the PCIe PHYs cannot work
properly. Mark them as required for the affected compatibles even though
it breaks ABI.

vdda-refgen*-supply is required for all three QCS8300 and SA8775p PHY
compatibles. refgen-supply is required for QCS8300 only, as a workaround
for a hardware issue where QREF actually depends on refgen3 rather than
refgen2 as documented, so the PHY driver votes for refgen3 directly via
this supply.

Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
This patch depends on
[PATCH v3 1/6] dt-bindings: phy: qcom,sc8280xp-qmp-pcie-phy: Add qcs8300 16 GT/s PHY
https://lore.kernel.org/all/20261114-monaco_ep-v3-1-7fe227cdfac0@oss.qualcomm.com/
---
 .../bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml   | 31 ++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml
index 8d0924fa928d..bfce4152e089 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml
@@ -108,6 +108,13 @@ properties:
 
   vdda-qref-supply: true
 
+  vdda-refgen0p9-supply: true
+
+  vdda-refgen1p2-supply: true
+
+  # Only required on platforms where the hardware voting doesn't work properly
+  refgen-supply: true
+
   qcom,4ln-config-sel:
     description: PCIe 4-lane configuration
     $ref: /schemas/types.yaml#/definitions/phandle-array
@@ -284,6 +291,30 @@ allOf:
         "#clock-cells":
           const: 0
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,qcs8300-qmp-gen4x2-pcie-phy
+              - qcom,sa8775p-qmp-gen4x2-pcie-phy
+              - qcom,sa8775p-qmp-gen4x4-pcie-phy
+    then:
+      required:
+        - vdda-refgen0p9-supply
+        - vdda-refgen1p2-supply
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,qcs8300-qmp-gen4x2-pcie-phy
+              - qcom,qcs8300-qmp-gen4x4-pcie-phy
+    then:
+      required:
+        - refgen-supply
+
 examples:
   - |
     #include <dt-bindings/clock/qcom,gcc-sc8280xp.h>

-- 
2.34.1

