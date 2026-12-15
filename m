Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340676;
	b=hE97LbvdV40RLiiGNGZlt+8WMG97TqMsw4qbk/V0axhsbcy3Ce+DF7naEabPN5rYmmst
	 dUzIWOt4uRm3I8CMyXAghPrhw9NYLhHO2Y9MleEjhpWLGwBwXFeQkjWMzn++72Co+EM2l
	 SZof3FRC9YB+YU5WdIoV7f3tsJ0aWPNmUeXaa5CuKCFqQNF2VaIiNZFG2LIjdIhGbCmrL
	 w5GZtkrB9FPq34qMHlcZTH8rthXgQq+TNhx/ImvFIpN33ukvqm0UML70g69S7bp7SXNOY
	 7Jx3RpJP111ORs+3Xz8NPW3QLCqp42cki9S8nia8Uow+pi0ZB7ykwmZ7bofeWDR3gdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=us/qrqQRLAJgV7KvvAe6Yx7s3/hxGDF0ThxS7eXbu38=;
	b=eM/DSBUnezh6jWz76n9AHjMm6I+9RDA9BoZ0CYr43mUM/qTQ4vXHovH01AeUV4e8sXCI
	 vFsfWiUEl6YoPHRJhpIwpTYUZcvhWLh7dsyWpC+86qG/AdruxzWyZ3Md6Obe+a6+8V/vS
	 2FpROZ7s+C7O9IsZjvCITNyn/Bv2RzW6Fo6SH1dCKH+VRdnHQE1H5WP6y6UElYd6N5QAa
	 1moGqkSfJ4kdYC30bgWtdLv+PD3kz2DPOCpp4WwExlFyCxVWM9c1M0mj6p5ktu7aM6yOW
	 ew8EEZkRs56EIx5tD9j+KIzTbI2+ODXjz04pV8wLwQw4BD/onUCJ8+KlJtfZwoqsiew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDzHbtk4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYk5ykuP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3E2606A322
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E3E2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDzHbtk4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYk5ykuP
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Ujl065263
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:17:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	us/qrqQRLAJgV7KvvAe6Yx7s3/hxGDF0ThxS7eXbu38=; b=NDzHbtk4mJBV0H6y
	DzoeaKBSHiQGypUZMBqc0k6l1YphzFRcXS6fmaWyUoOyeJBs0av7feID7TcmiJVD
	xZI+S1cL+kp+rjo9ATNtZwxFtrw9kAPGpTI+XAErGAgZx3heS6zB6+j9twBM+zq1
	h/ASiJz4o4zNyhiqU4UV6DZBsVoFMICWU4LwuB6CKZhdXbASVeZJ9KRXvPb+JliD
	JsM9NMjpi1Bi6Hy/nipbRF1lg/4y/A6+ku8Dz5/0JxaWudrcFI82MRxK7KzOOKsN
	y9z/7/J75e1V3DYXIh2oPqFbXNbtLhwA1mFkE8U18l+mXemjZ0ypI1P2bYkvz0zJ
	2CT8Mg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52f3m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:17:54 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f27b91so651257c88.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797340673; x=1797945473; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=us/qrqQRLAJgV7KvvAe6Yx7s3/hxGDF0ThxS7eXbu38=;
        b=gYk5ykuPZ2SaG9FNdTOp/YYei6LIM/cjVX1gyuG5BiJDFyGh3B9l9QJw67yYmces8Y
         hKktJQvpSg2dhlq3IhrNNKsmI6WRcVki+QUAxqP6W/UZ6yh+NmbEU5reOWCIfdXKy9o9
         7zEQTqXn6Oa4iUQg6eS2sQDAJ1HquKcT9oh5kSllr7+ztjcHY/+5ahE/WOl1JrddQHVM
         m1YFuImtr69FIDxXOYKI01JUMVm3/VMcjNO7BUaUHryX/tF9uEt/DI8fjPZn4rosF8Si
         sgdvaJ4P3BWOn0JTT3Q9/sT5HUK0LV/Xjz4r+H0m4p2Td4k39xlrr4LXRDszDaebzU0N
         tsLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340673; x=1797945473;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=us/qrqQRLAJgV7KvvAe6Yx7s3/hxGDF0ThxS7eXbu38=;
        b=WAxFxuaQY2p8FZcF9c7IaHvJ18AIpMnHAvgWOfncbulur9AFwRveOAacBjx4P3bROo
         BYvuTphJ6b+RdGZc89J692FBLKv6WUcMGp30Tbu6l0dqsPYCUcdWsF6KaDtOG0xYPXiR
         ub/uB1l6zP0ts2xsxYxJiaB5LFanDFzHcPWIVnp/KdvM2UVy48hczVREwYtWdah1Rvtl
         5VAd/NZv3T4OiY/5XG7GFBgeu1B1uORraV7+LrT/SetwNunkAOLmSq+x17QDN4sGAICE
         GFLQnXaPoRk3OiIwV+XTPSnSj2RC7rz2zVt4nKpEstbqbgY5xb3+yrkfJdyNs00EPEid
         J56A==
