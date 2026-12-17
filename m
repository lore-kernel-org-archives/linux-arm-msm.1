Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477236;
	b=enuL6kR7gW1zIarPjBzJv4if9G1IdtlEQN1gz3hbQu3xdqBSM7lG2gsKiBIDQq2q4Qf9
	 wSBH4zRDGY8X/+nAzJMUW7i16w3gAXWF2EjLh6xOSqiqI4K2ssp3cCTWAfJp7USX5XTdN
	 QsxEYr1KUaC/SRGwlLHjCsf921lgTUGkkvB+zTpey1C6j7U2Tu4tgdMxR1WQRnTwdnQ/1
	 4s4YPqxeypd+3O7i9dJyrq5gV9mpHkVUff1peH74+bVQlU00gZkqYUPumEBrxlwdH+4/+
	 XGjNIWFeqNhJosVbAdff18e6y7TLFHyyWha8XsrUKzOAXoD8Z84pPsMGefdNJYzXyBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477236;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u/dZQivBkg5HfmxNz9yUJAANLgNLbxlXlPa+OQy4/Do=;
	b=AKJBNEE2Mtb8HXmJwPEzP87HqwsiOoYAms9ECE8g6ADqQTpVeFaXSbNW2CQ1EGYIzeCf
	 74Yx/wSi/ysvhF+c84Nk92SrzQO5dYdEaLwyyuXbGL6c9wPBTZCrI6xzZ2VXKwuHYdDYk
	 H4SPR1Nd/TPoaIUraynUCN8VF3J/D+bpeap9C8PHYk/QMEMa926V7DWvgkAErhCH7mu4w
	 /GlJVnVpIW8nlz3viotDQei90VxU6d5CGKGm0FzhSS6Na4j/GVB0Pbii7MuekYlx18sSb
	 kB5DCRDZX7A0jKcBdAEZ7HXCc7wM8sJfD/1bNMz8Y/gdQq7Duy16NujRAOr/ngNVn8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIgR7+of;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AMJ5p7rs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B40606A33C
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05B40606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIgR7+of;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AMJ5p7rs
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH0F3tF875802
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:13:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u/dZQivBkg5HfmxNz9yUJAANLgNLbxlXlPa+OQy4/Do=; b=PIgR7+ofAKIKeInW
	Q2pr4C0FgkKoxPWBg+Qnc0jYTfFtw4TjvYIqgZU62PoUXyI8hQkBY5ALbev1pwop
	hW81Zd4d8FRlLLr23Az7dxXal+vumsobIuFJJ4koh4Z4KK52w6Cxezmdh3mudvNM
	e4KuPgqm2OWi5g88O+6T08Euw1Uu4af0/Wfy1Kj0Dg1eNZ1+Z1N812eMNemGOswF
	A0LL2Cyg/a5wMPZsJFTRlmLgpf83pMwTBcpZcOHtlE09n8xsQbJBvJg6swx0hFPa
	R2FgbDVlM3VjzB56qMVhANgLOQVhhxBgDZemFNFCJou9bIuwdqNuHbS4RRJKL6lV
	uehFtQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cgk3e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:13:55 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844cb60so57930585a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 19:13:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797477234; x=1798082034; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u/dZQivBkg5HfmxNz9yUJAANLgNLbxlXlPa+OQy4/Do=;
        b=AMJ5p7rsrCANYeFMKiU/dM0g3qzDFovSOBjRQIEbYsDTFpOzL1xxB4MbEOFBdhS/5c
         5hxfGD6UY7FJwbMDCoA8lZ88aToCnvC/RPaDsB/UeUVshPus56pj1XL2Uqc8miNRWvjv
         MI06Jlt3FgWF6kVLqYL/Y36C+zpWW8SomsAQS5NalDDMil11CnAoazha/bVSIyam8M7I
         uhFrDNFUNjfAdlPHHjW2Ob/xRUT64Q6wGYbJ0gSi+J79AtK+5CTfROi7NO3Zsm7uZ3En
         ojosXjSCu6lPNs4S783OowprLizYtcCiSwLx6P+MTGghtfAyrwYOy+Gauceoe3WEYp61
         R2mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477234; x=1798082034;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u/dZQivBkg5HfmxNz9yUJAANLgNLbxlXlPa+OQy4/Do=;
        b=wjHEs0mBAfjwYq5ZxDNisWFyJITT6wy2Rd+qnz3Yd8wpPrensNiDQjaL65xF9q3QRA
         PwC73uEI9eIj1i4D0Ms2PeNX7JlZtsp9mN80SBM8MreEVh6nICnk719ZBG9ayJoE96+g
         /BNjOPOmfkpEY7qJrUbsesQhGWHY1fGtcrR8h1R+fKgfW5L2aujsZYd1tc246ODwd5Yl
         hEoyp9gc8tuppRlCS3Vt2tJ2N1wVRvK6luQ5eyvfTjdoBNBfwKj84itwhuLVSDFQ33Rb
         YJAAqT9MKld2uhZYzP5uDggn7BHGpI74PqeeEyteVkKfWu5cFcrOZ/9O6CxFlvEcSnSM
         QdBg==
