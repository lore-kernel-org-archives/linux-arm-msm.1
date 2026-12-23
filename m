Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004608;
	b=HR/ZxoyLE5cHHhujjfur5CNEhYrf5nfcz46vOCwyowEn9lFHw7c/Xh68gi+Ea9RUe+sa
	 SgG9fOt7Y2SAb0r81Aj5QxVFaBzIpE0e2WSkGMxzEvjeSzi86hjRBBSidegFz3jPADrTX
	 jLuXiuIJNJm0XRaOeVDKWgRrP3R0Q1sRkS80gwY3KdJxak8PfQPfW8mGn5Npl6MPpxaG5
	 N+T+mtnVsiXwndtglsCWSYv4jjkPBnYyfIXq8can2xKbX85xwXsMaVZZBcsVOb8oznCwP
	 pytPPTd+QF6S9nQ6ILO7VTuJRs6H4j7aBq2hdgTX2HBS9/vaurWf+HgmLOj84b9zBXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004608;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YiiUiz4EwoHb5k0u/sXheQdJDIT4t7RKupFrUiRRfsw=;
	b=4+WgQ5eFzCb6p6Vp2UN7greRiUn1tfpSgEXh6cjYt67KpqkfdtuRJIxLOMALodHfAH0D
	 275AkTetlcbQ79x8Xtch4X9bCOt1AM0XNRi8UkZu21lxRW/AF8jIyUE8a19+Dii6y2tNg
	 Ld6oTawlQ+wJGu+RW7OgJXd6coe630AVBbJxuN8mTCkk5B7+N13CvqtJswAeSlk6xM5Py
	 Xv0GBP8Z8Bp5ZtGDTEocK5VuqCVRppkIXXQdlQPKhDBDQ0pauS4hRwydi95t/hDysEgHO
	 xuW2BxedFqyukp/1zCEzzjNflXbt7uwMd/3zFUP5+7B8CmP2qDWvziRGiz7hwEjc01g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=orCYAHFZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Li5KWNem;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACB3606A33E
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ACB3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=orCYAHFZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Li5KWNem
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41a4B3123263
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YiiUiz4EwoHb5k0u/sXheQdJDIT4t7RKupFrUiRRfsw=; b=orCYAHFZXpVtBmSA
	fPMKtbbbdy85+d4JmpvUM2DreNMG1KGt0qnVJTOPjbO6QXDmEV0Y/+rUgWCqSPLW
	kNebRpjv7PUCpxqymo6JKYebq4igWv8T+hD6X4tiNRveL3cKm6C6z1e9o7YCetgk
	2ubl9OqoO+D2LBxhKQPRpgot4J/9y9RduJZ71KtZcxo4ns6lPz0ArtRCmPqQx4+D
	Gycsq+tEdW5wbRPCgXuMZT9VOiQkqOG+GxPW9lK2qEiFaEI8LMfmkJctEQuWcJQa
	UzjMJeLw8yMjCpu1rR2zNBC7aKIpDiTZV1Pz+kQBW5K7F/JMnbgun+l3Vx7QTMfX
	Uiugug==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp0yqc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:27 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-375bac6bd21so1637252eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004606; x=1798609406; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YiiUiz4EwoHb5k0u/sXheQdJDIT4t7RKupFrUiRRfsw=;
        b=Li5KWNemFzIXfMXTNjoRPHnd6k2GsZ3SQje6zxesnjaA6A/sdZ5cJ8QICW05hawF0Q
         zy0kCpBK4RekptkykGor+fN2bVW7do3wJhYrftaYCwf2kdyS+3b43HdbPvIVq9eaOFjG
         hpkGnO7Uf3EHgXCpm3GaH+qWw4d0mOpBmAAYzN7cf2r+lPESzXNZDUmZyRJXgTSXPbZC
         39cdHy0DXFqJGplm4Es+znQY1Zk8WXh2ORePBTPDdVEIZyX74cxuRmmYzHvIbxZyhkdf
         gs9vj0ECWioEfEgvzmNSrnw/BjGk0jAZ9R4Ap5EqFZQmyrgOcXDeorW6uj5SPT+DB7I2
         k9XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004606; x=1798609406;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YiiUiz4EwoHb5k0u/sXheQdJDIT4t7RKupFrUiRRfsw=;
        b=21/ux6t2bOv0CakaKPhsfZJ4aO0MZzDqmDlJqSEzFq08MK3hnmt8ejO1Yhj3UdUcUl
         BN9WotEz6lrBogaB86JawvIHbYk77zB/C1eoJETh1b6jOWOUqPTDzc+RQT8PudQtGBWJ
         5s50qU/BLe62Gg3hDrn9UQlq9svc9SoKaEf0NLC2UurtF86hru+vyRzGzVR+isOHkBwy
         fq4NdoE7amFRMWn4DwyLWGmniDp+3vJamy3gyh2StvOgppBiHCdXXkQE4JODaTzW7on1
         /glAAji9uv8eR7Vu1tPyxoaX3/PRA8oMVHnoHc5Z49TGAyz1ycBlZCt+C2qvWgAUE5ES
         aXpw==
