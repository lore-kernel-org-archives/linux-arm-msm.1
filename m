Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217160;
	b=CiNeuVssmJv+ApaiCE16vX8yEMTQqV+Ou/2wsEuwWLJ94rWfZow48x0MpfDyU1HTKerP
	 Jw/OzBNh2cirX/ZMWiDKlc97Mz0hrBQ9TSbn5keT7bUYu3E1MAuPYcxRaxD1q9JtBXn2p
	 5HO1qscTWXth+//QED2esajjiUz4YyIQ+VzmcfT66gQXFcOPW7XLJ4Fziv00ZjNxtCKp2
	 NahoTSqfrS5nJ1xRdODGTurCSORmxSktCD5eop9P4MCHnVBGYgBCDbkEoi+/uzOjgIRqc
	 IbbYqBnLJNTjP+fZl5dW5JfjPyJUSwFK1OHz0dLJm/46XwG30ucT0YwK0G86u8kLmMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OG01p06tjtphrl+i0ElUiDKUPI93ka22G4ihcDxbE24=;
	b=wmXGjQ2Rvx45QalKVrXXmNl/uK8JECtm1bRkWc8YvLhtXtu4qtc5MbvXiPJFgkhA/LkE
	 nqmUM8KweMldYdfLF/JVLoqq8dJL6WyUjjIkFC1LLKubIElLfm3zAqnsV5OSR9YgXGX2M
	 ktqvKBjhSqSWqAosZJFNfiZCagaJzjKaZmQWKyumqeTTYfjHNRNeiWhtjBzuLiFW2/eHZ
	 kD1Xwr2o1fifd13C+zdEkGK0KQ7wJlWtLr4NXbzSb7x6da3wcrmS249uxLYWLejBhtI/c
	 31BRzjF5TFg0XYVR1GTYjIK1uNnEhDx4zOYTge/t0c0WD66R4mcVEAjZJqgO7D5RBAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EXtJg5RM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ko1RPQlG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC28606A329
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 13:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CC28606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EXtJg5RM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ko1RPQlG
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BT0nx2201456
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 13:12:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=OG01p06tjtphrl+i0ElUiDKUPI93ka22G4i
	hcDxbE24=; b=EXtJg5RMgo2BQVBiGiS2LXWwjHdRE1T8SrWk+Q8afK01tHXcTK4
	s1LWyCQvPj1oTxdMpwC46nBL2nDm3RISGzrn1iaxnm0vrIcAYPquea6Vls8ykQpm
	2qc+w+JqOoOkPv/bt6DP4J90QS0DMLNTZQh+/wamyoLb6HYd8KTRvwVYiKYS8q8O
	jzc0Pnh2wMAlCTU1fCofH8raTT7/D4g9FMs0g+LGjSA+f5wRHTYKJ88S3MgbRhS7
	p/FGDs+jUOdgRiW+GuTf3SthAZQ5lpY8vPSIgqKAvU4DrNH0aoSryv0w92152CHd
	RMc4k+PBKAm6e0clbuBraIKkRQnIOfWrMuA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3jyf1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 13:12:38 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1426c0ee8so46955185ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 05:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796217157; x=1796821957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OG01p06tjtphrl+i0ElUiDKUPI93ka22G4ihcDxbE24=;
        b=Ko1RPQlGiV081KI9ZqOZEZf8RUAyE8p0xjF4XQtHkZGvc7KNM3jxriTFseB9RpEtSg
         WDSEnwzMR6b1X166nRNVytbRXAD8qwU0FxKbyaC22nRVzETViYLU2Z2IHSIcbdcKBCio
         99EZyjWDEOhEQB3hZyPd+I+7EEC20e3ZbAYMQ9WNq4KWVwua30yKJe2DPaj+Mp4mw4vH
         eUkPyVVnzweRIfmhrWfqDxJqe0N9MdywURy4JcHmh/U97w6lQaWlQhnYlcc1nddGS+j+
         OLtZwFC3qOQOhUa/0hADwR3jUX2Q2XUoPPfmgpJPWkegy0TWYxBtdhO7PLjD4nUiFWqO
         9Uew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217157; x=1796821957;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OG01p06tjtphrl+i0ElUiDKUPI93ka22G4ihcDxbE24=;
        b=MytBSqQ5hNMpDz7it6Z8M05sb3RByI8c+V3qBUmTwR1tao9zpMaaZSCXRdGKpSruBQ
         8fdHPjudlusH3H9XRU4L0FULQ4HZLEtcGIM8opDPYC8KWsnJlZFbAm5qzCIHtyx1IRRt
         me7jgAvyGnPfXK2GqvSW7haGDu8WdmxwcLfwtPWIKNA5TixMPMkrPzj2BOoI/r601HKX
         SMDTAQGhHyctiuxkIt4H+q65IhjoRS497I80a8+eP11dixn2+0icht4RuNeGRWehuMRI
         72Wl9Gqvjxd5oDRUfY4C+Z4Xm2bo+Y9dLGg1+vaGDd1qGmfnC/dS2ii5jNiwvFTHAU7I
         02dw==
