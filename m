Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984752;
	b=Vjayw5VhGPF+tdMJi4niDFuMkn5TDeXpePPYolTMjjlmd1O2y4VkF5ZGQXkPjisJqNXf
	 ysYq6xfquHF5JP1U6FtRcmEdfKoY5KLXe6KBtBYaTFJEC/oOi93lhM5kIyfORJBNBqiCC
	 1ECoVSCA7StjRua4/cTd5yYtjfE2/ueIEEzr/D4U6Sd5Uye7ZJr+OSEdZxP38lW43TqP2
	 yr825iefs0BIFMB/OWlYJ7TexltMJdZWxAOdPy5CTguFOMgZm+wMiYvIXmXTo6oV1oLM5
	 JhCHemBWOPPcDOerpItB2aY1vwE4UYX/tiziA5CEP7M/u5B0cT+6BNzrZ5p1Tc3DN2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984752;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0AMnMIIfuUGAA/TdJn0Z8rMK3FCvk/rRaSjXTKdWZ2Y=;
	b=3vAjifwj44C2MsRo2Fa47S+nYHZ6bRHr/qm4HB0RFaFa3ujMKlt+l3kX1wys5yhZ9VYI
	 RDx4CLssiRaUcJLV8INqiiq3PC3F7DM/W4eWlHroIHjPb06t4axKgae/H3HwW5h2K/3XE
	 4HPRhpQpsiqVYsRHkRug3NT9LViAMcIYE0qQDqkoAsasAiTVfEg1oF2ajoEiOB2zN+Axo
	 o9CkHXl5sth+48lfzvVN5Nm9mrzZwBJPFT9CGxLUCQqd7SkPFD7Td88IsObN+5p+tGR4E
	 EiQ/R0bE3LV3AaQqpLcqf1OEtxOV2cg+cohCGbfSgGwxV4MxWs+KrDcEfU36Or+eWBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZNnUjWx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IPyUQv0Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D37606A697
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D37606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZNnUjWx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IPyUQv0Y
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCQK2380337
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:25:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0AMnMIIfuUGAA/TdJn0Z8rMK3FCvk/rRaSjXTKdWZ2Y=; b=RZNnUjWxPIX68pn4
	GW0i3V/Pfg9kULz9fW6n4CfVUK2UDGO3HP/c6sJ353mP9cAYjRtu+Pg4gklzjdew
	IGy936cq+UJYE3k9aBZtOwQHqDDQ/rWolOe4w3iV2FiTfdahxdcclmC+RSSr0Rin
	/9GXwQWxOyZApDokKBfQFRX+scGO20ZSPnH/Cf6Zm+puP3vQXi/sNznv5T3TSxBf
	89YNCBPgpWd5FGNqj24eJv9F1cCPJMm2GA71LRB9o5VHfBRzNcLkUq6Updw5WGL1
	PBjJHw+8c+Hfk0ny7L6ri/xFO1Lg5eZED3IOkhnOkrTeNQo2+tBIAKsKexQyBYjP
	imoeNA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fb9yag-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:25:50 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc6fc65ebso1265251cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984750; x=1797589550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0AMnMIIfuUGAA/TdJn0Z8rMK3FCvk/rRaSjXTKdWZ2Y=;
        b=IPyUQv0Yw+93XiLm29zIRNVudpBwbF8CkDQ/YdVtpJFYxZ8mk2PELmbQlKGlebFY/O
         rxKNvmWFQXAvqy/AR4J9F8v0f7ykZxyzkxQR8fX+ioFUwDC+1jMjO+84dBjOfJOhJ+cv
         eFObRd3tRhrCnUZoHSOmg/EbGYluyZkPG5CMJ+afn6SQGqXmzyUJOVteYGzWx2LbiRs5
         cWbwiQX0aRKGm17qnVMs/JyfJ1+tt75JY8Xb3Xf8OTi35TuNs0sl+/Z45/xFEjl3q9qI
         vngTVq5bH2Cjt4LtupXwAf+GaO3vJGqIqkNzLWBlCwM0+fz007m4uGu5akyzgdQqCFoB
         EZ0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984750; x=1797589550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0AMnMIIfuUGAA/TdJn0Z8rMK3FCvk/rRaSjXTKdWZ2Y=;
        b=Ei/TZv//qN0Xvjk+Z1QFoibMqgeoxktJ4632N6vaNdyV+csYQLMoKEA+lDyWGEx9uz
         me/nKbBpOyxK4evfgUvv5N7Ub+6miBFOvN0j24t+geMtFaW4k3LDsKR9r4tqgifG5p1R
         qmcKHgnBnR5FQbQ6e+HcboODlkH3NBuO5BfhddAEW9MCPQgW+Jqglv+QDfrKlhi59WA0
         P59X1JM95ziGxbILbLtpHPvSvJDMntuXHPTeRwBzYK8rIwB/1SXrfmygBvapSvB24taF
         06J24XiZog99h4mJppEnhzlIVRpn6jkembReUThFS06iq2lLsnRZLpyje6saUUMXmCGS
         w48w==
