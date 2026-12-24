Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100196;
	b=DhawaupZIa9GfC16mkkohJpfRdIsyjn3iXdH1qwQwlUSPLhH64IOF2SoPoRlFuYURfNJ
	 J51S6Av8lsC2lQJdkGTQ1rc928yiXW+Tk6s8Q3ypfh+UKgPmb1uEbvCdtz6B5E6tPqXAS
	 l7TI7OML6eKM3yquMxArNBkXXs8zGPyuvOmXhj/zw/WplHkSE2UkElpUSJu8wfABPiIKw
	 Vqx8D5rBYfkIVjXCR4hRY0fM4E8nR1vTT2DsAlUgw8Vw8GK9ms336kU2VrqCa8BSaBypV
	 8eSJ5TyJ4vIiYF8oUhcHycY67W60QlK8dCARUNmTy+N7t7alOKIM0bZ1XInle0YYptA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
	b=HdqaI9GuFiHOSdF4QkXAgSd1mxpXJcto+jTeIeAkSaxaa3cErNy3ZlUJRr6gi0m7Grri
	 JnUEEEtQWuay6GNW5Ac8mjO5K/IRpJs2AcVB1uHjwZ8qnhvQPcc8SyC9vC05Wddd1nE3S
	 0eOgUVRkuGOySCYxVkHlEal3owmIBJyIam8IOi68mljyr58GOywOJbIWDROZ76dXAvUzt
	 uzlFVfQK3aWkTRl1HcYI2fkHW6grTqwE2Jwp1HDeMe0a7AUtxlf2+fV1Xuh/gq4NfIUhJ
	 dTEuSwc8yWOsQHTFL2ssgP6hPaKleJ40+0dMmKEyN03/UQSzJ644B2uw2TJgPS135NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="aV/11yOA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BU6OT0KC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE41606A337
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE41606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aV/11yOA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BU6OT0KC
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SXeJ2278911
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:16:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=; b=aV/11yOALGPbphrl
	mS6q/jGJtGmTfnIzd4RIYjOtEB8nFQ8GG9V1SMolJ6Exy8kzN03l465G9SSOtVNb
	Xd22msk5+o487BNwEppdqzpv5BGX2jZf1btvbz/8Ni3GaAl9TMjJF+Tl0/0ecRlV
	VtrZN/24GvYXzSkSVUS2d4Q7lytVFQe15H8s2OXGSAjyDmhCgmZmUZiqXijidLl/
	uGnRt2KmRhwWoZfuvn0Bdop3p5Z1AvGhz2AbPEIduxglg1a4RRtG4zohZxZ20baC
	NgWrwZs507YnFRD2Vu/eH4UXdeX67MeLKZuqnvnAtFoEloD3pWjlhZQYdGJPEWHN
	2zIouw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw71n69-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:16:35 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so3697909eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 00:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798100194; x=1798704994; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
        b=BU6OT0KCf2NI205DMmtgOfR5HCpInL8GyMw9odML3CW54p6aDUR6iFbtNE/UzNXeYS
         maNWs4WBIl7xCqAYnolTX4Hzgj4J36WYB9maO3OAFw0GfoPU/J3oE6sPygeiT7RwwxCl
         y37PX4idx7d10rNk4RCrWJTac2Ez2p2auzGWhXe4/A+b3WqANKHFf7CAgzmY8qjZGPkS
         YMK/5oGl/GF9ot/bxxwdN3DXipZt8XKLi/6FfPV8xX4aKMZpCcUiRoirIG57H6KBdAtN
         6XXO8gr5eP3M2xgataNQPQyjCJzNXAyopUULNtDtw5QuIw5pkQlSBrLcrbhYlSOcRusk
         SJWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100194; x=1798704994;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
        b=xHhnVnVlIil6+pGndKJpPDyqzfEnl7KfPyDh9YbDBFDZ9yfswh4EUIQ/P/1qGDwbm2
         iNFjiOrG7CEaFxb4OtwTem0QeX+tRnFNoB6dr5UVvDV/z3y76J9Un5OGndzgCLt+VpvA
         tWniGi5bsUxYsOhINKdVOm5h+OV7FFwaU6uUJsqOkoiIb+q8d8gZVRdKPY/oDudBqcj+
         TnJTpFmOLS1lEkCB1ypQdP2JF/3OPfhTKM8jKhJSLQPlk02RGYRlGawNLGXSDZuWnNvc
         n358mS3euDMThoTzMj1L6alfYVm8ZzFg2sYhUmUIGZEosgUiXn3/AuenAFU9Ti8nonC7
         a1/A==
