Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728849;
	b=D/qX90N64R7wRtpEvyd26JueqmNBVHe4CJi870HRR3iXcvUdiNVSoTzlp2u4cXWBWRXE
	 QubwcU+8sScX+17MJEBS1SmARDWpQAxbtKBqkpPg1GjzUvjN1UHMVzY9IaNUc2DPlIZIl
	 F2TbdHe+BogRSpJ904fDh0Y41qNO++kT5XU4J+Q7KDeczrFLUquZ/r10TbRoZ26QXmrHx
	 vJQig0kNVLMZOMR1grcGXzfHGIw27wa28s1FioqXcegOBE1lEIvqhobS38y2QkyPl17Pt
	 cx78rNsUtajBZH+x508oyMyXhroL+HbO9i0h0U1+UFvlGp1udWzPxka86X/5spH2TBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AFVNxqo86HL5hWOS5YCiUV0laHeglxve8MjtPlLg7ic=;
	b=wfc9bKgJnFSde3EoLOYZhB7dhBg+/IdXeSkVlYGDXW3nPnhpDKZhaZKsKbhzoMpxTzfs
	 dT78uwOFKsdSxYvv8tjwp/8e8SjmZ1+H5D5he9oEaC0GaKhjH9Znt6EPoO/YYbv1Ip/s2
	 d8qy0p0TkoYzRU4mQLlKt/Fgp3MVa1vU0SVfQgWrF3nD3VSUnf1X6oGNryATAJo7jVUol
	 CvGAryUwUWVaUQYz/Wfgwjcvjnaszk2iFC5ab5QWefCshyWmOGG0grkpEAiC7M2wGUbSJ
	 Br62mUaoCmnJU+q+/pJoBCPipo7qI4hAOEUL6heGvwul+JBEfMUr3rDvPysmbQHj6yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l0loL57z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=epVlAiMo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7701606A683
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 14:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7701606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l0loL57z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=epVlAiMo
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCg6Ie1184831
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 14:54:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AFVNxqo86HL5hWOS5YCiUV0laHeglxve8MjtPlLg7ic=; b=l0loL57zyO1/KMa3
	k6CjcOTu73k1UJagRu2iF6hxpJy8Y+ZstDYb/aBbkxjaFj7pPh0RlZBFVRF5Ou1m
	WfuaTneJ1K4Ji7QZbVYLXaIDL6chvb/bQNZck26WttSBOazW+Ygz6eYJPdmZgAy6
	vi/DiwSVQ1HaOzsf0MVP1iRVYQJHH39QIC1RLElwAcuN1/66Moriys3SWJXo0oUb
	iTgMQWQqWYM2F8+1Rl3KUtAoHRWOWZEGOBXar0z61mH2I2o9trb2SQnEqjlWpMsd
	DuXqcQpYnKS+lh8iPKl5kgfodiSY3+fqdZvpdbyzs6MEL+O3iZh2jp41ON7a/Wpt
	RQDwhg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwpkf0bws-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 14:54:07 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37beso1800270785a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 06:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798728847; x=1799333647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AFVNxqo86HL5hWOS5YCiUV0laHeglxve8MjtPlLg7ic=;
        b=epVlAiMotjacIYU3BGkqQuFm37wV5ideCLRbJevoM229HOoaCIJn8HZl66z186Qab8
         b0JMDIcp4XcnUIADmrOsW+Bt8USspJPSQ6NpOIDRgHy7M4zZddJDUg2bIeWeSFDlnrxT
         bZRf+y9IFK8SQRZ6UCNX5DgzyrUWY9PWH4DY2q246YJSGb8oIJzq4bfNZl9tqZlTknVO
         ZNflDdn90inFP09SbpzdQ3fL7aypTnTGw1dGyUmiEacLlpJShIyortMGHpRrfFezTgxQ
         54ni0aU9Q5Pt+imZhEqhfcy0rWc06gNGRKr98imTIWAFJwR+8VJIJNBqlCWl/qhhyNPX
         wsoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728847; x=1799333647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AFVNxqo86HL5hWOS5YCiUV0laHeglxve8MjtPlLg7ic=;
        b=0oF5SzpkVHzDdTdAbW4GiZ1tQ5ytJuU2ChVhEeL8Pp07arDFijs+TJ/TcxLfnLWh2s
         zaO811tuuz2auggUYjm+7xJirXdgXqyfeicsSMwl35aJDMHep0teQNW/3fdXx8ZXpkLy
         kDgkCu23d+4mziQ1V/hssZWiaa23s4WOQ2+EiSpITjlMi2Bte6iO3jyYfCL/yE4auNlT
         QW/yUR/oXreCTXoHjBhsD/AKgJl6K9paxkstmgTCTD7Z45/ii+/cr57rLTYxavnytIxl
         42ramllJwfMwpReyCGphE8o9hYGK/uUVi/bG+Wp+QtqhurHh/1lMpZimXuiRG5Tp2oqq
         iHMQ==
