Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229748;
	b=bT/YK50qn5By7TXaZrPry3373u0XPOBPmRaAB+w2OKMxYNm1xSnE6ar29KRkOdeSYKSL
	 W6yNFPPd4qDICudJ8AFIU4AINEPRurv2sSzL8E3CXDGN2Hrbl71xCW0BvU6e4G/PJIzkn
	 yzmaZVyk0SmURALqoOQ2lIetPjb+G+9YyOevitiAw4EC7nG+DJNxpp2oNcx09cIRTgTmC
	 gL/yoHTkYlsApNJq7wYM9UvrdkrVnqhAAZhyKS28GDvdK9hf5UM1xogG4fNO1vWef1is/
	 vfLgqoKyTv7vc9XhERODvvvXC4GSVP4TPOzZwC6kWJHSewUB2en766ArFqISQWVLcXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ag95/R3uXFHPg1R0rCIrV6/Src3BASDqQzI/QqiG/tI=;
	b=HQu7R4eANf2UmxVJPHzJmA9AsIw9Onj1+ySkeiJHDWG15ly24p7QalyCKMseCK3h1eqN
	 6/8es5qChOrQSK+Ifp5sqcXk9mpN+iLwoJsZ75ZxC1CDGVhBiIg8aWJrnqHcTW4CQPAQB
	 MQEeeaAOvGk6bZQfPqQQni26Zh+rOKxhY/DPg4lfcwxuqF1awt26VA1VO1xuA0njssjF8
	 FXpawIV6qcaHLK/5QFujwpCfaMY2P0K+XZFtgR9pj/4ELyRjigihH5a0rRoYZMIklrku5
	 DygkCg5zJ7fymvbrX0crsy4IDnPGplHmcLEAXT4I70iOZZlKgrH1hDjG5fzdSvRfOOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B6CN2pgp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+dEmx7l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580B8606A330
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 580B8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B6CN2pgp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+dEmx7l
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3f1Fg965648
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:29:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ag95/R3uXFHPg1R0rCIrV6/Src3BASDqQzI/QqiG/tI=; b=B6CN2pgpIgRE+Ceq
	TLTcSIDBHZbw81klIiJJRO11CFDL/0TLmGjNtm6ykuM1tneBhu2vXKG9wBnJxChE
	sXZJiETr3MRMOOfvzu7fpS0L6hcCDYcYmp1+7u168yD0Dy0wb8g4ewvEB1AMYws2
	7KWBLWc/gfsCHwRIYvRNcdB0o9qoalnmlF028aP4Mysrx8yGHgnZ+5CtuI1f3XeR
	OgeGQcVE6KyALq57b+yAAkB60tI55zyG6IwGyPa2SYAAYHx6kcqFer6K8fS0KhBk
	tM7XSVb4Ypyk0yptxLSY37YPzyQKpq3r3qZ9vYJqr4tSfzfaqIGjqg4BTrAtxNOh
	bMfGDg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykvcnfm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:29:07 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso14838395ad.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 22:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797229747; x=1797834547; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ag95/R3uXFHPg1R0rCIrV6/Src3BASDqQzI/QqiG/tI=;
        b=T+dEmx7lUlubKrR3eKEWjSowBQRCGbZaXHYruPSsnKiwsAQC2jhMfrvA6WG0Kt5ht6
         /pHfLRnrZ+nAE6TUn/Ej1fxCRcl3Q6vAJT8PzaeQ532tUjUgrCWqPTTunmaeX5CVvVHz
         OpZtFqMJSL8HnXISV0GfqUle2ZB4ZA2hJ4R+jhUWokvaSVDUg7Gja3NXrNyyXCbeFsiC
         EXSJhWQPkLs2pybpmJ1vhcgcCTCDHmYsJN18yv+gWJ8RT3b2i51YcnzrTvNe8A536ShP
         CDAMiizNRMQ6OEjOVVdu8drvoOcvONcdjLZw4V5ZbfAS7GePrhcyPP80CaRToZWk8Ddl
         kn6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229747; x=1797834547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ag95/R3uXFHPg1R0rCIrV6/Src3BASDqQzI/QqiG/tI=;
        b=cpJF+Om54fv+SCPHlKLMy3VbeJL8oKB81F9H0coe0642hwxuZVsVMMWwSHvNI2hyM6
         /R3E5lh/wbJ10Mfvjxb0dBGLb5g4UYQ2YFj/UdJ1pK1UNY17c9TqDJWUR3bpOnSmBf8Q
         ohmtBqyJxpqn1CtOfYhmzjCPA7gsoVj09mNHuY0+sdVUC+bkztXeYR9RuSG9WSt4pikC
         xMEmySufdKll1ClO+ejASQKg6sxKangabiRq8RQhuzNzm2vEHJudIU+rxkt2DDzpaUdV
         sVYSm7/Ih9w+6LQdMEABwG/TMKcu4OfOXRhZ5yGC1UaNxxtmlZqZu2U31CCPfmI2F0YK
         m2vA==
