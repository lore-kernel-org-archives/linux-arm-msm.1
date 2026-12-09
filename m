Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846422;
	b=Szwhrn5oSky2j/VywCy6DOJKbIpWhZDHn4JGV19iFmiOcuX6Q6jUSsglD8S3G7UGQG17
	 MyKn1g099+h3QeEfinfKgt0X8kVeuKeJdNX9aBp401E69l7v/I7Hm9M06cxQKaYNgL0im
	 WRjZ45rdJcd7PmchxnqDd5sQXF4uXnv/ZBPp2wbbKqP8YAfk2KB04CDvSWrJN8tvnP+BK
	 nHwPm2PGGxeAenk4ok+TJULRpKFjkiV701EsJFQ3ir3HpHmFsVTkWMHH1/XayELqiQZgQ
	 m0upamd29F0Er2/oJ2OI2TgxxQB9fclyIatzNCyev1iyuG/z7Qw5MkTtZHmONjYw6nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846422;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=49+QhYxoToWN49HoPEUHp8fE2baqBfvK+Q1aqd0+/CE=;
	b=Iu/UArVaZzY1yKYi3QNUwrW3aDBF+c3+RmyZezZpPzL2I9bW+gNpVs1DnOCqJ/bQxJaE
	 PqruWexPpkimZlqJ4F74RedxE9AqGCROUdAknj6kOiVexbLwvG5e1/MLBnhp4nYR72TGi
	 fmB7/6JvZkwkVL8pljZDXj3vohY2OIx9XcpqBWotIrwLsfgnFxqAKpdYlFkSrNs8wPTYM
	 CdqCjjjPlOTxOmtKVJUXDxwJXbtXNtO1lvNwKlvx5ShLE19sVbn5JYTK6U9cG7W0qOsu+
	 vFgeF/tyWCjWm9Ll7p6K55E8CRE+0qK19eok29pnKcw334dEYFhM+n3V/C13oaqTaOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dyCDgzUH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHlFBqrG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70598606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 20:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70598606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dyCDgzUH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHlFBqrG
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9JeDvn3562440
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 20:00:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=49+QhYxoToW
	N49HoPEUHp8fE2baqBfvK+Q1aqd0+/CE=; b=dyCDgzUHgBajw2Btn8uIfYPaT3s
	IIof/wmlzGj3NNdjI4LKu539LowRuIZGenw5Xi1xlnxLnhf5qa4FOWmwqJEt026b
	xBTfLB6Jxc6hLbjjNncBfLMqE9ZZUzjcIDNcGldtGO+Tn2ysJiyMVLN8sm0NkDXe
	9oQC9O2s1Sh3BfFXZzaOkYBQO4uoBweeO/lGC3/630H/Ou+40w2oeOY2oFgl/f13
	0LGL0uca7n3F/d9Rt8xBROxV4TquMSwemSUjNBM15Uzq2x11tFMtNhxsAmkJ7S41
	L+A+FL4znfw4dAwOi+4wAZaZPlM9Wf8WAwJRGYDbQWbaAw06CLj6+jF4xSg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpr3ba-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 20:00:21 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e1a621de0aso1030400b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 12:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796846421; x=1797451221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=49+QhYxoToWN49HoPEUHp8fE2baqBfvK+Q1aqd0+/CE=;
        b=QHlFBqrGj2eOghBZFfm1atG18ZpV9EbThWUgRKQiUU+4F8He0DBw/XFM3kiXzrAuVZ
         WJMOM1wjjnIl17k1nNdEPOuRWEIA7pg6UmcwHyZJCJ6mjKtKhRu6vcYpT7G3GCk/dLUv
         IAKvUQr8OgsY/eLSojuceBWQsHQxVxxE+PTBZf/YLaZ35jqoo0/Nczt/BHXNILFauivc
         DK4d3ZFNZhlKacKKXh1hg+R4LUwZKOXUSLhbruqlKcVW/U1XTpxxFViJAGv/JVFVx+lq
         oqRJPyEX+B67XIWToMkeRgk/PCyJ2ikuQtWswSR8TxadepOT0L0B/s82Vui8WfaDgyOa
         5ZNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846421; x=1797451221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=49+QhYxoToWN49HoPEUHp8fE2baqBfvK+Q1aqd0+/CE=;
        b=AICSxfDJqGLin2Y6gVzROcNm/eSqJX95PUllLHVW4+ZTOOXlu8J4yecfJjX3pYJiBZ
         LHi+KDqx8pjixaJ/JXBayW2MenmmUU4yZjYp/TblVUZXMU3lRcI/97AUF8TJEULh4zzH
         6N+3tuMPbgPZ2Y+izN/fHgj5oosmv5CmO6w6oBVsze3leS9jIUZD1w9SD188pFhmp3vo
         zZvZRcIAz5/0TV50XkcuVdzRCKa91xnThChzkMn7R7pKxvYbuCFGy573oXD9VBaJkEzK
         rkWFcOjSVLUyaFYdiM+Of/70rkhqYQPusJNXEV1PfUJuC9f4kP4uENWHSCVpzmKDjtiE
         UhJQ==