X-Forwarded-Encrypted: i=1; AL+hErHfOl4u4wU0iRPZSCE5Y2qYH0JIjYt4vwC83ZLX6gl6MKiFtiFb44wAJmDLkbLwAEAOA0GHrqaVD+zVFuOe@vger.kernel.org
X-Gm-Message-State: AB4q+uFrG8KtALJTcu/QNfZ+2IEj5mmFXk8jBgdPRK7Z/sPy4JO8+dQC
	2usxl92B2QZVW5bai4ItACBsu8pkSIihSSKvmQ5TmBSd8EETenG/dp+quANTozdMeg39h4tws52
	ir4s892vFTricIgNr6q83wLSUImYVvGDPLPL3AHvbKIgpKR+szu9djTw1iuyuYUYwQ/5f
X-Gm-Gg: AZFdTZe2/4DM6eZcK/YYk7kEXiouArP0KjGMAeatMgCn8ktJv18skEe5p79RTSAdPF6
	f+tcD3f7V/8ygPgYSSOjpX50WneOkwHgRqcIBHsK9fRGVpQLcS/X3c4s2QTKiLu8eFP9Af8VDyb
	z/qjAKKP150Zirwfi2jMd5h7mS66/DTvquT0DcHFhX9EOzWMxwpCGnYUpS2UdKl117Or3YXwM/V
	oTkgQUS31JxY2vkVoPeWYKdwhSs1R/mmzNaVwOIsf6ne/cyCMlwOQ0e+zbEdnINOCq8u0q0ciwf
	eZ6oLjCvoM4oSDI+bMRVb6LcOmbqg/HI7rOjwB68cl4P4yXYCJsssZoPAFW87OA5uDCtC3CCXQQ
	AYgvP1kallrfAOSnOF1mOUun8olcv4Y9oHZMU23idFZRr4AM/UkoQnKjKknYlyswLEXUVxu8nWj
	fiwEfx6DC6K5ipTlaWcsPHs8UjcYSBqcO4tVM7lvWKkOudS8jK5cH/WI4YS6fBLfi9oLzP6IRU
X-Received: by 2002:a05:620a:46aa:b0:93f:18ba:bf78 with SMTP id af79cd13be357-9562d278ec8mr5827613385a.69.1798728846858;
        Thu, 31 Dec 2026 06:54:06 -0800 (PST)
X-Received: by 2002:a05:620a:46aa:b0:93f:18ba:bf78 with SMTP id af79cd13be357-9562d278ec8mr5827607285a.69.1798728846257;
        Thu, 31 Dec 2026 06:54:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c42e1ac8e1sm58426571fa.26.2026.12.31.06.54.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:54:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:53:52 +0200
