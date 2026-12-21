Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833763;
	b=jGHXX8XjFsXt1P3Tj7oOeKVHyErvUR0bIQVN7wVAxYFHtNIMzjA4mthtJ3X2sIl846ur
	 l7I/xAe5fuxbIpd8CY63nzx0DF4NqZj/W+fQt7Bd3FkcBZ9iITyPs0BbWR0p2/UfSi3r8
	 WMb7dF8gWDI8a1kT+ckM4WCURj3ecGhJBVcPqZ/kt5P2rjo2MWe6+ww0pnPcTw8HouLEe
	 DZJCwvYWAWUimSofic3nQho3ni5/RsfoV7XjaJHEkHBUN4Q/FwiDq2+ax7815rY91Yfjr
	 9EXFVKIaR4kffEHnJ1BzjmMSGJGx35Z52C3YLnPQfZc2pLEaouMd5UItkZQouOo0SnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=;
	b=Wnk4awbhgkkC12isci1Ud+bk8ovk6Kon985rqCWqh3Nd8ckdGlQHCb8Nr6IKpAuvWguD
	 bGNWHRn82WoJ0Uq8xguZkKXYwQk+9zdh7MjTqb/Tmqzpx3UwMKt03z46P/+VTqH3gAi6p
	 AMj1gSFY1NFAcDg+lCTSK9MOOe7PMN+FGU1QttoiwAifJ0rCtjd0UVgOx8eLt8a2Q1Q1c
	 ioxdv1zxx2+8cEqWUffFtKxQtBHoZD3/Dpf1+q/GOzz/Iy4JI8OtaoHt7HGEWTprDrRIX
	 0R5OuUyCOS3ZzALOevNZ7+VtVKNN1CiGu4whEO5Sd/soaSJRl3faNhuRVUfOL5Jl45A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TPBrV1BH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mp5VKz5z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD45C606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD45C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TPBrV1BH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mp5VKz5z
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4anUr351137
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:16:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=; b=TPBrV1BH3vQuBW9o
	lrc9IklS1b48DL03WePkp0bo1jJc2CoEWbW+xdtOjVoUubC/X8gVz8+jcLw0yC43
	d9GYBp3LJdqvax6KcMP3iCiE8md7U7gVswwnE4hX1Xv//73iyu2zV0TeAleA75Xs
	EeWGa5Rq8wSJab/X5kk/d2J0gNe8JWiLrhkYVkmWtj5XRMc9l6/dLM/PzUV2SMQs
	N0lLC9gPKuvow/xE66Qu1XmMxQCAyorrDHhVeCQ5KpXE98rHFtBku3/mEYGvKncX
	ZzX7VC3nvYQSjRkxbYjVYbhPpUddS+Icj+Wv8aw5iHfh+5ctqulV5kA3g78KD/jY
	gRRYCw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79vq2y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:16:02 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f533b196e9so49398255ad.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 22:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833762; x=1798438562; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=;
        b=Mp5VKz5zb/z45Gwp8u/TyTP3T4XEmhTq2h4IWtKpNy/83HE2gzxgw1tHVacjDZZgCv
         2Xj9ym69MchDfN5zZkEaYcZUOc2RqSzCyzowY3JXQ+Fvr2gks+cPtszM4pd5FTgmqdp8
         pMbe2tZC7CZNsIgAlOecS3lGozcMGsOTlrKqqq5m9RGu2EkxFGUG2Q6R/g5l0JooAT5o
         uhO0mlOyzUADeiyitWkEEA4RGkd5z6KaLPcUpKEjlG8HXcxRToHhcu4uc1mL9V5AVX0Y
         EZdWvHoWFpGYn2Y7Wa5YymDbJq+e4UGo+oO4WKccDTwxocZxeL7ZR+whpIXxHHNo3H9s
         k+Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833762; x=1798438562;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=;
        b=yMIsAveNwuRr/9iXkLq6/FdjsbZ1oafhoR/b8eVPxj3M3MiPZ0b9LZCmHx3qmJDcNy
         r4xL+fx+iBFd9+GFeM0m08p2ejdjfXh61Gz3A1LdGEKo1y7Sm8V6VaD2NYICsPMo311y
         E251aq6JBGM7EZ+K1w+S+Z1a5phE87K17Lnj/WJPOhU0ZSoiOxU7xt534LEVfUWdJZdP
         gjKs1AulfqoVdpHSBGAbFyIgVWT6gqnJRbGOmfiBdbS8YXa35K4wYxWIX35fgU+r7eAT
         37IJociKc69oBpazVm9LYmIyKdyi+dqjE8O0Ey/V8nSduKrgF/OqUXc1fR5gbth+1szY
         2ASQ==
