Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653808;
	b=WHzAPahXRcgMqaob3dmmlYdka32NvklBBVEBSJ0RR3CTZ+MjtluwrcytEYrghCWJyCKp
	 dmolE7CkHNPqde6grDT9ucaq5aPDoSSfGyxEyNSBf5VokXzvEEjAoLbA2mvfBfTUiClR8
	 v6ygs+3fiARnjzTNjDRnvgX++dlrcj9qSvbnCQYB9af/TaaBaZFZx7hWTWXffH3bTfv7q
	 I9hLmF6JoTgmXRKdDnElWeudFf8gka+X/Tq1ry+zWgQLs0PK/OQZnOsvaOpEc08xfbpMV
	 6ybwhnxXeKifyDfrPqDeUDclS4AMN+4egm3hFSHIKC2IakJujYt5fyLPEkJPV/KPisQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bTVH9+VxbJRgbXw1UWMQ4d6jXRFq+ciTxcvZdrCAzfk=;
	b=qgxZY7Llx4rWCgO2LyLmLS2qOdbzYaQbbazzWXE8wSuwwBvyBcOX+9bA+aT1NxQKrmkj
	 1t2pevAoNFvQYeor4274msuWS+7DPgvd5GGXs92lBcZMs+OwAMedoFM5YWP+Qy+wgiDu2
	 v5UPAE9u5HSIIzQ87rhm8Sz39OekygANPs9HfXlyfOxNsOzPYSy99mMb0FKbr8XExZ992
	 SZDgqHLuejcr7t9T0APdl3tbvDCpjuD3eWbsDauCvxQ3AgkPZFxJvVGeEtn6whTW1wKQs
	 NO7Mri3dqcMd5yRQd3dJoXGQ3GW6saY9VU9oXR5wdGT34c1krl5L0Rj0LN9ErmyBv5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PsOcLYEr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKx76Bqx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE334606A332
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE334606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PsOcLYEr;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKx76Bqx
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2kll14107941
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:16:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bTVH9+VxbJRgbXw1UWMQ4d
	6jXRFq+ciTxcvZdrCAzfk=; b=PsOcLYErttaci82yWg66pYWj3NPxNKDC49UiLH
	LU3YyAw6+wxh6mApDCiwQs1iWV22AqXZXx5MIxf7vNXPdu5smth4dcwIeqPU1oEZ
	geFf+tRCAZz/Rb6dn9OLe2OFp6fzUeX1XJmczooY7DFZu160cMEsLgv6iqB4Pc1g
	OwRrZc+AuZkYDEuP6gJcZu40aNb75fmB+qUd8kbG15cUKPk9MwAxx40OQh8shkKO
	dNOYAjYGkYMJTzIn7/J/7wIACbuDm/DrqD16yPKsK5rOMjlqGriQQSNQw/LbJAH9
	5zmi84datS0JU3A4u5s98kiQoKuLrsyzgCNL4cGkLLDnvEng==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrr9d3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:16:46 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a7d1cfb4eso912084eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 20:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797653806; x=1798258606; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bTVH9+VxbJRgbXw1UWMQ4d6jXRFq+ciTxcvZdrCAzfk=;
        b=RKx76BqxM3nRJ9rWBKZl8cCR2XDTkELeoTC8OVS/J49G9agCzfnQvZ1fYJPgIyzCqn
         P+S9AE+emP4VcypsPXWs6qZzfBD2EsaAm+3cBt93pmNWH+GykMr6bh8cWjM9wWRLRSwT
         +sNjU39W40J1wa/QXr7utUi9i4/xNLcZQaqhJVHwEek0x61KGz3Lc/cwG7//6afTeUNA
         wM11ttavVyQSw0ZEFzJ/qbSM3H0s8tFW1344cxn8/QcTgugVBw9+Ij9hlbjk3pASrrfD
         5mvHh+2ttg/73wDe1wnlkLRIveLsq3ucnH5c0DDhTwsUZkxnJArIJSWiCJzoXtdudefg
         g6vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653806; x=1798258606;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bTVH9+VxbJRgbXw1UWMQ4d6jXRFq+ciTxcvZdrCAzfk=;
        b=wfBjDQljfdndKms5vfe1pkxgR6Gqxq21vJX0FDfk/j7bwkY06WZv8BeXM/tIIVTXYd
         xgYZPXXm0E0iLLeXuEPQkNPdSrnAUeNULK5EOTEOrN/LA21mqp6+7Ls7qMKzYtCWUZkc
         JwJxFu2K94j6bppqxi5L/Fm2DVxgSIwqqJ9Q3mW0mNWb8fDyJkO5TveiGb10dvwMRCco
         0aN0DqKg4vA82b/Y7hiTeq2tZ8DIq1qlTaHDG1dq3+h12DlUrAZhzCaIyIcjK7U2F13h
         IAV3A7b3YR84IyEj5/hMw8hDi1Z+8JsGg08tcVRGwUVkAOPCe4TmEUt2dQy1Y0bdPbGw
         TBZw==