X-Gm-Message-State: AB4q+uEMz1bN5px76BLf1QSNlMW7wVDpM9wmQaoNR9RWB+whY5uwoYV1
	XW4YTghopbS3ZnzY2wnNJA5iBFTwCZwuw1wl8XLx3WJyc6zrrITXpN10AUo7TMQ/kpiksEtJoyI
	fV9iK25vDNJGqfoTki5V8WHdc6RNmeD1CiDhEtEiVt57aopLFBJoguIDp4pcL77/awrWW
X-Gm-Gg: AZFdTZcQLzjgzwTqja8W5MgZyhB4AD6Iv2XPNgwbgyKEsVhGhIBJUO8m9IATEUIJUc+
	MwHNBanXRNPCHIeIdM+mRaIkm35TvZA0mc8nmSj+Bil16WRhB2MkjAkchGnxQLwYiJAGhO2uKDi
	oe1jypwWCTwSeubJEXMdotJBJdr40K7oZHvmAiqRW7a6EPDmPpiKB5KQ8LEeN9IRDEWAWeF0uCn
	VgpUMhfq0Lm7PbjGljZuVJp8ujjFu9h5mEeGzLm9qdrknOhLvqwDvcu2i7dri4/v06YxZt0ip7y
	rbi/rL83faVXvK8MKW933X4OLojGlT7wS9j7Twhd71v/y1t9ywieYaNaYWMaqWtKyO/YJ6t1fCM
	kofH+/Mt2DtM0a0K1Npd7DgFZ/XuaPdJe8c94RWJ3DYICB70eqtnIKKKM4acOhZ7WLB7RW91YEP
	7c6DKBWJzLH7FgYBLdAfk=
X-Received: by 2002:a05:7300:d51a:b0:385:5ea7:73f with SMTP id 5a478bee46e88-38b278dc714mr7044509eec.7.1798004605792;
        Tue, 22 Dec 2026 21:43:25 -0800 (PST)
X-Received: by 2002:a05:7300:d51a:b0:385:5ea7:73f with SMTP id 5a478bee46e88-38b278dc714mr7044465eec.7.1798004605316;
        Tue, 22 Dec 2026 21:43:25 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:25 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:53 +0530
Subject: [PATCH 08/22] arm64: dts: qcom: hamoa: Add OPP tables for
 remaining PCIe controllers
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
Message-Id: <20261223-qcom_pcie_opp-v1-8-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=7320;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=wHiA4NcrPs2BvY7pgVzE3x28d5VtASGPJh5Is0SCaU0=;
 b=x45wB/YYPSp+chqRlmnS6EmnzmfKtKB0EN/pwUmq1lnIx9h6qN8foMTyEusAy2OYL4pO6jVIr
 TUpjRq8UiA5Dm9pVd/qEv8nenJSW1BBRjbFK2/vY2HGzRklrJEETEBA
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b5f7f cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=j0m9MIvjZv25iVnU89AA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: 5eZT1FHorF1EpVyPLFiRfEKJzadMm-oA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfXyKS9HY/YzeLC
 QrYI2qJs1aIUmhWJbSYxWz+4iI6JBlSH3LNcL/HsZWMB9pwfHeBQMZ7vvXtf9KTVV+Mu/greQKX
 WP2SoK6xW0hXUmgCmhEqhiPWKrP4lIg=
