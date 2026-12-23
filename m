Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004656;
	b=OfcLZH3tY+9b3vjSPAEkwO1CDZYKRJE00HvrzFKnsugue4ehc03oXYBKxvdxJ9W/++Pa
	 xyA73IpXr8QV345DyGGvMVwFLfl7m0C4Bh6JQaZoUdi/WL/K51GI/wAf3RE5ktMJk9Dil
	 pb8X2CR4ytycOp2poisPnL9abXBlThs0ZG8gwUfYuS0htiCjzrT1CULa1F6pQ496u2Ld/
	 JtW/ltV3RXRaJUdOMlpktwTedzkzXzZVCShyxUlXA4QbcrBctMkmfD9Eg9F30SZhdTxbK
	 HVpvhP+lBw/IVo9IwlvhQ++tHb05+Y2RxbUy2CA0U6DgfUoWifFHZqRjA+3RnDk9q0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FOD1lpuYeUOuNIFZjKpr3EJnJ4xyW8FvXdkLgpmmJtM=;
	b=bzhFBHVPkWPgXEjYqAtr/5ceTADeavZLZ3vfGQPYrgUwYn9t+SDMiIrcZlzsF9iJhp/H
	 pBXxXVPvgJ3Fc0z4ecGfiYYk2xZjyx6ymqwg3UHKRYHdzvfSMtXPfy2fhNQzhsqmJQodD
	 npx7H5+WrHSTXBAtgrfAbB8Ac+80bEe7lOchuyYMCKhNBz/BjSl9t2z70y5kYvzOt9tlR
	 YZw56EoST/rXngu62DU2KJDxMhZ1d1Q+xM4DeTvDGnEBsIGPXaV8X9g7up7tSkjccLwJx
	 yCWKXiVN9wbGhRLjO4JaRvwYUv07c2O67dU6Omn2d0egGO3qgn63A0Gr1+iR9e8ZkPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VgymCDIH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5T7E0yG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 507C3606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 507C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VgymCDIH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5T7E0yG
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41SSB507229
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:44:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FOD1lpuYeUOuNIFZjKpr3EJnJ4xyW8FvXdkLgpmmJtM=; b=VgymCDIH31x8CbPp
	ef1ma0ivHqqG9FeZsDv/DXpAHHZJQ6WoxaXoTc0hdTadSKXwiEcc2cx+5Ff+3ngy
	uvMze/V2o4G4aQ5UNmsg+VfAo6ecowM9isR+kppMAIn79qSNJU1gtcGS3/tMe6Nu
	AldbI0jLoMdXA0DyLBqz09nSEf4NIDngymz5QSprvOtoLTtm89iyry7uvvBKSmZ9
	p3Zy+GFzo90/Bii0AertWkXAa6UXBYvl3iLErdf2MXWgfZpYNDCDZAY0e9C4b1gE
	9TmXqvg9Ho2kl4pPalbicBLg+wiOZHBtuhdkjlAoqoHZgAK6dyE7dLQdFg/04hVF
	7k18yg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc43rsq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:44:15 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38d06971444so800061eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004654; x=1798609454; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOD1lpuYeUOuNIFZjKpr3EJnJ4xyW8FvXdkLgpmmJtM=;
        b=S5T7E0yGlmjBhZ/kYrfGroXw8mCGjBszL0ZCj6BsubTtwXG8hukKZ2kNHNmYkYzK0G
         +8tvBbarvkyYgvknNaLXauIFfqKjBy67oIpa58BjUo9gc969Phrt2WNonQ1n+kidUqfL
         DclugIcvhb89pL4QGojk7NUyvQNdpad0Vsb9ivdVNgOnndISduvZPPFce2Ah4p/oCsxW
         W8mEZGpOjW05xvacioIWj7f8sLZmXSCrWiBwXxj0gnv5KkKY3FJPN6xlWxA7dE9GuI9/
         fexJVkUIisQxQGOgAyqsH9ArrDP32s8y7maLWLBlOEo5kRKKi6+43Ui/x078wunhDPAX
         lzig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004654; x=1798609454;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FOD1lpuYeUOuNIFZjKpr3EJnJ4xyW8FvXdkLgpmmJtM=;
        b=SCSC/IbZ9FECkxv7rkoQRvDmSTucG7tjQn3o/EUBvpwArGXJr3vkWln51z/iLK1B6k
         Rkv91gM3/uvda03RvUUhUqDvO2DzRLTIUIIzDofF3aVWlVM04n0pciSdADozoetPyult
         KqjLdP2l/c6cWeZx+RYZlAZPCUgfJHXeNLOYPSLVg9I8fEf0ACwXwiIAL8o2CS4NrpJI
         +6tLiWFjHr5FRvqcQYXfshsUsBBwZiMR4/zPl+Tlf/J/eoetdsn4s8Fh9YcG0z67fwDK
         5FSWxDwEkayqvPPJuopK2OWICjuXOQREHy80Cf+wC4hqB+8wScHVNllE7lxjWKpQx9Z8
         BuVQ==
