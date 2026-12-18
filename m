Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576062;
	b=gw6JUL8Fv7ZnpLnCTuxRIB8lqj9Xh2cttU1blddfBVKCQbZX2ksrYgnOjqW2uNvoM10j
	 eXF1v5DOnVXMn2NOg+gQgBvwj7xXIRmr5BSzN5Ktexg6+oAhSvBwR4GSEZFTUFcjSfb6n
	 orhnLSZBeJmsUBZrTOrIMytERJJD8y0kCo0AABeOIBAt/d8bbu0QMwGuWNR6uOHyYk8tt
	 j9a6Dr9pUVhTYe1DeVZP+ww77MiZhcOzuyinKdFPMr1KomyvyqESqSrvrhhbPZ3iwKpzZ
	 ZOMF87uLd+JKhssd9qq5Wx3hAOhdO3K7cktflXsQwf2hr2OOJEdvzbkWdaQvdKEfuVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=;
	b=Ono0yrk97lAMeIdPjvrcDu+xL+U3kAFcdmK5lHZg1wwCeaaqoAZDTflCPs+bf/tvxk5h
	 K5mlgiiBEFJysxIZwdxtHBxxdRl/Z7gexDj4CbNX8W8EgLxt4pJG7pmWl8gc3Li3gSMbM
	 55wsYZcs5e9hUjMsH2FgJUDekazDgfaWXcyRlohyHZGWrYUnIQAohmj4diEdo+680Bblq
	 /s4i09ec7OC8nz2cy/5WOcbfrSapVcu0SYlNSFaQHK7tY3XWEOjbc2OBkqQv6HsymdRfz
	 T9eGTpQECwyMNIOR86Vz8alKmn5dY6O6F2g+o6aPdzB5nJYYn2jI2DpCER1ctMywIVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTNumcX8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXptzZzB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7647606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7647606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTNumcX8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXptzZzB
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bZ7v3234080
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:41:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=; b=jTNumcX8VpyQmTUt
	18GI0SKP1gMTBHt8LTImJdy1MBjkLD5d7RnHKHt6wfDhNih/AMiMYnwyICK2oj6S
	e+dFEX8rDMx69KEbSaF1k6/7yhDnZ+t4/SJ0l1YIOvo82hhI8sbH6Z9Sg8puH3s0
	sJk4iW1qkXalsh+f0OFyQBO/PWGLjvFkrlqV4gC+tAzA77gIlY92RV1aCo5xQjTW
	ZO2jAXRHoKa8m+g04KIUe6woDiIyk48oWp8SF7eNQ6/b0g8eP9oeSpEUKv9cY4xv
	fME8zMrZHbeqWQnnLTtCNGV/VXtdXUiSqxEITxVAi7U5+odQdUqvBIrinGC8OhMy
	0tELlg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90ucn5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:41:01 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so1199638b3a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797576060; x=1798180860; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=;
        b=PXptzZzBTgj9nQrCtzUDuEVCuPIj15V4i0kwiwC2rKa6HpYaUyw/IMG2srZ4fKuTM6
         s9lJyAIaS6XlrSKGdmyAgn1iW1TAOU/mfCpSaRukCRhP324csLhLBp4cfitzVN050HiL
         bJ8T3qpoWGB2ykPnWhv+ewKvy7F7n2WIbTUEInpBkyJVhy/uYQL4dzrSqjOZndmMU6c+
         peN/keZCfebWUyNCfKb5EhE70bYnFo9e44rZDXOrW9kNh5l9NOL1YmWteSk4Qny4uF0J
         Xr7JDNCrNDKOVCepxe0RgcBCZUhuxeKbqvGM5PzA/3qUPZFNfk4H16GISMuqFI1D5ciF
         ytJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576060; x=1798180860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=;
        b=M/I8mMW6WcIgsfVJh5i23m1iRxkpK6uomA4wS4K4rIb4JF/BYif717AG1ccjholcwU
         BdiLQVPtb1vFQ7GSjSaUR4vusmqulqrbpNqcwtNm5tjHafRJ5akiFUSMnze5gDPB8xOJ
         68R6zeNBK89E1GFA9uM4/bFk0ru6ZfQ5/Fvpfk3TUJpP6w/Uw7nymO75REzXpYUHEXx5
         2kEHz2J9s+dUTQafNdhmdaYGsUU+aEs9/i75m4rFT0sjHwFH7ICocv5711RLXCVyEUYK
         wCRNohJJnntzs+R2aoJNy8ImlrG6t3DDtZIIOOVHpRJx339r0wKwQ4Sfh2O8E78FSDFU
         jR0A==
