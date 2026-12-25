Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164593;
	b=C8mHJhzjzVxHNYUQbisjsVGSzzcGJr+nzEZ0lP8tiwtt0N7V4XravkEQVyfmb6o/aEUv
	 JaF/byIEkTVwqCp7O+KEKxNhliZVhsul/ag/v1XEouZcp7zkvmTD+IYVejatIxMvgSyzR
	 OJzBnEe/0UG8PqdQRDbvlEtPQPIFpK+pUQQZOg+jwwoxcrFNRl0Jcspi68LyGzKR8ALZo
	 b67BT/nxMuDj+jcd58jiznGAREHFar6RKtl2/UkWZggNtXK+926tp3iusz37GkvBFN2EW
	 Y51fsaEeQA0K9Voa0wARprzlj6jrk1ueTJFAsqnISGBEIvMWUNgBmAwWg097GclGcIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164593;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wkA47v+hKVQDzeNZEaZS6J/NlDKbGYfOI7oj7aX5JW4=;
	b=s+1+kpzHs7IXVYkK5EYrtOMiJ3ONWyWNgWzZK3EP6OswtaLVA3TWT5DWTWCH7ZFdtU1F
	 im/Q/N7B7WKYZrUj8Dg2qRBDXymzHhXN2JdevXDdY97BOaiN3FAGArUXYC6Wt+G52lFno
	 fu7wyVG1b3HZQQz0DhK44MxvpohfK34/nHUNDX5RFgNLgy4AzC+Aaio96BOHyuBxF/W8J
	 CKt4mloTw+Q2W4cUsmRd9PotL1/LYxfdBvlaAIspmZ22mUCIXjmOOjyL4CVws/XIWKZzD
	 MzZ0VSnFkw2jOeV27I60eDQ7kOekO7XBrH/bSs1SKrFIj04YZyWvWSMs6X0g+lKZt+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EPaKrwB1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ks8F6Roi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D3D9606A32A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 02:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D3D9606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EPaKrwB1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ks8F6Roi
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0Qwa53254177
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 02:09:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wkA47v+hKVQDzeNZEaZS6J/NlDKbGYfOI7oj7aX5JW4=; b=EPaKrwB1vaXFzDq7
	CEp5E3kpnI7t8CFbCHV6sQ2qUrvBEwPgtH4xDP52vmBw66aAkAYNZqDlzhW6nuVO
	Hdxmk3Jzubr7h7fSJJXPSa1RJAXXJ649TJrCBVRRFenjxH7LptEimkafMY01RZ6Y
	EALffQRgtAuS4easQt9Ca2RNbV5HcT1N7XWHqnrw2z2rCfsoK0u7vRVFZe4nKBJr
	YaRFZ7gzFTgt9wBbBdYZOkqWquCC970gxIDuPY8doBL4delu7JZpyIlSm95aP5AN
	W3q1fhWx3Rt6yG78DDIdD4REEc3smFqU/vakICQtbcLLeZnilXCUNP5/Ah9UUSTa
	Dp/X2A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js278a1uw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 02:09:51 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso5967095eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 18:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798164590; x=1798769390; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wkA47v+hKVQDzeNZEaZS6J/NlDKbGYfOI7oj7aX5JW4=;
        b=ks8F6Roi0DlK6/GjFT80tOtAbGdAx+C5H9hHkenRoXrv0pR1ftkX+mf0E6L0pRbs6M
         ZDeMFHkIlDPzSaZNRP0p1PXH/1pCiIGBchAAS9n5RsHQdP21+RhiThOBl8d/R/Ne2EoH
         qEZZfJsoEdSqHwaghiBlBD1OtJbQlJzUUmCwaEyRFq2ZPcUOf/Ues2trsJ3n57v4Bz1Y
         yfKNZWlDFTf7vFe25Nln0BHqXlhEXwLa/7faXMnmh7WSm/IuJojltkmUriXm6R3osB2f
         f/HG2MNWSRUZVAA1eNmCWUXWSbGhQd1v/axIGgfz0RDQ9h4+crLBUpbHpYMFZIye46mP
         wrDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798164590; x=1798769390;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wkA47v+hKVQDzeNZEaZS6J/NlDKbGYfOI7oj7aX5JW4=;
        b=tgU29SJa8J3gPNdYdHU3fB94vj9lGvwX/Kr6hPIwWYpC2ddM0tv72wWpA2TXMfce9Y
         X7esSokvQYk3V6ugI/Ew54XUrRFyQ/OSMhenKiSNTwi8zqt46A1ui4dyKKuhAIFx3hpN
         TWRgV/inbGlEP5oZY2RT80VtqWDtb5QxFcClm6juDqTHjDg15T5vF44aa9gTWbUYHdUI
         zzGoSiKK49fq2Ck2Sk+nbhrBfHkEkJPGUZ0uUY9cOq4f06Wb9Jcuz6LjobcgaGN87iPs
         1MOHYmsyRM7nhS+EG3o9aEmXhGpgmeqo0xOptI15SfPRzaF/zB/e28I91J3G3K+/Op02
         7QIw==
