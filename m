Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104854;
	b=J4oV1gxXZorQb9svhgqfDlDNZw3359pv964ZUH4oTsZD/A0acUb7Ils/s613QVlExeaA
	 SKljqqNMEpAEZKmhysdlU8odV24KYjJQ+PXKYHcaoZQcWhRiip0wDS+Ax1BEfnNVBeZU9
	 GPK2PdDrna8/PtUEHRFHrvQU5gyeinI2bCL/FtSANGG9+lNUhNGgQm/O2pUoZ6VhPVz7e
	 bqxyy1mhPADqguWVH/EyKl+M1NmAcmqHLJsGYRBYTkyj6PhNt6IW02ZOpb18404LrNCjN
	 ix8vCGd9DqBQgmM4ykdrmo6tOZs31bvkMZqO4bg/hn1V2xEaDH7QDK4YfwxKLBGzRmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QCbufNtpYnNYfJQfofkiZjVZPWszPohfzFK/57cftaY=;
	b=uCRvE4yUboDklUFkijYdYeOk2NHnDU2C7ZZ+m7S44lvlwIgHQEuk1A7zvXhtECE4FzIB
	 beXn30gwTsaZ39A/59VimvL7wu5Ihs042sNE9sZ7NlAy4XAUQP+N6Dp0lDQggA6SvEWg2
	 pZL2CvRQIu6QsWUsxAZCCVUmWeifauaaGuai9e/eeRgUWIMcN9HFTq4Q0oHrDMcKvYfds
	 ILXNLfaQ6GPzLn1SJ6s0TPiX+VsqqeUwSstWsnHsEtjLwZjMx06B1RrV8Wo5CcPOm9pxo
	 yeqp3Jjz5owBu4oTB99R+0T1g6RNzeqGk07xDs6CC0jgvKOTr2SYRhR+sKwcBtR80BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmG6F2KM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5TX6xIi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F14F0606A32C
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 06:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F14F0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmG6F2KM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5TX6xIi
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B157QNn3936100
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 06:00:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QCbufNtpYnNYfJQfofkiZjVZPWszPohfzFK/57cftaY=; b=lmG6F2KMT40mLeIQ
	JD52F03WOBDWSk2On3qbA5fdpH5rOnhEflSVj/3MR4gpV4zxShU7TeC3l0ZBdDqy
	aKDTob5gCrbcQQiIKPSVf6c3vqAWPOo0kT1gpR/9zHZiWKkmZr8nwf1pDGs0fI/0
	ZRFhQjIb8CJxr/MErD/iK27DByaKCNtfLziX3mCvDUkrRfueHSxJGKoF42nVbgDE
	bcs7wL9BQVCZ9gB/KGapXIdzCxglihj71pCk2R4r3+WdF1zYNWOAOvRk2hk7Uy+U
	N1t1OTfyxXvvEbALDyW0fPrJN96ttolmR5O97+OMmGosm6O7X79MJEvB/c+cdx63
	3lJ6BQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth05tx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:00:53 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b930598cf0so22063855b3a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 22:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796104852; x=1796709652; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QCbufNtpYnNYfJQfofkiZjVZPWszPohfzFK/57cftaY=;
        b=N5TX6xIiilznojvQGzW/mDtTfqWnj7Xp+4+i/Fvov2z1L9ZWx7yuvH/AOY+KMvE2nB
         3XPbHcnVyc3oTGcGTwn6Ia643ITGUBJhOG/iWltcQyHmCMVREtCqb0RybtDOQACbWLCq
         7frQ5FQD11Cq0HF8Nsobt3/6bL4mhQOcA7fU2Px2v+ht2wheP9hxu1TcP7QEAW7WgD3+
         QSHVQC/Nzo5CIz/8D4ft3rrcsSVp5AgAkrWgtWv8gBnOBQ3D/AEOBcqmTCxdTWCG9nTX
         e2bJ/44FlZtF5ccTOuBBE2/JEbLWpgSl/yt/ojSmuQRWzBBOU+C5S3MN6ONxYRooYZkR
         5n3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796104852; x=1796709652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QCbufNtpYnNYfJQfofkiZjVZPWszPohfzFK/57cftaY=;
        b=D89F1kgImlvzGlNYF2gCuHig+iE3pVQbIoBIpFHDpKlXL75lLKjPxpkqhYl5ZN9dXi
         tR5FBbbijBOlzkF7REN52xXr4GS0JyO/n1qy4N07YR+GW4edPJ46uZZkVgEhJqvQ07af
         dwfZZX83yzoukorgvN7IHcTlNgwj8k7bbIfZUIW2LPK0DFC9oR6epKHULJIkklkNqtdV
         3Pm3n9I3ZWvcUWsi2qTFAOPlf08oea8mXcTAw7OCJsfQW0dZVDL5RlM4Se3Xq9V1ADkG
         9ENLbRjDgGNhi79VCe3DOr7VMDDTtzPwb+cnePoDPdbnrZOaPTL9XBIdMDQY9tIZRSQF
         h+KQ==
