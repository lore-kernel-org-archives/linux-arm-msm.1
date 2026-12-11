Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002586;
	b=3m6+0UKWlun9dNgJxgsYxc5j3t0AWrI/dRZH6SRwr9ZWB4j5TNxF+CO3t0zN8LA+VP9K
	 9s3hj4qSiNGDTFuBHZOIK78m5ir6v1sIll2vJH8LNPnE7dZqMPfPh1OP1SCpfLFySC44p
	 pm7Cy7f+TjpdiYmc6E/oQwXgrfAF7119/g2EBJFckERIoGezogmVWY6brKRoA3kxk1nBe
	 SUvaIbOBsPddubMKZgoQyl9w7997aPVvIIuR3aG2bTBCZd/A+xjVKIVJ8h6JRlkMQwYRj
	 Q5+iBUUpwnpalGO55iFAAJIMW6YyTubWIR9s38tPYXNCKeKjVj+QKWrZzV2nIfIYPAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002586;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gKHNN+rB6kMLOUdPRkKsf8QMn8ow6ieFJ5uYUeaVQtQ=;
	b=hEd7pfsWk2TML7AEatTVfp/yjKxD2yoXftTlE2jN1zljAdqAW7+DRnyq3oC20fgvmIsB
	 7hK8jkwB8eyjs4m0LxzshF81EYmp4JfmG1YqktJBbNewRYTQPUFAhBMu+Q5xlCc33dx6J
	 TOr3hmUl1abiNGa3UaEYGZCp8DJ8DkS7ved4+5d+VdO3VwCaBpmjXwVZCnG4HNHT9zGWQ
	 cLuxrCbHJTrxPizm39hf6A+Jl9NuqJ6aa6mnYnN2dQi6AcYFnbHAV1xfxuFZkjo6qm45F
	 n8FjR3cuZtiAo73UWlTLS3n5I/0WRzSMnQHATPmB5ClkWLw+F6gBY/+VLASKw4QzGRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F0fDfbKf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ikD/Affr";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9D3606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D9D3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F0fDfbKf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ikD/Affr
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvgg52837533
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:23:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gKHNN+rB6kM
	LOUdPRkKsf8QMn8ow6ieFJ5uYUeaVQtQ=; b=F0fDfbKfBwpRlXVvnH6blnQs1ni
	eGusfugWfhzkcSxyr3hnud62lzmh77XUA5ON8N1zp0WxdFHJTgKz8M8HR7ZMUChv
	3gDA9q53dQ8F2bGtl9Th4Al9l/iYZ5ZJoTQ4uwptGTEqJtMdecfXF7kwsF2ljZVf
	STeRVy1w9BmBDPZ56TImh7kr2OFFIlN8xbPHJg8R0jvV4fA5yhwL/xXMxqOoJ1rw
	NRuL+Ee1IPDSFTvsV9Lwr8zs4JgDhTNkZwJ88656ECe5BkdJdRbYo7SWbmx2D/+G
	I+2BkzsUrYaV8gpDWVlyIkeIe+z4M6WKL4muZeK8LZQ2gMZPGUV6gsuO0TA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1uudc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:23:05 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e798e36558so575702b3a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002585; x=1797607385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKHNN+rB6kMLOUdPRkKsf8QMn8ow6ieFJ5uYUeaVQtQ=;
        b=ikD/AffrU18rt3rDyGxWjToJKC3Em4S4a9q6QrvdgJ8ufJou+dt2vA8d/5/woUo3tV
         nMlusB/d3WabDulOVwyWt5930TfiJNJ53QJNDf94lV5w6h51YvGlWRRHhCq995IH2b3D
         rOTNXu471/vR5/wz0IkslV6Z48OzJiwigQviLkqAfri7Dslhxiue4VXa++uZrhb7f6ck
         QW3i0P9E+gbJduBkGr9i87MQvo1ce4ewP7lTZN0NuGb54qtmDB5lW0k6SDoD0ZqezUlZ
         zSp7Vm8IXEAf0tu3QYTEtBb7ZMwWv0OwaMTSe3z/f72O7Gk7nLKJpidf5vOcsrW8jg4M
         K0yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002585; x=1797607385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gKHNN+rB6kMLOUdPRkKsf8QMn8ow6ieFJ5uYUeaVQtQ=;
        b=rhIRpK4ac71MaA7C/YWkCZjSG6y5fJxtKuoSFId3+Apk46czBC3mOQJbVrZW23bOjr
         bNb3GNl7gtU+txaYw8XhigoSCXIMSy3A58OniefOQ0Ppzo2Z5Jw14Wh3nApPXu5134hF
         lSw56t5FjM1bvlcuokGacg6m5aMdEArmoewGtcor1Ltxe/S7uYYrFl4U3g3zwT22CdgT
         WpYU1zFIepYO4JFFyUCheS2HIWTkEsPstWxcmFKUbn+o3uDnweFo5nYTpifYtx/xpJru
         dFjKynTTpXa9bSM9ycAAufuGDzGioa+EyBbaOglIPdpImx0vJ8XxAVSL45MCydOQN5vA
         RAmg==
