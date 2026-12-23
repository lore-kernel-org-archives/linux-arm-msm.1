Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016360;
	b=hm1dzreUE45oTnlRJv+SgsWCuDSyVZbwL9bIF0F72if61jz9jh0Gh5gS40Hdv9HJX426
	 zlfcIsv5TAzkUzYADFQfHuEZYEuoFVaJoiqTSRm0oM+986GCVY50f6FrP2CWfUpjw8sEd
	 mqTDxF2vlSssHpiU3aiKqkKglp2WuWzyucyfLpA09H4+QfenfsBs0avACiLd7mvZFpXqX
	 G2Sm3EUHnKuOs0OeuM2/C3x/iUcOJME77pMl+IqGC8OItjkb3dp/PKhs2XfrAbNxKTNkM
	 99+rCbEC6TuuyrYVXj3BCbnNTLD3tdAjF7dGBDgYXV85CZgD8mSeWkDTbf3IRLvAExw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/4wEwcUJbzvKP9JYPBfBbIvnBeRVnLJ9IXp+0YBTSS8=;
	b=Nio81K3GENKIHgQ3Fj1pZgszgnAKZ7tihlrWnzIcxPDNQdDecxPs9H3mMBIKFM6OGMHO
	 ubmoAGIjrGB8d4PYLJ5CQKnlBXJZNeJvhqdglOwuUh9IkT7BVIrY2s/bDz7JrYSoUGrAh
	 x2KcjEOjs21xHFL3WsDLPcPzfBxbXPlKEzlcNNuTXw55o3xvfFAl8cYGIhQ5E/XR9kUV+
	 gUZB87DFjQAn0xjKumFP2gfmHrATagB4Eku/63wzKV6aVv9capHwNZBA1fjbCJEUSqFZK
	 AER0+4djpI+fxUk1xaGZX067FyBTI9LQPPEmbFk71exWEN8FXpTUWLytROdmRtP3CMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O1RKMfRf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aPUkxCwp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD89606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AD89606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O1RKMfRf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aPUkxCwp
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pTP01864559
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:59:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/4wEwcUJbzvKP9JYPBfBbIvnBeRVnLJ9IXp+0YBTSS8=; b=O1RKMfRflZAITc2c
	77uBJg7lSMyxhMMOmpmhaJuAEKgk50tHup8cLs+Ve74rMoOZj4+FuhBLMymtKAjL
	bl3JfiWGP/VOWXukbTLarfEkpJ3wn7m16gfHyJcL1IfNnfU8514ucCI3hB/eTx5C
	dB5lZVXrb8blbGSo2z52JaASb1J03ENzWONLGOBXtiRuX1CEPga6ap/OBdv4PxKC
	0rAxMvd5sY/8cVWnGBz/NAZUFAK3jPfCEuEqdqA6GGSUbeegx9M0R1SfcG6rUPsf
	qUIwCzYSRRX1KfrLmsXpqsk44v+4E21yDJERcy9jFwBSe1BP6LgMGlgvsO9Ob0XE
	27M6vQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bga85h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:59:18 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7779e3249so14536885ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016358; x=1798621158; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/4wEwcUJbzvKP9JYPBfBbIvnBeRVnLJ9IXp+0YBTSS8=;
        b=aPUkxCwp2txA0DNQ9+nXRQbbV5a02sWqHOeb6lJYRtTt23mlKa8PyTv1/AhijdYHHs
         4Mqa2aeV+Z4jVEOwBQCfL8diCrryjsrkYx3sxU1PcvMrSrKybMzpjl3GYBcOAT1tkCFE
         jOgjiuJxuyk2xbaKLt1dDxtnpQnd9Ni8AnQVvB8omgfFU8oC0QjVfD7y9XyRNRVQ1kEA
         XwbKiz8mVDx60aenLfyVMN/Eny0xKIRMayeoc4VX5iXkgv5XR5xG02yyqE+vHYnRDPz9
         HdZjU+KkmyM3+vlUY6G043dtt7loF25zLbIlR3AicAGG1LGZQPrM+q1AVvztj/8NB/Sk
         ZqVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016358; x=1798621158;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/4wEwcUJbzvKP9JYPBfBbIvnBeRVnLJ9IXp+0YBTSS8=;
        b=HnCeRbHdEQbzr1RtmEIbVPcBBIdOf03KMn7vRi5bWlmErt20G3QK786ccSl+Q6dB+h
         FOlqWXJEBPOlLHitn9n5bI6PgOeJJYhSNMZs60aA1UoxrghLoGMOrLJC8gZhZUeIIdar
         UlMKAHOzumenZITQ518K+mk7Tdjtn3TnJGxCGmqyFMKHXWnZCE32/Lwb8HURen7XRMnA
         o3W4bIbxK8iwgaGLJ7zT3HLuX3ijwj1dazOj88Y+2R2MxlPsNJP0ymrqIvrrjMpqNt7Z
         8wqXl5QvwfqE5PG6gMerTfLGQpfgpRWxqdkQMCV6Uxrbku96sUJ05Bsc//mQ1dpJM2fj
         G2Jg==
