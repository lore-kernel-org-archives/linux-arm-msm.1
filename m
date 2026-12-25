Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798211793;
	b=s4ULgH+q3zncz1cvhvTGb5/KHMr7YqC9v4B/WUaxAa4aPxOH/c/A/pl2r8WOyGR7IqX7
	 8awYE9yftoQeaG8aK0px6myakkU9rjuqvoDk/yrF2QAEXKJS/gBKCsV0mBogW+XLRv59R
	 Rp6dfxEZir3BWpBsKbu1CwN7YQjVvmG2+kCmA6IJHrAM8TPiE4xQTbzNfcTbqurjGgeT7
	 UahRoZ3rTz+JwWp6jrYA0dWM4e2E6D8zI88II4K2l7Nmc5U7xWAqW+bHKVLibr44s7TSn
	 Gvfouo1SYqdkAfgcxSpXKymaxQdPzs2js1GWRhimdg+kuuoYMDvshvgmzWkwPGou46w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Oh9NiDFZnO5d9rf7JyPcpcczoM1YZ2XZZDpmj1i7Ilk=;
	b=mmCVM1yILRTOujW1+APnZ5I2hUX1QgDXEsyNoaUrpBJwEps7+zTYpSQY9io9XvSCFTYo
	 aWKVHfxiOHBLrIb/xkWWi8AS0AuwiufeHWqtK6is+tkfvyfAIutnzzEB0wuJ+SOPWYsH2
	 PBvn7IZGkdWj5TdRhRiC71lnuKMqPaIRk6BdqE/kf/RaII+U9Jof0ylReJaJz/G5jG6sS
	 HS4FG/TJYX5MYiLK96xt+aobWHVkXtTEzu/H6f1PxfjW7wv9mTY1UrXQBCZ1YJVT8Axp/
	 1tH5Klm+0vKTGFn0Ys8mapychJrn5D+8ePUlRpHvW8WkX/SKt6Nc4T3zXBfJYS1Ggtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iyVhf909;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="G3/e7oh+";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E09C2606A333
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E09C2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iyVhf909;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G3/e7oh+
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCB1kc2535673
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:16:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Oh9NiDFZnO5d9rf7JyPcpcczoM1YZ2XZZDpmj1i7Ilk=; b=iyVhf909Kvo2LsfE
	NwIG8NNSfyGN5+fqsMiR0r4R78QGpAgKd9Kd9Byua10EFEui9eQKwe7emMBdI8lE
	IoICBMBbKBRizbkt+IW+Zodelmt3iOP2ZmTIwkmxAL2vMfQCojLouRM/owgTbIzS
	lVDPey5py6ubPdEbLQ9hpjRBWNRTtXm5M+ZXb2nAwpfN06jUnRvkXICcadXOBPV6
	98CXz7IjNyNa91taSsUyVk51QRujHDar4BBLcwIUXYx5YpV1JAnzjNLy9YjC0S7K
	IJxRFYR0UXrpK6ZXfDoz6S9XPx8vUkNHxbi5g/l4mRNdfiVNrns8Qe3IfBYJ2ZVQ
	DjO+uQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992t6xm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:16:32 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso5141669eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 07:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798211792; x=1798816592; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oh9NiDFZnO5d9rf7JyPcpcczoM1YZ2XZZDpmj1i7Ilk=;
        b=G3/e7oh+xI5lI+VX7IR2cI77Z6QngHq5JluSuo8SU8WExSCJU7YAgP+isGF64ccU4i
         Mf50xweWga9BGZ2p10YdLVNXJ0/+YDpKFNnufPNsDmNhAoUKAQF3IuDs+Mm3iDOCI/kx
         Syd0hYvPgMbRUNaSSmUUrNVwkzijANcgyzMcdvZGhXMOFJ0deX8bJ3ikIrR3//tFBBK7
         S7uUPYsN1OQbmXey6WD3GtVYdIPubM/B26FHfU5yiiuAHQcg9Q9eRuw/8xTFIq9p7UE+
         V5FGJr2YHMNLc3lAlepGVK8vsbM/SJA/GTFPgraLl1olHNciNfjolkRl8NYvgPKKpFRX
         2A7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798211792; x=1798816592;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oh9NiDFZnO5d9rf7JyPcpcczoM1YZ2XZZDpmj1i7Ilk=;
        b=KqrV/mUxS/u74qtA534YnKmz87ZisCNJrZF7nlgrOwgpRESqGBE4MkrRoJKaRYteTW
         S9Ga3HbrR6AAPZrSBalx9W9NvEhhLTFfQqH5UFr+TmcgKEMfSaZwkRXNtxDOVkh+jYd0
         46eFLkLSQ50eiINR38x3Q9xb+CEa+jra/ThKrnLaoEixN9LrYhoSDIkEHqL+K5G9v3Po
         MXuvBEnrvUZoCzQ/fAv+MrF1LAeS40jqMy/lTWoh2FZlsqfLBARECFrKV8kikWoQWiWw
         ceBhIsPxbfUgqQjFyClDxJ232R8DWQmunBZ6zWf+ErRNJd6GNqDjjTpd4L+dlAk2pXeo
         2qmA==
