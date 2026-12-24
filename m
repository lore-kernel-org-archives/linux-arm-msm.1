Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097853;
	b=Do76vSOp/OowsAUv810hhkbnpXMN9Nb0Or7o0O+tY8PFQYdyHnb8a5upFZE5Af5TvJP6
	 l6xcLbRgYjcL89MoVNDJFfipvjH75Aw5wgsRt8DPvUxqxnJUx0l+LsVKOGm46Zbaln6k5
	 bCME+s/WD1nHPvxPCX1XXYaco2S899ohN6x56aCPUSMe8TrhhxdkCWRAaRSVara/jnFc1
	 YoPRED3dnIbFf+df/opC8QpjNWOdL9oXMIxdtzW/F0Aa/Ng/T+tjPfOgwXjDhhPrCMytx
	 /vs1G10uDWrmtmrIVvbyGVU5AR2A0RcVbwf+7gnrQGTzzSMinjXPI73K49CxYA6jUWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
	b=n4f3z+CE+fIHrUrrvE/3zfX4dVdSYcIdwBkNB73ZJ+jeh7uzeSq2qRP3feoSmPlpCIf4
	 BK9ZXza6YzATjI0Uy3jUYDLsCNwekoAGvzm4yAkOGf0Ilc2zzwZ7FzhKr9kn4BA9wlQuA
	 jJwK7WCufVqoFDDrhMaEtQX+JNL+fKeSSnNgnZrGBSUxsqItsHFSbb2r+KFqZeTF9VY0x
	 6jvFv4zn5j4NGjW7/UKmtaRSFS/j0fB/azFUnx39Vbe44yp+Q8CUktEqEGbserGcApqYi
	 zQZkN03UOpCN4+nVfXRft+uyKZ8kbqFiqbJCA+IPjkMQck9ACBnVIvlSowPhFg54vBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Or89KMWl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pi5oJAGT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C29606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6C29606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Or89KMWl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pi5oJAGT
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5Sh0J1470899
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:37:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=; b=Or89KMWlqd7Bltlr
	cyrh0iz+zlQQMQ22n6/YUFG+VQwk6Nm6n0dkgW/TIRRry7Qdds9g5PpyJPkOQosX
	vMouaRO3eT9DebNxRQALoBgDVJBnVIaxqyrVndXLUcJFl8gWBihwAZoqiahD8I3M
	hU/MTJKiq+/CyM7YRoJu0KQmkcEBMzjUBViVeM4gLaazzblMzsrl4YOWfn8/PVK6
	AxzCsRulyDt26OQx7cf/QnIpBnQ19cGXgSde4aSoonOx/HMqtdiWUFRV8OhrHqUD
	hwx3UvztltjhgAQc/FgP9yJF2BLDVY+DXJp/u6atoplmR1UAsIoh6HPqiH4D4bJ3
	Rr16qA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpd95a6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:37:32 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso3220204b3a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 23:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798097851; x=1798702651; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
        b=Pi5oJAGThkQUC0IwbZXFrMiBk3pAytJo8qrMF+BQFY1MHkhKwFXZkxG7ll5fW0DI9R
         aND1dkjECLrsO4pWUG/AOFjUTHX7H4d3ht0EVm0+SQ9tWW5CSsZ7Uu2j5J79rwV0xy5U
         YOgnzOK6s339kSUATotNlEFOisVbYTp7hlOMsG9VOPCWdjpbzPDTwMsQSNNUZ4b95k4e
         U81X0/LyQ2Io6LlXTOiyFx/NMFZ/p4fc1HHxZrbB7XY2dpg0MvjQOOyva9ddtlvFuu1t
         71QOLjN7SFKxQKf+7EF2ylCXNxBooE01D+pXT8WrP+cOjQp6XGTmMiQrASTIqkoeWJLi
         3/Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097851; x=1798702651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
        b=U/njrDw0MK31MJfoH7D30vV+QWg/xI5n6kQggW14tojT4fhMhMGqs5MpmrthUZ48bQ
         /h5SDQGnsLlQ8UnZwUMlSx+7C5agR9G5HyWzOUsMCuRDPoDV9Sp0hiQXkk7bQBz3EotS
         Jf9VA7kOb8r12/2r4+Gkn5sBQeClB0B21eRytYUfXB3CJOfBGiItZ5COKFeBDjp//aSG
         X8Cbnp1xKAZZSigFAvfefqCwJYMwBw3Mri2WAJ6JgdTPWCn7zfzSMSb+Dyti0HKD4NLx
         O6vc9uH37YvvRcwCzPuX8wnFz48aMZV3TpxqArp4NISD6a+URLm3KgFnBfeaDkdUPNzh
         V0mw==
