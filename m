Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383920;
	b=3f1HwAjgHkhdTZq9OhCxkSXnAoQ5Qt0OeADuS5OeMmbQe/V2GttCTyqrVm5eNIXhDwiJ
	 Sg5qeYJbajNt58FZP+7WoBvfG9rnn0pOeKaoaD3JaJDXKVAAMtXtWFg6aC4pkdMB/xDpt
	 VT7Axte52G+6hxN2TIIJ4dz3TM65XXIf8O6fMDZGPh9jKMJvECbKofd525Ye8VO7+sz4j
	 S/yVcCLTtR0/45MLo6rhnsmDFCfccq1iuiR/LYaX2QjlC95iWzcZRfCQ36ojRUdQHUHIp
	 VKscm29orT0GFl4j89MwBsAN8OJOtRUJYkSiHhdhdm/OPQhZZ7hg/WV/JBcGnrHyRXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383920;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
	b=JxXY/bpWgo/mEzQ/JDi158KEvQh90FOr+qn2WMtvCmR7PmCuoXfYETzGingQHg9G3sdU
	 KAW4QmTgQVQ0B0l5ggTzfQQwPB8wy6Un71TTNfKVbbBOoCDGEWZAHwULTq+0Y9rElGA0O
	 AiRusqRLff8DI7da1NQHazvJJiYj/lfmXkvzlo37B50aOGm++uS/upUK1IPqnOtuOxGfV
	 lv5rsBdM1BRQ5bSyey18mharsZoUu3uZRDGN4/kLZPFZ0DBVUU+DrRGIih/w0FeWvxhi3
	 Z/RHrA+PFE4VnR58BHS/SP6k6OjSXWxlfNdteOIYy3AU4P1Ge5OOO/ZYPTvNO8krvLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKvW9Fif;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atmgi4Ke;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE0D606BF3D
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 11:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BE0D606BF3D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKvW9Fif;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atmgi4Ke
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIFE13692232
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 11:32:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JuorYAq5Coo
	e7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=; b=jKvW9Fif6L7wKG2WCeIz0KEiB+8
	CyMyfur+UNbmBGnqvjRhlozp9F7d1gVxn3UrRG9Tnk9ASilSFKO0k6e1jEqkc07H
	JH61xQp2h8VQSQEmbzjZPwo5M85tA/MoqGgBUrPu9MOvLVWeVlO5H5Go2rc1GNco
	mfjEVJjC85xw54lq3kQQo9NTIDnT4Qntw/GzPR3rkJtaWBHpysK5AFLMwdAcfwq7
	lEr6tkxK+leJ2ECV7Qa+7QFUNozNlnGkSzeRB6LRbd1f/4JBhrLSkTJ8LZsiZcqy
	vk/mK3/Zf1TBQnHr4f7IJ9FvB3dUjep5HyWRwkD67Cxbu3sIG4C4SvreEIA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qs3ne-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 11:31:59 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-990835cec5aso560639241.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 03:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383919; x=1796988719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=atmgi4Ke2a0MZznunRIljgev2xbxrmKsUj5lmyinST+fWDIGWlQEBH/+4P1FRRhiVM
         p5BldeBRjKuIjPTXSoFTsaRgIq/fXkY/NneWpzyAzI0wZLPnRCJUCBAyLiUYV3JNlf8f
         4tUPGi1HFNAIyGXXcAssV8dr1l6HsUx5UnbICAzXqSWjmn9IAYmAuSWKtIJkPpg3QKZj
         Y+FW03D/FPYwnTbnpe+cVHC4f/jixugBfQUtZ1vUMASf1KqpC8g/mnIwYGFLnH8y0Cbb
         MIDjbkiIQa7S6FZSMhk9AYkimmDzW9nq81JLXl00v3PO3U3BXjcDDIhqU0ZOjSaV4acP
         BLmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383919; x=1796988719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=PbU2w/AxiMw3UdUlzCGpG0qqZPCNFX53/NQtp6tXBYmm8PqKybHcuX1v0hDrHAbpVP
         ojPfoB789GWyAbOmWi4j/crST4Sgkng+cAgL9Jsv0jA1SKzXozAzSgNA2CsE5xHRk6P4
         zckl78stpG9ICuozy2gMgmHq4HWUKM9zAseWZsSaBDabOk+HTDH5H9qahafz7jX3lI98
         bgiUUaz7/DBiDoCxv2FaAQ8lhis3JL3IwrDU6Q0OWOwKplD51ZkapTih7L0If9lW94Zz
         jXtRbxl7Ed9I7bcILzPL5czR4WtoWJ0Lv1oV0Mtt6QNBt8TfRrLrvwu1SuUvDs4OIXMO
         EpeQ==
