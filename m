Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383919;
	b=PrTEBKnsNup7h8gB3z0Bkk6sh99KBndPF90LH2B6WEyP0toLWB4Zg4T5gtXafzApTOjO
	 bthO3JJlBd0cG88b0qaegbIrYB5TwC80phd++DHOmI+n8jwdmtyEI+kOGi3/+yIHGyO8I
	 HIEMjtK8kzC8EOPLfZfaqs6SHn6CTL/KwWQ2G29+S6Ow03WcFlLijH3huERI3LpnTdYoN
	 s8iHpTR1rCGa6GQgSdON5u+hIlQRDNr6Pw8qmuBaN4lGvGXy4nJjeN19AanUjHA2TCc7+
	 EqFA7SJ6XNJQBbotSiyAd7t9LC9U4dmJ9N0hpfTcv0QLZg1jfOa6jGzkfTbQe7O7oIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383919;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
	b=z4RtZSBo40mSMZuu0xeys2J4g9p+JXLQjFJ4anrUBHt02EV3SYX2+obDOrYraS90SRbM
	 NKfEQ9Gu7ZFPujlHX3JPmz2ofFUtwrsObqIIrzlHX9cyKINC8oTwovZozhioJkgXccDvc
	 9GWnHMuwEqgfjngylog7ZIoczuDQjJj6LPH3RcfTkK9dTus6plxaZgN8tFpccTeejKFpO
	 9UD7ivo0QT++YnCoUvCw10GDXGnzT4C6y6VL0bhjkLg9VJ0k0YeqY3HF6i2hZpPHCRqrc
	 7XwOm8n3B6txdk0aXv+4Y3E5Q5llo+Yi0pWcG9eVZRL0yYUuWoawJs43kV1L7toV/AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oh3oM7KH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fjmyr5NN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6970F606BF1E
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 11:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6970F606BF1E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oh3oM7KH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fjmyr5NN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIsVA2325453
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 11:31:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jGkkTM3LLt/
	pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=; b=oh3oM7KHSflWmy4EXqoPaNLcXtS
	/Km9XnooQcsX1ZaDPHX0LBmD9Ibcy+dLQGXYHS6eaDquvZdJZ+qWodyaVGuYXUoh
	gMerCSGOztgSJFgo9ljONYMMsxW8yqUlGn9eA6A9O6XUtFm+SVIrQ3TURGYo7ieO
	CQzsoTdfdYPwRyd8IN/D3VILkRv6semY4GbEWUxe5unIer55lvbtDzZ2udCf3m86
	YlO0AWNEBxZcuWRawCWrnVMEUNm2ZbE1OxiuMrr1H+IeLIvSAGGM4K3DWmHdOWhl
	2sAA1JILk/0M/0yvWnJn4VXeLzys7L0O4ymIfRdfUV1/5eAkRCCUpRjxVug==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8nh463-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 11:31:58 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2c0e6653so133021185a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 03:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383918; x=1796988718; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=fjmyr5NNR/fDxSJ2pNtf/ZWP8k/9heNmDuFjqex/afJH6tyQOpthWGHWGFCdK2kLMC
         Sw5Nu2Bc4SKY6E3s1e61ErZUiCS/bw8eL7E/NkoGTcxtraSaJsu51CmZ1PU2MN7gfJ10
         Bn46ZVaNh5wpa4RtibxVAfGlCQb2lxxbrCWfkARKZ0WkrZ2ZcJVigDUJ9ABIJVuGdNAc
         yS0sv3IxpI/H+btQax4y7hkQ1+glOlR49bZKSh5rgaOtVGhYcgpUb0REz377juhz0yBK
         4A2wWobM22Ylxb/uYaghy7L0BvSEULQP6pIWbrHTwdvdRgWZu+34cBOoW76feHYOhc8C
         92zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383918; x=1796988718;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=PyQULFtkKMnXkx1f/okw26U5SDUaQ7ckl+b4gm5ZhqjUuqCthiTCaJdL/TQI+fmMJN
         aPhFi+t3w+gfoOZfAgZR7Wdc3jPD3m9ntFrWvYw9IuIlJlcmWCqP4+ilY9i9VrT18YD9
         U+g9PwJjREsjoFEzIUnORh66dZeiF402UGrPfdTnIlfC4YS7tfR7CvRjOpAHbmmUaQtE
         /fa0BfmthM6vbZwE3l3Utds7ewXgipNeP+8/iHguF4lI+rQ6BULw1iNBKglP63jxTKe8
         Z8+zQqBEd+s9XXEawjsWfeuWNCJ7uoY8TMEf/GwY3wtJAY4e9WfQlUAxYltsFcg7XawA
         gr/w==
