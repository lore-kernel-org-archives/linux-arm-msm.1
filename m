Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354923;
	b=RD6GFVrNTTomCf+VBZVuyqeyB5wMoIysXsbGLSdvliJ8BuGfEXiZf/s7HRMmag/Vm7u3
	 qPxdlHRjK19ZHwQo/SLCYMBBc/A8pQs4MRSMQ2DNhjU9QxuRpMyLG1ikQf1U87KDjTWw7
	 NuwvWqkHS8jhIErjcEHe3+uYhBk/9oXIwuTrfhFe9Y/SbO5UNKhlIM2OpZN0JcQxqfm//
	 6kTx3OzIT4tit+c8/XXXV3r3Gr25jGRSVRpSA76KwNr5lYGobIEFCaRYebyGl8eW8uQ/x
	 HwqndMeXp0TpPsHiYWCDLPDvvP+NhiUHKmyf6r0glwYTou/lH1zmEfqN3uNeMzllcfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aIdLoDKPtfajQL7bSQG5GNwOLlr/AhfefwOucpF5Xos=;
	b=2+bOxturdFWn2V1/xABKKKgmcjoilzM3Q47KIfTpuNVbv+qOMU19nK8Qm21ERahZTdlu
	 BuRZGrNRDTCZJp7BpoMseJCX5xS/Cxj8dRsm5Y7RWYGR1xrQqz1Bbxrmqvk6a+zoZGsSn
	 FlTh2WbzYw7dYobKk/dBkkLiTT4X/jTT0dsbJKMOiezyNopQ0NtaGsJVB70ijr8l8Z+B1
	 PcTzLEpiOKSaagDJ8677m0S2AbsLdHLsmFBptK5TguJPNTOhG3BviVmAc2zz558iHb4Lk
	 H8r89D091piXG12wb671wx236J2tE2AmN/P2kqJnLgBNlRgEUhKbZKESY7Kg/AY5gzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WPl2CExS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=foLXl+OP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DC8606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57DC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WPl2CExS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=foLXl+OP
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwMCB4031804
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aIdLoDKPtfajQL7bSQG5GNwOLlr/AhfefwOucpF5Xos=; b=WPl2CExS3IuCS1AZ
	ZmhdUNeJMAmftJjUmp80ds0P/RqpZBvgzfpjRXHfJUpOe0z0xOftliPwpKVOezbH
	LEBa4KoWLgm3b0/SwVG/uF+aRdR5dE/p17kvmUzLaSVAcmCrLYR2riqA4OmbPJxf
	R0RI7kD5OftmNX+Az2Tq1D7zU9u1df26OrW1xqRHg04Yuhlhq759q9oE3hE1K3UV
	Kj5C+5yF9jnThLGKKTzjGLZPs0zS0qEnlc+OrbMsiwFWm0CIDYbULLiggkhyB41d
	Z0trLBuRBqY3Xq3MYzzTh8q+tWifoXMeKPiuMcUKoOdxN2+bzVWrqt/J4TBnPDE0
	gEFeTA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjabmcr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:21 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ea8213ca4so9781121cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354921; x=1797959721; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIdLoDKPtfajQL7bSQG5GNwOLlr/AhfefwOucpF5Xos=;
        b=foLXl+OPzu1ShNiiE5PgFZUR9EpLwEPPP07Oi6iCGBtbSwAic3cDZoy3DUbZWXU9gJ
         QnLjgX14X2kSvjU7lPJwqqp1AXPCXy3Oo1qcs5IYB6+pBSCm2HTOpSK7SrCKHBwMH1nR
         7zA1415lmWrgT3XqsOPZyw5f1Z9IrzP6eEG1H2EU5osjW36CJX9krvUfyuNDKNmzn0LO
         b8+2ooF4p/yLOiA1vDhFfNqg7G7HnN0NxBjwniba2JUnkVLYkkdZMmYIaZZ9ZDCKdhc6
         plPxtIKbXDPQAAwlast9th+dsZy3cton7u7zD4cdm/b5lo++leBPgvCyGLZIO0C051RC
         gjWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354921; x=1797959721;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aIdLoDKPtfajQL7bSQG5GNwOLlr/AhfefwOucpF5Xos=;
        b=15NnuoqKN4Y5BCrWi2EAPKXFOsLQcxeTocpKdc3kq7qpBTjh/eGyACO36v0s3LHM97
         ZjPoZP2Y/y9Q0LuQCH14TZl3NxUFiT+m4PPa/OwHP68joUsb/tercdUSbeXklD9Q3lSv
         3D4yrNxAon+siyjpL2820HkJ5YNVxURcTQnX9R2D8KgkWUMAgKyVaF4xr9di7kixhF5f
         PSsNireL5ZULH/iyLa/fODo/8H/iS8cd8vK7PyOxQDNT2DIYQ4PTACfYe/ChhI/Ow0vD
         nHaf/8aedMIKq2qGyGwNn+BnhenlsdflcqVLeWjtITzwm9EVS7TafvBNwM9rUCgZM4Nb
         SbRw==
