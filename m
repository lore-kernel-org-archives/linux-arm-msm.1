Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655149;
	b=2aSuzVg4xkl4J3qlAndRyOvfZlY7iNi8ksSmyv/rMqGX8p1fTrcA4skD8cAqFgFBGVB8
	 3OU/qWqLspv3PboT+7w9Q2J3wMqVa8SdNXWI7b5vnPWZZNyMu5WV6fjBJZh7VFB1zcOqb
	 7F/pnemUVYh74Q+ZmqP8JcRhMIVmAuOzRaKjgmon05+ouLzbf92Cnr5Um+9Iq/p31EpgY
	 jD0e5Bw5BcUFynLK1Jt0/M8saNNKaI3/RwguXHcp/0uHF8W6TEOiAMdWfScHyK6VYTEr5
	 CeXBtKFZoH1AABVYQ4AOJLVoMmtLMIVEGP70S+ZhboWEOA2mdmxYvj7tsf5trOj1uKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SP4ioBXMGdtkZAaqtunLGjwt4RVgXRlzcXvauAM0Bmg=;
	b=QbkIb5Tue5IRKzl7Y4TPvMebfTFEH7FzbR5aDoXdd6jTcqKC07rcYQbXme2clDWcUCAg
	 Qun9PdoC+5gWAj9S+idTC2qyQ2FhgpEEH0KTy0ScXXckzz7gvfdQXGD/oslReQWMqgYqS
	 Ig22ds/Y57VjETFOTpvBDg80LQnfwfTqPc0EO2SR9YgNRKMNphBS7tV+3TNbjCzpzTnXT
	 IhASXmD32L/DiJZJQRtolz8e4wj+HBlzEpDFyEsGXD3mOvRCA5kTsLxe8u4o9H1Am1gMx
	 wFu8LzNXShn9oauD6eaxI2x+iC5CUJx9Wzwj0hooeNdw2Ibz7+jgakVSrwaJLIEH67Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GVK+jFR0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ivCbBlX6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481D0606A32F
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 481D0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GVK+jFR0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ivCbBlX6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2l3J81622832
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:39:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SP4ioBXMGdtkZAaqtunLGjwt4RVgXRlzcXvauAM0Bmg=; b=GVK+jFR0XRHLuS0E
	uJPYXDH9gmXpn6un96mHukoY+76des823oDTPCHEwktssUeSsLhFkzlIwAV6GGDk
	snMQsL9CGbA6n3R1V0jF8N4v4U+DbSAsnMVY/fJAYv6ZWeNdC0yGNxSJNsGTTVbb
	RdElMQbtS4lPRfSr3zmvees41atDgj0hlVXdmx48konPsEaSD6jp4a0FmpzN8eYa
	d7KXnZiyDZaG139CJyCO9vssKc+5JUIRjTo5aAXihC9jo2arOk6jtRbnighez9pz
	tAoeA4v4XoeWUSsBPAYM3I4vsGQiyGdvJs6OuZl0lxUPqlHtvBAvwrQ30pUZ/3UZ
	Iesvjw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nrhfq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:39:08 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso3306516eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 20:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655147; x=1798259947; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SP4ioBXMGdtkZAaqtunLGjwt4RVgXRlzcXvauAM0Bmg=;
        b=ivCbBlX65aLyZvXxlIeUSlEdlbdtVTZ8yFsUdNBrS23RtX2MGfShthpWjfZlII3Uu+
         Ugl+NFf/oKIWiYjKJX1JiWDi1yKkkM1R/Im0LZnWH5ckjTkjY+XFZnipZXQvAYxQUpXR
         VDTesS4AQHLz0coMKShLUBZrkiZ9GDw5OmBGrh/bvMSk7i6hAofn+fWpmX4KVH1e9Kz1
         NArOe4TqnhmmB0uQTrkw6YmBUP6l837VoAp/W1AkBkbgguaQsRj+OUyXPV1t3Bi1q13U
         XvF0y04zm0nKgSSLZMHDvNI4BQde0WuuCDBAJq0MEwbQWDEHcXMpo4rE+tAXzBlvoiRW
         eVPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655147; x=1798259947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SP4ioBXMGdtkZAaqtunLGjwt4RVgXRlzcXvauAM0Bmg=;
        b=Vmbv/P/S+NXb0zpBPIPeN9fShqKtT1aguLLrJRB5XnLHEJJFxfrQqXvvPY8wnGptpS
         WCmSReS+wlC3VUZQEM21qKVgSwis0+ncUmKbu1cQg1T6FFE2vl/TkXF6sDsfTRRIbmZo
         prcuQXjGlBSU5V4PqligM42HqYhkHP/LMdaTNznBWLekpJgb2iNFNKrn0NfwwsV34MtV
         3YT8Dm0Z4d+h9f9uA9I9C5eJzCP9a8SUE2xH+o4QLey9JgEPH6gRQTDXHhy0PIQ/Cjlc
         l2ewnNF2/D55I6MKgrLq+hPrdw6I487Bkt3ZGoM5f54oIxcQ74t8CTrc0dgn0OLJmzMt
         S4zQ==
X-Gm-Message-State: AB4q+uHFB80qG+Kp5NKi7Mzw4v8SHoDX1V9/8YIL1OZlSyVwpC1ZSXjx
	JEcgUfQp6XJ/BoM8olsQxe6StNukeWFwqkD21X/rGf8SVw/Gs2RB64nd0BL8aBnDyCfD+SHjTsc
	hYDJbkxsKuwTT1kYEi08bDOtPrOGCPXjEf0CFT080b5XbtBvNzHcUZhEsvxlCkPasRmxb
