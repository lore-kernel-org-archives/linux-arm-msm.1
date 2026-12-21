Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839628;
	b=O8y7h6+ssD9fzS5K84vSfcbzyhsYqH+SygtkU8cp8w+2f4QxlMK94RuCDsDKFMU9MyhM
	 eMYaH5FfCYmILY2Be/y1IxPcUexye5WVmlLwIVFi96e+o2eGCoNJ9F/l04ThJo1SZUG8R
	 efM8vkhpDlB2EgMp9tfa2VsRVw0E684Kp6gQuNw73Ten2v4qNv5fIOFwU1OH8rGns4y4O
	 suFqpgtgg5Sh3CFFqSMuIs6XGybiNa1Us2zBD0TmnO7BVPedGw2tNYLcAs9p4+kcZq/8C
	 b7bILlYeTqO+RjqxGbT6XyZCjV1E1eFYqH549QA2IQRMRA4+xLOCKK78t7OEgXSwd0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=;
	b=Mk4JcSumqM9tRs75p3UJ8uEaGC2BTFaM6RdaYoWz63f2oFWuNFbQx3MVPaGG6jltFsyo
	 4S12ar5E/btG7z3LJT+9VZeng26wY+5UNHJfwRuuL49652Z2nJgz7jC77A+K1I7pqG7sj
	 fpynxCAbiIINzAmiVqFYYYl99c6G9L7QLdpBVldQWKdGZCF492LXDYaqG9IVQ3ONvqnQT
	 5Ca/KBcL3VqeLceOYEGuOBXCARTi+cqENZILu9YCRJuYlIfeOuLkFdy+SqGBI+XXucAIq
	 dIrtpwLo8E+0QGmafqJ627EgheGNCBQlTeygEMNGelh6sQ61RlEV5sfqTST2PvnhMHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NsYBQUtU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N0Ks1GNz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C1C606BD6E
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C1C606BD6E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NsYBQUtU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N0Ks1GNz
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pbAs2421537
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:53:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=; b=NsYBQUtU2K7lvDrx
	MDJi2Z93AdaQKF8kaWK+vFj2sZ6f2mZjOIgciaL88IbgS93wu1xg/e0TUOwh/TOc
	cdxjF10C8dAZ3MP8TlP+m6WpNOa5M7CXOeIQYG9ynNf1BwIPw89PTrFuAGg9TXK2
	m/mPzyrJKlKrTntARHNeZXbo/AR3eA9DsZ764/a6BQOEtFEpsxIsKGWAIexaJ3bR
	0vc0rzZeTssik8j2T4xNdEoXXnyFjtoYOhwOZ/OlQdqF+iRN3nAQ+rhj/7YHfVT/
	l7/pKeW53HP3kv4ffbVX6t02TtFPTxXcTp+Po/GvXj7hMXbMjXozPDF9kA56qO0F
	L+7hwA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jr7cm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:53:46 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b960b7c547so4077582a91.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 23:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797839626; x=1798444426; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=;
        b=N0Ks1GNzZGoGw6V2XH7/fkl/Agc2wEBi99u0K58hr32IYtgMsZxuawyX/Ke7JlAmqe
         UUBoS5LBYD7rc65UZTpeAQzfNmbTHke2QbB2b54xRJdxvCrDBntQy17kfSju1oHMNrwx
         W3yO5/+2fJC1whXJNRyfcv63/ONBEz7wGr1+sdrUM8HfRr+/BaZCgyy+od1gpI+rfEJ3
         977eY4i+hLJJm3vI7cYlSCuHKcuDt7rX3aNIjuojejauFkz5fkP2pB1HWuDn8woRwZZO
         3MWh5zQG2woTgodwQKG75AnfHeDMubc6jUoCRrghLxmIuLXO/kbssC+vgPW7Wl1jXbr0
         vjTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839626; x=1798444426;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=;
        b=1WDQ5zU41qJA7zTInH5UAkj89NIZta9A1h0cIgj+DMNFqpnFO2/jlo8lj18FLWsoDp
         jkktLbvjqDlt6oY4YiekxOuLXiHL1VYJgS+PWt9CB69OAWP/rYRa2zImRH1qYER/8qoq
         SmfGaYwreKlkqICOPPlSw0lkHqT06Tpz3nYKM+SMoyyllicqeXsDT1eG/tE7MetG0Xve
         AFal+cMhZUjKut40bmj/HZ1FNgp4+OHRMmsjWfD0pM0bIKwDixWwU9svArfJBc48+CpY
         8RfnyWun78cTOmSEybCzLLwQS+xa9YZ9F76WGdgc76ZhGqnnWX/VJPUAKQwlSDCPRLli
         /9aQ==