X-Forwarded-Encrypted: i=1; AL+hErGWgyE+GsWR5vfCWMFnD7NeMrPQofXIBe2k5nVCnCj5FW41GHGuLEFmY88SY3Y7dI0rPLv8iDHVlLlPi83V@vger.kernel.org
X-Gm-Message-State: APuU4Z/6TZlidE7mXybMrwepBfMPDvc0mrEZx4szIyXrYXCu8zHd3Rxc
	R8YZGo+30PMfiRBichiDy88lL5+xefw6H798IPurbDE6nEIPE8jKrDj9s3H0LMVLItjNiUNWNQw
	Dvk1lzpI6aQCQE0bpUK75f09F15B1c8LN6J/RlTuoVQWVD4/2vhmnCi/VgV8ZR4zTKmZE
X-Gm-Gg: AZFdTZdB5Q8Osl5x+s9mLoKhtSYBv3r1SQqrXesvg5KetB2fRK9wBsbX8Vp5rfXiSmd
	XJ10a6QfXw8Rqw7R+dux+XAEBSJTw2KZFontrUoqwexKQZMRXTKrTSnW9NWBQwb7PJXDN3w5Y97
	X/0t9Ut+d2e6NhsNqdhQhV/AY5TQJwXc4Cmbx/8k4+9Ml8FKnkFuf5jXYMrZoW5a1dAygvsytJP
	I31pj0NHG9zURMrdm4cyDGyCzzVkNiwon+b1hA5d1zxmbnYkIpEfGLT/Rvt9fWriwJNrpcsG9ln
	Jxw03iRVGJx1hPSAYmLXxjyM7T0uRf93d2Hx0gP9WIu4gzGNlu+kxMQonSGqZrnGtUoa9iTIsmb
	5B9KmwkfDzi5C0WXpnGX4ALhOqkji7ihDKdBy45TM3PGBbsM2tUuZXuoOuVzFvKeL
X-Received: by 2002:a05:620a:46a9:b0:949:72c3:def2 with SMTP id af79cd13be357-94a82e19051mr255098985a.69.1796383917682;
        Fri, 04 Dec 2026 03:31:57 -0800 (PST)
X-Received: by 2002:a05:620a:46a9:b0:949:72c3:def2 with SMTP id af79cd13be357-94a82e19051mr255091985a.69.1796383916964;
        Fri, 04 Dec 2026 03:31:56 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:56 -0800 (PST)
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
Subject: [PATCH v5 23/24] arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
Date: Fri,  4 Dec 2026 11:30:59 +0000
Message-ID: <20261204113101.1141644-24-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: cd_j2Oi5eysLyq1QlxZBmvJZm7B20zdx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX7IG+ExNc3j+6
 JHGs/0/U0uXDPxwnBMtoO1oLWypmS+lt41dqNlBUNtpdkE4HktPesfhITfamFNN+Vk0sMEyy0Ys
 v3XcgQmf82nFCd6FFJat14o7ML3rY5E=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12a4ae cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=PlqI54VOmiubEWYg86QA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXw63iIeaWt26m
 82CMaCvrYvBJitsyUfeyXc0r1Z3BFe5UuCfvDHFNmqLon3pDeAJcKkegjP94ulwAjBTP6h7jcGN
 RkkTKdqX30keRIRlbil827/Yazl7yM42NgUcsTu18EJPXCxKayg1GBQbpdGgrlljK7YQHXHlH7R
 Aimccp+aZFPkTuInF1kaN7OIwQ9zSrppdF2UDUmjEtdOgDWX7hbUzmhPqE1eH0C5K1lS1bLuk+i
 Wr+bri1EAev08QdfOgbLNrrlx/A/XT6wvTcRRN0bLjCiSPfdHRmBdEIEivO6I/CNKNjF/zzUvNO
 Ptn+BH7bZPOtj7GRrgIy9oqLyYe6OUGbRHolzJT/7BvxSJ+gdqL7DlwEHnSO0jauRd9ptLGVLWo
 BaQzvfCai6jLMjTpExjqZm7zXBGqeKnzKtYHz8OtF1ig8g2EijP4DcLnumAVNikc8iSet1RZnru
 sFUcwKtyhW2fv2qxtqw==
X-Proofpoint-GUID: cd_j2Oi5eysLyq1QlxZBmvJZm7B20zdx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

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

