Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363480;
	b=P0TQfh1A0Art4vwhLtYWihyOkgCqYjA8P78DNLkm4SxOQVlSBNZuanf4QBbkuuhYFgR6
	 R8LDgWfLNzQ0kKH7D7CRvxmosy67z9q0hXycMkPggepSVAFEctv0B8bkFbfj2ud5tMoSA
	 BlCLEDBO+KI2cg+p7g4CtxeKSKSPHoUukXp6ocq1arncv4EnTFO1k5qts+pu5oSyzly2F
	 WqauVI9WFVLJ0mTmAZfraArPx0RGB+TahV3JokOY26Ri6lqH9u/nqwAmNWtp5K39RjUQO
	 eiwQ3bkFi/4xLg1O5GBDhrQSEtfg1KD8f0n9VmDqfbZyT2i+PvuTbjGZQU9gvkCvuWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363480;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=INXBz3MAuxsIB+dcDC1D5/ZjR1EdJAvwxCA+VhF1HmY=;
	b=sLo48kG0jX9zXCa7PI8ZUtWmF44Mm2PpBR+RTQ767gqhsosqSRsd+NEb6GNkDKwxGZm3
	 OQ27XJyy+hCcZ4WscDvFpnWfKPxPTTP1sg0/jCPilsHF1x8RihdOXomugSC3/dg1AbC2Z
	 ZGm4f0OsEaaiaiedrHuAFXBJd39qKE/KHpHENA8/U5FoRX6lqEbtxo1mxN5Zy2XwjqsbL
	 ABJ63QlBYf6/T0KHjT6tRGFBFbftczklHaALvrIB9imOJ/vIEKVVDdD2Ubq0jN5iurx8T
	 Zs9JaXCItdZfg32QisECDBN9t8PLp5WFZWQ8Igu8RcdHgGKV1ryA8LzsU5a+m4XhSsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=knWru3vN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fj8AbFvV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAC1606A322
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 05:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CAC1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=knWru3vN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fj8AbFvV
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45K1Ow1546884
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 05:51:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	INXBz3MAuxsIB+dcDC1D5/ZjR1EdJAvwxCA+VhF1HmY=; b=knWru3vNJEMBjcmj
	RYHc127Kx3tLGH9vd8n3F0CykYLznAQLeTHrU0nF9homNnlZnj87r90PAyed4gFV
	RBBn3jgLCSBzF/DZF+TzXfrIZWeR+/r3jitow7gfi46yTouYneHWRz5shR9RXFZr
	x2KW0NxZ8meayAhZ7+bt/L/bWi5u+PmBEoU9xUJpPkSFP84RNgPYzerm/KaxmOVY
	eONhWE0XGm9OhZl++hHIV1L4HAtSKcniBKQW+8qzNAUUlR+nRcmWTA+Lq/wjWvJT
	ji9cqNy5KdDvX0shi8sFjeX8M/YWgf8ZMFz5p23ffc4/Y5s2ohBivDCqXFPKC7eN
	lLsBVw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8ng3p4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 05:51:18 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so829098a91.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 21:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363477; x=1796968277; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=INXBz3MAuxsIB+dcDC1D5/ZjR1EdJAvwxCA+VhF1HmY=;
        b=fj8AbFvVKbEtuIsCyZXnD8FdiQsPDsHN16DT8MQ2gSiXfaF1w1ZXCirCDDtMraFH7p
         Dp58nUgNH1IVx09q1UdomEMpwkEbg/4QowbHBCk3o2vf1i41TV3yKdKOva4Cd1hJLVTS
         4FWFin7Gt7yAwU4uOsyPpgBamFE23IlayOVZqpEW7iYRVTp4m6Yd/5XzaGeegU1fPPZS
         3cU4vVrlcoEMlAw7GQct4EGefhtic26rZsEhnqxO+FPKiXWchulR1b5VjZiOxKTJDhYE
         CH/8kGQ/woMBNTv7hQxqdqeVAyrBHoPOXYkQJv+jQIEk2pLiQmJq5PUtdyRNPs1gu4Iz
         spDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363477; x=1796968277;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=INXBz3MAuxsIB+dcDC1D5/ZjR1EdJAvwxCA+VhF1HmY=;
        b=dR8yp+66IjfpjzEIWXZUyQyrk09gTYoI8IH0MOxEhH8V89ZovpUbwHmrlM8p2zX763
         g5fxPXM64GyrQaQ3fc54wJcYzeNdCdAI38dRB/Zb2gQYOTJEuFQnaM4RH6MFB7YHbEnf
         9vgluW21UBtUQOK4v1bpKotzSIEAV9Wk/lkv8LflthxiaFTAyvS2UMg0PXktHY8JzwLk
         e0ONdFVU+r4rj2UhC095tyzaSluR5FC+407VDm62Y0cALjxPzDA3Ee3DHCLsXd1VZBbG
         f4wAcvVMXOVDIOETu9iBAuOiLuEZdrHS5QpAAz52b1NtVR8DDamhux4lpCvfBHpW671s
         9tjw==