X-Forwarded-Encrypted: i=1; AL+hErF85nGYckzrar2V8ZrHfIkWeSVOt73xhu65NUHtj+u+pmYPULLxb9e9ZXfT0lZGq1QdCJ6vUlUMSqLUNWc9@vger.kernel.org
X-Gm-Message-State: AB4q+uFB9aYn7QsKGblO5eS4wJlJNQw6ib60K+3iIsknXP9ekOKfQfiC
	VBTjWabLWie7nczXvaB7LQIpfwzeaZU6Jqe6jVyhTxmXzsogLEuwaW/vUkc2z+n8g2yc0MV9hFx
	uxyxQyGJ0OHiUawQoWu/LFjx+K9JrgwONryh6JJBUriqpJmgLXDKbk2+/06RyODSSXATKUoffTO
	4+Rzw=
X-Gm-Gg: AZFdTZf8cSLxt5ezijvRj1AzYg2BUBks6Ali6ebEyP5Zvc65NwNLSPUJ7Swcu89cV6I
	7CRwMXLisErzBeh0mtriEDCPVwnAHWiL2EvPZTKnHecRkf0wLiSHc2A6q04VC5eIhmeHqvm2Y/v
	EzSnbKGOGeRLD0170csgqEkBJvS6wOd9jgTX2wAQ1J6Hx7g8UjpMwueEAf4EE29LfEn8n4fjIoO
	SNDtg1Yc9MyHmWR6BMtDM2c9JMRzk8rutaCM1rHdvgmYVbIgZNwB7nNHfkyZFNI1avc8zcWQzCW
	1ocllOb9QRrgkiokxvvub8piqE5PHuFq+7S2Dt6GyhpqDAOmcC1H/39W7QgXW7LJ+WXuuBvDFxE
	p6Ubbco5/yFcQH0RmcS45fibbAe+thHmQL1r1ytQhcccbPc4g7p80lWemmv7Uwf/FaOoh20yBPn
	kX2diqtD1p3XdkZJ6z/HoKOTbbPW4ppDFbaBms
X-Received: by 2002:a05:701b:220f:b0:1b7:89dd:56da with SMTP id a92af1059eb24-1b789dd5a88mr675027c88.24.1797340672854;
        Tue, 15 Dec 2026 05:17:52 -0800 (PST)
X-Received: by 2002:a05:701b:220f:b0:1b7:89dd:56da with SMTP id a92af1059eb24-1b789dd5a88mr674957c88.24.1797340672264;
        Tue, 15 Dec 2026 05:17:52 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm3821438c88.12.2026.12.15.05.17.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:17:51 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 05:17:48 -0800
