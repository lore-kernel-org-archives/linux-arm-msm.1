Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004597;
	b=PXpLpXzzYQjN2Ij1+GLqhotyO4w/vL9yPvj3+HMyTJ/tH2XtIBusFRKab/0C71kqucOr
	 k8NwXm1nfgSHAaRH3CzGoSEKJjuM184osDmMyBWObEm5YDd8P8lGdDBpTXHmrWWP8v9rm
	 1MLel0rrX3g6dtNH/bvwl3mLeDDwTpgBosQDTbmcTSt7GlZJWxECXmeYnCg12+rJI+rIg
	 XMMeUYbkrIkJFDI55uMNl6p65BBGI/IXDNsqLQCMXImQRsew+9yLOxlTwY+3GoZ1eS1hV
	 ILsDMAZ03ym344qQYA+MMQ0BH5kDmGRaB+vTZ4+QfcJSHUemVtG061y77AsNvUlT57w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004597;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BdVpU5qO/rn+V06DBQkz+6WJtNmiTWiLxe9oifsCnjs=;
	b=bljA9SXlgF8zYeuu8Vystqjrzuw67hbs8wRPfIBwsSiVnnFYdbitTsaeI2V5fN3v11aT
	 +O2RxIS/XnoojoPUMDdcI4b7aP1AbGPjr2rGB2e9CsvZBhL9eBoedJN7WmD/GpwTa5KMN
	 7/jiZE1SgXjvvVJj7qwrJL3yhEQzw5qxRq3tX9q6NPun7H0Hw/H5ZrbszbGY9Gi7T9lg3
	 ReqrQX121VCrHgut/DXG3zjMMa3KeHBL4IAXV3PxMRrWKOzjBEWCFl894Ob+pESADpDLf
	 pzPito/PWN1DK1OdSQWfLIlKJUGRt2G/G9n9sEx2V6ouh5053PlW7VH+5IYQ06rD9SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V8xBDW4u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EnTUHNOe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D434B606A333
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D434B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V8xBDW4u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EnTUHNOe
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41PQc1646419
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BdVpU5qO/rn+V06DBQkz+6WJtNmiTWiLxe9oifsCnjs=; b=V8xBDW4ugiS9IAQg
	Lh5q711LziraFk5iGNog0rE9WjHoOOJwGSZpWnn3w2Iq0ifSRfD9eBQ8DpE6RS5R
	hVRsE5JP5sGJ3NLax1hl49XJm670I5GQdrP0QaY/CuqkOw/UxjjqhFc3M7lSfS3k
	GRWf54RV0O9KiVh5eFtwdQvi3FUUuDKXS1a27e1hCnAYI06xCt7umYqEfDFe8nVQ
	alY/sILcViVVH0C7zwlcw/gAbHm9Vkn+wC0zWwOGVibPg1bTDfKETUjm/BJ4QUD2
	3L12lTbjL2k4sul1XaeFjDKyhJYnntxuPGkMXyHT3xXVhBO5SKUMb6Dg/eT1kDma
	mOViHA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww3qty-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:15 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa9241cf0so969907eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004595; x=1798609395; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BdVpU5qO/rn+V06DBQkz+6WJtNmiTWiLxe9oifsCnjs=;
        b=EnTUHNOe0qbVkbpxmtGt+yFMO91QewwQX1bmfdz95t2xPfU72ppkk69j+5lRDXnhgI
         EhCnB6y8Uu4YgRgcOq6n9aVYjRfPy5m3uAcDj60iHfhZoqgdHikNkpeh52uNDHMJWBLL
         LupRplMhnrv0/74M+XfBrPwASDFQQbar2YdzEplwO1yWL02tmUlRA6/+NRln6KiHwMaP
         GQBPmYzWannH16I653LrAU48zznakW1aIoug9qjMycCoN9slvywziM2Us/Aob7UBexoD
         K9NAJ2hhJBx7w/AzqSz4vfsfVIhiJ3d2Mogedfdk/wx6pcGOqKcnkpiQIxq5C+erC2+e
         Skqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004595; x=1798609395;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdVpU5qO/rn+V06DBQkz+6WJtNmiTWiLxe9oifsCnjs=;
        b=gxpKNi5KDhklMT05Gt8o1rBe42qD3h/WrLxe2NZj/GdHyYd9dTpdI0Y9tXsm0kdWp6
         KKbZFMrAmLaeuNlNnDNNQ0IXc7TulfjxcH9wCm2E5GtkkhXi9VlGtrP4lEkDTtKSwg4r
         qfykqU5Ie5SAFGJt2Mw1xZOPArYIOgpTNkRB/fxpET4kS7g3qrT0dX5slxD1Z6njCV1G
         F+9fh6m1ToL/r8tEuIKkZThPJwTxmgkn4rsGvZlcSbEWlGCc+jwUPvZy0AAEl5pnXn06
         DYbynoTN3vFi/C7g1lrDt0/KCxYpBaZ5cbwCSc9UtP9CgRVm6Lb8unXz4vnrfcmB1Ull
         VVkg==
X-Gm-Message-State: AB4q+uE/x1UGQaOLCiWlbLRz/UQr79Uq/Rvv5ibHzB7UFG232iWecy8O
	N2Izj7ZJPm32ME2S9IA32McpN+XLRcHs6+EcTsoT8eKEoUmh7v/uNPRkVLaMQCHbEzYmhoQxEoJ
	e0x0Y+85/q5WggZVNldvXCYiGyndJdBpEa2EUTf3oubcvDE4D+IdBVJuevMFwwbSmShPP
