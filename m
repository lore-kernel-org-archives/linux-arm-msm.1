Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601801;
	b=VA66WTgU8hpQ2nQ3Gpna4DIMQU1UP9bWkh3UMJc92AadJqhkuuxBWuvNh7IaAA9n8e+6
	 cwwq9UPVJCa+fv91MSg4I8GMJK/Lr6hgFjvGr8y4hAI9Vf9z6VnBolfxHf5h9os+rbiJN
	 kh80GpR1OAHWMSGyW2DLSnSu5I7LZ8XoNHb0jCfO1KKYoOSPtH5hw7J5JHpLolmQXm1f4
	 em1uVfDoyDZnmHCfRsulNS8uTSvXcVh+OmfaafHV4PqoHEkdp2Yrh7Mza7w0E1IF9+HVu
	 INnKSMLsk+3Nb//842ot3ku4hhVyRIXgyYW61bsjwtvXTnP5YmOM4Vp0YH6fHVgHYZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Dgcm6XxeEiIZ3Ld3P5CbFUg8878OxuIp1Ym+4AyNtEM=;
	b=psID8Npgx5cX3QAJ01Km+mpp/Ic21gF+2zYHhubIBcBokCWiz49qnhuuk/FlmNBpSeKY
	 ES/8ISZjQOqkSA+U/MJeKnaBJESQN2mO+dlKkWkSez6wgu8ARZJHhTGATx09qC3+0n/tt
	 cEZB7zc5ECdr8e0q284Mjx4h8xl7916rQxPs1wBM6c2r7UJIZQwTSZNriaTyzaCEJABRK
	 nGtqVn0Kyjy8s5KfDFtLrFzTq98RX6ESDVQAUNh64nSDHR1frZ2ZBfmwAJGObCh3+CNjs
	 dGbi3spix0gOX2OuiPE/yWVj8yyhwXHinC7HYTKLQxQ8QYqItsSSNjpseKH7KLB7SMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XnkW17Nk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="E/om0eHt";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0551606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0551606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XnkW17Nk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E/om0eHt
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICS62u1633747
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:50:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Dgcm6XxeEiIZ3Ld3P5CbFU
	g8878OxuIp1Ym+4AyNtEM=; b=XnkW17Nk2HNQqv9ggpQvDTbAhzsQuxLI0FtH23
	MrtnuVOb9I+A4Si2Nj4iLOc/MqpJD29TthJhOJbjT0gBb9BwsNq7DKQEB3XqW7aU
	UvTpL2luGN0rE5kWOcTYjigdehQ77EOqduprghvuKXmobkB2CPmGAGIuMJ0no+xP
	622U9hCLmM74IJhLkb6c5eFALkX576Cbziq1of3jIunLVeKpw/iR9NndckdrERGo
	hM+eX+FNlTqzNQ0XJaDuPeymT7WMi5kd+c2T/H0tNbQPLhHALXyh93n3476NkfTb
	7ivcm2uVE/sTBjPkWIHayeX+yPLI550nNUZXQ/GSqlyzUg0g==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3r9yj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:49:59 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7dd82fa3a57so11648137.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:49:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797601799; x=1798206599; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Dgcm6XxeEiIZ3Ld3P5CbFUg8878OxuIp1Ym+4AyNtEM=;
        b=E/om0eHtm5uszx63Y9LVFMxcDr86RHGq0wZsRjwObAyRMJeGMqpfmwNOad6ytXBJDP
         FA9tRNL38H6Jnig+78Y+dJuzBT4LYpaklTz4Xte46UTZAX+SWvGh6cj3pP7tLjESH/Wi
         Str3MZev9Gzo2h7b89aMi9N1/dSNndWrgPvERAUR1c3ll5uln+oIc/nsLCVkeGmZmQQk
         vSUKc+Kp2+y0bRfdUIrNuIvSbJFhlgJg+Aq/LHxPOwmzpRuvoSKNPmJ7rg5Lji7Vgxis
         nPzyCewMBFeLWz/JfbreQSDN6tahmqp/uvd+wrEh6uO9rsA4xICvop+z36wOUnFGhgCE
         b1bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601799; x=1798206599;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Dgcm6XxeEiIZ3Ld3P5CbFUg8878OxuIp1Ym+4AyNtEM=;
        b=OUwK2FR3RTYREwlAOH1WMpXU30mHSJGP/ctUL0IHh+JgGgSNzcQXehhiQ/fJZ2PTGm
         wcV+4kIn7VJtGH4+vqXz1dCJPSf0RECxi6iyIKkruSORYbUcnOkf8uuDP6JWvqJRWFU9
         6YbotRVDu9PuU0O4LxPMLLQLNAkb2PLmwknBwtBMr8hS253sPqK6daICc2zWLCiNAAZb
         uDy2ghoPd7FuPO7c03ZupztXjELsBVxIKKBzrv80yCXwavfzD1Unj2CT6Jdzhkr8TU8e
         RyjrZ0mmI9gg3pwqLCrb1P23MDgMd8f3gmanjCmGAtX8dAkFMalL8ryZIecFgdbsT6V9
         IctQ==
