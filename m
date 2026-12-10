Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929339;
	b=EZ7JRoUEL8ICyK8CqMQNt/CriSh7qsVEl0BWW4xkxTX+HXq9E3/AVxeYz8ZhPiJ1Uh3J
	 hypLZKMB/ryaD6MyN4ZgCVMt8oORiweXOtC5m3cIBf+VSwcALfFdS1L7TRsQyO1gzHTbK
	 RMnjjfbOH/JgjrBA5fTW11pVOr8i1xgmY6bSmYoqey0pFl5XyACcCdH6vDvMnVmoqAuR7
	 fh6mIUhy8snrSBMUkuTBt94Rf+R4KTd3CR0MbcytceAgmoQCaXwLQKrweTypSWXzM1Szq
	 iiCkBQ6X7Q8Ii+xJzhUev4D99Dyy/6f0Eio71jnv0PeBiTsmAEiSHSJjMQges/MEACA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IKezRA64NXV1oKwQdv7Hg5Lf93ZCFKxRi3Dpz+mTpCI=;
	b=mA0M/MtPCrUQgk94Xf1tWDb0YGWuyjEVMTNRWhp2Vmz5RnVuozKu+HE8rkpEqwXqeSqa
	 MRWboeApXGB0p9+9yOvp4rss9wY3PmMRRLoXM+QIxC0i4PcDjQWwuKuhBFiDpRP7jw2Jt
	 xvqrDbsz9nh7pSJrvjZvZoaluBFgviJXHaiXe2Y5IjNfBuc9BeefeOl37nELZCgNiNJ5N
	 YYo55OKFCXLMKP0f1C4N4SsAOLHaoTexwvn6HVRFgcxcslFh/Mclz71cUOqhhiCDC/A+j
	 UJ4OSipZ8rStpepAf5lKQeGWVeQylTkbAWhcnOcgg9wJa02tMGBHgIKDJPOHfHlO+sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JA6xlBRk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iw3tDWOD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586C3606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 19:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 586C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JA6xlBRk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iw3tDWOD
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFr1UZ2398154
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 19:02:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IKezRA64NXV1oKwQdv7Hg5Lf93ZCFKxRi3Dpz+mTpCI=; b=JA6xlBRkpiPcppWa
	dRyvzQdzRpBtLbhFyofYweEWcU62azvVavC7FytzFgqeJ2w/h0nEv1SVcTDq1OPz
	w+6sVJvwo6U+AglB/sMvUv3J68xFZPwBbP/GhsJhd+IQ54yt0R59jqpAxbat5SX9
	90URj7sd1eLnhelQiiyKhROdfwB1bqLS4gClRJvoN/FUBfj8+oiHzQlJfIXoiKMw
	TeA7/1b4aJyrOqict7DyCK4cvtIM3TLqff181Jp8EIpVeibGZQi1SmzGLDFHTg8i
	a93MAM+a3s/dx2isk2h6SiaUwTfM2cz6BF8Rv1B6okc0bunxpxwPMPUAtW5PTtDx
	f0NbdA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2nbmbt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 19:02:18 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso98517a91.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796929338; x=1797534138; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IKezRA64NXV1oKwQdv7Hg5Lf93ZCFKxRi3Dpz+mTpCI=;
        b=iw3tDWODXyB/tP3LckvfbKp+fPEm3H+9fTCPEl54AzLEBkT3TAppai3DJCvWjpdr+D
         1NAwoSe2ucPiD/lDepf86Y7VW6RuK7VPaFnKuW+iXo7Zx6YRCWsjloVHPBahhzbDgZZK
         U0aBZrhZhFp9iqunzThgRAotuig6chxLbbjDy4ybjD33h2jamIE3CVwKNrOBKNJGFBZa
         aaG/09WaYgtQxFUH5hnLPmoveVQFJxk7f5CcG5xVCvmL/siq2ye0FF54EMo5Il+434bf
         uiNTZ79OBBAPJfCvKevUIEL/LeKBO6eUbijep8UOiHojaYHUiqoqP3oPNkXDbwE1ZEVL
         VhUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796929338; x=1797534138;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IKezRA64NXV1oKwQdv7Hg5Lf93ZCFKxRi3Dpz+mTpCI=;
        b=hqRGvtLxxdKxhKJdI4Aa22QMMHC02XXqr9Ha8OyfeZdtndO6sffd1PrB8md5t8rB85
         YRl9aMpmGRZ5Wq6b7Tx0XAI8wFmoXmi9d0vTAf2eNMAghLFFVZeYYJ7s2MnAbR0B0GK1
         3yQibRAszWpsTZev9pX46SI1nZ1m6blr5NXrGOqa7asLs4rgej8abm46s5AV9NtNaxWb
         36/lxRta1aTwviICS6MqH1vLbD0UBsXNXN23iobzCvtYk4B3V4nXWJm6dFmYnbQfayBM
         j+li3b4zXKrwzCl+fCXd8B6/72CVC1tb77FVjndf4puM8LGGHYY5hlpcZwu2I9FK6BIv
         /D5Q==
