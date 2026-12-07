Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666572;
	b=0pW8dnrp9xAIFIwa/J9yA9ppfMLOg8CcrmUlm6UkJ1ZT8N4MwQ4mnM1EvNO7ZGNHvxAV
	 SuVmbLgWhssRgoIO9QQaEpaVvrUvgzvbv0mNq289V+GMGpRjoeila/TrF0PyRKHg29yAR
	 ALGbKL15xYG9YRFrm2dsJoW3BlEJ5upyYH9ifwB4XUN/P1SlZQGazy9RAQlduE1ibIb9p
	 teO44j8VihO6623j7MfWrIa8JLUOp3ydZB+kdy93odAV/lMO8EMGQGLlmCbASg+ofZdjE
	 y12PJiq/qnOTLnKd4jitxqXG7PoCdyor0UaOoF3KvqIqQm2plHdG0+aKlLGx/okWdlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666572;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kb5hpyO/BPkXwNZWQVqxug0JLhbtIW6bxBb2G8QZUXw=;
	b=n7dINAd2JTO0a8Ks3jeV6douzoLGLVJw9wH34PGnvdxHm58kCA0KFU8qEZZBOElrUfp/
	 SaE6bKV8UCtGEQEHib3CXEHHf2OcLFgs1KPFLSkq8P6TVLptIatYmAL5Ua1TSnlypkD3h
	 yIKurvwfBBNpdZUklMImbyN5gQQJXYcVPYnO55TavBU8Fux9iwQzwe7g6KT4+3//z1Knd
	 /ZAFXsUZWUnPDyBjkxVY2pvLL/dCGbppK5XZXZp9Z08NPe0qQIT5tJ9Yjrw0PQMlUyhXX
	 kkqeV0Acz6SsFbpSs/Bx1qjwuzMsxkn7qkzwPiL3S1U8eL6o27yeSXMchwIUtsBXRkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MpAA+BKy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFe014wQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB53606A6AC
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 18:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CB53606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MpAA+BKy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFe014wQ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVVjI3695175
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 18:02:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kb5hpyO/BPkXwNZWQVqxug0JLhbtIW6bxBb2G8QZUXw=; b=MpAA+BKypyO20kPr
	sKHIj2zGLebfNRLFrsJHyc6LxvbUrt5Tm8c0hRkv3q5V8cdq8eJ1yzkUfFeNk+R5
	US//8DTq5r7r2AQHSqYyuj63StlBx0i7e4HHbU84uhUDTNe67GF0cGex5VPFYfKM
	yBauWtnbnWqOBiSSto5iPk8w1wAvduItWQN7/89QYNx2oiLlkSb1ktvlBmWjfh1t
	B7zuswGy2vr0dPUah2f4lNHCo8qCF2aj0Dod2V7ROg5E62HnT7PRL+TLa/NngU3A
	MaFvIyS3nPqp+Znhq8bwAIwSYUvTL03GzHprEHdU7qO2n0I7AIcDzGMGBCxMlfm5
	IVJcqA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtaua6fn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 18:02:50 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so5622062a91.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666569; x=1797271369; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kb5hpyO/BPkXwNZWQVqxug0JLhbtIW6bxBb2G8QZUXw=;
        b=TFe014wQx30LNouzKa7px05vrwZxHkZk4hLgv2FYlfiWzGnWR1+pRrqt6hlCVgOgjc
         KeO42ks/fkEB+X3Jwnku9eC5xBhYQu2YHvCMnuldZtorVy1PqKAp1hozrqPZOenK6MR5
         eMyY1P5x9eYf6MosycH/Zzg0bBmKaq2ZlntVDlU0+WWsCyXJCWAxexrHcSht7eGKwkVz
         o+U9j44HZVtdENcIoUd9h+6UenXLy+Av++RrSZhCrAGygUqzzwUCXUUtC/8/rb59ANoM
         Ltlt4Zqnd04XXFUUvW47v/4oe9UbS1op43dnYaaMLA7W5jUxFkTUCAt9dA62N6WO00Uw
         NpFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666569; x=1797271369;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kb5hpyO/BPkXwNZWQVqxug0JLhbtIW6bxBb2G8QZUXw=;
        b=jQUnJZ7qhHXsLoTE1qJHYC8JHeCOZ8G9XYKdjsrkpdRfc89sO9xXgmaKI00TwjWc/x
         V5M7X3gf6hHxZ1skqQqVXastVQXmMjscTRNZP+A6RsITSgoYC4zMTIsG4hE1MikVY5Ap
         PhDoH8JJ1R7mUPSF8vJs1IKv1o+eLNuCvML/taR8frBPOSazIk8CXcuwuoyBpxtkO93Y
         W+2mhMMycWoaaoaz5w8TCSsxXVwcGHGlJt85JGNyokFtkudskGNMNpzvBTkpIcJWjdIc
         /dJy/cz0aiAOo7NxN0xhQUa41cwSFDcQ2LGp1b11ItqYxcIuzRXnPhTBPLTITPzglUq4
         yU8Q==
