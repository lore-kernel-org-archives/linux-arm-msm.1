Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023630;
	b=q2O2H1uM9648NswPPzvGHlBBvFh6oobQPESrc1jYA/hLRweNe7bflGr5/xsbGetf24fd
	 7emL6zgG5FhDCODnQOvob/eRJZHu59dp1nb4HRvgQIjJxGxOehUpKq23wML8bpXVJ8NWx
	 TU0iURjkOkzWGBQqBseVe+jf5ReTslpcNLr8pPNPO+i2Oeyg55r+7oW0y0C5BlOboPHE4
	 TO1MhqFg2zR7nhifAa+LZaD6Q3CFhvWvqRAn5Y6p7vRFkr3nT7qsjbSPAd3Tmo6TKuXKU
	 O68xx1rO9DpbAws8vYmnwxDHERyG9smznNvCw1zRUCp4UtQzT/cI6AVlOx20ZnJqxxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023630;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=;
	b=hdxIsYO75EiL4BuM+tZjy0qc9jlZ2U8GWxV3uo2Nke/VqvZZV4l2vvwWrBvCg+z7Jqoo
	 kKg1PfpFnC6pGoRMetOWv0WdMIykdS1+61Ou7ckgrLAWJ1udTwzZx3+9V4UdZapr7PSjb
	 NT3dwqul7ChhXSIn7+T6KLBFqNxCcVn9ZJvAhmXVVd0tiFRLBksWkhrPnPOnM5zyqgCtT
	 NzEnuQm6v4gJ76xXfl1/2GbBYGYF8bT/+HND1j1AsbgKJ3zd4iH6T/cCXnsgPkfpjAqB9
	 HYm/IhmAfufgwUtgZduLgXFUHqeUbSCAu3GVzaCQKKp8XFgcRf6M+uDzt0NSb/nVTHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RQ3e8BUk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ieHAx1ms;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B0F606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B0F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RQ3e8BUk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ieHAx1ms
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pBlQ2160337
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:00:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=; b=RQ3e8BUkM8QmuQut
	spzOT50HVXVs6oaxD9wp4D5yqT+hiDu53Ycne+U0F8equCD+l8tHvSevOYt3xYtc
	vUPLn4zkYW6sAvQvE9/K0CseMYk5vN7UG6WkJYQ2sUxvmFcrhMr6bTq9xMz/Sd6t
	EhaaIhODTPmlX2jSiaG22hLbx+WXOPsMXLYyF8fLozA4+ZuSG4OLlTVNjED2dBfs
	zsQ1gqx9Pza/35HgZCMmh45Nu6xW4MsfwJPvrthtNdoxbkNORaAKtCjijeRPQwru
	nP/zhwaP84CjQ/Lln11LxU9oSj/QsDwkHTGtpczfMvMEdn1LcxjU9/C51MOmMS6+
	GiP1xg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st8qx3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:00:28 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso1501440b3a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023628; x=1798628428; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=;
        b=ieHAx1msx0bCNP4mTyLmKEibH+TzksqbybuJOKZb+QxFCL5HuxYaBBbKrC4LhtwoFz
         AiKbUBupgPgY3jl/xK1p12/rq1TBA1ofcYe8xJfeQIweUQdfT7VLEJd/rlN/Zbe0Sxpp
         xcpPkUd9sITWVTsemb+eJ2h9cihJ6rG626/aDOnrZ+nMNRz4XlTPfgXbgCM1vxOPeRfg
         8ka/ixX695f7zZ9QqC5aDDfJ66xwA30V60CWjU7HvT00T5g9FWcMybI8Jl3OruEC+i/Q
         D3pnKj36HmZY8TTGMmc++iWb36Wycc6vju057sfyaATBky5aSlWMxkB2aSlR/wjlboNc
         crpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023628; x=1798628428;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=;
        b=2ZFMhGOtJNn53nGmXgfrCm3zCZvGPWenNSDD1kPSPkNZTRmqIfL82UWGyZ20U4sOf5
         lmSvQSQYNdqba0sJ33i+cruRsnX3+QmEQvjfSNsNGDEKNzj2BESU50GcbQIWUokgat01
         ePCL0lCASvsX9XO2J0o/YBZuQvfd1GUQwpmsiXMdWQ3+vloy310WIZM3dzMafYSIeiJe
         bkn3gKrfZU/fqJV1EFl+e1A8A0bRr0lV731GKj8B6LIOrtkgbJNnASwaiKsWkv1xr4Qb
         D/oz+peXqZRTgenTxzeQamNln7NoYtfZicJ8QzgsxgE3SVLY7kdSPJy2N9aQx2vW0RKL
         E66w==
X-Gm-Message-State: AB4q+uEx2AzNFFSd6ex7x/fHMAxNBUZuiqilZr0OxbfLLQMT/TqTaHGF
	+GlTpoJvnfA2EqSbFv/rtjB/Bv39p2N4NTi+034ijexcmF7VBYUopNKCvjx0hMGvcwvCk8Qy7oS
	1UYpcNA6kuTMxyDUc817T/BwmVeIz+zHQU4dinaZya7zHlNRmv+0qNiBsyzCQiMRpSsm9pr03hP
	F1