X-Forwarded-Encrypted: i=1; AL+hErFMSsb3JcuZMbUVF0Bdo9Ezkm6zcmj2klx4fpIFwY0/Iii7RnS8tEysrULrFFtJie0d3DsYvgs1usJz8T+U@vger.kernel.org
X-Gm-Message-State: AB4q+uEfmy8em1h7y329XRcPBNT72p5TsoAFr6Ph7klESYWXaCy384XW
	Y/Ey6p5/P+u39on66ZZuWYpB6RZHze0qKLNZKte+p+FKgTG3Jx7aTCG5wQdRV5yAo1K3T+ebmeN
	RufBXrtTUS4ZnvGofZj5PHJyHahwR4JNWh/53b34w5Pl/sMNhRJKufI24/05c12Qs0BPH
X-Gm-Gg: AZFdTZcRfn1Uwj5cysFndecRv8w8lDPL6tWlcN8lHIKcf9sDM8rmC07hmLXZSx0WUCo
	Vanqe7Hz2vdXyVpsWu7g5ospdjMZzw543ZHv9EGF1bfEpYfWWoXOfYOi0jHcdHkK9oaZSwhpAMD
	z17FoQREo0c+4E6riwDdc17HJXkp1yjhl+zQ1qgSXgcyWuCVCwkHmftYSE4H1+d+Ya4WAC7YBlJ
	5dUEpqj9wluwLHgotL+IP2BehjJQ+9vMyDt7X/4DDoup9Rfd0OafAScYpdM+ASqiO7q1GaKgE5B
	lZ6HElg4ccxQViXL380DIpNyzCLwzwRnISGbQPUNSBS5y+8aSWJlPLuXKxz0IskffUnHtSeZIvl
	u2dalX/mFzHf3MUm4ccB+Gpafqzqu9QiQwYcoc00720OC3xBknxTAn9FOnrGeryfHwj4dIy3Y/g
	jgNauzb3S2dgoOH7S6eOJiu763k7bjrT2bwOsgpvrYCor9eWOdNg==
X-Received: by 2002:a17:902:da87:b0:2f7:6fb4:cba6 with SMTP id d9443c01a7336-2f7723dafebmr43568495ad.57.1798016357503;
        Wed, 23 Dec 2026 00:59:17 -0800 (PST)
X-Received: by 2002:a17:902:da87:b0:2f7:6fb4:cba6 with SMTP id d9443c01a7336-2f7723dafebmr43568165ad.57.1798016356883;
        Wed, 23 Dec 2026 00:59:16 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:16 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:09 +0800
Subject: [PATCH 8/9] arm64: dts: qcom: talos: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-8-d2c00c463ee4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016321; l=1226;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=fuSo1Ga9NyEYeriNJKiOIVdVFXIB2TCIgqJPy5BFtt0=;
 b=DW5YU4Kw40n2CXSTf6enNnU0aMpU2FEdBRP75tsNu3haPa8mupW3xZt1sQ+aAseIbqp14CMxY
 b9QM6JZ0MHbAT2IhTPfhhmCDmMWgEJhDulMRP5F5L01q17cb9nt/+Ov
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-ORIG-GUID: Asr0Az7ueBdgr8JJw4SxNXA2OxmD-FK2
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b8d66 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=YMLgMSQPQz59ch4qUPEA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: Asr0Az7ueBdgr8JJw4SxNXA2OxmD-FK2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfXxjdQUJuOE1Z0
 RDmK7IvfZrnTqLDsAPoJJsjSbAhl8uwF8w48SpNAzCktwBSSsdGaV3aj7l7wFWHdafkD/pVTgUG
 /SxG9wLU6aPG2D/Z262a5a7SZYau0s8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfXyn5KGOGSXCge
 KveuxZjf7yMQ4+rD1ciUAFd/dyIoZ0VZeVQR7408VAJV5I0cj67lAHGcenbhO27gpLyMbv+xqpi
 WRRzn41OCGDbZiJ/e2YhnpsvzJ6wPSvshnxdTVEFxY1dE9I14ATd+69M10McHRoyFv4fi2ttuaG
 yvhuhgxJjCkZ+0yVeforeMV0xzjyEET9gkczh8rjW4gOJ1NkCiHDhDFFxku6v8Z27Zy3u3lmEOn
 0dM/ix+cPC/02UWbfSI31oYWXWJocXeuwSLVZxelPqlggKWd/FVj9R6TvF3XejodzSgUj8GcvZF
 NiCd7YdRhj1dFYV5t/rOqJHoSYXtcOVEd2ll6Wpb/Dh7GcMILAmW+iLSfXIKy2x9pFS88FN+oDo
 uqiTyVTJnbhNixEsx3t69JAzzwBqim3U+L26Zj8KzHppO1zHUCE6TAdyD3JgvuIpeppCbXVb4wR
 snNtNHzvs8Dzs56W9lQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Talos firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892..0a155531024a 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -4731,6 +4731,13 @@ minidump_config: minidump-sram@1c {
 				reg = <0x1c 0x4>;
 			};
 
+			dump-table-sram@2a010 {
+				compatible = "qcom,talos-dump-table",
+					     "qcom,dump-table-48";
+				reg = <0x2a010 0x8>,
+				      <0x2a734 0x8>;
+			};
+
 			pil-reloc@2a94c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x2a94c 0xc8>;

-- 
2.43.0