X-Gm-Message-State: AB4q+uEfBpr8jmS2vGgF9AYkJk1FST8OyzVoMIEy0LhRKZApX1J89wat
	Fe2sp0Kh8opJGmoIkYN0QlpguT/jnydXiadzQkU5l/1NaJt8IHcqSadf5vdchYNobxBWHnAsEo+
	PFAXB57Ji3lQ0nXVBGcFXgO8dsomlqG80ceZB9XFR5CoKd9fk6IAaWJ2opSILHQ2TR672
X-Gm-Gg: AZFdTZckwF5YjCEQ6zOKc99uYco8ao3XiE+zIt7nfHbo8nIRhsBKGoiGGr27PznN29I
	JtVhEpgpRmr21AogsI/vUfA6qJUb+KKkwRMfUM5wB8sV8TGKH3CVjxbTrz/czTKwyw3MvnbcoSW
	jhbsvB/XODcrWHhn9mqNP+pFOky6fhQcoXJBH1w2voIydDKbIE61qhr/LMJfnVSW3MwkMCTfSRZ
	bmYE9CikOeWLZVF9Ik36ElC8oZtBFuLJI8OwIajzaCeXJfr1R+0PKooE5yCLl9uSdOj1CZ7kgq0
	R3kHS6F0Hm7hGxKC0OH3dkk9YoIGD/iEqhPCJZnU5uUEM8YPcHZZvqw5VyyYiiLGXnLuywR81Ir
	/Zxu32chchPcuwDeuFPuOCsfeqPc9WQFaz4bTdr0Mp5VgYx0xn1vjuKf4YvbRJNWJWHab7k7DuH
	94Xo1h2CovQkH0V8A=
X-Received: by 2002:a05:7301:9f04:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-38b1822f399mr11302774eec.8.1798100194196;
        Thu, 24 Dec 2026 00:16:34 -0800 (PST)
X-Received: by 2002:a05:7301:9f04:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-38b1822f399mr11302734eec.8.1798100193559;
        Thu, 24 Dec 2026 00:16:33 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm60862913eec.24.2026.12.24.00.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:16:33 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 16:16:24 +0800
Subject: [PATCH v3 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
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
Message-Id: <20261224-qca6595-bt-support-v3-1-49834b21deec@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com>
In-Reply-To: <20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com>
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
X-Proofpoint-GUID: g30anzw-3xWBdv8KnLvHKRpLFXSg8-6S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX3ULqa9pRwf9v
 gEz/y0NvAscyHNh5cu4Bq41dIpCMiDP/NgoTbI9F8GqBWdhT+Rd+1Dj22MBGe5OpZCGzqpelKj5
 dgmVLcuoAwEYw8JodBcKz6HwmYKRlYK7yGFTnTrb6ICVVhdkpMWRBA72XwtVYaTyKLukDRoZ3b7
 L9okD2ecAaMl7imArOU3P+Neft94ewqDIgo5cP6RF5kSCc2ARAZxh2E0Q32sbEWIxpjyLTcD5FF
 LSf/SJhm/OZSrbkSHzxbnFLIgo1WpFPyUaUpJwW+WZ/iJPb4ykWM6S/IMyq8bZLT/BaFCRD6saX
 fe9LFKJjG4lUF4VxOgdxJlXwDRsU8Jk73bxjNldT7MiiyEAiIF5dsk9gdQrPTfr2qr3ZQESLkA/
 WYSvNy/c280giOBZgAyF6m45sfDPBGBvR//rti5uL6tknANIJhqPGr/jR1nxT10GUjZ+skphx4r
 nj/BObvuO7aGu0c7+Rg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX8b5pBaE3gSz4
 /gU6TfZv4A5npDUdVa6T6uo8Di3Aa1z2+EVVYz6V+c1bXr5P+lwAAFnJS8evFRFcKfAyRpO8Ge5
 0FzpXUBSg46K6M+SC/mvsWHkvgyCj2M=
X-Proofpoint-ORIG-GUID: g30anzw-3xWBdv8KnLvHKRpLFXSg8-6S
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2cd4e3 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=GJwfwH6uDBmCNSumD5EA:9
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240032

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
index 000000000000..ee06a53ea26e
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
+            firmware-name = "gnnv20.bin";
+        };
+    };

-- 
2.43.0

