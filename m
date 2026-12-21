Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833718;
	b=HVPE6aTX8pR/0IaVlg93TXtkf3HM2zfA5rqjpz9uONsvDoo/z3he6Db+8wEGSfEyNndN
	 Z4ZKlNppd/Yb47Tz0W8EQ28jgr5egrfPlRE7IcOqg1CRONDgCMdh2eVoz96/uxVwUNBWA
	 FZzQ6Ywkt/ojwxjvRDGFJkLZWIZfwlT9c+w2xGWwaLANiqP6ykcruixgZI4IYkGJWaOpS
	 LPvmxpRx6+0sAMFZKGQAb9/WjdEdeubMyEi4ejT9k7LFMAunxBGpZ+A0w4s51bNlxS+O2
	 U3sp+D1vDFDEumrW2yUutdhekwQ1hEz8BLmTdUpAVYkCroeO84ne53aIvSlRJ5UjTGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833718;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dcAcVadSHkHfT65frK8HgEpdJ7cnuRekT+3yK/lOBdI=;
	b=nkKZxh4HDPe6TZ4bJ4xw9tavZmQ3/V5twD/1LThXhMM1n31lAXfxzGSGAAZ98vfd9h16
	 pqskUdx8j8dZfw9IHNJHpgIYx3zHK3fARc6sNsfdgg3m/8xmiBzLPJj3CiWElYXDoMI6G
	 p/eQeWBmuExRZlW2OIFKWLWlu/K8hmSbXXORHEWkCMvaEmkk07+JAiUiO/z5Q/QzJM6QM
	 /gy17kc1xXJ2I2A3Q8Vv1L2PraAWX9FDxvca+Xj3zrqbUCT/UWJj3509UeAAptca7VcxR
	 5BrL23Z1YKnTYVdxTw30DPFjQOmKaEDj33ZrG4y3qRo/6nfbIabEKyVJBuPqlX9EC7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F0a9c1Hs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ewalbqKR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B20606A338
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B20606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F0a9c1Hs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ewalbqKR
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4acon3666189
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:15:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dcAcVadSHkHfT65frK8HgEpdJ7cnuRekT+3yK/lOBdI=; b=F0a9c1Hslh0IEkg2
	m1RLr6mR/UoC+aKY7Chuz4lWUVq5fPHQinrRcGPdO+llvNkbil2lil6ZRsHj8DXx
	+cQWb72gimOTNx2lJ8ZgJs4D5OrqhozK0OgBXFm1jHCC4vnEaIS/LINcBEWLGBfi
	VLwt7/ZCO/FQhIJVksD9bZakSGFRtaa8WY+vB/+Re87906gSNKPkCtfGRgMRfBmF
	IQdMkWvOqhVCBzr/Vlaiv7b5nbQo+mRUaZkI28/healvLAQAzIhM/1H2fO3sZP5b
	Pho+YHfkRSFRxymY8QivjN4PbhuuvLaaVxTlwon8tjx05feZFpSUmdL4OmfGz5Kv
	ZuZr0Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nw8f5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:15:16 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f56acfa90eso29251355ad.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 22:15:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833715; x=1798438515; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dcAcVadSHkHfT65frK8HgEpdJ7cnuRekT+3yK/lOBdI=;
        b=ewalbqKRow/s2frpXCWrczOUOBvbaUxqzE4TPOjjM2A6Qhy1AgxlxQeaMPJHIJnQRl
         nIcOhQjTdo7zAyk9mue5N3HMfby9FFSyi0OaVTlW82gv5txlOLLmWTPCiw+FzwGLg1G5
         F2OUb2eB3JinHeKbnXiDJrPOAhQqxyMo0nhtqD/i9G3WkK2WW9Qg6HOtpSWTTjgsYOd/
         z794xbWESwwzLulQvaQ7IXkx2hQIIJYxRdaxbDGO90neaAoa6oN1ZBDB7Kg+6nvwyKUa
         4qJ+nrSeDgxSbGnxLbjCRj7aEb2dOaqWapyUBaenZQoWBKaqlGMoErKfBt+OnRvmCwAt
         wZgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833715; x=1798438515;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dcAcVadSHkHfT65frK8HgEpdJ7cnuRekT+3yK/lOBdI=;
        b=Mulcwmx9Mbd78Mr4C9DUymhWm7dJfZPVTl55Z/+7RLj86gghNfujhgJPONsEcXdTjn
         9d79YS4TrCDzuuKfPCPgRuOe5fd1mKKvghzYp/XoseRTL+IyXH5CMclQE8g5ick+LB2a
         xkc/Iz2s52FP6xiVt9fMRVAmmOeFgv8CkxAv3Plw/utLUL2qkVyqhWxdETe7F0yh2p3K
         /u2j+9n5nSgQqUaao+NgxoxjO0FIKkNcxI8DfT6IBnRVZ6xy0K2CDD99qA2Ym2UGNHVU
         kMmDgjQJeUKx39y8WNVXgh/uWJ4f/czeMZcQ3C0EqzVBOYHqjn+EPu6UW1mcyvpSE6sO
         bYhg==
