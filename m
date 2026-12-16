Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408233;
	b=kOCkTGkhOKSbAp4UdYJ8HO8hDrcbUDJ630Vkhb2BMna6TgreOUJ1+MwR/vCmrh4okvwI
	 OhbW1u0MRmYseh/z0FuZQ3B6CF+CIwv/PbILVhdM2iTb41q7wLGsW5cSNuq6aEmJZd/UX
	 mhIolDfUNIaOPOs1LpTYR2Lkp40kxE9gjENgh5Kw4/C9xVkTctGxEQELuANiXKMOswFzP
	 qRsukFVvGB+jr0XYYPEYz95qfMaPEKbL3eQvlAcwa37FLIQtX++uTPbIj9d5di6rUAYFo
	 0nczzxWki/Nh1FbZVfRK3X7bxSd+kaD/M2oqpNPkURWiHNzDuKd56EunRBBE69lqAwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408233;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rgfxun2Qp3iuRz13yFVgrN+8700CX63E0+H3JIhASQM=;
	b=BfUPrAM1zXbFTWc1oRU3uSYv4183a1MjqtlIFE7mGGt72RCfzre4FtxK5e1zt5/oIcWk
	 14eMvrYawaI6cYKDyBFWVcSu4TvmA8O1/PfaSJUZn4NMoU67gODpgPM8fSe4CvXkSuYQu
	 CQ0EDt95HHG25YpGJlRnN8NT475LMSupDZ8eLwYXMlMcs69Zto/7Uam3koS6FTNKNjJWf
	 e6XcM4w/FRESQHztaLAn2Q0FVM5y1aNmRrrx+KZY6AJ1DX4HLSq34IPOtemGLRjmacC9a
	 6Ggob4GiwlGHoTY3tqwiarnUerpcGkNc0TfVkllU6v56Oe6hNSBC1Jv7ThJhtInZp+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n2rj0KVD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QZT/2W1b";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB25B606A6A8
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB25B606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n2rj0KVD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QZT/2W1b
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7lar71573758
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:03:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rgfxun2Qp3i
	uRz13yFVgrN+8700CX63E0+H3JIhASQM=; b=n2rj0KVDacTYuBmIKVv+xHFzxI3
	CSx8cVhBkLC2RD/+Mf0LG8W0TO1ssz+Kud/uwOBL3JXDqU5OlhqJ6ueB5FhR2PzJ
	djoLngZC7pBEbjYGadO/VhQxYkaZ2UuYpUejP7YQ1SZiQXessvZjcFwl8376Fvt8
	NJjKDExaSx8bH+G5U3nwau6YA1bCLKVHN4EGecVWmgAVzu4EDj/7Xc/MnHFxA/Tp
	W4ZyI5S0CNXRov+i2k/1UvByUDSxLJrBVtK6WStjNSQljayJGmyx5nEyVkvWCAlF
	s50mnnN1pL6Q/VFenO5pwk3qnVCM/KLG0z9hb32nYaFkK0VaRqnchKS8NLw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8up8u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:03:51 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f03d4c196aso1425699e0c.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408231; x=1798013031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgfxun2Qp3iuRz13yFVgrN+8700CX63E0+H3JIhASQM=;
        b=QZT/2W1bX5eyHYiJEQ7SOLQv+zwCTPS6AJCLz3S4qAK2Rj7KfzwajRnHWCakDKhKgE
         XtMwmAzl/Vo3UvaL2700Ba8VaH5plTb+fSB45Wo7aggg0mF899FM+tLf/kPyg8tK/yUi
         qDh/P0Amrs2+m7H52k03w5u+pzK4+3/m+daKqiM+lf84VluGIk4dWIKCNG3PQcYL5vwS
         TC3kG7UNiOo0vgOkqYeEB+aJpYA2oWc0kCCnGnhAnYqPgZEFq8A88oeMz6Ccwe8K4VPC
         WrTLJkWXYTWhJ9ZCZZjwqyZwQz1rIX/1Gzo3DW+wB75zf0UN+fb81EUuYQSkLDT4bgeN
         ggnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408231; x=1798013031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rgfxun2Qp3iuRz13yFVgrN+8700CX63E0+H3JIhASQM=;
        b=Pa0VJUQf7sQ8ARWAl74lKbi1zwka/78kGmwQ8oKaR/S4+QU3Aye+VcM0L9XrnfKbID
         1ewFFm4d4c4iQN532wdueUEeRYwWOjG/Ci4lXHTpYS5PXwYxavDQbzDeHISZdwawRkbI
         Mj8eF8UGwZAhhBHER1Mtr4RR5CvO6dVSZsuOSkKgkxI/2747qit3WR6pHarhhoYgRuRh
         1mRrbUfyqW3fcrI93bMPZGjXorJRt/Rhl8MKWN/6NM+W3aNPvEpzUp88oCwKvgY29RZL
         LTob1FZiEcoeEYkSm/xjJ+rH6LtIw8RMSTa8PHSd2dZ+ti4l2hgM9AvBLDH+v2iBq5Qm
         +N5w==
