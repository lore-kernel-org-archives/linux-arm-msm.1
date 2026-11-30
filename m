Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074500;
	b=MAUnlG95HgbeXPhMKOtVfnvk6xgQx6v9TcP72ohiR30J0vZFfevZMFriVRuYjFI0vQoo
	 hgY/3Bx8XuiSufWE+bfKCBI4TV2F0FXKKdHWoG0x1wpxLpE3VJwEZJPiWIChBxewv7qFN
	 TUNITJPsCB9dPYltT48jXBvP19LMfCmK3bmP9re7RM8/XJ7vQNLVidXGQYFeVunTlOfmg
	 RRDVO3XDl/scNqu7GBBWaY3QS5cQYB4y0kZtTp+IrFGJpD/OYAOZSfTYNjlovYzQtpgDg
	 lR4SA7K+aS51BGef5uTKjId5xcaCLROSSdBHj2uWwOIn7qf7kHp7hTYOvVf6OBNjDLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=krb7fmuUodjiJSG3ATYhY+MaKfXPOyJBny5/yJ1tdG4=;
	b=KIVvuSEUuK/zRqX/XqNQNmmZkCj72THqiSNeH3EHIn57kDDy6CsyqzECFllrpMiMtpDp
	 PqybKCQiEk0L4XoAULFjWIIHA+UpSA6vWMAEzpztN5zN5NuUfoYVUaIG6q6NeGnGxOArW
	 hYQACpKR8jQLjxjOXqeH6bafpnKFPioUdU7fEAL7Bhcp+S8L37UlLjf+Ph6SblJGE82Z8
	 H68f1C6xGt2ddtpSa2Uxqt0bKDh6yQPQBbHPPMTv8kAYF7Gim0t6JJyjDswMKTpNW9nvD
	 J4jpEDrrDdlSIaAifIAZruEobrMj5V1dQbwRWSB9zT/5ZSz4thFSLK1AqDk708nD09Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RFdx952F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrrwCIgL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B177606A330
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B177606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RFdx952F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrrwCIgL
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQKNq3838630
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:34:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	krb7fmuUodjiJSG3ATYhY+MaKfXPOyJBny5/yJ1tdG4=; b=RFdx952Fd6+rB4VG
	qBBouI1yAF2I8x1/3PJcIubCtTgNFfjuY4/xlcuuJmkhMRqGV6gnpl/XEB1sk3Aw
	OYtYH66eYKwEANwFDJp7DjPXtJTcNkz3nCUNlBRjzMvc65UXJlH4ro8zBpeEQ6bB
	FVMJJ0lByIeV/5oUWkcr4wW8wixm5JEK55HzDrFDUazlfgWCqhYzFuJYq9enT49a
	nNJ8YZLBJ+FCEcL7NPRxdVy4YMjx4IlUlX2nJxuqFYREZKxtRosN1OqXSVT1SVqe
	tb3AbaDwLs82cnzWe9d4Pa0J89euDUwOd/SGTE72BmE7gGbxcO/GYM8I8PYz9Bzx
	0XvZ9Q==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0twxa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:34:59 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so8289272eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074498; x=1796679298; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=krb7fmuUodjiJSG3ATYhY+MaKfXPOyJBny5/yJ1tdG4=;
        b=IrrwCIgL9gFQlcbMs7VwF2tu5tWs9gwshrC4C7LhRjMkTCr4+Vr/8U/0y8Lv5vSj5i
         pYfQ+CYcVwoBZq/En2V0Ed7MQ3+qut4pieOUdL3hkzqZgXLxp2XMtVHJZXMU2RO8HB0i
         aVjJv4B59xP8ni93zE7mEvGMvbMvxnh1lBHpr7upi22DA3fJAPKL9JUIailTSP5iF3JG
         EDAGVi5DEJZq4K9unzpMuTgnKT5kdyP9x8i8EBHCLLOFwHvISFb25JLibFhBzUbWrSNN
         NWv6leFkeNFJj7NlNtbWELZN7VXMLKhX7xbUDl6ueXNgJchfZ1DlzYPmYAaqKATJACRd
         stSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074498; x=1796679298;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=krb7fmuUodjiJSG3ATYhY+MaKfXPOyJBny5/yJ1tdG4=;
        b=ycsEuNl+HM7xHPUlYWV5CGIMT49KCSJNn2appsq2C5VMDfRzOO+2EBu2YkcvhNu9Mq
         PBJlf8V6hLucXzeYTk6N8e24a/mIMPA6kS7jEh2tjt2NkiSf4SaGpXSlExMoX1YWWAY7
         2mgSFmdJZ/6Y6/dr9I4C/nB0+PPH0WEXwYXDoR6/4HRzWkCOdtXhxp6WO/rENZohHnQp
         RG8+uzHHYKyXN1DBcBmT8ceyaAcAZwgi+7VwMuIibbGtaxUpxoRHfjicic/rfr29RhFx
         lwFNCxmgVng9/7K4q8jgg4OgTRSYkzjuDR0LPqI1Y9fT8PYe13jNIGOJ9E/0o7sNosho
         xrGQ==
