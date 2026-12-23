Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016355;
	b=g4eXKnQ8A/4pfIIgiho2imqPKMyBMqEp/sOCWKoFmFaWhu0/yYitxld004nCrE6VFCjS
	 ya93DnRDM2tl1pAadLV9bGP3fA+fXer7WzQtLuXrI3bPH7o4ilzLhrQZ21zSuUejW1KIW
	 QIqVRKZl0zQ9kHPfu7CEllvmWD6uZAlRgpnp69Ww4vUclyEkD5XG1RkAhp4g7ZSTTLhWu
	 V0VVqKuDFEZrIlpuhmJvurGUSxeLwY+FPQ0mBAdl4DgQ8OdaNTd+I7+kGWD5vUB9z2Z8+
	 nt7NmqTcanhvuFgOAHbRlxwXWkrlLTbR8bhdZyChJ8vPfUm9shtPmrsqyUK5V9FIzow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ISQhLx3ArYfijxZwKEZRM8rKEPWKsHja8PbdXb+NPzk=;
	b=QBFAmO6sOpz18K5T8/+SjieR5xWmhF/cInLVTg0tCRB/k6QsXPM5pLGL3y34yJTsoRwU
	 I7fsoTYmFqBDNk3ptv8gI8AGa5tFieYS9LI2WiUTyXbyurne1By7BSI2UHJQ72GVeq4T3
	 /ZKMzEptBRF21jK2+EBNujsdtwIIqdLzkQy8Urb/b2AURkMQgFqHrtf0vGnw2Phpy31VZ
	 04YwVQN4sKS+Cop41aVlvhB2S6kqJULAz1jGCZpYg4Mstdbbn45Ov4hkpF61Rj+aOuUv1
	 fyAWKei0P1X2CZMkn9VST8sm4b5PzTwriUiebpFt3C2RRjN3/IBFe7+wR+0GigAmZoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anmJ6a62;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UYX57+km;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D61A1606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D61A1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anmJ6a62;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UYX57+km
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pR9E2805185
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:59:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ISQhLx3ArYfijxZwKEZRM8rKEPWKsHja8PbdXb+NPzk=; b=anmJ6a62rniT8pIL
	XkaLBxnChkPHVIHK1in3VEQU6K9fZNoRWslkZA4976N6zoEubF3xrz3ujZOm2bGS
	HJvbGRiTyMk2ZX48y8axZu1MgoWvK9L8kyX7/+6gmflpc9NwPfUJlvxcnVswM/JK
	GUVzMwBSK5xvcUUXZaFTkg3zTIOk2h2dgMSUFA4ugdfgi9rm9O2PiuwcTYzAB4bd
	gVrjNz5Gx5UZ1yHmpJotFz50JMfjIWLuce8/sLKGbfhQu/yRKMU+PywPIFDC+dLo
	pl7RHM1LkSZjP6VPKBqFkPgSZvMqXazFafOKFl+c38t8NywDSWFkPdXNIXsdjRHZ
	NXu1qw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5s2yu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:59:14 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f59742e5d1so16084735ad.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016353; x=1798621153; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ISQhLx3ArYfijxZwKEZRM8rKEPWKsHja8PbdXb+NPzk=;
        b=UYX57+km1xoqbi4XfefCDir1aDc4axUvzY+g+IEMcRw7PRKI2VwzeD0P7nQ6FgzE7z
         KZeKVUE+Oj+JKj4Ms4xrndhjb9AoTthASOxTtv+fVbMoTwuUGSqSJN3uVZpDQTmRLKjo
         GJP8Y/aU01N7o5FUvBcLAgliCWdKPZfUoCEXabrOXgr6R9r9ehqsT+R6tPmAsfMrfxYT
         TWxVH4zwvuFok/N6m3CWGoCI4d4bimw/duSeNIYaak2mK9ITeDXzDryveHKJ+/eCMvjq
         GECh+In3kjNE85HXYOTzxbcjbdqTkbZ2TQ1D+h8rQsl07TSIPgXOEWFqo/6MdZpsfj5o
         visQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016353; x=1798621153;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISQhLx3ArYfijxZwKEZRM8rKEPWKsHja8PbdXb+NPzk=;
        b=O/mlQ9BBP9bmXZoj7fj7VEi3b12wrjgdYP3Y5ZC0CDnbZeudK/BEf/wuZkvCxYY4rJ
         R2oXAUVlYyEUJDvERWnijpMWC+EwuPT46mLJptU9k4K+I0R8x/IbZjE6WrPdoKiW9kdj
         hFtXN3fdvxbXpUY77q8vdrcJF83WOIAaOT6cRBIfoGjNWtlyyQYIuUGKWt4RUsd/V+gT
         XtetOcpuY/sBuyGFs+3NkQTt/Zw/dpj7Y4+AmsUDgdTxs31BU5cFXx3mEYOER7CUTFcJ
         i3SGkNtRON4d+Al4hiet6uzchWiQdR/ai28em9OzESYrlHBCfQxwocfONJXWLLVwerMX
         nDQg==