X-Forwarded-Encrypted: i=1; AL+hErHrVpQ5sM9+g3tX1aQzFomYclnVPvtLNC9uo35A6qzUvoOOjuL1drLCLXga/CdTTdWu+1h+ZJwhDThA6Bj8@vger.kernel.org
X-Gm-Message-State: AB4q+uFt8sqDcQt9z+L0bZ3WcYFYFjmsncafeJ7bc6PB8eOQ3MFU8ANd
	JZXUtikm4t+DmW8ntcgD5qVKls8LaOhTdOclIV5LovHt8hmJ8Hsg7bAQ2A3ZlfyFBumpThxQwUS
	GvZrM9yRzED5aLJAYasi4bP+cADu2QDsQAhRx7FryyAL+q3C4aZiD7asCrHo7MsJ+vQPe
X-Gm-Gg: AZFdTZdjL3mEz1GHhzDX2zbHxEkIyc3ta2+xWoInvitowDtZrIlh584AOV32u0OgcKn
	T7WuqWijeQSw7f+laKbbHyocbMhBmSQRJYPNx0kr0kBN/x+VT7JFjApbVcwMoCOJ0752vfGM9fM
	h1TN/hvE/VETkS4Q+E20B3PXig7UP9543ZnUbTIVTCQeORwsk9crLLdylFtiPbqJhtXOY0utpVB
	CPz4zvW3rCmyAjI3q16xCyM6DMP12mQ6Ry9hjeYr5Yl/AL3HEav04WvkZUQCv51gWmujKyNxcIA
	wXtgqR7yjlT0gCb9Z5ekV0a76FiLgbdyvYN4b1EeM5JJn9GvtbV4NMo0F7QcMztQFf/43jp1p8I
	3gwRwiAqssV8QUJ+IEANxdajwKmTGww/AdFZn4F4nTI1DelECuj6pKhTf/AqarSIgGemlHe6kdB
	+A783PhNk=
X-Received: by 2002:a05:6214:1943:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-923e4a1bc1amr42601686d6.2.1796984749354;
        Fri, 11 Dec 2026 02:25:49 -0800 (PST)
X-Received: by 2002:a05:6214:1943:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-923e4a1bc1amr42601146d6.2.1796984748791;
        Fri, 11 Dec 2026 02:25:48 -0800 (PST)