X-Gm-Message-State: APuU4Z/cbMnvK7p2p/AGpoph9l2An3T8rlxlZolWEOLt4Km8IyJZFB6a
	8lS5O18if03iLPvsXXemZQadYECYP9AxynAPicgS8qgbyl/6nhjQmUGwbCnfDz0vCpkGKCAGfOS
	WRiVO7G4dd0fkzfmXc18Jg9g0p3+G0zC8K8I4IZU6f3qnpEfOJVtIaBQTF62QA25BQHU=
X-Gm-Gg: AZFdTZcbtdAP4YuEq++WCCoPGRgpBrpQdkbVd7WWDur0hxM3/lW6iNXil4c03iB3FWb
	AGiXYGUtYd7i3hgokfNW/gx2ETYSALBnOCVHE0zQaFYAv0RIAyLtFPQsjSPWRGO2onqieFEM0ov
	R7oyhme2NIVESYMwyJipl1JX4a/xY7f6k9fnfhIL1amx2L71zjjzVvxmdujcm4cmsBydv/iwMmU
	1p7pjc29OwQoZtBaTjSot/UR4lBb9wlcCUc2Kc6V6OAtKpUqgj7aKgO+e83axOFr/LS1IYOQ5pl
	BOBhn2EcEFk0ao8E/fkfkviCF2+lQGVdNOP21xQUwL5bl8Yk8ou7ndTPkGqbucjJwo9atXue9Rr
	T2J/AGXxZA5MeudLq8mdjEJu7kX6An8r1RMZYmHiGLy1A3b42e0izlhu9IY6A+VNN1xJLTAQqo4
	aqR9o=
X-Received: by 2002:a05:6a00:2d06:b0:8a0:2cfd:87cb with SMTP id d2e1a72fcca58-8c87c862139mr33941726b3a.43.1796104852497;
        Mon, 30 Nov 2026 22:00:52 -0800 (PST)
X-Received: by 2002:a05:6a00:2d06:b0:8a0:2cfd:87cb with SMTP id d2e1a72fcca58-8c87c862139mr33941690b3a.43.1796104852033;
        Mon, 30 Nov 2026 22:00:52 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d329855224sm7332305b3a.38.2026.11.30.22.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:00:51 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 11:30:14 +0530
