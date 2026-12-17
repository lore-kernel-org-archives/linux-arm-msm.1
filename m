Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502160;
	b=VjGh2nTjzEqDTUsA8bg42PjPvpS3JUZzCzO4iHI3TUsr6jccxHHszLXmxDg3zkzIgybw
	 BFNci23yw87b57dAMHaXvPNcVWdLpwWvHc4U7slN/UX17qGM2v5qdLDqSG5mcMVKa7OVf
	 t5AmlH8c0IUJusLv5RMFHMcOK//5H09D+onNp6OU4ApwnIaTCwwiTXEivyoy23ZNfR4fz
	 ShNG2MTjOqERmtYbkNWLyeuf6sAtUnqwwK+quUN/DQs6JOiD+k5HiuLTeKB7oAKhFfAtH
	 mmiRr7Jbli5YSn8uH3V3DCV8sDz2A+WJiBAaX1byrXaUrpsNXV+AovDPYLZZPeJ+NHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
	b=zQ3S9FRWXkIUDANURljUreSHWwYsWqwYCS2sVtzUsPwv9Lbl5dQXAReBONK7hOp2nZX9
	 HaV0NIrEnIOTK2y8N25XJpWIcgrzd2swqXpBFhsjPXhm/my96eClpiOxtOMeUV4Y2zOnM
	 a0bp9l0CsJk4ctaRvW4+55Euqyg5UC+jZMzf1J2FxlrMrs3AgP9Hxunv9wlEbg0rK3BWe
	 ZazhXt2i8kOvaVUuqvpVDGvG1A+kSGpie10eu4DLrNG59aj2qwk0ZzII4uNEnHkjAXqwi
	 8Pm/iDBV0uGKaR5HbfweeBtaMRTH+hOPGXVDMgKmkpV7ELVIscSOjUer2jw2e5d+Xgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqp58MMF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H6L0XuUa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96533606A685
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96533606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqp58MMF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H6L0XuUa
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bwDM2395355
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:09:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=; b=oqp58MMFZUKWqSJU
	UFwOTXC0BzqS9xBabBVLKDKc8GptUMsyEELs4v0LbRWZfzRz24+ThR6U9YnKfolY
	uxjfcWEB4qrdx2MVmKGPEWtrAn7ZbxAPC3M5PhiTQppIvvDPzH4qciLFstTnqFBO
	JFbvyGX1tTqj/Et4G5a7+01zmgQvqPN0rj2tPsLzT65fxcO6/njEnqauYLSplydf
	x66elJyZiMsR/Oikx6kQ440FQeWT9InYcwngulpJ1DiP8BAmLt5iHkrgDHqeYsS6
	8h1FGCCd9Ub3vKQFmyWADrQ2fLB/LFe8Sm0JZ+XGRMoESCgFCRR3j0TWgXZwX+lO
	O1KnSg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkrb6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:09:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2373e9b4so69384285a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502158; x=1798106958; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
        b=H6L0XuUaGTIX8WgbfUAvFaVZXE9TQn4yQsXFzsABbY78WpEJzpKXJbfpC8XzcbRWvt
         Dojpr7xpaYXFChjui83QjB3MXllsfJTVwvIWmcojVnlGa2vLyXe6MvzAqkv/nAdFlxul
         K4r/V7LJXz0DjmJP9KH6J95aO3qDgLK6E/YzQK5T0djxq3G/YYx4ktqJvNFZWs1WvOqx
         k80KYyrmW7VrKl69jkZ6dT4rGibfKm7QpB5hcvv/KZmsyRC53fhWMOKSw5Q04Rt3NSvt
         y6X80HEtVF6zgUv6RvmvH49hLnlKBlA1r4fYpAVdR77cNgkQ4RRqbz0UsdkAE0KaqQ5d
         vRag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502158; x=1798106958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
        b=BNjnMOQEunR7xlOgUvuFKQTpnZV8O+NSU7f8oQ90ZlGUgEX6rsOadEue81QquqrGb9
         7zEPSNQGkp0IGvQbsqWI85rXVsGaPp8x0XhFnCcD75+0dw5OdxsHe4TfiTskSNm4K5cT
         542gz5/TmRqqZvx/Wdv1HSSMW7RZvQAuiA7h6d4I/tmwjbrK6aQ6xJBy5TsOZQK/IfXi
         dfeDAOaSrUBqdpwi4QH4jR1kXgmr4WUcYRaj8xPoI7Cy9hBUkmC3hAq+HjCe4b/x6x+C
         ovB+YQwRBgm+PYbeL6t2mI4XZnnRHg7OQJJJt5Tj7xRCm5LE6cAVJ9a+/4WJzRHpNL49
         JlAA==
X-Gm-Message-State: AB4q+uG+KCoQt4t3I0Ad7X2GoqiPS9Svf3/oyza1B/MBXapnb8QvjciG
	ejuPm1haBfvmJx9+aIMSdDxBsKlGd0oY1Nn1pcNGz3ct/U2zfkrAs8oTzYfoPysHYpCLQQWaj1p
	1YaF4t0arRrjFuuUBsgu2/HLhqOKyKINCU7Vs8YFqkt1pD0PRwelT2TYJcdy7Oj+sR65FKWzrZD
	gD
