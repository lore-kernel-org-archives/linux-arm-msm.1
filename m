Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730446;
	b=k7DeNVXP4ZfTN4JJMby8cWsGWbTuEbj5kAAmydj0HSXhy5yxqsCRWjvMafPaPZQrUnpu
	 vuf1KA6/RWu16yBi1rHjs6Gxp9iD1MOcfBMIFgSHE9lElXl4JtaqtdwNghC5F2sE01D6Y
	 1XDtKKzEm28joEzmKIZXFIDWY5t0gcENPIhrNSoQWwFcwb9DJTfQhEL0ycBCkw8SPR6eE
	 9LG+xZzNl+C7ZVbvjDnmIen5ss2b67Hb44TO7sX5g1AioolXFhE4Ky9k2fpcG9NDJQiki
	 NzDelYEf/8Y3jDxA+xAjxEkavlGxdSU+UBHS7lgEs/8mjVM2M/6SAhjoiAF0vwLF70w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NLC+bmon64RhxPxluR+BwIlRNDXOheiNCB39wBLTbdc=;
	b=e4i/oIZbZi8j2vLUNPRJsZzCmjUB3p1zO/Vo3QTe+PVBl/PPQTphwKB8vDWz8mtg2H1b
	 FcDGWvgvjKgkIGkhIs3oOV8X6FApm//L9aIhaPqjce7pXzlV6Sw7Y1L82QVZL9efx5ARD
	 o7nY9au/qI1Ayb3CsvJLGXSRkOGNK7GCuzb7GHmNIvAyiXAxzOgI0+jncT5IP4xSgnGf8
	 55lS/es9aRa/BwIC1Zbe2U8iC0FtunqcRL2FI+SKMo0raYKgo3do7f2CKz66wmNsc7oz8
	 7YKsI9mYMvKFl5MbsK3HH2tHogbJoz+tseJV9VK9z04FURUzrMLuRLxiuSmWnO2zJfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZhGweNi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=btCn3Exh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF96606A69A
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEF96606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZhGweNi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=btCn3Exh
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfhUI688903
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NLC+bmon64RhxPxluR+BwIlRNDXOheiNCB39wBLTbdc=; b=hZhGweNidg1LOBCH
	MvsP9BHI56wJG9pW6ZOfE3XE6zUpFrA2/8/6egvO7rP1YkPG/nSjKpCiuoaBGw20
	WRxPJa0Zjieg2rJ/WhmKaDsdf6SvV1mj5CBWH0JJ+K5JaOcf5vhuix+oBkV4CGhq
	phtPx/5TWbxhjjmDP0cEt68KCTgTx/i+GDSWSiIEtr+VMMfx9bYVmYrQjW/4ny4x
	SNVT9yzYqW0+x4XM7GJHs8v6zWE+hluU02jZDmMMeqQkbQuPPOenDiN/v9dv2++h
	0jZHAdQ7/iC0XykydlNamc4P9Brezzf9hjebXfkdlmZBVM3XSB3Ne7c6aghACo8s
	3kazbw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwp3y0h5j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:45 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93cb7f9bb86so1704187485a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 07:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730444; x=1799335244; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NLC+bmon64RhxPxluR+BwIlRNDXOheiNCB39wBLTbdc=;
        b=btCn3ExhqE+FDxbDUwuPzPcn+qEkgKWOR+/HuelZnckN1IxzSdb0i3xBunXIPMXpl5
         G2km9IRNAFDjJ43pJVhcBj7kSkHojR0LAn5jOO5Qq/Y/h7rpnaI1ILvV1qaBNS9q0fFT
         MSeFZZpYMKD/u4trL6rp/W/Jk9NAF8PLt/1UhlS42CJj4NOfsE1Yyqh4yrSv6h0U9Z0P
         1sLZ/S0Wfd4h/nnZgfZutc5PVmXuAuKhgXZ+HmYriSQekETAd57/3j5XZKy8xjCUCKt6
         HZ/eBC6Ruk1v0+I9w0/SA05J2Oq5awHYZ+ZaRIGIROeFWC6bbFHBdUgNVBLZl/wCmWhi
         F7GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730444; x=1799335244;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLC+bmon64RhxPxluR+BwIlRNDXOheiNCB39wBLTbdc=;
        b=MZltAtCdIPDodfCnPK6KJ45UiP9b1QK7Dfm0Ic9Im4nEcayRLQ0nGheaK+hFpUIKR2
         lIz2l4hCElvbZ9fUtIfY+OtItZc1HWviQ221CsvC3CwB5BqdNURtu5FP0MOIhkflwfl1
         G2vjUAPX9hg9XIcIS7F0VszDPW3y/OLLZ9Ti9RmlFxEEWjg6IIn727pJyKPP43KEjghp
         CxxHH6kd7NONTQVmuU5RsrGzhyAdOStll7mRrMxrpBVRx9I9p9eHA0TBALU5kLoC3nuZ
         Wwo0vcYW5v60mM7Fsi1onp86TBw9WHm3or/awYVMBClv03voWuYtM+eFBO/XrDcLm0zO
         XMug==
