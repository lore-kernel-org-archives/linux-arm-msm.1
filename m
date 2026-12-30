Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612383;
	b=5tbXc4iK8V63EncRrW89OkygbG2rElR75K9G5rKjRbBdykgZ5MXf3x/KjfUZ/0Yp+NmR
	 5cbJ45RG1VgrmLAXVMIaBcky8a3Jw4SqOswktjmUNMp2+uJJ/ngW4A/B9/YgvKuPnJu9i
	 Ndrf5++CS/v1bd7+sNIz7zfzJ1T6xl7Krvejj8qlblNnZ8pP7B2aFSj4mnqlKlpyYN5gx
	 KIlcfy3eMRrMLx7PREcc63lHBwoOa2iijVZ0CVSl6WVwlJGDkmTkZOA5oAlduzRHVSBfA
	 +VHpC1HQJ3kaSljFBIix1OgNYekfT7rPibMvHQjCJKdL/QhL1hxYuZSu4fRdMlxEduA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612383;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dBLNGraIUjqgWKFdc6AEzpBMbaj92a0zVsqqGNjqW0g=;
	b=mOiZ1Q0I9mfOOVTEC6iZF8u9H3/psJHaKBm/mSmuB/f5dGK1nR43I2TA0W5hMS+OdZIw
	 YnAlI8N40/122/LjE4bUeROkD8S9i1qYNG3/0yATfSVzH0cRMAw2czbvEOs54RGlfO9oF
	 9A+0Fd6abqAwL4M+xDG4xEXpYF8rzB6WUL4Hj+85pJAeOUIxuOM1vIYBXHHm49MnmEj02
	 WZDj46CMBumfe/d+8vwbDLltQFUyWFwUvDE17RQsDCec4I234ygjqtGONXnixpCehYX8e
	 bZ6FTDaO0KA48WDz8F7pcvihGv0ICsFwIHWL3mpL4luJhO2HB5rBc9AX0bMwnFEg0ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pH95DVsI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ScUErF5d;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BDE606A682
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:33:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5BDE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pH95DVsI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ScUErF5d
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbV5W1139169
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:33:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=dBLNGraIUjqgWKFdc6AEzpBMbaj92a0zVsq
	qGNjqW0g=; b=pH95DVsIiDUNxfFPBQMRvHTCHcFLBMin4Qm6pWlDIPy4V2e6roZ
	S+Pc8oOFL/A1naj7kh+Nd+80QCiSW9Z66N0xFD8A2U8KY2lInMQyOVTIFFncx/QI
	j5wyrsXpX8r0fCNi4Rs9FklK74FTnobmStseNwXPXStNQov6KnvC0wvOeqYKJxut
	WUTjCxAYgJiiSaIAHzq0Yk6ZlGAXtr69lVML48mP8f/mOSLJeS4Dm4h/acyK9tMK
	48Kk9c4Uxp45nBc9B9QeB+WVbw6uUBbYa6s/NIP/i3P5lf9CKKCRWSfxwm4mefoM
	svCuwBq0Qr29hHhFHsyNIXys+UMFtcmAnUQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kpbkv7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:33:01 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1abe80f8bso5497083a12.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 22:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798612380; x=1799217180; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dBLNGraIUjqgWKFdc6AEzpBMbaj92a0zVsqqGNjqW0g=;
        b=ScUErF5dqf15gTEMuVIGoT9YU6dIhMpvtXF2CHTT+AXGk7l6BCJBN1A24YQ/iznxId
         eQ6Fn3E5iHwjnlsoLUTschIMnDCJuFjRX5QpvCMJdVqbsf0c5r7oSIBNj7q5CuhCwbpE
         /dwffjvr1hFyGlvi7a4iqvaJBSPY9w0iNNURL1WitnXAPNpbodXIQEW3bN3pnbmk6x4b
         NMpOJ3Zna/tfqZNfo3bu2kZaQ1RVPuLZZinfS9TYDqypl7nbFfm5UTi1r1BgGf+c8XXd
         UlMmjhH7/vImRYjR1WPtX3PIWj6g6hzOC97xvj41PZozVz1OTkcSacJztqnzdY0jmCvT
         722w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798612380; x=1799217180;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dBLNGraIUjqgWKFdc6AEzpBMbaj92a0zVsqqGNjqW0g=;
        b=BGsu7/aHGkdIQsL5U1u87ccBYiQN5zOFTw6NKn6igHoumjatMfZDylv1cBVkVvtPTi
         PFNgKAA0MSYSA0ccJS74n68TiLNfpMU2C+Q/4pFuqy+xjH/5EQ+qCR8cv96Taczgsf67
         P3YaRiFzX70Og/8EnU8tIAe8GG0Oa544im6UNqFn/F+c0CyNVxuluynJPuN4HMMB14PK
         O2cKUADqPa0E7FVpT7pOgVtq6ptELQBjtGcyXiX2pLhAV1aoHHGElQzC6rnhKTAOYmHi
         MMDjQwm2Db25ozyaqC7T8aEHlfRlCu+D8XuAlNR80NvJ0eAlUIXbhXydAIj+25+Y7zYO
         6sdQ==
