Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758209;
	b=toZfmdHxWjDloUj1EjUvgJus/ip4lzK4IFBUOnolQBtedOkyenbjeb+qLphPQRi/2oqf
	 MSBFpAscQS/InxFF3eAf7K4JT0XmCu7ZRSxT3r/PspptQimEZnglo67NSIuGW6INMu0x3
	 NEIzdDp1pPRL9ngHm4lP78JHPqopatv0zAyb82+Ip/EKRPRB0zIWvRNVJFWHBeW1YSfme
	 QzawSjc2i1y634MsnSiPXQSg9nVdyxWvg/EruHsvFifMHFGeM/b/AVsTYbCa00v0CpI6Z
	 TBBarN/b8T+uiGJX3eaZTQdQeTpMGujJ+VBH3Epms7zahrSHdjLUWiMlSyNYIXkL1+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I/OJpCCbEdDKRUqtWibckbXRqMlm8k2EYSbWukegLno=;
	b=QUZun1X5Dywcwq5LS97NRjaCCpd+rSKjRs3Aw6fSZpVEsDf75XOMTKcKf/KwWgZ0unLe
	 EZTK3SBJSrlh5tZOo+9HcEjGz5dseB5xqF185KARZjo4zeYchRqbKpA0eGQ3Q2PXrVayf
	 Uyv+HJ2atqoJ26Vd3tHB23eYY8yQ6HicSAeNvIJV2fIWDWoEXp6FQxifQ0h/7hwOYxzu4
	 8n69BtbVZ1qAPzS+NlykJE9QPMR/IMUvjPxMxoYvh/cPF47OZ5bZ87Z/QcP0Gosi5HbCs
	 dMUEYGlx3SIPgczh43AuDfxCEhsTxuNH2sSRvqintibMlsb/wF1CLFMlzjKTNecR2iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fv+AYvZi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kidvnL+e;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F347606A6AE
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 19:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F347606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fv+AYvZi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kidvnL+e
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqNG63210531
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 19:30:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I/OJpCCbEdDKRUqtWibckbXRqMlm8k2EYSbWukegLno=; b=Fv+AYvZi1304M1P9
	qtsZrGTzwZELqRUgF3ZOG4sry0cB1VKWGJbtyccs3nEP7mRs4yW2+X61QjA1tALI
	WblwN89H0SYyVg2hSuehFOcjFX/bwgldlupkjXcu9JVDOHHMc9KIGfXOee/49Rxr
	m+yPnNRvH/1rGTQWxb5laT/EV+HjDb0WX1GWUubeCPspwImHFUUdF4oeVLqhGwHD
	Xlt9snEe7LOuSFSqRSQ+kmQYuWAu5QB+JAUGHC2o8krgl61uTiDo6XbycheeqI/1
	Z2Lq7eKjwlVmATGII5kxW+PZLKolQGQ8A0A4CInj84+yYOqTPAh4Xx3lRt+5MMaM
	KJWPwA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3etpp7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 19:30:07 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99063f4065eso17842241.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758207; x=1797363007; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I/OJpCCbEdDKRUqtWibckbXRqMlm8k2EYSbWukegLno=;
        b=kidvnL+eqxXf8GbZi+h+HBwr5c8qBJ/yrHqhYPF7rFz/DmYaPiWhEjw8jDq/cdcVNa
         EprnggFm4T0uOjVgL4ZvShfO+Tjcwzdo40NwN2jSdpITi92PMX711KB6wSZCeI0pRNFp
         7qFW1YKkKK59Ss0R+JNfqNZGFid+B/VvOImig0EkozoYrTpQ3NTWfV+q7SixTZ+v+dOX
         pFMufYJOB3NPqbV5nf9rUxWuRxIzspp1PIoH/n1Bbi3wDUdZIJy94p5oBLoF6+gBNedj
         9bb5dTk8FmkxeaeEdj0cRfFa94YUzL+QcesrxLo8GyNCSKqwkUuO5ua07q20J5lKLOoM
         9skA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758207; x=1797363007;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I/OJpCCbEdDKRUqtWibckbXRqMlm8k2EYSbWukegLno=;
        b=KAQ/MCTQNwztweZeRnHrP+XKb7/1XcnV1Qbfk9UbpG9G2yuej4/xaWXLjtSXMxaD0F
         2Nqt+LvfdcVwQSUAvENyw5y2w+JF968rRO7gVqtZMBNg5qCQSanPWBRzMsE3sIIo5AIA
         NK6QEIDQpsKLDKWIcU4I1/YSqQQGD+gGZW0s+hJMiNunQ87LRL9u7OQ8R2cJP8/+n8r+
         js3I91OoSQDivhlCvwD1c3jdMQNvp00GXeb4eZ/N6MBU/KaWflR2/f6YRvcWkY1FvoMT
         neHE+OfRFlUiJQ4XVZ69IOH91PlJRMTTqsrU1iancz0mIX+VR+irinY0ebKgzxJl0qdq
         55zA==
