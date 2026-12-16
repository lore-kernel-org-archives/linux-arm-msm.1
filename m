Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408261;
	b=ay735RI6KH5lbvpQ73/hwf3VETEDSa0qZkMf4MCoKT/P9ujrwYSLooPg7jXDf0Gs33Hj
	 gj92IaQEbYZuU8VLYwZ5vFlQLroNIS9fp05iiBFBTS+Nkgl3VoToRHhndFQxSDIEs64e5
	 mYYUPIm+Hq5t0Q9qw80bxX26b0fTG3EwCBgK8KcTbz/ku5dtQ43bu1gKsoG3JWmXP0O4W
	 d4IWQqitJF2woacO1KRpk/mlCqgEk2GPExRMhzJtZ6DNVwInc3E5I0CqgkrxVe97jme6n
	 U3TwcZknQPjyqex6h+SHvSfieHUf68n2RZxh17PBwrd6iPYYRmAKvTTOvIP3kOtqHQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
	b=LzOV7vURASEWuUGj+0/e1hudp8fhrXdwPoerzBghL9865uX+QZDWKmZzCZPGGKuqL1Ho
	 8bzbMH8dZe2ht3I25cArQr2UbNgrzMMkXxM+jIELsrg47VKuqzjj2e40cmjaz+DXG7ipp
	 EXAqNkE1FXdxmCVI10/0l5uEBYY7zzizC6hXWJvxW/OtkJ5qt/QrxmWIw93MLK2hhDMGL
	 JQqnNGqz4M/GdihDS2JralYaVCcZFdY9AaghyEMD6Tmf/5kKii1BxVl4qmkl4GBnwrwIx
	 hwSaO7+pbkYAvbg9W9vD1mSvZJ+xB96N63fGfGOWCyzTSFoiRQOks8EiQMcY/JontcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZunjbYJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="boPITin/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ADDF606A6B5
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ADDF606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZunjbYJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=boPITin/
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7cN1c2939482
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JE6OeoeYruh
	y5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=; b=AZunjbYJmbzOxbG82d5XDFG1Nna
	Sb4ezVmmwqZDNnHNMlgKOJgnZSNQg19E+pabBVcqFTA/Y/wb+aryCK0mFsjlboLk
	+khKaiRfx6I5kxkcYiIa3tYTcNxqq0W3jKsHzeC44mJvIA1QI501R08SGm2lRU20
	9+MpG59wk5UttxJK6m7fWLXMRBRD1C/R0osv6gxFpTeaUJ7z3zkP4Oiz0RCA5pV3
	xj+pUHGOOx/JAoYeO/ZA9QdavQ/B8aeIMPrfkLN3fNTLfZbq2uZ4moVFIlPsh2Cz
	xihF3iQcnArz/0+nkq5vSrM4rOccUT2xlGIY/1ONQf3YnBiOX7a4jzR+1UA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f2r13-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:19 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db3623d63cso278752137.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408259; x=1798013059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=boPITin/VB1M2lwNzxT9WhA5zE2rf2DpUUX9rFe8JFbTJH9gdiXu/KvQ8nNHrAJBmy
         DtZ2NKOkzaC5nbO2Wq2xeYM3nYJk8mhmBrKdDdpxw66E7FKSOrKwTyrIVYB5IaW3gDoX
         BQRMWrzC4lLFhcWfCGgqI3VbItt2CPrVtpr95b5a9RUhWHLfxYX8E/O2FA+d/oMiRlt6
         dusU/jDl3cHgrbGdbr8psRleRwg4rEak6ijMU4EqlXLJVcHQ5Fpt+tpcnThBihDxryrs
         eUY9nAAaYmY6UYtmm6t7UFwbOFwWi+6/0gAUrkfLhx/e47bCpGOqPvxGwlNgJVJf6wF9
         /7YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408259; x=1798013059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=YvMfgLzEMSTccHqgN7Wrt9ER3yKKrAjtZ5KrGIXXnw6AVQrFLCRbldXDbYA140yOGY
         wEgMX2/68rFzsxX/q7oiEg1LPX27XLGek0ZKxDVWOIFne91dHyhF0ekQmkedfmgoPtEO
         VYWkNtK9rUZdaqN6t/SmBhjm/Oyxm3ckH+pgicjGN10FbwYjtg4bhIwz+f/KNxBfbfb+
         HqRnsUEdRHcIeu7MHdY6/knT6igxMEHCtr5DfrA7u7wbtzCwGh4H9HracCT6GuT0GkCC
         KT13OKY8qiz8SkME4+6HaMMmMLGiYycGzwq7OJ2BJ7+jaNnspzjlPOoudZJPmT4XkpA6
         VwlQ==