X-Gm-Message-State: AB4q+uEVHzc6bbcrnKIUvNRznizJEvsWeu8UtMDjLguxl5eKUX7mD6lZ
	vVNqPJ6luEPCecI3LaibFRHgSxuZCPUGSGBVrvIcoW0wCtuGBu9P3C5yEY4ShPBlXJPE5seIL/f
	STXwFtivh0UFFF3EdrXqDZuPyY/xhTLJ0Gtwh0ACnSr+4B31ZpDV4Pi/42sjWnlPqJtAb
X-Gm-Gg: AZFdTZcJMGrBnapJw8OkJ0qLL4vXRI5klhQmaMoysCwa52oYk26NhWiUK9A4aWletbm
	3eFasBubQNlIc169Tf0PMYl6fiG91XB27f9sY5P4gMZwZmzHDAJuwpU/Ps/hDsqB7N9DD+tch5x
	Wg1v1AvUUUMc3DYbecF+vMMKQrIXxRBgSp9KQSqhYVc+x1Q+GGBGe2r5S+yOgM8oDqITt4VIrQd
	/k5dif2YTZKPORXYQPuu8SSFZ6aiivDui3kSXmrpYKnE+LYFiH963/Yz+AzcUwszRCumjsankfN
	y4gQBwjG0Vb9l+kpg8BddNJ5STr+IQwVgpMUEyfho6oc3x7GsxP2MmL1wYckR0ZBO23i/xd7bi6
	CU8sraCilvhjJ7FqdP4jSlwMNPQhR4PL4MygW8GFcWQk8mjgPkazQOeKZAY5/m8eDlkijZAuH4o
	hB0i+PiKflED/A25w=
X-Received: by 2002:a05:7300:6da4:b0:386:959c:11ac with SMTP id 5a478bee46e88-38b2787c0edmr13113994eec.6.1798164590318;
        Thu, 24 Dec 2026 18:09:50 -0800 (PST)
X-Received: by 2002:a05:7300:6da4:b0:386:959c:11ac with SMTP id 5a478bee46e88-38b2787c0edmr13113961eec.6.1798164589820;
        Thu, 24 Dec 2026 18:09:49 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm32218520eec.15.2026.12.24.18.09.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:09:49 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 10:09:39 +0800
