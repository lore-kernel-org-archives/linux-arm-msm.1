Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833756;
	b=H0h/MRSNH2VqmNNlmJonSQ1eOAhFmG6ezmmB5cxR9t6PMKJMIQZZWasQ29Pw/bN8152A
	 Oe2b8gQAMVDCJQWbxgiCXV9kRNE9D5Xiw2JE7+EhqwV9Qw4DSUv5fFvGYOJL7gSDvhG4D
	 3HNiG1PM0/eqhctbObw3KGk01CODrkEyp8qf95WEc7MGNVauavr434yFH/7piGz9ermCc
	 3sKZ3Hpnm0Tk5dxScq9gtvQ9Flsh+7IBj4aQBF0uFpTPTFp8SwEsxE4Q7YxKER8kGl8W/
	 1EJGF8C9MDJKwKRgMsyVQEMny5IjnwZ01xxCsnpY4Z7gw9U9uyOvDL9g2C6zS/OE+CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=;
	b=XVMXIIxDgbLHi+tU+XRAjiwSa+13//zUB/TqyjEBdxnYBGpSMGAzGbVZ2YmMGnmcKZI5
	 yQAG8sqPA2VijkaX4M20A4jZ4zwsunHkUnfltQOs8qhwIztO8wRF/fQaWu0pcOmaEQG/n
	 ZzJJHPf18HuSeTN5plEBNqRiN/4eXNCcVPnjK3+BGBeW9AdFQnNMu+itVAdnuEFGQkJUy
	 YG/jsx292RoXMrAq+PqKlylgISxY9Eu//G/WG7exWy+r2uL2l+lHRMcJeR043ZmnRu1ts
	 by2t/GA5IAb/MbcFTSCjeQnYFMdlCgNNyJ9RJR5mv/f3bzZVKN1ETFIMwGP4J/QyE+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GqDM7BPZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEioJrMm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54AEF606A333
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54AEF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GqDM7BPZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEioJrMm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4adoo3602890
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:15:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=; b=GqDM7BPZ6JnH7/UW
	MJ7BGZT3CAhskJjP8EIOv28bM/p17pi7ml8jWzq9+1YY4KxnnA4xdk87Cp6gyhpy
	PceeE5BIRbjGySt6mi4v+LB1OXRFF/JmCDZxAdmbSqdr2GQQBsmU0aS20beV2OeH
	PjE0wX+itfOxT1MWxa7TLbem7zRj2GNbIFaflYxyc+RWDDRk8c+FmxbFzfEoZ9x5
	rSIwTp8LMFaphs4WacmprKPBDyDqAd+EY2y52rrCCq9Mt4GUOSL6ztx97H200iLh
	72esRrxvH6zFkJuSOFFU0zi5KeMuQEjIf+xPVpnDIFNESn0/voJrhxdPVIBc5xTf
	WhptYg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k4ru9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:15:55 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f17334f36fso33099105ad.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 22:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833755; x=1798438555; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=;
        b=CEioJrMmlBjX09HAO69WrvVxgIFTIhd1CEGjxBkNPzfnYAxmk05Y8UgTiEzDF2K1bP
         4NK06jySm2tPxXhXYmsymIt/x1F0fwErmvt3S5nys7OLy4TzU8vQWZuGHK+VnTv53hw8
         VrgwHkqvH4LV4htf60pnTDRMD4cn8jyvMS8QSF3kEGpbmda6RLYakCb7UF61yTJ+uy6K
         ErcBRq/Q6GBbxV1Bfs0e0+WPKHU46aGoISplEXIuDACUdvHfQuVth/30fDaIUpSFxfoV
         ivPKRXdHdt9h29gVGujZZty7pzbeHGnCqdMGRTZXVhpRRPTWFAQXVK6fA+ZMi4jVYgzt
         9CRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833755; x=1798438555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=;
        b=l4Stn3pvb+hCZorSldT5sNvJuJSYxDsy92Kf3l/+uTw3PX5jUG3WJzsF4eyt8aL7V7
         oHR64nbSXQy8e7qz8DzIxu2UejWR7lHCshq6AmrikunEVffSNINR4pSRWxKmjH6H8RQq
         MXMdVTKD29HrPwKMtaAosFvGUpC89BRlUICCAz5us+wgMg5l53yJbh1VDgUd30Fs27mf
         p5cX0PFKIUFP9cMOcMazeg7Ktv0iBaZiIefKS6N93bkxKk1Mz4roWsQdXTKOAhxVUwTC
         ySSNJup8qgSjaEQW2ww5GQLQGorKoGGw87qTsHWPWBl9BDZphNXeO1HIbXz8y1HYNcy0
         DrsA==
