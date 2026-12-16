Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407434;
	b=of58h7miRRPs0MtaMNEScZ80ezXRChRX69qh/RPMJv1lukKMH+sZAWns4zAUCDBOIomr
	 bKB3jlPTi1Z81ELCnHdFlR/snZmHetAzs+P4+x8oLPIU5QuIPnk6KsfwCRuQWlPbYNq6W
	 g7coUuW6JQ7iTb76wf0IjJCeqL2iNX1kQ9/ZBKyb3PuAv2T7ZU94YDfLuswI9SlSlab/a
	 jOXMowxDDwx7lMOZNWR5eT9qWzrssfawhJ7V19aE6rui1RcOV/puQ3KxmF/cGTBjn6NOO
	 1GN6QiLny7qGqtTaQE46EEC5RMuUMwQ53Rh2GHGslOaNeWmvisqZ7V+w6Xm0rsrZAZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407434;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9F26KfuIG0rxXMBFFi5KfcTlSsgeh/BmeNP6FdlMwEo=;
	b=d8OQ4aXdLTh6Zk5O21DolcY1q0c6DjKKVl10qyH25+tOgHxnkFRa5iqhZ0mvdhQZXLRV
	 VPsK0ky0Hj82E2iLxDSmDUoJws0vbrR/1GGM7pBe1qzgiTUE6nmPgnGJ+3UnHVP/LTsyw
	 hmJTCfhdfxGGBuxapZIxWzQ9Y4f+XlPFkU4HaHzN01IjBYG08fgTx4U5Uum/mbjmiP9po
	 7EuK/sr3G6muarf+giMojwipL8AgRrBoegw4x+Y+0AEwFTj+ttG4KuWdhveuOI1XqfCsJ
	 aS3UUnrF0hTjebw7NuGHtrAaohNajcvvVf9OXSjgDMtBE/5zl9r2UrNuQI4Re8A/aHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oIjKODML;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PSfJ28C7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BE7606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7BE7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oIjKODML;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PSfJ28C7
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7lQdM1744309
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:50:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9F26KfuIG0rxXMBFFi5KfcTlSsgeh/BmeNP6FdlMwEo=; b=oIjKODMLtBElaKef
	7cUcAKoekNcTS+mtvadPdMrB9qvimWZcXR7Uvn0BwN952wwEoikZVWktTiqXryyz
	hhr824HpMazVS5qzwxZeHe468chRZP2agcaqaxm/Sg6Aq1/1Dm/spanP6bu1ywHf
	78Tij9VThyBITvYux5Dq7zHS+rW3O8rL/t2tSwJs3twlmzOithZYma0pjb+eUTbW
	Ip5e0q0mnbcH5D3Q2eA7lvvVrdTa1hHjOcO/BAF7WOJcUR9w36YVtIyGxzZNbayF
	BRCXDQZCZoM7+NDOQmgqWF9KCuFu1O5ZYjJrMaBWcZBg8eyQJ76z71pvpwOIkrVa
	NBQNpg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcftkjm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:50:32 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4be864bd5so313850a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 23:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407431; x=1798012231; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9F26KfuIG0rxXMBFFi5KfcTlSsgeh/BmeNP6FdlMwEo=;
        b=PSfJ28C79Rrl/Sl0MXl0Ni2ur8bGu2Hsa4tdC0x5sxb5TuFKm34EVMUwR9CUwOectw
         PiI3ePGNhRAdeYEqjNiKNBgfq4UAq8rtSxEPobh/mj76D/8bah40SQbkBuKFCApUi5FM
         YIv75fvDZHJ/PFQaByFC5fhJWiygmtkyhfSKuWlek+1Q9fal+BcKdlaLknJ0YXLYBUZt
         D440YQ2n/SA3/jVBGZ8W3VVdDmNOtw4QfAr+/4X2Q4V0p4tLCy1GkW1PLIBaT2o8gprR
         QkvB3khaHnfcDC6JCMkxjJ54exEcU/IB37Ry0afrlBQd46MKZ+xlrcjqF9Hc/87LSyrj
         obpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407431; x=1798012231;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9F26KfuIG0rxXMBFFi5KfcTlSsgeh/BmeNP6FdlMwEo=;
        b=KuGRUPiiJeDP9KjZY9G0/fniwo6OZ+CodrSBzoxNs2RLRhmyGJGYIOllef7/SQ59wn
         q0z8bvm534LU1zlljFJsLxfhPS82mVWiGf+2GS8VLspGv47fKtzXdFIrIjoXJLHFSUTD
         uWH+3UCeJTIoMiBig/DI9xiRwcMF1SX0bmnCR0zhZYVxUyUtqguiwYwduJzVIXfH1Vk4
         QT0dwsba8siZgUdsQtLi6w9E7CheavD9QhHghJ+lktwwYRpUC6miGDJvUuXPIZdYEV1G
         z5GicfHFCWIwwtpgHU0kVVcoURnfnFNXwU4rMsgehQPW02/xK83aZFzp4BAhsldbOP54
         A/cA==