X-Forwarded-Encrypted: i=1; AL+hErFa4BA7l+oErPmcZJm/DTDy1gHDNqMMtaiCKfxnCgU1RXtoyWuWxi0MAO9RQbuWzphLII7wbCG+NeIb3bnw@vger.kernel.org
X-Gm-Message-State: AB4q+uHcnFLZXVsZavPVZUtkey7I0nzuwYInp6CZ41etpt717h7GtYkK
	LPrCaZA+sSR9LOfv5O5VQlPJBncB2Km+9iTBgRbrxi8C7P/d18JpYU5Ho7BHNEjWVdOsiYYcwek
	DFLcX+K0+8clDrl+Xceuf4J2PVmsX0tNV3khyEVplACZp8CJTH5ZHsYhqqldAGiYAh+1M
X-Gm-Gg: AZFdTZcSiRtfflAOkvqzQDK9eKyy7n1Zn32IkZaf7qYbiBk18zlk4X3i4qoKQvqjF02
	PGYbZ0xWta5MDXuBum25BKO0eM1UEtaMQSsRgl5VmK7pPTcPvYdu2PFQiv04t2Jl5yIYDxBJTcj
	2NhU8aCRDdH7nj0hxod2OdpRWqRKoXTKGPrzTZZ43uejpDotD/VSXnUfcoFJ2bgeRFivdNnrRsm
	fG4pI+Gif/M9ygW9oyiBiLbDVkWtt9F5uMsKSdPJOUSls+RlFsLqoxe02BX20h755rr6CTUXnaK
	F5ssaji4HLwoWZhnkoHerNJ8y/B1iWfGaZrrpp0Kon3qr0Wk9xOvwARt6tPcqgxzyBPGngwUhhI
	I4TlkpjsAM2aYhM51bt80elCIqiCKAZKbUrUmpYjG01vSkRJxeZ4QYT+xa4Na0t19/PxvYs7YD7
	0=
X-Received: by 2002:a05:6102:8098:b0:7db:28b7:b059 with SMTP id ada2fe7eead31-7dbd22f27ddmr284086137.10.1797408231108;
        Wed, 16 Dec 2026 00:03:51 -0800 (PST)
X-Received: by 2002:a05:6102:8098:b0:7db:28b7:b059 with SMTP id ada2fe7eead31-7dbd22f27ddmr284077137.10.1797408230663;
        Wed, 16 Dec 2026 00:03:50 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:49 -0800 (PST)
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v6 05/25] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
Date: Wed, 16 Dec 2026 08:03:03 +0000
Message-ID: <20261216080323.19893-6-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2245e7 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: z8cIdUDXkRwYfEKxe6pljTwpz05cPgne
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX933nF2z47D5K
 rsrHi3VW6bsrjni0yBFixjgxtg0y1910v2ms1TukJrvrAU1t9gRCVBqu21UwKnI/hlK7Fe1qtNx
 /i5CF6XLGLsjVWjsASHf3m54ITaEeX4=
X-Proofpoint-ORIG-GUID: z8cIdUDXkRwYfEKxe6pljTwpz05cPgne
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX7j2SiCLhCjqH
 7PNWQyP2wF6LuEde39XUFq9/HZYQE/J1xFu8rbCaQijeCU9qgaC5fMY+rcHsnxm/h5WU0+49iQg
 omGWCLfVnIl2lGFGFHspYC0AJjVGbik/sprkzlOSYka2Qt9yDmKHopw/RtV24Ud9UdpuvPG0MkC
 kOX/X5EtgUXmMmKzivhqhO7lOMt/7iCxnWKZx964std6BU0tAsqgogAUDSsJjrMAUkMH24TI8iX
 47aTvOMWqraksbpEuwMnKzuvwZLwOwaJuNOLgEsb63NBVVzDqOEkml+JXKX66GL7GLcL6Rk1Mrb
 LnsdiofDt0bIFq8hKzZUBenUn2FmC2TGpGahb8Mndvix/HdPPesDQP8WldDxkmtV9awwafc/9LI
 pkn0Tj9hQt+/BHYXET2QwZJbt74cALCk25jVmxSdOCysWIZmqre2kjkEl+GXagVPocWcMPXCwff
 8S1RsnBOqlZdYAPBs+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The codec now has a VI sense capture DAI next to the playback DAI, so
boards which wire up speaker protection need to address them separately.
Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
boards which only use playback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
index 866c5e780fb0..42ae6d60a874 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
@@ -41,7 +41,10 @@ properties:
     maxItems: 6
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
   vdd-1p8-supply: true
   vdd-io-supply: true
-- 
2.53.0