X-Gm-Message-State: AB4q+uGhBqVqfSHxMqmpksdwq9RCryNhQl5aH2MsZXFeeZSuPSoZKS7u
	z5dMPe9+9vkg57pukudsLeBGzXEfrldzew+hQ59OQ0zn93dBqD6xo5BY+Bd6+cneMAyLPb7Cxlo
	ExVXb1B6iGj7LRVeERRpvq+KeZWe7qNgFkqwc6xuGXXBS5x/uyVlPS34Mf3+EJ0aGACC6wW+AE4
	Kg
X-Gm-Gg: AZFdTZdIphBP9sYKqWu1v2LYoOloGzrJVQ7VGvUnN+z94QE1QuNdLCDd1DlyO9w+54k
	3cpb5mFLu2EajCRrbIp9ghILvOOaL9gsoiF1A+DLOG7pZPkf5Tls0PSEVCIpYxb84AmSv71WPg6
	+h513pdpcIcr9GYFCe45tTR1naMkoQNMr1tTjbbSIzTEvNRiIKTc1dLxlFnFR5wia+yjfV1FjpR
	3A2wqKDwJLDqTMfA1HclcBzjYo9lX660ipta0/ybcTU8djEkWO1vC1En51/cTHuZ8Oh3TwqeJ63
	RxywS8Ks7N6O7vBF4dYqoTRQ2JTqQraXR0Xdw7P0M8Vm1CHd4HEe+7OiPm2Z1hjfeDsrmOACmPB
	SoD6sCHYxkuuE0HL0uiiUmTAMlrcu5Mv1DfasEuDg4hDqu/sns2nb11d7hNlpTmHBSoUpzKDmjE
	5Mr/663PbmcQt88Dw=
X-Received: by 2002:a05:6a00:a21e:b0:8e1:b5e7:a95a with SMTP id d2e1a72fcca58-8f274e26536mr7095113b3a.35.1798097851311;
        Wed, 23 Dec 2026 23:37:31 -0800 (PST)
X-Received: by 2002:a05:6a00:a21e:b0:8e1:b5e7:a95a with SMTP id d2e1a72fcca58-8f274e26536mr7095091b3a.35.1798097850852;
        Wed, 23 Dec 2026 23:37:30 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bab2sm12603126b3a.34.2026.12.23.23.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:37:30 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 15:37:19 +0800
Subject: [PATCH v2 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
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
Message-Id: <20261224-qca6595-bt-support-v2-1-7c2117cba675@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com>
In-Reply-To: <20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798097842; l=1971;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=VdhkJlp0Y7g0jTLAdIgrqHSKiUffnyg54gpo9s5CTnE=;
 b=w+Toab4nVwr0RpBq/abRXdQoZSCpPyk4UAwb+ZVr8PN5l93bYu94Qc9hNDux6CdLlWiMvUKxZ
 CTHjII3GYTqA0Hk4K6+nRmOp9YdEB7si+pWStnvkHvCAhIuWIk2CrC8
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-ORIG-GUID: 0rUDI9ktXWXMuw-b65o0KT0x0u0pWFni
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX4ktt2a7edUAY
 qhic6csoYSm7LKFHheZ+J2HO3zzfZBj897NTiB6uHpF9T7FDnQ/11tLZkzva13ZF3ldKphG7H+w
 A3t+nK2nFqYDnvljjy4NqzH3c4W/VEdNQc3XaAJZvCf7jYBDSP5eeIOXpnRLE6VmoPE8r9CI4Ue
 +LHPNQRK3FhJCARgJEPUtkkzsI51jQjJCIbZum7lwbM2sSaSVhbfVOVgXVANO5eCewfz4KZWdIv
 NsA4DQbQuvCIJEbhv+cr94scrp2FHPh0XQKqanpZw2h8q/HdNa1fRqFFgCQbngigDHwkW23gRT8
 xu3t4jnNThTuIXGzdoRe2teRH0xVQiw1F+xBOYbLCcJbo2+wZunI3b0tzkinmZSarSNLdggc1Mm
 Duke+Ti6Cds8RtpwM9RhPA75MgEjjeSkZFqZ1ysWtqwqDwyBtPo+zbcsT5hRJPcSAssLQdEfv/h
 Sf5f/pVCksNUcVdAQ7g==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2ccbbc cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=GJwfwH6uDBmCNSumD5EA:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX2GALIv08Hdkb
 sMh7ktlrpC4RiDo4KQnrkn/ixS3n5MGhuAN4XOpTvSXFL/le3iytc4Uu3fvLwPCp12XgZ8nFvjf
 Gk3iUWUkeYTRtj5CnJ9KhOPu/TWwmdA=
X-Proofpoint-GUID: 0rUDI9ktXWXMuw-b65o0KT0x0u0pWFni
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240029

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

