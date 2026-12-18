Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594259;
	b=N0ZNk2y9kWabQG2QBzxbDAwv+lrm50pGFjjXrCl1gbAHTRKKdArWjtBsAlR4C0aizJd5
	 VcNGa27mRSOpS7JOnb3Teaxwjiu0VrnFfjTDemZnz9dlvBH5nvUOoVrmde7FJrRRs6LZs
	 dAvq2DrVkmAME3S7z1J9mLxAYBLUx6CXlR16P2FyBemV/truCVJbvtugNS32FphUZsogG
	 cC6zaxQ44LM/H3oAkOag/2imetJ+JBhKjcCJJ6fVlxcQiwS9wnf/WQrcwIk24dk/9UvJ2
	 okevYZ8j8vF36ghabTQrYW9oFazU6WN5LoMuL9rYcNeqg7hcQOOfYJ9Hs4xJ6b3VkMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
	b=AK6nSbwwaoxYDcdwJzn4mQIiIe48HvabI40bpGFqbhiv5Kt9shPcO2YC5pI1mzvP993M
	 cy0w5ZT99BLLsmEXbeNbUlxYTS+O9VFEXhBGzN3HAnJdZOCjwfNqggJfmxGnuIONYENL0
	 nAyHQGGBvxDgvbHx28j2jli/x5OgqayeGt3jPJi7HrhU1UprZg3l/cZ2WK3bEq/P3kiZi
	 5mvNKIVJmhmeBnSCgIDjwlxyU6t6bmSauN66GAt+OA8u8uaE6tk02JCV4wrwAXAuaItfX
	 mbh4m3jbygXD7FkC3QNZn3t9VZoKTMUxPnMysN60GgvGfGqR4U/aO5CBXj6yqXcx09A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UOVbX+yW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bMHaxtf+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADA7606A336
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ADA7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UOVbX+yW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bMHaxtf+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg4wI173456
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:44:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=; b=UOVbX+yWX0a7hBFb
	FmDDAiT3W11sJEgKL93f4iCsWshdXXeJDPFl1LlAZxp/wua4U6Iwv3RSwIHFszfQ
	+q7tRMaDQKtqdWRByF0J9glKV2D4K4Dc8unrA4O3bKugbg2JGE5ID8+s/b3OufLT
	XKzGaNAZrF1n0sdLgPfgCSzd0hyzjnisKTbtraiXSlxE6nFYkEg92fv37+mGzUf+
	8LKd+Q33Jvr9hgDbQ9ksGZFEbKZYRtJMK2pbTEbcxBCpt9RuZoEspK1yqX9QXG7T
	8zkMF9fxAawU14tOO3jaP0OrLM2e1yJqDBZZbrCDwDoysy5g2FWmhO1dQT5kdse+
	Q/clew==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vjhd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:44:18 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9618804bdso1845963a91.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594258; x=1798199058; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=bMHaxtf+634nzVBAfh5LTyDlGq9zbD70T5HkfudehrqGhK9mlUjUV6qvXSgsI80HFA
         B5bd9CI0QIxrE7GhoJydnktPZTXxdlVLDG4epp2lYixXYlS67J/pOoY1upWBCG3cjqD2
         oRI0fYBqkWdCkqz4Nwg6NIymO18VOBvjHL4pKlmIajRB5KTB+5ziPZfu4BNO8/WXIDz8
         agOD2ZuTuy+mpT6PGw7CB8cYNtZNbcwwH8wYWSU1yVeAxPny9YLYnp9djXkKgZPa3kXu
         RVdDsvT2RGsOkzlh6tMXN5DiwnSdQLPa46FnSgLbBcYPMM//eNQpBTxSIT4cBzE+oVG8
         MvhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594258; x=1798199058;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=oTsE0Xg7D/ZfVHXXQmb4yKBi2bsXcb3wAvL+PWZzseiZKKH5BRgUeiJDV89ZNQoRXY
         48+GXRLuT0pIc0Iy2S+5mi+AvJjw/MKNXW7QShdjZ5xT36eJb8DO4oYUaSo/9HUVCQGl
         RgnT9it44VUZ+rX0hYp0ad7bE1q94N4kEgySfBDKDuKe1IKuF6FgLY7712PpiFyMD+7O
         mPQPtejIZ3GzqRGPDwy/+tFGy3SnTbtVpeAGiwpmttA7kCNTgOk1pmPwfwBHSCBwezp9
         NYYjuLsrhLiQkRCO30VCWzxuWD5N5/DM2klUATaW3kfOT+azTjBsVzMxG7gG4S34d2zo
         38VQ==
