Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833796;
	b=UZuXTrYOsCwDuGTt6tXYz8lbSbO5XkoWHsWI5YRQ+cQk0/mjg1eVwR1yEe7LoPft/4Hk
	 dB1P8y/2x2zqXik44bd5j+AxCrLg1iVQBADCL+EXlfd2DJMsHZCq6HN2YycmqC1TTvgjU
	 dSAOvO5fOPRf6nkU3YkKFSm31q1yLtC0+FemyMd/OFh7CSLGf7qEcipgBiV1UtuCiM5GB
	 ljM3jOESQLYIjhXp63tS2Bn3TqJ/UIAlbonyZZBxBJ4Pnn+f8abm84aVdbstmd3VPmc5N
	 MDT1FvAnP5/WRbybJK7NyZ4ZVe25ioY5xLDjpmCBI0T40SbCmu0H2UhlIw9RpmXJTsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=;
	b=tMYEqhSNw17zfm+bP5Z6HxFVVmKCkYB+XMtRVPg45A70B23YvEvL42TOjIBh9POjeIHB
	 lgd5fV+CyTmGdDcfeGsQv5WLR9q8ac3v2eThjoh1RogY+sAPoZ6iGt0cZemuF9WcXLzC+
	 UuKZPqtDNyUy0f1JyHQ95oYZYWMsDh/WxzXaC9KNk0rs3zrCVkoVLfAFzc3tMskOLOrI8
	 4plbjmHnQUmb3wAaLjr7Q0Kuw4NdS9V6kvVHqg8S8DNWvde36WGVRFwwnbJ3fum1/2XMw
	 2e9cnS4m6qsEAchl1naWxq+5izuUhe2aNYxOqjUIRU4QCQht6lYQPaCrhSqUtgSNltA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VcQmSQxC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oU8q08;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C41606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C41606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VcQmSQxC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oU8q08
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aQkV1414254
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:16:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=; b=VcQmSQxCqkd4Z5Kd
	WS7FR/k3DnNxz+6deUqC3OWNJKtlNUkSsxpwLT7mX2Z1oOZwoNi/OMqUVVCa/coq
	kxBBzZ2sXL6XCtGhPPxZu7kCHFH8R8Q7uenINANEJkFMOuf51JYReIH4O0AfITgg
	eQb55kR7ysk9s1bj43p8nkOznEeIplD3EQg5MiJ8u7CK/XQ3xnwqo4AoPVjs33eH
	4GCAJmXpcrc7uFPKAPMwFULt80aIwrpHp0VfAjEv/RAVMG0AGJ0uc2HvSTA55A1K
	apX1AL3QG7wJ444+RzzjocFN8F6e12ULHlmJEIQN+G5laxTwoWH9yMSefVoNLXsM
	mj0TuQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj544xef-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:16:34 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f540ba08b3so34334565ad.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 22:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833794; x=1798438594; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=;
        b=H9oU8q08AzKaTScjwjG7so41r+sEVJ9hJ9oyhPE0ECHE59TMVQhs1HavooHri5V087
         h30XBIpoy0AgK7WqxZxnFPBLhf15a/sMxXoUnTS3c2BIdbKr5iIOq9dyBX4znCAYpcet
         M0yFamzWDiv+YX7abto/xrYW0xVf1HPkSCA2N4mhXtEGuotVNumpPQvvXyUdkNLBF4Z9
         DtGM5/CSobpUo3y9l853JmRJWKUt9QwamKhbqEYq5J2z1T4SXctWVFB5zbPGP8gfJPX2
         n7d8Al1HxSdZrhs2WPs4g4jJLQjbce6qOVrnYRkRnB06BSxTxyI6T0n4iR39+7WSOUmC
         7n1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833794; x=1798438594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=;
        b=TQ7Qmm85mJLJIJkTj7+fEsBflBbsvYXTZBGKEEyYWzpiaInLZFuKHLOwc514pCUqCA
         bKMYUYp5E3Vg1pa+RkFzzuk/pX1gUS+t2raK3eont1TkPTtB7JbCYe7t8sKR6NhOG4rB
         kOCgLdlL7NCXzJgnJ6trCGMb/JgYzHi4MOk4AQHURpluxK9huYjDn3GF9EjJTEXNsn6/
         dwnrBXel6iYsiRIJIf+tSXPOs51irLzM/tue+YbfdVDZFvaGd+7oPCOuxAV0tnnpB7Pb
         KQlewUD4tYqM+urocp6I1e8sDp9C6wCERGY3xV1FhuNkcIIhXM7v04c9TR5akuzqIdqg
         56yw==