X-Gm-Message-State: AB4q+uEwzAlfosNVuUhRbJImCVkkP/VNN7c8yfr18V3A9D7WSo7vNLzq
	61Tq1rCiHWSsn954nttUHTv0PNYBmgBtD9CIk4y3pzVhb+XKhZG9aQ47FHs4VYNKkeeBQhM4XgS
	ipHOpAOwudzP6czDLMF3vwQOvHzGLSTM0jXu/SXNxjBpzIcz1NuyNVjAw0+3YXsR9LBks
X-Gm-Gg: AZFdTZcT7a4wCpiJyOEQbjnVlgARbHu9S2U9YoY6yk1i6WY6RcURc1vMyoajqNUG8nZ
	d6NDe1tcGTMHhc41Kl+mchX7Zo+vLoJSS3ZKX05pX61xv6vvWI9u5jmQ5Mzu2KJ1Lk7xeO5Lprv
	wm0wqjpUH+olNZDJum4uCuHSHGH91OZicF08U536/w24jR9b565snMfQ9ol3OGIEUIbS/FiddJB
	5tqzZ6ylTtnB+bKx6467PbwUGfqv7a0NAz+j75k/1np7qtvEUbtxbyAtb9O4cr3RrSAFn3gjvNy
	cXDRrdbTdJqmCE5wKPersACcn9kOgydw1JA1e5DHrIT8tghpxSCl/2g7L4i+gBDYIAwgCKYkbAa
	slCihAI7jQuSVIuZbfR/hLFW9bsEYUBwMa2mgBppLLLRYpp10gbMmboHpI6QGy42rRSDhxY5zZJ
	V1gi7l7sHlWr1eQJcZwUK3CBretXDh4bVq+v0GnLDbLzeFjJdg6XEmVPuOhCL/m085IeFDwVIva
	3AZfQ==
X-Received: by 2002:a17:90a:ec87:b0:3b7:e56f:2e0d with SMTP id 98e67ed59e1d1-3b945ea5e69mr3376512a91.1.1797407430824;
        Tue, 15 Dec 2026 23:50:30 -0800 (PST)
X-Received: by 2002:a17:90a:ec87:b0:3b7:e56f:2e0d with SMTP id 98e67ed59e1d1-3b945ea5e69mr3376454a91.1.1797407430162;
        Tue, 15 Dec 2026 23:50:30 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm4368956b3a.38.2026.12.15.23.50.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:50:29 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH 7/7] arm64: dts: qcom: monaco: Enable monaco-sa7255p-ride board support
Date: Wed, 16 Dec 2026 13:19:54 +0530
Message-Id: <20261216-monaco-gearvm-dts-v1-7-39a5230075c0@oss.qualcomm.com>
In-Reply-To: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b2242c8 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Pw1uSOPAoSyo2yRJmlUA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: fFjlZNm_tXRr5O07Upac6hm4pjyr6PHW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX50FvAv/omPTE
 uRlL7cqCXx7vRy6wn6wiNa8BymoQ76hCAJksIM2XtfHYGLfFokLgu+URGDCup6Fujbmg6yN8P2q
 ea22BOq5n2/rK5J3alfL6i6JVdXrkUTa4/0HFfduMtCtbs6GPGifgVUXvm7VY9Ec0cQz196LHWA
 FfiwiqsM1tqZqu9GnJmNree+H5hzDt7KfMH2Bcruvs+dfT5bjAb3eCetXR5WpqBtXB/8VAg3kbX
 bet2SjmHdnywwXq72z5pXrf09dEDonus32rhf4HLG81DaHdop/yXfLB2y8CnCj7hyqcLIcUsiFU
 LtVnAwaUd1w25o9hsppgyuoNG8HJ6+pVNwKSkKrE9LUHM2LX9aU5jyafSc7pYO6KcBhD3RJbynq
 N9JpNHSgLftPF6W4HfNxFnpR2J4gti4OFkfblq+rM514Rs8dzidjlZQ5pzlWH8sWtLNAbf0Ovk2
 SLuyMoSJucRtBuSsc1g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX9HLfYcLcPPCg
 0cIoizBKqLEjNzA0K+c4pDXBNzq4+RLiTrD6XNP2Eu4rTVhX3f2tSBb0yDIwudwnFPlMDBC5ji2
 pbo3TaXU36p0GnsHpMCJ3Srx/9onquA=
