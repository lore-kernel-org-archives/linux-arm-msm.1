Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004635;
	b=zDE532DUGNabI3LooWU6bBytxp+y5VGSrQeJznpRKvlu0NVuTLMflgWzja9mvF7h+k7N
	 kCle8VaoEU4PkrIRu7Z2hMHVQ+2JZlhXmBmAeOH2DLXv95AtLQ9TPPDb3iQar+2PBFDF4
	 /wO+/xKB41qPSXhzHk81iZ99MMTxxc1hq6oeSepq7sYzIYWDK1W2877QpbxLW/kFmDze8
	 DPV6FAKkKYk4ScnW3phJN+HmFzN7014zubZGFu1FRiDZgfmMEj3QBCY2ro6e+TNlNBurA
	 By1W+sp/TPQnNGGyehqz20rOEoJXHpPiFt2+HWGBgDJWa4xFicLsAizWRugQSFSyLpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MS8jgmzfKpzxxmsGdHDgSOY6a94CSALDuGOXiRCnH54=;
	b=u/33newiru9SZTqRq2olcbHJ+OZM1+2+i9Vk2y9QtLRdVVLsr3eEe5eEfhLIIzTS+pgz
	 qBRvkXtZgww6279VCQAlawvofxHcWlTNHlu8/SVem6YQ34FoHvAn1OSi/xoSomUSt+SJR
	 877ZT6RybmbryOgrYZVDZMnnHAHS3GuCpXB9odUM077qDOG5/8CLjPxf20vu3t8+Bx2pF
	 Ooy2Wle1dCvm8VJJxPZD7bZ27cMAImEcUwBm93oo5BJ1O/afVD2OaUpiNHLH4buiazJb4
	 qhxLGA/jtzL9KCGAp10ZvVWrBmmSfYCONZtwQVOY9KHlCeCi4qeQxfMpboFXfN0juZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZTsK6GT6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TX7p93Ao;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F26606A334
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7F26606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZTsK6GT6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TX7p93Ao
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41GqC2288320
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MS8jgmzfKpzxxmsGdHDgSOY6a94CSALDuGOXiRCnH54=; b=ZTsK6GT6QQZe/39S
	+Lg0HO39xWuDBmugtzguIC43+Y+AIu2cG+G497BiGT6AKsVbzRYss/4B+v761Keu
	5aMrMnAYmbTos/YpAWeC4Bd5szODWi3ojqVFUnNlpixws5Oh39qvPEPjEfw1jAEk
	QPb+sa4zlVqNE+87TzjkP9vC1HaVp6KOIGbibmr9cppoLZ3+UX66XbwyWF4PzatN
	n9ZTkZ9Ue/RHFGboeKlDW+YnzfGAyfolzrvrLD/yULjdBlxZ0OeNavJtgo7vVNZ7
	x0iKsG9AStwx4ECU8B4SZn5WtRgjkRXbrwiQGAYbdz/j/+O3IYLTIcETzZxRSIFu
	uDCqmw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5rd3r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:53 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aac41160eso3501809eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:43:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004633; x=1798609433; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MS8jgmzfKpzxxmsGdHDgSOY6a94CSALDuGOXiRCnH54=;
        b=TX7p93AoRjluDbiiD5PfMvrD4JrXk7YGckYNmdXMcg7OltuvVQYK5UwWURxugYrqSf
         vA8dz+JZ6RJlJ0o59oDxuLiLbZL/c58sISy/CMp18ttXhmjdgSTG82ZQzdIIhHYCKoFE
         if8ccjiEQkjYlKzOGhJm8Amq2UF3sS8+uK8CvrMo4N7tEBJ5s8BxjFUvTs4PmW2CXkKW
         bZnsJ+7H4EjQSaayMi750eT3zhkRkFdqFDaQT2qlhpaJqseIW8ObMcV7lNBSFDOt9kxD
         RGU8923IR18SFIvhYQAICX5OEfhwR2iqmQFEmtIehXBuIox22jau7M2ihYgBbecbGW/r
         fwlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004633; x=1798609433;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MS8jgmzfKpzxxmsGdHDgSOY6a94CSALDuGOXiRCnH54=;
        b=YY+x6emnmuCPgeceqgT4VSBw3W07PMkL9Pn8kswtCt8cB7Fp1hfDOjhIHcXFU2qQa6
         kJZ0GFkL438hFFpSlwRk51rTKfeujiVModLEH9ZraPWeo+SWYeOjtuvJl4Xj18yTN86o
         p+ynE9Nq0iOp0sX1MFLK6QoyhtpuzqiQuNozo97bCU7ceev1x6KDJN5Meqp5gzQ68ZMn
         196r1V4nsNIVq3aj4pVb5oigmXrADo20bBXNVC+iEkjSEM0WMmX109lW8+aZZzU7AIQE
         0jltbTOsmt0NB8x1OVQ6lbt9PVUM4klqs73NiC27NpmR59JOJohgdJs+Vgvm2CnDjFPH
         mFFw==
