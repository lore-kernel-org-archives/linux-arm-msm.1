Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960050;
	b=Z8QOw1s5g/WYkQCVyrKBHJhnCOr9jEEbd2ybmEScJ3YqFgHB86XuIfEnuDIPmjYfKfwT
	 rsOWCNK7MXx2EvTEsN93/3IzF8zo2FMXwdKf1coo+WCrzW4AAEgb8PCsg1LnaGraKDV1e
	 2CVhoZ0Xe+n9V2Qn8Mt9XHVw/072t1MoL9t2HwOKMbStrnePmI4pnqisMrQ0QxKQB2K0H
	 ifZS5JEerx+Fo8XEWPPb+378lYnr+U3vIkNg6HcxlUAC8LVbwaNvaAKslxDjworqWfSZo
	 F56UhFEi1YF82f3mheowvjvD9XyI6yWOm7QCFSi3Mw8GbOCp3yP/XE7ldIMQZWUOEjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960050;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P/K2W/Ywz4l40sv51f7YIZWcCfTzkBO+VzhyhOeqm7g=;
	b=ehGq6jFYELIb4v9Br/WgGFn+J0B3nZICNgNgmMl064Vh9IvBjqrDxLPvA8dRICIFUm63
	 0Lz1yXcEOwGz4onvmKQEpsbquwa0QV1v3zDwVcR/jmjOrPw99NM5i2IzAI3H2bxtzHqKv
	 TLRgbcI5DiQGypHNw1wpwWOUMycXdpW60QNZpp0V9c7RFDWnheOeBDY1Q7XoybUzuYWcI
	 z+ve2wVeaLJeT5BAK1OixQDd0asxAPSJn49ZgqrKpYQ5yJXlqn2A+VeMTmAgDQvaGbrz8
	 Os2EnLEj7gPlJ+vygH0W/uXTurxyxu4tbP2Xlp8cMZwbbmufg6Gzt0HfMT2jvKzv8yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e66k0HEL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aG65QfHP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7055606A33B
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 17:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7055606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e66k0HEL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aG65QfHP
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH56d51671587
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 17:20:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P/K2W/Ywz4l40sv51f7YIZWcCfTzkBO+VzhyhOeqm7g=; b=e66k0HELJWzVTNhK
	rB1j0ktzGrQRDsDW6YVf2sWKf9Kzp+XjysDr7eks1cwX1bFaxK5AIL2OnbJ1h4Fu
	bsp1paFa+eDtmtgjsuD++tRHtKFERGgv95yXACbSHOm+uDJ+nyRu4YXi/PA885ky
	S2FzPAPfTRuV61aHkvpjeSFbV43dJAtf1RLcV10ovpN2hJKvPkMTzO+A7fSlZE+a
	i88iLPSVbFjGYympUDn1MGkiQDCofdcGYV5cRLIcUwdJm5Jaj0r2FzxzJrs6YBqN
	pGWeScWi5Vug8CGg4roILCeUgs9bDENXVi0ZGRTDmBOMf8lQvp0fVnRAmgBTbAAF
	zaE8Tg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5takfp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 17:20:48 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9b67a813aso1119416a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 09:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960048; x=1798564848; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/K2W/Ywz4l40sv51f7YIZWcCfTzkBO+VzhyhOeqm7g=;
        b=aG65QfHPRSV9SVwOcBWSbKsRNJg5fH4RTtldbccZ+A2igHMowT6YYLnoScWXp1TyAv
         t6uS2K0NT19dw+ljxUkpt6/L50+hgV7DpFOCPDoQ+7tMteE9G7LXfaMcEeHVMY4/Ebj5
         iJ5CXj+1b6z0PVfz7WooWiSsxgdap6KMGDJuSy/b0+uxhSTUUI4lHTO4WIjziHNAyDEW
         VLLpoLxdzDKmpgm8oKM3h5g6A80RHHlefLgYLPubR5rQ4d84Rp3zF5mqvhRWYLRxG78i
         sMnIcblH/a/GIEOthhwgv83jRYyAA26oXXH+PW4MNtSYA55NDGEm/LheV35V8Npo2qiX
         sL9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960048; x=1798564848;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P/K2W/Ywz4l40sv51f7YIZWcCfTzkBO+VzhyhOeqm7g=;
        b=pbgqAsGzX67ZZrTNpM0zee6TJXRGba0TvkkLTZPnlh5waOduuE0sZub3PevtkfrGa9
         n4Rt8enR5+Qib9IQ4tzuvRVNb/Ne1JeCamJvVGsQjBgJhudfQs3RSBLS6IMUJ1seRcHh
         vtcMfytTFuIkjOk50ycWODieTi4hYYvkFUCcuM2cteAPs9zWwqC9/DEy8TzVHeeI/KuZ
         47xKB30Yoy50JUZVUsWqId9FCNOTYkq+7wGlfrjwXKhgoHUMka3X9ZICuk5m3ulonTD/
         9LYTTy7HS3SJOlklBlnNo1UWqlycHrzem/Dz9/xepGapwXiHH4eseDc9nzMKA05pb9Tu
         xbmg==