X-Forwarded-Encrypted: i=1; AL+hErG1rtU+3d5B7yoH1kqvacDqLJWcTc/M2wwIJtuAvv6kADivQzIfivpt6YRyePCXyj5IvhFcrOG3XbSJxoSE@vger.kernel.org
X-Gm-Message-State: AB4q+uHJou/XuIO5RxoXIuPIXdyh3F0yXUZ1opZlX6l8Q6Ffd/QanpyI
	Z6PoEsrOHeksSuI3QGQD6/fLZV2WIhXZSDg5GsS4jJQAKAaYqXgepx3S8at2JHT0oNYeqdKjyHg
	uEB9g6MwowvACLoEx3hbEo3lTBrGDmMnwSet0vxr+o+33srB1jBMlgHMy6Z1VF9z/Htwt
X-Gm-Gg: AZFdTZcY2eFG8pgTOFCaO5KMnOkl8Wv6jjuFiiwd/JumUfyYhmOCKrXpiFWnUuRmm99
	6YG6h79KZKrwELg9hlqUPlq6hlxySzkrWpJsuOaLX428BQU2qy3xUKa662JdDUkli5QJrBy84eI
	uzROjZVyNJ4nANJVuBQU+UWmD9cYsxUKeq5VeDx0nxRZpjcJAjIbBKn/CxTu3cxUoGGSdQ8w8Rp
	Npe95wLAJSXP9cRsgl4pRw4xVSK98frUgBZbDfGGn04Ufocub8b0Ml94ld3p8DNBBzdEaRvN7ai
	mWy7E0w1Y1ZmB/pqPkeut1aokVuWCkfDSd3mCesDptHqp+AQgC9sFRznzFKeHKXL4UyVk7mOjXA
	m0MCcqGG7XW/Z6OkaHuOHBllCo3APFmrgOgivY+mHMElude8vsOu3HD2CQ5j4MZhPKY5MOhUUxA
	12+boLSGdZ/cdmxYTM3pw7JhCHlEvZT0aNPQTUTupEi9W04dQ0fo/PPTON0ySif9ORrUnd/Gju
X-Received: by 2002:a05:620a:170d:b0:94b:3ed7:2002 with SMTP id af79cd13be357-9562bd1d758mr5664407185a.59.1798730444213;
        Thu, 31 Dec 2026 07:20:44 -0800 (PST)
X-Received: by 2002:a05:620a:170d:b0:94b:3ed7:2002 with SMTP id af79cd13be357-9562bd1d758mr5664400485a.59.1798730443570;
        Thu, 31 Dec 2026 07:20:43 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:18 +0200