X-Forwarded-Encrypted: i=1; AL+hErG+te746SdEiJV3adlptg9wTM2Ut0YPlYQwr+4Qv9BH9kz2kS88OlosvEqqSXSDwaEcK3Uya8gKRiORcKTq@vger.kernel.org
X-Gm-Message-State: AB4q+uED7ik+jFs8+gM/0Wh4gJ3p43swUZxJTjFpqRfyDfP3SQl+9TPH
	MulRl4SmDB3u2nGyGU8EUevBAp+ssqjkjs3hyae5PBPZV/fXtmVazWddVJAeRshLo43Q+oCIFbP
	1Y2GMhwQPmf9zN5NCzaFtwvHSfwT0XXlej1vlBwtCpRfXZrTzjMEqmTS+Vlp9q3FQSM8tMS3/sE
	UW
X-Gm-Gg: AZFdTZfUsuAlm3hAwmrCRW3st0nAE4bS88++SEe9ajNEYfo9jrgzDnqAHxs8n0vT0R7
	ZC3q19qTDdy5fNnWzTMVC0dSsSaMguipycpaE4LKh8ZDWo9OdYUaeko3mDBezCf6GOmYkGfG51L
	dTFZNqn8iIkj8/sQVzYBF1HPBq1XRetTjvPZKN3N0KCPGy4R/T+Si6ff+7UFpla9r0JiKjB9IRS
	Df+3nI8OutG+jyns7TtGpIxPQ1Ega+FUk9w/eT8SFThGLkbtuFo3q3mb4QBkgEUDc1RymtnIEoe
	I5NxfhnBhXAeBniX7ZcS84YrdOOCOhiMaIjcdY58LoAb4ChACKSC3sEm5lq+FgCjGi0Blww7Wdp
	yVKS6HPmwpkN+XkXbMPLzxGI8kIEZ0XIWnbnzcqAMbcB9qSTpjplIp5UgaYVGp3v8ceogT8PN13
	VfmTKTjmWU
X-Received: by 2002:a17:902:dac5:b0:2f7:1d68:796c with SMTP id d9443c01a7336-2f71d687cf7mr24092845ad.36.1797833715356;
        Sun, 20 Dec 2026 22:15:15 -0800 (PST)
X-Received: by 2002:a17:902:dac5:b0:2f7:1d68:796c with SMTP id d9443c01a7336-2f71d687cf7mr24092475ad.36.1797833714841;
        Sun, 20 Dec 2026 22:15:14 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:14 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:44:59 +0530
Subject: [PATCH v4 01/14] dt-bindings: clock: qcom: Add PDM GP_MN clock
 divider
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-1-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b28c3f4 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=nhq6iwPr6d6TsRTX7tUA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: H9IsdAS0YfihJaq4d4UIH1B53EAl0APP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXwlM6o/RvSb9n
 nZ8VLiMGIMpCdqMqCsXF09z+KLJpw/TcGUlsKN1h+fapntV7yZ2Lxpjc8UFHZ3lyaFvbNeYy9Vf
 CyENH+iEjqgXIG4MeltJlTJbofuPQgPH3FP0k6Y/6/lGMerv3ZaxpuFvVuaOZUqwP4HNjNtN020
 0k3/V24NYSE202VRywm1ipJilFXk3nCaowygFeCBltorqm0DZszzeClE0IysAE3S3RHGaN2p9R3
 YNE6JpLU4ZQWugjS2o3zeQGzhtmkAQ2Jtn0ldH3N9uFyw5y2D3CKGPWEV9qniPiqYHnwK/3dzRc
 KRqzQsqsPORQcQIVTPyBA7Konv2tP7kN6uk1POkOrfe/adRh59B3i1LxCnJdBeg71iIFE/uAPHA
 2UW9UrQlC2ew1eDtIPREIgQswtJXLOFNtFeSyZsHmTkJ0CBBetaFK1TcrsvBBhGoF5THro0UIbk
 RAMHIJiR9EA1ub+oeGw==
