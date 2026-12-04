Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383918;
	b=Zmin+JkBMW8QsZuX9WO+/0KJpdv/vdB7pFJFxJ4seyO9YlOloCiflk7U+d9FXKC0LYTC
	 l6LurOFClYfxHUqOnMWVijqGPepr0CUZs5nPoWyxTXBq0CyhhTT+yL4HOgcbqimrv0njU
	 L7gjouH/AqOi7vUXWhozq5rEJVQl70drT9F9BkQzA16MR+vxwaFvZ6iHMSuZzsaJmYmmY
	 rMt470itAGfzAMdKkd44wbo7QUZfZyfd20FQ8WWeO0lGm0pDefP8fx6vf64huGeW6jI1F
	 HJdb3yNgx+UNog/ravAks/cElgNI8A0BMF1eBl1bWLBbSSfc6MufNZJNkUYXMUkQcJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
	b=nBbmJtcFW4zK09dBDHXTzQ0aWYmdUnJ8vwQDRyrw0prquo1s20GGhtZHYoFVsgExisUS
	 0UYcZH3xn5Of+AM3s/5KuI9jDMFdwAlE3NUKp8qIGbXwGwg9wtWKiN+/13L8rHPkXhsIB
	 z9XQ0GD/Pca/kLCnqwPA4gizXqYxaYsnnXwpZR5D7gSKgNBCVgDijDp0+//cM9RcYp64H
	 XA1j1fhVS6oa/dpSagyWaMGh+cbBondePX+RdEOzU0luxBxCXN2o4WITUIYC9Yxa9hptU
	 MaQ6kvcdAz+flNrcVZaO+db7DoBXV/AWVQ1Of7mm5bfFdtU9P6slW3WHJmCbaZp0z4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyKVjhwz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f5Twj9ZI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3FF60A380C
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 11:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C3FF60A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyKVjhwz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f5Twj9ZI
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIfwV241587
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 11:31:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JE6OeoeYruh
	y5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=; b=WyKVjhwzgI3Br1llHfpbXOvv3As
	OYgwmjs3n73bKy9DTd/YQPj9RA9SZA4ekzVkNcGMdEubK9VLePbNi2ajUyyWGOUr
	DE8F8wWO6EXLXa5SXckHVuVewIvhP6rDs2wCVgqHLSq0rIW0IZisgEDoqLpjrmK5
	EOMre/wqx9C0Vrja74qNv//Gg1wm0iTyUAEpdemq7RlFEBO/X1xziAwVjdeTIKmP
	h2JiKRSyXZfCz91qh0HX7XDEt1Tzx99aZeGjB8phOaYcbJbgs/yclk1rjm/9UBYU
	XRDIPvQedEu7NEEraaDIq9Zxit71Be18gR3LLTDiLnDhPuuhYRPQOkyojxw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w94bd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 11:31:56 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9907539aff7so559665241.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 03:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383916; x=1796988716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=f5Twj9ZI5fZgLul3BaHntghAlSJuQuGruPljZL5yebjUG5qFri9IYgtsL8TfMV1xSZ
         nSutsB+DdJs4ND0LkRiKM04QhFiszjOLb+8T6GfZQythOJghTT7njDyvW4RlkdMq+BFO
         WNx+HQrxqqhgnQzwevL1NjeV7Jo66Zg79BTB0DKmvPdpJwEOF7EhSLUjE3aVM66sHBIu
         cIC6pHiOpQeJ3QJqonsvUHxe9LxPlQGzTkfM0DusEQBUQqz2JllROkTS8XNDfzcqePM9
         r1onbascn0eUu03tgpYUs96ZIIzAIkAqN5vAf/vcrwytNdJ+luZEyhKTmHYu/hzW410y
         nDBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383916; x=1796988716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=AxM/Jj0Iim26HFs2tAWAmekkzdKF0srz152iK7IbPvvFudicheO09WbQGyjMCkpH9Z
         NM69NKnw25gOPBlXStfZIO6hXO6vIMbNiu8L5SHlm/NdQHCE9AMDoLPOIjIIB1p8FJ6X
         xd9lICdypgHnQTZULKMvFsVo2Ik0T5RHnaHhYtc6m48DAPJ8j1xGFuPYOyot0XCyd0NJ
         U5SurYjA12/0RcqfjB2Rj2B04Tk+v7ANxlM462gJUeXnw74PTPK5FB/6rDZX99vrAAK4
         SU15L/9X50s631S+e7B4w8Q3m7zoBwiEXhg0wXpKCr1TT4q4Z21jL05XjnHA7LT/rWC0
         e7OQ==
X-Forwarded-Encrypted: i=1; AL+hErGOX+McfH/HhDXAEJL/IHUicaTv4iH4+tWUS6R1yUNWkFKsdL+XRydNLkLAHYlD4/ZEDsWCUa3LtZgqh63i@vger.kernel.org
X-Gm-Message-State: APuU4Z8TzxPlX8FnkoLREtuj9mat+7yTh++z2yLr7R9Pr8iaKrjFsQGq
	Piz4O3SAc+3FEeniO8ZpKXF/5yrq9na7F9Ebn5GOHxZqBKEXzUyoFPCE11dw3pGHnAutWq1FQSe
	4BhMMONcaczhspOmR0CVfIeKB2E/2w/EGciM16JFhBUr2WAztZ0h8SCHIjzTZknhpt/GK