Subject: [PATCH v5 1/2] Bluetooth: dt-bindings: add qcom,qca6595-bt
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
Message-Id: <20261225-qca6595-bt-support-v5-1-e46f548b0d61@oss.qualcomm.com>
References: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
In-Reply-To: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798164582; l=3295;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=cjBncan6Rmn8E3GQVIEHhE0aqy2Zm0TgGIIXzcQveO0=;
 b=7v/c3v78alwZ8fOv9tnof0cMe82kiN/Lg26FCkFOAtzwuRsqsqW7Xugp+ljAHRNBj1ELwEbYd
 HsCCh6tTVCdCxY06m1CZ3gLUx/suaiLtJl+Hiwz5vKLNCJkFo40Vj0x
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwOCBTYWx0ZWRfX/ViJ9StzEgOM
 JUfH3GWCyhh7Ats6UJ+4ycFlepGD/5Py4RLQMcckpf5GG4IMHqOxF88tLRiOfcQI1vSXckTA4pd
 StL9awO27JQcpn6dXRIjXfaYMF8sQitHuf4WY5nxhnc3QOkCG9w/SgstO9DzIOPF5p39SZBCdjM
 H3eyfaM3z37Ky19yOA7WzqXff6hvKQyfVItdix8EBtOZ3lHJUk2llhU72QWtkqYG2nxqvO5iS8K
 0gTOrnDEs+wWgpZEGmegnu+62wxKZ37oV1cQyKXypS7D1XwFZQgveE653Z7l4V5U44JGhNZYXTj
 +V0f6YgmJfD4VGdfwifryMZgnKYyICqxRLWyELGfv9lERul4LEa+GxtU7tC8HY0xdE+w2/CP59R
 5nNgVneMKKAI9i51pE4Jklt0b8QfJXLssO2VoB8kjKhyvMFPkooJPkcRTNiGat2BX7ityOyNFXH
 qx14MaOELjJC8mIN+OA==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2dd06f cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=Tc3qbz3iXjX6gwzfbYIA:9
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwOCBTYWx0ZWRfX1A95TiktKY3t
 andzcd7Z0KHZ8MuY+thSYWQ9T6T0gSk1isYJUt0SO5a4k6qtb/PUWU8qRcqV/d00LbkVxUKg6Q7
 G0LJu1PBkIcB9WOcvTeBakpMA/MUbTY=
X-Proofpoint-ORIG-GUID: xKs8p5Eq0Ovn0yY0qQ192qoeWtMtYOQC
X-Proofpoint-GUID: xKs8p5Eq0Ovn0yY0qQ192qoeWtMtYOQC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 suspectscore=0 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250008

Add device tree binding documentation for the Qualcomm QCA6595
(Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
controller in M.2 Key-E form factor. When the PCIe device
(0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver
automatically creates a serdev child node; no regulator supplies
or enable GPIOs are needed in the Device Tree.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
new file mode 100644
index 000000000000..67b0f247a7ab
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
@@ -0,0 +1,40 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/bluetooth/qcom,qca6595-bt.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm QCA6595 Bluetooth
+
+maintainers:
+  - Balakrishna Godavarthi <quic_bgodavar@quicinc.com>
+  - Rocky Liao <quic_rjliao@quicinc.com>
+
+description:
+  Qualcomm QCA6595 (Genoa) is a UART-based Bluetooth controller in M.2
+  Key-E form factor. Power sequencing is managed by the M.2 connector;
+  no regulator supplies or enable GPIOs are needed in the Device Tree.
+
+properties:
+  compatible:
+    enum:
+      - qcom,qca6595-bt
+
+required:
+  - compatible
+
+allOf:
+  - $ref: bluetooth-controller.yaml#
+  - $ref: qcom,bluetooth-common.yaml
+  - $ref: /schemas/serial/serial-peripheral-props.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    serial {
+        bluetooth {
+            compatible = "qcom,qca6595-bt";
+            max-speed = <3000000>;
+        };
+    };
---
 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
new file mode 100644
index 000000000000..67b0f247a7ab
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
@@ -0,0 +1,40 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/bluetooth/qcom,qca6595-bt.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm QCA6595 Bluetooth
+
+maintainers:
+  - Balakrishna Godavarthi <quic_bgodavar@quicinc.com>
+  - Rocky Liao <quic_rjliao@quicinc.com>
+
+description:
+  Qualcomm QCA6595 (Genoa) is a UART-based Bluetooth controller in M.2
+  Key-E form factor. Power sequencing is managed by the M.2 connector;
+  no regulator supplies or enable GPIOs are needed in the Device Tree.
+
+properties:
+  compatible:
+    enum:
+      - qcom,qca6595-bt
+
+required:
+  - compatible
+
+allOf:
+  - $ref: bluetooth-controller.yaml#
+  - $ref: qcom,bluetooth-common.yaml
+  - $ref: /schemas/serial/serial-peripheral-props.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    serial {
+        bluetooth {
+            compatible = "qcom,qca6595-bt";
+            max-speed = <3000000>;
+        };
+    };

-- 
2.43.0