X-Gm-Message-State: AB4q+uHShAbT7RSPMsrfgjZa02h3uyYfY73YPcdmsf3QaB7/W+s6Gxrm
	lkdvxPwwBqsngLeQxhXYd4dl7EavfRtjU9v+y+Bzf5GHoBHzcJcieWuUKggnUkg1nXzjj2jqzOm
	JUPClDmbbXWtY9Xy2JOh2CARPccGuK2moNq2of5nvZWaDRq0iAnw18YktmOkb5VpKj57NWYCPzQ
	g1
X-Gm-Gg: AZFdTZcN4PinebbQss4Uqr1bfae5PaF3cDDUKLxuGLiLNV1pQ8uv9kqW8FZy8bojIw3
	IQeztkAK+ehafvfsqpFEwi6SQkgyQGF1XsTLtBkZwiwWvNnciulINMiBdjsEk5vTDQ+6/6sy5hW
	PtZvTAK8uLAy7mCUy2+BHS5lSOYaMK5Q/XzLCykJ8NsBvYMlLF+f+POWUaJK7Z7/fRH+Sy1K8yR
	ZoOtawQvXwRbxeUq2PmfkB74/3YEgGyxpyxKlpcwWe034g/F2Cwq9nDTWwYAK/tR0SJ+UNvVJT7
	h2n4Bh9pyvSOn4X/4iAyIoNsv2SjyKufjQcCLIh3d+dhGxQm81cVHZC3cT0FrdvVuJttg96Ir1l
	ekCCIYGc5rZiiwU71Q9NtZehCOsG92OLF/JSyo1RE0G9SXmv5R5UWBIEtCnXtfGXhXnYuo09+7B
	0hVAwLWCa2QP5VKen24Ja6AI3qEQnbgYyEp1wYJv7QpLW1bpRHT2sZn94QWsbJ27fbbVaLnqMx
X-Received: by 2002:a05:620a:4487:b0:94c:6592:238f with SMTP id af79cd13be357-94e6cb8239dmr415694585a.15.1797477234114;
        Wed, 16 Dec 2026 19:13:54 -0800 (PST)
X-Received: by 2002:a05:620a:4487:b0:94c:6592:238f with SMTP id af79cd13be357-94e6cb8239dmr415689485a.15.1797477233565;
        Wed, 16 Dec 2026 19:13:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dddbddfasm9815621fa.10.2026.12.16.19.13.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:13:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 05:13:30 +0200