X-Gm-Message-State: AB4q+uH9C668wFoER7kJGG9sEPvJOasFuFFX09jWueEqxW2WLMi4gOVk
	fjxZjMjjjd3z6dQ3SY9EY3ACoM0bmw4MgQz0BlWDiGcSXKj5q/6e+Jq4uLdrv51N8qckQxh02Z4
	SeL9I162dP704JASK9c8/8/nJ5A7SaLsSzM4Gj1sl8sVIvDSEVF4LnXgCKvx+snfYtyXr
X-Gm-Gg: AZFdTZcXiF/u7NfBIvnY/Xoy5QyOx41L5wsFYuAwyUKRCa+cdA4aQDbDsehzTg6y2Vx
	zSEypZwa5St+M3hWEcGMODe0mGTCLcC0svi/Mb3q4KXDNF8I7SrF9A6bR5RVvU0Vwz7YpBZvlNE
	5o9EKaFUfP9CdfuykxSbw7zij4p8OU1kxBiKywbfKgnOEnuCQChmTHA6nq7rDwQS+mgkq+vkdAe
	fNbvrcz00oQ45wmRO++9PgFY+EWm86XHdAzq1toEaXGTMf5bUi86S4cd5JGapuDFPExQZD9oTt8
	2LoALPIqD/XHlZi1n5gb1iD5zR23ypj3WeYF/fcFHqnrdvQkbua7cdA8MoFXO+VVkrBH++1Gqp3
	qjtofXbphYRpmIaPKxUzLgHWB1hKQxaY3b6fz6tZEMOelMGe6pycS0ZZN1lHm2c6vJ6tgtqI/Kr
	XjGOkih7A37xCh/N2Zlj4=
X-Received: by 2002:a05:7300:a94e:b0:386:a193:7eeb with SMTP id 5a478bee46e88-38b27904de0mr6088541eec.30.1798004653429;
        Tue, 22 Dec 2026 21:44:13 -0800 (PST)
X-Received: by 2002:a05:7300:a94e:b0:386:a193:7eeb with SMTP id 5a478bee46e88-38b27904de0mr6088411eec.30.1798004651465;
        Tue, 22 Dec 2026 21:44:11 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.44.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:44:11 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:13:05 +0530
Subject: [PATCH 20/22] arm64: dts: qcom: sm8150: Add OPP tables for PCIe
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
Message-Id: <20261223-qcom_pcie_opp-v1-20-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=3556;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=0tR6VAeuv+FQcs+sTm3vi/Qo9wox3XlIcI2rlD+2OAg=;
 b=xm0DCxJxls+agbNg/nJ4ectviL65N78UaFxrAE4Hn1lcgdxTstDXeGZsSTjO5wCuUULP9lcB3
 QDYcB+HesKbDyHbOWUYnZ8fFO3SLLLDNGnAModqAHN3wLL/mIs+miPG
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: 83j-QPgkG-BWer_wUqdMX7mihZM7P1Xx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX9HGgKAjhIeDy
 JMoyyuw6QqlR+/iIV01l1ykpoKUjp/0ybW2OvC17gPdLB6/WHUZnLfEOjLH++KJx367mSGUGm/f
 k80+HFbsGIn8M4I5koF5ev3Tj4AEaIgrGVXDMlowQw9IT2+tk5wXwcUWSMiFE281RSlHw411dzs
 55FdJFhd8oLEHi2PcmFkMmQgGhJMzFScUdnu1VqiWY8wORUkwm2N1EeP/qPyvkStooxr+jPl1bu
 CZlt4RF3YO+wdnfVlDHosuiKgLWu3vPArpBfq4RHOplnZGYixb6GhzAMJeFcCkvCB7wSBzBKXzc
 3S7hPaenHpa1cul0FZ1oqaui2ea9LfXcJGPhBnFjGeltlz95zegpwnq97po9I9YOK7TgKo7jCzU
 OJNAaAaqF65Z4JLWUu7WPcGzh+LoYVI3RQsju+p0Fz04HIVAo0Dy1DJKHwMNnN2QSQyBc73QjX1
 BZHocqAMIvRHoshQSYw==
X-Proofpoint-ORIG-GUID: 83j-QPgkG-BWer_wUqdMX7mihZM7P1Xx
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2b5faf cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=qQkGquXN9PvF_GGjQ98A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX3zEa2b8MT4dE
 NCZQCEAU203+aBkP36lDUsEQPhTn6naswNRH/6kDvZSx6z4qc9/nUfsmDLOayhDi7oVNJ3RDZxa
 Z/mitmSY2U5JGhgcHqmvDvSmC3V8lnE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add Operating Performance Points (OPP) tables for the PCIe controllers
on SM8150 to describe the supported link speeds and widths along with
their corresponding power domain performance states and interconnect
bandwidth requirements.

These tables allow the PCIe controllers to scale their power and
interconnect bandwidth requirements based on the negotiated link speed
and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150.dtsi | 84 ++++++++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
index aa76d7ac3802..f79ca01fee67 100644
--- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
@@ -1852,6 +1852,8 @@ pcie0: pcie@1c00000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <1>;
 
+			operating-points-v2 = <&pcie0_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -1916,6 +1918,34 @@ &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
 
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
 			pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -1972,6 +2002,8 @@ pcie1: pcie@1c08000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie1_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -2041,6 +2073,58 @@ &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
 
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

-- 
2.34.1