X-Forwarded-Encrypted: i=1; AL+hErGz3zcnReBx/psrVJdwPSAw9jznicKAggW2Xd9ufmMiM1wXAVdDjC4nLuoDm/nyDnsoectrKB9c1PXxQvcc@vger.kernel.org
X-Gm-Message-State: APuU4Z/UzFWuXCnFyexXW4hWDCmseb1CRTXaSMhklzmJBKwdTdkdpfP9
	jFEijKUK0s8fgfMWvEVFaweZfCtE4GdYByZXsvvR96N0HwKbrjqxy93IVCyoPpehJPCVriMPqb1
	7KhCYGZRxBdQf/eE2zj2BZr1UaX/YH9Vga2druq4r1QYGmAJTeqt0snlbs6gsWD88djY4
X-Gm-Gg: AZFdTZe2CQj2RV8FuDzsP6R+kaCK7kG828otY6N0rIzqx8ZAG6Rk/YdFUALx7q/iqPK
	sTOyT4dmot/c65IYMTJFQ1TTUIXkm1mEjduJa02bbJw6KnQQgbDPknpyUBYV5dSzhs7eyHKGVUI
	JE+PjYPPnX0lHslh20fkeQo93V3Y+NRvm+OpE+UFSu9SD8RCErK8D1pRh750giApY2ROZCJPArv
	n3RmADYszBwlK7qLfa4cToY3Sj6Us0yI7lEtcV+l11X16j7I3NpWb1vLKHAIjV0QSD6lIJhbevL
	5ETOt6fHNb3DOakkDQEdAioawoRaOJYiiyckVKpM176+AyijcriXjwabYyqqSDPgeBrNG0BzjwB
	h+DDlV+sTEYfmGfUrs0YFPUfJK7TM41m08MXa/0LW0TC6SQ5jamWk8NiEdrcauM5zzltjebgXhN
	jNKqWsO9etgQ==
X-Received: by 2002:a05:7301:4d11:b0:386:c666:ec45 with SMTP id 5a478bee46e88-386c666eeb2mr17952686eec.12.1796074497885;
        Mon, 30 Nov 2026 13:34:57 -0800 (PST)
X-Received: by 2002:a05:7301:4d11:b0:386:c666:ec45 with SMTP id 5a478bee46e88-386c666eeb2mr17952663eec.12.1796074497381;
        Mon, 30 Nov 2026 13:34:57 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm26852218eec.12.2026.11.30.13.34.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:34:56 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:04:01 +0530
