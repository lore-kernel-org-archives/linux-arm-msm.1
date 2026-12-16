Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408264;
	b=Hh4Xg2cZynbiulkQbg2NOwTJlhDfmSCHTr0/Y8k8dBkJDLh3VfLRhfas50bjRXaoWYv/
	 r3OWtKudakMItm83I7sX+4r1aKmrlGET40xbHgM3n/6Y6faist6LNP872tne5I4xqvt4o
	 obi8z7CQk1PC5v1ciJYuBB9DeqnAR5C1P2zSylCCxusEgrIApCXovzzavhTYKEgmatql/
	 MnDb5teKhWJ2HxKnR8n2kEuhuRqJTqhBuvNFNDMY+zKy3MqxCbyG/Q9H1vMA4LMH/xdKm
	 bB3xVKjKuUVO7QxMmFA3+HolvfAS6PVXJy5+aAi8eulZ75CDZrXMHrYMHwJ42+6NEiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408264;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
	b=mN1h5asoQ3NKmB/HAAX02fLvgsR9OVNFi10FNbOTK5P4R51a2OfL3s2iwDGzS3ICOAsq
	 lUnA+n0EBP6mbykPXxjQItvmZ/lea4YgB9AWhSX0UjhOX+1CQqRUmngWmwm4veHjb51D8
	 z9pY7FhTbFuQAUcE5QDL36PsoIQSdlNPQHF+mGF4Ew0zr0ORm1tz4gHmP3Jm7mNkXVAnF
	 4hWP8vi2oJsC8w/8F0cb6NY8mjFFZv0uGVfS9EwDN6/1fbPf7L2ib0uInSgtgAm7Po5H3
	 IeR0eDtMCNnzZqwnjnmrjOFq2L2htcGP9m2tzV4wYdsjhUzRlUJ0i3hQaqi7RtfiOqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j2xaxioi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkbtuPBe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCEF0606C069
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCEF0606C069
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j2xaxioi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkbtuPBe
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7ufOx733543
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JuorYAq5Coo
	e7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=; b=j2xaxioiWjMWmGEekMMEPmBNOyy
	ifWGNjUTX4JP3uS1PXshp2mDcYlq2Q665weYy8sGOplz4mSCPVdPp1h92vi0/vVD
	uTvn0XuGx1kr5UQrn5f/YcOYdX2FLliWjuFLBDUWQQ9paaKVKPQTM/wS4Zb73fgI
	4D3kcanD1dlCWJe4085tk9BWNmFy1/UY0sl/zG7IGerYMSC2Fba6tLB2tZTDzoSw
	qQXQGawXTsgFCnsIPH8tqifEpV07kmZ2svFjUujyUCkADgltaStBftGcgJdpGxzT
	12Bv5oMfJP+gPz/Ybv4JtO50dtQZvnnKXMldBPyTHeOCWKSMwSRnsJVKqmA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjh9ed-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:23 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f17d4b7486so539712e0c.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408262; x=1798013062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=PkbtuPBerCPbLd0Vz5qco+8gUA65gWS26myQTbv+hutcTc/XanNagv0ND5Wc/ugESE
         nb+74Zkb+Jb/W+1cGt30aYvGN7CA4zWfI2kORkc6U6nsaeO9cmR6dpeKQ9Hdxfi25Fwz
         FJHU8E48yYcwaGtPovlI21Ig5b5FN/IKDvdxiCEZvLQf+FtMNhbJ92sjiUgfeMry2Vvm
         65zvkYOs6pLOevYxzzj87dmfnFIPtqyHVxZjCDrsMqhWZ9z4F9pi7MUKtiHUa0qN+tJ5
         Vwq6PX8u3hkNVMjaJNs7+RTTVC7wzJprehBSf/+89t85B5wXKqBwoNAu3jASOC5zCQHi
         8TQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408262; x=1798013062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=Q5kOd9WyfEsyhzRaq3UNuXzFkkYysRM2Zc3lFLBbUkI1HDEWhs9ORTZVC8x92x4Nvb
         H9vBMlYTy5YVbmZ0k8ZmxRkw4NV9Ud/5dblRnUjX+RXGLtRGJebUTT634gWwWO9k4Q3b
         qe+DYAQeqBVW4nEJUK020wutqbkPiGnI+g1AdDcXcTz9zog0QrI9crEYSNgXdekrPnI5
         lkC2aImNdPmsSPC2c7RMSgR3WDUoz3527bEWMn714OGQwrLw4KXCkhzZ811GQrsyliYU
         IdClLyP5fF2/44Z7IbudpN3RO74QQHkEuYc5wYszYsbX4/Poc/L03+9sZ0pAmk0M2+U3
         C/IA==