X-Forwarded-Encrypted: i=1; AL+hErHx+nsPq06EA2njTRLKyJ9ELt/2HtABx2o70ZBBhIfRvRZAKN3zOIQ9oHH7qwJEAex9ikO32dcPgGEnNLVw@vger.kernel.org
X-Gm-Message-State: AB4q+uEw/qK+XkkUEt977xYoK6HX7kktW7co9DyNF73+PzJ2ZjSXKzQQ
	B9EkkrEf5ttrmK6hK0cN3e+9hBqvStXZAPT3BOJNznGqePTonnnIeODFWyi3SiTUvV3u4E/qPVX
	vxyEt82P4oSjHwFeFinawfT+FSFQo6NwUqlvW56F6PHPmKjTTsvcJNlEcoyG2P3BR26xQs94o9T
	HN
X-Gm-Gg: AZFdTZfjRbWo3ftwMmyRltqJGH104KQQSl/VtcmThxnm2iHNM81Nx2oHr/eR1rvbHVZ
	1hp/EAEPgcwonVRO6ETAQ9+7U1E6LnEZQEQu0nbejk8WQc77j4MjITDnQYBWYE+5PeZrhsJyl0T
	7Q4kEZISjI6P8EnskeIEvvbzlXZ0aj1jYtDjiikjHPJsHmRA3ndzBqlKC4qFlzXH1mVDBgXzlJs
	USbOUsY2YkYDZIUho7mjg8uRu4fmLEfg0tT0B39s1ExgpfK1FvtxLcvdShMqzvcQeUfPfdPeo5d
	8PZlPlebxx3Ucq8+YhVKacYd1smxjzbQgO8ZNoKDX/KFjRqgL0D8pgtaXbdklpCLBQ3KBJYrfdR
	xGw0b1x0c77SxdzqDS7xqhwfRVvXg0BoaHAGLRi8HGnOoUxg5IHFMqp6lFF0PdUxSR7ibGe/U6d
	ukhIx09qf1
X-Received: by 2002:a17:902:f687:b0:2f5:a183:fab4 with SMTP id d9443c01a7336-2f5a183fbbbmr45082415ad.60.1797833793848;
        Sun, 20 Dec 2026 22:16:33 -0800 (PST)
X-Received: by 2002:a17:902:f687:b0:2f5:a183:fab4 with SMTP id d9443c01a7336-2f5a183fbbbmr45082095ad.60.1797833793354;
        Sun, 20 Dec 2026 22:16:33 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:33 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:11 +0530
Subject: [PATCH v4 13/14] arm64: dts: qcom: glymur: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-13-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX8PwneIPCmV/K
 64LAVLNYbq8A4W96DpRAZl5buByYPPE3zM8/uP6+eclq9r8nYzsDNC91dcOyAcGNa4zcOdDcYwz
 UZULdIGlxqUaZQDst/bZOTfPwwSRS8F1p7HWw4b5+7gT0LSf5+d99lKux/69c7mB/zf9te3OxQi
 GPBOYwVm1kHRinUvX0F8tJ4tH5u1/FTHB4K0mS1QGJR6lY/20YGpHUyRWlquvycxet/gDPmtB69
 ozAc7oa/5QM5cM5vScVAUfvNe9FTj0yyfskatcAHYpx0/PQBHpCneIAsmuMnMtHM8rgCn+FiX1/
 aLS1FXmDNzCyyzJAXZjp7b+RvLirGOQwAOO6OzKuWJoGhM0mNgAPOm+7AFqaHNh8dnqiI9I5QV5
 Pp4QgbxJwn6lU94Ww1uUyaanzGCvoDpW0HsGZQ0Q7N+sDongORBtA/BNlob7pYnclbgWU58ndzd
 uNOFCTjZMCn8YvfJ2gw==
X-Proofpoint-ORIG-GUID: Y4KuX5uGNOM69fUi4VUKbKBZ5RfdPxTG
X-Proofpoint-GUID: Y4KuX5uGNOM69fUi4VUKbKBZ5RfdPxTG
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b28c442 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pimPiyicOD4MdmKq59kA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX/w/4+BRt3ha2
 mTaIadkrdXOH7utNvmAcOwN1ZQ8T3yIVZ9Bd+MvRSDHSkiLQh67uvApinB2mGtzATAbH29iWiMI
 fSvZyh++I7zHTN35YRqxCj/bru+OIE8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Glymur.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f4326912f89fc24dfb151675aab07e8..bd12b98eb0a7445a33c043adf982da0df882c7e2 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -5077,6 +5077,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,glymur-gp-mnd", "qcom,sc7280-gp-mnd";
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
 		usb_2_hsphy: phy@88e0000 {
 			compatible = "qcom,glymur-m31-eusb2-phy",
 				     "qcom,sm8750-m31-eusb2-phy";
@@ -6418,6 +6432,13 @@ qup_i2c12_data_clk: qup-i2c12-data-clk-state {
 				bias-pull-up = <2200>;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			qup_i2c13_data_clk: qup-i2c13-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio52", "gpio53";

-- 
2.34.1

