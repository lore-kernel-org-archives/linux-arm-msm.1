Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073832;
	b=QS+qnyF1mmKn98pYT+pP/sjGkzJ6YXmWQk31wHrh2seG+fo47bwS+7UwRxevbtjFsKEJ
	 PiUh2mQsOKmb7lnI0n+yqgJZuEpZaFZ07HeLacF4jENM3j9hlzNB6yLoXH2BqLz2dNNSW
	 tJOzEFF0X9wva+qjc/PZ8XlHyVlzfYEgn/pWe48sdNHyO7SHWNA54z0RgZyew8joy26tb
	 JzhCLC2XOP48tq56wFmflC0DLyxhyjBMiehqUpXh/FYwhBRdexOjwziTzNXg7RIuDU7Nd
	 eDN6LDRc2jdNUiZNiBU2rYp2IqbznLYFjlPBBqE5oZk8C9GrKGxyHyP4dxQrM5K9juA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073832;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BPVuQqCEwTKkNJNAl43Lvy3eNFj0EHr8eH3bGMa1eiA=;
	b=2bDIl2r7zm/uxl52Zoo+F9h/JtM/yfk4UK8gRfgFh4hMJwyPan/vpZM+E9rwYHtm+hEB
	 LgdjCLcJIrnPzUpgM75WMYMFyhAB4GhxO4lK0ktoI1rEU0PyfWD+sVeJaj0ZudmLCrQB9
	 IldnIK+NZuYlAtoqCvfuNP05HCetIMqTBp/kIRI0v+Ech66azv7dG0fqRTNUBHuMTg5ey
	 8TaanMW2Eoh9NyGN050nQnJc9pLO9EeBsDbcTFUYIYmBUYUJYw6UrSYFjBmPkCK2JE6yJ
	 QpeaQBcWmXAIWJzKS2ujAL/ba342piOd8NSfCc/gb0v0CMQ1dkG5ljCLclG1i5V52tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="IL9KtU/e";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DchEq6yU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B0560A262A
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47B0560A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IL9KtU/e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DchEq6yU
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKx09l3812542
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=BPVuQqCEwTK
	kNJNAl43Lvy3eNFj0EHr8eH3bGMa1eiA=; b=IL9KtU/eAJsDlYLND2xaTFKswxE
	rZx0iZZkMeL6icJ8ppWIvaE8Bpqyzl33eX7OnXKp6JQ2ITOBfRkmilX4Vo7TN5PG
	+IxL6zj2gddWaOrK+ZKHGv5wbwRQcHs8dYwpvM5W3Cl0/lr3NfLN4xK74HrQhqag
	A9SX9olehQvY36qpjP292Lm9uh3vitP3NyxWPFJfUJzIwn2PRQqugI+krXcuguti
	subTToBVb/PtPmg7Cq9cBgmomVQhhjTp7kjrs1bTyHEzoZtudryaADQSsQ5rXVCy
	ydSEvS0GrGLELl0fvjR9WUoCyi5QuSG1Ocr6o/IBdBGMVUweuKHl6zOhwUg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbg2nr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:50 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495c71055bso1088981985a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073829; x=1796678629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BPVuQqCEwTKkNJNAl43Lvy3eNFj0EHr8eH3bGMa1eiA=;
        b=DchEq6yUebqqQQiQLnDmIP43juuqDUkXUVZqIbaowJTq3V21cLfryFHoDYPpP6n5gO
         QqJtvJWtgfgjklhZ/ZaqkTMTTHhLv0kHk6uhfeeJ9pvq+crVMBRD3QkaIoXX3jxZAvNy
         em4D+I2QwU8d3Saa2M/o1R9GrSt4Gkqcg25lmN0vPgkHUNfFOAEHUB1sNWwmevAOnzMJ
         6yvagT/4g+UesYNA8ibgpe9yxxMmreIhoYVHDDZ48U5lS80Pq1Iyf46WvavYGZVRdM5k
         rwJxNnjXdbpg9/PXoW+bWQ+U8daAjbA9EFP5vudN49Sbywg0JXqYzUIxHrde4ShL7LLY
         UPfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073829; x=1796678629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BPVuQqCEwTKkNJNAl43Lvy3eNFj0EHr8eH3bGMa1eiA=;
        b=F0nnKocEqi4bdpxZWWh6UIg9kPzGXwkqemWgfAHtMrPtDKUW/yPKv19BYU9+4q5OQR
         UcNMFMOLqHwKXAVu1lBrSX9rCv2wXjAJBDCs5WhltlanNj1gptcVJNwvvW/ktydrX/P8
         m4yUrqJyW+vVHsSpEIYEyozmhcYHS/7k7yWsti5DE2Ww2WAFXgSDPzmMOGJXz64o8bZw
         PtdOOTLqDiCCv7YAHUt2B91lVWzSvgGJn3KEFX1R61BdPS12SYca1RBHRFghOsrCXU5g
         vLSn9OZCPeDnQL8eP2INnQ2Ft4RbUSngbhp6w+G/Apuow4TSKeiZZ/Fab/6ivsBGZt2y
         rSmw==
