Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548142;
	b=hx/C+BUtYFFRIYkx5L9UiSwO6n8f9SEf8/6d3DjMH9nQP4wXg5ZKWIKXfHLXoJamEC0n
	 /S67I+PLJHN+mh0DssptqEkWDCk9ySlG/eNFkPqBrJsnsfzttaSqNYWIr2QF9OTacXBYX
	 2NBxckBIpy+QcJNbwjfySpnSiX5fF1HU2LT9/vdZXbvnFdGf6vZ3SRcyXccM1+6QGZlIA
	 D/diPBhAskprXuaZw3Ca71zRSuwgVpR6+hphNNfcjhMUbPqWDvEBUwyslsNVBx87OP71U
	 HZPC72sw7rWOOAcM7c9GV8EPcjAKDhH18sHkM8JqEc2jRnxx4q8LihMTJ4z7xsK3Q5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548142;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PXcKmdqXXDo/IYpz8BZ/4hEC/ihnkzrFWPEVTrUbP2c=;
	b=4NNVdXxRKTmtO4Gg9//VJwDhoVxHW5vZge3UoPfMwpDTUFc5Gb4WJPlJZszdVlX6CMTn
	 PM/2iLEiKRGB8tu7QoximRY86fMAX8PicctgjQT/71hm3n2IMnfhNHgVKnSJOg9yr0Kkf
	 mTw4Rf+asthRo3ui3bUrYsccNm2ECSheEfWX4UpOwzZbqD4dXp/x0HsHSJJPnxZPuNC+s
	 lj2QpHtV6VLzKWIKIyEw0e+9Xx+ocwrMMA8MKIYPlrFIo+JEhjW6q/7JQFkQWsIsSZuE6
	 os3W95Q3luESVApAtwLFm2ln3xqZbymwqKE6trOmw2cMlGLPgtBH6scfxsZXnjP8mXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S57TOqsq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YeQSzbLC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6E0606A685
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D6E0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S57TOqsq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YeQSzbLC
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkotT4018563
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:42:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PXcKmdqXXDo/IYpz8BZ/4hEC/ihnkzrFWPEVTrUbP2c=; b=S57TOqsqz4ZitrQi
	sZt4rCb6xC7EB2fU7fAgnrxCuKih2v3NQ/GWqEXiBt4wWJ9NQotGTe5sDAfEEtDn
	mdWOmldNYHQ8UYt9BgyVS6rwmfatz7MoczXIi/B0w6duhHz0gZg92z+v8YNzUNac
	RsXZ3qy2C1UIrbAi1iqCoUQN+LuVSaM8Bnkn0LDNBCgEYbhi7boRRnRqWNBDR7P9
	ymKWUapmcNxbohMJga1Z51wbzQ7/4rjVgzJP3NX+V14sKomywc3SkUAQct8pqTDt
	TbU8Mgnb54xSvJXIKIsROhStU5J/NuXXRrEC25C4P+2WaRbMGG6rXHqepq8G21Po
	V+jdKw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4justrbacd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:42:20 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc7656575bso2540339a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 04:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548140; x=1799152940; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PXcKmdqXXDo/IYpz8BZ/4hEC/ihnkzrFWPEVTrUbP2c=;
        b=YeQSzbLCpY/tNMe0wH4r7+aQVTvUyXqe+Cg8MVPMdh0/O+tXjtGXejjuvNh2JBbZBb
         4w+k3lW2GTUPnqohveRvWMxlumFjUvUsDba6bhDgBuwfyjQ79HV+dyVJWtc9o7nNxhQO
         47PnqxmVcco34J9t0dLifpL0ffCAUpHzT5HG2+wDA5Sv2oaXxb2QewKZcNa2fdm4Gk0I
         r8QrAvIPaB+D2g9d6kkhxBSDwkoQEmyjUKu/vjQv43lRHWSbBwV61wCE80ryIWNIMT0i
         wCRyniYcYNFqkY+oNrsEccKGscBGavcqWAkxeGjlKOUaG2o8g/PvNlF4DvjTgsydGepg
         qZBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548140; x=1799152940;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PXcKmdqXXDo/IYpz8BZ/4hEC/ihnkzrFWPEVTrUbP2c=;
        b=iUzz39Vaxg9QDg3O/+EcBW2oW5m2BZtQL3Xw1sbukOckQAyJVE4p20qRrGYrpetBcx
         kAk//PDQNPmjqDGBABU64afhZol4RnTf8zJzXm/KnccGq9Gj9hcSMF3UcY2hvqZT3Gbi
         kj5bss0n5farf8Oqib820ScD8Sr9Zh9bNsLrcD86hvvc3rR+RupSfZ/v04bW4FEHZEoR
         uxo8Hr18HW7aaULHbOr7auHS9D/w8Td95hOl7Nrlxk2/yAzCdJY+HFJ9pN8uTIYRMI6M
         1DELGfUk3gqxuK9DbCURGkq4sDA+YzqBXHqB+TLdw50/NwHxmbcDEdUgibldexo/i3fp
         TvYg==
X-Forwarded-Encrypted: i=1; AL+hErFi9UPBgwLf0owUfWa2foMLpRYhdigpmv3exNS9HoTB2HF8EFBC4b6V8kW0CWV0ChrAiaLD4D646kls8AaA@vger.kernel.org
X-Gm-Message-State: AB4q+uETupDlVq6y/UhZaF9NKiLUPGVISecVpcURiWmp1JI+bWvWLReR
	ItPSzunHwTde0kh1xaZN895LwGr7wIsFlJJ/WqfOJlNBBhpuBVYSttB7LzcElFU+tOeHJqu5tMu
	M2LZz5sYg+5LHc9WergxgTzbWPhn6Pp28DY1+3/GAJ6jTF5ZjzU+tzqH0HqvEdSiWrzuL