X-Forwarded-Encrypted: i=1; AL+hErEKsLsTYJ+YvNNY1seeccTe/Xrc8JGOCFMqLJGZyLhYt6rP+jql1ouPvv2PKOjStrr8vMiQdFdodqopfbRG@vger.kernel.org
X-Gm-Message-State: AB4q+uE5F8s4jWLm01QcWt0zPYJa0rgUKovbaPgQIVaOAkTu25dwt8xd
	6rxSw+Ez7GgImKfIMwMGUCaN/hznkLORup0veREdUOA9jEJSRStAWcC3ZkqC3NCapEG4QlPgAdp
	Z2fTHX31SyY+eF6cICyjiTjQ7DKM3ZwsOFyUuH6fHtsyp3fvSE8NCrOKfbcSWmemIqaFS
X-Gm-Gg: AZFdTZcHt5oe7SRBwbbR8KCK1okU0CNARd8hSjeb+H8qALSgCEJ5rjACZqbmEx8uoyw
	TL/bhv3GcoL5Bn7XUFDQbNtd6Nvaf5/qkDl2Pab5bPmoHR3yNjjk9Oky3VMo42AOnuj9iAlkmQ1
	pGrudUjYvLYE/osO0M72Ai7N5WRC++ch2F5qH/on0O6Fo722I3u2P0nwX+mhkcK3n0tGPe9ANlh
	R3+sDG33DyjlAbC+4X8PR6hpaFpFoeedIbI45hYYZ67Zt5IeJ7filhzVkShgAIpiPnSXJKxV1a/
	pwxcLqqE1NoshKhszcqaopmVJPsMunrZ4yVhm1OuE4YWmq7KwHF/5ohy35OP+IjOxrod4MrcBEZ
	mPj0IGUKX+q9syYKxB3lz2dcdOqQuuoCiULymWKI0dAFU9szBRI2JBs+d
X-Received: by 2002:a05:6102:5486:b0:7d2:7c63:5a0a with SMTP id ada2fe7eead31-7db49013b4amr152423137.23.1796758207054;
        Tue, 08 Dec 2026 11:30:07 -0800 (PST)
X-Received: by 2002:a05:6102:5486:b0:7d2:7c63:5a0a with SMTP id ada2fe7eead31-7db49013b4amr152345137.23.1796758206339;
        Tue, 08 Dec 2026 11:30:06 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad849sm974050f8f.49.2026.12.08.11.30.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:30:05 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 21:29:49 +0200