X-Forwarded-Encrypted: i=1; AL+hErG4MY2kj/+1JUsc6L37251QIxySF5Emt+wjkS91hH0M1eAukHfeVpFzKQ2p9Sarqibu02xeZuV0nPOABTnX@vger.kernel.org
X-Gm-Message-State: AB4q+uECQsNEcN/3j73HBRoQnWN91Hj1Y98T9ucm4/kJ7cezOr8tuPZQ
	PbrCRU7cxoF12NZGunOfo9K451/SQpbmBVd7sqT7ZTFms8hY76q3BWIH85BFiMVkSs0o7wtTF3n
	u3G8Df4AhmQWdHhJYYWx+xfwn3OsTr6eqoevagM1iV//O+kJEHsyuwryVT1tBRaHhGgk8
X-Gm-Gg: AZFdTZcQVV1Pm5lh+Wwj5FiMxsCUzwsrdaWaM0Kk5GqqNi7xNYewj4ScaSD6OXedM7c
	9mhYhk5I1Cs/1WYZcoja/1SrnGQ+Bua78aMFj7LwFfTUHEVySRXOlxjp8sffjY8JPINBSPJwmv4
	ZNLuwKzCHMGPvBQE0KLZcl+9T9Kqw+MsnBwRrDzypUPs1ts/LNWyvohyWbqi6maIPp/IjdGXTvR
	t9e89mxMeX5skq1SspN4ndx4dUYGRgON9ho+Lwx5jT8WYeGUExyES+PcmNEOwSPM56YTYIaCp/B
	4ag7JXqLvNI9BPzqS0Y3iFz5qcCvOiWIjHqvDuzRBow9Ygy+3E8cHlFhZGD0LYV7YlHkERml/re
	oBFuj35kYPdp7DITSuhe2XMYRf42lAvpddfNLHALlhkv+uR4MgkOuicjdrzJ+Tb4M06gGBaz2Zv
	RqUZQW8sAROzEtUBUoTGhWSWaCaP8oxJ02m1T65GPd1i6GHCNcOKx3/Em7hRdZgxISnuJkmtc6v
	QBeo718YzQh5cFABw==
X-Received: by 2002:a05:7301:10c5:b0:389:f4b7:eb47 with SMTP id 5a478bee46e88-38a9229ffe5mr2578984eec.16.1797653805839;
        Fri, 18 Dec 2026 20:16:45 -0800 (PST)
X-Received: by 2002:a05:7301:10c5:b0:389:f4b7:eb47 with SMTP id 5a478bee46e88-38a9229ffe5mr2578912eec.16.1797653805181;
        Fri, 18 Dec 2026 20:16:45 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm2061809c88.12.2026.12.18.20.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:16:44 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Subject: [PATCH v3 0/3] Enable icc-clk support for Qualcomm ipq5210