X-Gm-Message-State: AB4q+uHKsIy4QiV7I6nj5OsxsHP6KeTfTP1pehYwZNlU+kywBXGujohc
	Dv90gnR9UUlv/I9y0JmVkf2TSMLPGGMUCScuEy2QZ4ZkTIxjoPunv8Rk7eOTyBuFV63gE1KVfiX
	TPiDc1pmTtDfNX7xAhJ4NNFd87dkN2a0riMjHRb/CXJfzuazn8W2QKeEZkbpDWDH0SoWW
X-Gm-Gg: AZFdTZflOGLNmu1wBegzFmGXDAQjwDPWgSg69qOtRJnL1H4XxBfcVkqipO9Oeah1lF5
	g3/ZUF4ZrSxPcbMPcIRs6p5GhNAHMBNCzgNmD/BRMvBzw/jqi8Syh/R6E4RFNYxms2fERylJX6U
	kW0nPUrQ8wbI32lzukB8jPnzj8ruz+dNCEJ4vft5BTTfT9KD77v02fEVFXYP6fpvU4Gjj+pnulB
	bWzeYpSO5FSI3tur4CzvLzMPIjggUBKew90WaEhYYhY+obUK45kvj1mvBzgXy88m031+y8fH4TE
	XzDldKxw+mEBIOGdvKZnqOYRGKaI5tWSuWAfTmVGm4x8cVG2B0knVTlUmPa+tUyTJ0Olk+MHd2d
	jvhLegu6rXjaGM+12qtIEIoiJOCu8CuQCds8sIHZN3Y4R9PH3cLdvw7PpUAdt68JPnDehDaV9bg
	eklDa5f0YER7hM9g==
X-Received: by 2002:a17:903:2984:b0:2f0:4f8d:377a with SMTP id d9443c01a7336-2f49f547231mr45048765ad.34.1797229746786;
        Sun, 13 Dec 2026 22:29:06 -0800 (PST)
X-Received: by 2002:a17:903:2984:b0:2f0:4f8d:377a with SMTP id d9443c01a7336-2f49f547231mr45048465ad.34.1797229746342;
        Sun, 13 Dec 2026 22:29:06 -0800 (PST)
Received: from hu-smankad-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm32635435ad.16.2026.12.13.22.28.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:29:06 -0800 (PST)
From: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:58:42 +0530
Subject: [PATCH v5 2/2] arm64: dts: qcom: shikra: Add CPU idle states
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
Message-Id: <20261214-b4-shikra_lpm_addition-v5-2-6062abec3ce2@oss.qualcomm.com>
References: <20261214-b4-shikra_lpm_addition-v5-0-6062abec3ce2@oss.qualcomm.com>
In-Reply-To: <20261214-b4-shikra_lpm_addition-v5-0-6062abec3ce2@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>, Marc Zyngier <maz@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>,
        Anna-Maria Behnsen <anna-maria@linutronix.de>,
        Frederic Weisbecker <frederic@kernel.org>,
        Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
        Darren Hart <dvhart@infradead.org>,
        Davidlohr Bueso <dave@stgolabs.net>,
        =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sound@vger.kernel.org,
        Sneh Mankad <sneh.mankad@oss.qualcomm.com>,
        Maulik Shah <maulik.shah@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797229724; l=5028;
 i=sneh.mankad@oss.qualcomm.com; s=20250818; h=from:subject:message-id;
 bh=6o0a44B4yDjTi7ut4q0aU+MmkZ6HsZipN39mgd4l1WE=;
 b=fWzR3EaagJcJj/dGutRlCUxQ81WpZycvrsIprg334qRrv42SrFkjoMcbDV9lDIlu9/VaAo95b
 inpJHQ4ehS3CgI16bkavb9p08jdJ9puwX7AO1NPpOCetFuukuaxCI9O