Subject: [PATCH 1/2] dt-bindings: soc: qcom: eud: Add Glymur EUD compatible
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
Message-Id: <20261215-glymur-eud-support-v1-1-e451f2cf9d09@oss.qualcomm.com>
References: <20261215-glymur-eud-support-v1-0-e451f2cf9d09@oss.qualcomm.com>
In-Reply-To: <20261215-glymur-eud-support-v1-0-e451f2cf9d09@oss.qualcomm.com>
To: Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340669; l=1269;
 i=gopikrishna.garmidi@oss.qualcomm.com; s=20260102;
 h=from:subject:message-id; bh=KVTdoZNQh1TXpeZ5F39PFuzK36okt8oVNP4yEZxaDiE=;
 b=Ep4jNTl7osJZ9v/m4NjQrIdEI1pdpv+74lD6ApcbuZIDOlupSsbqElDEBIMkSLWnGYauUL5Kv
 Ev8ZhQj5FmxBOunk/DFj3KxtmCL1oxriQKGTwPBlwFk6nPTL207K9Qq
X-Developer-Key: i=gopikrishna.garmidi@oss.qualcomm.com; a=ed25519;
 pk=TkSjNEhrfsj90i3wkABTZtAjLNr2cfYsujaTvyOIDsE=
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b213e02 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=EDrkNSEAosLTjyyg7ucA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MiBTYWx0ZWRfX6dE9aJyUvRRX
 jEJui9waXfanzj5UgkrO6CsbfULsjFmJjS/g/EmlWbnIcnYTk5/BU8AibrvBqp5Ld/rI6xRtHr+
 6qrfwpM/jGsiYc9WV00JYDgmGWJMqgWDQvX3DWUGDSfItrhHASdkw8DJdGOUzoMDRyj8ecbgAh/
 iqHy86xnXYx6yEx25bG+066CxZZCcXWZvd4CtjkZH3SXDQXc/kQkKOE0vSuPz+dFbmB7nMbOyxQ
 UNIo7+xWn4+AZLKy5Ezrj9R+ZpZeTEAqNjylopJRFqk6Vv8RapLbP1oZyXLIPj3iwUL6VouyZ6X
 EtMr0sFBHwLSw9purZ0D3jiLDldmxkD8FhLoyXxM0MmZUvYG6ti9MTloQewQTdg/6ql6R1U/xcx
 GrqxG6ESzDOjDveQv7I1IW/CVMWwZLbC4vivGufASeSEbj5/YGYYt85GBz5XiOs+WetjCLLLZhA
 VikVguENOS84PlA5KEA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MiBTYWx0ZWRfX3Ue5Yb9kZs4I
 yHXsgGL1IrKhT1qb8g503gbwQL9mzn++MwCbE7g02sMDp7dk2DbCstMhL447B6CzRDA4+3NSlGx
 hqYczmvR1EuwbAXnNVX6DRfz7QZoBeE=
X-Proofpoint-ORIG-GUID: 3-BvstpcxLyCVcEh9-HB-wRBR0wLg334
X-Proofpoint-GUID: 3-BvstpcxLyCVcEh9-HB-wRBR0wLg334
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150052

Glymur has an Embedded USB Debugger connected to the primary USB high-speed
UTMI path. Add the qcom,glymur-eud compatible and require eud-path@0 for
Glymur.

Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
index 03de2a542478..81c6d5edf9fb 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
@@ -17,6 +17,7 @@ properties:
   compatible:
     items:
       - enum:
+          - qcom,glymur-eud
           - qcom,qcm2290-eud
           - qcom,sc7280-eud
           - qcom,sm8350-eud
@@ -112,6 +113,20 @@ required:
   - reg
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,glymur-eud
+    then:
+      required:
+        - eud-path@0
+        - '#address-cells'
+        - '#size-cells'
+      properties:
+        ports: false
+        eud-path@1: false
+
   - if:
       properties:
         compatible:

-- 
2.34.1