X-Forwarded-Encrypted: i=1; AL+hErEgQmst2RodWfARu09kx4UkpcgtLFFLuHObXdmnE94sTg+8IICHwuAM/HMI3FgBNvdpTRYvhFICTntnEITM@vger.kernel.org
X-Gm-Message-State: AB4q+uH71zK2YMJ3+pZp+yjIkSO5+mGWneQPTGMV5qsHgaQKqJwVb2St
	FwnZSA0pYCBA8rIKh2pWgJZuaq46oJc1MQUBDaVKYDA2gGy7VrOzzXb3HpmoXSKwWvHrbY0Rq/P
	AUe8RDSt9ZEakNyGUuQl7dJRJJ1UC8sbAhIbJJOcg2AVsBXLL9dgNbEk69vqNfTZtJ8/i
X-Gm-Gg: AZFdTZfghvtehFFaV3wlLp6mRlkWB598TgWj5X3hq8TSgTHy5ESGlV8u/mkqZgVhbT5
	ok69ebzScqNp7PbYc4DA6/T9QdpYbS2A+eIi7zGy3UWrpq7XVTxhF06wC4SNg2qDZfOozbh21Pi
	BvG60r67U0+DRNlRuzjgwDXXMvHRD7568LL46WWvNkqNhWK/+3fyN+jpzno/P1d3wAA0FdR08Md
	KxW49CnYlmsuRdrsVZj19JrGZpkrXrkgV/CSEt4nNwyccpevDmHa9ZEFms+kIu/ppVwDjpW6TrL
	Mx6vFgjlYovIyxApkTgZ7YKRljyV/Gr4a3G3bukhKrLnRkg4Hj0/ITwsAsxiasXXZesqsHxqKrr
	6o36QiJzQEgGlN+5fPWqPvLYvJpH5YGFdhZE5cnJeI0ULs1dvdfjxv2JFucbOTTLffRXXNYzaT6
	Y=
X-Received: by 2002:a05:6102:290d:b0:7a2:7ccd:280d with SMTP id ada2fe7eead31-7dbd02f1c07mr837892137.8.1797408258851;
        Wed, 16 Dec 2026 00:04:18 -0800 (PST)
X-Received: by 2002:a05:6102:290d:b0:7a2:7ccd:280d with SMTP id ada2fe7eead31-7dbd02f1c07mr837874137.8.1797408258316;
        Wed, 16 Dec 2026 00:04:18 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:17 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v6 23/25] arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback
Date: Wed, 16 Dec 2026 08:03:21 +0000
Message-ID: <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 4ApFI6RsXIwz0YSyYdP8eu-_btO6Xiyb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX85isRC0+MXyP
 JVeD3gRVYBeQOpaC28wiU0+wdQR84uR9Bn4KsYKxCBQRaTcnWO5pM2W3RxaA/IqSbf/aZqCCGio
 frxR3eMgg8CddAqgyIsxeAMaqFGWt5zNXVdjgl3Veu8IxS57f2HSN+6STp9LcVhNnMocyjMeQ4I
 DJCRBftmLHnlMMa/hJ80pywzQq1Tb8LzMHSng/Jv9hmgXT1S6Hr9J4bEsZfM9pvD+EdJLSkMIxh
 MTAI63yo7pShltrYYnlR8WZK7aJXT0JO6Nf8mEEc8ENqXBHz2nmCfZRMtIOEBb/7AAGbP7/bK3p
 WqdziwPRYPHSCpqtJJKGc4cMgN3gHL5fBfA1M5YaaZIJ/uppEGZ8UIzN+GxKIH1P8Bg/s5SEBuW
 9/JHjcvntBZckygqq6p2ABEApigj5c9kTKFHpTstBdV0BtVyAQdyGU0UBWgv/4GIguypoQo2ZOS
 BJiw4JSeWju+lxDIyGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX94TwMDAicSO8
 U4HS84U74k+qSsjLagpfctIhbLLyyBirLh/474f+wvuzHn9/vw8Y/LupKU9Gr3nZmsK5y+BvLbl
 mPbYbLCjSTxuWsB97jd+LlVWanxdxzI=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b224603 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=Iq1yyRatR_DTk_j4oukA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: 4ApFI6RsXIwz0YSyYdP8eu-_btO6Xiyb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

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