X-Gm-Message-State: AB4q+uFUVK01bLGVWES8Lst8TtteVTbmQetHlynqvF58FuJg0RsCRooN
	XpnJRyF+2gUOm8f1qStiEPITwL2XGtv2Mrbvuqmh9yp1DOlqgu41IkQxx6MVZbbxZKyGkm4Tjha
	8XgEgZLU2YfIjzl6elFPTye96nAjrHAqFxB0QEzqq5HvqScPgNz1UDgxmbVETV2w828ms
X-Gm-Gg: AZFdTZdc2xBAvsvgi1UmIQ2f9SZVls2rB23aV2Si5es4lRJ9SRznGrNGvxZpkD/u2Zj
	VAImyCTKPgmxS/jc9WVxqNRoRZnArtrnbApx68A2edNyCUUGcTKpbM1vm9jwA5OKZ4DzhG4aeoU
	LQ0NWwkiGaMyL66dzOkTRshSuGXj2z/KI2WF7Bajmjvh32gO+TW1wB4jSgp6VAoVpN8EKGCQQuH
	EXwtvkU0kIJOAvB/vS4HpLQgIN7zD8yoyuWeFKhV+QIfqOF3XQLsyb7OvnW7mBzp2Obm/K/o+cH
	9gk/yXxsWBNiWNigCdGpBTuDtyrAIlvTc1Bo0qn4IAGr7rNxADTDX3gzz7wE1P2D/2Oy/AWyyFa
	2GDVM824sHGvRgTgWY7xMWe8fGlfJOTSsODoXEvlkPEeyR7dFG6tLLSTKETEJ/2Hl1VsazsojoB
	4Yl7Awp02v7i8WXTBn
X-Received: by 2002:a17:90a:c110:b0:3b9:bcc3:aa6a with SMTP id 98e67ed59e1d1-3b9bcc3ab48mr4153382a91.66.1797839626106;
        Sun, 20 Dec 2026 23:53:46 -0800 (PST)
X-Received: by 2002:a17:90a:c110:b0:3b9:bcc3:aa6a with SMTP id 98e67ed59e1d1-3b9bcc3ab48mr4153369a91.66.1797839625629;
        Sun, 20 Dec 2026 23:53:45 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm10137486a91.16.2026.12.20.23.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:45 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:53:14 +0800