X-Gm-Message-State: AB4q+uFAoK8agRS36M8znZWkxFqKB4Szf/AxrtK/mAhCLq7FAqS9MwMQ
	mpFfpvTBh9GpL5aE1diutOdjR+xZ7wZJiOAVONqv/BR1QzBowv7VL2mwnqlXixbhbxyjb+3XagY
	EFkRcyAnCj822Tc2aPw2CF85v6Jc1PU9Co2zKPtvmGU42RzA/Sjs+hJ3m5PMpeh/s2iGU
X-Gm-Gg: AZFdTZd10juxj+z5mmx+reSxoE1UYUR86kYsUCdImBkjDSANfZbvTgnQnI6qDYRMsno
	mEbXT7h3surgwPxfDkNogf4ZC60/CZd9WFCanlo315vcahO2vBIMRz/PHqO5/yfxTLjm/E8DQyu
	mNMlcVaVJVkxuro3ib0ovnPWLf0S2AyAKndYw31NkBkpZqXMgfEO7S37yYowF/QMPR75k6qrpUu
	YGILSPtfOX4fOdHYWZChT0MFMI8bPkB1llP5zAJKi+OPO1aMHWUXsjGspLvuOhocsDzXZJAwNnJ
	wSATK9UYFQumcxCsJVsfx983XzdqHeXbEpjTSo8Zi+fNFjn4Gp0Rlp+zfFWOEzfa5vuONsN0Rvl
	F6UW+zGyTj7TREPEflpqeAojzwSxdWm8oJjWjiXXfvbcPWWbaQwHq5VA5o2tPY6NaTJY5zHDJyE
	fq9CusR7kQh4kA3Nk=
X-Received: by 2002:a05:6a00:448d:b0:8ef:10cf:da85 with SMTP id d2e1a72fcca58-8f210f10bccmr3312856b3a.58.1797576060326;
        Thu, 17 Dec 2026 22:41:00 -0800 (PST)
X-Received: by 2002:a05:6a00:448d:b0:8ef:10cf:da85 with SMTP id d2e1a72fcca58-8f210f10bccmr3312834b3a.58.1797576059785;
        Thu, 17 Dec 2026 22:40:59 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm9779152b3a.34.2026.12.17.22.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:40:59 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:10:31 +0530
Subject: [PATCH 1/2] arm64: dts: qcom: monaco-arduino-monza: Add camera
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
Message-Id: <20261218-monza_sensor-v1-1-b2bc4891c1fc@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
In-Reply-To: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797576047; l=1496;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=/EYCccsJEw4D6H9LNK0if3lO/i+GZiw0za8DN/eXfQU=;
 b=hLVDf07EYQjGgDOFqHaoFq4Ww7YwoFY2vXVykYAlzpaTpbZhDlU4CRmL7Mdj2iy9GXLYuJjq5
 gc/VfJSv9mhAxkvVPLy3eCZAyDm+LTrfJ4aSvLooDTAOw5YIHkryAQZ
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-ORIG-GUID: FcktD0WJVNBofX4gsqgU_0nO4RoMgmRR
X-Proofpoint-GUID: FcktD0WJVNBofX4gsqgU_0nO4RoMgmRR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfXzMByLFk/1x04
 LAlGM0YFK/RWu3Xx0C1t+OPpWrGat3ARWGfaGKKzMB2qr845j4ZlN0kfzgkiGSLtV7Rme1aH61U
 K2cGcm6ShgFOSn8iy/oUGP13B3/DQqgt+/hp6kIUoxud7+s2NfMDo0SU15nDN36kGF9U61Z9T7q
 pbniyxKszmDyjOcv1+ej/uKtAKcxPqa46LBB+HZ+rcnHK2h9vVpoyci3lX4BLfFSFEV5VX/Sh10
 pkYTBo8ERRZZxDxoW3BHZLujBqEn/CTefx4E5HDsocmH/3xXv+jWg6Whz1BR9CSdFTW0bdQIT+w
 YEBv/3nwhU+aYokqVCnxddVHZAXwdh8/UbgMc83w7Oa841h5S3kw3lEB5iVJ+sLaBAsS5r8Cwt5
 y+U43gzaEAYa+bgDWJudU3Nvhzqa1bOJUUKSTUiWtvb+jFilWxQsZDDQC5HRPyzI7PKbwnX2KLB
 tA/cmCz4w64TGVBsnkg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfXxQ4+l4Nh5eu/
 TLPN3Cq2YmnghW5rUjOjrahik7Q0wDhQGo62ilDyd+E20j4Isj5VVsgmhMzIwdn7m1PtG3avG4d
 yayOSF4GSybJ42KxJDoDR5nHQUFV2Pw=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24d57d cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=eIGfae2yBcxxGB5RXN8A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180026

Monaco Arduino Monza exposes three flat camera connectors, each with a
dedicated camera reset line.

Add pinctrl states for the three camera reset GPIOs so camera sensor
overlays can reference the board-level reset pins.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 51e536b6839fced4c0281b2d90e751f21e56e0dc..4315cb8f9eceec980263d867904e7b559f09127f 100644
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

