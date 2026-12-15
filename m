Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343156;
	b=NhrI4L5PNZkICIxvTO0/FEUBCtV/tscohOh7+MCpu9Y6VgSoS7DwCL3APAKUJtJZ37Ao
	 ZZEK4ju5CIh79H9t2+jp5KmtqEse3yj6FMnYdjyhDnQqkyf+hRf++vuqTydGNYE5qi6lE
	 ctiUvSlVESWWUflfZdRWBTdJxaA1jaDg6qA13WnWlSPiXFYN0kPALvi2tKcYXW0yVeF+V
	 GaSSBs6eDyIKO1CzDlq98W80gu/4rp4H0H4PyoKlxoBGOPEFp9zSeAvtMbFfDm9SiZeFC
	 SkjnAK1P0x/HgkxNNCFy8XqhvOp3RFfMHYHAXEa30qjF/s6saRu5l/Go0vKb74p9ULA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343156;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
	b=CfO/Ncb3ST6kWdjRfrk39Npukzd72tO7wNuJnd+WSIWpgPglLJnsUFJhpuOCkKTbkA4/
	 C6MYQyqTJxwj4tjVQ8/8vID06tPcAA21v5yliHXiekR7VJSl62fahqFRMj/Hwo+1TkkhN
	 bGcTF5HXt0WTqhH4Da6Xr26S8l6OuWgH7rG4DoUM7v4PPqUFLgRnxqI7s3GBBuKP+Pa8Z
	 1LABu4FZDeeI195ij+6rhQu+9IKCMA/3xJuav+KRyb3WmJYPJ1/VFj0mzfUJRX9NSTnVK
	 nt+C7OfAer0POVkWLmh7/tD7HZOqW3GwBXIe9PZPb0Ij6ZLshQoZ/gxCOE0n7kO7/vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SxBwqism;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aILeJ+8m;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB71606A68D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB71606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SxBwqism;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aILeJ+8m
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Dd12602877
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:59:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=; b=SxBwqismWfLtHjdS
	HrFieHnO0ZucZwuABvA5LWJwbyEt6eYhxBMKodfgcXicgTXwVdeIwsGj+RAXL1ZC
	wI6AkY7n/lWbW1KMmmdEB6P+oIx6QAFpj/PlX/zrippsM216suFZq0WlJizB7kZ7
	MHOP1b6XIiWRxv+XxflmuPUVb0D5Yq215evjBdc3o4Izczw0MQ4fUvttmnqDRZoT
	oD6Z1dRTgj1EFaVpRzmKP4yzEfVgyObwIjvDgrJCr0QwT6iMRp7IDHnCT1E3N3dR
	O9LBda9U+KqN3LG5i172qkxWUE43nG+aac9l/Yj1hkaBZ5Ee2wpvu7hMOLECVQ1B
	7IunqQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1vdt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:59:14 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so799322a91.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343154; x=1797947954; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=aILeJ+8mb8PibYyaZdUrOnd2CmT1I+2GQWMQw07ugYYzR0v7zFFbLss+nleYuAFMcE
         f4N7daZiElybMO5JRi3t5ZNeMHh8c55yBOYOh9LH/ePMfykwkdFvDh17asC3oFqhXLzs
         qHBpkmZbJB+SDra7tsbtkTzl8LZQOojWnwcla25Gon6mmPfjlnp58UGypXMe8jLzgJfk
         D7rRRQgT2cguJLk2rg86XNaPjXpq+i1Yc//P5ZDSWqoskngMfDB1OtagHzMvP+zhBOWT
         IXrFMaPmjkZrP71wsc1URbtdGeDVI0y8UOLWOtJYMKYVNs5JNbvSUfe16lj1MsoxQHgB
         YKuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343154; x=1797947954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=Y/xd016vpELvdVTTv3jarvDtCwNY9PTVcBZ6GiqPnCKDyt9IFkQPvS3OYUHw2h/f9I
         VRaneDGfHKqVED4CZej0SEvoTdbk0IqiUBaZFu/NzEGUqsQSv8svsfnvJLguB36t9WzQ
         EYD1fPmVBwTiYxPhs5GEsLn707Knz95fwR+arV3VmPO0rV08RcNQ+mawkt33Fb7HuahA
         7ti1CpfNpu2HoDLwM6X7PZyRNE2RxP7SmT+fSv3RgZmMC9sANmfpx5D6SaG9IoNT5Oms
         QMjNI0qsn81+e1mwuImkAWHxl4XT60IAJYAEvv9gjWjwtmlBF1+KEFJqtIvDrQ8hhdRA
         pg8Q==
