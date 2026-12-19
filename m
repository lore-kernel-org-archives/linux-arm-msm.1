Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655125;
	b=z9XB/l0JNrtEZeqJ5EPG5jjcfkh+vbYlwIMh2a1XFrinjg8E3h2zUL1gxEsCozj9g+Eg
	 MzTUbPPD03BNaBJLlHaPuYRcEq3Oj20j0PH7nxzg4F7s7rxIULN3h6kEn5ZzAmjcO/HjP
	 7ubHCKwEsVjTls8SZA/ThTfnLIFSkTsKI0UfDpcZw/v2mkgQTDYJ0dAWbwkJjZnPsr4Ry
	 z8UUwgQUcbYpu9wxlRjYkT2v2YHegoLZ4GG9ShRqQXitvCNsw+Qsrr0F1IaLIycqKmnlT
	 mEEPnDTcWV4s5Lj8y1VqMB7H/JvZmhr495mFruEVokCaeJbn2/26am7TredXDC2+pgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655125;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=se5gRR4yrHsLwZxrqeZYR3FqjvZh1PU4Pe2bMyi7a0w=;
	b=clK6lrSlqEb2nlJVK3lhwqUO91E3a59ARKKh9VpU1414z576POuwZbV5QzVgDTS8lgG4
	 RNKCCiT4boidY4SJ63emUPNqLf0hcf3BjZ0lwdQ5RgarLl/GPAnp2j+WViA7AObzoBCsQ
	 5kPjcnIo8Ida98pAZvSLTcHInYVKaGaEE2L+x3zq4YGSXA8ZII78kkFlCu/n7wwXq5Gxt
	 DncTFaCivzWw0tdTeE6ueJ2p49JeLILk+0z2P4ic4QK8dZgGH00a2+ZNGlXzN9oSNFjss
	 C/t+glBBMX0SBKzzAl2j/D1Cf3nPkVaiZRyGqhjQG8ZHxCjLe1UFf3j4xI1xi3FVQ3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JrugkF4z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RmziUAuy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1CE606A337
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A1CE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JrugkF4z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RmziUAuy
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2lBP9443788
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:38:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	se5gRR4yrHsLwZxrqeZYR3FqjvZh1PU4Pe2bMyi7a0w=; b=JrugkF4zlId5W15b
	AwW5zLjVwIw6B09YuPo9Dwdqtew7mDnX2EzpbPa1tm2KTZpXo0Xht4VdhHItexwZ
	AhdkNldEWzy6S73J1dABolGyOCwOYTiKGiMw1QecxbpCsVwjBqXsXmp1zM45sp/p
	H53ez1khwTTdYhu11fLAKSNYCOGrEnleSx0GSnHDmeVQ9HNzX+/BaQzYprwV8PUG
	rGGnqIZb4qHf7DVHN6T/DggCzCcL6z+tf604QzB2pDJxs/moSULTKZg9jh/IsRn+
	4jkZEwvHrJ4y6cHv4yPYQlIuZ/vWGO2kB85paDWY8rNi+DsAcBPwrIWO2o0snrx0
	SGaCKw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hr7yn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:38:44 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a486ff73aso8437254eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 20:38:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655123; x=1798259923; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=se5gRR4yrHsLwZxrqeZYR3FqjvZh1PU4Pe2bMyi7a0w=;
        b=RmziUAuyjMKWaB34e4aAQVXLC62DqbB15jwv7ztXptAxvD40pUEyiufTBHnjYgosqC
         4hPR1L3fj8WQ67YPVKcIn0nHizEi+/cmDAISx8Ys1JQ9Tk+/NwhNyMtWgxy2oIw1uPwL
         ywnkISTWgtTEDe7TuFOwOO58nWHZyBmst4veUl/tFwhJoj/Twn7gUqGOGmnEumVfgM/L
         FUaL0jeBYbhhnc5YEHNnO+489YbX3zJr3eLYJI/9rOrfPP1Yc4ydYiXHA1r0C6Qd0zwX
         /g62FUKb6S29yPTNK7INTHUPrDgIwrFuEJIwWYe6fUGmWimcAnOuC4Fz6jeKMV7+iUQq
         Zd5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655123; x=1798259923;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=se5gRR4yrHsLwZxrqeZYR3FqjvZh1PU4Pe2bMyi7a0w=;
        b=0Uc834vsU14FDELUDbgND5goH6iqunaU4MBvOBYF9pkTYsN8c3jTQmonGJixTRnlo5
         Xtl3AL2chLerkj1wXNYmZhQvdJuhdaElv1JQ5uxyyxGDD1MMM0TnMH/B777Vg8cixv26
         x5e/+i4ZtDTiQCfg7r94HuWOkbVVuCytl4pvnLbqTjI7cgfQQV2ucEtO0Wc9NkdcVZeh
         qaMfU17kDlBNiQ20QmVsSCbu2LyZ2mM1Wzqw1JVLBfE+rT/CZUyLF30VTPkK2DsfkoYb
         13eEly0iRAnZsKKcddESFH8yfweFNL1yYsLBIZhVkC368deOtTU/qDeB2/HTCOk8jOo5
         rr8g==
