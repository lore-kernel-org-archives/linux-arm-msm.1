Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730448;
	b=19FLQNoe3HiEODgXjrGDjp+2y1531CtUHU3wuI4jTwkY8GZx2bj1fizbMWcRiWMgbw4t
	 cny1apAOwwKesJvcSHWCFnYhYvwTF3Y4kxsh48kkNCDgCBqNAVPAlpKMhhfvZHiN1ixOC
	 XoKtlU/3yfHsyS/F5DD1kVaQC7UGqoZ4aduNPVYjRiAe3Ijc3GEmtfJpc1ubWaMKlT+mZ
	 W6oJI5fTYwkprvM79fX07mMQAwEZGBr1/FruZIgFc1bsx6LLYto5hynbEFenElv+/1ASf
	 AzkCWA11HEsRWbhE/3c1/zAh2a/DpE5ms8x1SQlhTfMZ2IMnjVUl38ynSe1k5DK2YnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730448;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C0Y1WBbOIX68nJvhclb+pAiLXXeq9ln+u2bO/RP1U1k=;
	b=K/BtmWGfJV8bBg3HI3GNzFRlPn7cVBZZjvH66l8bnFKXLrZXh/iwaLYOr2QfwToN1max
	 NRnO9U3t4CDWCn+ATyhLKA0Q/gkAMV6iCj7SUnTMoUgHk3utyN9WzzSxcTvgPn3pb1Aa1
	 azAq3mo4WsjRVqno4bKrWASU0TfJ3AlOPVZ3S5MbCmjavQn4UIAa7w7lA3zYOLKnOZmS6
	 ZMer/W+6DKlhghaKZ5QD8DnrThjanERKQabOvfikXsfrSJLlK5gVZLP6j7sWWlS2wxayP
	 kZDdAboagY2wvACCaVWCdcZxIAgSooflH2FH+Y6B+d5GkX2nc30FkG0JDIoL0MUXbMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gnco+RaG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZTlNzXGQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E5EB606A686
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E5EB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gnco+RaG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZTlNzXGQ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCg6am907851
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C0Y1WBbOIX68nJvhclb+pAiLXXeq9ln+u2bO/RP1U1k=; b=gnco+RaGEFepkm7h
	SJegYzYlq2NC4//0j0P3HzDXNty5VFNgX1vsxWnacl30x+7kUmMNF8O52UAI2UoO
	zE/chm3YYutmfzCyrID1YAMrUydYaR8JoTV5bru4BRzi8QsqvEaLTpwlBEVhrhOO
	cjj5GQB0YXay/eUFvuY1WL2GotbWtUZ/EImrr/j9L97HZYTN0FpHtDmK6V7fEkMR
	WE9z1Afc85+1/VooFkCb5B/F0fkfHeb9kXhq6s224qJASiJ2D3UdhpLWMyOqqfRs
	DPhn/TgmoK/znyclMUAgPPNUJO8hJdUUnr5977+vg/Jkc4x0ID2lCPLpS5x87ymD
	S4JACA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwe7gsn3h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9545d18b186so65705485a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 07:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730446; x=1799335246; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C0Y1WBbOIX68nJvhclb+pAiLXXeq9ln+u2bO/RP1U1k=;
        b=ZTlNzXGQ3SswNG093pG7IP0EvE2RQYFsZYFxdMi75gcF5nKvStd0JgnYAWWNMVi7Bq
         sft4kDnWyBFnK9r00NyYWuuYWgLEq0oK7xCDYmivBR0JC5gFUj/ba3puz+kFbkgY7QSX
         WyH5QIEqm4TjX1oVdGlXX5oYzy0cETaHYzXJ3OreL0xQSXFu0z5NAA/zPoY+RuE1KGl3
         nU7ipQi9mqV9LtzlMbkmMRWeXfks7VB29oUJPUBrmhPtzOZer3qQH8dndZ2BpyJjFMTC
         i4Jttoh4TmFXIcORX4D/I9eIsKq9CNLPlpSW7Lgc+0Z0vSoNUkfb4bWk2/kSOHAMg38z
         n/Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730446; x=1799335246;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C0Y1WBbOIX68nJvhclb+pAiLXXeq9ln+u2bO/RP1U1k=;
        b=cRKbXiUTbRAEIkkqg9eiVK8vpmg9mX8XjV/MLckkgnutflD+VP7Lq1bA7a9LO+gcV4
         Z3vJNRQsbKJzoh3TGmjWcvZ3yVb64+j3kunTFvyk+trKfvv/QZ0RnJ1VYCKa3+akEYW/
         z7KnFLYEmO89TTt1xx1GlemhYU7zQs86Jb3ru6ATCLoghzHLsP8XcZIFydQl7bxVoQSC
         +9+uwTpmbgsrRbqbvx7iPN4yteVbbLDQM77WItKks+NVSgEZtBGLx+yepZ2ke2g5Hvf/
         txvp4ELep1rwEQkLRD5cLh1qD49jFpa1v6bxKcvatk3hJfWu9JQnaVzWoDMleeic0x4f
         1yAQ==