Subject: [PATCH v3 2/4] dt-bindings: usb: ci-hdrc-usb2: allow required-opps
 on qcom controllers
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
Message-Id: <20261231-msm8974-hsic-chipidea-v3-2-dcf4819fa96f@oss.qualcomm.com>
References: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1266;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=nBh+Kw/xKV37u49LxpamrQlEjs7sohb5dbqkIPMgXp8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNmyG3elHqvU8M1KymWZlpoTXgI+50UyYNS9oM
 Fbct3L/PvmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZshgAKCRCLPIo+Aiko
 1SIcB/wPrUw004FPR9/XRDWo/VChwwXmCsr8lpr56o7JUZJ07T+ZfJXG98o18/1obrG/jaZRy4d
 oTHuWTSx80aYRGRtW6HzNVdjq5XvhgZc2gnlHIHYdhkvxThEynDTNUYRNtx69uc8BgcT8l+WCYR
 6+mwf0LdsetvS/yL+RnILJAY5O3jGXNN+M3d9kZdiT5TOpS8PtbuuqkliiIMjJwXhyxKKUHr+KB
 AsmtG53lIpnAgSHi6Aq9zutRBb4+SFOKXk0m/3WWcQIjilr8GFcfMH2Qd/6HmHqg7CwihOTNdHB
 e2r0HTQU7HY4XDYXu+1Hpl4OF64UK3+HQfULAxiORwxRcqCt
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: QW187bw0PzHuBR491KO3Bo78iMPMPsEJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfX/G89ue1z8aTf
 K3cvePw5kiUax6u889NT3c/I6TF35HoyWGLDFBp3p1Pu2qmF8XovanxnIr/0fF51ePmBkBO26On
 +7cZs0dlGpdKO5FL2KaU1c3X0hKqbw/zTfgqX4l35Zbovauln4yAROHHXmsUkm85Gmad4GwV2YB
 vJN2FGyDImZi6L/dkPvushUR8xSHz/vraf+HPjkSKIU+A/NZU0e/dvh3rCzLVajLsYe2XgLX2os
 TCoUuvRyMoe0UKJoWj7D2319pyQpctpxTPbocglQz7Kf7qyj5aSWIw1BPbTyXss/Z786ByrzKLc
 5Sy9bu6CinU0GxgT/32qLrfiFoILmm4fBHI7TGEjHCzqgWDUhYg6rw52AWnBBSNIuzElabhi8X0
 vLRxKRuMsG6CDByZy3IQ4l4U3KWvouUno5FsFu11unRSun8lTbC1tEH0uS0jr6H0fmeq9ydnLzU
 T/1ROdTMnXf2Lm4NtKQ==
X-Authority-Analysis: v=2.4 cv=Nc5zRGD4 c=1 sm=1 tr=0 ts=6b366c8f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Ug16xfdrUYmxLGc8ajIA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: QW187bw0PzHuBR491KO3Bo78iMPMPsEJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfX0uEKMBoTx4Ix
 3H6kXWsOiz8d1Hmv0cDf67gYhMtZgcBHwqroxGySyVElexDk5/tGxQvrqik5IsE1N1FfBNmuamU
 gsR91kqiw36fMhHsz9RxDBoGNOcuo0Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 spamscore=0 phishscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310059

The HSIC instances of the Qualcomm chipidea controllers require the
VDDCX corner at nominal or above while operating (the vendor kernel
votes the corner from its HSIC host driver). Allow a required-opps
entry so the corner requirement can be expressed on the power domain.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
index 54c8fd070b12..1d100fe82012 100644
--- a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
+++ b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
@@ -55,6 +55,9 @@ properties:
     description: A phandle to the OPP table containing the performance states.
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  required-opps:
+    maxItems: 1
+
   phy-select:
     description:
       Phandler of TCSR node with two argument that indicate register
@@ -115,6 +118,7 @@ allOf:
           maxItems: 2
         clock-names:
           maxItems: 2
+        required-opps: false
         ulpi: false
 
 unevaluatedProperties: false

-- 
2.47.3