Date: Sat, 19 Dec 2026 09:46:32 +0530
Message-Id: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACAFJmsC/22PQQ6CMBBFr0K6tqZTaQVW3sO4oGXQSZRCiw2Ge
 HdLTVy5meRP5r38WVlATxhYU6zMY6RAbkjhsCuYvbXDFTl1KTMppAYBB07W8lJB3ZtKa111LF2
 OHntasuV8SflGYXb+laURtm3mhYIy8zROSoLgEbjgRomj6HqDpRYnF8J+erZ36x6PfRps00X5U
 /wqRJlQqLWRUKNUFv6g7281j9Mz/TV/+zHTBuTbEc1NMeAy8yyWUCXi/QFJOwVpEQEAAA==
X-Change-ID: 20261013-icc-4519fb86668d
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX6jIn8AGIjphs
 H+BmdM0ynBFluHDyvjBtFC/3yqRM04ysEnsJFJOSR0F3+9KsO5cou/T4/SIoD45c70mHNJzI55o
 eHgXXZuA1RfiJBGLT/4X+G+OBm30GbnaoHsavP0pSqhEZT4w8iDAxyygn6ymWQC0a+c4Pu8Ua2M
 JueuY8+gF0jzk+6ErMDTOn2Q3vpoh0oR1MekokuKVmmzvU509j+whlOYZjjCDrujvLq3t48wXhq
 LEjE3HmxI+v4UW+Biujwygc2pg1Rl2aU8AJKSmwmWp522eDDFAx+B6X660tsd4OzUr+Q8bY+4XR
 wbGog1UeqNfpYjz28VKL4ufOosDJrW85GwonFh5a4A7iqjMU1EVX3jzrmtYxT/DS36MPV5SBFKs
 SWnY4lcKDO62+4vTULZ7YokzvRoPjVeKGTQcZh3zmPjI2qK4iLRBWUoWzAkdA4BeZHc7lJUU6e8
 sf2rI0/lojmaH9euVSw==
X-Proofpoint-GUID: IcvYwx9Or9qhCQkEf0opnf28WOodoiKc
X-Proofpoint-ORIG-GUID: IcvYwx9Or9qhCQkEf0opnf28WOodoiKc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfXwbBCOO8WzkAv
 roFurvM6IFvNGSiL/VxWrVbWTTGxiMZBfRlzZlAliHNosIk0IhYX820VzQYnLNB72WevkQeXVBF
 aMI0XXmm8Pyrc//kVWPhgf1hAeHp5os=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b26052e cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wl81dVeC2YmWyYG1D1AA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190016

Add relevant master/slave ids and update the gcc-ipq5210 driver to enable
icc-clk support.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
Changes in v3:
- No code changes
- Rebased to top of tree to resolve conflict with 04ec4c08f276b (dt-bindings: clock: qcom: Add NSS clock controller for IPQ5210 SoC)
- Link to v2: https://lore.kernel.org/r/20261013-icc-v2-0-196b219e25c1@oss.qualcomm.com

Changes in v2:
- No code changes
- Rebased to top of tree
- Pick Reviewed-by & Acked-by
- Link to v1: https://lore.kernel.org/r/20260514-icc-ipq5210-v1-0-b5070dfbe460@oss.qualcomm.com

---
Varadarajan Narayanan (3):
      dt-bindings: interconnect: Add Qualcomm ipq5210 support
      clk: qcom: ipq5210: Use icc-clk for enabling NoC related clocks
      arm64: dts: qcom: ipq5210: Enable interconnect capability to clock controller

 arch/arm64/boot/dts/qcom/ipq5210.dtsi           |  1 +
 drivers/clk/qcom/gcc-ipq5210.c                  | 16 ++++++++++++++++
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 3 files changed, 28 insertions(+)
---
base-commit: a4dd24199129da616e98d6840b96b652bd7c2e9d
change-id: 20261013-icc-4519fb86668d

Best regards,
-- 
Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