Subject: [PATCH v2 5/6] arm64: dts: qcom: msm8998: add interconnect
 provider nodes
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
Message-Id: <20261217-msm8998-icc-v2-5-b1179274bd6c@oss.qualcomm.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
In-Reply-To: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Kanishchev <grenudi@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4452;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lkOLkLJPM15uY0eFM4pKWrY9CVHlfPTlK6CSgF70EyA=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZycKS2ncNBjb8njy4N3efwvHDusfwTl9o0N7MkpjctO
 ZZ13Nq/k9GYhYGRi0FWTJHFp6Blasym5LAPO6bWwwxiZQKZwsDFKQATeRPF/s/karjmt4KSMxLh
 Wg4Ra/dXunelLN3poXg/TNxZ6LnnfwHudm5Ob/Nbq67YTb9aZpOVGJuZ5h23p1By89q5KWwlL3u
 eiZ+WrFpz/3OfzNaYZcm3X3uJTmapO1z7jknAnFnQo9KSe/aLq0mm/WZLw3NzF5jaXQ53vnm6vS
 h2LtNNdhabrJDICgeGoF0ib6fxLPn11ido4c3u7GrhNQ6Xpp/pXPPmQejzE1966mTlVn7dbNG5x
 bb25KV2Ft4pDtNW3wrVnrpAb4p6u7h17J0wt/1JPT7HxW3mX936Y/WVKXarOmQOMH++JF1SMptd
 xVPM1DqNw/nvP3NGx8wte5ledFt3BPPG8agerwtxmdwHAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX+Sw9RcSqgbUJ
 Izrvqbp98HGAtYZc4k5zlFw+fH5D9YMlED9in+lrVS+AL7EOI/LNk4XCwWXOYYE6J++5+ChVhJP
 Vl/Zv1c4AtGHRtW5BB5oywHDK1z3LwQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX6BsAR4SH1Qny
 aT8gskLiUbpcklwBj+z57n2P5C0Z/PyYxkEkJSg0P52IKp+/f8TPxy2MTRZG67dnCbkNoDjtkyD
 I9lElcJ7f/LTiDCJtEtBT2X/4zmzj+bofpJ+E8eqFPki6XeF58kTCbfmME/JnFegyemR7OnersL
 rV5KbZYbqA4dBMQNJ4NVFrtMhg5lNrnt/qIRpVwwTh/LGrm+L5i02miMTrx45dXcmdysVEv/mXW
 dk5W1ZZmWOCEqiWfG5L2JZa7Tc0y6ATjlsNx7i/4CV02mGdqSwNEDFfKnrgPLMW5M0L4EPuMhkN
 fbhc1PDE4F9tqc23eUyz4j4oxduDRCMyLl9LtIXAdX6IySTW+NmHKBPeEcpkgSiFvGW50+mbjIh
 c+qgS6lBteXGH5NkVa1uVlOsHgX5/k0ZqL4glps80JMBTCCrbZLO/njxVz4oiDyx2lt0LxC0Pil
 YGdoH6FtMmBqwg0wp8g==
X-Proofpoint-ORIG-GUID: 5iCzdUm3oSxhx4NBkF8aDwhy1e0XvHFf
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b235373 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=RD5ud31fRjQD-vIedKwA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 5iCzdUm3oSxhx4NBkF8aDwhy1e0XvHFf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170012

MSM8998 has an interconnect provider driver, but the SoC device tree
describes none of the NoC devices it binds to, so no bus bandwidth or
NoC clock scaling is possible and every consumer that wants to vote is
left without a provider.

Add the eight NoC nodes.  The AHB MMSS NoC shares its register space
with the MMSS NoC and is described as its child.  The A1NoC and A2NoC
register ranges are shrunk compared to the downstream ones, which
overlap the SMMU and the MMSS NoC respectively.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8998.dtsi | 89 +++++++++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8998.dtsi b/arch/arm64/boot/dts/qcom/msm8998.dtsi
index bd8b69e323e1..3824ebcc5fbf 100644
--- a/arch/arm64/boot/dts/qcom/msm8998.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8998.dtsi
@@ -8,6 +8,7 @@
 #include <dt-bindings/clock/qcom,mmcc-msm8998.h>
 #include <dt-bindings/clock/qcom,rpmcc.h>
 #include <dt-bindings/firmware/qcom,scm.h>
+#include <dt-bindings/interconnect/qcom,msm8998.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
 #include <dt-bindings/gpio/gpio.h>
 
@@ -859,6 +860,13 @@ qusb2_hstx_trim: hstx-trim@23a {
 			};
 		};
 