X-Gm-Message-State: AB4q+uEB77ik3ifiL34DwxxzR7B7f9/BntDLN4K2o82aHVEr6mvF3d8/
	0A8JQ0uyRQf6Ig+eGV9X9ivR5V8flb0Jg13If+kUPYOOs5NgIH1+5XFAKNmzIc5dmhaV3kKf01m
	O35kwqcArwSRlihTtf7BQkSvVUNB1pldu/xRJxUh0rRro2vFN9StECCYBowNtIbFitDOH
X-Gm-Gg: AZFdTZdlbyN8rMwftT05THrUy9vobYweeHZY2kFWNMWcCCrOQskFvplrLkmjSjBhThM
	vHhvf3JB5+Fksxdbi6VGcZH7BVMwKwED0bVnqPYVPfgzSidJFX0Rz1WQHa+aZKy4jh5o7KvUKbH
	HJ3k4qu/4IPvYyVuFT0T3Zqyw7phacFiHGXx021zXbxuv1tCMhgqlGdPfbDiF4DjXn8gO1lfNpW
	hCwIucnZcPT5JdGzwfTVTK55EpOb/uqwK0eGshU03XC5Wulm4Cm2ynqsMCjH2AMS4n5et2a1nuZ
	EOo7ARslDfPrHN9tzl+WLAPWC3rQk5mpMJmhfRNHtwgxb6cWGi7aMji2ePvIhLr0muVPA5sshqR
	AGCzBiw8oClWrCUXl7OIGkNRvGEQ+YdjmdupedXJdA5RnRv3uqGP7d2h1k7Bv9boDzzyIPpTOKz
	qmXvDh2qayMw==
X-Received: by 2002:a17:90b:5404:b0:3ad:5c64:c7a0 with SMTP id 98e67ed59e1d1-3b8ba8299ccmr19326a91.38.1796929337662;
        Thu, 10 Dec 2026 11:02:17 -0800 (PST)
X-Received: by 2002:a17:90b:5404:b0:3ad:5c64:c7a0 with SMTP id 98e67ed59e1d1-3b8ba8299ccmr19293a91.38.1796929337042;
        Thu, 10 Dec 2026 11:02:17 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b99ef49esm161497a91.13.2026.12.10.11.02.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:02:16 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 00:31:46 +0530
Subject: [PATCH 1/2] arm64: dts: qcom: eliza: Add LPASS RX and TX macro
 with SoundWire support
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
Message-Id: <20261211-eliza-mtp-audio-v1-1-6e7cea6ce035@oss.qualcomm.com>
References: <20261211-eliza-mtp-audio-v1-0-6e7cea6ce035@oss.qualcomm.com>
In-Reply-To: <20261211-eliza-mtp-audio-v1-0-6e7cea6ce035@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796929330; l=6255;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=TkM4FyJfc6LuxfpZBD25g5qDXg7+nlZCssl0XBdDCxY=;
 b=jqtxJ58b4AcSos8wMabBeqh+i8ipJmd4DHvELOq7xsCsHj8vzZnWQOjkAxnZox53r3OY1ncRn
 NjJOq8jG4MTDy9l8WM5V5rICKOktoPHPPXh0e6CbZaJzXVRWOIZ2xZZ
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NSBTYWx0ZWRfX0S+q0tIsD+KJ
 8XTzLrk9RcaN9/aqHZsSigNOfhE24QqdixU3OnMcIwEfmpBrvwSlEBQS4evKAtN7hW8Oddb2A19
 78R2vALT3KRdl46a/ibfGr+kjio2u8QH6QgC9T8zeP0rePgHjAwSWjlUdLEd7BrB5vrav7U/c7l
 9H9NSjkJ9D7LZ7oYv/PjRSvoznr2b2ZXeL00tRIHHgJemgz9pnrp9qE+KS7eQfLLnCnKhQ9+aAn
 ljkGI4HPA9g+CV0pUXD1M59moZ2W+dF4G97z946Ba7RGLIDnQZImhmh/S7s5Q9cfjnjIp1OiwGU
 dps/EqTa2VyZx/Mmd09NzM+q4WYOKVbaHXnwImxvct8FsB/hWfhJVqhFe/dH45vqSUnesZThLx0
 swqBt1G+mWM+3br01noHLeOKGm2nD5GC+s8LEFt3PRFel9VKnK+2Z2xxtELX/aBS3sZybVqYOZj
 hFfGJCDu+0SdiLURIYg==
