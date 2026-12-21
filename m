Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833744;
	b=UY8bgI6E5a06ISiQVEKGu3b5pRvALlFQ9SRkJNJtTbRqS9VDlobjKKdUM1a2/6ZApmy5
	 Mi7pxzTOEGx9TRvZTjFFoonlP3ET/lEKnxhywCiLBmm5cQsfFVzh3eQCyeIBXebrQdolK
	 lzs2faboc2WMlRLEceVlMf/OfBEAJ9X94ljQdYsIrr0D/Fyh1f1bfjBGqvRrVuIIKu+qv
	 fzMOztMjgj2ySKlqwpC8RkZifdI6lCrZah+Q98S+IC6saKoXGlx/w4h0dArn3QV3Rh/3g
	 Dd6wyvj9IOLgN6rdDxFJ2jnv9azhHINpaaIlVa8YO86L6sGn0KEk0Ac7sPdmPS/9X8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=;
	b=w5CcNnt44c+ABgft7qQVD4pffCvSoCh6QS12zu2xg+Txp/McqmOVVZdo84CwSc3x1vA5
	 F9boUB4B5xGcMAdZn+d0T0j6ppZWNwBkXudGUg4cIUGuzMPVj2X5AS0DQJVeCPHtpWX9b
	 2eX2qoCRCl4OkVESD3nk7bvHBTKvKVBcOn23rlyowgCKV/IgntE9E5C3Q5aj8X7ZjiEHU
	 8oflNBLkma02JhJspBx1+D0xKxQLRviaWlLVWbcDs2wHsUxRqSjay3XSWcy7aq4w6E+2q
	 9+62b08weClOYHT6G8Gtu9n7DcfGMQTtFcpyY8JpspgSrPocdXcdegWBqN+Dy/w3P1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFLHViKV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJ4ZRNcd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D234606A33D
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D234606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFLHViKV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJ4ZRNcd
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aWi51414277
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:15:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=; b=oFLHViKVzoplXH+q
	q7iz3YGUIAnb46vwUHBkxMit3opJDlgBR7/ZgRUR7AUFVcU4PNous4OpT/A99JSZ
	LkzAJpZeOdCe1LK8XBXKC4glrW8uDcnrELoBJOH4cKDfkNDZXYQxchLIOhbopiVt
	QH+8diEkgoseVX8zxdAnSJSVvP364wVfmu3J+ZBmB/pPF546Qs4eCzNCzNIbOlpm
	kKgbOLf3nG2OWYnx0KgtFVHL6kgFXi2R6UFrLsWBCM31w0UQ9RLh7uSjLYV/5ckP
	GyDE2F1324nKZLZ+goelCTzNNzPzqxsEdi/qsfx3vcNfYm077hIy2ipq2qfYbaLJ
	K7pjEQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj544x8w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:15:42 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f596583959so13212425ad.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 22:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833742; x=1798438542; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=;
        b=UJ4ZRNcd0LOP4v1YC6fVBzE8UqhsFNpPyTyDcNymsBMDwnVZ2w0kFWAZ3w9Fh0iBah
         xvuhjkACwPBCisqRsA96PZ1I6NVq3zPubgv6aGQYRdppiAPBl12JSZs0cjefzrdCbExW
         dAESvqGIWwoJj0JeNECsXdAKGWEpZ9FoksDA9P2zWb8w2SrWg2WWf8AQ2/HNCZl2dpL0
         NJoNEXYhiyGjFmAbfW2WTFE9IgTkfDsF8xQUGzRcnTkJvUawJ9FsoX5W3WxzI+/2PdGH
         oLDdS1OT+Mui1niTKNp97DvWnFz1NAeveIZDZY2C2SVnJpnlfNULRwUqSnIc2iSRHjsN
         54oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833742; x=1798438542;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=;
        b=RoEuiGfIFi9oyO87Fgauo5729nb9aQGKAes0fs5JMxkJ+yDhB9BDj8PsK0i9rQpdkC
         Z267bfQqlm1ag0k1vWq3JvUEtTZse1KzBsyat7ogFnpRokA2UOvJewaQpwnQnths7XAb
         kweKYhAIbGMgW9a8cPYAMElbc+QKZp/5bZs8GJHJm8z+aeRtoso/mBYoU9xhN+6LPtio
         rb31jal//YoV+8tRK2oLGJiAHM1Ie+T3pz+S0BFt+wvtkxsNuQMn0I/Q2zTuZJU/SdfJ
         C6OFRjnmOBqR6pL26ifcDGqCsaO2iA7x39WQFcUMdf7oYtRXcEBVewdkwfMoMl4s8prt
         q5pg==
X-Forwarded-Encrypted: i=1; AL+hErFGjDmkCBfxyWZ2RNBAeBG4TIkgtf+fXncFMIgKuEvkkbSMX1XxDpLwIithK3JaCRKXEG95t3ibJX4AFvYx@vger.kernel.org
X-Gm-Message-State: AB4q+uGFGYZnMUg3DgBRg6tk6NdUy9cFbCrPT96NOvXLvB/yKG6wF+8P
	fVGKTRepttA2YiAbH7vSaC9h34AFGkJDRlYHKTuiC8Oien+hHYw+E2sLR2XaxebO+zTNjMsM0nA
	9QA7ScxVFm4pzvQfwmDCGbnXyvipYWV9gglE7ooKW+8HBFg/K83C54PcXPYyra9p9IATA+RctAS
	cx