X-Proofpoint-ORIG-GUID: fFjlZNm_tXRr5O07Upac6hm4pjyr6PHW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

Add initial device tree support for the Monaco SA7255P Ride board. Enable
UFS storage, UART7 as the serial console, I2C, SPI and UART interfaces,
thermal zones for PMM8654AU sensors, and SCMI protocol nodes.

Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                |   1 +
 arch/arm64/boot/dts/qcom/monaco-sa7255p-ride.dts | 223 +++++++++++++++++++++++
 2 files changed, 224 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615e..aef00db95538 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -116,6 +116,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= monaco-ac-evk-ifp-mezzanine.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-el2.dtb
 monaco-evk-ifp-mezzanine-dtbs	:= monaco-evk.dtb monaco-evk-ifp-mezzanine.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-ifp-mezzanine.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= monaco-sa7255p-ride.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8216-samsung-fortuna3g.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-acer-a1-724.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-alcatel-idol347.dtb
diff --git a/arch/arm64/boot/dts/qcom/monaco-sa7255p-ride.dts b/arch/arm64/boot/dts/qcom/monaco-sa7255p-ride.dts
new file mode 100644
index 000000000000..b32842afa23a
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-sa7255p-ride.dts
@@ -0,0 +1,223 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+
+#include "monaco-gearvm.dtsi"
+
+/ {
+	model = "Qualcomm Technologies, Inc. SA7255P Ride";
+	compatible = "qcom,sa7255p-ride", "qcom,qcs8300";
+
+	aliases {
+		i2c15 = &i2c15;
+		serial0 = &uart7;
+		serial1 = &uart12;
+		serial2 = &uart2;
+		spi10 = &spi10;
+		ufshc1 = &ufs_mem_hc;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	thermal-zones {
+		pmm8654au_0_thermal: xo-thermal {
+			polling-delay-passive = <100>;
+			thermal-sensors = <&scmi23_sensor 0>;
+
+			trips {
+				trip0 {
+					temperature = <105000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <125000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+		};
+
+		pmm8654au_1_thermal: ufs0-thermal {
+			polling-delay-passive = <100>;
+			thermal-sensors = <&scmi23_sensor 1>;
+
+			trips {
+				trip0 {
+					temperature = <105000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <125000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+		};
+
+		pmm8654au_2_thermal: soc0-thermal {
+			polling-delay-passive = <100>;
+			thermal-sensors = <&scmi23_sensor 2>;
+
+			trips {
+				trip0 {
+					temperature = <105000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <125000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+		};
+
+		pmm8654au_3_thermal: sail-xo-thermal {
+			polling-delay-passive = <100>;
+			thermal-sensors = <&scmi23_sensor 3>;
+
+			trips {
+				trip0 {
+					temperature = <105000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <125000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+		};
+
+		pmm8654au_4_thermal: pmic-c-die-thermal {
+			polling-delay-passive = <100>;
+			thermal-sensors = <&scmi23_sensor 7>;
+
+			trips {
+				trip0 {
+					temperature = <105000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <125000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+		};
+
+		pmm8654au_5_thermal: pmic-a-die-thermal {
+			polling-delay-passive = <100>;
+			thermal-sensors = <&scmi23_sensor 9>;
+
+			trips {
+				trip0 {
+					temperature = <105000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <125000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+		};
+
+		pmm8654au_6_thermal: sdram1-thermal {
+			polling-delay-passive = <100>;
+			thermal-sensors = <&scmi23_sensor 14>;
+
+			trips {
+				trip0 {
+					temperature = <105000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <125000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+		};
+	};
+};
+
+&gpll0_board_clk {
+	clock-frequency = <300000000>;
+};
+
+&i2c15 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+};
+
+&qupv3_id_0 {
+	status = "okay";
+};
+
+&qupv3_id_1 {
+	status = "okay";
+};
+
+&scmi3 {
+	status = "okay";
+};
+
+&scmi9 {
+	status = "okay";
+};
+
+&scmi10 {
+	status = "okay";
+};
+
+&scmi11 {
+	status = "okay";
+};
+
+&scmi15 {
+	status = "okay";
+};
+
+&scmi23 {
+	status = "okay";
+};
+
+&spi10 {
+	status = "okay";
+};
+
+&uart2 {
+	status = "okay";
+};
+
+&uart7 {
+	status = "okay";
+};
+
+&uart12 {
+	status = "okay";
+};
+
+&ufs_mem_hc {
+	status = "okay";
+};

-- 
2.34.1

