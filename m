Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843575;
	b=H2xNitPtJbTm26bgPKHkbFkXeE8csB+ItDYSF49L5L+LLj35o6AJnx3LCqM0snIcLeKx
	 +z3KxprHDgpt+RY5Uu2PDHT2DlwAlkJt6HXl1EO430zq41WykXKQBgaLo5+ko8j8IBOag
	 Dq2USJAaIXNLBM575Q6AyZ1RDp/ieUxuaJRYe6lJf8E3iwvTFCL0UDLZgJ5xWM0A/VrgY
	 hRuZg000yjbNAocXOSG+FRnKsIdgmo2Ds6oLJzIiglSbPHLEhoqJx0y6ReewKi7uwBbam
	 3HQFL4EoxuVWmDSqlSFyOTZgibfnnWdwJhjeb9wG7ju9AOA7PBv83eS8EDHB/MKPv6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843575;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YTrCKp408AeO874uK0cg1ZG1viWl+pGY9COL+vTJqvw=;
	b=myiutppNITeZvzjGMigXzCyo9orVjrfgpmrKNFgmD9/epAAyvzesSoQPppF6AmEKv6W+
	 x7Hrhw0zLZ6rM6GOfYyqKgJcXCTnm77PvTkU8wmXlnut4vK/Vp19fE31Kj1wOE0jCnHWe
	 si+mJcLQrjL1r63KOLG6tr605WjY79nCMtqxT0lXUiEWq8q52XxAkBKLfegZqtxaKArLH
	 gF6QMmfZqe8GDy0mv8+gwM8ECqf/Gwc8QYfvntEXSWQDn/K+zjLrHfyyKTuAT5E99/qkX
	 prpKJ6VfzaK2KxCmKw6sa4u1SwDkrB9574iI3YH4vcahBCBSfmg6jRyN6xSYSzP+cNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyPpBSC7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7mLZET1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59ED9606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 19:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59ED9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyPpBSC7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7mLZET1
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fsthn725258
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 19:12:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=YTrCKp408AeO874uK0cg1ZG1viWl+pGY9CO
	L+vTJqvw=; b=FyPpBSC75zUseVsWJhPYZFOp+3s7vFekRVtMF4vVhp2AHG1nLCK
	CcLBE2WTzbkrmattIxNNEAUdxLfIFjoAhpkaxurwN7zgeB74OTfP7JyzucBHaGCZ
	xc72aIhR+ZqikeOBkFlJeoyf7t/M2XgjJzKVKnjaBFZXArZdq0bxQFHXhwpl3kll
	wYB4czw/IR2E3oWq0PrmRThvWIDkpT6SI6zSRjwHihqZGrmU3rwfgPOk6mtkCDUz
	mUkj8jQTDQbvU+RSuU1He/g2TE6bEzCklUBNHxd/TDbJb/4bmbR8KN5lruI55FsX
	kWBhKXbOqAUYRjw0QYh4aX9LOVGfy+k39Mg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591a7fv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 19:12:54 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so1055220b3a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796843574; x=1797448374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YTrCKp408AeO874uK0cg1ZG1viWl+pGY9COL+vTJqvw=;
        b=i7mLZET1jzu2dQpjm6m+8+ty+44C+wpcR2vl+ILRJpaKkdadIldtDi3bxGpIzoz5UR
         lmUV4rhaMg8HiEbYPVvnK6AeeSOgM78zzBBVSlp0lkrf6Ma52lyoIh4hxcBQ6Xd4hb/S
         RKyN/paJj+1l5Edz3XpIw90lsqkx0HvmTvHIfvO90s5ADhMQH/AfYk/WejBoFRt2kvL3
         drAKeiO3GjNR0U1J32EXst9oTJRpKpfIgqSdZ0uJ9I2ZRbyRiM/6iXkJlkQSdTmRnODi
         Xjg8ASuvqWgkrDYgoKqaOIlcUiwZ//0mYSa8m27b6ctF3H9LaOCvpZmIzNX/rNmIpeDQ
         Mm+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843574; x=1797448374;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YTrCKp408AeO874uK0cg1ZG1viWl+pGY9COL+vTJqvw=;
        b=O5UvV6IUJxYpTqox4CpA+uDpQqlbcrhzOco831Tod4GT+Ox0SuRMj7vGqJ2j+Sdco1
         Nz6VmvMARD/k5OomRW4DBq56kmyxhrpO7cPndPSVL/Yj+jORdq3Mrt02Y0RswxFqWNgY
         a+A6fat/5gNnSUTF74m2NgMgiMSR7lMXAbGz5+csyooJwbieBv/KvWRle3MytxFRNiIY
         Kh9M5sb0OdYruoJGgn0PaB0hB7v/DQ8joZCzPCVnIbhYwQEwSb3hvDkk6HxntkEFheXE
         5xGErjBny1hCfNXZCniDw9xnb9p/xDtC+RjA8HKGAVxQEq1At+JjQRqw9NafXrcC0f1k
         zLEA==
X-Gm-Message-State: AB4q+uHkEcYXv03SLaxBx1AxZKxCQsf1Lq54z9cF7EeJ8qDYLdd4+Kzr
	VlrXPhmIMUlGm746X2oiOlCKfC3GiOwruHphCiWG40VyOssaj+az0K1rLouhFQybynuss+j85S9
	eqicUHGcGQSPfJ+AbiKAmF/6HaXCvC+qTTzWpgNwHRSiLn639bhOKZuFUhpZkI21Kng91
