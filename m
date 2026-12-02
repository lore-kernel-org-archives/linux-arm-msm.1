Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213739;
	b=BgnMrBYcYccsKtfWtZtPHeAzEQ3sdiIISK+CjTpPvIlG7mhTAwTKTiMtoh++sEFw3U6f
	 ihE5tFTfntppVGb5Gxod9GehX5kNgiduKRhRuiH0E5YuvuWcRkpq92LaTpxL5M5li0m/0
	 k0vaYXot4g8QGi6B4BkkeDeKnXzf9nxwSEHgygPl3jWtSCw4wIHnHi+cLDIE+ppNJ5WP0
	 qTQSvZgctiyZlnSsNPzfes/MlrqIdvtIIdAxrdzBxwC3EQKDos8jEfXYsQ7KnjDChc8yy
	 BBMzEnO6U2BcMsPJE3ajoeN+w/xN5PlgRRlMvf3pd/6TSLiylm8Eup1YZO6Gdfnq16g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=X75X6+GnoRXloQSgAh3VpoliR7vuOln3hQI8XJ5VIEY=;
	b=5m261tT6kOGmXK36/W5DIrGyC1MPr/VT3RFt+oQJ0aWlLFBgZNLoaL50w0801QicT09t
	 4evCn7lbe7xWYR3ctT7zUpwVv9O0cfn7Hm6Y7xPMZU/J/83nRLXGb5oPxITq6OXPaEm5s
	 eiI0LOp/uP3y/EqpR2Gqs6hzVVbcIHv4NL9i5JEfnaaHIQ09876oWxtLsophZvUw5toJK
	 4WlgyDKktdXg7oHeWaBOP0mWLoe9hSJ5LTw4P+H00m83Lu5CoNWDIJOWo2P6oJ4dbdN+M
	 4Y1RkI/ZTqG8y19iY/7rQXkwUnwoENrlHJMejiEEdnYt38xQIduHsdy/OFZdsDTQEAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OHaXaymg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ScLUW2CD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE33F606A33B
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 12:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE33F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OHaXaymg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ScLUW2CD
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B52Dm2143283
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 12:15:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=X75X6+GnoRXloQSgAh3VpoliR7vuOln3hQI
	8XJ5VIEY=; b=OHaXaymgtlRTAwB++r5VSHKVS6CNgGSFxoffR50NTkScuMHjdkw
	OkdptkMzmuNaoV4Zd3qm+WhoVerlP5lubb5bXLtHxVz2YViBTrQW+aB58Px3REaC
	+c9QolpLAcKP0g7g08RWuXi90W3+vesERQbSXtVk0So8Q/QsU60T49Yn2ngJra82
	4E1lSWD+UEcGGjfwKpPkRzwjox0N4zGhSY3Xn5USuCXkpCojks4mD6Sj5E6OKOFJ
	/AlDhWkQIe1DEG+wxSxSBnJhng2UdsqO4MOPxCw4ZezsTHpanI4Ybh1SyQccNDmA
	X4uPZZT9buVdsK3CW/3CTmC39fmAQVo/gVA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56g7tc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 12:15:37 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cde9044a96aso9102970a12.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 04:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213737; x=1796818537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X75X6+GnoRXloQSgAh3VpoliR7vuOln3hQI8XJ5VIEY=;
        b=ScLUW2CDe32fxTnS9MuDd0mxYNo5xYHy+X1lEBhDmeIVvAXo7Afr2Hm5fSfjIxJog4
         aMmvtO5ppOjQBDf6u2jV4fzIDq6ttnvB3Ied3Zi08r8hBh+4DcPuypgN7OtOVnULQH0J
         DcSENfp+1w+5RtkYSq4t6NEH7Y/nERreO5JhOPmmBuJB+Q8tJ4ox5vefQ/QmEm18dV13
         vRWIyBzwOzaMrXBC0tScFsp6sWrCu5DuY+LUxYQL2m0bsY08HuaqW+TEpv4qigOqKfaY
         rGWMxcKl+Zpt3emTJ5PVnrnOKsmzrm7S73BdxiTIS8P19dod0V75pMeDdarHVBrF13NQ
         rCIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213737; x=1796818537;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X75X6+GnoRXloQSgAh3VpoliR7vuOln3hQI8XJ5VIEY=;
        b=EanBgwxKWLubmxgzmbTUKQW+ybTpnQXen4gfxOhvn6Byqu4I3h/Vzt4RQttYUcpfXq
         NFVcQrZ06S7L4RJV0ZPHx5M2tHl4IfE7TxgN5J5oE4A1NkJKLgnOT/Bt7gHaM5KJUYub
         5RKpesfFp+5fPhOEqKIZu1usLhgIOPpRJ4HVPkBMNAUp4zFKYqqN2VDVKwYnu+HKRpcr
         yCzW93eI/YmR9fTINyIkJaat3wFI4vpn4BcdyenGrihm+qmQBMQgUxsjZhRnjhkOfeeX
         2dzKzX60bJi2b23EoJxZqbOGvHnmQLQ3rPnGVO40Sdxpblb6vVz0bsO8ZXXdDHeFxrZ9
         MspQ==