X-Forwarded-Encrypted: i=1; AL+hErE0qka/l2tLcuXAdWguST0sfy+XPLKRZKbSBSCsudNvuL73/DhlrEWjVonopMzAPPxTEyFKRjq5uBqaVo4R@vger.kernel.org
X-Gm-Message-State: APuU4Z8LiaYcULqLOSOQz2wqXZbb8lV5EXPbaJ8S2sUc0goAgwTL2sgg
	xguTAWQN3/89X308Y42gMLTjOfQGUT7EomTCerpqdn3HLiY5p5hBh6yKUlb3byDqAvhm2szzMOE
	mULgmnJFFMWe7zNhdS1r7aU7BMMq4ulW0BQftV66BWKllitmpe1SpMCoID5eKRH7jrsN+
X-Gm-Gg: AZFdTZeAg+YE8IPSGvYRm5U1qF6ud61mZfHnX/qZ/L4ECh2ettqKjkq0WTKhqBXLzsz
	1vsYTZNp4emuocwrr/aQoDX1+m9kL2EKLJytiv+dEaeayNVAirDg9MWNfi+TfQRgF6RqQ3j/KmN
	ypf0oT0OKY6+BENbVXoaGzykvSXpH94d5KDfXFjjZ8+hoOMPoBfguSNd8bWbC8qU3c0Y9rc7MGm
	GQ2DHRNHlOEkUohELfUJjA/Z2EKeXN8qIArfyjU4emQuKZZHLUniEGsN51fDUyj35DFBAi156pd
	HR2HlFSOg9zJlEr9eu7CRn7Z5XHNzYr1tsYXRXGFwF7t5qEcTh2LQyrZze9aJHQ02YqbPIc8Ex1
	F6DFHw0qoCdN+YoSNMLE0TgZdFXeHKugcmpNY2kZgp8+Ie0HknENuq0E4i5EWXhM9
X-Received: by 2002:a67:e118:0:b0:7bf:8ec:4996 with SMTP id ada2fe7eead31-7dad6a16297mr2704319137.20.1796383918932;
        Fri, 04 Dec 2026 03:31:58 -0800 (PST)
X-Received: by 2002:a67:e118:0:b0:7bf:8ec:4996 with SMTP id ada2fe7eead31-7dad6a16297mr2704297137.20.1796383918460;
        Fri, 04 Dec 2026 03:31:58 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:57 -0800 (PST)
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
Subject: [PATCH v5 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback
Date: Fri,  4 Dec 2026 11:31:00 +0000
Message-ID: <20261204113101.1141644-25-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Ne9zRGD4 c=1 sm=1 tr=0 ts=6b12a4af cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=1BEd9In6Z6Z53C4sQqAA:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXwLW4bAZZM71I
 0fenh9OEiLDbKpQWW4J572WgsalkokEjFAzC2Wmk1eAz8sWTyfgT7qKud4jpSBVCol/7Na1+4Rm
 tpXD+4SEB2Yas8mEC4hntP+KAW4oRi1jwBkH31QCInFyU1gje6KkKE/1Kdze89CkBAnL5w9SdH9
 cqJarvYwLdK2Tdz1i39Jr+wAHV799RgYNPG6A2HaglnSlrW9Rs+EUrWOS1xqCVmHY8JhME8VTrM
 ukLOsfRc743DQ7SUPsxs24O8mSxQcNEdKLZmItbRwa4uTb8ninFa/6fSfsQ2NuHWooJZKaVCqIF
 AYHbiWNQFDNQevOHnqynUFhmwoxo2UvsUH47W+S0V+i7cuLD5JDOxftiyuLS3XgttNltBy2QtiJ
 IG1vlQvxoqR4otdCNi4WTu6AjCe3LGJGfKjXWsFi6eOf58oxi5ZbcuhrceIifTyVS1J9j4PfJRS
 IdMWpbitk6MzYzEzkIw==
X-Proofpoint-ORIG-GUID: DugZJeAKwQDPAICkUC-_uMl6W5vPGyfY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX7h+WU++uEc+S
 yldUWGUOPp5CuKQFP+6zmPlW3FAP5Z5M5I0p1N0BzK66TEmAQPlVqATAheGq++G4UTC8egIMko/
 WJNxj3LlWPIj0m5TjOReYtFxE0yPZQg=
X-Proofpoint-GUID: DugZJeAKwQDPAICkUC-_uMl6W5vPGyfY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 phishscore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 malwarescore=0 clxscore=1015 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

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
 .../boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi   | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
index 93c7e3a02041..2242bbe59d94 100644
--- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
@@ -478,7 +478,11 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>, <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 10>, <&swr0 11>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -1340,7 +1344,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
@@ -1352,7 +1356,7 @@ right_spkr: speaker@0,1 {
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

