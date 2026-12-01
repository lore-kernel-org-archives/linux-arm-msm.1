Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129324;
	b=sgiO3CJ2Dk3HxFLz/aOqmfe5ixo11MJ/tRM+VxmE2WcX0mET5WV56x9PqEaUHpNz/zQB
	 9q8zyDqMPETORyOaaNmWhlWyJwUxzv/uzkimRFN1/PoZFey2a4LQ3yCZupt5/IUrq4c7w
	 dZP1RlKzB6SUGh7uiZnSa1KPBMkFb/sVugDY9ZTqIpdIrWNbp7q3Q3PfRwpQAg9V99f2p
	 rg9otyZMFfVwEmA3F58o9wW7uVW9K5yvprj8q3LdTLe5LV5AdCVaC2TMg5dc94JsSO/6D
	 Vn3jxCdMcGhNJXkuNGspBifYDLauqxYko4EFCmc+DVPcZ0XjScCzgIc7LOob9utnVvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129324;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+d8c0i3hNU5mKTZP7Y//KNrPmV7Pw5Q18mW2WOEBugY=;
	b=0gQ+Cq7AhHphTgivpp2lvzaRw7zpY7kqBjzaqEgy3Y5AqwBH8uKCInMUXvoC7OnI/PjK
	 +iDp0SMPQF6txaIq2+BXLa8G1iMZbdC5i6yAscBacQ5XqeRE4WrAR60Zp8rm3l44dyi6l
	 tDHWWzSptW2Z76oslFgxHnD0MvyjtYbEkkulte1HGcBEMdGgRk1LjxD2TcbFZGcJ5N5Nl
	 RvzfpMXGZfeOSAl6ADENVl71ZGb9eNUE4UScK88Ks7pri1gxlEQQniBZNaxo233TYqm9p
	 HjhqfqscrJzkRhwv1RIoffC3lMj208CTAHH9cDdK++Qgjd0gLmXfDowVvCD2dVZ/17w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwZ09V6l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PgZ8fpQk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C295660A2630
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C295660A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwZ09V6l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PgZ8fpQk
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQOeW2313318
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:48:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+d8c0i3hNU5
	mKTZP7Y//KNrPmV7Pw5Q18mW2WOEBugY=; b=iwZ09V6lj5wuiOOIQ54sygbANgi
	Ez3l6dW3jJboCbQtdzOEulKTHImxQuS1XwqAA0vhWMAtJS6X3xP8Q4ooiwA0kfI+
	4M6dbVtueBecd6GQd34C4rtiGvS98DkD2i/dl6uR/XBY6xz3GWLh0EUDdf+QyHxf
	wt1PQYjqAAoDZX4LY7T2p176sJKhdJtaguKrObLSkkDVOyDnWUDuA1/JwTIsRCpU
	HKEdCwGNEhOeQw+7jFmCwmkmbKEBbYGq9AipbNGq24sp6hsnydtqvX/Mlk5SmXhs
	6VMcSntbecwww+TKcmuna3gM/1xKylG5wFA4rLo8H6PL6mC0Dsp3goj5Jzw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62ca3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:48:43 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94961ed97d6so1929330785a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129322; x=1796734122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+d8c0i3hNU5mKTZP7Y//KNrPmV7Pw5Q18mW2WOEBugY=;
        b=PgZ8fpQkpcXAtbuRwKxE0R0GVvELDMmHmyGGwjeoxWvNiO1JSBJT6LRWSJDyLgeHev
         SW0sGAIEDjP4zmbZ3BFg35+zPTl0fo4FlMfTfMwbp1UcTxk4m7B4Jwr5XwyWppow8CRS
         Bd3wYhgutJ57Im+RvnkZu0qerF+WyLwgriet8lpjS3DmwuIA7l+D5WaPYRZC8OjHio3O
         XlhI2HifhnxySvZSphooqtn+AlzPek1AWKN+USvuhdlMlWaYkhel1ELiyt7USrrNYqZv
         ErV4x5cgEELyGcaXQbR3pZulPBJyzhQBfl0m6A1c12TVFXWnU08zLXkzeRlS547V9eHd
         ZSYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129322; x=1796734122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+d8c0i3hNU5mKTZP7Y//KNrPmV7Pw5Q18mW2WOEBugY=;
        b=qI1wVv5vaMZdBC3s7z0sx1qyd5utCxolPoUtxDIbXhdoHH88k8+o7L2zuesHXfNnYB
         qONVhr+VuN+BwiXbOqoVx31HXy7mmGrtlRwYuN1pa8tm7n+nlWEPYyMSzwGkHO5bKYcg
         G/XhFT/aBJzhhc3bitVHWHi2jLx/9U3EtsAuQx8cO3+4UkcZStdha0nnz+EmRWkXdZms
         n4lBNBE3x65z6m2/FEac/H3NG6BJRC8E2a2YR23proqWy9n8AsFZz26qp75CJdZ1bsnJ
         XV++Vy2eHXxIQsP9BtJjnBExaCq+rAdt7YfVQ1SoXRQv8Vbb3GG1f0Pvx6P6D7pvqMbg
         a/uA==