X-Gm-Gg: AZFdTZcAXS5xaU2X8pJ75bPzSp3k9eBNwztVIVt6AAsYYlmygQfqoZJEfUvbUKniP6L
	si4lT+h88K62k+qx/eiNeKn1fy+C7on9S4UYDvXFBqVXJ5hNpKBNAr71ooMQ8dq7aTs6LVmHN9w
	goNne1z474INyuyyMjoPYJf54g5F4Vx35lK279QyK1JOAFE1j63LkSw25egqgjTKb+fkPF0+NHY
	Px8W+IoS8qTHeifGNGIcp4PsjT/TyGEK39p6Z3rdxt0j+/h3EejePoI9Kj0Dh3FUJIRe5QgALtS
	HE1n4Y6EyYD88bV+JvVGPiUY9avCxHndd5n0e26TN4bJBM2i2xAXGhidCX0Ai5l+BFn1joMY8ny
	iGEh9G0ZRyXK/HoCCC/cB2SV0zTh/+GfaHQiKzWp3JxEXMLY/m7ohPkDo2Fxca2Xytvor08ET72
	WAJGT2I7p4SWmXnxk=
X-Received: by 2002:a17:90b:268a:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3bbbb7c6913mr4730505a91.62.1798023627574;
        Wed, 23 Dec 2026 03:00:27 -0800 (PST)
X-Received: by 2002:a17:90b:268a:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3bbbb7c6913mr4730445a91.62.1798023626761;
        Wed, 23 Dec 2026 03:00:26 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:26 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:30:04 +0530
Subject: [PATCH v2 2/3] arm64: dts: qcom: monaco-arduino-monza: Add camera
 reset pinctrl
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
Message-Id: <20261223-monza_sensor-v2-2-b1abc59269db@oss.qualcomm.com>
References: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
In-Reply-To: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=1557;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=a1cp8dwXc4aQuVQkH9jR5AAqHV3DEtVG2DRZbT6vaYo=;
 b=O5vsTVZ4Ek2i4ZY2HsUVXmc5wNlp5dhXXGwfyTm2zOJybL1BFTgABPLBOw08RihMRHmSJmuz0
 J/bg//NZDGFDWH8ObKlddBcWFshl2AwYF50/s0D01xS3QDG9fJYyenl
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX8WE2idAxVf6O
 xXV2DkhWPg15wDR8kXMtx4MWY83DjOOP3viSFIty0Uin1sYfCNjz33WsgXWMIZtjySyMc7heUy/
 7QfnGwDnrvorjjSO7varr+honoc+90s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX99h3TE5Xw9cQ
 8aKkqoUeCe7TU4SORN1iktDNOcBua5777G8AnmiSgWICW70epLRAc7sfLiv+IW/IJc1ebv7rUKQ
 dnInZXs/2iuxBg6Ucl6fVXbR2JMJNr4jKwc6aPVqMFubVKi12b1u861QBlHUYXjuaODsN52d4Hz
 Fo7/qM4zqADvU1FCLYWe4zWgtZxVbOB5ToMEonbp4nGpsd/Po1zyT8TIvpUgh3HvjSqUGscgUoz
 +m0d8JVmojyQlicvoB1rW4fTQhs3F6wdofinQ/KDQElhNJHX+pzF+NnWDbMtWUxNqYadaodwUiD
 I0bwnOuD55UPeU3+vd7KEXo3bbchN8prIBDd8OVAXqFaKjzJm6PTww4VtLhSXxLSHyKvO/7JRY4
 Lci2+y/R/icjAcLGobLlur/noC2MrLGiQb0zYAUErK1zMJ0LkyinUXrIwcXZ7t73cwXq7CTqfHL
 FjBwGD5bRE9TbjN52GQ==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2ba9cc cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=eIGfae2yBcxxGB5RXN8A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: aN1ee6H3PVdb-knRbKY9vGf4nM-5RIxF
X-Proofpoint-GUID: aN1ee6H3PVdb-knRbKY9vGf4nM-5RIxF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230041

Monaco Arduino Monza exposes three flat camera connectors, each with a
dedicated camera reset line.

Add pinctrl states for the three camera reset GPIOs so camera sensor
overlays can reference the board-level reset pins.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 70df8f9e66129574c62ec7060742733898d26ad9..94c85b60115e84ea1d9f7e8473e791c38567fefd 100644
--- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
@@ -729,6 +729,13 @@ perst-pins {
 		};
 	};
 
+	cam0_reset_default: cam0-reset-default-state {
+		pins = "gpio64";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	gpio_keys_default: gpio-keys-default-state {
 		horizontal-button-pins {
 			pins = "gpio69";
@@ -743,6 +750,20 @@ vertical-button-pins {
 		};
 	};
 
+	cam1_reset_default: cam1-reset-default-state {
+		pins = "gpio75";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	cam2_reset_default: cam2-reset-default-state {
+		pins = "gpio82";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	adv7535_default: adv7535-default-state {
 		pins = "gpio93";
 		function = "gpio";

-- 
2.34.1