Subject: [PATCH v3 5/7] ARM: dts: qcom: msm8974: attach the CX power domain
 to the GCC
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
Message-Id: <20261231-msm8974-usb-hsic-v3-5-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1093;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Gq5qJwIu5LefEpH9l1fcEyGbtG4u4S2ksd9vc+owGTM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK86XbFgDvZEKTYxDKCXeQfWyw/KyKQYNZYU
 ai6IygJYyGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyvAAKCRCLPIo+Aiko
 1ac1B/9u0dtFM92p/GxYbuxv5GL9LQwZsc3X82a2GuKOmFReNsIG1YJduFuuk2Ej9Gh9zYNcFl/
 82wqJqkxueHikBGLO9dafkCALaPPjKOuB67iOdQcz+ZUIKnsasPewQmijYIs7HPvX5K0zdljUqb
 s3MRIFHwYpngvNPj7ZWnMSaijeIAwgnJLZWs49al6ibTSR9AclOghkxdT8O6GYUj0fnpFXs1Z8w
 UEMFhq80aus75yiTGfhrd9i4aOHJJvVQPi1uRdC2xIddTDVgbraWgoTbycIsBPG7s8bA3VptDT3
 jnKwvyztuW7utm5kubVos7RAgMknfZcuHYSx2SRQoqJsEUZG
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: YPFdzh0htDJXB0G5Hx-HL4frFW5XEJgK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfXxgsXmIkId4EY
 isNpGrgg3QNXnnMPKAxnItS/j1Th4lSgNyEu70ErxVYLVpROfr77cpmxn5S8+m0WJDIkowRl5sL
 /hw3Uw6wwZsTtqEPd6ZQ0w2+p9voSg8=
X-Proofpoint-ORIG-GUID: YPFdzh0htDJXB0G5Hx-HL4frFW5XEJgK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX340+4M0GcPjg
 anvtgwj7l8a7AdQwmygaf/pICNGwxpPdwbuORJhYRThdzd7CREwHAkOhc3CPmjz63KjhSIfd5zJ
 E5/RSnlj7YhV4e2rhq2OrcqanBqHFVVLuKMNWxwtzqupw7BKLsaabl2D6Qdcv5exuYRte5z5adx
 Lo4z9rhcJP1Z2eWJM2g0shh+Zj6uq/zAOnyMol6zTmCY9JIIF2B/7KThTDUI7PbZpzcRWzbBG+7
 U9jpRRM5p4JfpAhCb3/sO8qig+HfFEe+EQoFtccYTUml1rIwmfGJLhMf2XiTU4CRUv07DR+K0Qb
 JjQh03CldPP5Pp/MHQ7f6RY3NhTIWRkXdcglGNpCYhla7vkItTfcp13F586rlE+whMbxhKGTd/9
 A0RLFHYOkQ219slqkQV85N6X8Mo3ll7hO8byx5jglGU89xk30Me7O3h5lt3F4M3p/JnwT+/pppJ
 spr2xTsDQPx8qPGq4SA==
X-Authority-Analysis: v=2.4 cv=IZISymqa c=1 sm=1 tr=0 ts=6b3672cd cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=EszvqpDiBnmCf9ad25UA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310061

The GCC power domains (GDSCs) are supplied from the VDDCX rail, but
the GCC node carries no power-domain link, so consumer votes on the
GDSCs cannot be translated into VDDCX corner requests towards the RPM.

Attach the RPM VDDCX power domain to the GCC: the genpd hierarchy then
propagates the required performance state of any GDSC consumer up to
the rail.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index 75ef02f2a675..c7854ae0f2f9 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -1201,6 +1201,7 @@ gcc: clock-controller@fc400000 {
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;
 			reg = <0xfc400000 0x4000>;
+			power-domains = <&rpmpd MSM8974_VDDCX>;
 
 			clocks = <&rpmcc RPM_SMD_XO_CLK_SRC>,
 				 <&sleep_clk>;

-- 
2.47.3