X-Forwarded-Encrypted: i=1; AL+hErF3tAI5d8rivzrcJzOsZdB9Pn7Tjx0qHDU0R/9oIpTIqiiOq8PGkfM0z7BzHcJO836KbtnBdQU/7fYDX3eh@vger.kernel.org
X-Gm-Message-State: APuU4Z8nc4GT/nEGIUkkIeb4hbpwySJD6vUGVsOU3dEAaHj3VR1qjiLb
	HEhqyYK+A73B4w3fk/ykiqGc+h78Rq0kW5qdm5ZoZ4yozk2WfbeKh2W3erWWMAdJqRst/fE67ww
	+Ty6izqNIkLDn511bVu0hOBMTVlZNJYF4Bih5Luj6L8fmVAxxrykSjLKZJt04taGR8V7U
X-Gm-Gg: AZFdTZdCNGXohMjTC68cqHpgMcXPMmNeHubp8ps7fQ3oNb4YzoEqWnq5jkYxlegfXof
	ZGiTQEqwXR8pJI95qcDE2L2Ys7NYXbaYO3/nuGW2UH1TitcTqTHmPlvixzx9RJrTI0htXodaJ9A
	x0EP5FgILS4saqA4CPrLWYaWi9V11+erxMq9tHdrsCndG5xartBLrzWO0h9shp8kONLTY0qtIcY
	Mrkb758+pBFA8DpaZzSHGSDk8T0mqNxzVwjshVvQ/KqDwGkVWrHDn9MPT8xw6TDHRXxYHgNRoAq
	G/NWyc4AHU1AFZrsXS16gsihp5pH2AOyqw7MsC8BuMOvnzSUqQo80z45hdx6sRogygheObFkket
	V92kXaXGj+VGm7fSYjdTgRwA94nAjKkgu85lQK8peDkaG5M50oINhbZXhg3oqYlWs
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id af79cd13be357-949ba9b7e59mr5972244585a.24.1796073829615;
        Mon, 30 Nov 2026 13:23:49 -0800 (PST)
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id af79cd13be357-949ba9b7e59mr5972238985a.24.1796073829137;
        Mon, 30 Nov 2026 13:23:49 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:48 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v3 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback
Date: Mon, 30 Nov 2026 21:22:56 +0000
Message-ID: <20261130212258.7376-23-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0de966 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Iq1yyRatR_DTk_j4oukA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX2KaOtze9ygf9
 uW26bdqGGq/cC7NAq7Y9ors1hdOSrRq70NEnt2gxiXX8oP92snSSBJ61MJzAGrL3lcNQdkFRK2H
 FQaf0zXP67KYQt3RZ6lN78Uvk86FG8c=
X-Proofpoint-GUID: e1E8Ja6a113q3YnqvE6c6xR6o6s2FlAh
X-Proofpoint-ORIG-GUID: e1E8Ja6a113q3YnqvE6c6xR6o6s2FlAh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXyekaQhAFP7pk
 wimUwq+k+fe6vhv4Is54mXQXY/0Y0hol+RP8xI6WGW7KbhY583iR3M7BCaV+Al4OogZ3CpIhgUZ
 4orK9jje6rxgi1C1dJIx5w5H2WqXJ28likYXCEQxVT8wsupVXs1c9v1UVWAMRmI86W5acP51gWS
 SejO1emtjwCp2P7H67gjz40dkIeoxnEsJrJd80RJaaA4ZLA1ExiAZm+jv6rHttbq2sxtGWOVtlm
 ZMm78N6D03HiHWc5aMJTkbqzYBG/fwwJ8A84Du2QyOAfM3GRNw2AQSjSoyX8a5kaTE1GqQvUPiR
 lFimLghyQ4dTfbncmQVLiaV1cbPA4aSJS1lmz9r3Y0lG95emndU9+O6ow8hyMEorrZlMwmkNBEU
 8U07nklhhFJQPHYVy2mwuSU8X09WlfWK4RH+QJN7WQMqcc5cadMiziCugyzfT6udQeLDcFyflZ4
 3fiLW6Go96Kt+prHMRA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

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
index cdc24b273877..8da2d51127c8 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -255,10 +255,16 @@ cpu {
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
@@ -810,7 +816,7 @@ left_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferLeft";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
@@ -822,7 +828,7 @@ left_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterLeft";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
@@ -838,7 +844,7 @@ right_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferRight";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
@@ -850,7 +856,7 @@ right_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterRight";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
-- 
2.53.0

