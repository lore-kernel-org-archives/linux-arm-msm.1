Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129323;
	b=j/qEQPALQ+EzImm7c91Xe5VRNPHtQALOG6grYBuSbgPluuLxElUjssFLLyT/YJHMXAKR
	 9rlRX2KM3VAhx/x2qnr7i7gvQPsuEpeRpf1R4bNZOrxV7jKt6yRc20cifzekBMxz5+iZ/
	 gjSnHCcx5plh0aMQm+uqAU7vNFFOWDqMpGbCyGBS0E8ZFI5MGgTHa89y4BAoDCJcRXDzq
	 ot2VdHK+H0qqOZPuWuLh2ZkGQto16hlofLUmvvixFJeBfnv4IYZIIzdtx0B9BeKVCwfAE
	 JOrjPAUVP3BeNyQ7d2M+d3wmuuy9RfhMId5B9ZiyzCaRl8QrAhbq9k9k5TQdmZhJluA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129323;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
	b=psP8bz5G81a5tcdcPhD5tR6RjICKmVUPZ3aSW4y/xifH6JFeulLEDDwX+2kfigwEHdFy
	 0pAkODNk6W2JUcQgxvHJ/fcH+fX/5fJQOjousmU2ok4NB/J4sbs97EaVFaARxt6R+BMiU
	 r76UOhVcMOvogr491QI+zyXW2PIMokl0whxHjsPFLmaVQJODWfBRFR/EluBb5XfMrAmRH
	 ofFseI3dy5WYzhGdPpmZhqoAsVEaFwfod1mw7cHbjmiHkVccsVLugRsRtUJXuHdtqPCGv
	 TPagI1DIJeaoicHKOQ3qwl/XsDhazmGpXWoWp982XO4ezzQHOch2NJE/BuuyS3M44Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH9vwGEv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dBO92zwV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B84606AFEF
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74B84606AFEF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH9vwGEv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dBO92zwV
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQUNB2313635
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:48:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jGkkTM3LLt/
	pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=; b=DH9vwGEvTgxxOFlNt2YsftAdRxY
	XKFtzfadFjUish9CDTo9ihjzpKO8fSu0LHPAaSpMdm2yl4AmwZF8PR5LGKJ3iY4o
	7bsGq4ip1KCnMR3n1ONLfSogPXX6KbPTFOO7n3gSAyHi2+u2ssyFagUrG4BHu5LH
	LO0RqLwskufoSCjbifDIDSARCo2Zdaq+WrU38biZdYih8iH0FYD4KvOqc3xYRAqs
	8G8QCXQwMUYimoQ/FTh8ntyjRDIz+sMYvqTXyvSQr5A+YKlzh+n2CB406kqawa2n
	T2oM93uunQQlEVR4Bqe+JNOt8ijJKKPDoX5FBwwz9dwY7V5jX+IBiBehklg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62c9v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:48:41 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9210bbc04abso221393596d6.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129321; x=1796734121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=dBO92zwV/Ja8w7hp+veiEFDUzqdTGB5adtF1fosaYtO21J+VLt3KdX2X5ow5yomM+w
         qu71/yZsewjoHMuDIqeXF1+nific/NYsDHP3CLRIMFZys78uaFn1ydd1TO4OYy7GEPmI
         +Kqsj0Y/TU1Gxo+qshbJH66td2jmXazYup6llyzuGY6gTwIX0jDIQT3DS1b1RzLIWaa6
         7H+mmFwA+5vGntGcYBbsTz3J8OQUBs6b3FRCbLCiBiW5Z05cqmePDPmDPHTOq2IkDDzQ
         Lat5eEgoEbiHF1Y0VDyDtuGnwjB0aueq0kcuf983+MTMlG4L4x7eyHiYjH64doKHTiN/
         NP8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129321; x=1796734121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=c/JlVCiQcmAAtv7B7LNVCTExL6GQOk4uy5+WECL/uakjZAF36UkBa7atOvLWHiXVM8
         ILKfa9KCmSySCeVEPO60/cTuaZrdemMhdirlFLIiocAqvNues3UZKlJWe3bUKxskUFI3
         Ac6t7KGqjlNe0sMzL6zq3rCTopUnzqFIq7EsMosGS6rurd80M+98kkTs2+jx5Polbzk3
         lutaDmh+fio0gCDXEh7acDiV5ANK4u3AknCruCbABCLxW0PQrliBYAbcFE8t4r38p2KI
         1NlWiKOxC4nXfkVNRyZohNI3+tOQWFsoZ1gt3s27RDZD/NAj9FWgGbfnBpUsvKoDCVEw
         jl+A==