X-Gm-Message-State: AB4q+uHCCQvVK54bp1kCF+369+faRLlh5sZt0mjBfejjpU1+bIFmXrTa
	gg7eUwDag9/EmelmkXfFgdcokEZaSoGjBAAvVu31zltAJ/z/qyks+jvytlqCPxPibJwSFHq6AIW
	SlsvLMtv++OcXo1z+aqD/p5tFRdBkmnQ2bIdCDS1wdx7XrRp3PCNRbTfG9+uzpKxzOgIV/ZmiqM
	5X
X-Gm-Gg: AZFdTZexi8TN8e3w9oOISMqKG99h4hj/8TyGxibV+/tFxcVFYD6Ts1xq/D7IzTI/dZ8
	mv1H8LoVOElKH4P45xpYESATmDnGdefXQfofcw0RpHyZ13q3r4hGCbOXi6rksoI4Ql6Lw7TJP88
	+eTJ0A4JNK5znRIDa9O5kh5yk2ARdghFaiFifSRxbc5Jb91IEsAPWqtGYqYLxtChfcU9DcHOTHt
	p01ze1BHd/fHUrOHzf4+HtJv7rK+zvJ14HYghLznRMMb9f4lEmFABJbbDniuAo9Nu5iU1+sn7Vj
	RIUP7cJZBlObge1vX+cb199ziLw7SmXAYrgPG8fr9mVAF+w/zvN3sepbfiK+eI/fv+LlwiMExEJ
	rGSLt/87TACIHVCqCOyq8xIgK7TN+/zn4SaOlkZmfKILit297zhKg2Sl4mWKsuVFvz46X/KSo6I
	JhsGag4f+frebsOMf2UA==
X-Received: by 2002:a05:6102:40ce:20b0:7dd:7e22:924f with SMTP id ada2fe7eead31-7dd7e229552mr606334137.3.1797601798818;
        Fri, 18 Dec 2026 05:49:58 -0800 (PST)
X-Received: by 2002:a05:6102:40ce:20b0:7dd:7e22:924f with SMTP id ada2fe7eead31-7dd7e229552mr606316137.3.1797601798323;
        Fri, 18 Dec 2026 05:49:58 -0800 (PST)
Received: from KDYBCIO.eu.qualcomm.com ([2a02:2a40:15fe:b200:38ad:59bc:bc31:9c3b])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2694792a12.23.2026.12.18.05.49.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:49:56 -0800 (PST)
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:49:54 +0100
Subject: [PATCH] arm64: dts: qcom: hamoa: Include PDC port 162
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
Message-Id: <20261218-topic-hamoa_pcd-v1-1-c33cb7c96e60@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAE6JWsC/x3MQQqAIBBA0avErBNUKqqrRIQ5U82iFI0IxLsnL
 d/i/wSRAlOEsUoQ6OHI7ipQdQX2MNdOgrEYtNSd0qoXt/NsxWFOZxZvUaBsWrWSxgEJSuUDbfz
 +x2nO+QPMpvirYQAAAA==