X-Developer-Key: i=sneh.mankad@oss.qualcomm.com; a=ed25519;
 pk=sv57EGwdcfnp6xJmoBCIT1JFSqWI+gawRHkJWj/T2B0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfXxsEGh0lg6Eca
 MUERy/M1NAO3dbMyg6AziW3lw7m5wGc4sPwC5HYCxSv1Ot9jEK/yE68pHsDoizZ0DzNgwwnZ+bY
 AEB+6TjHWU/EMcugOCsC5KH7a6cH5Ds=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1f8cb3 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=oZC7bev9MFt5y4JAElUA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: gZgJ9BDyD3pP5xyvc8yOZU_aY5OwoVgA
X-Proofpoint-GUID: gZgJ9BDyD3pP5xyvc8yOZU_aY5OwoVgA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfX52tT4gBw8Z42
 Rpt/KgkArlndh6yW+h1aTFli+8OMd1UtQHuPEJVHqUeimDXAYaKqmnAXIQstUaDKtSjS1eE/DMi
 tUnu0bXdlaSSHFBCET1PatSzHJ0Xr0oHLuZs31puZtUxESWDnxKEDSgr3dHOPtCiERvO/g9uIWH
 PFCn4KwSaL5mB18vsa6qy42l+rEmG9RP236IHruV4hAXytLEl7wqGAlE+yV4EkLQjhiHf7YgGbz
 hq/NnXXi9v7XU2tI+ech6o87k5X75rRoGBqfcrria1ZvnXk7Lrp2jBE8eyhivbMgd6s4rVVE/iq
 SRkSeU4Fl5pe3LWvBbKZoDVorUKqEVtNeWZcZcQ+6KtBYZLyi1dzt6/8ekMEKZbY7CCT+0YLzee
 CyxOd/c2KbxEohhQUW7J4okj2Vh6Nv4otPKV9Cn2iOA2B0MYvEdWtjOJhmi9FNlsFsPbz4SIT1z
 M+OQCoIIGpSoB+3AAGA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140025

Add idle states for the CPUs as well as the whole cluster. This enables
deeper-than-WFI cpuidle.

Remove #power-domain-cells from MPM device so that the driver follows the
cpu_pm notifications path to handle RPM notification. This avoids other
probe dependencies that arise due to MPM being a power domain provider.