X-Proofpoint-ORIG-GUID: 5eZT1FHorF1EpVyPLFiRfEKJzadMm-oA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfXwNbwXTcSh2Tx
 1VyPSWIRRDp17a3HI4pJ22TfAdnebwmvrp3R/eqD1rW3JGzjdgCV0en7y0X3B3gN3vaNvAxMF/f
 sa4b4PGSco1E4ZcIaRKDIFLmNbAJ6/I+5+v1LjNxjdBISzSa4fJslIpuC3qaZ6wXz1oHKc71Njt
 I7XWc8rWmrbxHGBeIxAVeRgHa87ECP2lvegypoC6Qeg9oPo/RPP5QyMN8B8pv49+wx4ZZtaiyQP
 L1W6CkaqzqO6NwzL2yT409Qvqs+cpTWmRXBIhcRIauhxtl9R7Jx/Y+CtotM8WCJ1aMFGVvfLtOB
 5APTmS/VDADodM9jMJCLuvJwubpSfwk3JoeuMH0ac5nS9j6R8bBSkXYoHo7bjrez+wuz0/QktLo
 lGJFgAznHkV7/dAclY5mmurgmq867D6M9hWNuAxGqu+ILshFDqX+mYpYCClbIYuJ+yLC2Ypar48
 vY9WQJtUHq0oR1A0YDg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230020

Add Operating Performance Points (OPP) tables for the remaining PCIe
controllers (PCIe4, PCIe5 and PCIe6a) on Hamoa to describe the supported
link speeds and widths along with their corresponding power domain
performance states and interconnect bandwidth requirements.

These tables allow the PCIe controllers to scale their power and
interconnect bandwidth requirements based on the negotiated link speed
and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 210 ++++++++++++++++++++++++++++++++++++
 1 file changed, 210 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 48f47aa6ba3c..423635d62fd7 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -3457,6 +3457,8 @@ pcie6a: pcie@1bf8000 {
 			linux,pci-domain = <6>;
 			num-lanes = <4>;
 
+			operating-points-v2 = <&pcie6a_opp_table>;
+
 			msi-map = <0x0 &gic_its 0xe0000 0x10000>;
 
 			interrupts = <GIC_SPI 773 IRQ_TYPE_LEVEL_HIGH>,
@@ -3523,6 +3525,106 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
 			status = "disabled";
 
+			pcie6a_opp_table: opp-table {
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
+				/* 2.5 GT/s x4 */
+				opp-10000000-1 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1000000 1>;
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
+				/* 5.0 GT/s x4 */
+				opp-20000000-2 {
+					opp-hz = /bits/ 64 <20000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <2000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x4 */
+				opp-32000000-3 {
+					opp-hz = /bits/ 64 <32000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <3938000 1>;
+					opp-level = <3>;
+				};
+
+				/* 16.0 GT/s x1 */
+				opp-16000000-4 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <4>;
+				};
+
+				/* 16.0 GT/s x2 */
+				opp-32000000-4 {
+					opp-hz = /bits/ 64 <32000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <3938000 1>;
+					opp-level = <4>;
+				};
+
+				/* 16.0 GT/s x4 */
+				opp-64000000-4 {
+					opp-hz = /bits/ 64 <64000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <7876000 1>;
+					opp-level = <4>;
+				};
+			};
+
 			pcie6a_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -3600,6 +3702,8 @@ pcie5: pcie@1c00000 {
 			linux,pci-domain = <5>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie5_opp_table>;
+
 			interrupts = <GIC_SPI 94 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 95 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>,
@@ -3663,6 +3767,58 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
 			status = "disabled";
 
+			pcie5_opp_table: opp-table {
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
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie5_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -3737,6 +3893,8 @@ pcie4: pcie@1c08000 {
 			linux,pci-domain = <4>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie4_opp_table>;
+
 			msi-map = <0x0 &gic_its 0xc0000 0x10000>;
 
 			interrupts = <GIC_SPI 141 IRQ_TYPE_LEVEL_HIGH>,
@@ -3802,6 +3960,58 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
 			status = "disabled";
 
+			pcie4_opp_table: opp-table {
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
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie4_port0: pcie@0 {
 				compatible = "pciclass,0604";
 				device_type = "pci";

-- 
2.34.1