X-Gm-Message-State: AB4q+uHa87C+e63nOYptaQfJtw7Uun9ad03K+basQnhiOl4DQrBJ4jEh
	Sh8uO7CBvhy3fAFNKWetZ73Rv/oiE0W6K3iMWu0vfGQJrnZ/rJi6OcFlB7ijBTZWekzYdfM9z36
	Cae3ska0Hx2rH37N/6LM/TcLtmCdcogQcPsT4wb34dAyXB/6e8G9rMRZdH/NGofSDp3wp
X-Gm-Gg: AZFdTZe2TKlvb4DmhPMaX1Kg/I2T1NMIULhDuHhCFtQ/qnrAXCgfsj6HMMW6OPFq6z1
	wOz0nHArb3RtJy3xDzZcnJ9q0yhTghRlB1P5rvmnP7GlhjDQwl5tAKc+fx2+C7DKSOXq62BYxu6
	EQsv1lvgOV4qKki6fm9K82yJAQqay4i2qSMiANQVgbgIi679jjis8EsPlrbmn8QcIvhQF503Cn0
	3/n3k9bJhP711abJ8WIvFpJ0Ykj653GeA39V0OJnw4E+o+lMKoXZ9qD33gc5yQ02ZsFfnQkGmeW
	6H9ucKqcTGhgyZp4E4ufzeQDcUfPFGdChrN6w60frz0oZtNMqbPIaxHMi/f3pC0LHqN96LUcqNB
	v9tvo5U9THmsrul1GLwJQxIMqkjY5OGSSjIyg8ZCLhcc+WRwDP0KQtYSY0vNaXkuORF/GiNoZiq
	4Vrd362q5inSqLlrKJavie52l604y0VW8VfN/sxefw0F7Msrte5qPYwSf3
X-Received: by 2002:aa7:88c5:0:b0:8e2:78ae:80df with SMTP id d2e1a72fcca58-8e4f88fe75dmr3870063b3a.1.1796846420638;
        Wed, 09 Dec 2026 12:00:20 -0800 (PST)
X-Received: by 2002:aa7:88c5:0:b0:8e2:78ae:80df with SMTP id d2e1a72fcca58-8e4f88fe75dmr3870018b3a.1.1796846420031;
        Wed, 09 Dec 2026 12:00:20 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc477381sm2355024b3a.41.2026.12.09.12.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:00:19 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v3 2/2] dt-bindings: qcom: geni-se-qup: Add compatible for Seca SA8787P SoC