X-Gm-Message-State: AB4q+uGbGgNw2PRoqsqAg23htaEe8U7rcjqd7+4k0fgmhODOUz36aL8/
	NZULjPMxF1uzctkPHLQknmN8CPP0i5rro9KqbpG+ali0pjqVy1EB1latV3nZGEkbMbzODPp2liK
	X6wognp7046yOBI8w0SnrOf98TeA3Gi/y3MKqmOK9p9/wQ2xdlXKHzQgkZ8hULYGyTahh
X-Gm-Gg: AZFdTZeTKNFnxmAJZhHnm80ZWrYiAjp77N3PVS3bNWLFn15KM/MDJxWCdtyLf9gJQOj
	nkfuyXkBEI9eirzi5sgO7NsmMq16InDjqsIs/RWFoE06B/DM9U1eCtHdajaNx7UUlUeAhTW8Rk8
	zhBDQYB8f5bmNS2PuvAIZMIbDfaO6sk7GuWJMV7jUPrbiRgaz1VLEix7K91mkFbyKOR7kd731TT
	JELQ7Q1ed4+E7cHlVKecErXEFcd1s1IoaG4B8u/jKDYzy5Nvos6cpeq6GYasESD1dw7PnpiOHEa
	BDYPyjHI/J7u53UrVLy8KOBDnvNMZokrgFw9o8wZe5ayaFUhiYwOKXaN2936EgVi6pNc9Jb5azf
	4rb/htox66NS/QxzqSI9MU1j5uOEKqvjiOwhkDqxttE6zFKDLAsXXBQF++f80gqVFYS67frayEm
	hpDpTj4sDzVHMucc8AYXM=
X-Received: by 2002:a05:7301:5f07:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38b2783ca19mr5909123eec.30.1798004633029;
        Tue, 22 Dec 2026 21:43:53 -0800 (PST)
X-Received: by 2002:a05:7301:5f07:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38b2783ca19mr5909091eec.30.1798004632472;
        Tue, 22 Dec 2026 21:43:52 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:52 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:13:00 +0530
Subject: [PATCH 15/22] arm64: dts: qcom: sc8280xp: Add OPP tables for PCIe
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
Message-Id: <20261223-qcom_pcie_opp-v1-15-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=10020;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=z0g1XtzgLPrDMa9IozhJedc+rHuYs5rB7Ivv6bxglBM=;
 b=9Kp2uQyMwY7mP990AfucKgtisvA7NQd4pNJE6mGt/VoOiJqafvkJF9ai4oM6wSp7y6f+XRTLQ
 kqv0XBMpSjiDrzxzyn3/fggbAVWl8CKQ2RCYZUmzEhLn7DDhTXg7udE
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfXyAeFVETKpoQR
 RtFKBwwt42H71tsvX4jDDBCsH0ZqqV7BTCDXOQ3EJr9sg4uiLWSWVjxZ07i27sM9tRwlvWE9eCB
 5zxVl7EjnuFUcI+AEz3XXQ2I+Lkw6XPwQ4GQgUre6LYvjPwFaGK9VG++jWD7cDtFQPw8AiBMJPN
 +rWGw5kxSSpB37dtis0SLpwA9bEaD7229NBN/mr2AXEjL71HkaGKVobV9gar+EA+2Wbu16YLQ6W
 L2m/NKN6Qq/V/U584Q/70RC7Y5T3XBlh8AeHMEIJYAfdq0ZyW6TPIZHzvpWOqv0nlkF5Of6kD2i
 UBTbMaH/sFyRzhssowSqKT+Q0j5ZgvKxKVQowgaKhr3F6YkkXdPKgTBw6TIeNP8zHE8cofFdvNt
 SfXnrOw6s5OQepNWdJhBhMqAWQBSgJ+B0zB62JeZzIqquJT2ixzO4UD5mZQhCtwZWXMFtRdGqxE
 wBmYUJt7MFWrit6HnqQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX1GVjDBcD1gqA
 PjStiTZj1gCFJeqLhifMWupqN1OZz2cxPGxxKE3Bcq2IqmEGSIM56chdwVos7f01NVg06FifySc
 lAr5VVqNcsRvqAoRAIwA3pK2t1bNFLc=
