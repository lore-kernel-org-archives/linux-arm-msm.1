Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035818;
	b=0HEqX62FN5P70Y7TPwy9IQZsCe6rm1G+bRh1wTrWSbiSsss62ul3OWnfId9TMiAXdQut
	 1asn34PeZKCC2YHGHMFd8km8G8EBYHsmTv59O7rrBrF3plGlJdd7UMXYlqBW7wyax3nVt
	 zIJYTRFOWbFbx1BnA+usd2xySfB4O4HZnXXgBd3C3XgMVTmaepQHL4gl7JpCvg3diQJsm
	 n4h4SOOPWFiLDe2kZ90EZP8YW8VeaFRWaIREwTwfxeNDyUhUrCm+SKgWZkhJs8uwDxIqF
	 IjR+yk8tZAxA3bMgM55p7TqjEMPtyz+qf1MHIJR1mh4B1Os51OQtxfUQ5Uqqe8yuH0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035818;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bI6ykgyTSlbUtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=;
	b=dt4zsC5n9yQ6wy/hE6ng3otRyynRdjRE4OghzxNBkGBsujazsFHpr2nYZkurVegYKdOQ
	 AR+R/66sg8Yu40e6I9Eh/NHw02UfMEmcyW6lKKqfA49ZLYlOGSiJ6D5Z8hQC6hTCotwuN
	 U2pY4QFdh8z2Fdl/Vi63fbnVluElJmOvXcAlGq4Mv7DBAVLcDTO5he1JMvu4U8NnLFMYK
	 XFSi9VqX+LKcOVdBv4ntmtYXhfN2wTQV+BxghPqH9JDYi6y+BU50HRcGV1sIXLGccEf5/
	 NSGvtFJm9IhjTAgLQv8uMDWQm+//xQkg8KNqKnyCjNCOvtBmLIg0WDPd2uJBYg3kPtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FKEPtWzg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0R0uHRE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E7A606A6AB
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E7A606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FKEPtWzg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0R0uHRE
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XfIp3935104
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bI6ykgyTSlb
	UtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=; b=FKEPtWzgRLC5NHTFtdHKFzjiA/y
	mLBx3KOVjHaDi7GbwsCatM+f6dB1I9sae3PWOtbqUZG2TxM5kCnGjwToV5KIGkGg
	mBaKp6Yfkr0I8SWoq/bZrQSN5vxn+HzgpPKuZBKX2wC/tSE7dvmxwtxzLwQyt7Y1
	Zug/TmKrLz6iiinE7MabFlXeDW3mXQUSFEgPM62mefNhAxujHXoqCjNMElih5RbJ
	K4Ar8XwfD0WKF5wXhbQdVMvXTDVjMf5rXtmpSlWe5p5FsvKZqGq/Kp8q1B2NA6h4
	0iB8WVsIYYy+u8qdlOVvh1yE2LEK7xdGU0d0IoKGDb8/kzmw0s0goWMvDDQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyjdhc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:16 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d53d0bd3dso166751331cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 02:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035816; x=1796640616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bI6ykgyTSlbUtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=;
        b=j0R0uHRE6XPziYLjtkHNUKKoz8SYOAQE8GtUmuOGBHWcJNFwmqoMDUx8TXyzgsgO3i
         tw3SMnrY6SUgPfqc8duAcP0wihV55QTcrFaEsy6nJGRdZPEupolU5c/ronI5z1H4S7+h
         UorLJjhJo4C4C1ggmWT4qvVrnp4riJ527OguUDGrPh0WXuvg2H9PVD3PaA1NQyYjP+zH
         n/b9uxNw6DMT7o+3B4rfjh6bmlm+O5LA5pukYF38BuxvN8HHiPC/e+iw+jevqVpvNhEc
         l10vAhfoO/TxVFgFMKJsvHSz811JKSFfY0eiHKqKdRAw1KCb10RtUtDus4Jr70J7FRee
         /4xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035816; x=1796640616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bI6ykgyTSlbUtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=;
        b=tevn3sRzMTCqrOq92yTulIb1mBUC45D941OpB1v/PBrzFTkg1zEgdMjro+xR8WIzux
         QtplPDk9CxVSKXtPVHZTax6eKwokUdLvqOJU2QaPQb3j7zgTRKwpL3GqQe/TUQfnmZWn
         bzVPsdNdmVUEvEg58HErpYcvEvBDQjrnNFeQLqr2TEHCYzvWSHRJ40ogE7IyaZb89evV
         OwYOR25+tMRNE3gWG6flofCiTmGLUa535VfvneN5yZ6zmHl+A3AN8FRwOk4TYq8Y9TWg
         DKnk1dJeG7Lu6V3AK+TPm+fBgq8s5iI7Eh89uVPTkKcV2EOM+i8N3VLF+ttz3uw0vzwr
         VVKA==