X-Gm-Gg: AZFdTZdKNaQ3/1AIe9lgyuHnhLj0xmhSJ1uifXQwRRNELqCWhPTBCSXmnVaH+LOJOc+
	AqjBB2tp7hOWa5ma7anaZQN2JPDdJ4ArgCwf5fVBRfPCDuUAxlWVo6iVn797k2sDVCCvjZimF0B
	l4GPwRLc47zJ0sUC2lOBS5h2/853gNVyfy8Gshgsq8fR2v2QqycI4A6RcB4uDNEPOtX1hXzC6Tm
	nlt2zeQblwp1NI5WK/GRI6jd9FjIVQqGODMRR61ec7/8cHwCW5vGLFaSIX7xNNaz12qs6HICVqQ
	FEe3/DPvWwdcP5a8az+rlx0V6/6j/mLio2odPQGK+mVJveZN6WssNBc6VxV0acw6JOgC6kkxUzI
	OTqEL7q5/CzLH+N4mBVEQJ+ZomkUBfKg09ElOJXCRTFMMBFWttc+0hqersSYelZIcxEZ+bjJi/5
	GwXj+JCTg+fFJkZw==
X-Received: by 2002:a17:90b:578b:b0:3bc:2859:d807 with SMTP id 98e67ed59e1d1-3bc2859db53mr11508249a91.30.1798548139793;
        Tue, 29 Dec 2026 04:42:19 -0800 (PST)
X-Received: by 2002:a17:90b:578b:b0:3bc:2859:d807 with SMTP id 98e67ed59e1d1-3bc2859db53mr11508235a91.30.1798548139265;
        Tue, 29 Dec 2026 04:42:19 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:42:18 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:11:32 +0530
Subject: [PATCH v10 8/8] dt-bindings: mfd: pm8008: Make vdd-l1-l2-supply
 conditional on LDO1/LDO2 use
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-pm8010_i2c_support-v10-8-8aa52effc7c0@oss.qualcomm.com>
References: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
In-Reply-To: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=1690;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=zujWA82LHDgkrMUIUJ+m0ROglEeTr4CJ0fdz/qw5QVU=;
 b=vBdXkNOXNshsZFdbebpOXs+1xIMcYmb2V8Fl/xgryvD5w8mKFVgSKV9AB7t07e3taB1+TT+9i
 by0m0yJyDKaDB8cm1r9lGF5/O6tSNZfFqEJSEDKvLYssNijw1EASblR
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX1ImmPj8yqvkZ
 p+4GNcEq6Rz1Ex42qriGMuOwEOmDoInvW/N2hZgiveE3bg95AvVestw+adajipRr7s9r0gtrJnG
 ICka+adalsVxlcraT6RPWwLptVeItBc=
X-Authority-Analysis: v=2.4 cv=OojaWC/t c=1 sm=1 tr=0 ts=6b33aaac cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Ob_ApYZQ64-Ihhx3Js4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: AuwTnyfHoj2KgHBuIMBvfh4PHkSMiHBK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX4gpikyVR9JZv
 x1fPlqQPD5/5LmQx082xB9z6CtIbQoOFe3VFFpq7mcUsbaHlVNk6Fae6t5l3wK9o6DAxUMICrrF
 UXaDdTXsEMdUx1B5Su8ZzQpSbRoIIiTqy7xPCh/LEycyF22s+E00nMAj/bj0QYgGZ2D63tfYkQg
 3w3pDtmEfBZbxYYswPan2nXPB1DhGqhMCrcEJhkyL4Y1mGl295ZQc3JdgFaWUm5mhDVreDYiAm8
 X6no4om3vKOPF/gTAEj1dxquNK08yh1utVG4drdEZOP/mvoxgtM3kn42KjuaoLMw6ZK9gNRfDlz
 6fatrjWcAYgm3ab718iSKPUml5Wu1zQnzCAxgpTeSQPlFOPih45z4G4NpO37HrSuw2EZgIRLb83
 nymSRF3y8W0xluXFUduy28HBuZVf2IT+EAJENLdX8LTIVYbe8u+jMh3O7vIGkS3NOD+2c5ddocQ
 +iPAD8L12fVSZNhMA0g==
X-Proofpoint-GUID: AuwTnyfHoj2KgHBuIMBvfh4PHkSMiHBK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

Some PM8010 designs don't use LDO1/LDO2 at all and tie VIN_1_2 to
ground instead of to a real rail, so there's nothing sensible to put
in vdd-l1-l2-supply. Right now it's in the top-level required: list
unconditionally, so dtbs_check rejects a node that correctly leaves
it out.

Only require vdd-l1-l2-supply when the regulators node actually
declares ldo1 or ldo2. Boards that use neither can now omit both the
LDO nodes and the supply; boards that use either still have to supply
it, so all existing in-tree users keep passing dtbs_check unchanged.

Cc: Loïc Minier <loic.minier@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 4354cf8843ed..4d424784e2b3 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
   - vdd-l6-supply
@@ -149,6 +148,20 @@ allOf:
         interrupts: false
         "#interrupt-cells": false
 
+  - if:
+      properties:
+        regulators:
+          anyOf:
+            - required:
+                - ldo1
+            - required:
+                - ldo2
+      required:
+        - regulators
+    then:
+      required:
+        - vdd-l1-l2-supply
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