Subject: [PATCH v3 3/4] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7:
 Sort the TLMM states by pin number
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
Message-Id: <20261208-t14s-gen7-ec-v3-3-1cd317a26c74@oss.qualcomm.com>
References: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
In-Reply-To: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        platform-driver-x86@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3992;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=s64uEwsPTfuN78GuhDAkzS+RoNqFFLjbmM91GsC7C2s=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGFqzw3juZh5SJjuFbhxciPKBP9AzJ/5JKHehY
 98haCFlyu+JAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxhaswAKCRAbX0TJAJUV
 VuD3D/4hsmhA8Px1gK7u9Um2MD30cCCvni58G+Zugo6TsIu1vQ9Aj3NCIbwdsMB07Tb+CFqNZcL
 0hjqTdwKgMsVoE7U1A/uf7JhKYtaMsVfl3muXBQ+zqL92qHzC6bCcTjQm87SDPNz1gQ7SLnBOo3
 GZdY1rzWFIErWgdRDhgSH/2oq5u1Goycs5rqNyi0GZIWitXS/bt1Rc7u25oZ8evHhYvVq/S/6hg
 ZCUzN3Awd/SpP4ciGY9/c/2YkGa5yBDKvuNDZVx3LJ2Dk1wjsHBaFJWKmyZtxW4XPMEgRgJKvJd
 cVWgpRmJ76W5clo5uA0cNwptr6lfHNGNf8CbrxfkzKLNTG49nNrlywKogjXve4i36zAYcpmZarU
 L/RoBFZ5wdGl6JBUNNVqzZDQvzu/jRG3mnswBhCdDb78CgXDR0dhtVTgdQYW0U2MO+i3GYQPl59
 Xplj9HI5BqZyrBOKkq/w+yUBgSrc/4ks1vNMqZbm3mfwX1GBIeint/Gg2uKp2vAROV/9CwkM3zQ
 vuVwwJAZ33DcrIvrLSRCMJ+kzkjM2/nj4nnP6xOd/aBjLJnf2CeKd4NySKP2AR30go0NL6APvNN
 HUku5LvZMHhRJBuh2uThoOYhi8SKTHi+Z47OoNAxBg6ThhkKhWNKOB1MsgyNHm/4al/9y9Q50y5
 dKayyMBpuAVRpIA==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: rc-EjsFC6RXBISwbK8bSVgtrH7U0RJyt
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b185ac0 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=3GbjgAZf74ck63gajBsA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX6HUVhL6I5Bw0
 p1jaMBvvRyNM7PJ41bStG+gCyw4hS4+HSNPWJ/kaPdV/2EL+xaUqXQNg70l0rrTWEIlMACo5Osy
 YJ+rzgxctx1AHezugkiS/KwgKYvTuCk=
X-Proofpoint-ORIG-GUID: rc-EjsFC6RXBISwbK8bSVgtrH7U0RJyt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfXyJ90qFcy4oVz
 SAcuNHrbX+9GF1Bb4Fb9TPDzjhaFyGGYTkW9nnrFy/qy8SSgqeSpWno6KbL+FuHtyq8+ZSorlUX
 v5VMHrFGxfSUte9i++h2BEy6tFnN/0BloNRjiOGXkhrODi1HlZiFkaWwx2rik1hwJYNTdfdbut2
 qPVD5cxjsEYV5htOO6tvFD5gR+ci4FoFJt3NMFktjKqC33CnV3LXIg8ZrPj54pDwnQqNfe+okxS
 Z4fm6F+WiutNh/SR5u9CrWJbtqSBQKCdq/HuUJu9pW9XP1VjeMWpfEyIETflSexhAV3tDxozbSF
 8vv0wsKqgy+POZYQJfguhsfyF9IApAqVKphwX1e2Whm3gsyjzvkxG5bsfzeZsNw5MbbK/oRFkR2
 Ee0SpAqg6o8mp7R+UOmU68ba5s89894YkZG7n7wdBqN0NxGBkT2j9q7WxoFuyWh6oc/TxIkV6iJ
 JKKviaf/GY73ffE3D1g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080070

The TLMM pin states of the T14s Gen 7 are ordered by node name, while
Qualcomm board files order them by the GPIO they configure. Sort them
by pin number so that new states have an obvious place to go.