X-Gm-Gg: AZFdTZfo203QUtT/xFw15B3ywK6T/ySVnjy5WfwphNTvKsiXGswTenPxPP7RZlX+oHQ
	sf9kJaT76jtY9yMTNk2qeBKfxxEG3OFF25NeKRJ7DUqpuwRXwbaB86+YC1Y+nfzPG7chV0oHXya
	9+tQPRiuK5ZcogI7JO8Obp9p+fllFI6ZtdOf7C/C4Dwk67oWcafLYcPqFbwPb/SeM7FDBAxS2qc
	p6WvwDEQJ8G4wFxAJCDB7F2NgPbr6a33TfHbf7KEzwF6H3ok4HtTIa/xwSyppDpa1VcjkUt9cnN
	zpkuf/AU44Kab2ZO97pM+SBdo+BZrD95hpYKnod2SVhOjWR25dV0BIYwk4x+h7K0Qi/w7WTO+V4
	PDAg9M824tqeSzLJeukYdpz0Mu3zAUJa/mN+sYl3qbU9HnOoLNfSH5sbGP2K4fTCd4vyUVeDQHM
	Z6ojlWn5CwIk2CmxSIeei94dxsouYcArFeDtt/bw21IAHAcWznTM9HgkY1Rgn/eQX2Teju5HmY
X-Received: by 2002:a05:620a:4002:b0:94c:8d50:b8ba with SMTP id af79cd13be357-94f12ba497fmr183620185a.71.1797502157878;
        Thu, 17 Dec 2026 02:09:17 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:94c:8d50:b8ba with SMTP id af79cd13be357-94f12ba497fmr183616385a.71.1797502157263;
        Thu, 17 Dec 2026 02:09:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:08:59 +0200
Subject: [PATCH v3 3/7] dt-bindings: mfd: qcom,spmi-pmic: add LCDB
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
Message-Id: <20261217-sm8150-display-card-v3-3-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=941;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bClCjUANdgTExybxvSVk38LxhiHJvTBw2gZJfaKrJQI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TBiI0H7+DOjTjsUr8/NO2YcrTzT9fDa67pE
 kHBsmIE/VaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wQAKCRCLPIo+Aiko
 1c9vB/9NgeE+ygFpxfPOO6ua+DIsN822lnRq/jeTL5/u/hFcsqrrn45MLiZUqAEr2rpB+JOsuuX
 JQ9uQEHsz04WO9kmSgOLgWYq3z91D2rutLqk/xRygCBHkspoogV7TlF8KIz9dcseorfpHwC0qSy
 6O4eNitd+6KsXh7iz+/XeHF+BrEvwKDTd7J46yyS9fD7ekUJpxcSFfAEpDutJLxYF51BnZNuUwC
 1MuAKRSjU/aJXBOh0LiK2xFgcHkq2Y8txnwhVWQ+3StgE03heIaKmfKtKUb5C+ycSes7rmi6Sdl
 aEHTvYfmmWJRBdBNQ14CGzGTvm0rxoOKER1E3fzydP3v33F0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: xQbPayiEXt9XCf_9A0BH9o-t6ANlOD3C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX8JfRUuJ04Wsd
 y9Cv6Fm9VABQpPCZ19YcYbn5k0lpfu4qjDgvZfDSRBMlyYM0zGktuTciKzQBc0xV7AiEs/Ce7jN
 ayAWMSWaqZ8jmzZMIpBZ/w23GMIRuas=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23b4cf cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=h4akJDAI8n_uXVjRi4cA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXwG7MJ8QsRFCa
 bhVbt3HCP80l1yqVICJYwdtSQN0UBX3FpCaC07+YflcCQrzOrJvCm+3fJwfVDvzu3ViFud4jH/z
 FZ+4pMHyHPl4JSSdYaURJ97lnoK+jG3Ic9o3sTmDVRjNMQNASa1uboVPGTewGXtrTFTF0ynDVNF
 MCalA/4Iyf+3VgV9I0hcmn99w2tGNQNPXrKNoKO3+ye6RuR0YEqIuBdrCi95a6MkpFm0KJvqHdf
 akx6CM67zLuMfYH0wZUK30e+EnaIai/Yr1wkAeN8T5EJ0J5sDZPMg+HusHrBS6sMJR4pTaaNqHB
 R+dI3/ynp7E9mG7DDd0R3ehFtLLAPIAm2UVyBLtSsLOMqZQRQfOF4p5nt6goesTEmTdhO+r0S75
 dJMthLJbEpp3BZpS776aj8e/KyWdXYmzly+3wASETv2oWhgf0vJEzvFEnbfxtM053kXo02O19eR
 s2bmxkDuAj7s/CCxZbQ==
X-Proofpoint-ORIG-GUID: xQbPayiEXt9XCf_9A0BH9o-t6ANlOD3C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

Allow the LCDB regulator block as a child of the SPMI PMIC node.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..8f9beb283012 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -193,6 +193,10 @@ patternProperties:
     type: object
     $ref: /schemas/power/reset/qcom,pon.yaml#
 
+  "^regulator@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/regulator/qcom,pm8150l-lcdb.yaml#
+
   "^rtc@[0-9a-f]+$":
     type: object
     $ref: /schemas/rtc/qcom-pm8xxx-rtc.yaml#

-- 
2.47.3