X-Forwarded-Encrypted: i=1; AL+hErFQYsZT9Z8d54A5LcYrAOxES2u/IrQBrRukpPY5FQbraBIlkH28shR/vnDiP5JUhyi8Dwv6HuGB2V0K1Qan@vger.kernel.org
X-Gm-Message-State: AB4q+uHl6n4lxlSDn2uWBeZiipMtZVpnfv/PGDS+Tv6iDQPg2pAwvEZ8
	wBucLMnlGG8S/AvyjCjTqVTPM2ejAt84SFkjcMu01LsKF3HyEPt77UcwJEXOAlBtgfDQZSq0ZL6
	07sUlzgWDfseSgc6tEFwRmDvlqKVa38dUjYGP9bPrB7gRaM5hAfcwvsMCzIPSj40k64PH
X-Gm-Gg: AZFdTZerIgKvXhCvFTJ6vWWK+swWS0NmFuJrMy1GuIBO3jIf1xkk9XmPw8MgtKo1bzW
	kBVw+fvJ7Mp/B4dfdH2w0qq9huoSX3JpQql3xOyp1CBtOu2KgNjvpj6ABfxJoycYGyS2w2P1f2L
	DTyEn3DYJgbWnkgOFCFtUqhF9qCTjqadsLPitXk/ECGEHyYCZq9DH/U1codnCF+EW5zS1K223RJ
	JalwEt8qAWQwxcaUFUHtobTR/BKPGEu1gT4unxBjKv3NdZOkTzDvZzatQzpJrWv0Qv7IBgo/Q0z
	XISfkm8Ex6pgoreUvfZbe8Y2C5uHfi1WGPRqwrH3GDVs3ecdn7TETb0PF7L88eyIb8jY9IlEsuL
	qS9IIOvP4SqjDPTp0YF2tHjlxm1ejLqZIE38nFYZSuzZwKI4Fv9bXp/HYZn+Nh/76690gt4PXUr
	CtaISxDiLdmSfia4lBGdC7XTiMckoDflqWbymQbLcwflQnRAsKfpxNV389Xyq6djXY35i8ThIl
X-Received: by 2002:a05:620a:c46:b0:953:2649:e493 with SMTP id af79cd13be357-9562ad922b8mr5408447285a.33.1798730446427;
        Thu, 31 Dec 2026 07:20:46 -0800 (PST)
X-Received: by 2002:a05:620a:c46:b0:953:2649:e493 with SMTP id af79cd13be357-9562ad922b8mr5408441885a.33.1798730445897;
        Thu, 31 Dec 2026 07:20:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:19 +0200
Subject: [PATCH v3 6/7] ARM: dts: qcom: msm8974: add the HSIC USB
 controller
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
Message-Id: <20261231-msm8974-usb-hsic-v3-6-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3401;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=acFL84l3kFbNaPOpgaFzNqpqPoY7uPWXatv1UytLK3A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK9246BpYcGk9XAd/w0B+a4GA9zZ2tU2auAM
 nU+0UywHX6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyvQAKCRCLPIo+Aiko
 1S58B/9wolGqlE+XBqshkZt2HZnmhtnMsra5mThBOYHm+mRcBysagXTyhii/+dGb/p+Xl/UzGzJ
 px2Uf8xkH+ZO1Ss6KflBhj6Qty0e1PUPl4fYIz5sYE1qnN9OdpZwJX6iJ4SjNqqp5IAvLolcC5n
 8hcHu3JamUmQLaU04hUkm1GVsrF1ACJnMEY2vl4LTAqqLk2NEefn01963JUE7dLP7RRBaKaU7w1
 ulOsHiOzrjkkl93VjiECI8NTc/2lkyF90xYlOc7YYH/vo63cwSzV9JdhumofPmGuoAMIHp6AI9C
 IykKzfofmEqsQ9/Lh7lHIC9OmCrWYC5t1d01uAiXqJpQpwQl
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX2mmbns12eItV
 HM98S4UC93U65q4xg9c5+Z0F574ZjzpXmx4uyDhs405/5+Wzi0dfbklg4OpPzQmLkWCPFRuQ0pK
 /qDG0r5J5/bpdYkxwI8CQKsqbINfrbQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX1rBf1EYbUAst
 hRZoJeKamcV9Gj/+df+Hwhs18NdPG49xjOiWJDE3ebbb9j7YOwC4xRnWCsWov5Jurd8ktbnqGnZ
 EZjffpupeBTVilWtoh5DYmfwxwSKO5Q6nlyVdXZ9+uD5Eo9r7+MQeO7RkWAQHQmHHtfrA+p2koD
 1y8IKBYg/T8V7i0LU+uaB8hHC7bKNoEwMqfdEgZhdyD9GMN9JAXqE+EUCOPaI/X+GHmJ+Z1lA14
 URxESnLsdbdB1LP0UF73EIXsCqtd5IONghnUb5i2gOpWc7n7sa13hbFqtPiXdljM68S9kMS6yyP
 SdAHfz7F98ImkUkO7znnfzxwJat1/YWo7P3l6G7AUhXsSGcBQVHV8tr61hyYtO7IzAWbaUp+ah8
 37XWGFjR7yuUJuxayotFmJb+G61aHO4fTJjVHPOSXAuftPo5x+ne9NiwkvM3aYb7d3CzEPM5XVP
 iRR/haedaqIQNPrCMRg==