X-Gm-Message-State: AB4q+uECvlfSHdo4P84ol+eDok94g/0d/RdiDDHzj20mQr/ZewuT8oDE
	HlidO9JdeKvhbEb7ZIUTLv3E4PmHZgjkvI7rBm8qzxvXjOX2miF5WZDc032qlZ53jXQuvruQmZK
	nZI9eeQOsNBDJmiEuSoFdUoNJhyx5T9rjEqdqZnjgqhQSlJ8Ywzs5dZeyEHYH6l3UIUov
X-Gm-Gg: AZFdTZd2TFmIN6n2urX4vNi2E3cdwB0qftBRYQxNa7WmiuDBeiuFc5gGv8/JLqgIqUq
	fh3ZNPMxsBOHstn4htm6N5wECcu6QWyvFYkkPiUxxdBvbrLil9hqUic3bptt1QZLwJTKgxXDJPd
	wJ3nuKWJA25hYZ1Wi7UMYuAADBxSJkrKWBb+1gptVUVvLGNiWaZ+HiWXPuPpdW+75FhOKVlLo/X
	AQlacUHP/fTdkg6lrmOHCLwiPFjMNuWwHF5j3j+sv9S6sCzE1BcuPdoC4S0n6ufhdvaTutKXZ06
	Iqf4a8gxvGnBgqkiljDn+XqgqCyyYxE74tL+50hxd8no+7X6CWsYCYnQciUIGOCOsb9moYHBfmp
	dWb4JRaiFYjP7nAfiw5Z+WiX7Q07WGW1boI02upS/hR5o1aOwPJ/PgMq9+lOlOLqZ/e5jiZWCG6
	kCHWGEJACzVETzwjIbhbcZ5yHTdYH8Sc/bPuKGvpRe6uzfSwGh5dSDMpVUm9bN7u2nGa9bzIWQm
	ZxLM5QiJsFFaupQ
X-Received: by 2002:a05:7300:a887:b0:386:9a67:3be with SMTP id 5a478bee46e88-38a9a3a745emr1071219eec.23.1797655123252;
        Fri, 18 Dec 2026 20:38:43 -0800 (PST)
X-Received: by 2002:a05:7300:a887:b0:386:9a67:3be with SMTP id 5a478bee46e88-38a9a3a745emr1071182eec.23.1797655122746;
        Fri, 18 Dec 2026 20:38:42 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:38:42 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:13 +0530
Subject: [PATCH v10 03/12] dt-bindings: arm: qcom: Document IPQ5210 based
 NAND reference boards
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
Message-Id: <20261219-08-dts-v10-3-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: _hygyJ9lMsuJtKbheyewsndjOl7JcZDm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX6XnylvPKUls2
 +f/ALAYePebdEnrphG5HwY3B4p7QLFKOj3F4bSLi1WAurLvGjq4Yxq0A8kEkziyokcXwl3ZTgas
 occ3/xxa8mGUpdvd9Z6sW+1Pc9FtZgU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfXzjUwdOgwieky
 p0jtMwTpzCwqqJtfHrQmudf9a5QC5B0cK0NjglTlBUSUOu+9tDSAEb7VnFndqaUKg0WoFq8OSEH
 Wn7MC9SG1/8Sl9lQe+pfXs15XkKPjmpuQGnDJ3WnoIWFVtHhXl8Aha6CkvbqKn/DPYLV/nO0kKF
 tJvUX0W/EeRwRlv1wyXdWYAh66lS3iDPYJlFU1l1e9tMHi1FiIrGlvFCh4rc3fAbgTiFHvhkcSD
 lHx7uNE+2BQBu0QjALA6JjGTHDjc+TtSL/D3SkATB+vZU1236ISXGxGmT7PfwLTMlSgXhx+Tfdu
 bJVyCvZc5CBYXRKpBGshxZ1Wce0OFDolx3vddKOQIAKyOBcoxDbJRm0MaLWTmCSby3DayeP447U
 4HzbS8FpV07JsFsxwZzh5N17keoCWKBfl23ZU6rhEfLOUfSSySIppM0dtDv1N2Eg1EOAGH/QqtU
 vLu8vLjRF7As6DvTkJA==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b260a54 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=86s27Q9GrIyfIKd69XkA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: _hygyJ9lMsuJtKbheyewsndjOl7JcZDm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Add IPQ5210 based NAND reference board to the Qualcomm binding.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..71102974ca9e 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -132,6 +132,7 @@ properties:
       - items:
           - enum:
               - qcom,ipq5210-rdp504
+              - qcom,ipq5210-rdp504-nand
           - const: qcom,ipq5210
 
       - items:

-- 
2.34.1

