Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004604;
	b=aSczRBFHzLFAt8Dh5wcshspz30IVuWs+Z8k4/A9/jbd6Bvvp8N0VIXa1goCJKCqVNzIp
	 9Rzw0rrt2gxc7qZ3mVzMeaKaLmk3jOgmIlLb4x9O968zob9ApI63/G3DaWSuXQuv59xcv
	 qJrO1B4f9ZInhpLkfI9OwCIRpN/PI0qWcgqwYjS1BVu8Gg/CVGgTBBvTQWOCeHqirYD0d
	 EKOL7s+zhHu5JGxRD765OsuSvd1+B0IKb/qz/WIqPZ1Uzq3/jcDQwiC2+e/2SP+sYOedn
	 6KpCVwnW79alpq9X2/aaAN5u/lPC2JFPTFfqwCJdxsbASiWxVDOZbYFm2XSh1xLDf5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Q0/yRiaeRp+9y8JxGCLqJv8RjjZf0imYezML9sFredA=;
	b=mbRcGVEQqXhF+vB9XVyG3HG9kYG2rMvjjvMdx43YW7pUnbqtlO9UuF+BoCrjd9USe8RO
	 DObiUPiClz/plrqtSfme5ZuBOj0J7o0oOtQNOZsyl/EQUH8OEcf9zu5xETsF56wgxtPxM
	 imeFJrc1ArbAm8jfBkM+TYxZMeMUbVAM0cgM95sq71iTUL8GOV00zZIgeJrSM5Stu7xxF
	 nW3jqI5f4xgQPki72HB/Url787+LxtDjl9IjXDDm78CBKa2UKp8xwtL7uZrk7R24lSA9r
	 zQmL5505paacbfDLk5WY+jgZdEB9a4RdPHx1u1fyQKempYEtHgOOgMna3f3pO/zZHSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZT2i9dPe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=idnkkqpp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A057606A333
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A057606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZT2i9dPe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=idnkkqpp
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41dG4507362
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q0/yRiaeRp+9y8JxGCLqJv8RjjZf0imYezML9sFredA=; b=ZT2i9dPexBegngi3
	l3yDF8X4VLZhnK5p/yeSBbEBVidvogtbyaRwEpq3W+JYf4maX2EWfFbQ91Ky8JKI
	DngGYS9flOY8oQ89G93dM8YyMT++ky+9QQPKrQjZ0xNQmoP4UYGWRED3JbBzcYMa
	OpfX0hiHspElGi3z4djv3kCR/2dQqXpK9lacjP8NdfaoacTEKqLCij+QjWAGbyEL
	rxfOCKehvNNAigaJUfiy7nWpW45izbkaMhGxgrpL7XUOwYWr5ZYv+zONHh6bYoon
	RkBQm1l1eu2lFN/nTp4YM3pkdihIeeJoe+LOFUJb8MlR62Rl1llS85b603C1Yi91
	Kd4LfQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc43rkk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:23 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-375bac6bd21so1637204eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004602; x=1798609402; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q0/yRiaeRp+9y8JxGCLqJv8RjjZf0imYezML9sFredA=;
        b=idnkkqppAtygpbT1DV8a97mHPaZqnLWZxB3fF5j+zqphjNo1dzKPefEb+YvDraR6yy
         wFACfC2duehPu5ueYgyeuuIqAH8lPH3IU2FMLon0ZxpGpeNNjOYPFtVmp9EnIS3CeQb/
         v2JqkrX8QiBEHdaFju4rLe+fkMiuFrcGvyn9g+KPgb2+nvLj5mOiUaPJ39gTJmWjLF9D
         qCAsnR0m2JL8i28t6pldVXGR5PSQjpGX41rafMgrzp5d+tpmXuigTXaycm8DDMQsTCT6
         X87AtYeGX0wZglkY+t+fCjEBYyPdsUnDPeACAlHSGBprMVocp82cUfIeu1N4rVTgSCu2
         Q5Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004602; x=1798609402;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q0/yRiaeRp+9y8JxGCLqJv8RjjZf0imYezML9sFredA=;
        b=2VlTktkfryuXGpsFI0a+wy6f4mxdI8K4pm3qufD9s6BT3SFuFaA/bdQgqNfjs80jFv
         4634NDISsoS3l8DkHZhZZcuKdy7zfGjYTHgpxklb2o4DVPwuMxNnptEAL7lPrlvIGUYv
         9DLzjhEIrf5jaJmyGh4vLhU8HDGvkzpUp6uadikuhlOnYIvJ/bHywnyR80u/er22R4g8
         hvfou3b7pbfyxDrws9/6fhEEIRLfG3oCQaqGKizXuz9h4y2yg7DZ9By/BCUVYIZfPOCR
         UgbSZKJ3CiaeKHaZKJQ8iO15XcWT2m+0myH+pqtYWK/x80+8ND4SiWv4WU31ouqUaOeq
         Nkag==