X-Forwarded-Encrypted: i=1; AL+hErFCT+AbEJvDPG74+fzf9VUM5G4uddPAQ2sBKgyshdr8tPqZJrhk54/+q1AGjI3gFgQc9eF87AvDIwNmCTur@vger.kernel.org
X-Gm-Message-State: AB4q+uHbFssmKyKKafMMjVPTUwiyti66gIdg7S/WNKKnS2bi0C9Ikpgl
	yOrWr4N6Y9gBN0rQtMGixa22TfC+x2FHmQV8XfeqUZvO7WI4hkyrJheaNPqKKis9v33YMEU2SVY
	5vHYFFZGAWXKc23+DXAtsl0hnFG4QTh/yDWeyHJ2IAcrLkqDxhQd1jPozq6CFyO03EcUS
X-Gm-Gg: AZFdTZfJ0u2JwKiY9b7IMSbwdSv4RGk14HGIAhDOh6w21HEFkb4ypfQHsPc+df/9A/v
	MrLZD6gMPa5Sj224m3e5qqSR8/su/rYQGbs7xVxiurpoKYiqP9czKV0leKayyk4GAclh43WszJJ
	F2ORSBrGcbUF6AXfEF974BYvySLtnfthTLYpdSIY2Z5QEU/yQE+5tPVQMzhMY6t/QihDqBk9i1f
	+TkUyZi7bFJ0xnuwEjhDHal27bQWlcwBXWIxCtOfACxy3496rSsd+QmC5bBOS2rZ6g6I31jnaOL
	xg6okMBWjP/dgKitOVIYVmlGX87tGHeIWaxifYlD8IHrswwMjxi1MG5eEHiRRL708Wso2JmjEa2
	97MUxWorVYxRHn65z7q5z6dscjdVghTdM2uxExH2jC2zh8vAicX1+zp2INqHRT6M75IShmcjzJ0
	8muCblAUPvIt/zHA==
X-Received: by 2002:a17:90b:4c41:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b97000dca5mr3900555a91.58.1797594257937;
        Fri, 18 Dec 2026 03:44:17 -0800 (PST)
X-Received: by 2002:a17:90b:4c41:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b97000dca5mr3900528a91.58.1797594257350;
        Fri, 18 Dec 2026 03:44:17 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22102515a91.6.2026.12.18.03.44.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:44:17 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:00 +0530
Subject: [PATCH v9 1/7] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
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
Message-Id: <20261218-pm8010_i2c_support-v9-1-d2559081e265@oss.qualcomm.com>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
In-Reply-To: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594247; l=1210;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=q9JvT+JIqK3fZWs4DQuGy8M9AU/9c4DPtcBX1hOvl1o=;
 b=sYS4uLh+RM/QnovhGW1s5/zjCPs9unY/g3P4WxlorZTJrEPtWxmaZxzZCg/uzDW1fppzLy+5E
 rA60DScB9vFBdsSPUxblwQ7YN05etE05Z2cFz1zXcLiUAC52GJEUG0a
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-ORIG-GUID: hia3jLbs5nVneQ3Sqsxe15gkTX4XKBg7
X-Proofpoint-GUID: hia3jLbs5nVneQ3Sqsxe15gkTX4XKBg7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX2O4aVsNgp7Kq
 kLF/2sC5pz9x5v6qdRaAnHI0jRgOMod7qHqb32z+WunYsS0RY+BLC6eScPJhC3RczJHr6fdDPSS
 GmnefE5oduT67Uzl79AqUOhHfl6cwX0qyk6a4HV0Twt5pgoDhqcctAy0tl1tH/O1dkMR8qzErAz
 A7NdZ7Qk3v6giZqrIMAxW81t3UG0xKE3Bk8ZY+LqOA3zZLk613U3J8DVh2xu7JkHoMuEop+Y+a1
 IjDem/QV5+ZLRHOjK2hAzllOwKtkv38hYU87LDynngVXNB4ReFKD6PpjMhLTiUBxypu4Wk1Ijc4
 KVtbPq8q5UZEeYZWenfXYoJWrOJJicEXyHvk01nLbkufGGKLDY3CpcmMk8WfW0lLTyc88DFo0Fa
 0S1/Y/NN79xCI0FawlXJTrKwfSrybZduR40LhgyStdhR7ESFt2IkwRdvWDTmK5a/ddZKIMe2G3W
 nqYx2G94DrNTFQzkZig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXznP0PhmGiUDC
 4bNxc1kJWwyDSMNm2/aZUJP4boJOjSqZ/FkLF8YjeokjACrYbrsIP8cziYY/VWJGDhwpdif1ELS
 RIUKH8qMQzjEQtHpZBx2z6BOENhGGys=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251c92 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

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