X-Forwarded-Encrypted: i=1; AL+hErEolscBTua+Ev0qkYezmAQdic3LVicSNfFhKVXB3KuH2Xk5rPAL0k3vxK52+iarw/wHC4HTJEcdv8V2mXe7@vger.kernel.org
X-Gm-Message-State: APuU4Z+Q/Yh0PXGE4rC3cSx20Ja/KWGMVAmxXAGHxB9ewht7Vbm3Zkx5
	lSuFnaYiXXCjpCf8/XNbyU1PgEL79VOk5jo0Xr10Hcsz/zADHdzUtolbXHspwsJOXZ4isOGjWQl
	hMeVPSjRvBn8mbwY40+vp1y9eNQfwANHnbJG8A5ereu7iGmJRB9yK74kZVoi+dew/XBzh
X-Gm-Gg: AZFdTZcTwHQprbwUZ1Md7axLIf2dk7BTO+lFwysAp9PhtCHqwp8I7R+Fpgv/d3EwiiL
	LMerc4E7eiQAbpc0DYzJkNkZCUQpgJTHjbQ0DySDEXkxgFq5jTu7nB7Oi6GjVMZjVy8qnxqTD2M
	VdP6aN2gMoTsnCVDdtAaHxvmHwhNGImx05LqXY3HfuQmdlSpz5vxeZjD8wBK2wMrFx0eq1sYc0K
	sVPhffle4/BpbTTI2gDN4p3UBI4Bin4LwLxnt/ti+JHzbC4/bk3elmpkADZW8mst0UzjGriMZ06
	vLdyhLlXPFbjZCuqTBKK+xmzgBY0dsUNv/5ymTuEHoYeYm2bFETntvlO6qJIm2OSSdiqjBOrTL/
	NBbJJnHfIUUf+i4jxUqdaYrvocyFaZLb8iO3W5YdyVEiJaP6UYi+J7yx1mt0vZPCO
X-Received: by 2002:a05:620a:2792:b0:93e:64ac:5dfd with SMTP id af79cd13be357-949b3402246mr6409563185a.3.1796129322127;
        Tue, 01 Dec 2026 04:48:42 -0800 (PST)
X-Received: by 2002:a05:620a:2792:b0:93e:64ac:5dfd with SMTP id af79cd13be357-949b3402246mr6409560485a.3.1796129321712;
        Tue, 01 Dec 2026 04:48:41 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:40 -0800 (PST)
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
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v4 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback
Date: Tue,  1 Dec 2026 12:47:53 +0000
Message-ID: <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX30LqTVtfazGr
 eUY9v/gFQrjpiw4yH0ygpDlBT6jltdURwiCDPkg1I9TIdxfaQ5oytuweRdFq4zgvVJCgw3JNOYu
 /pSynt5BpOsRBRY/MzPM0w4LaIFGTVI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX4Nm5BW0rO7rR
 1W8b4u5Iym6WOo7xo/Pcvfcun+av0VdFaTJdcE2USAVDVXt3FojEPpbNIRqtO9X5x0sI/7X4uZC
 mnTGxDDOv4ebJMR3xC92ww83OQ0L2CiLzAe5vfrmEX+uDf5KSvaad4u8a59Iz5WRzODaY1KwU60
 /BjPh2pIkpEx4QPCFj84BbkNhlC3aq1EWryhw/pzwhYwfbkH+CHTQVYpYDCELKKXqBZzO8/PyWN
 zucqq9XiZFLXcDAjcRSl+EISnxhAHCc6XR9LHHAT8kzSXqoVHb1TgzDZMvIQcvhdFhBHE7sGlv2
 zLoybJ31XjuPt9I3omprJoaAUzAwZwo7HBJ/gUeq89k3n5j+DerJ57eTiF3gt5ei+Px0fjH04t1
 w3Y32i11ltsgLMDajI83dPa464nCdDyIqV0/shPptfyI/wB7LWcicymrGwJJ/xVSjziujM+Kt2x
 w/gE2t+R2DGqq5q7HTw==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ec22b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=07M9w8tHMIt6-5hUJIIA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: UKDxETD_0S6z07IMzxHKTci-K9EBq8gQ
X-Proofpoint-GUID: UKDxETD_0S6z07IMzxHKTci-K9EBq8gQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAI to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The VI sense master ports (10 and 11) are picked up from the VISENSE
slot of the per-speaker qcom,port-mapping, which differs from the
mahua-t14s Gen 7 layout (12/13).

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
index 93c7e3a02041..c5fb20ef9f1c 100644
--- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
@@ -477,8 +477,20 @@ cpu {
 				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
 			};
 
+			/*
+			 * WSA SPKR playback-side codec DAIs plus the WSA
+			 * speaker-protection VI capture-side DAIs. One MM1
+			 * playback open brings up both chains via the
+			 * machine driver's multi_direction_codecs flag;
+			 * the SP<->SP_VI control link in the tplg handles
+			 * the DSP-side pairing.
+			 */
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>, <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 10>, <&swr0 11>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -1340,7 +1352,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
@@ -1352,7 +1364,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
-- 
2.53.0