X-Change-ID: 20261218-topic-hamoa_pcd-d0451be2d9de
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601795; l=1216;
 i=konrad.dybcio@oss.qualcomm.com; s=20260604; h=from:subject:message-id;
 bh=4IFiX53jm3ws/xui6qQ1kps7m0HL1jhnmcToIFSaoWQ=;
 b=UVZYNvHZ+5bx7b7W5ThBQwUgPWaQ63/L5mk11aKvt5ICUuLZ0dUEBZ9xBjSqClU2XGNo9dvAL
 hxNcBwenSm4CSxFJUHQnmpMchjgmWed/Imfgn9qx+utKMDH23NAC6Nv
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=SGRRMmlLTuP/lGKdQ0f4KPvxn8VVsXtXaTpdGc8i82c=
X-Proofpoint-ORIG-GUID: 7NsgLauS657i31pq4PUQ3-jVNzbDlgpX
X-Proofpoint-GUID: 7NsgLauS657i31pq4PUQ3-jVNzbDlgpX
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b253a07 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=h6oYaaR1sR4lmeu54lIA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfX8M3zqHhlPS0L
 OrMAUtwivEz+uWaRt+KNrR69CZ9Q7oDe46ABcGDs6Rvfa0BmeiqSvlP0UapXbyi12FZlR32qnnJ
 8TsJdRP7QaKo1C0tekUXohSYmbK+gs499T8dzkOHBgOuDR3gf5kT2a7bBEfrlpy3Fu8++/sASsp
 s+wGQGYSjHc0/Py0AXsfE2RXx51HFRHBHXxqCtwfItPI2+7K/JGko7ETk3GqOAU1a6kxQ9D1FFQ
 IXRtG2VjhkhGRvyDYrnwpOvlQbGzw/lXfhPoZvHTCOaAQs7mOT/DNVWk3fMI8tE0kaqquPTMvUW
 vJogN1A6x26a+P6iY7vftNPoIL/8bG1G7EY3Wffdj3MQHxgF4/gz9pcGlPc1nQUHluUiddaMh4s
 50672N1GAuf4sfc2NvoWikqqroD81oP1kgzOHuV5bI7+oN9KYqlunJyHuW6ycjfNPrwz7m+Bj1p
 N/AUyFQzgWm9WD9ChVw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfXyrh7P67hHr0z
 JPbTSB/hR1VdjbdvMOjJ/OZ8kmrNdUksZNKSX5x0b6/lyqWlj0R7pekPZgjVh4obnMJoZ7vKzN5
 XGTjrrfxBOuXPIu1KRISTZYbW9rKTWo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180054

GPIO 232's wake interrupt uses PDC port 162, but the configured
range ends at port 161. This leaves its wake route unavailable.

Extend the final PDC range to include port 162, mapping it to
GIC SPI 835.

Fixes: af16b00578a7 ("arm64: dts: qcom: Add base X1E80100 dtsi and the QCP dts")
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 7d540e8394522471484bfecfd54af05dba036bd2..857ff3c6dcd5b6f94e4d5d723dc6212bffa668c6 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -6262,7 +6262,7 @@ pdc: interrupt-controller@b220000 {
 
 			qcom,pdc-ranges = <0 480 42>, <42 251 5>,
 					  <47 522 52>, <99 609 32>,
-					  <131 717 12>, <143 816 19>;
+					  <131 717 12>, <143 816 20>;
 			#interrupt-cells = <2>;
 			interrupt-parent = <&intc>;
 			interrupt-controller;

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261218-topic-hamoa_pcd-d0451be2d9de

Best regards,
-- 
Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