No functional change.

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 106 ++++++++++-----------
 1 file changed, 53 insertions(+), 53 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index b03b74ffcef9..c4b4eddf5e4e 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -866,6 +866,12 @@ &tlmm {
 			       <44 4>,  /* TPM */
 			       <139 1>; /* TZ trigger */
 
+	tpad_default: tpad-default-state {
+		pins = "gpio3";
+		function = "gpio";
+		bias-disable;
+	};
+
 	edp_bl_en: edp-bl-en-state {
 		pins = "gpio18";
 		function = "gpio";
@@ -880,6 +886,12 @@ edp_bl_reg_en: edp-bl-reg-en-state {
 		bias-disable;
 	};
 
+	kybd_default: kybd-default-state {
+		pins = "gpio67";
+		function = "gpio";
+		bias-disable;
+	};
+
 	edp_reg_en: edp-reg-en-state {
 		pins = "gpio70";
 		function = "gpio";
@@ -887,24 +899,32 @@ edp_reg_en: edp-reg-en-state {
 		bias-disable;
 	};
 
+	hall_int_n_default: hall-int-n-state {
+		pins = "gpio92";
+		function = "gpio";
+		bias-disable;
+	};
+
+	wcn_sw_en: wcn-sw-en-state {
+		pins = "gpio94";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	wcn_wlan_bt_en: wcn-wlan-bt-en-state {
+		pins = "gpio116", "gpio117";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	edp0_hpd_default: edp0-hpd-default-state {
 		pins = "gpio119";
 		function = "edp0_hot";
 		bias-disable;
 	};
 
-	hall_int_n_default: hall-int-n-state {
-		pins = "gpio92";
-		function = "gpio";
-		bias-disable;
-	};
-
-	kybd_default: kybd-default-state {
-		pins = "gpio67";
-		function = "gpio";
-		bias-disable;
-	};
-
 	hdmi_hpd_default: hdmi-hpd-default-state {
 		pins = "gpio126";
 		function = "usb2_dp";
@@ -934,29 +954,6 @@ wake-n-pins {
 		};
 	};
 
-	pcie5_default: pcie5-default-state {
-		clkreq-n-pins {
-			pins = "gpio153";
-			function = "pcie5_clk_req_n";
-			drive-strength = <2>;
-			bias-pull-up;
-		};
-
-		perst-n-pins {
-			pins = "gpio152";
-			function = "gpio";
-			drive-strength = <2>;
-			bias-disable;
-		};
-
-		wake-n-pins {
-			pins = "gpio154";
-			function = "gpio";
-			drive-strength = <2>;
-			bias-pull-up;
-		};
-	};
-
 	pcie6_default: pcie6-default-state {
 		clkreq-n-pins {
 			pins = "gpio150";
@@ -980,10 +977,27 @@ wake-n-pins {
 		};
 	};
 
-	tpad_default: tpad-default-state {
-		pins = "gpio3";
-		function = "gpio";
-		bias-disable;
+	pcie5_default: pcie5-default-state {
+		clkreq-n-pins {
+			pins = "gpio153";
+			function = "pcie5_clk_req_n";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		perst-n-pins {
+			pins = "gpio152";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		wake-n-pins {
+			pins = "gpio154";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
 	};
 
 	wcd_default: wcd-reset-n-active-state {
@@ -994,20 +1008,6 @@ wcd_default: wcd-reset-n-active-state {
 		output-low;
 	};
 
-	wcn_wlan_bt_en: wcn-wlan-bt-en-state {
-		pins = "gpio116", "gpio117";
-		function = "gpio";
-		drive-strength = <2>;
-		bias-disable;
-	};
-
-	wcn_sw_en: wcn-sw-en-state {
-		pins = "gpio94";
-		function = "gpio";
-		drive-strength = <2>;
-		bias-disable;
-	};
-
 	wwan_reg_en: wwan-reg-en-state {
 		pins = "gpio246";
 		function = "gpio";

-- 
2.54.0