X-Proofpoint-ORIG-GUID: H9IsdAS0YfihJaq4d4UIH1B53EAl0APP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXwQfT5dn+4XtK
 RFwBvUv6Xm/KCFrFu2iw6IC9m9T2yuTr8SZaOTlWyZTVmQ8+3dmOf+xQMBn2w0Isbiw+uSsxsDW
 If3fToWvVxNKWAS/ZU6JCDvAgsKtUXU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add device tree bindings for the Qualcomm Peripheral Web's PDM GP_MN
clock divider. The hardware generates a fractional output frequency
from a fixed input clock (typically TCXO4) using the relation
Fout = Fin * (M / N), with duty cycle controlled by a separate D
register. The clock output is routed over a gpio controlled pin.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 .../bindings/clock/qcom,sc7280-gp-mnd.yaml         | 96 ++++++++++++++++++++++
 1 file changed, 96 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sc7280-gp-mnd.yaml b/Documentation/devicetree/bindings/clock/qcom,sc7280-gp-mnd.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..500be1f6609b529ed79c94cdc8c576bedb37dd24
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/qcom,sc7280-gp-mnd.yaml
@@ -0,0 +1,96 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/qcom,sc7280-gp-mnd.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Peripheral Web's PDM GP_MN Clock Divider
+
+maintainers:
+  - Taniya Das <taniya.das@oss.qualcomm.com>
+
+description: |
+  The Peripheral Web's PDM GP_MN clock divider receives an input clock
+  (TCXO4) with frequency Fin and generates an output clock with
+  frequency Fout = Fin * (M / N) and a duty cycle controlled by D
+  and routed over a gpio pin.
+
+  The divider is configured using three registers:
+
+  - GP_MN_CLK_MDIV: holds the M value.
+  - GP_MN_CLK_NDIV: holds the ones complement of (N - M).
+  - GP_MN_CLK_DUTY: holds the D value.
+
+  For every N input clock cycles the GP_MN produces M output clock
+  cycles. D is the number of native clock cycles in which the GP_MN
+  output is low, counted over 2^13 native clock cycles.
+
+  Hardware constraints:
+
+    M <= 511
+    N <= 8191
+    N > 2 * M
+    M < D < (N - M)
+    M and N must be coprime (no common divisor)
+
+properties:
+  compatible:
+    oneOf:
+      - const: qcom,sc7280-gp-mnd
+      - items:
+          - enum:
+              - qcom,glymur-gp-mnd
+              - qcom,hawi-gp-mnd
+              - qcom,kaanapali-gp-mnd
+              - qcom,qcs615-gp-mnd
+              - qcom,qcs8300-gp-mnd
+              - qcom,sa8775p-gp-mnd
+              - qcom,shikra-gp-mnd
+              - qcom,sm8750-gp-mnd
+              - qcom,x1e80100-gp-mnd
+          - const: qcom,sc7280-gp-mnd
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: |
+          PDM XO4 source clock. It is derived from the 19.2 MHz TCXO by an
+          integer divider of 1 to 16 programmed on the parent clock (for
+          example via assigned-clock-rates), giving supported input rates
+          from 19200000 Hz (divide by 1) down to 1200000 Hz (divide by 16).
+      - description: PDM AHB bus clock for register access
+
+  clock-names:
+    items:
+      - const: pdm
+      - const: ahb
+
+  '#clock-cells':
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - '#clock-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-sc7280.h>
+    clock-controller@88d3000 {
+        compatible = "qcom,sc7280-gp-mnd";
+        reg = <0x88d3000 0x1000>;
+        clocks = <&gcc GCC_PDM_XO4_CLK>,
+                 <&gcc GCC_PDM_AHB_CLK>;
+        clock-names = "pdm", "ahb";
+        pinctrl-0 = <&gp_mn_pin_active>;
+        pinctrl-names = "default";
+        assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+        assigned-clock-rates = <4800000>;
+        #clock-cells = <0>;
+    };

-- 
2.34.1

