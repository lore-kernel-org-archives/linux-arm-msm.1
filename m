Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711887;
	b=fkcUwgnJ9e4tBLLbqZLj7z7y8oDulNJkmhVzRHNdxzS1gBjmtg3LZQgl2hBXdch5NJKR
	 7/BWT3f9j3TCijOvVo9A9VvkTYCGWYTbC2PCvcU2WZ9cAI6CSIYAQ897lSKpLr4q9p+bG
	 PCG4jnSWyufhANrd2WkDcpvM410XZOYBZT3jBZlSuwkw4IbfiQH9lgl/BSHUJYfLVYmlG
	 MS5xsqWdluzUj5BIA77y9yjutLwldlljNdhRvukVdwBlAGqwjnAwEAcf0XPKoauPzZ+Gs
	 FGiyJpfWhj0T5UdZ+BfVij83q45PWnMCSiu5t/AtpRL/TpGgaJD7QVu/ger6OfIiuCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711887;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cPZywtXJf+X4DP8K34QVHVEwyUd20Pu0kWtRodCdPzY=;
	b=oyYt9q22LEzGLDU2ReTOiFKu7BB6K7gcJLwpxHe65WS9MxlG7y93kJ1bgHP4O/QiW3aF
	 FZcrzLtjVibLCQ9DQ+CJknAY/lYWIrhaXQi9VMUVip79YL9TaxfwWr0ZjrtEGx1DnteyJ
	 0l3MCakPm0y5xdS1hVJEDxQTJKH9Me5pKLeTcA8NvGOVt6xFoeFEOL/onTmRwsmQ8RX9l
	 tg10qGjv7k4cXwt18pUziICBc/EKAD0Ql7HmiPre4YmFqrp4BXybOSYpv8MyYtkDwyXjg
	 Di0ciZSID9W6GT2F+PNOn0+3r5zmzmk+XcCEGsu3HPzSCSeSGwRed1X7yrxGwfFIBTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVikTWLO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jsPzY3nW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BFD606A683
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 10:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5BFD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVikTWLO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jsPzY3nW
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VEOY776789
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 10:11:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cPZywtXJf+X4DP8K34QVHVEwyUd20Pu0kWtRodCdPzY=; b=cVikTWLObvQpeCtv
	Y/KCjN74qXcjKRXfzhx33NsD9Vi3J2BXlGBN1g3zbj3PH3WOlVI/Ds1LjQqBZMss
	nz6FcVIpNtzA/+h1dZqW1G6r34psmV3OJO3C0gRP2Qd0ngVQ2IHoZxwkBNoDekjE
	+sIoNlnlb+XtE4d6V3WVfOIJAk2NOszkaNX9CkStsKijqGiyzw783IGNBdCfOGuW
	tvyBxm8E40mSS72GgFfdqHh/ZC44zChtFwLTEtV29FuuLKShlQAYpjDS6y7sH0IA
	d99jZZ697KmtM+nH+g4XwFiQQnr4nuetw3xoU6XR0+CmnWGwwem/llVlpiGhWn8n
	g7G3rA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa44f0b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 10:11:25 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so4852341a12.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 02:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798711884; x=1799316684; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cPZywtXJf+X4DP8K34QVHVEwyUd20Pu0kWtRodCdPzY=;
        b=jsPzY3nW0c2GPaNpm9FZ2EhlTNojJgzZRCoVhcBNhX/xU2Q7VXHIW0OzaeeKljF9px
         857tmVz+hhYpHNWS/vqQzXq5YPQXL6LUM5tAAvnqx1IqRPLUde0O5V3WWCjSkk+HP00L
         TFvGY4LlHrAyVIiv0KvpB15SBar1Qjd0FvTapornKU5JouaCRgMli3m6zkLAtlm5kyKd
         1ibKpWISshJzHOHio8eolHotGPG5pkOO2iP7ucXrI4HtsJVKhwIzZPCP9xo7yDrqiAMD
         UEJedyjb9zz/1fc0ysIEbIbgtCvRaQNmmew/5H2soVjKiDwkex0yo2dsYAaFnU6yUbii
         Y5pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798711884; x=1799316684;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPZywtXJf+X4DP8K34QVHVEwyUd20Pu0kWtRodCdPzY=;
        b=2C0Wmt27CXiNQ+S4twkQSdywl1mGB1luy9r1GyPbDoSfn88U4XPNoIfLTnUL1D5axt
         qsSrYZgORzO4gFsZtUIXnCJvTtqfVq8g6WCcqaaCYv+yPz2tOcXG/TaIGid1e9yZPZvC
         pNPAh2ne1vJeaGDLRKfG9UGgV+HKaie2nXX2HPKvZi1CPK2Jvap7ZmYbsU9tIvB/kySo
         3kNz7jpYSm8WKchqKsOucYhttlkl/W+gLKnwpcofCd0fREssY0G0tuasnr6li60XEvvW
         qKwPOJNKmAILNFaPrnkjdQQcLKAlTTXXsYCE6lbafA1KwHXS0Btfm6ZKVJaZnwRdhda2
         zRXw==
