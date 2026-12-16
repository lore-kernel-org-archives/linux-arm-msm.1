Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398401;
	b=MMKwPV/MpIkc5XJJdqI8KG7xhSEv/Dj0jZTqQcjY19r+l5OCPGVbN4HJA01yaCACcyWS
	 tIrxl9MeO/AiDVef5d//8N2uawYL4b9dtl1ja2/xpQLEhAhX53c/k/RV8XTuOvwws3Et7
	 OQwNUCxgPinQjFwTA3+d5bN+1gGxqSoSfHbGaYS1SvBFoE3IfyyH0PTv6wr1sRqEYLQ8R
	 U28Ai/cg5KGwdBDrpTN7jjIt6OwOvOXqLCGIyp4ssWnWGFo+HfmvK58H60IHWbJVOtIMz
	 K7n0Pt/yVZavcBeYM/htFp2+0fNYU56peSh1FZa2+9MZihYKIFrsMCEv3PXcqLkm8eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398401;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
	b=Chm8/c1JPxkQlwJ3YQjVtf5McndKpevch6Q/b0Q838Eb06Ekz9JJ5MOtYFrAyrJRt9gr
	 dcEQldO6/0YNVOTHVU7fA2x/lW+yLhDoxPxIxCCdyBl/btAtssis11GQ6GuHzz/OTqxAn
	 V+YMoiGo97uuG9fETX0OlaxWVzKFAINmgoFMXc0DryZuNX+c6jY6L2NHphZ0upOmyhcZz
	 kKmwabld0T5d4PR9Bckr+C+D7d6AJcbJDcGqnROebigbI5OM9n8/J6OpyPfh9qosbXmXu
	 lsD9QU0p32uDCTl+HM2VoUruidj6+Q1+vdL68lBrwcACG9x6JUFhmLMl2BWjYquXdgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mDcD6zn5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GKRw5Tnc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1273606A324
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1273606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mDcD6zn5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GKRw5Tnc
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bSYs978540
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:20:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=; b=mDcD6zn5B1B4Lw0T
	RHzdI0cEccp6KECYDwYirIZ/IoSsztURolOHocGdnge2o6xdsSR15a2gjjw7iTAX
	rSEiXCQxPmVhn4ffKK+7M47dAx2Z/cm6O+HlsTTkyNZhp+bccyYaXV1biVzBPOUo
	8s6pD+HMV5P4DqUBnEV39Z+NcTnkuGjKVb2fVidt5H37o/ij67GMRJKWKFdrWF/6
	fjy3vllJeAGqc8HWOkyuU64ufk/egrkFUFZCOVsu+c0RL0h2mpdJ3MIVCMohvLx+
	sd7OXt24nOKCWJY9e4qHhQdJPiE2rQ2OQxTHLZOjNotJAH+AMYImupRmQVxBu8dQ
	0Ex0Ew==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn51vh1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:19:59 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so2017309a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 21:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398399; x=1798003199; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
        b=GKRw5TncYkXlLiLmZ1cZEnJ2JltbwGph+8Hc5PEdYR0xLrgbvaUcfHB4Zpy6HpmMt0
         OVL2MLYtx2bj6dTjGkKJEay99cZN72KO6yA33AqdMc838wnz9nsA7CVzl6xuGBgUqIyF
         W8ZhCmW7I6za8tGunvxFajY1QXxDIWSjDcskHx65JakSSFz6MV2O8Rw21Tauw/4sAmcA
         eA4p7DSdLku81H7+Epqg/GrodN5qH5KhseO11R1gCUbi0fX0ve6Oh+P8XVO5zfmtM15f
         sl7g1f8gcbdWLpdY5wtTHxiVzmyWKWkl7R+J/GLwbivTSQO3HPazdy0JWhyNaaF3lZD/
         uuyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398399; x=1798003199;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
        b=lRAFlGXClPlPtcgXph0ZFuIiRVZeSnTO0hQKcseNRC4d0S9BmV0yyLtXqCdUZBDfsI
         U/dQar6MUDgRWCfeLfWqCzW4wFIOhlyvb74E+lnZRynJPLwQJxerqM19RTbbFXdBLx2A
         OMkP5qtVnMqFJYRzuRyllBcnwbZwBg6vlS35d8xlDkujuYp3eYQkALLU7BFALujsuAxK
         qldqAAVTPrF8tiCj5fJIWii9p6DbwNMlTG1HlBuHtABrhl394gwH7HgDbqefjmDzCye/
         lbQ1Gf9fXEpq4FuaiFc0FJyQQjEpHyuKiG4dDtMivu//XC3IoP24pwfkXXvGCIEMHxwW
         8C9g==
X-Forwarded-Encrypted: i=1; AL+hErHMO3buE7s7TJnt1cKAjzPmBR3cFF1EAusYtUeOiG3YWOIt9+bfia6oQ/rmLY/nzIxCBKBAoch1s6Eq2iLU@vger.kernel.org
X-Gm-Message-State: AB4q+uEFN78puSc+QdqcuxPVGeBFxMd1pF9vHKgXa4CAIN664xbXkbxi
	7WJoxBjaOo26EkihsZ73OVhLlRXC9fX6Tlap0dvUdYe/4a8cr+kAcs2GlL7eVGrh39s/Zt663wn
	Z4PH41qZ49wjndekMcdTFNmhjHMrDMinua8h00/RsHlqRe3lAhnSWvPE66YlB5rNSNrxR
