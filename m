Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877847;
	b=bNKSmVLTJ7ogliccaPGX/h6PzuevMet9ni6K18AQZ2IEyrndvyY5ITIXYWqbk6Ay9Qit
	 E/cxOkahdZsP267PsKtMygf5DhK3ekjwmzNanWJJ5tv/58gQK+JACLb5XHY6RG+Rg+l68
	 jy8BN9qnme4+OE1Q95x1+gElT1lZI+SoAaLVnWKj9FOHvV7kLswY2s8UbEBL5ZpHs5Ix1
	 rJa9lgqzTBVAx2JNY5gqLq4eapZrExVBFny5ZlAtRM/rwAQ6pPKHhhKpLZSQoiAVSb4BB
	 PrxyWbg9tmFbhBGSReL3B5ztiLwSNkBXUTdP5Cn0vG9ILw67cZ8hVyJFoT76RyXXFAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MEUpN6DlFwxSb2zWoYePoyMtyHNXwO5DG2/3Zjs+Krk=;
	b=z940VEy0Cg+7qX3w0Gb+7WllkoSOV3FCKENiydg5lg4R+TwTjiC53vmDEjCj0RQRQj+b
	 9Rljs3mbvntjiizb1hxbb6jbIJ3Y/bzoaTog+J3bF3/PyGKJkhzI9uooZdzMEb7va4yap
	 mzsSwzamMty+lc2RDt9e77X0OulA4SV9nzrM9YXWRy4J15BJbvxaVqhyK4EZ+oL0kqYN0
	 AN3y5WzUjPWHyysoPiy+qdILe9Ozi0FIX54tWgOrI6cS9VnvLJUyuYA8kO34fXkf7Ld0E
	 2OHYUobIBxEtz3A2WS6CTGTuaJrpw58KkppSiDmMItGmy96rXJzyUdkx6WdLiAZmJag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Omsdd1wl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FvFxyJby;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13254606A325
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13254606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Omsdd1wl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FvFxyJby
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9MewlT1062992
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:44:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MEUpN6DlFwxSb2zWoYePoy
	MtyHNXwO5DG2/3Zjs+Krk=; b=Omsdd1wlEN+55RTHXo873yuPRbaWn1tMtWYrU+
	qyjN6mIH5Fc/qBNpE224pAtZXJ0Xoban6ZSUJOyL94PQ/Z7Hs+XPoGgY1Vwu7n/q
	JxvW4ZGd9886GI0iyy924nsl2U2++F9/Dp/TmAOtm3RHLbuYUHidIiKJ+Un+57si
	28XipF1ZQBnfy3Rk5XYBLSRHihdlFIj5G1nOFmrXO4Dejj/f1yyUjA/YO8xHUWVw
	fG0wl1qMDulVZf6jJQPPctT/GeVEJNrat2pMkSLDzUKCep/9d1TLb1AUhL9f9/Zj
	cR8kmrCRgGIwZcZIeTpJioO0zS9OXV14T8IMNIgPcMuJHsZw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqv4jj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:44:05 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso3034336eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 20:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796877845; x=1797482645; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MEUpN6DlFwxSb2zWoYePoyMtyHNXwO5DG2/3Zjs+Krk=;
        b=FvFxyJby49UHIS/GyGhM0eDZgaAAoL2gUvGQE88Zhhc2CtNRMwwv9unnsCMRqua1hs
         vkjg0xeFiX7yz8ZwmqEYll7rN+25b3f+vJNr1wCrEm+2u1pVopPRrnnM5XuSrGqx8ejl
         HG3jMjXWR7KX1ZvasapcxwZ32EfDliFvPDK4erAenQVyW0aeUp7pixwG1qaQdf8vngUO
         h2BL7pkuxP4c9m4DpwTUkeRYKhMu0bf2jS1FOdCsECF+r2UoaYnnDGn52E3/QXRf47VW
         kWRJzBBgOCwMdj7qPLcH3+3WdIhVBq6nuL8NBNH5/tk+owU+SvA5nRecWShLiczRg47c
         I8/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877845; x=1797482645;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MEUpN6DlFwxSb2zWoYePoyMtyHNXwO5DG2/3Zjs+Krk=;
        b=ra1TrPuJZjH1P+NkQ3S7h0dHnqpapGaJUbwpj+XMsC24E+EtMts6rd08biog01BJ0U
         Hv7V+du2FT2xm+bBLeRddd658fSw/HVEQlHxtTzyzR471zw71Zu7ZicAoYX+bHsHcSEY
         s5PsQEArE6RNciaj6d68iHCFCf0aM+vq4VpejZTIy9j3T4PmNYaYSLOJRbjT9dxVv0RF
         LnwsxY46E38FvvFE9Z4lINFtb7le50YbOjfwchoyiVY+2DmKddrB2ES9u0SlHR3Bnmpp
         vzEdsoBen2lAKAvWItswr+2/1mqdcvq+u3NgN8W/W2SDDSYW8Qv6KQlvzQoPC4OLHdZw
         WELw==
X-Gm-Message-State: AB4q+uEAt76HALdDwSOZLEc5NEUYQRV1kGC6I2LSfKfFnL9CoLupZ4B9
	Gk+9wyoKkg2iM5ytGJc/u0+tgnmAxFfgQ5PfdLjy+mQ1jE6PKzbhjUZB66y9GQo2ghcRchUIYX4
	03wvWZlWOsVtKX0twK7qUB31nsIy1EQArWtlU+OsTBdFpQUS8PWVEn3nRC7w/eaGn6O3e