X-Gm-Message-State: AB4q+uEhy5Mbt4lopVd1h4LNRRtTzwHCQwAN9xEBUZRNaSQIo0Y0nnY+
	2gO586xQm3Wly5iVKEFiveA7ku2490LYVDU0vDo1orTGRmUSIFj4Cxkd3uAxXyyYE+cY1ZjKLHQ
	WaFY7RPkvpff5/NsijccTtIY3TA1d85+WOLcltMMDEyO9GJKohPd9KTKOpZiR6NOjvaRjjrgcXT
	Bt
X-Gm-Gg: AZFdTZdL1dr7zOkjE2OHML8kxbv2yyL1+tTbgItj1R95dC+ORHLIo9QJ47qTa9WajyC
	2G5Man4jzdQmlbDLybQARDMd/Me1inW4hhnunaJ9T2lFQOHUhDCuQ8yZ4vrPmHy9tWyODCAzZN/
	hZ5hvPljS+/E57lwAL+TSCig6oKCNixP0Yhjx41Maoy8rQRcxISATAfKcGgt966R7wlBv4jbGjI
	QwC7LsPOa852vLSH+sZc3DIrF7T7N1BId4nuhrtmq9DIKXSF2FYJUxvp4ok2CV/+OmZB/swVK1S
	LIM7FGNr0ZHdDCmeaHg2NOvgfi0dgHUOlC71ny7laXmSxyQ3yBaM1ddYAQO8khqO5m2Epop3wPW
	oHeNBjguY1iIdO6Sw9nPG+2TLifTyMDEY1G4gsEFTeHYLeZg0MW+f7c2Kx6u8LcZjNMHL8//yoZ
	PU8PgKEf9Z0Pul3nzNAxWkZ0MVD1np884HZA7R+1kArwZACEY0Y/YBgaiyjF8YSe5OTOjJbCqaS
	3e+f+8=
X-Received: by 2002:a05:6a21:e081:b0:424:d6d0:ba42 with SMTP id adf61e73a8af0-430de6f55e8mr27449568637.68.1798711884474;
        Thu, 31 Dec 2026 02:11:24 -0800 (PST)
X-Received: by 2002:a05:6a21:e081:b0:424:d6d0:ba42 with SMTP id adf61e73a8af0-430de6f55e8mr27449548637.68.1798711883984;
        Thu, 31 Dec 2026 02:11:23 -0800 (PST)
Received: from hu-pankpati-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0a998f2sm5416370a12.16.2026.12.31.02.11.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:11:23 -0800 (PST)
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:39:14 +0530
Subject: [PATCH 2/2] pinctrl: qcom: seca: Add gp_mn mux function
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
Message-Id: <20261231-seca_gp_mn-v1-2-f180b71d9bf8@oss.qualcomm.com>
References: <20261231-seca_gp_mn-v1-0-f180b71d9bf8@oss.qualcomm.com>
In-Reply-To: <20261231-seca_gp_mn-v1-0-f180b71d9bf8@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798711872; l=1959;
 i=pankaj.patil@oss.qualcomm.com; s=20251121; h=from:subject:message-id;
 bh=pXl7Yl5Ig11J/Kvdf3Ya9MW4aLsfYgATjRqQsy6Bh8w=;
 b=GwKs2S8ZRDKuyNC7F1NZPO9ZgHmKw9vEGW7JtWfAyFzgR2xqRAiEApjyN3cmYzw0F+nbrleuZ
 R8zOP7qgw6nB/flYeC3eHPOmzUlgoJfbvOZtcCSBSMa+TgpHMyrzEvD