X-Forwarded-Encrypted: i=1; AL+hErEUZU7/O97Yrw7Z9BdVrBnSmDjf/YE39aLWcaZIP9KYL1csqrHT4U7BeFnm/cSYAM/N6MxkTvZA1Zr4Fsuk@vger.kernel.org
X-Gm-Message-State: AB4q+uEYoxpyjxQgeE9ridfM0kVSUPd4qWEUeHDTe5YLwpqZ0FDhcEWg
	l7jZVSIX3JDXPOl34uCUcDBep61zmn9hXa4nI2a/M1ePiUmmtR0IOdjUJN7DYRvf/SgEjdukxQ/
	wLncNyLIfg2oFY8D5++1LIVyRhjRRrHxxtoHeZYp+nfqCoisALFlGgcELxcBYb76nEwTk
X-Gm-Gg: AZFdTZeMBlBSw3SYffavYQUchzurnCixxaz3wdSrt94hnComwqfAmfNK8G3/lByqtAY
	Sj5xbuy1yYyvTP6+5r1WqxTLNutGzpeJEcunp1WPdZc/lYqot0Y7E+JwevaPt1BrS3Axzt3JZL0
	/RkFnAJCda3IGNgx226M/9cZA8HC+Nn0LPyq7F8g7zJkvvpu91P7ABr37xfs/YmPTglVH53Nzb7
	KD7Jj/h4OueUj3ghhecnQiB67Jj4jXSCS3lYQp1sOBMByWAazq+ko0dbU4ym+1SHUiFE/kWIjtM
	u6DR83RJb3IAzcWsVQVVqa662YOySxByLoEDOHQ98dCu0IGp1FW+gQiS9bmPecyNAENVvvbclBP
	hJqu/ewd5Jk83uPU1t+7+n9DJTRdvyBCzJvgw1ZLKvI+3v/hmtfwGQh6eXfJ+6DiidyfpHmI5kL
	ON2n59qS24DQ==
X-Received: by 2002:a17:90b:580b:b0:3ac:95d7:2fa5 with SMTP id 98e67ed59e1d1-3b5e0695f7emr10682040a91.44.1796666568841;
        Mon, 07 Dec 2026 10:02:48 -0800 (PST)
X-Received: by 2002:a17:90b:580b:b0:3ac:95d7:2fa5 with SMTP id 98e67ed59e1d1-3b5e0695f7emr10682015a91.44.1796666568364;
        Mon, 07 Dec 2026 10:02:48 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:47 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:45 +0530
Subject: [PATCH v9 7/9] ASoC: dt-bindings: qcom: Add Maili LPASS macro
 codecs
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
Message-Id: <20261207-add_shikra_support-v9-7-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
In-Reply-To: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=3075;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=cBaR7V5ASJqHizccNRAHhu412fX3BksgkBmnut+5zdI=;
 b=zGqmWGDdrOmeS3xwVDWjJMsaVqlTm/XL88G2IE/QnyTN5g8c8Zfii02NI5gtukrLyNHnzl8s9
 Fv3OXAlCdAtDO7KphkbPgvOZqqqH+09XWXMmUwoQ5FUcYlqRxaAuIgw
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX0qC+JPqdYvmr
 i9n0QL5rhxoZPOZGPohDKZGVi6HoH4LUxrjsGxZSQ1uHlQwE8l5AG1XNPUbEec62WxSYLlis6jP
 FiueA7HaheDNn7Sb0W/zN0cvLJAgopA=
