Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260278;
	b=J3MTfJbf5KZeSvXLCLZ/9+RrXVu2RBTJTeBH8jJtOef77ea8jsXWr6e64elbqlo9nUyI
	 99ZhBrgHNtO19QRkhmHVl+CdC2UCxKtbud4PM8CN42OysIQRC9PlPLokzcfuIw5IYsogL
	 zoiykWZL2ZL4avMBvpt6h8g/o1NnGh8RRAINJ/HftfEPeDN+guvVTG+MAAi9qF2AyySjW
	 m1LuSkClQBdmEGYYJgTZg0oKOl7M2OBLud9xSITfkRbHODu7l7nwLXGWJWNJPYKY+azyV
	 XrenI443YnwGbEdZMcAGyoqs9wz3tkjUcMhotOg6Es/IVCsXLRkXBScs6u44xD218HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=;
	b=i1n+sMLe1u+wYYHhy0/sfqBQsXjST5pWFcdS4rhYN9MiBz4XlDRShagOHnoyaxU0V8mu
	 Idv+SuzbiMmQzfXkzI+qqdVh7XqnXuwKNnT/FxldoyaDI6NmjnZP4rzbyX1mfxFeuqXki
	 PT1J8X5iFD5S2QjD02NusAG/tOCtZU3Y6yQ/EciCCUaiqtUc2RwE6RCmftc4mWhP5mnXl
	 1rAnW5wCLhuMHz4O7YXm9FkpeAPNiIA1SOS+qba94kthJuNH09PYmu2EdRi4fKD7cGLQ6
	 MlVDt4Paq10nxpmfQi8MWmP1pLdMnGb97lGgHqyFMsnMUfTH11VHa5JR3hJaVQo+PLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ebH7X/C6";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GAmfr/31";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D13A1606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D13A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ebH7X/C6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GAmfr/31
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjx2S962933
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:57:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=; b=ebH7X/C6LPTqJ0v1
	CCW4lBw8PGPsfodWvssI/UuL7nXIn4ep+WWMDDddo1qZvVxZXP6dd5wwYY/1fjTF
	/2ctYmudPmSFwmKYRz9UoFAfurJmuO2ZKQ83/IDEukXW9TMW1eDiOp7tAAKJ6CAZ
	031Vj/p56uVqZHnYMh6xwwao5qr0VdVxfHsD78h34AWWsttwknzk/PGelc/lqZ/a
	6nIBoSH0432QIZOHXkdJxZs3Fops/d5C+q2V8V8yotG2gXFwNUTgduCTYeS0XeZI
	at1I5HQCg6Eq0kxQUY/kvVT0j9qmh0yM+qz6sLKevXSlGu+5vwiRE7eH2okgUFbX
	Q3ljFQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjqy8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:57:56 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b45655b428so4237500a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260276; x=1797865076; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=;
        b=GAmfr/312OGSJwaxa9oz6T93Fl/kpULxPO01ATbpTJe/unI52Cig1wiz30xfPBBLQV
         eV94nK7tVxa+MHKzW/mB9FbcnE5cqTwB+3oVQtGUg8Z924zbolAQYCUL9/p5au0vXmQE
         jYb58LeZWzxJyCQLFUNS6Q7OYwHVgxLk24SpAJ1UGU77oGN8FqIcH384DoV6c+NgowQM
         we7ugVaFIQTILquoJ+bENe1Rtm9/VpEnNl+FaYXXT1alNFYaLZv9ywyxWGnP9k9AVrYa
         2acjlcJlXy5XnN5RmeBYIpdntf918fhUF4lpKPQ88lBTyPhP6Ic6L+tGkZOgvLcBXsn4
         R3Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260276; x=1797865076;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=;
        b=pli0KbjdxDytpNmG7tmWh7tGu5IRKSdX5WxvHJdqB7x56T6dEES9KSu1y98fZgKpl1
         s8tYrdcJdfypvGa/FjPe7W8AysWkFbEKvlmHhkqMcjrOnxbeZQ2gDgcX5aGkIoTX7XDm
         yE+8unTDuBrsJxlwyZcY9WqOFbAV2v4lLYpI6lvZYfs6LbXOz1a34jzYV3wQtRTqOoMG
         2dzRDyoCgI7k3lFzAs++gIdITnYrUZTNFT80vKStuUcL4fINP1851eZPjPmCx2qKFwRO
         O96tMHZ1GKa64vYr8oFBeJumCIUtH9rko/T79ZHBwdCgC2RZotuRCIuaILT11VCAc1K7
         ePPg==