X-Forwarded-Encrypted: i=1; AL+hErGbOzSgL6OQ0UWum0OIcUfsfKH9UvBKhL1AomUUM1P2Wv2aeYyXarAf8Ki87IBgaddUc2qP/mVOq5OpDEmq@vger.kernel.org
X-Gm-Message-State: APuU4Z/njn7gfkiOeYskoRVPGyZjxyT1fdHVdEqP4MEpV/6Cn9Sfe01a
	OiGXaCSuOtul34Eh7e1CGnB2bUdUOfqK426RlnLPaZk0DUzsUDKxbI8WfN5bV+kbcmDQcbQLYpd
	alz47MznOEolEwyMFKPIAKYPcS0dgaQNHrlgJgwY1GEP64hsuEwr2CoxJuFt7qL4b41ER
X-Gm-Gg: AZFdTZctpiYhg70lmRM//gs3SSsGQAHZfd2wLf2O4ppUxRK+SG+07qK3F0HJ1hV6o5Q
	d96m03gyWGlbys2ZeDcpu3Ju/wb93qm3GYq59CeDh5jrEiRut4YbsTbCsniWYM+9XRCMXP9NQDg
	QdEAxSveQE50JO5UjKQMcSjFAXboFYSZcfx0bNk6GecdzsshZnz9gpWGU0UaAGAP2fhDJMD1szv
	l4EQZrwY3k2D+utOvrpqUzcfaP2Ai69AI3AYsriWSGGodrDbEwxKklF0uQW7C1Ot9KAUnBEolKP
	Alf64s5slnfwFoUPtr2CDDKWAuesNedJRg2KP0upixTIjbzcTVlKtLMK22PHaLiEjjgfLaHONBU
	b9TLYOINVAphuzHSjWV38cEPtP983+bn70IMn6aVz2KH8P7/BXvTuU+z+xVN+m/yx
X-Received: by 2002:a05:620a:480e:b0:949:816f:cff3 with SMTP id af79cd13be357-949ba82355dmr6917196985a.5.1796129320651;
        Tue, 01 Dec 2026 04:48:40 -0800 (PST)
X-Received: by 2002:a05:620a:480e:b0:949:816f:cff3 with SMTP id af79cd13be357-949ba82355dmr6917192985a.5.1796129320178;
        Tue, 01 Dec 2026 04:48:40 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:39 -0800 (PST)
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
Subject: [PATCH v4 23/24] arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
Date: Tue,  1 Dec 2026 12:47:52 +0000
Message-ID: <20261201124753.196748-24-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX8MoswWx+5Jq/
 BkxBGiM4qErXO8lsP37fY1GGIwVwrsH2JaRMXRaB027jMJgkzosJHctfl96dPKOeBJGq+HRHnJv
 rm23cX/5ZmK6qOrYdvEIuZiQ5ZTG1kI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX3/lF/LeBUs82
 9aSUzcw9KXfbXTWdjQPuHnfiXv3noRnOAcTiBx5Wo4rGQfu+K/ORu+GY5tiEtEZs2gRQCQaLCSX
 kdtTcVAyPH2BJScd9Vpqvz7whX1fswsSeW0Way3zc4JoKFBc3Rj4nnSzoy+FSLCP2GQZLv0GvLi
 K75Lzpj2Sbgkmrce5fOHsstlG+sDfVwg4cB0Vtkl784v4EYewA6l11NUvAmf7zc+yLc2AXsot1+
 OPILbrxFyz60LkJRxCUBlSyCTLtMI2LZFmwrFiqr5mi9KvlzFwvzBWjel1/GcnL8vz+e8g5Se/A
 ce0nukrkpG/4wL+uUUtmwyfPQuDpB7RiEHo3qE1xjGKOCPN43cmnVmRAisaQAPwjQPUZ7Vi1Rlm
 otxvDK+UWHdKC94P8Z1/vD5PRFmCkSCBHRN3GZnuiiwDJLfsXWQjFsFee3FkV3msL6vKRTj59Rr
 J3p9PujglZlvHbPhYLA==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ec229 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=PlqI54VOmiubEWYg86QA:9 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: _Rvhs2CUcTfm1P3wSbgxCRkqZp_BemFl
X-Proofpoint-GUID: _Rvhs2CUcTfm1P3wSbgxCRkqZp_BemFl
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

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on the same WSA Playback link. One
MM1 playback open brings up both chains via the machine driver's
multi_direction_codecs flag; the SP<->SP_VI control link in the
topology handles the DSP-side pairing.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts  | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index 26d6d8285e04..35419545d715 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -269,8 +269,11 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>,
-					    <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -928,7 +931,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -940,7 +943,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
-- 
2.53.0