X-Gm-Message-State: APuU4Z9VWTkTyf1QtTCByY0kEt9SltaHlU6vtYC0jbsgsvx4au6c9Kpn
	LYF5N9OpYqNI8RYebSENN0II5ZVcz8nKSUHVaT7tx6BU2woGkIHhbmr523/155V6sqTwNRYZ69C
	vDNfVhbsjgH2LpjBdBaKWCjRiszROFQdQWuFC+10yxaQ9zoMZueEHfDSDSOc2HkJUXDny
X-Gm-Gg: AZFdTZcmcEs8k5JosVxV6mpqJeBfeMvyAk/WZdXXsbzRMr7fOat2672aGybEnflJqw2
	KF/Jz3dxBjj5bNYjwY4SRszMm4/lvj8dSoNbuf1AIH7Xne+xp+TuyuDFTy/c4CWsJNkazpXy8t7
	t9Ca1SbYh9dwPiNlL7miSsk3Ka7Y+S8IwDU8Ec+zxcr7dV3T7i/xW3efRCquaAyrUTAELCQfOA3
	HHdGQepqVL6Xs5iqtbmJ+Bse1J8yDIFYyf9wyttSkqTMA6/huVpO4OtmK+qSr1otvVeHNTRa5Jx
	uqaqu13VMWtqW8IrViaVTBKH/7M/YHv4BGUSMf7X4m62OUtAwebJhGBo5dZ7hAmL9jk9VjVdG1r
	pz+I7D49Mvt5skdUvET/MTvcKpuZlfGy80pfYNqBpfb4acPYgK6zoGbhf0loWP+7QDmhqpoU77J
	/46zDV7CgGupMIWj8Op1Qjr7/1/iso6wjj0opwvRMQvo9ZB+PULkArj+d7
X-Received: by 2002:a17:902:eccf:b0:2e9:77c0:c7ab with SMTP id d9443c01a7336-2f03f1277f8mr423204605ad.29.1796217157387;
        Wed, 02 Dec 2026 05:12:37 -0800 (PST)
X-Received: by 2002:a17:902:eccf:b0:2e9:77c0:c7ab with SMTP id d9443c01a7336-2f03f1277f8mr423204175ad.29.1796217156922;
        Wed, 02 Dec 2026 05:12:36 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0d537a522sm130772695ad.47.2026.12.02.05.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:12:36 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2] spi: dt-bindings: qcom,sa8255p-geni-spi: Add compatible for Seca
Date: Wed,  2 Dec 2026 18:42:32 +0530
Message-ID: <6cb645210eab77f0e8e3a0132088d154f3f63e01.1796217152.git.yadu.mg@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b101946 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: pDru3m0DV0lneQBJ_Sviy5zTiXBzFBNr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MiBTYWx0ZWRfXyz9gRx9yke83
 X/ZSGc6dRZSY//eesGt1+CBNz6o5juz2/ARdrHW1q1HPyji0WvFYt7RTxEoZgsCHBdGo3bnCovm
 37h7wKUFeeg/hrU03kVORqNRpyLK+pA=
X-Proofpoint-ORIG-GUID: pDru3m0DV0lneQBJ_Sviy5zTiXBzFBNr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MiBTYWx0ZWRfX6mHWA8Xc8DYZ
 CQRqfSrgD4GtBl0/OZBWBCrwubod7XmXGbt781AtqvhswG5IBJUkO8mAu9WG0rvUWRNXqocoJ96
 /tT0lrxUkOLS7A57kN3jjqtKsoZ475WHGEJb+hdCYJhHzYmk8nGmybWBF42hL4RbUEym3WaFYDt
 Rpn0Rf5AofZRQYmCafLXqo/k5yDucAXfWZewBoOeM4dgdaXSqPolOrxK/+0nkI+iXl/EoXZyCIb
 87Ds438syc5dTwpJmjOI1B8m+A4Xhd2o4lzJbzxDcPOrlTiNoQESBHuKOn6+c+DFFIbuFND7Cdo
 BfA/yHXh0ojmhEpDAwWOVw/2qW8MISBMGD+h5a1yMKFpC6zVoXt81joIpjH2ty7OFiOChf1pOH1
 PlBPQuIVjXMNg0NnM+nMzMfh2PlWLP+vwUjqk6NrpdWRcg4dXiG2M28iJOB0/CEtHYD3F3OcLlH
 SMGN8EOO08mdfSFG45Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020052

Document QUP GENI SPI controller on Qualcomm Seca SoC which is
compatible with the SA8255P controller.

On the Seca automotive (SecaAU) variant this controller is managed by
firmware over SCMI, so it uses the qcom,secaau- prefix. Blocks managed
by Linux on Seca use the qcom,seca- prefix.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using this compatible will be posted
separately, once the bindings are in place.

Changes in v2:
- Use the spi: dt-bindings: subject prefix (Mark)
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

v1: https://lore.kernel.org/r/358f1284a656582ef0ea0e2b7bc07224372f9fdf.1795517702.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 .../devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml        | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
index 33eddb395a0a..e8d476194d20 100644
--- a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
+++ b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-spi
       - items:
-          - const: qcom,sa8797p-geni-spi
+          - enum:
+              - qcom,sa8797p-geni-spi
+              - qcom,secaau-geni-spi
           - const: qcom,sa8255p-geni-spi
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