X-Gm-Message-State: AB4q+uGxPO/cdoOKiv9Iqj2JJVdbi+dUbVynm1PIzYDZr+Ew449JNBSA
	Ad31jn5286JX1nrO2CePUjTmWG15OPxa7T6E1Q+kBtLfXSkf9O56Tv0NgW1Sn3H9ajdsz2AjSLp
	ANuzE3KlfnkUhgqp5p479mCIdO4kMFaN//ypx+SGicUQOV3nHqM78QnHmZEfFy0zNNgDd
X-Gm-Gg: AZFdTZegm3aGpzAL358xSkSHb30t7GD9pR2bGx86Nd4M7Vsap+HS1dSz2NZW4+aeZZq
	sYjioB/J1n383K/XvT7XSUoadbvfYdDrTl6d1NZNZV97dr33veTV/VtWh5bxjs4wsfhrMdY5rVf
	bmwtgAmv+iS/rJIkZjOkPnDIFNRUFHknYpnAZKE/Ce/7ZJMvVi86zFuflf4pmgjGNJ9Re3XiQkc
	d8XPXBnRxa5F/MB/KaKNGbqCT1Ldn7VDLBH5Aduh41bMzWZ2vfLAUioKoDciqtBlom+91oyuci4
	ACP9H0/ISIHKbWTVYsub9C4bPqBprV73heZj4TF8qoUSpr5YRaFgIO0MM/z/ylBfEC7rOTPfbjy
	gdvayzUjnAst4fTxJDSD5kg5hRJyMFkGQKjx8UCANSngGl4emUU58F4t1Uat3ytGflEYqrDGVgf
	OSnCtZAOLnPXmSxNBd6yAWybI0ddYjkLrNQ6WJQBwVkzRHszlXgsz0zC8saBCWDilMSF76A6pg
X-Received: by 2002:ac8:5708:0:b0:560:2144:8d6d with SMTP id d75a77b69052e-5603dd31adcmr38011cf.75.1797354920415;
        Tue, 15 Dec 2026 09:15:20 -0800 (PST)
X-Received: by 2002:ac8:5708:0:b0:560:2144:8d6d with SMTP id d75a77b69052e-5603dd31adcmr37421cf.75.1797354919889;
        Tue, 15 Dec 2026 09:15:19 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:52 +0200
Subject: [PATCH v2 14/14] ARM: dts: qcom: apq8074-dragonboard: enable the
 USB3 host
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
Message-Id: <20261215-msm8974-usb3-v2-14-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3000;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=CFiaR5pRZ6CwwZig1L7so30gQO2/KerozmlNkRhMVmc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWJlQIhP6tcNY59lXroK+biosiIQq4qU92LQ
 6t4oSbymBeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1iQAKCRCLPIo+Aiko
 1UGWB/9UlpHpwfjb8S+S6zhQVDeJ15YugODywLAAmfnR1Voq21QpADg5LjylXDVKLQDgAOXaEAK
 AgSR4CUTQCbxymIAcZ2ntK2qDGK0csgnpOcmhq1H0+GirnPW5UlnWKCMEUv+0Eqr1MMRTnQqClj
 K2ng+vXhsfeZxTRLdv4X9rZzQ4FYsXo2HCT+GKLLG3ejbc2wGDockLek61LgR6klYp05U9qciYJ
 kASowU3kpqh8wtQNy+Xly9cFvqaqBtEZ8OZp5d23iIsB4Z5G6f2QXbIOJi2PQ+nac02XXmNUe6I
 2Xy8lLfvOL3cdrVjJs1XEqZldb1Gu5erRWppBhv3CTPZ2upA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX1Rf7dbmuQ0gw
 gt1ftYAjjTcB/QgXelxMFZo0pFDfoFCNbNTuLNCIQeq7BPRCdcagxQXbhAsQRUw1T6g7gDiraz4
 k9DyFlLZ4zQmWwS3JQYLcf7BIiOHg4w=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b2175a9 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=Qmj58Mw3lRqonrIqtZoA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: wqsm8rvGY8Wg-kmDjs082rwOYN9Y8qmG
