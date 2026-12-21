Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833783;
	b=jcXzC1qVp1NFFs7UoPXbgwlPwSLS2iUrrXaEO60eG07LS8lCedafEO8jC0JMv8OSWmb0
	 LXVe7WHxnN0EB8JjCRJ4A3SYhBGAWQcnQZmYQ4OUNT+H5md+v/QWCf4lvAgYFQcyGar10
	 3GHA1KmOMvinLb6Pkv49iwgAhJzocMlAnmx3aqDpKlrttJkvo8XDybNYBv5L34mkdI/9V
	 p6Av5XHO7ucZPoVfUHW3VGzr/VBHyXdik4fvcF0s58pNpOPrGA2vT0CfbK0+8oYWsWobl
	 UJ//4wl9yMpjLjR18SgnynYmMV8Vg3aimULiTbRnxdsb7FIn/UtlNqgXEJjIWxsh82Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833783;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=;
	b=AAQ9QUcr6GD+m70rj+80WsTg8aSwjCRmqLhcMMT/uin7ReDydnIbwio/aL4WQbnGL+jm
	 mQzhCnb+B0Ys7pxMBuuwmPcjZR2NQy/mkmmuh031Ql9JBpgJok29glTbvcU/tmgJDon8R
	 ye2KtEMcjt3JeM9fQx6nbULfVd8tJdB11q0dTbCrbqTZ943nJGXMbvLiPR0OC2OQ0NkQV
	 NqJ/sTTw15WON0VJ/vt+sEpenEat0T5fCR6bv3rh8LmyfdvQZcPhFZ1rzJNghAdR0Xjf+
	 1B4/vZKIvPcI0S4VfnmxLAWvpRPbFL5LOTDWrna6744DCJ8IFXUVZIaHxpIVdUgGklg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UR555cIt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Or4SHI9P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F11606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F11606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UR555cIt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Or4SHI9P
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aS5q3666125
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:16:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=; b=UR555cItt2oF/HyJ
	wrxoQleHtaKEsydlHsDbb+Nq6BGT58HfUblb+nYRcARb29hR74Y5tig3l44bkU6O
	N090DFaZhkaiu7IP2+BX9U22kliSRX5yYJryr+nivQ2M2+p2kIVHs/expX2zZyIr
	y5ptm8JKgDRCEJaQmagLSx+IgI9Rdp+5maBmlBzAx3mKLBQWABwFElnJ0dI1hMB1
	tEOC/UKnMiLjZPqWJ/gK73Prs1KQRFRv57VpRxFfFXEwLjZTQRLVgzJX9D1Idlfh
	X4+4uByrb7UonYSabB9DqVKzyKjMM0ekkWe+iV6jWQYFPkru5fm/dnmxbrPGvlca
	PG5h6w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nw8mr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:16:22 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f4d184de76so34893255ad.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 22:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833781; x=1798438581; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=;
        b=Or4SHI9PrpJto/PimIFjfnz1WlUoCzkE7dV+OGtANAAlVM/JTpbEP5yP/6mku/v4xQ
         Tlzu70/k3LUSm6mg54GaBXUDTpDt8Jyoxokl9ec5qV6cXhs9W5J8RiSGkmvhnKKumGIE
         E9cH9UzUWHDhMf4HvpFPXVXP1E04bZOfmUuEIrLjkCeaZsJO5qaZHnjisT7cvU+4b8zk
         BLm//wNaSiYnfp8a1jJJHFI4/iGCbSPpoyTErAwis3+FkKOSdnrQAh0d+u+FwdtjsBjJ
         5Mkj1Slwy8/h6IfcXdd+To2Jzz6JHbXm1LZzdcUWu2BcyPO/CwtnnWceGDkfziKLmXM4
         df0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833781; x=1798438581;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=;
        b=Gygh7hvVMOYcAdCYlCaS1q4XI5jpj4A3xkGdFIbDu7rORJwcTZoUBiyPAwUTb01Whe
         JV0dj7kG0jQpeUeOgRfxEG36pJnHTHDqtkALLEB26jWA/pQl+NOVrm1cH6RejIexF/IK
         /SzFcyyqcr9O3OoMp++/ikjfKGbWxj0DuLecNa3Z7JY239Yookgw9Yn8E0pGkc+4OILo
         aLr52qTpxaCY5GtX16sN693EfSVAbgeZxlkmfk1pyal+YUsy5iHc1ShuLz8VnFCjAP9G
         sa3yvEl2pUaU7Q4g/ZUqco5QrpPWHDTekOiLES+/kmOSMIMtVkG5vWp9zvB9BDa3kh4C
         L36A==
