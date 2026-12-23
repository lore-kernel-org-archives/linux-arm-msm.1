Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016343;
	b=4mu4TayTLMKANBAo2UEnOjxZ1xFOEmU6xZO2JDarr30mLvSRNPdMW39bU/cP5L1V/R8N
	 XhfhkFPku+NqUtJo+cFDih0ixGBfJhMsC88B5paoRgOH2wl7wgKcYSN6zoOQiywy/6ZgT
	 xqc4J/oyva3n7wEfafx1NVm3h1+WQzRp/3VPv3P4T5ZshXQOPoUpuWiEbAAEGfUDp5A4j
	 kljLqt5VJGDsahnaZtCtt1yV/uzdGrXxKgQMZVQ6W0KIhIJ597h3Qio+jbchRpgxJ5Ndl
	 7HPh9irLJ5xmz5tmmSNm5SDtFRIRaMxy8SyXceXpq9/gkSv7fmDorrSLtJZU0/gcMCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016343;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8Fa4diVlWDeu3XttjWrSZubBPXg2lFdb3UFzCcI5bao=;
	b=VFXaEO0NiVgK+RD8LFur+WstzccxYSsX2CdpjfNbmDnzSkXBPfGiuWt3bEMnlCi8QAX+
	 j+IA8/NRzoY3hMF2fAcFGqaO/811rv/fb5jyuuRWPposQG+CAsewtdnKotW6ZInKrqZu0
	 88d9qN8iOKH+xUqpSBTTDA2PdwJXBFO1UNjxsr3G9CSFNXv+Qb/sEBvKKIHUHoISY4iBd
	 6CzfLSw/XjQk0I7k50D0KsoDrDyfT4vCI0wzZ6ZOMxDt714YptyZbVKg8HItCiX1UmZ60
	 cTlVBzdIzz+AgsOUZB7z4xEzY942DQxyABBBZV5DCvV6l8EVua+3e4BOT5f1QBTzqWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oUPLxHbA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Guze+0x6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B7B606A33E
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B7B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oUPLxHbA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Guze+0x6
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pTWK2805209
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:59:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8Fa4diVlWDeu3XttjWrSZubBPXg2lFdb3UFzCcI5bao=; b=oUPLxHbA4mJHip7G
	dYgghycP73IeewqB/A9POPxMb+cwkuWWUtrzaM0MqN9j3iWzPURdTNtn3Rgz6I32
	nM2QyWDnRszOXuN94n9hmQZuBvayuvY7xQS2EFgSOoWtHfwU/XCBjI4kLNtsq+93
	K6LLgVopCkssrQp0pEbegY0jwcYRJEcUUY8gn4bzkoW7/uH71ZffNVuojwWblA1D
	bQ5zBHU4IqzINIC3H0ARTQjxIDVebs5dAmgySpLzh2MGSMkBuUSZGOxGYN0iQQXc
	8bkGVHPk2Q332z9aSe36Dp53E0C9P2dFLPhL4IyE77aFPF0k5wSCB/e6fY9PQMm2
	ttkBMA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5s2xp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:59:02 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f77ed2aefcso13827685ad.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016342; x=1798621142; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Fa4diVlWDeu3XttjWrSZubBPXg2lFdb3UFzCcI5bao=;
        b=Guze+0x6geytTlSO2gIdCNDzFU7Dgp5pcLftRv/EFgk4aA9BameR8D1PsBo2kGXEVy
         QQlb2KPJVKxdhPziWmdHhP7hDpefdNvwhatJzbIjJawIWZ8WyiXy71zCj1ogeCskD91F
         uRMGGxKwQeU2Jx49/+1nl37mHY22ge+LvnAfyt+QVaadb1V3lsP6Oy5YYZ35jjil6j2s
         iWzciq/1PhNcJd3Hkh5kCvr0f6On5FGspI4XPvH+UDZAqvtYQQMFknQa1Wkq2XJn9siB
         ZdNaAiS3wBq7mQANQLI2hfdvKmdrWwqP67HnvOuReaXpOxKJkDGj6706URluCD22dMXF
         oMyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016342; x=1798621142;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Fa4diVlWDeu3XttjWrSZubBPXg2lFdb3UFzCcI5bao=;
        b=kcWj/m/cYish3L1zsvg7k/reD35pIpfa/toBXX2devM6HjOA5Fo80Z/s+fOnhsdflz
         BS1LVXPLB5jZ+GI+LsQHABWL/JConfuBwWFLgb7KKX8AkrS+OJVffkW1V93Phu83idbZ
         Gs5629az0DKnPpyO64siG61jVt76MmU8Te21x6p/SWdnOgFMMuYW0xm/qBvz5RixMUD5
         8F6ep1FYF+XFEIidLo/KsEoJIPKFUZCeklcP4mx9UsyvL30R9BLDb+P+8c9QGgSxzcdf
         jFRaWSK4trI6GU0EfAFMrT2uiqB3Z0wNH6vLM1lMbWO+NEBH6pPdToE4iaD6ntcZJIW+
         SLFw==