X-Forwarded-Encrypted: i=1; AL+hErHTkLc3SJb0RFz5D6YlzdymvD+oxriMkF5MLiaTLv2Mwmad3vxlDtri3qZdUgxxF4Zb8NdgNXdKyah07ByT@vger.kernel.org
X-Gm-Message-State: AB4q+uHGcnj2a0q9tuDFDtKl4iDddo+jr0Yx2zLGJV673gJox6lVIILM
	wfQfq4uJcuWyQD6d1pV+xfKM1lRCdlckwx1BUpP80Pm7+b4bfUs0zVSMvTeHhf/z6TAvlzDAMfp
	DB5Zhu1uE0QxKTzWwLCTYJzKShCZ29ZzJuuhDfFCiGh0VdAZpiY2217OzjOOjTRs71DCj
X-Gm-Gg: AZFdTZfcKzlcTEWo3HRDJqPVPaMLAuk6k6Txg3wEPW1HFfEtgOuKhqCsBtX6kWjOf3b
	r3NKfdPd2LQ+NDDypFL/Hk3mu1GGfx0AcasEorbpgKKbi+3M4XFmwOXS4t45MvvFtcg0C+HhICv
	HFdV2pvnkSgnyZNM/PecUJj7btSqmbxeRzfEijYJYYz4vyYnxAHa3gPO7gL/zshqpgHcvjvd69T
	gB2TRBnVaOeBPi5jl+KlIXPwkbF4RAi+NN8qqzQxWpGtl6SWIny3czRdnh83AkSG8yN8wlufONn
	reanqU4FGivuDaLeTjm3HBftqwgK0Ck3wv2fcSHOk2rANOsUsaJkJoBmA899vTcSo5CZLZGRN4A
	KFef95+tzVfYSnZ6EZfvC1OHp+ucrvSYmhJT6D/dnWVdu7vKWbjPKGikLjFW7og09uclTDEVt8M
	a2JLh1VPVgMOUjX8nDuJ5m2Gn135bd8VI4
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4478198a91.19.1797260275757;
        Mon, 14 Dec 2026 06:57:55 -0800 (PST)
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4478144a91.19.1797260275106;
        Mon, 14 Dec 2026 06:57:55 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:57:54 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:30 +0800
Subject: [PATCH v6 2/6] cacheinfo: Expose the code to generate a cache-id
 from a device_node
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
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-2-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260233; l=2378;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=cuphFizeBCUAPOmTA5mjgloZDLbPkPyZqyfKN0YBZdI=;
 b=qvXn/BMx2UKVrQWhfXVHeVK0438RHCXj1hSqTNBQmPoL1NSOuHbz+uS+4tqhzi2HEeq030u0Q
 lynF3vV51oRAG4Ez4Kwzfom1F8ncxJiAVgY0WogqXy+9zp/ydNRMS5e
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX8Xe2ZjOEPEBd
 R5fm3zPFLmsiCtPqD3dd75/G2U71Ol2k/WbX51osOrRQcqYlyKGF3qrKVerOl0+Q/vLZlB+Jn0/
 Fp5O9A3B0L5fbiXQEmQvIbV207Q3U7Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX8jX3HJJg9fyu
 bD4EiiNF6NoUgNQeNDsG6uyzVwtIH6Ky6L/5imBZ9Y58Ht6h6Kc5E23EMF++VnpOmnT+8JhZzKL
 H8pz5g0VLGEhgo5aIDT+6jTCo7YzSswVZrevvJacMACPbOKpb1rZDPsWeEgle2VlfyId5Ce/o9C
 iq0CnE3WiIl8ENBM0KgFoJaLykbUsvmmjMMRhcpP8hnsEE63Na6iCoSmyO70Pili6HutkbdM4Lm
 gFJaYDOy4XSZ5v/R3xmy/1vQXYrb1JP15hY30Kc+OQXJqRFpVi/z/219rc3qaKuQF5OuACW+oCs
 bQ2mdo8vlOqyLNW4WpAULH1HgiAXzYet5UkFo0/0/fqHYPqG7Wo7nDwL9DZ5Evq/ShhOEZbGL0k
 TIgUXwKLzxwJOJyrJ2+dx5uZfW/D6TJIMSWBEKTCcmImiNT4PwbceWL/utRClu3PAZPFiVwUR6S
 vVerkGlN8AIf6f0yrNg==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b2003f4 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=NSEGM1D4AEf8_kYA:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=2UMQdz91M6SPgPM9X00A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: pqCsNej232ZBGmprK354ZiEAw_hw5Dmu