X-Gm-Gg: AZFdTZct9RmIRF6ccTWMc4AYfGKZr+F8hZioMB9prGK43TZh2Ss8aXJOqW2V7aDMaxK
	iOyhMXYlywp5Mo6XB22jmPp5DFizP5h1ltpUOd1fJW6bKEICECaYCSAKk3AbntsSCwetSHMko9L
	92rGCBXQff51EMjSn3OFCoGrbXIbuqWXRmdXenvGvwNKlXmKJtNAfhKNGY0Yse7/QRDpOrQLXD/
	Y8jCGkTUlYeyWPQe0t3k0xgM7AaTNqzxlmm1xnoG2DICCbTMOK74D1ZxLGfzQNoza1Q8isQJ/cc
	Cm0Mr57sIYg2igc8jNWIr8SJKl3LSyPqlx2MWifyK1zgDKYiNWXcSuYgbiBh6zG08emolkpb24u
	a+UiNC4vHOv2ctEL96Z/53QniB+jy7OY+S0esJFI+KKAMhrU9YCByok+9lC1HsHb2mtOHf3yXBw
	I+QSECtWWD6Va5Qi1nkIgiDzy73zOxIVPGT16y9uynV9SsJSwFq5plfYpA
X-Received: by 2002:a05:6a00:94d3:b0:8e3:ff18:ccb7 with SMTP id d2e1a72fcca58-8e5003a2f40mr4526626b3a.51.1796843573705;
        Wed, 09 Dec 2026 11:12:53 -0800 (PST)
X-Received: by 2002:a05:6a00:94d3:b0:8e3:ff18:ccb7 with SMTP id d2e1a72fcca58-8e5003a2f40mr4526602b3a.51.1796843573244;
        Wed, 09 Dec 2026 11:12:53 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fbe8aebfsm2320081b3a.32.2026.12.09.11.12.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:12:52 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v3] spi: dt-bindings: qcom,sa8255p-geni-spi: Add compatible for Seca SA8787P
Date: Thu, 10 Dec 2026 00:42:48 +0530
Message-ID: <496043a7003917719f7eb8fc77ba4a8d22fc9de6.1796843568.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-GUID: Ohu-qaEzCHc9NGWMkdcbF1g33JlNem2k
X-Proofpoint-ORIG-GUID: Ohu-qaEzCHc9NGWMkdcbF1g33JlNem2k
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b19a836 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfX+JhWJ6w/uqAU
 XxGmL0KCMgiXCe4FJT8/wesBuP6oGdAe0+mayKhVEpMAEG2mJ0QkmtL5uI2vAgAABEVHVARpMhR
 aVDCB4wg/l09b4s3rTX9ZIoiruvjOlI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfXz6p7Pl+V+mib
 qbFiu3VH313z/fXBCaqL1Rdcp3gIVWiNW03Y5+QAWlxjHY2A/g4SiLWJZBWadeDd1mO0DZgSB2s
 PylfdPgEWGPj+fuznPSUJ2Cl8zMSGbB/rVdBeFNtEMzw8APbpFUQ5pUq9Ni/Y6ElPOiN7ElTnvk
 yVHyIw9SAobGgijecnAmN3haVk3GKBcmA3wkC+mfu4PXjEbKAFfXfsNpewwUBRBded69bjl1BJO
 W8I4BcF9wX/A11jHyYB4q/i1AwADePFRXkBWVjeFAUIgF0VfreKUVI6jfZznFfRyOjIZ8PYKHo+
 vnx00HQypB8Rm8xx4xI1P9gBwmlg9AvE8n/pHgF/e2wpCQ+jmjsXTRqEEYzgcJajqPATXnibYTL
 4tzrB3KUo4lud9nko5760kbijbzH5b46akkPvnsqwieFGsycqNY8werrcQgH88T7RBiHPK6gTML
 RpQH+ZLR7qxgm+mjVcg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090072

Document the QUP GENI SPI controller on the Qualcomm Seca SA8787P SoC,
where it is managed by firmware over SCMI and is compatible with the
SA8255P controller.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC. The Seca SoC and board device
trees using this compatible are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

That series still uses the old qcom,secaau-* names; its v3,
which uses this compatible as documented here, follows from Bartosz.

Changes in v3:
- Use qcom,sa8787p-* instead of qcom,secaau-*: firmware-managed
  controllers use the SA8787P part number, as Nord does with SA8797P,
  and drop the secaau paragraph from the commit message (Krzysztof,
  Bartosz)

Changes in v2:
- Use the spi: dt-bindings: subject prefix (Mark)
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

v2: https://lore.kernel.org/r/6cb645210eab77f0e8e3a0132088d154f3f63e01.1796217152.git.yadu.mg@oss.qualcomm.com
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
index 33eddb395a0a..af9ac24debe4 100644
--- a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
+++ b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-spi
       - items:
-          - const: qcom,sa8797p-geni-spi
+          - enum:
+              - qcom,sa8787p-geni-spi
+              - qcom,sa8797p-geni-spi
           - const: qcom,sa8255p-geni-spi
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