X-Gm-Message-State: APuU4Z+58zahpVTcgILD34tGmxQ7mmd39MVgrJDKCzNUHcLtuQh9l2qE
	8ML9UHd+4pHuI577WfAPIQgocXAtnNsbIyDFfjV7zjBdJ+vShZvrXyKcHKIYG+sx/Tf6Ak+u5n1
	Lhy9BX0xoioSwj//gn+5KJNOMl0vD78yruXqV6WnNvTKB2RglAgQ6mMWhKCqeBvZfY69f
X-Gm-Gg: AZFdTZfF3t2joXjGc6jOEH3+uoIFJ6Uv+n67Hokma5QYztbdn0cZINS9SgfhabBOuLc
	2ChNdAlFYtGbXTJoASuVBlWnGL6QM0csaxFVgfIeFheL5Aw4A8WWPxgrt6X8FDgxCaE6rzteW9S
	MeXZlIxCuKXeT0BSh4nQqeKOXXKVFstZX3O79mVMzGz6cP2eJArFE278aRJdr33XjU8JgqIrkcJ
	cOZHkBXyQhxTpJo2/CZGm8mms6q6GZOsRJ5TFEicr0IaCtyz5Fyd21tP+u5AcMujdg4K4D1BxGr
	jr8KHHLqYWChIT2C+F87zJ3PhaX37aAz1htYu2EAvZW8YZYiiYTDpLVSkmIXeJKhHubUrb8Voc0
	Qly/i0/6YKEDargbx5aCc1JPkNiAtdqVvRkFZxlSiwF1ilNPFcLLX6XV5gHn2Qa6y8K2l
X-Received: by 2002:a17:90b:2b4d:b0:3ab:3384:1a44 with SMTP id 98e67ed59e1d1-3b5e063eb61mr784435a91.12.1796363477513;
        Thu, 03 Dec 2026 21:51:17 -0800 (PST)
X-Received: by 2002:a17:90b:2b4d:b0:3ab:3384:1a44 with SMTP id 98e67ed59e1d1-3b5e063eb61mr784401a91.12.1796363477095;
        Thu, 03 Dec 2026 21:51:17 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.51.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:51:16 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:20:08 +0530
Subject: [PATCH v6 7/8] dt-bindings: mfd: pm8008: Make interrupts optional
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
Message-Id: <20261204-pm8010_i2c_support-v6-7-55c4146e1bd4@oss.qualcomm.com>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
In-Reply-To: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=1341;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=ctmBmEEISolVZCH4Je9OW6VvzJxryq5edQfZJfZlgxs=;
 b=IHtemtCECS1DibLEianMZ//3TeFoDrc5ash1Nj3BlxNMUXmlJHBSrN8SxfgKQGUxF2GioAfkd
 4CsShQD2pRnDENyiSPv5XxCM0cXNZf7BjyDT0kY1ioPdvh4QLGyjq23
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-ORIG-GUID: 0jAXhjulkC1_TRU_IEAmttXHfpV74BPl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX6vkGlRh9ge6g
 46jI1OOKmEuw6sG/nTFG5nuSjLzmzou4VUEdZGnEQsl26qgdOzsJpSHi9vkLJbU9cAm8i0OuZIU
 2ZJLQXF6aSGzxAshQhRSW5DaQUm4Hec=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b1254d6 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Su-V-MYFMjrvs2extU4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfXz4mNRwxGbl/n
 WOv1AfxVhL96woiLspKQ/XfLsTePy+6Rehn9Gja/pdFpHB+1uhiXjQIXDsEDO5sIIxwghGkBfcP
 dZA3z9hE/bAeoEUIuzDe7y4VQRrM4eIH4cOsYJBIHlpEoM6kO4Z8hOtRBecarjeSBYYTzojn99m
 cL9mxnqgHRl3ap6uKVOsXqzdNyW0294zp+YB/N85HwhWAlSwnm2n+vZ+VPYfmZSwA+YZpp1qcz6
 UPbnC23w5WUFVmu8wh78l1pFY0vzQ9MCG9mLV+TWW+sKgOPiCdVJadC44mM/hZCAcIxNauGBwqo
 bUGVq2Nsh1mdYi7MBSEckiTv+iwWIQQF79dSURWuVMagLuZCs7Fp35ozOxIsZKyf7DmCCOuJz+e
 VjjlHiYDtvRxFqP8k95FzcMp2RWsMZURIiS4tp52WtjJhzienpB16C+40gw+QxP0Pmw345cFh77
 QHlgTfYIvq6Ga2R+epQ==
X-Proofpoint-GUID: 0jAXhjulkC1_TRU_IEAmttXHfpV74BPl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040023

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Some designs integrate the PMIC with the interrupt pin left
unconnected, deliberately. That of course compromises some
functionality, but the core function of programming the voltage
regulators remains there.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 64d4e26d16fa..e6f2f1a9614a 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -121,7 +121,6 @@ allOf:
 required:
   - compatible
   - reg
-  - interrupts
   - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
@@ -130,10 +129,11 @@ required:
   - gpio-controller
   - "#gpio-cells"
   - gpio-ranges
-  - interrupt-controller
-  - "#interrupt-cells"
   - "#thermal-sensor-cells"
 
+dependencies:
+  interrupt-controller: [ interrupts, "#interrupt-cells" ]
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