X-Proofpoint-GUID: pqCsNej232ZBGmprK354ZiEAw_hw5Dmu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

From: James Morse <james.morse@arm.com>

The MPAM driver identifies caches by id for use with resctrl. It
needs to know the cache-id when probe-ing, but the value isn't set
in cacheinfo until device_initcall(). Even after device_initcall(),
the cache-id is only available if at least one CPU associated with
the cache is online.

Instead of making the driver wait, expose the code that generates the
cache-id. The parts of the MPAM driver that run early can use this to
set up the resctrl structures before cacheinfo is ready in
device_initcall().

Signed-off-by: James Morse <james.morse@arm.com>
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 drivers/base/cacheinfo.c  | 17 ++++++++++++-----
 include/linux/cacheinfo.h |  1 +
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/base/cacheinfo.c b/drivers/base/cacheinfo.c
index eb8a907f6d50..a4b10f3a9007 100644
--- a/drivers/base/cacheinfo.c
+++ b/drivers/base/cacheinfo.c
@@ -243,8 +243,7 @@ static bool match_cache_node(struct device_node *cpu,
 #define arch_compact_of_hwid(_x)	(_x)
 #endif
 
-static void cache_of_set_id(struct cacheinfo *this_leaf,
-			    struct device_node *cache_node)
+u32 cache_of_calculate_id(struct device_node *cache_node)
 {
 	struct device_node *cpu;
 	u32 min_id = ~0;
@@ -255,15 +254,23 @@ static void cache_of_set_id(struct cacheinfo *this_leaf,
 		id = arch_compact_of_hwid(id);
 		if (FIELD_GET(GENMASK_ULL(63, 32), id)) {
 			of_node_put(cpu);
-			return;
+			return ~0;
 		}
 
 		if (match_cache_node(cpu, cache_node))
 			min_id = min(min_id, id);
 	}
 
-	if (min_id != ~0) {
-		this_leaf->id = min_id;
+	return min_id;
+}
+
+static void cache_of_set_id(struct cacheinfo *this_leaf,
+			    struct device_node *cache_node)
+{
+	u32 id = cache_of_calculate_id(cache_node);
+
+	if (id != ~0) {
+		this_leaf->id = id;
 		this_leaf->attributes |= CACHE_ID;
 	}
 }
diff --git a/include/linux/cacheinfo.h b/include/linux/cacheinfo.h
index 56fa646df0d1..469d490968ac 100644
--- a/include/linux/cacheinfo.h
+++ b/include/linux/cacheinfo.h
@@ -114,6 +114,7 @@ int acpi_get_cache_info(unsigned int cpu,
 #endif
 
 const struct attribute_group *cache_get_priv_group(struct cacheinfo *this_leaf);
+u32 cache_of_calculate_id(struct device_node *np);
 
 /*
  * Get the cacheinfo structure for the cache associated with @cpu at

-- 
2.34.1