X-Forwarded-Encrypted: i=1; AL+hErGhBPrrwHW3XK4vMCvko21LYedbUGSPzb0xXMIURRz9Ccf5SuWe8QHy1boLpSqY1jFasdQyQZ3gTMveGVDr@vger.kernel.org
X-Gm-Message-State: AB4q+uHxxNEQAIg6qGT9zCzytO8NS0QOZeB+pJDcfScKdAKzgAN50pAn
	TyZ2NXk/3tdJ+pVuzB9H4zWNHPiXLaYo+1mGCS4oK63LU1LzraaH4i91C2y1haCIhSEvhT/dbEQ
	vQ9m98GQdJ608oSGQSQuMRgS0dzodn5paAbbXPgOk5QvRp3h6Fn6T8vCvZ2ScvnrIemjW
X-Gm-Gg: AZFdTZfCbglG++dzqfQdxJoiEzS9OQqhouGLj8E45XPg0PE4OkwJGY1sV2iiUigqlUQ
	egOIS1ZxtMuSHV7dFMZxio7aZ9PNDft4GN94aW5/XoseoyLzAFlnLkTTBPl3Jh36uoPjciqXjnL
	UHNyzpEO06/FC1eVIlJPXphb6OEfSmomStdhlGZGChMFAEERVkrrMRezVGJFtmSL+NpGqP31D8Y
	xoaExSLTwPOb/4eXSBjpuzYB9BGFXWrXcMXR1mvuV1GERnr2bAsFDED6liGLfTPs2Hcz0UbiU1e
	p3cgn1G2B+3cmvSDhIzUUjnILhRd/OxyWiAnFY6FvhfXiLb7Kuu0pQ1R1kmZ1Q1529AHYCWaCvz
	DhzdrN7zSsrhuOMw4I360PgIPgpA46XvwyAus9b2O4/QXAPcJyfl+wRRUOHZTUX5H0Q1LwBJIWi
	1JP0aUB/qxP2fjWpgvDdo=
X-Received: by 2002:a05:6a20:10d1:b0:423:8c6f:1ddf with SMTP id adf61e73a8af0-430df1d1389mr26886108637.21.1798612380479;
        Tue, 29 Dec 2026 22:33:00 -0800 (PST)
X-Received: by 2002:a05:6a20:10d1:b0:423:8c6f:1ddf with SMTP id adf61e73a8af0-430df1d1389mr26886085637.21.1798612379981;
        Tue, 29 Dec 2026 22:32:59 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm23037014a12.23.2026.12.29.22.32.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:32:59 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v3 0/2] arm64: dts: qcom: nord: Add DTs for "AD" SKUs
