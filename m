Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148553;
	b=4FYTRncfK7FOzuNWg0B8LXPi1zZfiwVKvCADcAppu0awps8I3iBPH5oIWmksqSdDOxhW
	 tNqWJtaBXIp0ZNc2BYpqYF21kz/pjB3Rmi7zCoRlWXcE4N3t9K4DXmSQbsLNKudTrN/sn
	 +BTuHglDGYjgU6Yz6J7hBILRiwfGH6OpKQwIF7cLawYRmZ7GP4SP+KQ2JzgSJhT/cC+gq
	 rb4Ikk9GvnYMdB9nLr5qDm/+m7r1qjGzAnPJspLUwH0bIKqQFMS86uYYUDcUqSUqtashT
	 XiUGegEiDoBdalxavePcXw9/O9n/XAndF/UGxHYVa+boRMpNzWkl2jEKVTMXP4NJulg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148553;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G7IF6LF4ttLy0q6HRBnEFLm/rKTr81S2WD/bRsq+aHA=;
	b=TyAmXkLkOC+YaHIcO4J2LrvREjs6jnwUUfNXtfhWnXh3aOzOxwZvQEqNJqU3DI1HAiD0
	 pjDNRojQiOfzie1iZ6LMzhEvZlr9D85StkYpYSKI1L1t+mrkKXx5cgASvYygD1V18zOel
	 bnL/wqjE+EzzEjxiQP17FI4OkTca5wNFrMSK9y/1noECGUa6kab1PdQfMa4HrzKryog1m
	 vU+v65sVlhteClNnOU85fZk9WBnEfDiceRKqjAFYbHlKa61hwKfrxdeHcW3ZFde2CEogK
	 YDOpxPfamMXIJjrw4V+nsj8U/koWbvlaZFD2rRlXqTY25ya6saUNc9JyPts6HcmuAhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZiKw4z80;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GzE9qlae;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BFB606A32C
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1BFB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZiKw4z80;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GzE9qlae
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaP1v864532
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=G7IF6LF4ttL
	y0q6HRBnEFLm/rKTr81S2WD/bRsq+aHA=; b=ZiKw4z80L3PgtefK7JV/8MsVrKK
	TeW/AKCbmJ9fd7J4cDBPOoDKm71lLNIowNxtXq88B6Y1yXQsGeBbKL3rg7V3CG45
	o+M/C/P/+Z2s1bLY8fQW7a58dDvTz3jVqaXvYYZVSPlhAAqITyLcztBzMDI8RL3w
	Sp6tBX4Wb7lB1uV2z30d2N84iMOQ9leRXErpkyJlvvEevYk+O3getYBEN0gEB4me
	kUuqSaTjLakK/wSMaXI15gIWnksDJjSo0ZNZ2EFHA5z3sN9f6isSqNJi2pHC9YMw
	AimVxWcxt/p3oCTGtrmAtN40/0Cpn70pyUEf5NYxLDT420q0FSQmx6teyHQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykva8dw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:52 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso4131750eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148551; x=1797753351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G7IF6LF4ttLy0q6HRBnEFLm/rKTr81S2WD/bRsq+aHA=;
        b=GzE9qlae82p1l0qwog9HWdxobE0OPohgG1SHNsL3T3YhWuOmuXr+IGv3tYXfR4Onxt
         QKA/MmLgg7nTdDfK3/1zrZND3yehmtY6PEiRfYYiA1zwr8VzH3UTML4Y8a4l1bDOIIgv
         0gs63Vvrd7uU9GcgActVNQ+2oc9DLBUjWXyL6SUQssZTZQefFAgc8v2HNQwu+zSh4irb
         DhbcoVOkgs5wis3yEwcPtN1LS+ASGj7DfMPsko90l/8FYJVmiwLiqhH1ZzCZ1UAe4QGU
         cNeuZeUodq60QwXUK15/uuKEXkBQ+R1sbR83BPp0sK3PNO/AUrnRtvk6niytayxU/H4q
         3x+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148551; x=1797753351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G7IF6LF4ttLy0q6HRBnEFLm/rKTr81S2WD/bRsq+aHA=;
        b=Ryhlr811UgJXWRC23n8yXJ3t+2QBiRDeGe/DGKb2PhLU9BjVE0ccCJEupu+Xpn0PhM
         aFscbiGB4sxOC0lXeCFLgsoY76e1iLXvcyYxLKtU/HHr2RC+ILPu9pmv1/neJ9vUHKcn
         zFllOPmfrUTDi1p1dXpGQcTSvaU+dt0Ydy2D3MidTad0vX73sHe9/q8XSqQVivZoIjug
         JXnM07O6NqvDGs0ldl41UK2Ce39fMpfhKU6kwyiFxuOg1NklhjgenYJ4yfZ0/f9wTSDS
         x3ILbAlPvacVMoZ6jJn0IfinLkmTTX6AOCT+MCpwtc72VCYnci7IOvWiaUidzIkDMrQu
         aJWw==