Date: Thu, 10 Dec 2026 01:30:06 +0530
Message-ID: <e798e364af988b8d3a224fd84b214dd5dc942c2c.1796846406.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796846406.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796846406.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfX5ESOawW3g8Rn
 PlF88q8fb+y3Yoy2jstYjyVFLhPcddNGRXtyGHATL34nxX9obVBdQ79BHLSdtCtErgZt+IM+PZm
 bqh9OvvvZERE4hEvioYU7NdcM8OlE/0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfX2L3xbBQXWAYE
 750gtHtQY5kL0AtPwbBv4Pby/K2fHBbl9/VZ4v5uUGtZTs8HFemCypwvLKN+vmP3iHEUvWXFRXt
 weuTUOgwtGC/mfcZDv78NYK/HgswjK4cLDx3t/rLEpiyYRXbhmSI9WXHQ1A1rhW96wDVyKuIch9
 E4lXDBSxVbQMd3bPb3+XSopiusr8NHOHsioW0WOp62mT9usHJZldW7excVH9Ey2s01o6Qw+OtOz
 vRBa/HEliM0HcDl3pJ9obuUwPwLXaJHro2P9KAzSkYhMMO4Z61hYHfRxYyE9ZFCXpa5kn8Prmg4
 7/UIRp7bi36Y7sXGZO3NWcO/r4Wh+6QFUvnDjGZkv8i2Wuj+ZOt6TcIRnUFSJqd2o/ltCIao+sg
 M/+/K1Nr6G4mLmCVuOwfL+m+lpKa+9UCo89kJRHI7dbAcfSrY00JcmvBmOCM+xIvKJhR13+4iby
 Emll1YZPk3L+oOcZ/Og==
X-Proofpoint-ORIG-GUID: qrCyo27Z5H0_MkSUaRTxoLqVeay_T2t9
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b19b355 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=dqOj3osSuYN_vYh5zBgA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: qrCyo27Z5H0_MkSUaRTxoLqVeay_T2t9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090075

Document the GENI Serial Engine QUP Wrapper Controller on the Qualcomm
Seca SA8787P SoC, where it is managed by firmware over SCMI and is
compatible with the SA8255P one. Also document the SA8787P compatibles
of its serial engine child nodes.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
 .../soc/qcom/qcom,sa8255p-geni-se-qup.yaml    | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml
index 9c38ba59662b..dd770cab892b 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml
@@ -22,7 +22,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-se-qup
       - items:
-          - const: qcom,sa8797p-geni-se-qup
+          - enum:
+              - qcom,sa8787p-geni-se-qup
+              - qcom,sa8797p-geni-se-qup
           - const: qcom,sa8255p-geni-se-qup
 
   reg:
@@ -56,7 +58,9 @@ patternProperties:
         oneOf:
           - const: qcom,sa8255p-geni-spi
           - items:
-              - const: qcom,sa8797p-geni-spi
+              - enum:
+                  - qcom,sa8787p-geni-spi
+                  - qcom,sa8797p-geni-spi
               - const: qcom,sa8255p-geni-spi
 
   "i2c@[0-9a-f]+$":
@@ -69,7 +73,9 @@ patternProperties:
         oneOf:
           - const: qcom,sa8255p-geni-i2c
           - items:
-              - const: qcom,sa8797p-geni-i2c
+              - enum:
+                  - qcom,sa8787p-geni-i2c
+                  - qcom,sa8797p-geni-i2c
               - const: qcom,sa8255p-geni-i2c
 
   "serial@[0-9a-f]+$":
@@ -84,10 +90,14 @@ patternProperties:
               - qcom,sa8255p-geni-uart
               - qcom,sa8255p-geni-debug-uart
           - items:
-              - const: qcom,sa8797p-geni-uart
+              - enum:
+                  - qcom,sa8787p-geni-uart
+                  - qcom,sa8797p-geni-uart
               - const: qcom,sa8255p-geni-uart
           - items:
-              - const: qcom,sa8797p-geni-debug-uart
+              - enum:
+                  - qcom,sa8787p-geni-debug-uart
+                  - qcom,sa8797p-geni-debug-uart
               - const: qcom,sa8255p-geni-debug-uart
 
 required:
-- 
2.43.0