Received: from KDYBCIO.eu.qualcomm.com ([2a02:2a40:15fe:b200:21bf:2c0c:798d:29ab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a242sm4641578f8f.25.2026.12.11.02.25.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:25:48 -0800 (PST)
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:25:41 +0100
Subject: [PATCH 2/2] regulator: qcom-rpmh: Add PM6450 support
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
Message-Id: <20261211-topic-pm6450-v1-2-ae42ffce37d0@oss.qualcomm.com>
References: <20261211-topic-pm6450-v1-0-ae42ffce37d0@oss.qualcomm.com>
In-Reply-To: <20261211-topic-pm6450-v1-0-ae42ffce37d0@oss.qualcomm.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: SignKirigami <prcups@krgm.moe>, Krzysztof Kozlowski <krzk@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796984743; l=3859;
 i=konrad.dybcio@oss.qualcomm.com; s=20260604; h=from:subject:message-id;
 bh=b/3W9k3Vn1NbuCYBgzovX30Z2ohqC9zvvU/ZD8G283M=;
 b=E4NcE4YIf6e0uCcTbeaOrV5E0IOfRAzHXIAfs2sKfbosBqk//Pl5V0z9eLFh3EOFmjUnHg+u8
 MtAp1bBEezkC01E2i5Ga/380+p5K1ncSpvdS4CDJUtpy6Z4oX3j6Cdv
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=SGRRMmlLTuP/lGKdQ0f4KPvxn8VVsXtXaTpdGc8i82c=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX1BegF6xyTBFi
 blH8+xdygkVe2lMgNrd2Q254z6smAyz8ibjmKvEqlkLF0gPzAGSLzrPOu4NXWKm1Hh3IGRqKqdy
 llAYO/IPAjaiH9CjG08vt/WUP5r4ZL4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfXxuc0aJSOOYBW
 3aItVop0q6m04zeJ1kuqfF0g2vfilQORSntLQ3auRatBD1OHQzTCCzGq6SOLXMP4QfN7umMCOnF
 pVHbOyjiqkBl+EZoZxXrSZkZqAgkSuwVQuOiBKUfhXCWn1dg4dvI784qX5qXuNhqWEPEckIKAJ3
 YgZ/9tDqzT/rJ0evvCBmYRrR1BSwBOpDIkw9rdkZ3rB72RtuvPjfraSP4yDnxv6RPu3CT/InQGg
 YvPrx1Ww9sW3S6FBbdxNxM2gJLCoLfGU1CxmqMsx5+C2BAMWxiaraljaSslzvv0ICbPk4Z9Tju1
 6UqUv+06N/RQ3P9wo70hETa5ksQnEiVuNf7sF97hOftEDzGfHpc44IgvCHmuk3Rw0gREqxgBZfX
 JfO6Xv1M6MGtvNOZvd1nvOqyeBAYF8tDFZPUpSI7g+DcjD7KlatnKYjI9GFS7LyeMXvhy1f09QC
 s5BIXHAic6XGjhgIDkw==
X-Proofpoint-ORIG-GUID: X1Q7GoYH_wffesLuXww9BSbTyjerQ_9h
X-Proofpoint-GUID: X1Q7GoYH_wffesLuXww9BSbTyjerQ_9h
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bcfae cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=0NzjfuT9cp0SsBxZG6cA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

PM6450 has 9 SMPS and 28 LDO rails. Describe them all.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/regulator/qcom-rpmh-regulator.c | 45 +++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/regulator/qcom-rpmh-regulator.c b/drivers/regulator/qcom-rpmh-regulator.c
index da4764ffa632572d6ba8afbdf04ec2ce43793c12..61507d75612149aa321bf05732453b91e05b1c87 100644
--- a/drivers/regulator/qcom-rpmh-regulator.c
+++ b/drivers/regulator/qcom-rpmh-regulator.c
@@ -1619,6 +1619,47 @@ static const struct rpmh_vreg_init_data pm6350_vreg_data[] = {
 	RPMH_VREG("ldo22",  LDO,  22, &pmic5_nldo,      "vdd-l15-l19-l22"),
 };
 
+static const struct rpmh_vreg_init_data pm6450_vreg_data[] = {
+	RPMH_VREG("smps1",  SMPS, 1,  &pmic5_ftsmps510, "vdd-s1"),
+	RPMH_VREG("smps2",  SMPS, 2,  &pmic5_ftsmps510, "vdd-s2"),
+	RPMH_VREG("smps3",  SMPS, 3,  &pmic5_ftsmps510, "vdd-s3"),
+	RPMH_VREG("smps4",  SMPS, 4,  &pmic5_ftsmps510, "vdd-s4"),
+	RPMH_VREG("smps5",  SMPS, 5,  &pmic5_ftsmps510, "vdd-s5"),
+	RPMH_VREG("smps6",  SMPS, 6,  &pmic5_ftsmps510, "vdd-s6"),
+	RPMH_VREG("smps7",  SMPS, 7,  &pmic5_ftsmps510, "vdd-s7"),
+	RPMH_VREG("smps8",  SMPS, 8,  &pmic5_hfsmps510, "vdd-s8"),
+	RPMH_VREG("smps9",  SMPS, 9,  &pmic5_hfsmps510, "vdd-s9"),
+	RPMH_VREG("ldo1",   LDO,  1,  &pmic5_nldo,      "vdd-l1-l2"),
+	RPMH_VREG("ldo2",   LDO,  2,  &pmic5_nldo,      "vdd-l1-l2"),
+	RPMH_VREG("ldo3",   LDO,  3,  &pmic5_nldo,      "vdd-l3"),
+	RPMH_VREG("ldo4",   LDO,  4,  &pmic5_nldo,      "vdd-l4-l6-l10"),
+	RPMH_VREG("ldo5",   LDO,  5,  &pmic5_nldo,      "vdd-l5-l7-l9-l11"),
+	RPMH_VREG("ldo6",   LDO,  6,  &pmic5_nldo,      "vdd-l4-l6-l10"),
+	RPMH_VREG("ldo7",   LDO,  7,  &pmic5_nldo,      "vdd-l5-l7-l9-l11"),
+	RPMH_VREG("ldo8",   LDO,  8,  &pmic5_nldo,      "vdd-l8"),
+	RPMH_VREG("ldo9",   LDO,  9,  &pmic5_nldo,      "vdd-l5-l7-l9-l11"),
+	RPMH_VREG("ldo10",  LDO,  10, &pmic5_nldo,      "vdd-l4-l6-l10"),
+	RPMH_VREG("ldo11",  LDO,  11, &pmic5_nldo,      "vdd-l5-l7-l9-l11"),
+	RPMH_VREG("ldo12",  LDO,  12, &pmic5_nldo,      "vdd-l12"),
+	RPMH_VREG("ldo13",  LDO,  13, &pmic5_nldo,      "vdd-l13"),
+	RPMH_VREG("ldo14",  LDO,  14, &pmic5_nldo,      "vdd-l14-l15-l17"),
+	RPMH_VREG("ldo15",  LDO,  15, &pmic5_nldo,      "vdd-l14-l15-l17"),
+	RPMH_VREG("ldo16",  LDO,  16, &pmic5_nldo,      "vdd-l16"),
+	RPMH_VREG("ldo17",  LDO,  17, &pmic5_nldo,      "vdd-l14-l15-l17"),
+	RPMH_VREG("ldo18",  LDO,  18, &pmic5_pldo_lv,   "vdd-l18-l22"),
+	RPMH_VREG("ldo19",  LDO,  19, &pmic5_pldo_lv,   "vdd-l19-l23"),
+	RPMH_VREG("ldo20",  LDO,  20, &pmic5_pldo_lv,   "vdd-l20-l21"),
+	RPMH_VREG("ldo21",  LDO,  21, &pmic5_pldo_lv,   "vdd-l20-l21"),
+	RPMH_VREG("ldo22",  LDO,  22, &pmic5_pldo_lv,   "vdd-l18-l22"),
+	RPMH_VREG("ldo23",  LDO,  23, &pmic5_pldo_lv,   "vdd-l19-l23"),
+	RPMH_VREG("ldo24",  LDO,  24, &pmic5_pldo,      "vdd-l24-l25-l26-l27-l28"),
+	RPMH_VREG("ldo25",  LDO,  25, &pmic5_pldo,      "vdd-l24-l25-l26-l27-l28"),
+	RPMH_VREG("ldo26",  LDO,  26, &pmic5_pldo,      "vdd-l24-l25-l26-l27-l28"),
+	RPMH_VREG("ldo27",  LDO,  27, &pmic5_pldo,      "vdd-l24-l25-l26-l27-l28"),
+	RPMH_VREG("ldo28",  LDO,  28, &pmic5_pldo,      "vdd-l24-l25-l26-l27-l28"),
+	{}
+};
+
 static const struct rpmh_vreg_init_data pmcx0102_vreg_data[] = {
 	RPMH_VREG("smps1",   SMPS, 1,    &pmic5_ftsmps530, "vdd-s1"),
 	RPMH_VREG("smps2",   SMPS, 2,    &pmic5_ftsmps530, "vdd-s2"),
@@ -2056,6 +2097,10 @@ static const struct of_device_id __maybe_unused rpmh_regulator_match_table[] = {
 		.compatible = "qcom,pm6350-rpmh-regulators",
 		.data = pm6350_vreg_data,
 	},
+	{
+		.compatible = "qcom,pm6450-rpmh-regulators",
+		.data = pm6450_vreg_data,
+	},
 	{
 		.compatible = "qcom,pmc8180-rpmh-regulators",
 		.data = pm8150_vreg_data,

-- 
2.55.0