X-Forwarded-Encrypted: i=1; AL+hErEuz4BjxVBPZRf4+RzcIMRi0xnJoOFNna8mK5AbZd8vBfZFX4jQ3FVIlijVbvP4CWnavngM1whniaSLzjk7@vger.kernel.org
X-Gm-Message-State: AB4q+uGTAFUnA1A6Qr263na+reQfj+NFFgFjJFPeqB84XfrPf4oK56Nn
	q4tASl6ovbnfjrhFIg8VEO2TbJothamxelpq56an43Q1wbYcTsn+yCbpg3uS4EN4Fqw5IiRUV5G
	pI/FEnAUpZ5/6q4ph+WV+azQ3kO1E76oOyC2BKPi4Ozy2nkIf/IwjCnHht8XCuqWY2q1O
X-Gm-Gg: AZFdTZdWVCrenbfwdCOYaeaj5fZKhMnCsk1DYY6STdRmuH0pRUbekgIHTklKt4iDy5A
	6jSjZp5VemF7O07FDmvXpyc6kpUM+ZdOWNQ8cheSHA+LZjfaMx67zZfqWiQqIQAvYopbUUyYC5U
	Eug1bCYYvRM81yTmCXiyCsVR6FC5UcLqUjiueebnD0LRhWYaFs8QIkEQo3DIH6X89RdmI+V3VWR
	SDlurMuTreXJfQQUffEarJQtY2zVt85H9viX8i4LjOFvLhNTPXYN9NfuaF7dtpLgiNsrdWSR/NS
	fQF5xaGLcBpjq+xHFJkGT2TOe0TqEFDQ1e7cinNIcphzN2iWJ9crgQYQStcXG1TRselvJveGD/u
	RyHvWTqisHGuq3uzCsVvIelDaSQQq1HGRJ8DeoQL+UV5WOk0SPR8c3qDicxIGYPXOZfFnrwvagu
	/32CXmgHEZzF/uNCe++HmmKAgMri3HyPoZ88Ed2YGAplI=
X-Received: by 2002:a05:7300:238e:b0:387:3248:15d4 with SMTP id 5a478bee46e88-389f61e2cf6mr4047207eec.4.1797148551348;
        Sat, 12 Dec 2026 23:55:51 -0800 (PST)
X-Received: by 2002:a05:7300:238e:b0:387:3248:15d4 with SMTP id 5a478bee46e88-389f61e2cf6mr4047191eec.4.1797148550899;
        Sat, 12 Dec 2026 23:55:50 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:50 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 13/14] arm64: dts: qcom: sm8750: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:40 +0800
Message-ID: <20261213075441.37369-14-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX7A00PhGlE3iT
 Sqsp0AcP0K620orL1qstaVKKm38NDCWrC7rC4NFuPDwIG7l1hDVr9mkiNvZft65Bpr6oOVtXsU1
 b7oegXy8Po3UJt+LLgHYAMmSzDVXNP0=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1e4f88 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=ceV2m8Mvgc-PLQ0lKt4A:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: Ob03loL8hVd1jueuJHgZ2eUa9FxduNlX
X-Proofpoint-GUID: Ob03loL8hVd1jueuJHgZ2eUa9FxduNlX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX12t8jdU7EXKD
 nESCQgufPISxF40YYi8UGTUf6Q/vUTXGu4hDxddAx9tijdU/ZKkr4PuEDIDv/TDdbPLRGW8PU9J
 BUZ0L2bevR5ZK1vQtTGrEkC7AvmzMWdtmnBoBh7gWunvCuYklnoVvUfvzOJ28G81b/nAUu+wfB2
 l6ELyY2u13gaZFC8Tm8U0kBnA1LH1f3HWMzUp8ztnSHnljkumOcomG3NT36RqfKk/KlA8S14WoJ
 +DpXB8Rf1pd4O4hLI1nJIPabpQvbDOUYhJ8VG8SpoQMLZPjYcY/HsutP6mZFOgRB1JIf7E8NnC/
 fj50ya4cVimcfgstS8q4ttSU383C/pojGDDorWJ6OSIHULXkOkGw7gN+LB75K4ozrZF4lPqRtRb
 XmZtXYXjUY4xdJE9C1l/5EMPum5xyFPdaAwWqDkYpQF47oaFCKCnn0vqcD7hoAZBLtkHrBfGgcR
 zQ13Paw67LV04svxY1g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: 58471055ae76 ("arm64: dts: qcom: sm8750: Add CDSP")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index ee2f4659be2f..cbcaef586ad8 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -6503,9 +6503,9 @@ compute-cb@8 {
 
 					/* note: secure cb9 in downstream */
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x196c 0x0>,
 							 <&apps_smmu 0x0c2c 0x0>,
 							 <&apps_smmu 0x0c0c 0x40>,
@@ -6513,9 +6513,9 @@ compute-cb@12 {
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x196d 0x0>,
 							 <&apps_smmu 0x0c0d 0x20>,
 							 <&apps_smmu 0x0c2e 0x0>,
@@ -6524,9 +6524,9 @@ compute-cb@13 {
 						dma-coherent;
 					};
 
-					compute-cb@14 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <14>;
+						reg = <0xe>;
 						iommus = <&apps_smmu 0x196e 0x0>,
 							 <&apps_smmu 0x0c0e 0x40>,
 							 <&apps_smmu 0x19ce 0x0>;
-- 
2.43.0