X-Forwarded-Encrypted: i=1; AL+hErGL1LCvA6E1eL7l3LVPfv+l5avG4mkJl8kVXNo42BZNHHrH9oiStK97bYmZI3DTtLO+G9GaGyhdeq/UdwuV@vger.kernel.org
X-Gm-Message-State: AB4q+uEqhaqgJzThQY5Hob9/u15jyiD4CJYxTv7pt9mkPDx9fbinwwGG
	YfYjloMTrM8MjphkzbweWsP6hdo89ewFu0tiHbzubtrxcwRqwSbQ5e72wqlaoCzCehLN3oX6swm
	rAI38a5AuzW2n2QLGN84Blw+89Zt5NHLbZ927ID4nUZgl1nsPfoMg5JPjW7ZC/aco36vq
X-Gm-Gg: AZFdTZdmAK7bLtc3ftVw4IIg83iF9BaJ8mveAKCDoVEO6V21JxrUeFJ8L04VVuW9oAY
	poHNsh1+xHeUc+NojfYxxTnt9gnA61puqMrbRhnSqKK58mE8eJM9YQK0aJLuuYYcMq29p/v6vvM
	Agri9NmsAqNBNeRng4LIAvjv+tRk9WZ5K0otruN5EZYzGVnf6d846CZ9Lv6Lmew6FiQ3hh7InNX
	DFIlwqLR7aUYYf0rgIrwF5rRT2q/193+7x6z1QDtx4Op+Xzr/oxorD2OcNYmrRZg/onW+fNBnm3
	BMhpTWdV5LCZW6b4yc9LzUpObCJR1p9RuoEvlAaEaVuGfS3Dxy2xiuCJuJ6d1taMPh36mx6nb8j
	hjEk6NkQe8dwGmHCfAxXda8F4ZcKBqvcESFGT5yIgC4/IMi+tNSAIaL0C7eyEniG2JwjDozBmF/
	T3viJD1Q8x6H7+f1B3EFjRk0VYxE1VUxuoN6dF2Bk59WWwRSVDuA==
X-Received: by 2002:a17:902:ec86:b0:2f7:1d68:796c with SMTP id d9443c01a7336-2f7722e91e1mr43018565ad.36.1798016353477;
        Wed, 23 Dec 2026 00:59:13 -0800 (PST)
X-Received: by 2002:a17:902:ec86:b0:2f7:1d68:796c with SMTP id d9443c01a7336-2f7722e91e1mr43018435ad.36.1798016353015;
        Wed, 23 Dec 2026 00:59:13 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:12 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:08 +0800
Subject: [PATCH 7/9] arm64: dts: qcom: shikra: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-7-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016321; l=1218;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=Szb6PpFV4R4y+mUwTHNgSWQadmPRRtYaaTuaL1etNZg=;
 b=X6TEuGryApbByZG5V8K4Czv9MFpRMT6IM6w8HXmEuxfodlfSXkw/vnQQ5INtOfmvcGSvm7cr8
 3+ZVQlgwW1QAroUITjVkqUToaJBDKumwwXyVPxBVOGkBnC0fhbNTWMZ
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX8uVeQWEBvUqU
 AX22uF7Gc94ZGrTH5fynfuYOUDqlvl6cW3spY7Qa6K9oXTXPeYUDtwgpn+dpVzLreLIY7BielZl
 rM7Ss8LP9jmgos8A0VuenKUdla8wW6VRNrDNAmUZ6Nz6BwQqOA1Q+6hwZhLp/QJ+s5ZMWKbTFGJ
 2jk9/pmagP84oLJ5U7JoWKa1IHHoQtiNaoTlXPFl9ywsHkgXB9+LYkvATAbgCn2FKr8TUL+zkm7
 68hjLX//BsoAihhm+yJ3dv861tB0THfWIm4SwAKmeyw7+d4XWuAnKUH/M9J67K6ntm3xNVX8jEn
 YFHwtn2KGSgKgK+09iVT81WtN0+ngPhyxWNOAX3TDt+r5ESBrs/xouGHDdogg0hVbCAd57cx6+F
 OefsgQbP9W6Ne+ySdMVXr1ym3SK0ZDCxUjyYzsULAG2uySc5yCW/m4MvWtWdNlEh6PeIQK1nbZu
 jY0Q0tKOKp11R+6OWIw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX6xXoK18Rq8QZ
 ZZ1DbNcymheNsTaBNz3ZMXEvjhG8tJrbwR7kGOyCs9TU5XRk/JxN07exdiD4qDRpoXXyQs3EBbO
 03YeVRkreBjBZW2Ywk4Vme8qa/47ee4=
X-Proofpoint-GUID: MdQqGqhWqkkbb9DhRztndF1Mls6JtNvC
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2b8d62 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Mt9Fy9zxpZO5dfVgOBEA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: MdQqGqhWqkkbb9DhRztndF1Mls6JtNvC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Shikra firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db175698..5c1f020df83e 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -4218,6 +4218,13 @@ sram@c11e000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			dump-table-sram@10 {
+				compatible = "qcom,shikra-dump-table",
+					     "qcom,dump-table-48";
+				reg = <0x10 0x8>,
+				      <0x734 0x8>;
+			};
+
 			pil-sram@94c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x94c 0xc8>;

-- 
2.43.0