X-Forwarded-Encrypted: i=1; AL+hErEe0jHytfOildEa+w2I27h8OU6ey5c6phgrLfz7sOScrxBz6A+RakmBnt6cRiNDipHcyWt7DVzY/anIvBNP@vger.kernel.org
X-Gm-Message-State: AB4q+uFY0izGfxo9vYMtvejJ1tyqUe2HLLuZ9Ub+Wa98535rRzUs/721
	4KBtsmzluG7HFcb6kUaS+6OjveTdUS9Uwy4ltqIvfOVsDBABycL45VIhnN6ALMRUZFV56AAJ3Rv
	mLZ1tppRIAzHPobVJIFbVDCeYhvJ8GoQ9jYAClozq+lqd88WEV/3fAvkQK4EMvuf8z7NU
X-Gm-Gg: AZFdTZc0CFcPqisE44tztQtCElu5WVo43+23uTtt5kV3KHNsRFQlQ+zUQHRk58Etp58
	61UbJ8dPk0QgVq1Xxw4KlzXuaK69Elw4kYzBm5+fszyLC1ZmnYpmQDjj9DJevozTQQM0hWeWHvW
	MtRdURnuiljOoU26Tdlc7f4rREgC1Nu1O5L3h+r0ZGlGN7Nv61TjJIENSa5bU3L8xbuGlqZQ0Tg
	EpSfF8EN/qaRurWsh89cDcsSh3H4pdWcv2YuArta6UxeYe07wmTm9PkMQ+1E+jHbWQ3SXZaGIZK
	UDLNpEin4/0DhzLWHXA23mwJ7KBrGY+GFWAKAXtuTjIK8nJ4VaMqICg6VtWcdHAuy6XoEETYFJf
	ODToi7KbKadBT2RWW7UbFCypeeRF/MsjQdKIwqXryngd+C0r0zATTweLsX89PTJg6wKlTtCQ7HH
	PFZG4CoIR3WEAfng==
X-Received: by 2002:a17:90a:9513:b0:3bb:7fcd:ba59 with SMTP id 98e67ed59e1d1-3bbbaf8fd45mr1892466a91.6.1797960047427;
        Tue, 22 Dec 2026 09:20:47 -0800 (PST)
X-Received: by 2002:a17:90a:9513:b0:3bb:7fcd:ba59 with SMTP id 98e67ed59e1d1-3bbbaf8fd45mr1892440a91.6.1797960046907;
        Tue, 22 Dec 2026 09:20:46 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.20.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:20:46 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:47 +0530