X-Gm-Gg: AZFdTZe74mHsjx1Cc5Naez94civFYG0qTsWs/Rd/FN6t/zbDrnsqJ1JuByzy3mTjq3m
	PoWUQhCKDFMnva1DsIsH7YtRoh8wztSWCoLMmud88pxHuO2fP4dN7Ssto7vsEDtHboVsQAj76q4
	A9EtKU/rGFU8OOPn3FE8yAxOtbJM41Pi3QQ79PIzs6y1x1M6t/oCQbdKOy7m7+Bp0VvOcDASfPN
	1X3Z/Qrp25jIfV1YynDYZIbdRERKNZ7OtBjLqHZDTFDUdGn0QpAXVsuJaVs0/hH9fHstk/Xd++V
	r9QsmMmrKc/1h1Q2+6+LoXDZEKvQpy70mrqH0189LBTGLFy8xxN+WSmeFVYLm5lbvbOTuFPxjvD
	GfYE3DfIe3U6b4YyhYXHUpHl1w4OP9FkYNwLuM4CQlDJsjcRw7esG8V+RF8qUqHjYSE1Sbwf6Mu
	OiqJjrF9aumydodksxHdQikDu76RbNfkT+VCr2WGQXkDWLDY0aIH2EWS5wx7LjAwBjav3wU0tF3
	DnYk7XpAhRN
X-Received: by 2002:a05:7301:1a0b:b0:387:4409:ac6 with SMTP id 5a478bee46e88-389bc3a24a0mr4814409eec.35.1796877844811;
        Wed, 09 Dec 2026 20:44:04 -0800 (PST)
X-Received: by 2002:a05:7301:1a0b:b0:387:4409:ac6 with SMTP id 5a478bee46e88-389bc3a24a0mr4814382eec.35.1796877844099;
        Wed, 09 Dec 2026 20:44:04 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm13243617eec.24.2026.12.09.20.44.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:44:03 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Subject: [PATCH 0/2] pwm: ipq: Add support for IPQ9650
Date: Thu, 10 Dec 2026 10:13:57 +0530
Message-Id: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAA0uGmsC/yXMWw5AMBBA0a3IfGvSVjy3IiLFYCSo1isRe1d8n
 o97L7BoCC1k3gUGd7I0Tw7C96Du1dQho8YZJJeRkDxgpJc0Cnmpj5GlKlFxWLUiUBxcoQ22dH6
 3vPhtt2rAen0XcN8PwNYwdW8AAAA=
X-Change-ID: 20261203-ipq9650_pwm-9a8a75bf13a0
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        George Moussalem <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b1a2e16 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=hSYET9LbwbRFVwI11HwA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxOCBTYWx0ZWRfX4uDBvtB0NzAT
 mT05+yd8IyfT6l1kNNstNvZdM876Jr75pgYJviiYEnEfrnK68Fw3J8p5t1AFJvUcMs4w/eyQ7xk
 dU9Kj4Ekp9kyzQnBJk7PQuIYMbPawdM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxOCBTYWx0ZWRfX5j9/E6CESd+5
 EXRmsGRvteGMhS3HLcsEnpZyUH1lNLiTjq5Al40S4hAyoLXLN+mo6hy1TTJ6RAKs44U1Akf8JuA
 3mzU3fakiqBJVqWmVKumRFUsKlsP4+m4nMbuOrAfDqpnZYYDzWo10CH0dLUjX7+jWCzMiyv30fZ
 Gm/VoyxqDCpQhAM9O7Umi3382h5yK4pq4jeJOkS4qF6FkO7kiMzvyx+BaeL6EckLkVWf/F9uNGD
 PXcoNN9/32DpVOFip5c6DmqmM4AyySqVoMW4ojK1LZY+sO9rZQBprzh/bFzpCRiSIansMl08wrr
 vFOlxkshWK91PUGXKsnjC+EIBOWBs3Clxuv2+1b3zp3/RYugT+kWyBAnH/tcwEpiF154pphJuBM
 BBZCOJwj8YjlSqre6q5Yob1vDK10OQTaS3mAX8CV5Pj/T81LlTUbZe4A5Z0xA677n5UqlEbF/Bb
 c+/pQcZxYV5rqtuYHIg==
X-Proofpoint-ORIG-GUID: HOsWwU7DJ1XHOMdn1P0ivVUS18_alyB5
X-Proofpoint-GUID: HOsWwU7DJ1XHOMdn1P0ivVUS18_alyB5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100018

The PWM block in IPQ9650 is compatible with IPQ6018 but has six channels
instead of four. The two additional channels use the same register
layout, continuing at the same 8-byte stride.

Patch 1 adds the IPQ9650 compatible to the binding, with
qcom,ipq6018-pwm as the fallback. Patch 2 adds per-SoC device data to
the driver and takes the number of channels from it.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
Kathiravan Thirumoorthy (2):
      dt-bindings: pwm: qcom,ipq6018-pwm: Add IPQ9650 compatible
      pwm: ipq: Add support for IPQ9650

 .../devicetree/bindings/pwm/qcom,ipq6018-pwm.yaml  |  1 +
 drivers/pwm/Kconfig                                |  2 +-
 drivers/pwm/pwm-ipq.c                              | 27 ++++++++++++++++++----
 3 files changed, 25 insertions(+), 5 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261203-ipq9650_pwm-9a8a75bf13a0

Best regards,
--  
Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>