X-Gm-Message-State: AB4q+uHRryRNAHkcelHztFcjL2CpjQSbZyliV98MelAWduDqeMiUvzXj
	IPvRKcj8GRWGmCP3eDV44/qHzQ+gJlx8jjig7f8hGlSMyiQJE+qQXssrChQfJemY2UjNYahhtqG
	qG4OPJKhZuz7fxgG1MTs9G1DSAmYlQvf0TVrAcedWUvBWndU833iUtXRY9BKhaTdxJuoO
X-Gm-Gg: AZFdTZfwdlorX67wwSdoRZbecFbW6Rsg1IPgFYH4p4bo5VvUDvIVup+sWqqkeP0uoxl
	lPRfEu3R6gg7Oh/P2fOywDJ/J80lEo6LIaFl1IzOVfB9nKjGXzU6cElUTxKo26TCLZXN9Bt6oYF
	0h4DLCWm/GwrPE0xD5kIUZPllihj0ffZa602SsfeFWF8q7JOzybHTLQdQ3ZBSsvmVwkVClrWhsz
	D/3BLaSTV2bvOgWTO4rFBqDJ28tDjIv8XP7mik2Af0h5Cw3yvSjXUV9Evx9IzDdpynjqcsAr/HG
	8zjvmdNV+CBvMRuywY0YEP9gA55vZ5bppIOPXjTaYm2cTG62hmW//tfheuvlbM7RHUy6fCQH1MD
	1J5lGYwYS1s9GuEayX0TxJm9pBfi7UnMes1Ryl03yldiEvbOxjcUgXhA1gRWIopFlUC8zoCwIvH
	RtAig1Q5c4Lht8WfM=
X-Received: by 2002:a05:7300:546:b0:369:d8e1:7bb6 with SMTP id 5a478bee46e88-38b2795e9admr15271896eec.25.1798211791494;
        Fri, 25 Dec 2026 07:16:31 -0800 (PST)
X-Received: by 2002:a05:7300:546:b0:369:d8e1:7bb6 with SMTP id 5a478bee46e88-38b2795e9admr15271861eec.25.1798211790977;
        Fri, 25 Dec 2026 07:16:30 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm28674378eec.29.2026.12.25.07.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:16:30 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 23:16:20 +0800
Subject: [PATCH v6 1/2] Bluetooth: dt-bindings: add qcom,qca6595-bt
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
Message-Id: <20261225-qca6595-bt-support-v6-1-873611105267@oss.qualcomm.com>
References: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
In-Reply-To: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798211783; l=1988;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=oXZvcFiNe3gkuXzMeiuTzQHtRQqgBCRMg8Js8qneHME=;
 b=gqZyeszBML8mYjhu1+B8b71UKSMAdxw7wPrewiwUlA4+wjSWKKp/mT437Pp3c2XMt//btbwMB
 AyrORTW3FsWDrmijCL34rfIBCR7x3KNEmANrxsHzc/BHS+UVWZ7n5Ky
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-ORIG-GUID: nwG2P1nD1XMG4vMpzA9JcpQ5reWM9mwP
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2e88d0 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=GJwfwH6uDBmCNSumD5EA:9
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX3ogLlfuTR0qA
 joZJ+9jb3k9KFulgGAPaflWmBI63GqsPrF/Cpu/+0WsIv4OCtHFTEkSLhS/yWlqUGx3Nhsa3GFA
 S6TKfLpOTaZN8ouEZxWNxwR4Jd+L0jc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX59WlOVgRKm1t
 S0mUWCCoeclcL1mfQkgV/26TqteuvoNGMxPIPDxG2jTUuyXgr2EG35BnKbvi6gAXJOGzzV15iH4
 WQtVQFsyp1nxRS27rU2FyTOFt/3yzZbXdTDM+WlBISQn7rYK+YMAdMyEreSa2F50y/UDkRDuMZI
 VoqpUzsC+AvJlAPjEEsTsI3jfDpb1X/wkbrgiTdVUJSIfKaVfJ/yFG4sgerg2/M5Y8Zp2pXP0/P
 MXezttMXaLC9NwcMF/NbZnwnu1JrWclAE+qOEaylNzGUxk079MrMylvlzKRcd2N4FQNnu45lCtJ
 qgZw/iwixLZy5KzdYJBCG6QX42b/PBRZZzqVcaZel3IAMR2wfNFkaAB9tCL1dm7ySjDKQjIz3Og
 TfdroRfcFN0f50ad9IWfaxbZ7TPkFoNjC47kAzJFwfSkn2MAr9vUvxt5+1Z05QT3Zvqt10uUHHG
 T2+txIavnh+nqj+hLQg==
X-Proofpoint-GUID: nwG2P1nD1XMG4vMpzA9JcpQ5reWM9mwP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250060

Add device tree binding documentation for the Qualcomm QCA6595
(Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
controller in M.2 Key-E form factor. When the PCIe device
(0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver
automatically creates a serdev child node; no regulator supplies
or enable GPIOs are needed in the Device Tree.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
new file mode 100644
index 000000000000..c301afa7f0d8
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
@@ -0,0 +1,41 @@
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
+  Key-E form factor. The module draws power from the M.2 Key-E connector
+  and contains all necessary voltage regulators on-board, requiring no
+  regulator supplies or enable GPIOs in the Device Tree.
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

