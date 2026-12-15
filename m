Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343180;
	b=mOdgBuhRVe8FHPNYCEl6zWcXQNpjQ78oXqhEy7+7wSIP/RVgnwJ40CX1HNivHaWxeYtM
	 +ambTg4yOWMUQ2Z5Qo4Ow36hf2YeN5KcBoqWaXN0/a6e9BtSCKtaCoFmNHEQhNj5J2DDc
	 UKBLuieMT6BezO7KgIHa114uvO3qpZVexSITqQCvk79E/dvVhktSf45T5N5ouxTpgeMcU
	 6Dx2fOxX8Jm9QKwNGrIAUuL6Il3lXCsncAk3TUFsvETrHhNWtP769Fdz8P/yIyNyOwWLP
	 2JZpZlwj3AvnzNYoQ+TmNd5M8xvjvqAHWWQbIsdSqNljfOFoCmWBt04o4g8qtOzWk9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x0Ae4CQ4CkPCXnqMZYGsMzSF4r3v8wEuZlXZnDJP2Mw=;
	b=OQMODCj/eByS9fyGvwy/qG8phW5+ZXgpvIX7ujsn1rGn0k58/uMc4l7PNnYU1SI9aC+s
	 8pAq+6CCMTK7UaYqDoyXMKZLZzHZ2HzP5VyhASFae1vr7A/sw7xCrF+M/Gd9mqimOKe3v
	 uYCOicWHkhgCRiNVKnDnEmto8exC924Li0ecNlc4GX5XCAVb1xt4M64ra5jqm31vaexT9
	 HtYTj3Yj7ZAy42SpjA/IkqDk6RrH6ZD38EBcBJElj7L1th1NIvBzvZr3GPQgWT7cCg7ji
	 yNLrzjRgsEH818HfA+gQWzXblSKd3lieCJ7qJSfVox5Pu/HsGNm2fzDdHi0nDvjCz9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FeATOMv0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RUiA05pi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB9D606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACB9D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FeATOMv0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RUiA05pi
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD249r2573061
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:59:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x0Ae4CQ4CkPCXnqMZYGsMzSF4r3v8wEuZlXZnDJP2Mw=; b=FeATOMv0Ryz23/Qh
	RtKmchyBRAMUDX68E/deulG2/4mvnhKQZFKjPVOo8/q+6KbnDaTa2xW1RV2hegeT
	CjGRg6Wigozovv8AOBQ34VcMVIoEzX347YVgDpu2z90ZGfajXQQSgsjged4EeIK1
	MVaTpCwlDWvfIQD6NzZMrZsT/BOS9H7J3hB/hSyk7JZqbE/u0SyWbCs3rLYX5ZaB
	xKQAO3XXDsGpbCmYvCecl1ajvd2fX5X2oyfsoQKQNJ9N1FF8sGBmfAUzewGCfOls
	K43mU9LpDg6QO68M22Olpfc24RPFVkX6kaBKOUOwAPvQWjTK3LyVjIWYu8JVicQ2
	vBTh+g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy4286s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:59:39 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso723661a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343178; x=1797947978; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x0Ae4CQ4CkPCXnqMZYGsMzSF4r3v8wEuZlXZnDJP2Mw=;
        b=RUiA05piuHFaVWs/7eDQWdairON0i6OL1xd2yyX3L4EgX4l7fVgLLM0cA5B1wS1Tz3
         kM0hvUkca53f1AFf23tM6cbgrteulnm7E+1DMUcZk72EtqnoUD329N8vNEYsTsGEzDMf
         KlBvKGxLeUcNSs9jQdFRw3R+XY40lFn53pcoFETu5V9n0+wYmtYvDWcSen4xvP4zPQig
         mhq4DP0ztLRhd0cYEfhxDizvaQ3sCxMYKixhXsUsHShoF1f8ikm2hs2boNpFN3bA8XwF
         wQrgY0/kp91Xs3EciaTTMovYzzKQxopTRqwZBCnHsNw78bVcW8eNxkfvavmVT5sXppgf
         Ho+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343178; x=1797947978;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x0Ae4CQ4CkPCXnqMZYGsMzSF4r3v8wEuZlXZnDJP2Mw=;
        b=I3um8r47iOy8QwYa5J3VSo2wlZGBKXgYZrIW1M8owLApeinxGst6A4rmI4XMiAaYkt
         HjrFN3/UcLRDRClmJAV+5TLNcKAd/xVhq+c/w3mM8ykQ5zVC5G1DwSpG9Zz/FKc3w/Km
         MpjBnwlzFSDVssq4k7ppoMewmSLAc9eaKlVJSTRqmqwz+VJ7oWTbeLEhbUTKETFSIZVq
         X5XvsgVLEqEZVZcNG+tHJGvLugbd89Z0I+hAuRRDRsEdwJXiLcmEzCa9ur8vjZUxy9u7
         jmlT0Pcbwr8KVJRWo5TPOzKoICklWEAGY1XWZYZrgbHIqutZrGaW0mU/ak4rEO/mn6of
         hi5A==
X-Forwarded-Encrypted: i=1; AL+hErEm+KEiJqc121oL63wz5/E2dpx1yVNaquzmahYqMRKUaA+HXs+lxrtiiPI4o3lnm49zteFt4xWHRanfxr09@vger.kernel.org
X-Gm-Message-State: AB4q+uEcvik0quDFQUAXdd5Lj8lu1o7SSJkFkkcfsn82ptGzq+8349T4
	n7Mr7t0QMtAuI8cyeMPusfX1MIPNRbFjWCrWxIbpElO1eGxXXPQhpYeDKJYIW0UjQgNSA+gz04e
	YoVlzYb1TVM9kwAqp5Iwig55eFUbBTB0NwxL/2fCu4iL/3QWObHK+82sSNK5fJe+Kfwy9