X-Authority-Analysis: v=2.4 cv=d4hgWhjE c=1 sm=1 tr=0 ts=6b3672cf cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=5Fa8TnEhGjnZuDuQp3UA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 4rwH8hciygFVuaiKuF7VfK5vDYSLBLSV
X-Proofpoint-ORIG-GUID: 4rwH8hciygFVuaiKuF7VfK5vDYSLBLSV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0
 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310060

The MSM8974 HSIC USB host - a third Chipidea controller with a
dedicated HSIC PHY on the special hsic_strobe/hsic_data pads - is not
described, leaving boards with HSIC-attached hubs or modems without
upstream support.

Add the controller and PHY nodes. The PHY is a ULPI bus driver present
inside the ulpi subnode. The controller requires the VDDCX corner at
nominal or above while operating, as voted by the vendor HSIC host
driver; the vote propagates through the USB_HS_HSIC GDSC and the GCC
up to the CX rail.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 72 ++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index c7854ae0f2f9..61ec4ae39a97 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -787,6 +787,50 @@ blsp2_i2c6: i2c@f9968000 {
 			#size-cells = <0>;
 		};
 
+		usb_hsic: usb@f9a00000 {
+			compatible = "qcom,ci-hdrc";
+			reg = <0xf9a00000 0x200>,
+			      <0xf9a00200 0x200>;
+			interrupts = <GIC_SPI 136 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 148 IRQ_TYPE_EDGE_RISING>;
+			assigned-clocks = <&gcc GCC_USB_HSIC_SYSTEM_CLK>,
+					  <&gcc GCC_USB_HSIC_CLK>,
+					  <&gcc GCC_USB_HSIC_IO_CAL_CLK>;
+			assigned-clock-rates = <75000000>,
+					       <480000000>,
+					       <9600000>;
+			clocks = <&gcc GCC_USB_HSIC_AHB_CLK>,
+				 <&gcc GCC_USB_HSIC_SYSTEM_CLK>;
+			clock-names = "iface", "core";
+			resets = <&gcc GCC_USB_HS_HSIC_BCR>;
+			reset-names = "core";
+			power-domains = <&gcc USB_HS_HSIC_GDSC>;
+			required-opps = <&rpmpd_opp_nom>;
+			phys = <&usb_hsic_phy>;
+			phy-names = "usb-phy";
+			phy_type = "ulpi";
+			dr_mode = "host";
+			ahb-burst-config = <0>;
+
+			status = "disabled";
+
+			ulpi {
+				usb_hsic_phy: phy {
+					compatible = "qcom,usb-hsic-phy-msm8974",
+						     "qcom,usb-hsic-phy";
+					clocks = <&gcc GCC_USB_HSIC_CLK>,
+						 <&gcc GCC_USB_HSIC_IO_CAL_CLK>,
+						 <&gcc GCC_USB_HSIC_IO_CAL_SLEEP_CLK>;
+					clock-names = "phy", "cal", "cal_sleep";
+					#phy-cells = <0>;
+
+					pinctrl-names = "init", "default";
+					pinctrl-0 = <&hsic_gpio_state>;
+					pinctrl-1 = <&hsic_state>;
+				};
+			};
+		};
+
 		usb: usb@f9a55000 {
 			compatible = "qcom,ci-hdrc";
 			reg = <0xf9a55000 0x200>,
@@ -1709,6 +1753,34 @@ tlmm: pinctrl@fd510000 {
 			#interrupt-cells = <2>;
 			interrupts = <GIC_SPI 208 IRQ_TYPE_LEVEL_HIGH>;
 
+			hsic_gpio_state: hsic-gpio-state {
+				data-strobe-pins {
+					pins = "gpio144", "gpio145";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				ctl-pins {
+					pins = "hsic_data", "hsic_strobe";
+					function = "gpio";
+				};
+			};
+
+			hsic_state: hsic-state {
+				data-strobe-pins {
+					pins = "gpio144", "gpio145";
+					function = "hsic";
+					drive-strength = <12>;
+					bias-disable;
+				};
+
+				ctl-pins {
+					pins = "hsic_data", "hsic_strobe";
+					function = "hsic_ctl";
+				};
+			};
+
 			sdc1_off: sdc1-off-state {
 				clk-pins {
 					pins = "sdc1_clk";

-- 
2.47.3