X-Forwarded-Encrypted: i=1; AL+hErG4aGRGlPke5t3meVYCM6XUk+pharre7Bej12cukl7kstiNOWUyK4zYUbj8QdrYtZB4V/btmq+Ds9FAI4iv@vger.kernel.org
X-Gm-Message-State: AB4q+uHHd52yu3JugfD/bCvqK5dCcV1QSxZbpe++/EOdlR9WI8MkextJ
	2qN5Q0rIuQBTW/CvP4JcMexR+c5D3XEsLrOH4EFtUcCLHbTiEKETdy9fBE4Ayq88fESUQyJN+cs
	HSDyoRF/qxWWKfvJSznjg8RVjWmEhAbN2azofREi3Nt4ftVF5QdXl3hGkyNZhRRpxfyo7oabYTS
	wA
X-Gm-Gg: AZFdTZfltyG+hgokTcCBQh5DhAfWVtS1VuMQOgX3mZHpEhw3nfdPKEJWnuRxc/sWEig
	3Rrk05qLRmue9CI935KhRb2aeCAvpLkarTHjKh9WgxY370wH4D+BzhLnpoT6qQuC+ToLKvHkzBW
	c1qxBbLhol6Aj6GL5BHXp5StcNGI7EXfu03w1VEtB9gZx6T7o5PwK0PzjxxKh3vZOVJkpuhPBjP
	0jJCwwQsc4/uxOzybeEhwXmOe9fSR9wQxrcMsn+WvYKqIxkGGw8IWz5NXhPrM6a0UUZxXl154ss
	8HrJLBpgc9MN0TeldxqOZZqszo81w++VNSa4WuJKBrzG2r32L+DLyuC1E2NXsb47jbnaVM3oFrU
	wluJTtHlB9zzNMVQqn/WK5W37L68Ye5PEmikjFDw4QFt0nzNPCn+yKjDLqaM7kFPQFamo0S57rm
	vVjr6G1dMp
X-Received: by 2002:a17:903:3890:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f58cfda200mr44590625ad.20.1797833780898;
        Sun, 20 Dec 2026 22:16:20 -0800 (PST)
X-Received: by 2002:a17:903:3890:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f58cfda200mr44590285ad.20.1797833780459;
        Sun, 20 Dec 2026 22:16:20 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:20 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:09 +0530
Subject: [PATCH v4 11/14] arm64: dts: qcom: hawi: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-11-48b583f54dd6@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b28c436 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=CcgRtDh0wOWpDZ8DwxYA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: xvy_Y1sTUHDD_6I5gF_1izUDBKHys9Hs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXyryrzd6i9H2G
 Mre0rMELF1Dx3AGeSQ57YKJ0dOJ7/fUEUDar36pX5BhRcuYZ3xs1e1PGdkGVWOgTSrmLOQ3YY3r
 5s7aCyaO2WkUxMv/4lgzUJjQBwx1jRCpKVNpofPaKtE/wIeAAZlJQzGbp7FnjgJtnqfap4V3uWD
 TNEYnRmM3IbtZ9CyAxjYyFzTlpYFtGsx/TCnD4Dwgt+dPsafDamexVVZHDawbu/SHGRYrQR4Lzt
 uY99pKUEL05MhFFmPGu9B9Y29cOIwVY7S3TYDPl/4sDhFFFuAdsn/YQjjD2DeBtK5/n0XD+TpL1
 Kt0G6GFxUBl3sZqbPsGJ0DzsZaYhNRbsPGdMAqZqF6apht+yOmQKpJjo+o4GhHmKMCWbZOJhygi
 IgxZmFRm5pUIlqrk/O6VTRyI5bBS8PMoMlArZy9+TP90oVlRdKTLLjbgUa+oetujHkrJCudws1u
 9BU1aghjj7S9SOHfrHg==
X-Proofpoint-ORIG-GUID: xvy_Y1sTUHDD_6I5gF_1izUDBKHys9Hs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXzkTsH4eBgNiv
 p3RPFZwWTBaukUlK6SDoa10AjMOdm5aSiPTNrns/ONH7vwMisuPgW/3soOo6ZWM1670tVSd6+yD
 pYAM5bA2Wp29LnnX1rroTWFc7a8TLR4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Hawi.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf74a1471a8cd25102f777aeae32000..b0b739a7cd377eaa2a708d6c64cebd2e62d98161 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -2018,6 +2018,20 @@ cambistmclkcc: clock-controller@1760000 {
 			#reset-cells = <1>;
 		};
 
+		gp_mn: clock-controller@176b000 {
+			compatible = "qcom,hawi-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x0176b000 0x0 0x1000>;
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
 		mmss_noc: interconnect@1780000 {
 			compatible = "qcom,hawi-mmss-noc";
 			reg = <0x0 0x01780000 0x0 0x5f800>;
@@ -4657,6 +4671,13 @@ qup_uart5_cts_rts: qup-uart5-cts-rts-state {
 				bias-pull-down;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			qup_uart5_default: qup-uart5-default-state {
 				/* TX, RX */
 				pins = "gpio54", "gpio55";

-- 
2.34.1