X-Proofpoint-ORIG-GUID: egNFGqu3cE0l7DKqEZY94gfaAqHBik2Y
X-Proofpoint-GUID: egNFGqu3cE0l7DKqEZY94gfaAqHBik2Y
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16f4ca cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=ZHC3FEcZ_ob5qnZy4yQA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX2ozMGMVbv2zF
 8z7VSOXXsIT8Noh11LBUOfiUnogFvTn1RKzd2QUaLunGJHKbyPWJUG8Gfdu2skvTesfIJB2biEc
 ecD90UrXXjfNZaACFeEOCPGZoswaL1DboYhTXw+Sa6CZyD6ImP1rfNfVIo7YtPVymw4tFrX8Pbs
 LG/bYCGaJBV1MiA3mHCkxuKnrPuAsZEPZgtraXaXXVBcjwIGFhzoEbGPgoytKaWD/vWoaZ6gy3e
 zu5GAf9aCT0xl2fJflSbhydA1nk6PMF8MDBoqnR/NDXKJdQLasrQpxwhymncKA3R9vUeqV5xTuw
 wij+jBduZZBCHd3sfr9LqVRWwdW3YfEhH7NfdZHtuNGxmwzKrLsrZ1s9f2xkAMhZn6FyuqW7EEG
 u4dUwTmFfCMM+386kIYDfOf235SBoloJS6DWb5XWaXhKatafr+8UzDsX3Jr+bE+BtuT2sd+LKfL
 34pay3UKvvFQnrLnuqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070061

From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Add compatibles for the RX, TX and VA macro codecs found in the Low
Power Audio SubSystem (LPASS) of the Qualcomm Maili SoC.

The Maili RX, TX and VA macros are identical to their Hawi counterparts,
so document them with the corresponding Hawi compatible as fallback.

Signed-off-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml | 4 ++++
 Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml | 4 ++++
 Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml | 4 ++++
 3 files changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index 17fa54799d7b..44e3cde055d8 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
@@ -21,6 +21,10 @@ properties:
           - qcom,sm8450-lpass-rx-macro
           - qcom,sm8550-lpass-rx-macro
           - qcom,sc8280xp-lpass-rx-macro
+      - items:
+          - enum:
+              - qcom,maili-lpass-rx-macro
+          - const: qcom,hawi-lpass-rx-macro
       - items:
           - const: qcom,sm8350-lpass-rx-macro
           - const: qcom,sm8250-lpass-rx-macro
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
index 77323fc2227e..666741e5869e 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
@@ -20,6 +20,10 @@ properties:
           - qcom,sm8450-lpass-tx-macro
           - qcom,sm8550-lpass-tx-macro
           - qcom,sc8280xp-lpass-tx-macro
+      - items:
+          - enum:
+              - qcom,maili-lpass-tx-macro
+          - const: qcom,hawi-lpass-tx-macro
       - items:
           - const: qcom,sm8350-lpass-tx-macro
           - const: qcom,sm8450-lpass-tx-macro
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
index 373b1a0c9066..40c6f16db008 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
@@ -21,6 +21,10 @@ properties:
           - qcom,sm8450-lpass-va-macro
           - qcom,sm8550-lpass-va-macro
           - qcom,sc8280xp-lpass-va-macro
+      - items:
+          - enum:
+              - qcom,maili-lpass-va-macro
+          - const: qcom,hawi-lpass-va-macro
       - items:
           - const: qcom,sm8350-lpass-va-macro
           - const: qcom,sc7280-lpass-va-macro

-- 
2.34.1