Subject: [PATCH RFC net-next v2 01/11] dt-bindings: net: pcs: describe
 Qualcomm XPCS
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
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-1-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=2405;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=Y/cDPmI4wnef6HlE3HqYYbK49FjDsIUz5jxzowN+cuk=;
 b=YkqcwPg0NuEbNK8y1KhBwaRs3zg6ufRdbJhLK6K7S7AnS7II+RNkD7v569OhsFZVQJJpcpU8X
 ToTQNYRt1vGA8yl0Wo1/MhraWcp9TPqYKh0VDBKGZEn8TLTFRsuFkxm
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2ab170 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=S20prIfZlSYRO2Q4JxwA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: tuN_BBy2Oy4Uj_cRUgwilDHdyTawXuz0
X-Proofpoint-ORIG-GUID: tuN_BBy2Oy4Uj_cRUgwilDHdyTawXuz0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MSBTYWx0ZWRfX2sBgtEzLCznA
 ufP/RNJ5et9IQZNANeI9Q6lR/ZrFheKI3U8F3K9W5vNqAhQ6gr2+IUlnD8GWGwiSt+njecaQqGh
 lFAgqPlmWdjooPCh0mgVONsS5ci1QmU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MSBTYWx0ZWRfXww3uDOvM359d
 L4ht3ETB7trNDAdXYbSQg8CZ2obGjy2gSb8wQboighmPVp8E60jekEsuWxN4asGHZCF8SfLabF1
 VXNDBvUaYuwZfazsfyf1wV2CvfZAryOpZ4KMQvEmIy3KTnCElzfP00aOdEbjuNULKwqlFirLjw+
 Jafp096s/Khh9LEBbftmgtSJT0SkO6lALba4gmId6Qsp1zDiK2aRRB7PnEXH+d5otdVDfudH+8Y
 rDjrL4ZQBxlN26+2hdtHaxKxj6+tfXeCBDQY275H8+ZZdEKf3SwWj9QEe0wUnk9xLi5mFGJLfe9
 wyylHL5jA8UjxisNxaccCsBukAwejV3oYUDWAm3ULsibqKQ1UjM5hoqjXerxDpPmYSYb4Ws86+M
 fhD8VIDXsk9ryV3Zz4B/XmHe6Jh4NA6rTu1u3pCrIfjmEbRecROYDi+nHvd8yeZ11FifdTZ4h4x
 v3o7ZUZ1TE1h9yv0FJQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220051

Describe the Qualcomm DesignWare XPCS register aperture, its
register-interface clock and the optional EEE clock. Nord is the first
supported SoC integration.

This binding is derived from rockchip,rk3568-xpcs.yaml, with one notable
difference: the SerDes is owned by the MAC rather than the Qualcomm
XPCS.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../bindings/net/pcs/qcom,nord-dw-xpcs.yaml        | 65 ++++++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/pcs/qcom,nord-dw-xpcs.yaml b/Documentation/devicetree/bindings/net/pcs/qcom,nord-dw-xpcs.yaml
new file mode 100644
index 000000000000..4d19efa2ae40
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/pcs/qcom,nord-dw-xpcs.yaml
@@ -0,0 +1,65 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/pcs/qcom,nord-dw-xpcs.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm DesignWare Ethernet PCS
+
+maintainers:
+  - Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
+
+description:
+  Qualcomm SoCs implement a Synopsys DesignWare XPCS with separate memory
+  windows for the IEEE Clause 45 PCS registers and the vendor PCS and MII
+  registers. Each 16-bit register occupies a 32-bit word. The PMA is provided
+  by an external SerDes.
+
+properties:
+  compatible:
+    const: qcom,nord-dw-xpcs
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    minItems: 1
+    items:
+      - description: Register interface clock
+      - description: Optional XPCS EEE clock
+
+  clock-names:
+    minItems: 1
+    items:
+      - const: csr
+      - const: eee
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - power-domains
+
+additionalProperties: false
+
+examples:
+  - |
+    ethernet-pcs@1a14000 {
+      compatible = "qcom,nord-dw-xpcs";
+      reg = <0x01a14000 0x5100>;
+      clocks = <&csr_clk>, <&eee_clk>;
+      clock-names = "csr", "eee";
+      power-domains = <&power_controller 0>;
+    };
+  - |
+    ethernet-pcs@1a94000 {
+      compatible = "qcom,nord-dw-xpcs";
+      reg = <0x01a94000 0x5100>;
+      clocks = <&csr_clk>;
+      clock-names = "csr";
+      power-domains = <&power_controller 0>;
+    };

-- 
2.34.1