X-Gm-Message-State: APuU4Z+DN95dTvNV2KBfxiq5/dpNVdQsz80K7m0NQKGtXMm+/TetKMJY
	r5cQ7f2KjTaJvJH9MZY9uqFyJlj8EhSvYSkSfdP9H3yvem0yVPP5Nz8HSChWnmEVkpoQvhhu9+t
	AhishIRBwqDSN1qv7j8GBcKRyI4SfCEOy4Zon5eX3KR9mkN7YcuxUhUBJOpmjRZOzUmzm0Urgag
	Zu
X-Gm-Gg: AZFdTZfuXEUNGsa8Tys1+Z034rf889uZTnU2AWvK/jaUseeo3oDhU6zoj71s+skRGJN
	OUm9s95p0DMtl1C6/AvPEwB6WKYgdzzRxhvvbUEsZPK/2b1JAs8qEIS1MUUFb9kh9RYO5zvG7dy
	9fGYBn2tshcxCvRDJaL6X8zWFnAvE0X7GjJRGvasN/zdg6VAfrtSzevtqJyezkit1TjGCfTxyvZ
	VNalfdhsIB5fDSh4QeGNIWPuDl3IdEyToVYCJ8qmnupFu1qtLOi6dDcpKPyt/ZqfNfunWvh1uud
	Ed20JuO8ltQsnPanYSXEcu1H6e64KcItec97y88287fwy/yHMTzSlTvdsR4i5WgQSnf/W6LUPvZ
	xJq9q0YJENMLEg95eZ9oZvLYyM3dcXMXPwXa+MlgDQX5e9kG/bplH5/ES/Oxrpr55yuZmXVtcMJ
	UrIy8Ewtlb5Q/FWaekn9GCviU2c2ZBynnlYZlRkGHLJeqiTygCaute8Epd
X-Received: by 2002:a05:6a20:431a:b0:3fa:6e4a:a311 with SMTP id adf61e73a8af0-4014d456c75mr46104185637.52.1796213736678;
        Wed, 02 Dec 2026 04:15:36 -0800 (PST)
X-Received: by 2002:a05:6a20:431a:b0:3fa:6e4a:a311 with SMTP id adf61e73a8af0-4014d456c75mr46104155637.52.1796213736254;
        Wed, 02 Dec 2026 04:15:36 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc613csm21759624a12.5.2026.12.02.04.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:15:35 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: thermal: qcom-tsens: Document the Seca Temperature Sensor
Date: Wed,  2 Dec 2026 17:45:29 +0530
Message-ID: <5eb53455418350f2f2a515ff39c95ab438eb2a05.1796213729.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX36R0wmPNpG8i
 c3prMSX7tsDWu/ELOlzUwhh7lbmo/20pyBy90E1CYc2rkynCvVzRgdt0dlTkCbQ35s1jNLWj2aC
 Q6iJRefxbcBXt0tTil+xgTnJkytidAEosTJK8r29h4FBekQSlx+TTHiQumRgDIOdPvLjxVxAYnB
 fBMDAH1ZSuYOupBBF24EUh0gLVKBoz+tcHgs4aZi8WmYAWoCk45yiWnYJ8waIlAHHy9MQD56/CY
 36pUbEkoRo2hspZAd9243M4W40cPt24DFLqs9ey+EDFpbF8BJXIUQLPdPqciE8UEntDfVQMoT8p
 ZW79Ex+ns/nYtaJ5DWjTiD/Xora5+EiaVJf84duTCIZ6w/U7hKFQJk22rmuwA+WqCLeI13IIA02
 siUN0VG3+97Bxbz5gRKXrb39b0xgpjknIaV+q2HVcWIo+wsml+0F46GwZ5OH6f/jWvrU/L3J3B5
 +pu2JObTXx010mezPGg==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b100be9 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: WyjH8zFLq_dj6JCbBe6WB1gBdTwMxJ1T
X-Proofpoint-ORIG-GUID: WyjH8zFLq_dj6JCbBe6WB1gBdTwMxJ1T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX0M0S0TP7ucLt
 Hm1lfxWzVuYpdpfokfcm1iHfXmL7/SZ8Hmx6pNICRcE5WfIPiacBb4woAoRGl5jjJkL8se8pg42
 th8aEw0+u+j+/1rZ47IkwQ9q5EkLUH8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020048

Add qcom,seca-tsens compatible string for the temperature sensor
in Qualcomm Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using this compatible will be posted
separately, once the bindings are in place.

Changes in v2:
- Use the qcom-tsens subject prefix

v1: https://lore.kernel.org/r/2d8b5fdcdff1f5d0df738d84773b0ed54159eee0.1795517630.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index c78074fbcecf..a96f51feec87 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -78,6 +78,7 @@ properties:
               - qcom,sdm630-tsens
               - qcom,sdm670-tsens
               - qcom,sdm845-tsens
+              - qcom,seca-tsens
               - qcom,shikra-tsens
               - qcom,sm6115-tsens
               - qcom,sm6350-tsens

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