X-Developer-Key: i=pankaj.patil@oss.qualcomm.com; a=ed25519;
 pk=pWpEq/tlX6TaKH1UQolvxjRD+Vdib/sEkb8bH8AL6gc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfX/JzU+wQ1Z+dV
 FiaE0OYzSHD70N5Tzue1graU5I0k1yfHkjXKx2voR8f5AHcnifjXZD8bhrcVnM4Mzz+gqPOu4FQ
 0iLChgvi5l8MrThdar3n3ijqm6LlZY5gvA5kk3IOLe4Oi0lMsDUQiFDXJJksg6NhoC2V1dS9rWq
 C7HKcNL8Sep7jz9gu7uFW0ORDAH7YVR0NirWrjmPhWDvGW/EuRUSXw/czNRmy6lUek2nCr2FDYW
 TyKIj8yR62bCYnyR4rQRTTtUFjUEy2DPF0xdeH6+hLv4pLHag5v6mmELy4QgaskidNHJlHUFGbK
 r6Cne7+JtXyOWmIq87gvKqx49kSm4gS4T9h4FUebPi9fnjsLKsbvbOcKlroXhnaS3BnFpfA+c6Y
 DsFFFsjP5fLh0viv4YrOSv+LtDCQ6Ff4gM9w3tI3CaJGKCHpY4yC+VoQeQGaNaY0XH5OqaTuJdf
 3BQh9e3IjfFihTUPFZw==
X-Proofpoint-ORIG-GUID: tnDxU04KR8I05ggWL5GbZidMd0rtwrtC
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b362a4d cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=lqpqssICSlazahQHq3gA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfX2xWUYbKeCExA
 27hrijOE/2X2zTfUp1e9+X0qnqEdAvD5rHctsIqwzawWQ9YgAQp3rdW1eDOYKjr7xztLf5BArKy
 4VAZk0B62/8CmaKYxTOY0CAbdCcYovc=
X-Proofpoint-GUID: tnDxU04KR8I05ggWL5GbZidMd0rtwrtC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310040

Add the gp_mn pin mux function on gpio35 of Seca. This exposes the
GP M/N divider clock output on the dedicated GPIO pin.

Signed-off-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-seca.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-seca.c b/drivers/pinctrl/qcom/pinctrl-seca.c
index 4520cb1d9f28..22e54bd9be63 100644
--- a/drivers/pinctrl/qcom/pinctrl-seca.c
+++ b/drivers/pinctrl/qcom/pinctrl-seca.c
@@ -535,6 +535,7 @@ enum seca_functions {
 	msm_mux_gcc_gp6_clk,
 	msm_mux_gcc_gp7_clk,
 	msm_mux_gcc_gp8_clk,
+	msm_mux_gp_mn,
 	msm_mux_jitter_bist,
 	msm_mux_lbist_pass,
 	msm_mux_mbist_pass,
@@ -989,6 +990,10 @@ static const char *const gcc_gp8_clk_groups[] = {
 	"gpio14",
 };
 
+static const char *const gp_mn_groups[] = {
+	"gpio35",
+};
+
 static const char *const jitter_bist_groups[] = {
 	"gpio123",
 	"gpio138",
@@ -1370,6 +1375,7 @@ static const struct pinfunction seca_functions[] = {
 	MSM_PIN_FUNCTION(gcc_gp6_clk),
 	MSM_PIN_FUNCTION(gcc_gp7_clk),
 	MSM_PIN_FUNCTION(gcc_gp8_clk),
+	MSM_PIN_FUNCTION(gp_mn),
 	MSM_PIN_FUNCTION(jitter_bist),
 	MSM_PIN_FUNCTION(lbist_pass),
 	MSM_PIN_FUNCTION(mbist_pass),
@@ -1477,7 +1483,7 @@ static const struct msm_pingroup seca_groups[] = {
 	[32] = PINGROUP(32, ccu_timer, tsc_timer, _, _, _, _, _, _, _, _, _),
 	[33] = PINGROUP(33, ccu_timer, tsc_timer, _, _, _, _, _, _, _, _, _),
 	[34] = PINGROUP(34, ccu_timer, tsc_timer, _, _, _, _, _, _, _, _, _),
-	[35] = PINGROUP(35, dp_rx0_mute, _, _, _, _, _, _, _, _, _, _),
+	[35] = PINGROUP(35, dp_rx0_mute, gp_mn, _, _, _, _, _, _, _, _, _),
 	[36] = PINGROUP(36, ddr_bist_start, tsense_clm, _, _, _, _, _, _, _, _, _),
 	[37] = PINGROUP(37, emac1_ptp, ddr_bist_complete, tsense_clm, _, _, _, _, _, _, _, _),
 	[38] = PINGROUP(38, emac1_ptp, ddr_bist_stop, tsense_clm, _, _, _, _, _, _, _, _),

-- 
2.34.1