X-Forwarded-Encrypted: i=1; AL+hErFjp11AIVcyJIxulnhT+AhCpTXMwK90CInURM3r41xGBeHyQv7GaSdg+gjLT72uAWgUkqKjstH6gb18jVdf@vger.kernel.org
X-Gm-Message-State: AB4q+uFAGnjC4WhBRU1xSEEQDmP32cUzV8I5NQIgWh7aXkdzIVf5KKXu
	zAYvIyxmL2O74chyJXuZmq99tSpgp/fw/QaxhhMmPGBm6G/3CtjZt4B5hZp94ia4WyacVO+yonh
	Bte24/XtXwXeWi5I9wosnKmoj6ddmdLy0YJyBKM4d2/BmiWbcc8tU5/ASSEFheRQ/6kPmhb88Lq
	ap
X-Gm-Gg: AZFdTZfdEVy26SZa7P9c4KpmosHj//utphUsXEMQ/YwyQXExNkU39WT8em1Ol0OcgDo
	mXcWGzWqJ73/GvEDbeBOwY0B08gzGbJt7eTBNO1xOuDkr8LZqbID184A2G0xup3hBuReDxpZgpR
	a+Jtqc/gbNbwTanPlEnA/sVrTctgDHOd+McZDRbUxW3UDIuFJ5jZ8dQ/1bsY2ZE8ywUJlb8J6/s
	gLYM1T4gO/x07wRxkV5J4AIMP25p0VEx04+bl3LCOVu2lBSHbojukTOJRRTO06Rs43M1C8bi0rB
	99NZYhFzGGSoU019Q+Bqxo4OUM7skY3P34b9e4Er78mAaQtpMVP2tkOP0wR3i2xX81XocYacWiY
	+zM2FDKrs9bGkYv/MI/gjABcrzRADUWPAhlMiQb/c04+cE1IWTBTbYc7fjD/XNK5WBOqpwsnohP
	00s3PFM9Uk
X-Received: by 2002:a17:902:f54e:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f58cfcc617mr54330215ad.21.1797833761558;
        Sun, 20 Dec 2026 22:16:01 -0800 (PST)
X-Received: by 2002:a17:902:f54e:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f58cfcc617mr54329945ad.21.1797833761102;
        Sun, 20 Dec 2026 22:16:01 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:00 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:06 +0530
Subject: [PATCH v4 08/14] arm64: dts: qcom: qcs615: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-8-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX3AVklw/hq9PE
 INjnCu/Gsa/CnYboFWZzPGAYaFUh0lKiFwO9SrituBr45AP5GDLwuIndo+kt3Xk9bTWHSVSRrna
 wJkgy14iAN0uLzJq6kTCQrJmPHy0vHI=
X-Proofpoint-GUID: MYJDB_VeQsBaqxpT2jl_2wlEdXSK2mst
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX3b2aFnce20iZ
 6+1ItTL+B//1XJ1oIXZqvfEP6KKyiJHl0NTVEcXwB2qQ0xU7F5uPB6YPqkZit9iZKtpmnDGUOL3
 euH3VmWtzzsG6qLtZVim/wXzCRzoIMv5Gk4xTaZHWCRutXJQieDlaJ+qxdwl4VdrIZ2cMgSIuk6
 zozMbXt5rM1ZTs6niNn3CcjCqfUA4uMbNuYZJdnfG7a8Nd6UefAA49udrA/Fz0CtswVADtyLZak
 Jdc2DzatQMewK4m4BZX0VReZqfBeKAQrbqTj9FYEy74eCgrEEBWNMRYwKfRRV/tbzkd1Bhuo5SP
 OngdlTYQZtCRHuakzQjwply5Vq0J/0eMx/KC/EygSPu5ka1aM8CL8ty5NdnsIeikkA4NzIAPAot
 FkarlsXvWjJVhAcP1jwTImhjm5xHWYEA37eYld7Xcg4tqF8gh0vM9S8HfjOFX1mFji0TkMHdC5J
 G6zkK8wu+tquDl2RXYg==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b28c422 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=pimPiyicOD4MdmKq59kA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: MYJDB_VeQsBaqxpT2jl_2wlEdXSK2mst
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for QCS615.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio29.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892e7aa65296850816dc9ebaddbe3af..a6f195509ac2e27a4862e49e82cd9a0fda67d153 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -1626,6 +1626,13 @@ cam_mclk3_default: cam-mclk3-default-state {
 				bias-disable;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio29";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci_i2c0_default: cci-i2c0-default-state {
 				/* SDA, SCL */
 				pins = "gpio32", "gpio33";
@@ -4031,6 +4038,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,qcs615-gp-mnd", "qcom,sc7280-gp-mnd";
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
 		qspi: spi@88df000 {
 			compatible = "qcom,qcs615-qspi",
 				     "qcom,qspi-v1";

-- 
2.34.1