Subject: [PATCH v2 1/3] dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy: add
 SA8797P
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
Message-Id: <20261221-qcom-sgmii-scmi-sa8797p-v2-1-f018169fd1ae@oss.qualcomm.com>
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
In-Reply-To: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839616; l=2777;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=I7z4nhoMv+PMqYh63j5xRxc9prI2qZHg9jnmw0aYa3U=;
 b=6J4z2XdvGpWZuWB5MCgBbv2YLKHc4SuVDPHIwwHXJVWpeUIAjZESIUj4WS4M/HzjGQG/VG754
 udvL2gIrRwWCk3fO+Ksop6W3GToluuaxzFASZFkPHQyZpG5r32Czgmx
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-GUID: J6zWTu9gG2LPY_xQmWooUDENGsYw9Cys
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX78Fxqc8Z5Wei
 7bVE3ZNnafN16MW4QCLblb6odVviOvGper+07/f62raAH/bjSSOtw3oOTVNTwZd8hoQN2KQt6e3
 Te17HY+ey3W7K0r4rMF/hlXwkGqEwd8=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28db0a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=cEEe8-twDia8o9xtgNsA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: J6zWTu9gG2LPY_xQmWooUDENGsYw9Cys
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX6gutVWtItxdF
 SkPe+pzQiPa6I0b5EzjfHsHAEnUieZ0+5/VPcQhBIOFS16aaH07x2eIENVr9qs9VCFOuho376wp
 LCOzuQmCSkjnASgtPEIpbmpOZ1Cw+/9DcTcRksWsWyWr/yyCX3A/H/ehrFchkMMc30YIHNtwANS
 U/bmssibXCcpuF4Rdj5OfBI2tBQdNR2vYN1R2OQkpnBnOztbeCvtZJJt1GIkjxvCVyNBRVdo3sH
 BIpWJbiGqNk3qPopMiXnRtinlizVvoXzuy+EhXP0Vq3ZF3IYlwvrLy831gKmTsv7BpOCAnJnIBl
 moHVlz9whfUoZipUvsNWmZqUUf20tA10OTdN4diXnP3ho4b9oRtrXdhgC6YXoUmj3nfwcGDE2Jz
 WeAvSqPH+met62oB9e0Ft3JyZNHG3QHkqUVtFiy75biqyFgc2Um0D9jgFL70WIIn58MH2lGVMFP
 KJ2dLJhr9Iw8Ixt+RIQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210022

SA8797P has a firmware-managed SerDes PHY like SA8255P, but it supports
different interface modes and its firmware exposes two performance
domains: one used only by 5GBASE-R and one used by the other modes. It
is not compatible with SA8255P, so add a separate compatible.

Add the SA8797P compatible to the existing binding. Require both
domains and their names on SA8797P, and keep a single unnamed domain
on SA8255P.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 .../bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml | 45 ++++++++++++++++++++--
 1 file changed, 42 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
index 4cbf1c271440..e98a959f8676 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
@@ -11,18 +11,30 @@ maintainers:
 
 description:
   The SerDes PHY sits between the MAC and the external PHY and provides
-  separate Rx Tx lines.
+  separate Rx Tx lines. On SA8797P the SerDes has two performance domains,
+  one used only by 5GBASE-R and one used by every other interface mode.
 
 properties:
   compatible:
-    const: qcom,sa8255p-dwmac-sgmii-phy
+    enum:
+      - qcom,sa8255p-dwmac-sgmii-phy
+      - qcom,sa8797p-dwmac-sgmii-phy
 
   reg:
     items:
       - description: serdes
 
   power-domains:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: SerDes performance domain, used by all interface modes
+          except 5GBASE-R
+      - description: 5G SerDes performance domain, used by 5GBASE-R
+
+  power-domain-names:
+    items:
+      - const: serdes
+      - const: serdes-5g
 
   "#phy-cells":
     const: 0
@@ -33,6 +45,24 @@ required:
   - "#phy-cells"
   - power-domains
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sa8797p-dwmac-sgmii-phy
+    then:
+      properties:
+        power-domains:
+          minItems: 2
+      required:
+        - power-domain-names
+    else:
+      properties:
+        power-domains:
+          maxItems: 1
+        power-domain-names: false
+
 additionalProperties: false
 
 examples:
@@ -43,3 +73,12 @@ examples:
         #phy-cells = <0>;
         power-domains = <&scmi7_dvfs 0>;
     };
+
+  - |
+    phy@88f8000 {
+        compatible = "qcom,sa8797p-dwmac-sgmii-phy";
+        reg = <0x088f8000 0xe10>;
+        #phy-cells = <0>;
+        power-domains = <&scmi_perf 0>, <&scmi_perf 1>;
+        power-domain-names = "serdes", "serdes-5g";
+    };

-- 
2.34.1