X-Gm-Gg: AZFdTZemnoDtKSJYYVWAIV2LLszH/EuwkjXkR5V+YqT0FjZsRLMA03B1iTBRezWG5MN
	0S46X5zPYBIGxqbTrPcpF8ccJbdWjtg4bLOIk9sDy+ynwngV/szAazmWgxVMAT/26bHtSZMugrM
	KXelmvGeB/CAQ8RhLAQRPudDfSoctuiRH2Sgfidx4EpPQGT7fgi4lV1kTXRvLW8B6xpYoS2Brkq
	rrV7yzm7VDLFAjfU4C5aehyBRVbvPegu5gJVJXtLZyr9oiK/zezyv4Qgd+xjP+UlTsrmagCbdMd
	crFtxzfuwc/ey+6XwEKxeO8dlv5Fek1VkNlNbSkOvXqHnX7PJKlkrSWfjpblEQCx9yue1s6Do4T
	xhorwx7dSqsJf0kvuw/OAsxn5tSxQRyuSVk50V+te+VmKUAGwtmTUuhFvndOQNEBsgqIErEax0t
	C1ifRfnUmGWQUovL/nb5DPETHrT6JWYe5CAXaw6qUs14DalXSEjzm3XD9kOQnV7JTZGssbGEWPd
	P7K2T2uU5DWpmT+
X-Received: by 2002:a05:7300:cb85:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a9a3af162mr990860eec.23.1797655147312;
        Fri, 18 Dec 2026 20:39:07 -0800 (PST)
X-Received: by 2002:a05:7300:cb85:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a9a3af162mr990818eec.23.1797655146739;
        Fri, 18 Dec 2026 20:39:06 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.39.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:39:06 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:19 +0530
Subject: [PATCH v10 09/12] arm64: dts: qcom: ipq5210: Enable the PWM block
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
Message-Id: <20261219-08-dts-v10-9-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b260a6c cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=Z1SsOzVGKYioKmY9djYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: r5XKqqRs41-_1oCeU7AzXJB2J1pearCE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX8PXd9GehS+69
 4u84bKRqbJtXjmb41cTgY5sPhjtNhAdrmve6Y2kPoBM25c8sgzaNlFtOLd3CITMJxNoVnWqoNrS
 VkDEcuQ3qcS3aqkt+8TiIARCRXAD0wLkRhG76L8wfn6P90sNgIzu5hbD5KCeCRT2Hlxc+Z8Eq47
 Xs2v3a4Bk8Fc4A624rwxHH/1kodbG8PZhrUTq0E0SYVcdux8hsSCFGBjJFm7f5ZTqXQ0i4h8WFB
 sX4/d/Mxzu984tBM7A7pBQN40I9UVHG39gVZthGqy1lj7+uVyCXgos0MwCqjmxlU01efLOxRYfp
 UyqN0RR+rTaL98+MLkVPZdOdV5/OJuKS+OIh9JS9DLTkZilvuxjryVh64Hx/gCId1zNNfhmxUeO
 d5v4wCHfyF9YZfc+Mfu7/l9uRRRlwbVLkzFGBwW+mKk6qxYu/BsK8jI11s5vppnDthr4xVPohaE
 3OO2miw2blvyKwisNuA==
X-Proofpoint-ORIG-GUID: r5XKqqRs41-_1oCeU7AzXJB2J1pearCE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX5bUYhRkrO5TE
 EX2LMAskgMabLplNrfPTcKZHwzajJRjZn+UvhI3GitygEh2cI+g+dkSu7nCsQjpygo5o4e6Qr/e
 0IV7PWxiynaC5VXCUrl9Pkv774GfC3c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Describe and enable the PWM block on IPQ5210.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi |  7 +++++++
 arch/arm64/boot/dts/qcom/ipq5210.dtsi               | 16 ++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
index 72db2886b3fa..3d2bf6eda158 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
@@ -95,6 +95,13 @@ &pcie1_port0 {
 	reset-gpios = <&tlmm 29 GPIO_ACTIVE_LOW>;
 };
 
+&pwm {
+	pinctrl-0 = <&pwm_default_state>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
 &qpic_nand {
 	pinctrl-0 = <&qpic_snand_default_state>;
 	pinctrl-names = "default";
diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 2be33ffc93d9..5fb63d543d7a 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -396,6 +396,13 @@ tlmm: pinctrl@1000000 {
 			gpio-ranges = <&tlmm 0 0 54>;
 			interrupt-controller;
 			#interrupt-cells = <2>;
+
+			pwm_default_state: pwm-default-state {
+				pins = "gpio11";
+				function = "pwm0";
+				drive-strength = <6>;
+				bias-pull-down;
+			};
 		};
 
 		gcc: clock-controller@1800000 {
@@ -423,6 +430,15 @@ tcsr: syscon@1937000 {
 			reg = <0x0 0x01937000 0x0 0x2b000>;
 		};
 
+		pwm: pwm@1941010 {
+			compatible = "qcom,ipq5210-pwm", "qcom,ipq6018-pwm";
+			reg = <0x0 0x01941010 0x0 0x20>;
+			clocks = <&gcc GCC_ADSS_PWM_CLK>;
+			assigned-clocks = <&gcc GCC_ADSS_PWM_CLK>;
+			assigned-clock-rates = <100000000>;
+			#pwm-cells = <3>;
+		};
+
 		qupv3: geniqup@1ac0000 {
 			compatible = "qcom,geni-se-qup";
 			reg = <0x0 0x01ac0000 0x0 0x2000>;

-- 
2.34.1