X-Gm-Message-State: AB4q+uH715VkBj6cR5bINqxTrReMiRplgvK/4P6Sh5GzWAugWjvSkqXX
	yGvSyYZAr7E7JS/FzUonJMHGDMgVyIg8exnGeXhGEXtASCT0P+78JYlvM49k4B3HXFm9F4eQx12
	txAl6KE0HhZHpUd9H0TTedTgHtlsBzEVtsJPnSZ4xBZbSR1612bWloaQUh4NCtorAJte8
X-Gm-Gg: AZFdTZdD+VSR+W8IOJuQWcLRdugajwQOtFa5ePlat58pZn88qRmt/BJh/HcR+WrBoOn
	OJL6LvSMhoZts8zeegji5+HR1sg3HLKRg9AD0FN5ilvEyNypyYvTbiIVOIxnoJQJqLoHs2N3NlX
	c/Jt8iTcIticHOas1rLEoSBC3azFYdullksksEOnG8QD8qT53x7GindACkzr+jmKNXzH8hZD7+D
	uWQpgJJWv/pknEOUP5YsYckxfCRMjUtkHnM+gBNqjNJRwEKeRW080WpQpMMRJrt6w0l9ZQIvMb7
	npsJKCr6cX6wBgkIBIty3OXn8cwMb53s62poF0/iFuX0Beek9vKst9pwsqJ4LbVKQpqmGGNlLFb
	qLTxFm9U4T6OY8gZZK///ApFdZip8nm6kZhCaTNjLlFh3FCFus9WsYKbrAudzcwIecN1X/g0/C1
	re2Vhj0MK+GA4S9VD8zCM=
X-Received: by 2002:a05:7300:a202:b0:38a:c2d4:6025 with SMTP id 5a478bee46e88-38ad4a71408mr5546286eec.7.1798004601977;
        Tue, 22 Dec 2026 21:43:21 -0800 (PST)
X-Received: by 2002:a05:7300:a202:b0:38a:c2d4:6025 with SMTP id 5a478bee46e88-38ad4a71408mr5546252eec.7.1798004601468;
        Tue, 22 Dec 2026 21:43:21 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:21 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:52 +0530
Subject: [PATCH 07/22] arm64: dts: qcom: sm8350: Add OPP tables for PCIe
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
Message-Id: <20261223-qcom_pcie_opp-v1-7-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=3576;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=B6PkwJ2kNiHSad/zwZKaKXTlnElRqEgaY/Q/lzV5/dw=;
 b=exZzb4k4iT+IDE/YQ8K4XK9s3MsuOevZQgQbva3Q5W9ZaQ/z6aziN11luWegoxmIlXDNDTJ2X
 TC0nUy0FD1NA2VuhruUYVuNxEMcjwtxzvNOMchHW1U8A2iKyw3V7Vyf
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: fAdwGKSRtYiWpZ9jApIOvrzHCB03vyXT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX70dABIqv3GJm
 ushadOr6pqrVPUEu/Ysl33a6ME7Wne1iXQg+39pbIV20KR4araNLBzGrdHjcONjMRKh1I4M23zM
 JjXS46u9q64obJ/0rvU14tZaJwssvjfaPM6TohYmD61AkRZr3TVHldryx5ysQ0GOAZPtOgAjII2
 gslbljofxLLzil/MKfX685jHqaLreRzPwYACEZhYs3wbRX0Xf+YRrTsGQ3PO+qJPZkbAcSXzG50
 ohbSixYCgrxnNFOWCtotiuV6fJtTVZZSOetTmWu/zPnhYb5FSDAJIF3DtLGIWaua0c0GrjoiqF1
 aDfnPEgxdfjVsgXAUc2F9pDCtrX9cfImFg7x9L3msulzHKpkI7+JEWVKpc2ZlQv/z+HmQbmsT4T
 0+XOwunHBEW+AS1Yomg7mHpNjpgp2UiiR/lRIla3KSfRmZG2ZTJ0DEYPtZs3WuxLXSqTnJj3wJi
 TJZebX8XBHtQQpGAWpg==
X-Proofpoint-ORIG-GUID: fAdwGKSRtYiWpZ9jApIOvrzHCB03vyXT
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2b5f7b cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=qQkGquXN9PvF_GGjQ98A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX4e+GCQqt+zF/
 jaG0Ev/ZikjhxoEWQbGDt0v4EXN6gDI/c6kOPAKPtOzPQFTKs0oE50J5HMBt+oQ/Tpmfbs7Z54s
 ZHxc0u04w6/RU1Kc6EQkFvBxntyR9eI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add Operating Performance Points (OPP) tables for the PCIe controllers
on SM8350 to describe the supported link speeds and widths along with
their corresponding power domain performance states and interconnect
bandwidth requirements.

These tables allow the PCIe controllers to scale their power and
interconnect bandwidth requirements based on the negotiated link speed
and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8350.dtsi | 84 ++++++++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/qcom/sm8350.dtsi
index 73b6b8d2d8ee..0e06095c4e24 100644
--- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi
@@ -1528,6 +1528,8 @@ pcie0: pcie@1c00000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <1>;
 
+			operating-points-v2 = <&pcie0_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -1595,6 +1597,34 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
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
 			pcie0_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -1645,6 +1675,8 @@ pcie1: pcie@1c08000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie1_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -1710,6 +1742,58 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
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
 			pcie1_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;

-- 
2.34.1