+		bimc: interconnect@1008300 {
+			compatible = "qcom,msm8998-bimc";
+			reg = <0x01008300 0x77d00>;
+
+			#interconnect-cells = <2>;
+		};
+
 		tsens0: thermal@10ab000 {
 			compatible = "qcom,msm8998-tsens", "qcom,tsens-v2";
 			reg = <0x010ab000 0x1000>, /* TM */
@@ -881,6 +889,42 @@ tsens1: thermal@10ae000 {
 			#thermal-sensor-cells = <1>;
 		};
 
+		cnoc: interconnect@1500000 {
+			compatible = "qcom,msm8998-cnoc";
+			reg = <0x01500000 0x10000>;
+
+			clocks = <&gcc GCC_CFG_NOC_USB3_AXI_CLK>;
+			clock-names = "iface";
+
+			#interconnect-cells = <2>;
+		};
+
+		snoc: interconnect@1620000 {
+			compatible = "qcom,msm8998-snoc";
+			reg = <0x01620000 0x40000>;
+
+			clocks = <&gcc GCC_MMSS_SYS_NOC_AXI_CLK>;
+			clock-names = "iface";
+
+			#interconnect-cells = <2>;
+		};
+
+		a1noc: interconnect@1660000 {
+			compatible = "qcom,msm8998-a1noc";
+			reg = <0x01660000 0x20000>;
+
+			clocks = <&gcc GCC_AGGRE1_UFS_AXI_CLK>,
+				 <&gcc GCC_UFS_AXI_CLK>,
+				 <&gcc GCC_AGGRE1_USB3_AXI_CLK>,
+				 <&gcc GCC_BLSP2_AHB_CLK>;
+			clock-names = "aggre1_ufs_axi",
+				      "ufs_axi",
+				      "usb_axi",
+				      "blsp2_ahb";
+
+			#interconnect-cells = <2>;
+		};
+
 		anoc1_smmu: iommu@1680000 {
 			compatible = "qcom,msm8998-smmu-v2", "qcom,smmu-v2";
 			reg = <0x01680000 0x10000>;
@@ -915,6 +959,43 @@ anoc2_smmu: iommu@16c0000 {
 				<GIC_SPI 465 IRQ_TYPE_EDGE_RISING>;
 		};
 
+		a2noc: interconnect@1700000 {
+			compatible = "qcom,msm8998-a2noc";
+			reg = <0x01700000 0x40000>;
+
+			clocks = <&gcc GCC_SDCC2_AHB_CLK>,
+				 <&gcc GCC_SDCC4_AHB_CLK>,
+				 <&gcc GCC_BLSP1_AHB_CLK>,
+				 <&rpmcc RPM_SMD_IPA_CLK>;
+			clock-names = "sdcc2_ahb",
+				      "sdcc4_ahb",
+				      "blsp1_ahb",
+				      "ipa";
+
+			#interconnect-cells = <2>;
+		};
+
+		mnoc: interconnect@1740000 {
+			compatible = "qcom,msm8998-mnoc";
+			reg = <0x01740000 0x10000>;
+
+			clocks = <&mmcc MNOC_AHB_CLK>,
+				 <&mmcc MNOC_MAXI_CLK>;
+			clock-names = "iface",
+				      "mnoc_bus";
+
+			#interconnect-cells = <2>;
+
+			mnoc_ahb: interconnect {
+				compatible = "qcom,msm8998-mnoc-ahb";
+
+				clocks = <&mmcc AHB_CLK_SRC>;
+				clock-names = "bus";
+
+				#interconnect-cells = <2>;
+			};
+		};
+
 		pcie0: pcie@1c00000 {
 			compatible = "qcom,pcie-msm8998", "qcom,pcie-msm8996";
 			reg = <0x01c00000 0x2000>,
@@ -3181,6 +3262,7 @@ venus: video-codec@cc00000 {
 				 <&mmcc VIDEO_AXI_CLK>,
 				 <&mmcc VIDEO_MAXI_CLK>;
 			clock-names = "core", "iface", "bus", "mbus";
+
 			iommus = <&mmss_smmu 0x400>,
 				 <&mmss_smmu 0x401>,
 				 <&mmss_smmu 0x40a>,
@@ -3290,6 +3372,13 @@ glink-edge {
 			};
 		};
 
+		gnoc: interconnect@17900000 {
+			compatible = "qcom,msm8998-gnoc";
+			reg = <0x17900000 0x10000>;
+
+			#interconnect-cells = <2>;
+		};
+
 		apcs_glb: mailbox@17911000 {
 			compatible = "qcom,msm8998-apcs-hmss-global",
 				     "qcom,msm8994-apcs-kpss-global";

-- 
2.47.3

