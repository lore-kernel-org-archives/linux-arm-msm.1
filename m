Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501882;
	b=hbnxgzjtdqwzAwXyGYZb6NaLO1p9Vf3k5C58rqQ9DHRRQt0gEaMms9uH9nKhBqvK/wCQ
	 V/okmw7O2s2XXniuI4tGE2wBDRgQdWSK8yMkt4JZJU6kTSePV1QOPmfuErfWUL8UhAEgp
	 wh43+5DcoGyEA28OOzUDtP493UDG4JJsoQz3JG7xO7/yT5DedeWDj0/Ll+GnipjWx2nnT
	 JEmLmA3/fMWLI3+HcJYi/Ns4Kdo2kD5+m36uSFaK4bki3lmJUvPS+/yFWXI/LKeXe04xo
	 TU5Sc3WFiQox5vzSsnS1eOEQ6wyoud2mnKLbliUjqAml/ZQupIeIbUzLVjBu+63L/+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501882;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
	b=jqmLgy+r4Z7RTPuh0FG7TO82H+uHEuU2cOMxKrGIoL1mIpWm3v9krLrjjP4uwfCmG+wi
	 pFx73lxOCom1U5PPnGoxsH8T6bL8C/apURkaIJuP9kMsf8OCbq46WXlteR6LKlSxYA2NU
	 +GvOHdr9Iotab9s7ynMgCwFV7qTYEz39W/IbuDBE8fIv99+Z7kZV/pEj+r0a/3RK3NISR
	 232GLNraR8BulSykSSPI5RxkWTz7xHBDpMaK5wNzt9k+Gd1ATAlrggRm6u3B0ljynFot9
	 ItHrtWqfEPXpiElpXJo3QGD8DUcqNV9IvNWbKQFXaVWszJqV2H0A3cnLnd39sgMd10g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BZN9qFdI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i3VMTkRh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3889E606A682
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3889E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BZN9qFdI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i3VMTkRh
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c2lA4071304
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:04:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=; b=BZN9qFdIGFYfc6pC
	afxclHmGqnqL72JVT8L8oAVXzYhzOB68dmiKZbcdFOHBPEW1JCustDmLOC4yGKb1
	EQqH8ilR+MiYTc7f/dpyUBpqU3HqGChR6GYt4+H/8PYGJmz51ZIE+WKj4zhCdDht
	8vQ2sJQ2UijiMDlK5fxgX3zB2Vi9jU8GtZf8o+VcbNFPTDn/FtzJOsN1YXId7sR+
	d+9CpYN+HyYZlPWwSb9anuC3ibZBbggARgApgwUCVGODNDl9UBpIrcspKxOp7XFn
	ofjZagxtsO0j3b4U4Nt9FRXSUc7+OMaWjp44Vx6G24+Eui5BMn71Ov0TBKTexykC
	CqlSeQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h4f6c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:04:41 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20dc236b7so5732675ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501879; x=1798106679; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
        b=i3VMTkRho9Hd8CNFOcj8w3kaHQt1Q81YWy0UV1Om8fu/A0mS3Vmrd0ffTK9EpjJFLT
         jH9OOd3LtZdKC/Sjh45M61ft7yw2md9KjBeJByNXQcBW65QPSeocb8NBGMncqlbbTT/s
         Cy57u1wsXUmOi13Jlwhi1QqnZOsEnAzHpzsjbMln7SUxGGGngSufxUQT2CDT3pckyggx
         Uvtb+Zjqjy0VxdApq2VIDX1ZSmzffd08lJD/2ln2yLHbFs//exFsUt0a3255KmQfvsvW
         UbaGcClLhF0CllmFM6pS32vWpBFk7VNyNbeMXD3m4u5XH7tVD/sbVn5B6YDRdAylr/Ky
         fmQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501879; x=1798106679;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
        b=C2bwdZk32caRoL66uqH+DMP4aNZwm62jJgvW0Ti1Me1qCJ1kIMGXPnbxXrOynvS/BB
         gt7hll0uWhI9sRGwVXKQ6zulgyfMWryzb6Ln8EgfRuFrCsxpiTlFX/9LSrwiRrYKZjkz
         5tfYcm654ZOQviXWlDsJMfD3U+DtW3NN9aHZoapnb76AQxOwy4QE2++Sj2CRdxRujB9H
         mIvufznZlCLgl8B6OmfKYhhCKKMF6pXHmgBwbdvBcvsJMVE7+Pp1ZOH6j1T7VJKPnLrj
         Fkhe9+AEhXEmgWYkxK2QDVcB4BAFvC80WMLin3FxT/67lAYzeUJoCawtRpnkgLBCejtz
         OGVQ==