X-Forwarded-Encrypted: i=1; AL+hErEXmeyrB3Z0Uef2XQzyRqg6sdXbaRRKIX3T5DJRVPiJFpy7FN8KSW6oUOMou5uXxhLuq+MkjpdU24A2SAxr@vger.kernel.org
X-Gm-Message-State: APuU4Z/HO5tEvESxXNeRKaS3uqsZtUIM5rhkKhSCDnsLk2gG5clj/4G5
	OYl9dgRpuujCfaeNXd/kMgYHf0PbDzIkocJJ8aEN5U4l70XMW7YTZLmRarw6uY520pqKN3+JtKF
	w/H4tj05V0skiewNa/3vzOsxlMsNMYth3YszAYbd62FeVK+JLoEUe1U9F2MQ/z0CVpawi
X-Gm-Gg: AZFdTZckqcmUfAy7HIcXSDSiXjXfoYAxBbkNxMyhhu7GJAaGLoHbdZhgyuQhkJO1rmB
	jUg8ALtOD1kAfsLx0k70bb8yLHZrNvbwibbMkctmtrSuGgWUqzBTEqG2b22rEnUE3MYAU+Mlt+i
	8cSLuZ+OnLNVAvP7aAVJReds/m0ZYSwS0k4WOoC5GdNXD1A2XCsR63WI0nXB+PwpsFUdHdmbEC6
	cxwaqs8Pf1OskW0LuDF4h33xj8jeTTl8tBOqcZJn8GHd5/64L9nFLC18DmhfLdT8acXuJexLobR
	0RkHWfzJ7z/LuEnpapPJWWLqEiyT0IFJXHpwmZ7b8p0tdzj17b8F6qX83jBnT5yFB1yPluGCTpZ
	G9KfghosM3NfydIqYdKS/D/wAxWwl2Dvi+EnZp05yE9C5EAiRSEHoXMLcu2lWi8/2Iqi86ZOktg
	==
X-Received: by 2002:a05:622a:420b:b0:536:6c22:e340 with SMTP id d75a77b69052e-55d6fcfd016mr618860211cf.23.1796035816244;
        Mon, 30 Nov 2026 02:50:16 -0800 (PST)
X-Received: by 2002:a05:622a:420b:b0:536:6c22:e340 with SMTP id d75a77b69052e-55d6fcfd016mr618859801cf.23.1796035815821;
        Mon, 30 Nov 2026 02:50:15 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:15 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 08/10] arm64: dts: qcom: sm8250: add the Titan camera NoC node
Date: Mon, 30 Nov 2026 12:49:53 +0200
Message-Id: <20261130104955.1288089-9-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX1wvN1Ufkjxo7
 +yZtCGXEqvioX2mNvTyuYl9++tZXjESRFkX4RrtprjoAZ8Fy8RYxae0RwoNrm8NerNROAf6QlyI
 jlT4L4MU0aC12Jygwx8eKuuvd8f+xhFj3RMcy0gc42C98Ag+45P842gH/eAuRppzOaY96niHnhl
 UPQ7Vsda7IWZ896d2wTlZ4CbDxlljNqPE2hRT4Q8YcVWtuIXkF/5FxGp2ma7LnTifjiUQCJefVC
 3dNrnxNmzpV4KSHlGnFOy4Fi7n0EsVhqjerSTah89kiCvcC8mljG+gngDLczUZznG4zMfJB2qna
 AWpfkFbPO5BDLMY+1jPhgEyOnnKfJlLgckTEBq4E7Q5Yuvdb0qOpQMsWkp4uJ98E5sRPIk8PYQE
 M0rsyi3h8fzhsLNaPHTFpHl2zaUTvk7SSxVGXDLQZIp5jlPCM8/c2TrLuhcskxTq8PmBasXn7Cl
 FTq9njAPCGa79t5d0vA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXzLVylVe835Pw
 C8UxrM53YOk7H8Ei2+ajbZNJDuuWNdNb5nHtdqykmSMfjdFDxncT6V4jyuGd7idUr0G7a7T1J1z
 uWHBxHXKhDXqt3KxXGZ6cFTfQ8Uas5M=
X-Proofpoint-ORIG-GUID: D9L6CgFBmJDV5ELMi74WVnK1_2Aui-vl
X-Proofpoint-GUID: D9L6CgFBmJDV5ELMi74WVnK1_2Aui-vl
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d54e8 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=ZJnJxNgLRSob-3d0ZNgA:9 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..798aaa39eb33 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4407,6 +4407,55 @@ videocc: clock-controller@abf0000 {
 			#power-domain-cells = <1>;
 		};
 
+		camnoc: interconnect@ac42000 {
+			compatible = "qcom,sm8250-cam-icc";
+			reg = <0 0x0ac42000 0 0x8000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "iface",
+				      "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "slow_ahb_src",
+				      "cpas_ahb",
+				      "core_ahb",
+				      "camnoc_axi";
+
+			power-domains = <&camcc TITAN_TOP_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>;
+			power-domain-names = "top", "mmcx";
+
+			operating-points-v2 = <&camnoc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_AMPSS_M0 0 &config_noc SLAVE_CAMERA_CFG 0>,
+					<&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI_CH0 0>,
+					<&mmss_noc MASTER_CAMNOC_SF 0 &mc_virt SLAVE_EBI_CH0 0>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			camnoc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+			};
+		};
+
 		cci0: cci@ac4f000 {
 			compatible = "qcom,sm8250-cci", "qcom,msm8996-cci";
 			#address-cells = <1>;
-- 
2.25.1