X-Gm-Gg: AZFdTZd0Id+8fZMCsOV0qpSOCJdqkY0RrUSr8RMRgyKvUwWJM8Utu4I9gP1ZtE3jZdQ
	VX17N/5G5wIhI1gPOzmce9VnRaGoB0nyPupjCumsuPBfQN9cWezZK93RR7gXAwTeOw8K0Wqt025
	WG5RxTU0JiSojl94JZftb0OKDJdjouNOQOfPe2682/e5UiFIXOyYbhurFtDJHg2l+QL6907cv5l
	qR2xrhn/mgPETKEfFNRoieTphGhmBzO+9HtBYsmnfQHORW1Q+L/77XkjVxs50b5LswIRplY345B
	nw2y3SJ5iOMbfjKH9huinRm8AthQPQB8ZRwsAlN1MHdDFXeH1IDI6C1IzbHAUbmvgEjrW0mYCS9
	vDGKmB7IE6mUpvqAK4l73JX3fKP81QwVpKbrB0KIVcTufMrnm6FD/gF4bd2Qjv3/KVgccC7fWWC
	iQrkXjzbaKhkwX
X-Received: by 2002:a17:90b:588e:b0:3b8:adae:ba7e with SMTP id 98e67ed59e1d1-3b93135c469mr2257811a91.13.1797343178353;
        Tue, 15 Dec 2026 05:59:38 -0800 (PST)
X-Received: by 2002:a17:90b:588e:b0:3b8:adae:ba7e with SMTP id 98e67ed59e1d1-3b93135c469mr2257785a91.13.1797343177859;
        Tue, 15 Dec 2026 05:59:37 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:37 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:28:47 +0530
Subject: [PATCH v7 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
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
Message-Id: <20261215-pm8010_i2c_support-v7-6-928aeadb71e7@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=1998;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=G40CYH4iwYEaCUmAXHMmWkArngNvqEg5cK1OR+l6N70=;
 b=nRp7qiqBhgJHxsqcVul/Egvpc0HKrhc5/Q31h7LBjMFugNkLgJSXkyi/GYzGiUs2Zvawqyd5Q
 B+0iY6NKfCrA7OTZjtkPH7A1Nt8npSRFokgyJ6HD0C9H4m3bZHNgXkq
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2147cb cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Su-V-MYFMjrvs2extU4A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: 9mmkqduLp-KazfU0hfPmba8p37z3AqUI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX3svDdaYHGEFp
 D3gEStbjfZs8Lg+X/A1ZwHehiLWod17fXBiBf9AElCZP7i6086I+9dDGRnfDLUes+JuxbkdCjtQ
 e4Lts+t1vh2kJ8uCue4JuaIEyjz+dxNP1uFtNz1ZIblsko3SCYHgGWKT7rLTorrsxdYkaISB1Fj
 uGVubjza/bwcJ2Y3EwYVVEc+GBHU+bHN4RNx5U7rCae+hUVsI77Ce0m5T/ZTQhUMOBjQEEFgEw3
 fsrBWxzoAPS00+RXD6iKKpkJhoIORUhi7OF1wvCVmtilBpd4qIkyglGDh020vhYjdrJsC4kxMM8
 sSy+hs9vELCwjgglhwuafst1HixiR6qlorgl/HLgLeHC/P99oZcVlOZr7PCoQVL287yLrkQiC1D
 VBAedZ5kdXB/cckOIcg7fYLa3S2jzDyrbP+pu+QJWexnc3QTUlsvwWbGir5aleexWIiCUJjxGx4
 UMsHMvShY7FWhOEIrpQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX/dpzVaxdifSI
 XLTW/FXN5frTal/inUVrVKoQRF9YfhweIO69f7yexP7k6Y3iTlr//+GkS5bo+ZdiUx4xSyLHbRy
 ApBScuBvJXPBotRhxLqgHZdvvxuBwgc=
X-Proofpoint-GUID: 9mmkqduLp-KazfU0hfPmba8p37z3AqUI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Some designs integrate the PMIC with the interrupt pin left
unconnected, deliberately. That of course compromises some
functionality, but the core function of programming the voltage
regulators remains there.

Use an allOf: if/then/else to keep interrupt-controller and the
interrupt-cells count tied together while allowing interrupts to be
described with either the 'interrupts' or 'interrupts-extended'
property, matching the existing in-tree qcom,pm8008 users.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 19db1cec4621..8ea3534890e1 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - interrupts
   - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
@@ -122,8 +121,6 @@ required:
   - gpio-controller
   - "#gpio-cells"
   - gpio-ranges
-  - interrupt-controller
-  - "#interrupt-cells"
   - "#thermal-sensor-cells"
 
 allOf:
@@ -141,6 +138,21 @@ allOf:
                 regulator-allowed-modes: false
                 regulator-initial-mode: false
 
+  - if:
+      required:
+        - interrupt-controller
+    then:
+      required:
+        - "#interrupt-cells"
+      oneOf:
+        - required:
+            - interrupts
+        - required:
+            - interrupts-extended
+    else:
+      properties:
+        interrupts: false
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