X-Forwarded-Encrypted: i=1; AL+hErGaBQS+3cVf/KGc00lxW2bQze0UgGnmxzJLLtsiXCA9Sbcpqi4JCejMPXiInNL+PBaFDgrPw4OoAKP1E3bl@vger.kernel.org
X-Gm-Message-State: AB4q+uHVMgH55mDtsBasZYcuIbEW33B1c0ME8n7u/Umm9UYv6h4Sg3rK
	ZOkhg1/SF/EbX95tQVGA9VIQYYCfy19KhvvEBnahaERfXYyj/H5uKD6AjpsjeDIMWkl3IC4hAgL
	i1D0FdldipnMqPuWq5ivu0iapXqhju3hHLagtpF+JRS/eDTGaHGmK7ss9jBOrfRoZ7gEJ
X-Gm-Gg: AZFdTZc1ns1nvctkn5LG2jJBGr2Y6hvmrTd97Zi85iiUiaiG0A3334b/3/kzb9Aqjq1
	2CqAPbRJUwZi+BOUrsvZRYLmIwgKlV0ZIRk7kZjEWMwmRPEt6JOktKhn/KYDzwjJIlOfK6pAMmS
	mtEj3jGKTMtvI4027y4EKmszTRnmZ+DjE59weT1uFvP9SXfc1R/tkcgUCxQudVKYNYxPUfOxCFT
	XY/rDu5ZhCxGgJtN4uPCA8Ud9lED75HA9ZgoadqXS+8dOJydMn4X2hORIFFDd/GKshIyCgmFgMh
	4ZqNKqIF2CbriXjKvey0ClhMDcoFDBeSD0mrVrxkG4IAhf41xRXL4cuda40DApHwKtZdTcnIvPm
	jgt2StRnoa+0aHeKM8xYnPnmZVT4hQSjBtw1cuJp2YRXBPNvRZq33FOLnR7nePktde9d5DUomMB
	Y=
X-Received: by 2002:a05:6102:418e:b0:7db:2399:bf17 with SMTP id ada2fe7eead31-7dbd2521ca5mr521714137.10.1797408261751;
        Wed, 16 Dec 2026 00:04:21 -0800 (PST)
X-Received: by 2002:a05:6102:418e:b0:7db:2399:bf17 with SMTP id ada2fe7eead31-7dbd2521ca5mr521708137.10.1797408261286;
        Wed, 16 Dec 2026 00:04:21 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:20 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v6 25/25] arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback
Date: Wed, 16 Dec 2026 08:03:23 +0000
Message-ID: <20261216080323.19893-26-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-GUID: yaQASGABFHx_aOdRHoHHYB4kodypUsjx
X-Proofpoint-ORIG-GUID: yaQASGABFHx_aOdRHoHHYB4kodypUsjx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX/4/UqoOxDnar
 A1WLrkzO07sQidaFswkELa3zRZXmHwzv36g2nHZGIIIZybfBYjEW2gz0XVeBX+Am+bha4GyzDGT
 0oPwpwovWnftPfSmGzEAJjXeElVf0gA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXx0VCAZkspJWZ
 sFxFzfjVuRIFMOxWMDcnxK4uGOMK6zLUeH9Q9sykiGVl8oRasKLGpfkXai1bQAy20gl2zSVa4yx
 vi0iMmt7illTzW67RkEL4C8j2pXFWpU+aqy0aA3otqT8k74MeIYj7xxKj0diOFfzzfqGOasepvi
 zK3a9BbUjSwslb/MK5Ko0wON4p8jP5Bj0OCd7PBOrVSj0VSCanAhWKWQWAap0IhiCcKCUYQZ9ag
 zrrV63dv+t+F9+gsFc0exphWfmQBJGeqpZjhNfvzoRAkayNvE2beYbtnVgCXNZ+1lbAP4Q+2HHi
 dX1c/FnmQxuf9j8Pi5PSx8oSvMp7G3BnNU5M+UlS2wtb3LoqlWjbI6KMgMQy4eTM4MOkGysVuhT
 J83RQJAj2VjCUpbWx58Y/D9Cm3O7pkHBaREAaLWTRWcEBT1GcvVxy+akBIOqAufboU+W/vqvYgl
 MfGD09h5UwQ8hlGJWsA==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b224607 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=1BEd9In6Z6Z53C4sQqAA:9 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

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