X-Forwarded-Encrypted: i=1; AL+hErFSlbLrlZ3fQItSW09xSr3C2qgQtHszjhoPWi8PuSRA0TOjEeLTqL4UatfkT2IuB13O6WdnkVvhvd6JXwtx@vger.kernel.org
X-Gm-Message-State: AB4q+uHOib5/H/7wilOy0PRtYNSowJLdSUjWKpmivz1cMQjgoJ83hbBN
	s32yOmxWJINC+jxXZo1DfchvEb/cZGFDm6afqvuB2ubUVtE92FcHS6TLEcJrRF836cPvrIIcFH5
	C33xQBmGRH1YZnQgePQhpzbe6OZtUM/G9mJ9RKUIQGUk5esW0WL7is3hsDUihKoNSGc9u
X-Gm-Gg: AZFdTZfEzHP6S6bVS43hhMxs9tggj0abU++2XjwQgSjrUs0/hJewMDWhXPlsh+Jx8xZ
	qwxovE0les7zoa81lDu6zIQh8Ks+tcmUJCb6YkQJhp3mnvEbkttSYgfKD7T8763Q0cPWxJa65yG
	w4FNWoN8C7WqA2GatS4iVnzb/uCeEMtejX9DS1yQp0pfXhSo4Um0BndPunehtaa5DJq+ap1X29P
	0e85oTlhvLp/hkEyHi5jj/4AdjyM4NhM8KAQqBKXI3flJhhwiiuBK/7ihZ2GAlGDjwxA6G89fQP
	uzy18dHYa3K4uqcGN+R+4V43Ojck9+odBExAtr+q4r0kGO9Z/y7NyjOth59b+ygePS18zdgQ4Wr
	7WvdQaZd4Ptoas6WH0DgDJ/ttG6ESIP9cE1H5IlMgsVjCZ4k2awLQ9xONZIcf2jYPs2CVAbA1k2
	kEK7sdPhJEi3UCTMGqzlBNtuscgGeRdbOlagdxYtLHgghzuOrU7Q==
X-Received: by 2002:a17:903:230f:b0:2f7:5a9a:f277 with SMTP id d9443c01a7336-2f7715776e9mr37858355ad.0.1798016341800;
        Wed, 23 Dec 2026 00:59:01 -0800 (PST)
X-Received: by 2002:a17:903:230f:b0:2f7:5a9a:f277 with SMTP id d9443c01a7336-2f7715776e9mr37858145ad.0.1798016341337;
        Wed, 23 Dec 2026 00:59:01 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:01 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:05 +0800
Subject: [PATCH 4/9] arm64: dts: qcom: lemans: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-4-d2c00c463ee4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016320; l=1210;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=ACmUHen0uKvfoAqX7EBA2w2Jr1ruqR9M2nTB4xV+/A4=;
 b=L7Dtfv5bNuwwGvNV6LIfDnY0tjrHGB785/MMvkx1PHJGD7oS7GO6+aw0TJ3uy1f27tyPB+Amq
 8hKyoypJW5KCwhxOR61nzCp8zSZVdgtfLMIBB4OOq07IJ24yQiqeqfO
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX68YunF48LqcK
 ann3SqokQktq2dveHhyG2dddXCdCPaE17L0kqbPnHwu+/YmGbtY5d4pj14SaJwWsV8IHVYbB7bU
 HjB26YKJVE0IVQHMOp0oEfbsoncMKep0VAs+JynkAkLpuE2+PkPHev2gmgI1D27v8QPhahNTIV1
 JMGQ1qTp8z6EuAlITCs994GZ4s9Tp3Z5S6x7TxG0vSA9x9gKKz9BkemeLYF6LJvJDPE+n4tgp3H
 3Sy9K2+bgzq+x7xZrsh6l+RNSjUNuajnjTswGqbj7yfZ8OMhPkHgbfaupFyFXelkwvam/3zDanu
 /JzKztzdJUSzDvjTGkZPsBF7BguDRr3JrifX6Iqr6fvdGJqkRQLh/QfJaLV0ONsSojmEROkeMYd
 WPRGtMqUiz2F/+1j67ddpgmGsUWvPL3l2LfjjrK3nXuwL6gMKqsdrkiuDWUm8toKMQFYH4Ltrx1
 514rfTWATUABcsKIrgw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX3Z326guM5BFE
 I8N1XkoOrKn03Gpg63uDNDSVbR70RlHppNF2Lt2ko5UKHzAnnGf1yD33rod1A3r6xCQhluJ5Eis
 qNccxHMivIN7ve0BkggZ17mCupoLpOE=
X-Proofpoint-GUID: elp-qbv-CioPFY9chaDUh7SfYXZ_BPkj
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2b8d56 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=CwaOhjkCwhcN7lXlxcYA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: elp-qbv-CioPFY9chaDUh7SfYXZ_BPkj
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
Lemans firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..897319d54733 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -3824,6 +3824,13 @@ sram: sram@146d8000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			dump-table-sram@10 {
+				compatible = "qcom,lemans-dump-table",
+					     "qcom,dump-table-48";
+				reg = <0x10 0x8>,
+				      <0x734 0x8>;
+			};
+
 			minidump_config: minidump-sram@1c {
 				reg = <0x1c 0x4>;
 			};

-- 
2.43.0