X-Gm-Gg: AZFdTZeRmRX8xPwavTc5FSj2nKtOtEVAk39ckDL4KER4nmdQ3C0hNRx++ZmCdRPIc2+
	CSsDSIiuglI+qyOhQM+1VE4+FCPjyizCkOAdXGdbJkqV5vhIL/T7Hejzr5nn0MTb4AavH48SlkN
	Lp6KsgzOty/z5bAe4Q44gaCbTvaHA9NhiXJ9KXbBbUDipk7eqIVjmTH/oHvuDi4Ifkrzi3+td1X
	uZ05a1uz8KYBnLK+oPqzIYK9mk6cU7P+5iHjJE11van6f9mGGsZUaFpfZB0bz4F1tfSMx9LZ96v
	HlVay45AWPlBi2hLhKbgPGbPU4OIYb5rvcN52LXjomRUcsT5f5X0KVc/wiMHOH7sqJqI84xpOia
	Pwzrh2/yBsg5atg3Dt63oG7TjCNOyFJtKaB7/9DARN83JsTRvGNzkdfQipRvTKq8yL8mSx31nNN
	I4HkBH9D3ZfiBaYquFroY=
X-Received: by 2002:a05:7301:607:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38b27a6d4e2mr6772873eec.11.1798004594551;
        Tue, 22 Dec 2026 21:43:14 -0800 (PST)
X-Received: by 2002:a05:7301:607:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38b27a6d4e2mr6772822eec.11.1798004593925;
        Tue, 22 Dec 2026 21:43:13 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:13 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:50 +0530
Subject: [PATCH 05/22] arm64: dts: qcom: sm8250: Add OPP tables for PCIe
 controllers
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
Message-Id: <20261223-qcom_pcie_opp-v1-5-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
In-Reply-To: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, mani@kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=5234;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=DWhTEQbvjtpS4oXa7maespDdGxWwVLGFTKEmecv37fU=;
 b=0k5CM53YVl9foHrjHaRMd1faN9ajX5mjKb+RC6E1RQChKKeiFSgW/3REvL34ThFA6Z9p8y4Zp
 Usz8mqPeU6hDc7hg6uo2ZJGOefq8pk40u7sTQQ7jpYKw93qyCuos77x
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b5f73 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=hNZP5i6h11z2s_4BSHIA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: 2BQcv-A0F6UoTKkhlhFI8DUfiJePmEWE
X-Proofpoint-ORIG-GUID: 2BQcv-A0F6UoTKkhlhFI8DUfiJePmEWE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX0BypabbV2xDc
 Vunuun7QB1fJS+8rtRnyrlhAeNJzaUypCrKMtN8G+h2PlybTJuZIU/yb6P/UiHmlx4p0o4GhJpG
 KxYKk7i9149frXK9S5c3cB55nPR4N50=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX8PRXMjOENkvW
 vgKmJvz4SSygfVKtT2U8LF7JcjD2ftNzvgx/XJzg1JqJJ0N85Q/OY25yDlhi9FK1ljjHNjlxTt0
 4qVmbODYQusXnieLSGlv5dKQNCVHgIq4xM9Oj3D6RiSB7K27p5tk/LwFA5H4zJJbe7J25ENqJKz
 xehgBlfp+XucEASX/nXhFsQ524g4g+/Ss866K6ivznpG7fOxbHMNApIWrEYj4mw/vQavv08KAF6
 aoz+Lni5OGBWJdu9+Hx95RjQ9mKHlyc7ZMTcmaC0W+VFVqArhTrffa7BGb8wvFcQPOFZNAQHr4u
 ajrmy2yWRqMGqoXsDGzXKCPRZbaPS0XvQQOIcvSEa0l3vk2Tqrh6fY7dRQ3fYswBx8G1tBwXJk2
 BYUrw81lbgNDHlxML5O4jSv4MSmTwIEdX1qElbjt7uqh+ubDIFkeGVKURn6xvKuILukX7Y3qD8R
 fgnNu5jLoDvqVSWt4UQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add Operating Performance Points (OPP) tables for the PCIe controllers
on SM8250 to describe the supported link speeds and widths along with
their corresponding power domain performance states and interconnect
bandwidth requirements.

These tables allow the PCIe controllers to scale their power and
interconnect bandwidth requirements based on the negotiated link speed
and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 138 +++++++++++++++++++++++++++++++++++
 1 file changed, 138 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 28101b7c68a4..180a2b4328ef 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -2152,6 +2152,8 @@ pcie0: pcie@1c00000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <1>;
 
+			operating-points-v2 = <&pcie0_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -2221,6 +2223,34 @@ &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
 
 			status = "disabled";
 
+			pcie0_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcieport0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -2279,6 +2309,8 @@ pcie1: pcie@1c08000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie1_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -2353,6 +2385,58 @@ &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
 
 			status = "disabled";
 
+			pcie1_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -2411,6 +2495,8 @@ pcie2: pcie@1c10000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie2_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -2485,6 +2571,58 @@ &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
 
 			status = "disabled";
 
+			pcie2_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;

-- 
2.34.1