X-Gm-Gg: AZFdTZeWC849QSzBy4uDW1r3uT3Uv4djbnCNaV8V1sXZnUb3CClEjp6J/E64t6v5d50
	glqz7/RnXkGd0Bi1W3xN1x52oz+IM1n4jBrp21yZ7SDdyMBtMhJ4Y3kqTrTo4pqz1Ub3gCY9648
	TT1jIsfsA7FAdDci1ePpYicJITSBr+rO3DeKLzwQteODGP5hMnUHPXbapFAG/vp8orFCC1FuNbA
	u0DBqMVSQH/8l3h+2qT2tySwXNzLrMLsikJ7DnhC6p+W0Rd3GWVSXkk/j1ZeHET4jNG9oogqHID
	J3mcW9oGTNEEEA/LX6/ignu+ATUhzH9U2sK+PEpFBwFpT9AnJUssck8imnDTeRLoiqH+zU5W6Jw
	BdWmyMMTRGFR9KHlYBR9AHtakCE2wcIyDIgYehMp/P5JSE5qM0610UJetbDVuf16S
X-Received: by 2002:a05:6102:3f13:b0:7d9:19e4:3878 with SMTP id ada2fe7eead31-7daec7e29cemr1190654137.20.1796383915963;
        Fri, 04 Dec 2026 03:31:55 -0800 (PST)
X-Received: by 2002:a05:6102:3f13:b0:7d9:19e4:3878 with SMTP id ada2fe7eead31-7daec7e29cemr1190628137.20.1796383915552;
        Fri, 04 Dec 2026 03:31:55 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:54 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v5 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback
Date: Fri,  4 Dec 2026 11:30:58 +0000
Message-ID: <20261204113101.1141644-23-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX3KKECScJr/8t
 To2pDo5m+l4F0dGkFlt+kSrwzPTKYBxeqdf4P2Smq1BV1uL4wI9u9j2ocVw2Y1BtGnqqeITx//3
 gOvtJxJ+h6J5wQmhLAfUgD0SWGcQN3dWGrMyUTa4XgvpXD4sqjzOgTUGlbmmsqJ+ijEUY6riiLL
 Bd33fKOOaw1ixFSfPHnQimA8mc3MQ3z17zdQxZ5Erv3MUXLNcj9xS1DJIe3CMCD32KM1TgHinVw
 xBkpbya3JEeRe833Cd9cUOauikCAbPwzWKS213zOw6zB1rwID0pqUjyO+xWvf2Jk0Nc5ymAlf1k
 gzW6PY1qo5eBmiu5FbCpSnXYxJZLd/LC/t0BBXaSelL2n5UBSf4KLb5wYJBhekFS5llWncEvmaL
 wOGjt1TJkLY2QbIjEPdQaASMlqBq65n+GrVTLByxHd8fThgVyJc46e52xb/rTVvmOy0hXpZPved
 mtictup6S7/NY5IID7Q==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b12a4ac cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=Iq1yyRatR_DTk_j4oukA:9 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX05j6wv7ClQIR
 k56o2sdJuhs9WRGEvgcG/m4b1buzTA7FtZ0uQdEO9S8DlCymE4tm+7DsWrCOS3Kt87paKUyXld3
 SVOWhcCqgRJCjtsjR0vUebm9mqEOGJM=
X-Proofpoint-GUID: D_ohfM_XCL-9noRrxTq-lQYdxtUS9JS9
X-Proofpoint-ORIG-GUID: D_ohfM_XCL-9noRrxTq-lQYdxtUS9JS9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAIs to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
buses on the same WSA Playback link. One MM1 playback open brings up
both chains via the machine driver's multi_direction_codecs flag; the
SP<->SP_VI control link in the topology handles the DSP-side pairing.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 58158b51fe29..93bee2a97e54 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -257,10 +257,16 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_woofer>, <&left_tweeter>,
+				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,
 					    <&swr0 0>, <&lpass_wsamacro 0>,
-					    <&right_woofer>, <&right_tweeter>,
-					    <&swr3 0>, <&lpass_wsa2macro 0>;
+					    <&left_woofer 1>, <&left_tweeter 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>,
+					    <&right_woofer 0>, <&right_tweeter 0>,
+					    <&swr3 0>, <&lpass_wsa2macro 0>,
+					    <&right_woofer 1>, <&right_tweeter 1>,
+					    <&swr3 12>, <&swr3 13>,
+					    <&lpass_wsa2macro 2>;
 			};
 
 			platform {
@@ -923,7 +929,7 @@ left_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -935,7 +941,7 @@ left_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -951,7 +957,7 @@ right_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -963,7 +969,7 @@ right_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
-- 
2.53.0