X-Proofpoint-GUID: wqsm8rvGY8Wg-kmDjs082rwOYN9Y8qmG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXyaHDaSBiSdH+
 RTWUabc4Y0anhBFtCRE93BHcnAxhYX82fQAlZmwoUh95U79ZVNUVRLQ9lb9wLxXUsQ+E1NstO8g
 M/+5o5GmjL+HXweKEqziMTgMGXWb9OiIvbH5S6hSh6VYLqhuAjjyaw+Yy/Xf1uMNAKlsSUCtPnM
 kkcivuI7kCjwo+vKhw+hRsFHe7YmBJN8BK8pKe1T5ScX7Ak9Fa+GphTUqrio9eMcZiHwuHM4SVh
 k71DV6ZDjCP1bTMfshYcX+ylTtBetXoXvjHW+q2NEh7ihzt7PHuoEW/ViMlhlK1uFSngTgKE/Vg
 L3TVJBMggs4dEB3h9YAwdnVice52nqtNJb1gAqS3s76qtohVrGCUM6Z3TiCkVgDYZqdBxJS3DpX
 Pcfmvqn5Bv0w059zZ5yAdCx1xS5ZovaqIZ+j45ipjKTqaGWf5aJoZApQeXBairHeISu9Dr16rR0
 cusD0QuK3lfdddOTExg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068

The USB3 port of the dragonboard drives the onboard TUSB8040A hub with
the AX88179 GbE controller and the PL2775 USB-SATA bridge behind it,
but the controller is disabled and nothing describes the devices, so
their reset lines float and their supplies are unmanaged.

Enable the DWC3 controller in host mode together with both of its
PHYs, and describe the onboard chain as device nodes under the
controller: the TUSB8040A hub pair (with the EEPROM-programmed
0451:8041/0451:8043 IDs this board reports), the AX88179 on the DN2
port and the PL2775 on the DN0 port, each with its PM8941 reset GPIO,
all powered from the always-on 3.3V carrier board rail, modeled as a
fixed regulator.

The SuperSpeed PHY is required even for the hub's USB 2.0 half to
respond: with the SS PHY left uninitialized the hub connects but never
answers enumeration at any speed.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 61 ++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
index d3ae6c6a6f83..083fd8fa0aea 100644
--- a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
+++ b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
@@ -50,6 +50,15 @@ mpss_region: mpss@ac00000 {
 		};
 	};
 
+	pwr_c_3p3: regulator-pwr-c-3p3 {
+		compatible = "regulator-fixed";
+		regulator-name = "pwr_c_3p3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
 	vreg_boost: vreg-boost {
 		compatible = "regulator-fixed";
 
@@ -477,3 +486,55 @@ &usb_hs2_phy {
 	extcon = <&smbb>;
 	qcom,init-seq = /bits/ 8 <0x1 0x63>;
 };
+
+&usb3 {
+	dr_mode = "host";
+
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	status = "okay";
+
+	/* TI TUSB8040A four port hub */
+	hub_2_0: hub@1 {
+		compatible = "usb451,8043";
+		reg = <1>;
+		peer-hub = <&hub_3_0>;
+		reset-gpios = <&pm8941_gpios 6 GPIO_ACTIVE_LOW>;
+		vdd-supply = <&pwr_c_3p3>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		/* Prolific PL2775 USB-SATA bridge on the DN0 port */
+		device@1 {
+			compatible = "usb67b,2775";
+			reg = <1>;
+			reset-gpios = <&pm8941_gpios 10 GPIO_ACTIVE_LOW>;
+			vdd-supply = <&pwr_c_3p3>;
+		};
+
+		/* ASIX AX88179 USB-GbE controller on the DN2 port */
+		ethernet@3 {
+			compatible = "usbb95,1790";
+			reg = <3>;
+			reset-gpios = <&pm8941_gpios 9 GPIO_ACTIVE_LOW>;
+			vdd-supply = <&pwr_c_3p3>;
+		};
+	};
+
+	hub_3_0: hub@2 {
+		compatible = "usb451,8041";
+		reg = <2>;
+		peer-hub = <&hub_2_0>;
+		reset-gpios = <&pm8941_gpios 6 GPIO_ACTIVE_LOW>;
+		vdd-supply = <&pwr_c_3p3>;
+	};
+};
+
+&usb3_hs_phy {
+	status = "okay";
+};
+
+&usb3_ss_phy {
+	status = "okay";
+};

-- 
2.47.3