X-Proofpoint-GUID: EWYWg6PRU9kIR4tJvFREQQ1XJgFb4-2X
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2b5f99 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=0YZnkYH-Kwr_kGOSl84A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: EWYWg6PRU9kIR4tJvFREQQ1XJgFb4-2X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add Operating Performance Points (OPP) tables for the PCIe controllers
on SC8280XP and SA8540P to describe the supported link speeds and widths
along with their corresponding power domain performance states and
interconnect bandwidth requirements.

These tables allow the PCIe controllers to scale their power and
interconnect bandwidth requirements based on the negotiated link speed
and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi | 294 +++++++++++++++++++++++++++++++++
 1 file changed, 294 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
index d17475c3e66c..18af376b21e3 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
@@ -2175,6 +2175,8 @@ pcie4: pcie@1c00000 {
 			linux,pci-domain = <6>;
 			num-lanes = <1>;
 
+			operating-points-v2 = <&pcie4_opp_table>;
+
 			msi-map = <0x0 &its 0xe0000 0x10000>;
 
 			interrupts = <GIC_SPI 141 IRQ_TYPE_LEVEL_HIGH>,
@@ -2224,6 +2226,34 @@ pcie4: pcie@1c00000 {
 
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
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie4_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -2287,6 +2317,8 @@ pcie3b: pcie@1c08000 {
 			linux,pci-domain = <5>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie3b_opp_table>;
+
 			msi-map = <0x0 &its 0xd0000 0x10000>;
 
 			interrupts = <GIC_SPI 145 IRQ_TYPE_LEVEL_HIGH>,
@@ -2334,6 +2366,58 @@ pcie3b: pcie@1c08000 {
 
 			status = "disabled";
 
+			pcie3b_opp_table: opp-table {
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
 			pcie3b_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -2397,6 +2481,8 @@ pcie3a: pcie@1c10000 {
 			linux,pci-domain = <4>;
 			num-lanes = <4>;
 
+			operating-points-v2 = <&pcie3a_opp_table>;
+
 			msi-map = <0x0 &its 0xc0000 0x10000>;
 
 			interrupts = <GIC_SPI 312 IRQ_TYPE_LEVEL_HIGH>,
@@ -2444,6 +2530,82 @@ pcie3a: pcie@1c10000 {
 
 			status = "disabled";
 
+			pcie3a_opp_table: opp-table {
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
+			};
+
 			pcie3a_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -2510,6 +2672,8 @@ pcie2b: pcie@1c18000 {
 			linux,pci-domain = <3>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie2b_opp_table>;
+
 			msi-map = <0x0 &its 0xb0000 0x10000>;
 
 			interrupts = <GIC_SPI 306 IRQ_TYPE_LEVEL_HIGH>,
@@ -2557,6 +2721,58 @@ pcie2b: pcie@1c18000 {
 
 			status = "disabled";
 
+			pcie2b_opp_table: opp-table {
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
 			pcie2b_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -2620,6 +2836,8 @@ pcie2a: pcie@1c20000 {
 			linux,pci-domain = <2>;
 			num-lanes = <4>;
 
+			operating-points-v2 = <&pcie2a_opp_table>;
+
 			msi-map = <0x0 &its 0xa0000 0x10000>;
 
 			interrupts = <GIC_SPI 86 IRQ_TYPE_LEVEL_HIGH>,
@@ -2667,6 +2885,82 @@ pcie2a: pcie@1c20000 {
 
 			status = "disabled";
 
+			pcie2a_opp_table: opp-table {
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
+			};
+
 			pcie2a_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;

-- 
2.34.1