X-Forwarded-Encrypted: i=1; AL+hErGtfzjtjOhcgI4T2uuCrULOUXBXSk+8VFRBiNr3Nk2/wKnmLf18FzxT8Vbzz2wy7pqUOTSpZ2Fk/i+5Fga6@vger.kernel.org
X-Gm-Message-State: AB4q+uGwZIBjFISvqEADrYoIu6AZvHR12uBhGyoiHIJtCbi6lBSnS0sP
	n19WYQlthOX/TqqAm+g1My85e071rxZjnR4svNsZcZniuKT4pPHpdGjSSJxRW6ixkCWTG5Y+3Ri
	crewK5aDIgT7Hyaak1q9CIPATEAoJYaVTRD/DjueZ/A4GaMEaj92RBaJ5pE6qmKwYxzfY
X-Gm-Gg: AZFdTZc/FFOsfEpX2XzLIzGsqCokTkVMW9Mb+KHtScKcVS9ia9YbIHGXuF65tzz+hBy
	tGfvuOYhClDIsG3jmmgp/7DC4Ap2oqQIoRhw9bRO1HeXSRfWcsMOioW1/rcNuCVa1taH6U1c85l
	52kxmiSURaCyQ5N0Wl5LUArf1zswUrpV/LoPRyjjX+aGodmoaehUQZ3bpuHbCPaI3ajJ2o5x1jM
	h1fish81x+s/lu698Tlx+uGGr4YqrVbkZRKOc1Gw8R9aoFJXX3R0WcrehfBEVIEWKFT1nSp2LTw
	fPAaBBquDwkHfzzSFnAnOISSk8nmpYQNq0KlDVyNPd10YVb7LJgZZDflRQ09hz465I8n3SY/3M4
	UIanlPbEda5pNIwknbVxuQ8F19+M/4aHJpdq2J62zBDMmk/Ri1Fp8g+Hf+l/2tw/HSslpHNnpsu
	dm72y5UdE0Q1vm
X-Received: by 2002:a17:90b:5247:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b8ea02f518mr7315888a91.48.1797343153999;
        Tue, 15 Dec 2026 05:59:13 -0800 (PST)
X-Received: by 2002:a17:90b:5247:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b8ea02f518mr7315853a91.48.1797343153505;
        Tue, 15 Dec 2026 05:59:13 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:13 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:28:42 +0530
Subject: [PATCH v7 1/7] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
 compatible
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
Message-Id: <20261215-pm8010_i2c_support-v7-1-928aeadb71e7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=1210;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=q9JvT+JIqK3fZWs4DQuGy8M9AU/9c4DPtcBX1hOvl1o=;
 b=vDfXEymqDEzUVlFKpeWpYTSDLJVjMaO5sXv6cNOP7qCTT5/4uiU1fWDbZlzzqNxDpf2pccQOl
 vNiCTPlXF1kAC8vCBKomQEVNK3qG6YqCeMEOUwlrxcg/sq3jIh9pjpK
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX5wdV/popNP+i
 Q42Vna1Xh2Kky7kff0AdBDAKra79Ar4R6kQl8OXpQgYYJT8NnPZ/RHOxjVPLudbBDbXVMT0nXbc
 qds/anc3usFXXOvXCBOgGDNigJtk4Mg=
X-Proofpoint-GUID: NB8EHpP-LntSapU0tRC2VDgOHmfyH8EF
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2147b3 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX3Yx52lsYscrt
 sIdj6D4mF2fKbB8G03e43f7UlP/2/R+JNCuwI3AuZMW7/sfLW09eh/GwklpGbZt/1AdaXDnkz58
 smyfcKCJLfpwRxQupjkner/t4MkoWd+b1AY5uk+km1aoBdriEYZthVnWAY10kIOOjYm1OCFQUd8
 v6gvtAV7VCabq3hUUzWvw429QJ0A/xSJRIglXJfma3JtaW2fBXzBzfqNLyjkkwhkwKnnVE7fdy7
 tRt6Cbsn4KTPr+7LTcbRGi+T7bmHN+goRxP63UFjrT8Oli0DrrvmwomyKeTNHdsCBheyeqh81gL
 4C06q7nMgYuaAo4VyMTfMGtNlokAtBIMZQG/JoCHFwt3TgFMIdUXFZ0aCNPDlf+BgukMjvf+DWC
 yCzOCkXxjZvhOuao5+qtnxJzdhFrFEDmsCzQkDs9qRvSUnPCvIfY9Y8vqloaQumaOKlxzTJetUK
 IOA0t6oVgqLHisusq/g==
X-Proofpoint-ORIG-GUID: NB8EHpP-LntSapU0tRC2VDgOHmfyH8EF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The PM8010 can communicate over both SPMI and I2C, based on whether
GPIO1 is pulled high or low respectively. Since the qcom,pm8010
compatible is already taken in the SPMI PMIC bindings and that set of
properties is heavily tailored towards SPMI, introduce a secondary
compatible to handle the I2C case.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Guru Das Srinagesh <linux@gurudas.dev>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 0c6e1870db1d..2701aa755f31 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -16,7 +16,9 @@ description: |
 
 properties:
   compatible:
-    const: qcom,pm8008
+    enum:
+      - qcom,pm8008
+      - qcom,pm8010-i2c
 
   reg:
     maxItems: 1

-- 
2.43.0