Subject: [PATCH v2 3/3] arm64: dts: qcom: qcs6490-rb3gen2: Fix power-supply
 reporting on batteryless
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
Message-Id: <20261201-add_dc_in_support-v2-3-ce0714828365@oss.qualcomm.com>
References: <20261201-add_dc_in_support-v2-0-ce0714828365@oss.qualcomm.com>
In-Reply-To: <20261201-add_dc_in_support-v2-0-ce0714828365@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org, raj.aryan@oss.qualcomm.com,
        kamal.wadhwa@oss.qualcomm.com, jishnu.prakash@oss.qualcomm.com,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796104833; l=2153;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=a0ufMuBn0VVB3RfA59nXmnYO7Qe1QSzhEI9xLWHV/AU=;
 b=oReNl3O8RYk1Gb4s28k0kTVaBIwu4b4Oo5+vp6zrwneLhKlD/+NBilCB3q7xFGWLVzYNtu2SQ
 F6ZnMvFXvuMBaP1LPf3yLvP8LK50L/L2BboZkEQhkg2sb0tO0KS3Tqg
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Proofpoint-ORIG-GUID: XQHH2SlmSSDWKhTyJV2b2kFuXKfmud0R
X-Proofpoint-GUID: XQHH2SlmSSDWKhTyJV2b2kFuXKfmud0R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfX9ttPrqPFMlV1
 Qwukxk5QxMrhuETaqzir9uhvA+1ANHXojPVMLKfFABXhyglBb2uRtM4LB6s+HYGBh1mQ/W4ILM2
 3z88Dov9qCV+U8CJFfXxFtoSqnscoZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfXxh0OlJmsgZlG
 3a/6MWIr5gSfTATeYSiRqZ+W8Hifx3C36W+67yAi2lSlceuTH8inQdx6a7jzg9VbPnPgn2E5gaA
 u3lUbbs0lqS3FM8aVlDEadUElcUZPjX9Vkj+ttlBXrxFgzdFr/VCB/GDgkpHZlSsPgKPKAIRXdq
 k0eWB961VBAvjgZ0ROFjtXqU+HEd8nvmrlYEM1lYkq2FpcjT5+3+dqvvDTc202K/BDi3eID//dZ
 I7vekQFRB+VYQVD5Pal7DQNE1K2kc+M4vVzR85IOt7N/HQwFzYTR+CtHaxbgg6PIsq/gmKqvyB0
 ehbhx/soI+8RMz1f2w56EMWbxESH0WfEcUfzynCzdDqZ6STF+6Cjt7RHUhXkAal5BwMUwKDeFg6
 77oSRyAa6quwpC6afqmFlXU/YZ1LpNGlbAuKI0kb/6s+S5HvqKeP+713IDRodfKbszfPmbctOqE
 BLuLhlfB1gDfO88SJyQ==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0e6295 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=uiRv6oxWlIJog_gQAfkA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010023

The shared pmic-glink firmware can cause the battery manager to register
power supplies for hardware that is not present, resulting in incorrect
power-supply reporting.

Restrict registration to the interfaces supported by these boards.

Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts                  | 1 +
 arch/arm64/boot/dts/qcom/qcs6490-thundercomm-minipc-g1iot.dts | 1 +
 arch/arm64/boot/dts/qcom/qcs6490-thundercomm-rubikpi3.dts     | 1 +
 3 files changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 682bcbc0b466..f46e1fd48d34 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
@@ -195,6 +195,7 @@ pmic-glink {
 		#address-cells = <1>;
 		#size-cells = <0>;
 		orientation-gpios = <&tlmm 140 GPIO_ACTIVE_HIGH>;
+		qcom,battmgr-interfaces = "ac", "usb";
 
 		connector@0 {
 			compatible = "usb-c-connector";
diff --git a/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-minipc-g1iot.dts b/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-minipc-g1iot.dts
index caad57b79c1e..0d701919008c 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-minipc-g1iot.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-minipc-g1iot.dts
@@ -70,6 +70,7 @@ pmic-glink {
 		#address-cells = <1>;
 		#size-cells = <0>;
 		orientation-gpios = <&tlmm 140 GPIO_ACTIVE_HIGH>;
+		qcom,battmgr-interfaces = "ac", "usb";
 
 		connector@0 {
 			compatible = "usb-c-connector";
diff --git a/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-rubikpi3.dts b/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-rubikpi3.dts
index afe184687f19..bfd89ec8e687 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-rubikpi3.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-rubikpi3.dts
@@ -86,6 +86,7 @@ pmic-glink {
 		#address-cells = <1>;
 		#size-cells = <0>;
 		orientation-gpios = <&tlmm 140 GPIO_ACTIVE_HIGH>;
+		qcom,battmgr-interfaces = "ac", "usb";
 
 		connector@0 {
 			compatible = "usb-c-connector";

-- 
2.34.1