X-Gm-Gg: AZFdTZcDcVgCw8mQCJJZ8RVYELiSx4mF4NOP5K3dORp6XDg0UCShMPrpBXt0bN1mdyu
	8QNVxjIcYztSoDOtlUuBYlTJ07XTa8z04DvT9+H9wO/OnAI6e+LKtYAuc9ZzA79C38lM7wTVmC8
	uyXr99pT3pQqX3Kt2E2VcpeuS6HkDRi9kWqTrLwbmpH6lkmtobS3HLNlqqau788kICDx9BeTeEJ
	UXijnCQzV3kNkdT4K4ntOnHzQu1aG0O9hAzFArgi4gy7QlRgPp7UZllPEtAsgGrBRi3f3w1soqB
	9ULxSDHpT9KvcmYuzKD5TJSc0XL7lh8hXKKQaUQrhj+qz4ehTlpndkIdlH2gzvFkYFMoLhLWkJb
	oZ816CBf4xD2pyncXg9qKI020SNHAsvxlmrxyNIb16X8X+HAdcjDHl/ijkpx8hLGUYipiKvfpeO
	La0oFE1ex8X8G6jVYdtbdq7y/TWw+R0RNaZqteV+zBV/WJ5C5R5Q==
X-Received: by 2002:a17:90a:ec87:b0:3b5:e0e9:21d2 with SMTP id 98e67ed59e1d1-3b94c96dde1mr845979a91.22.1797398399128;
        Tue, 15 Dec 2026 21:19:59 -0800 (PST)
X-Received: by 2002:a17:90a:ec87:b0:3b5:e0e9:21d2 with SMTP id 98e67ed59e1d1-3b94c96dde1mr845957a91.22.1797398398634;
        Tue, 15 Dec 2026 21:19:58 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:19:58 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:56 +0800
Subject: [PATCH v26 6/8] dt-bindings: arm: add an interrupt property for
 Coresight CTCU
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
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-6-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398355; l=1772;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=8YhXJV9nqrtrF/m+xABRa57C6bLZu92kznk5KECYykA=;
 b=Bx/nGHr0cZcIKz8MNRVEsqmGOnucTCBROGR/CkLuUHiMUJLVGR5/sUUBEfqRAVnWkQv3ZYWij
 y6HiWKAz5EYAPZInKvoWY4w3LUoW2tZg1Mfd5WF1m4KpHft/8vELeMr
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: LyGUSVSYF4qikNJ0gaKMc84iHlX9E9JE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfXyfREA3Lo2lXh
 zYJAkbqthRFqc47XkgA/nXIHEnszuuuPZfh9z6LklF3zA9JZkVou+KutRg0WzEtgcr/BemR8por
 akeRlZcFORkdTSkwBwhr/uZ7HZaIb5s=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b221f7f cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=gSyxy6DGYGa4b6s9XCEA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX9oqvDYz3rh8e
 kj50MuZHrJZhxo7UucAS9CZjfzt3EJI7cegVryFsgQU1nnREznl4XdEIdQP4ZlWg49klROyWOgx
 JPBgzZpVc4dssbKvvEhg8AkVTc/vfHJgd/B3la+H8VUfWuMVWwrki2A5fXHXaUsT9ppfstkvMcG
 4MHgQj9lbG/jltVNCqQOLCiBS6j2xP37NL4U9eJjXn5UZf9GzzbxGts+2a10/fl3bCrjKcNWhml
 vWZ5cleC3T37NkJeyI5MiT169mpqZ7bZjfptSU7xxpXu6r6v/NEXPqS+06xhb/l8fMj+aQ3ir0W
 88keFkE3tUVzqRRWWRmef6LOEiQYM2LRhWwP9E7suwyrnliIuFLRaErAc6uMakt6wRNEGjcoSWz
 FYeAZs0IWifU0YbKJqbSfWyQmqSvuueXJ38JQpewmwVUZzkxAjUSOoG0ZQoquCshhvZa+syeqPH
 IHtqZMelnqfMECwIU9Q==
X-Proofpoint-ORIG-GUID: LyGUSVSYF4qikNJ0gaKMc84iHlX9E9JE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020

Add an interrupt property to CTCU device. The interrupt will be triggered
when the data size in the ETR buffer exceeds the threshold of the
BYTECNTRVAL register. Programming a threshold in the BYTECNTRVAL register
of CTCU device will enable the interrupt.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 .../devicetree/bindings/arm/qcom,coresight-ctcu.yaml          | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
index 335a8e1a5a9e..91fc195c94af 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
@@ -49,6 +49,12 @@ properties:
     items:
       - const: apb
 
+  interrupts:
+    minItems: 1
+    items:
+      - description: Interrupt for the ETR device connected to in-port0.
+      - description: Interrupt for the ETR device connected to in-port1.
+
   label:
     description:
       Description of a coresight device.
@@ -70,6 +76,8 @@ additionalProperties: false
 
 examples:
   - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
     ctcu@1001000 {
         compatible = "qcom,sa8775p-ctcu";
         reg = <0x1001000 0x1000>;
@@ -77,6 +85,9 @@ examples:
         clocks = <&aoss_qmp>;
         clock-names = "apb";
 
+        interrupts = <GIC_SPI 270 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 262 IRQ_TYPE_EDGE_RISING>;
+
         in-ports {
             #address-cells = <1>;
             #size-cells = <0>;

-- 
2.34.1