X-Forwarded-Encrypted: i=1; AL+hErG+nQZWlUU6d6ZXKCUzrFQJ2wfQVWX5120jQVjqDhVPApRzxbAESJr70JTkrwWtdGIuXFarJ6o2WVLgUWrE@vger.kernel.org
X-Gm-Message-State: AB4q+uH5zq9/JVqArf1Q34ANd+wTcgurmdPZ7eq84dBzfuWwf9FJ0D5d
	7tsbc6lUMUpcYhLY526lPfMKDfEPjxDyyiWg0psZumwct9Stje4fBOn1DQyyjVPss6ZsSTMQyJX
	rOyc9RojAkAF+5kRDw1lCsdt796HAk8H9JzGVIZisknysUCyqhBs6DtcJ4W0l8UoegjIP
X-Gm-Gg: AZFdTZdcq4iVIvP+eKgpWkmhCq5LHWpxYKk0Tz1sEdr+7OJ1k6IFLkpheFAZD0TR/z2
	RlJ8g2sGiMjYWJb+DlBv5Ez6FqmtFCj1dmDoaEj9dk3OK0Us2dIchYiC1qlesu5KDbUmyO/EVFZ
	ye7AApz/H05daAITw5w/hshal1QULDuB2cupgCeqbrridNg9T4YyTISkDxzr85BlLaTk9GI9Lt1
	lKC1mHr3OEXKMLWy7yM8Ec1RqrJ4Hz+8Y4+U/7XNwC0EYJyYVb5TQ0dxcDqF2TJRFNjzJe4wQDO
	i70Dnedb4YZmEFeqE1rCv0RiVytvgaw9p68JZ/ZP5Tac0Uvdrh3N71ieqAiHO8MEhroheFa5j/1
	u/ff3EEds4Cn8DhS2Dj6WGhUaG8ZKSi0BvLhTkNI59KvDuEsdkCZ2QepoaXNQny5l+R1g5kQO7K
	PiiVN5fAaDgsABYE9pIMk/lV/Ynfb9bO53ULdoaLhfoiPmZM4Keg==
X-Received: by 2002:a17:902:f548:b0:2ef:f392:38b7 with SMTP id d9443c01a7336-2f548fe73camr13485875ad.24.1797501879345;
        Thu, 17 Dec 2026 02:04:39 -0800 (PST)
X-Received: by 2002:a17:902:f548:b0:2ef:f392:38b7 with SMTP id d9443c01a7336-2f548fe73camr13485625ad.24.1797501878865;
        Thu, 17 Dec 2026 02:04:38 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:38 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:29 +0800
Subject: [PATCH v27 6/8] dt-bindings: arm: add an interrupt property for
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
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-6-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501832; l=1772;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=8YhXJV9nqrtrF/m+xABRa57C6bLZu92kznk5KECYykA=;
 b=GKmFRkTneFs7jAzIKr6neH+mCR0S6Rh499adbv+4m8rqi/+Ioo9vENFl7ZVyjpDwUM910lSQK
 XBWP5dPBR2yArbNJlgr9Aj+6Xu/shZ/478hIf8b7OEp6gm6bCM7csVr
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX5v+v9TQDkGgw
 rCWE1WKxG3Cz5aO0W2y8+0hRTNPh1h/w1IR7/j/nLPrsaLRbrDsHrRrU1k5QV5acfolhrS+xpnm
 PYZTECew3hI7mE7cyUwWNE5aRo7r7nM1KSGSgjRdJLu6UZkkanCuW/3lLI46EqWCirTGtc1CtOV
 Jvp+OtCJjcBMmdiYwt1YgbADK2WLdh32XPd02y0EL8/p85Lzl95cIoGMOhFtrb1WHI/cSvwJrDm
 plmUw50oXFfYiMsoluPqAk4ymQk7OzKVs1lZJ/HbIE3MSoLmxYeaOudZD6IEaI2gumXKfpGBl0D
 aCfw9oco2kFvmhDvyw2BZIcIOmRZwdLehcud3kbylYI+ps/3RFOiR3FQ1yQVPVUtboFTiAsfhQP
 5iDByxdt9F+oAhL1hLAO+Jdur2bDSgamaoHj0VwRNrYnEG2z/4eGeSxaBgtb64dT55Q0SjigGRD
 501arINLaIALisYK0qg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX5YjE6ooKa+Ip
 3xTPDakJlOgKvVOJshNBdQYa2Ne1zAUu4KN6KDr6WjOjvrW9POZekdgTSSvwGUUjZXttElM6WUq
 0ysWytmR0e0ibYqYIgq9JrNoMMXCHGs=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b23b3b9 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=gSyxy6DGYGa4b6s9XCEA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: En6ufhhg8MTGvY_jAL0tj1Kc-LuuqBxV
X-Proofpoint-GUID: En6ufhhg8MTGvY_jAL0tj1Kc-LuuqBxV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170039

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