Signed-off-by: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
Reviewed-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 93 +++++++++++++++++++++++++++++++++++-
 1 file changed, 92 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 4e5bc9e17c8ed8914733ac9fdc9b69128b40216e..74be82ae50d16c7dcc7bc7af4deb28794efd47e8 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -40,6 +40,8 @@ cpu0: cpu@0 {
 			compatible = "arm,cortex-a55";
 			reg = <0x0 0x0>;
 			enable-method = "psci";
+			power-domains = <&cpu_pd0>;
+			power-domain-names = "psci";
 			next-level-cache = <&l3>;
 			capacity-dmips-mhz = <1024>;
 			dynamic-power-coefficient = <100>;
@@ -50,6 +52,8 @@ cpu1: cpu@100 {
 			compatible = "arm,cortex-a55";
 			reg = <0x0 0x100>;
 			enable-method = "psci";
+			power-domains = <&cpu_pd1>;
+			power-domain-names = "psci";
 			next-level-cache = <&l3>;
 			capacity-dmips-mhz = <1024>;
 			dynamic-power-coefficient = <100>;
@@ -60,6 +64,8 @@ cpu2: cpu@200 {
 			compatible = "arm,cortex-a55";
 			reg = <0x0 0x200>;
 			enable-method = "psci";
+			power-domains = <&cpu_pd2>;
+			power-domain-names = "psci";
 			next-level-cache = <&l3>;
 			capacity-dmips-mhz = <1024>;
 			dynamic-power-coefficient = <100>;
@@ -70,6 +76,8 @@ cpu3: cpu@300 {
 			compatible = "arm,cortex-a78c";
 			reg = <0x0 0x300>;
 			enable-method = "psci";
+			power-domains = <&cpu_pd3>;
+			power-domain-names = "psci";
 			next-level-cache = <&l2_3>;
 			capacity-dmips-mhz = <1946>;
 			dynamic-power-coefficient = <489>;
@@ -105,6 +113,61 @@ core0 {
 			};
 		};
 
+		idle-states {
+			entry-method = "psci";
+
+			little_cpu_sleep_0: cpu-sleep-0-0 {
+				compatible = "arm,idle-state";
+				idle-state-name = "little-power-down";
+				arm,psci-suspend-param = <0x40000003>;
+				entry-latency-us = <549>;
+				exit-latency-us = <901>;
+				min-residency-us = <1774>;
+				local-timer-stop;
+			};
+
+			little_cpu_sleep_1: cpu-sleep-0-1 {
+				compatible = "arm,idle-state";
+				idle-state-name = "little-pll-power-down";
+				arm,psci-suspend-param = <0x40000004>;
+				entry-latency-us = <702>;
+				exit-latency-us = <915>;
+				min-residency-us = <4001>;
+				local-timer-stop;
+			};
+
+			big_cpu_sleep_0: cpu-sleep-1-0 {
+				compatible = "arm,idle-state";
+				idle-state-name = "big-power-down";
+				arm,psci-suspend-param = <0x40000003>;
+				entry-latency-us = <523>;
+				exit-latency-us = <1244>;
+				min-residency-us = <2207>;
+				local-timer-stop;
+			};
+
+			big_cpu_sleep_1: cpu-sleep-1-1 {
+				compatible = "arm,idle-state";
+				idle-state-name = "big-pll-power-down";
+				arm,psci-suspend-param = <0x40000004>;
+				entry-latency-us = <526>;
+				exit-latency-us = <1854>;
+				min-residency-us = <5555>;
+				local-timer-stop;
+			};
+		};
+
+		domain_idle_states: domain-idle-states {
+			cluster_sleep_apss_off: cluster-sleep-0 {
+				compatible = "domain-idle-state";
+				idle-state-name = "cluster-power-down";
+				arm,psci-suspend-param = <0x41000044>;
+				entry-latency-us = <2752>;
+				exit-latency-us = <3038>;
+				min-residency-us = <6118>;
+			};
+		};
+
 		l3: l3-cache {
 			compatible = "cache";
 			cache-level = <3>;
@@ -144,6 +207,35 @@ pmu-a78c {
 	psci {
 		compatible = "arm,psci-1.0";
 		method = "smc";
+
+		cpu_pd0: power-domain-cpu0 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>, <&little_cpu_sleep_1>;
+		};
+
+		cpu_pd1: power-domain-cpu1 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>, <&little_cpu_sleep_1>;
+		};
+
+		cpu_pd2: power-domain-cpu2 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>, <&little_cpu_sleep_1>;
+		};
+
+		cpu_pd3: power-domain-cpu3 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_pd>;
+			domain-idle-states = <&big_cpu_sleep_0>, <&big_cpu_sleep_1>;
+		};
+
+		cluster_pd: power-domain-cluster {
+			#power-domain-cells = <0>;
+			domain-idle-states = <&cluster_sleep_apss_off>;
+		};
 	};
 
 	rpm: remoteproc {
@@ -217,7 +309,6 @@ mpm: interrupt-controller {
 			mboxes = <&apcs_glb 1>;
 			interrupt-controller;
 			#interrupt-cells = <2>;
-			#power-domain-cells = <0>;
 			interrupt-parent = <&intc>;
 			qcom,mpm-pin-count = <96>;
 			qcom,mpm-pin-map = <2 275>,  /* TSENS0 uplow */

-- 
2.34.1