X-Gm-Message-State: AB4q+uFVn25/7i72GtIvezG1RAPvVCtKzadgO0yExTXIvwo2Aede8rao
	h09Z/ZbMPfR4QW4Z2uggfB0fTG6mxauNj0z6RS9sSchZZwIEp9Cg6JgozvbEndSREwNakSc/w/x
	Ef2wxl5XzRYhuG6RaUQIKjSzTHaedD0GlwxnlkH7fh1/cW6NjjQ9JsOjrZMl52eGeAXdR
X-Gm-Gg: AZFdTZfetMPIR1+CFItuYavF9c9fAbyzyepExQVqbeO7l4+2cEO4wO/CdoQ14yGGHby
	cRferpu8PXt/ey+xZm8nbWcztrgHVQhnp9xlq3LQ1r//f+tq5B2ls9mXDugdJV0V3/V2XiRVSzs
	a6rMTLDI5sLY8M2puXP+7sfC0/qOEJ8819vGgjYmpY/iMYO6M+FAjJi8nyoKM4UNSVF0ZYhyorw
	KiA1WtuT89F3/L6vxEt+swU+i2IsPXUstlCiN2DNJgwqLxghTLoOkIA1TWDxqn+luavaKAb4/b4
	FQjHDfR+3usfT7Icia9zlRjqXzTdWBhlvGi/rCUIfpz9iJavm1JNtNKAdi/+BXLuVKqgc8s5pz6
	2BjGBgrzr80OmlwNcF1+UujRFmlxpWe29D5Fb6BzQVKNf/1YQzgMtc2aitBAzmOAFZlwc55LzNa
	719uwSnicgvgddOulXTzkiJB+1Qxcy/dKCGHyYZXMLlJGa3qYs5D/hg1yR
X-Received: by 2002:a05:6a00:1805:b0:8e0:2018:1490 with SMTP id d2e1a72fcca58-8e86ff17530mr1211327b3a.19.1797002584582;
        Fri, 11 Dec 2026 07:23:04 -0800 (PST)
X-Received: by 2002:a05:6a00:1805:b0:8e0:2018:1490 with SMTP id d2e1a72fcca58-8e86ff17530mr1211309b3a.19.1797002584056;
        Fri, 11 Dec 2026 07:23:04 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2550957sm2049074b3a.43.2026.12.11.07.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:23:03 -0800 (PST)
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
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: thermal: Add Seca TSENS compatible
Date: Fri, 11 Dec 2026 20:52:58 +0530
Message-ID: <20261211152258.1300224-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2d8b5fdcdff1f5d0df738d84773b0ed54159eee0.1795517630.git.yadu.mg@oss.qualcomm.com>
References: <2d8b5fdcdff1f5d0df738d84773b0ed54159eee0.1795517630.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX5bVj/8xKTfXW
 hvKYjSVakCHzV4tOBHTGbTYlX+5F6S6qmSOw/XLPKiYU6Voqh4qpLzMnq2TZWXyAsFgHOek1091
 PXlSIy0f7aZwk7kyy9Qyo/nn+K9+pH/lCW9vn5t7vf94Pio/I7u7b88EjvhZh2EnFOPY9l+wrR1
 P1p53GqxELWUiy9MkACcdRFRCPrke31Ux9QeCoz7srANAlNU+SKfVP6ojvRDYrrIza4V3NhXG/1
 S3aOBH/pEi9QM8mOv2T6XjmgQG3HP/mK8c01cPVyM1FQBTRvB0N/fKBKxnypVLwfjFXNJZRLy2D
 Uw6bu/aDN6ZBfVHhXsYQ/SXsIoFiHm+lLmRD9uluq4zAQatqZlePjpb7cBindPgDYKmGX3gjGJ0
 +rY375WbZ1/0xOtlo2I0tY5LGe1pEV8pYolgXl86y+FLNS50qUTz6KvVHIYacVl+WZBOm7JOYYP
 /0gtjsuAAtWOo/fJWVg==
X-Proofpoint-GUID: MsVxamL6iKTPJb35Qty201gRgIcnqp2w
X-Proofpoint-ORIG-GUID: MsVxamL6iKTPJb35Qty201gRgIcnqp2w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX67MuweQUz58R
 DlT04mFeziXrQF02DC+he2ntmH+ALu21rw1uj7Qn2VCPZ/9SP7oSI40h04bzfQYms5gTvmg1Lpc
 RaYD5BTzMT3jWNwcelVC91qbEXfzBAM=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c1559 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=1wLGGuv70mGL5rL_FvgA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

Superseded by v2, please drop this one:
https://lore.kernel.org/r/5eb53455418350f2f2a515ff39c95ab438eb2a05.1796213729.git.yadu.mg@oss.qualcomm.com

Yadu