X-Gm-Gg: AZFdTZfsvCxCHBvewxbnpSVJJtRoW91ZqW4eQRyDgVKXIAWGEy6uZvdzzEGCYR8CrQR
	1UWgOiFcD7Aov9tncfk3QDKnVZ9n48kyXaThWUnwJXlMLbBZun5jFR778INFHrD3semw8xim3ni
	ds9iDR/w53ujVUs3h0SjhcXL1b8/YnckvZ1s0RsDlyNK+d49UkUUP/aNtFK/iguApgwrrWHalvc
	EoKPMx/YExUkU8pzzyQNrhbhjX/QEbQy29UWK4i9Z+p9Q0wUEe+g+xBhAPBwjqHT8fvz/5BwV36
	gqGV9VzjupxUh7y0qDvtb7q12Nk9WOVYWFfaxNZT/5ikCqyd2fOYOrRCopQqd+apD8oONHO/NK4
	X0Y21ZNFE9ynxIEaZrFhmBAGp9omnEKSeAkTAK7cty35nSZHfNEiGnX+M+6q4jkqQQ0KfocBDeN
	OPxhyyRI06
X-Received: by 2002:a17:903:37c6:b0:2f1:6c6f:a685 with SMTP id d9443c01a7336-2f590da8d08mr52211345ad.39.1797833741747;
        Sun, 20 Dec 2026 22:15:41 -0800 (PST)
X-Received: by 2002:a17:903:37c6:b0:2f1:6c6f:a685 with SMTP id d9443c01a7336-2f590da8d08mr52211135ad.39.1797833741306;
        Sun, 20 Dec 2026 22:15:41 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:41 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:03 +0530
Subject: [PATCH v4 05/14] arm64: dts: qcom: qcs8300: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-5-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX6Ey9Sfiu8BUE
 Cp1eH2BlWuTBS3m0Tj/lsYlkT8C7CoBogjnVddyT+IKa8dqHNoEFG1Tpi4s1WIAch8x6SnhdIOx
 bXoJZje3ICGOUl0MV5mMq8pq8E5jJpBGNmWB9LhtnxWI47chjxCA5axNdJWiZLquUk0TzcvaFx+
 tdiZ1NtSvvxa42LJTtWCKe6O+0ksxgxn31be2nOnwvG9js5UDJ9wC+MSlNI7t1k9B8n6UKfFDae
 QFxejnaQgyq0Ss9Bc8yKP5xBBWKW7+40asgitAGdEWsbSQ3jIcX5aG475wdxhvi0Qkzyr1QjNxn
 L+niY0u1upBvWw5wjvg/YyicE+pG65U6IouNImzl9qKpjACIeKsn81wWqs9R1IhWVBbDh3KssD8
 WgCfRCldQ0FDIf+okH1wnU6RAeM9AKYZp1DdcjjQbR+VmLVZ7XxqJo2ZOBMOLXxPjICu1odBw8b
 Abt5Wp8p4gRv7VTtzOQ==
X-Proofpoint-ORIG-GUID: VgYc19jGpwyzCCP3xTVk_dkyWVpWX1-u
X-Proofpoint-GUID: VgYc19jGpwyzCCP3xTVk_dkyWVpWX1-u
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b28c40e cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Ue04sXPMQslyJZwQyKAA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX1mrFPzZiymgK
 kZjT7Nrg3urkMrC4kpxN8Gh2W8RpBW5R7JEqkZV03caG0Td2etJH0PKWMXG7k1CZ3S8oMjgCIpY
 PAqrqy/eVDKK+Q7Z3lj+b+VvatUv+uY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for QCS8300.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio32.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c72e46af1e0ba4a249a77e6490311..1c903b145a841a283f64f632912ec572257e9627 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -4947,6 +4947,20 @@ sdhc_ice: crypto@87c8000 {
 			power-domains = <&rpmhpd RPMHPD_CX>;
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,qcs8300-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x088d3000 0x0 0x1000>;
+			clocks = <&gcc GCC_PDM_XO4_CLK>,
+				 <&gcc GCC_PDM_AHB_CLK>;
+			clock-names = "pdm", "ahb";
+			#clock-cells = <0>;
+			pinctrl-0 = <&gp_mn_active>;
+			pinctrl-names = "default";
+			assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+			assigned-clock-rates = <4800000>;
+			status = "disabled";
+		};
+
 		usb_1_hsphy: phy@8904000 {
 			compatible = "qcom,qcs8300-usb-hs-phy",
 				     "qcom,usb-snps-hs-7nm-phy";
@@ -6513,6 +6527,13 @@ dp_hot_plug_det: dp-hot-plug-det-state {
 				bias-disable;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio32";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			hs0_mi2s_active: hs0-mi2s-active-state {
 				pins = "gpio106", "gpio107", "gpio108", "gpio109";
 				function = "hs0_mi2s";

-- 
2.34.1