Date: Wed, 30 Dec 2026 14:32:44 +0800
Message-ID: <20261230063246.2151156-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: gQAeLx6vwR-iI8MojdDWx5YQrg-hK7N6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNSBTYWx0ZWRfXwvMVrdWVZPeL
 7BzXcRH0bcMcck/rzaN22ienOPrI6epOHOXpUidOXsAJb2lEL3sMb/LEhqMgOT9k4a1Q7MO/V47
 rTIGzpSDHzQKvLc1PF738JSM3H3c6GE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNSBTYWx0ZWRfX+guNWGc9yP/O
 ZtYUKn4Gh+1+oJuOOntW7bloKl3Sq630NMY+L1FhIT5J+CNBH9wH4ZB9f8L9eyawZenURzLINNz
 6eNdpUb7/najyKTEWC3RlbZQ8xcUVlxQGg6xGXyq4Fw/sGTTx60yQqqRdp7an1bjFD1/FTQn4Id
 xJWerZ4DqmvyI8+rcB6usbRK/dUwtGzZkzDqg2xHZ22+8lOX60c34lxO26WRepamDKF7vTsjX4r
 T1jlJYbKcMfJa4KVcHKNxiHXK/qoTXvIVOftJWWQlRcAljy+S2J/bBxFcm/HmeOOnLUcYjTTxvn
 MnrnNPjtOiC4ugzdLPuQCGR2/l2NCn8H8rEc6wdGw1pRN/rk46gjwRH7oxQ8CLPfP9Znly6vJ8V
 +F4X8CWy799TmKzBE2vFjNsKTsXxcOaoHw4RVHckT76nbO832xY/eGkrDrZr0Sk2q1hgz9yN7ur
 B8WG5mnjppZ6J8+r1vQ==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b34a59d cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=-acTPLJ-4tNwGxJ_MIcA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: gQAeLx6vwR-iI8MojdDWx5YQrg-hK7N6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300025

Nord "AD" SKUs, such as QAM8797P-AD and IQ10800MD-AD, have NSP2/3 fused
off. Booting them with the full-feature DTB results in crashes when the
kernel tries to bring up the fused-off CDSP2/3 remoteprocs and the
NSP2/3 CoreSight nodes. Both RRD and Ride boards are shipped with AD
parts.

This series adds AD variants of the nord-rrd, nord-ride and
nord-ride-embedded DTs. A shared nord-sku-ad.dtsi disables the nodes
describing the fused-off hardware, and each nord-sku-ad-<board>.dts
includes the board DTS plus that dtsi.

The AD DTs come with their own board compatibles and models, so loaders
that pick a DTB by compatible can tell them apart from the full-feature
ones. One example is systemd-stub with .dtbauto sections, which takes
the first embedded DTB that matches. Patch 1 documents the new
compatibles, and patch 2 adds the DTs.

Dependencies:
- [PATCH v3] arm64: dts: qcom: nord: Add EL2 overlay for remoteproc SMMU mappings
  https://lore.kernel.org/all/20261210-nord_soccp_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com/
- [PATCH v8 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
  https://lore.kernel.org/all/20261218082531.536405-1-shengchao.guo@oss.qualcomm.com

Changes in v3:
- Add dt-bindings patch documenting board compatibles for the AD variants
- Override the root compatible and model in nord-sku-ad-<board>.dts
- Link to v2: https://lore.kernel.org/all/20261221025509.555162-1-shengchao.guo@oss.qualcomm.com

Changes in v2:
- Rename "lite" to "sku-ad" (Krzysztof)
- Disable the nodes for fused-off hardware instead of deleting them (Bjorn)
- Add labels for CDSP2/3 SMP2P nodes to disable them by reference
- Add AD DTs for nord-ride and nord-ride-embedded, as Ride boards are
  shipped with AD parts too
- Link to v1: https://lore.kernel.org/all/20261211074334.988348-1-shengchao.guo@oss.qualcomm.com

Shawn Guo (2):
  dt-bindings: arm: qcom: Add Nord "AD" SKU boards
  arm64: dts: qcom: nord: Add DTs for "AD" SKUs

 .../devicetree/bindings/arm/qcom.yaml         |  3 ++
 arch/arm64/boot/dts/qcom/Makefile             | 11 ++++
 .../dts/qcom/nord-sku-ad-ride-embedded.dts    | 12 +++++
 arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts | 12 +++++
 arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts  | 12 +++++
 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi     | 52 +++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi            |  4 +-
 7 files changed, 104 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad-ride-embedded.dts
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi

-- 
2.43.0