X-Proofpoint-ORIG-GUID: 4NZ6gdvPxHQB7tMbFynIO7cDHZYfqD6D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NSBTYWx0ZWRfX+/ZFJsJDIBy5
 RZ0F/CmSXDaxecrtQTvMakhdmXxdfyg1ymWGKwg/k/VHr7p3fZwCBOkusoG1S6KbXTDjr1RmD1H
 ttQ/VDwxyZZZeBkKWRoZctajK0DJXtw=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1af73a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=xYfeDkFehIm4E4crD8IA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: 4NZ6gdvPxHQB7tMbFynIO7cDHZYfqD6D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100075

Add SoC-level LPASS RX and TX macro with SoundWire controller and LPASS
LPI pin controller nodes. The hardware is similar to the SM8750 platform.

The SoundWire controller is kept disabled so board DTS files can
selectively enable and configure it.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 158 ++++++++++++++++++++++++++++++++++++
 1 file changed, 158 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..48bb1144e99c 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -2546,6 +2546,93 @@ q6prmcc: clock-controller {
 			};
 		};
 
+		lpass_rxmacro: codec@6ac0000 {
+			compatible = "qcom,eliza-lpass-rx-macro",
+				     "qcom,sm8550-lpass-rx-macro";
+			reg = <0x0 0x06ac0000 0x0 0x1000>;
+			clocks = <&q6prmcc LPASS_CLK_ID_RX_CORE_TX_MCLK
+					   LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_MACRO_VOTE
+					   LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_DCODEC_VOTE
+					   LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&lpass_vamacro>;
+			clock-names = "mclk",
+				      "macro",
+				      "dcodec",
+				      "fsgen";
+
+			#clock-cells = <0>;
+			clock-output-names = "mclk";
+			#sound-dai-cells = <1>;
+		};
+
+		swr1: soundwire@6ad0000 {
+			compatible = "qcom,soundwire-v2.1.0", "qcom,soundwire-v2.0.0";
+			reg = <0x0 0x06ad0000 0x0 0x10000>;
+			interrupts = <GIC_SPI 155 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&lpass_rxmacro>;
+			clock-names = "iface";
+			label = "RX";
+
+			pinctrl-0 = <&rx_swr_active>;
+			pinctrl-names = "default";
+
+			qcom,din-ports = <1>;
+			qcom,dout-ports = <11>;
+
+			qcom,ports-sinterval =
+				/bits/ 16 <0x03 0x3f 0x1f 0x07 0x00 0x18f
+					   0xff 0xff 0x31 0xff 0xff 0xff>;
+			qcom,ports-offset1 =
+				/bits/ 8 <0x00 0x00 0x0b 0x01 0x00 0x00
+					  0xff 0xff 0x00 0xff 0xff 0xff>;
+			qcom,ports-offset2 =
+				/bits/ 8 <0x00 0x00 0x0b 0x00 0x00 0x00
+					  0xff 0xff 0x00 0xff 0xff 0xff>;
+			qcom,ports-hstart =
+				/bits/ 8 <0xff 0x03 0xff 0xff 0xff 0x08
+					  0xff 0xff 0x00 0xff 0xff 0xff>;
+			qcom,ports-hstop =
+				/bits/ 8 <0xff 0x06 0xff 0xff 0xff 0x08
+					  0xff 0xff 0x0f 0xff 0xff 0xff>;
+			qcom,ports-word-length =
+				/bits/ 8 <0x01 0x07 0x04 0xff 0xff 0x0f
+					  0xff 0xff 0x18 0xff 0xff 0xff>;
+			qcom,ports-block-pack-mode =
+				/bits/ 8 <0xff 0x00 0x01 0xff 0xff 0x00
+					  0xff 0xff 0x01 0xff 0xff 0xff>;
+			qcom,ports-block-group-count =
+				/bits/ 8 <0xff 0xff 0xff 0xff 0x00 0x00
+					  0xff 0xff 0x00 0xff 0xff 0xff>;
+			qcom,ports-lane-control =
+				/bits/ 8 <0x01 0x00 0x00 0x00 0x00 0x00
+					  0xff 0xff 0x01 0xff 0xff 0xff>;
+
+			#address-cells = <2>;
+			#size-cells = <0>;
+			#sound-dai-cells = <1>;
+			status = "disabled";
+		};
+
+		lpass_txmacro: codec@6ae0000 {
+			compatible = "qcom,eliza-lpass-tx-macro",
+				     "qcom,sm8550-lpass-tx-macro";
+			reg = <0x0 0x06ae0000 0x0 0x1000>;
+			clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&lpass_vamacro>;
+			clock-names = "mclk",
+				      "macro",
+				      "dcodec",
+				      "fsgen";
+
+			#clock-cells = <0>;
+			clock-output-names = "mclk";
+			#sound-dai-cells = <1>;
+		};
+
 		lpass_wsamacro: codec@6b00000 {
 			compatible = "qcom,eliza-lpass-wsa-macro",
 				     "qcom,sm8550-lpass-wsa-macro";
@@ -2579,6 +2666,9 @@ swr0: soundwire@6b10000 {
 
 			label = "WSA";
 
+			pinctrl-0 = <&wsa_swr_active>;
+			pinctrl-names = "default";
+
 			qcom,din-ports = <4>;
 			qcom,dout-ports = <9>;
 
@@ -2631,6 +2721,38 @@ lpass_lpicx_noc: interconnect@7420000 {
 			#interconnect-cells = <2>;
 		};
 
+		swr2: soundwire@7630000 {
+			compatible = "qcom,soundwire-v2.1.0", "qcom,soundwire-v2.0.0";
+			reg = <0x0 0x07630000 0x0 0x10000>;
+			interrupts = <GIC_SPI 721 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 520 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "core", "wakeup";
+			clocks = <&lpass_txmacro>;
+			clock-names = "iface";
+			label = "TX";
+
+			pinctrl-0 = <&tx_swr_active>;
+			pinctrl-names = "default";
+
+			qcom,din-ports = <4>;
+			qcom,dout-ports = <0>;
+
+			qcom,ports-sinterval-low =	/bits/ 8 <0x01 0x01 0x03 0x03>;
+			qcom,ports-offset1 =		/bits/ 8 <0x00 0x00 0x01 0x01>;
+			qcom,ports-offset2 =		/bits/ 8 <0x00 0x00 0x00 0x00>;
+			qcom,ports-hstart =		/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-hstop =		/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-word-length =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-block-pack-mode =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-block-group-count =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-lane-control =	/bits/ 8 <0x01 0x02 0x00 0x00>;
+
+			#address-cells = <2>;
+			#size-cells = <0>;
+			#sound-dai-cells = <1>;
+			status = "disabled";
+		};
+
 		lpass_vamacro: codec@7660000 {
 			compatible = "qcom,eliza-lpass-va-macro",
 				     "qcom,sm8550-lpass-va-macro";
@@ -2665,6 +2787,42 @@ LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 			#gpio-cells = <2>;
 			gpio-ranges = <&lpass_tlmm 0 0 23>;
 
+			tx_swr_active: tx-swr-active-state {
+				clk-pins {
+					pins = "gpio0";
+					function = "swr_tx_clk";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-disable;
+				};
+
+				data-pins {
+					pins = "gpio1", "gpio2", "gpio14";
+					function = "swr_tx_data";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-bus-hold;
+				};
+			};
+
+			rx_swr_active: rx-swr-active-state {
+				clk-pins {
+					pins = "gpio3";
+					function = "swr_rx_clk";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-disable;
+				};
+
+				data-pins {
+					pins = "gpio4", "gpio5";
+					function = "swr_rx_data";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-bus-hold;
+				};
+			};
+
 			dmic01_default: dmic01-default-state {
 				clk-pins {
 					pins = "gpio6";

-- 
2.34.1