Subject: [PATCH v8 6/9] ASoC: dt-bindings: qcom: Add Hawi LPASS macro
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
Message-Id: <20261201-add_shikra_support-v8-6-5e56d0ad3810@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
In-Reply-To: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074455; l=4456;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=Yb1guXo0ANkaEl0ZdR4vtuSrFrOJA6BMksXgtuJBYOg=;
 b=UdNfBzcj5cSAz9khilRj3fz4P9qh1e4M3EPHZbJg1KsOsM5QdHjYsjP8KiKKLwNu/rwEgBI00
 3bGp3t5B4nQDYRrmEfHynTHv22BzKa02/rAbfQC5Iz87zMJuGTRKNM9
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-GUID: X9MQugEY1QJyAk5aMWUWqmlISH6iYMLv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX4HvqNl1P8qgr
 yNosc3YBoNllgHR9zg6JR4dowOk205WeQcVixxm+b7wjszqivdz99aOT0/PKgCkxsR3KsLEt+ue
 +4piEJ9umeJLyVDyksF+Xq56dsfAjnk=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0dec03 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=QKLxUzbeBypczxc0BNYA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXxkCsi2juQr45
 jl9Th2DVFw7qL2Qlpqq6o/essMXunBooCYECsp0Mh6GROENVY07oMlom5zPOeuEvg764ce0Znjt
 hDHS8+W1tZZNbT8e8oJw0yYNvVCb0iRvgbMrb+0DT41i64kubhOP7yNAyI5RSCiie5bATyQQRKK
 Qsk/6jCmggASl/eVyJBAqG+WgybXMDo8O7F1KZ/kZmWmDSPmYXNzxsgOZ1N63fjjOOfcrvLkD6I
 4X7xOb7Tnm3X3Nn2TK20WaIXXFjl0Iv1HPs3D2fQ3NbADfTQhfzyIkwNkPI7dYzMSkrYobq0F/7
 +LZp2ooUsF2twTHBWIis+oJP2l/U6zfZBWD61ckNN04Gayb3HE48peF8gDW2m0BQEOWzrYer9Sc
 YlOfb0JfYIt1yZW1N8YnApbrmcQ88FR6PdMuKjUW2oFBa8BsiPI+EXqHplyMl6JDP0SAeEeq6Zv
 NHi2r8UdVtdzbc0dy1g==
X-Proofpoint-ORIG-GUID: X9MQugEY1QJyAk5aMWUWqmlISH6iYMLv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Document the RX, TX and VA macro codecs on the Qualcomm Hawi SoC as
standalone compatibles rather than using the SM8550 fallback, as their
clock inputs differ.

On Hawi, all three macros use an "lpr" vote instead of SM8550's
"macro" vote. "lpr" is the consumer-side vote name for the
LPASS_HW_LPR_VOTE and is distinct from the LPASS_HW_MACRO_VOTE used
by SM8550. The LPR vote is shared by all LPASS macros on Hawi and
Maili. LPR is the vote to put the LPASS block into sleep-disable
before accessing the LPAIF registers

The VA macro takes an additional "heartbeatpulse" clock sourced
from the LPASS VA CSR rate generator.

Signed-off-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 .../bindings/sound/qcom,lpass-rx-macro.yaml           | 19 +++++++++++++++++++
 .../bindings/sound/qcom,lpass-tx-macro.yaml           | 19 +++++++++++++++++++
 .../bindings/sound/qcom,lpass-va-macro.yaml           | 19 +++++++++++++++++++
 3 files changed, 57 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index 4dd3e4be8051..3cf1ddecc7e5 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - qcom,hawi-lpass-rx-macro
           - qcom,sc7280-lpass-rx-macro
           - qcom,shikra-lpass-rx-macro
           - qcom,sm6115-lpass-rx-macro
@@ -159,6 +160,24 @@ allOf:
             - const: npl
             - const: fsgen
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,hawi-lpass-rx-macro
+    then:
+      properties:
+        clocks:
+          minItems: 4
+          maxItems: 4
+        clock-names:
+          items:
+            - const: mclk
+            - const: lpr
+            - const: dcodec
+            - const: fsgen
+
 unevaluatedProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
index 6f5648a973cd..5198d3bfe110 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - qcom,hawi-lpass-tx-macro
           - qcom,sc7280-lpass-tx-macro
           - qcom,sm6115-lpass-tx-macro
           - qcom,sm8250-lpass-tx-macro
@@ -147,6 +148,24 @@ allOf:
             - const: dcodec
             - const: fsgen
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,hawi-lpass-tx-macro
+    then:
+      properties:
+        clocks:
+          minItems: 4
+          maxItems: 4
+        clock-names:
+          items:
+            - const: mclk
+            - const: lpr
+            - const: dcodec
+            - const: fsgen
+
 unevaluatedProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
index eeefe2171c57..c8392bf7c31f 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - qcom,hawi-lpass-va-macro
           - qcom,sc7280-lpass-va-macro
           - qcom,shikra-lpass-va-macro
           - qcom,sm6115-lpass-va-macro
@@ -188,6 +189,24 @@ allOf:
             - const: mclk
             - const: npl
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,hawi-lpass-va-macro
+    then:
+      properties:
+        clocks:
+          minItems: 4
+          maxItems: 4
+        clock-names:
+          items:
+            - const: mclk
+            - const: lpr
+            - const: dcodec
+            - const: heartbeatpulse
+
 unevaluatedProperties: false
 
 examples:

-- 
2.34.1