X-Forwarded-Encrypted: i=1; AL+hErFgSzRP5JUKZsDBfQg3cKzg2Exw2xlsaqU5+M9xkEhxk2GI3WTOVzEwj4tH5tmSDoXphr6YRgzUCH8CkiYH@vger.kernel.org
X-Gm-Message-State: AB4q+uEIzW18zwS6/59/cYeX1U1AFgkyflXn5WpyYVxoABL0iSRw4WNR
	YVVLTAPd4WEst3A6bZSU/YmrznXo0QOChQONB3iwJyZwboJa0kixS+HO+6Aj5479cb9lK4e2PQT
	CqF5jxdhDsv2Dw8KXx/JGcQiyD7qq+MW7+kNGCyhWWZ7FfsNDSLUUACaqEqVTb5FKmRbcYTALY4
	y1
X-Gm-Gg: AZFdTZevPu5Oct6BKR+E5tN5x3k7WFEXk2LS4N1SV2dNnxKNgIeoAWK6AyjvQRCSiMY
	IvFIiDdHryAxcRyIOeWMOe+C0gfWyevIeGof18zWabS93WI4oJCV9cxThJ+Qu9HyaulJ+MmWYL4
	pLQnXHiJ4nOyBE1HtJV9Z8/y9RQSyEe5lsQ6tyGGK2xftb1kFpWQCLVZmlL4Lypk4lBXBbTPLlJ
	MKcy+rELwRAtUGmiTKWY3RP4zxwR1sMUYRB/yEZtie6HNkq/wT4ZL9IP6A1NHyvBoikDMRJNpTj
	xPWdHlUFLX/RzDl7IqA5oMobwH6854v4jks11hD+d+q+DAWh+AHpjQjPTSsZVzFuLYwJT3T/USK
	brVMerxaAybn6aflEckYIeM/mfkOIjMqxP0c3JNeFP+KI6j29LxtsQLZKPED1xz6i2C5wV8wYQh
	a/l7nQr94E
X-Received: by 2002:a17:903:1a6f:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f58ccc54e7mr48566355ad.34.1797833755087;
        Sun, 20 Dec 2026 22:15:55 -0800 (PST)
X-Received: by 2002:a17:903:1a6f:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f58ccc54e7mr48566095ad.34.1797833754664;
        Sun, 20 Dec 2026 22:15:54 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:54 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:05 +0530
Subject: [PATCH v4 07/14] arm64: dts: qcom: sc7280: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-7-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX4SH1BLKG6yYQ
 YNnEb26RRCEn3jLqD4Lm7LOZuncFNwAl2t88QM1pNVO7+3JgcrxsWiTfnzKgefGGmUz2s+oQev8
 UHxs3ld3omuVtyaeZt6rHFR8hgGpP1I=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28c41b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=55rzOMT110cgr2862UkA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: d_usaf1ga6s_4VN6bzWaRGKml8Fj3xh3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX/t9HDePcEgtW
 NHIIMnNTWVNghD3UuSu55igGVz9U+dynlnz5puDcPCBltDYG4gApaE0DUIuaLX1JTBE7yzJB8xH
 s67cCXKY6RdxX9toHLKxG/ynP7v80rVJlfcUM4ApA0yTNilnBQ/RAPBpctteWCTqGHhpNOTOlWU
 kJW5oYYRdLGsgLz17il2VQOFj/m+37/G2s0RY6481H3HLd/5ZXpcuVfAo1d2/r7enUSF1egIvEc
 gaAIavnKeg5fbHDoI1ApLUuDx9gIVwubH0JGQBAf7PQ5hBD47RBEBD8ByWGiPX1LWioi61hVe4g
 scpbcc/bFE5IytygwpRNwYP4eKzQVH729QwvNW7A2xDOYJ3EmGTqNgoVpIeTy/MEQ8iQUOHNYaD
 mLrqdLZmDlA6WpQellvX5oVQQ7rUPypcEhWB51JIwELTCiNOo0UoIGywbY4sPb5Sfirc3G2QXGa
 7s6LNarO1pn6zg0Ruvg==
X-Proofpoint-GUID: d_usaf1ga6s_4VN6bzWaRGKml8Fj3xh3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for SC7280.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio60.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 3c68b84ee29e8e036f5a57b25deb9555d6a3be32..dfb838a0239f296a73ece2503811a09470229110 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -4459,6 +4459,20 @@ usb2_role_switch: endpoint {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,sc7280-gp-mnd";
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
 		qspi: spi@88dc000 {
 			compatible = "qcom,sc7280-qspi", "qcom,qspi-v1";
 			reg = <0 0x088dc000 0 0x1000>;
@@ -6689,6 +6703,13 @@ mi2s0_ws: mi2s0-ws-state {
 				function = "mi2s0_ws";
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio60";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			mi2s1_sclk: mi2s1-sclk-state {
 				pins = "gpio106";
 				function = "mi2s1_sck";

-- 
2.34.1

