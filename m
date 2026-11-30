Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048380;
	b=FOMlC8Hr6ZXajqE5Yb/N3GyhLw6XxaCtBze5ZU3cBpiytb7nyUsz6F2U8Xx6xEhCGQKH
	 0nMDNnKZ+Nd6Exk9WjDyuzPqaP6r1takM+4t21W7wP9Br93/omtFZjmfxP4ulNvqLsZ72
	 asE8U0ucebWCMh5FaSVHGe8FtUiSiV3xaZgIuFdUsdXrvPLeUUjMREHz0bxwEGM0GzeaS
	 JWe9sTMhIY6X7d/k7uScXi+oKRZzgg+RQH0vquiW3trV3xrqsBn7Ycxz0923zOOrHydKM
	 Kr8xYpYb6h7GU/2WFWw4q/h7c19aIKRB2CT8hpQuQRVO//7Ak+T2iIcvkivQvWEs3Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H07Y5W0ejgBtS+/a87E9eXQyO7l4F6rCtOYRmoNnfkc=;
	b=oY9iJfw/5gYehJDUyJUXP4YspyUlcYCxLwO7UTiD+v43GG4GfOMQ+79nFtENGGRKK4S9
	 bDSEEUv2PMCcQnScDpi9dlbUwpsiTnIpzM4nFhd/PocpHUOHZ8B2zETOl2reyHwnjP9Uq
	 Z9+aThe/Ck0bKcG+SDFrHcCNlMWtflYgfGA/T+1YGy1KHaHC0hSi0unJObykk9y0n+L1M
	 FMAVQCu4OOcl/nCfvQwEKeGJKHz2IIchTsUa76cbswLJIPMOJOjBsvuVXHzUvkRnTTV6g
	 07bogwtJHPZ7tVaMWmUr3nGpsVYkFM7GRqoJkItBSKzVdxPrXxNA+/WN2B4+XKx0JGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d2CgJbJU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ItzaCNyI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB61606A337
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 14:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABB61606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d2CgJbJU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ItzaCNyI
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8aEe1058117
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 14:19:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=H07Y5W0ejgBtS+/a87E9eX
	QyO7l4F6rCtOYRmoNnfkc=; b=d2CgJbJUylPkUXomlJD/DKMLavl5+HAv+9sLnE
	LDm++YHKwQ8/27BTsbPvVnFYqizD80tPbZRhkCBlSXVWT61s0KGd5Kuk2d2cpLrA
	kR0bIxV7FLbECZs9gT1+l+wFGCfe+4l0BhXFZHcIxg5GhgQoGnPE0UCBSHBPb5E3
	VTsq7mNcT8nLxrhVwJGITnY8XxKomq5AFKvnhn2QF7JLO+xYrmrLCmfgYxM0s4in
	FOPpf0wz8J0iF1htWKynHXoBqHOfCnNqduWXGfPK+ZFKRXb0/FLpG8szbSKRJI93
	CRnULyhXrRwOzjnXCUxJT3RRO9CiEVNwRBy9BnKcmUuSvX5w==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrhn9b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 14:19:38 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3854627c1c8so13656445eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796048378; x=1796653178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H07Y5W0ejgBtS+/a87E9eXQyO7l4F6rCtOYRmoNnfkc=;
        b=ItzaCNyIs4MAl3IniYXGJ9N9FkhallmcAnLRhcHkZBonajKTsKOPPe6UZ5k544Ob0L
         QDQzbpojiYAdx6d5qVE7XEPekKpGKlZtPpckyTY8l2VO+EpIj++O6j93JG3VsD1cBMRQ
         InTNnjFNxcKj6iOLnC/CJiEmDq0CHpexicwTTRFcCKEvgIJmkXtrmFaddR3eY1+VzVzZ
         UOrHUW6e7k8NMCgONrVsWEYgt7YXgw8T+QM+zNIRuaLQYXb0oB812Kw1s5U5BPCurb/y
         +RQJe656Hyvb3K3hH7wSrfj6oMTS+wBkMBpACQVIEh1fHxhn5wMCTx8ouJecEqDZqbwF
         C6cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048378; x=1796653178;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H07Y5W0ejgBtS+/a87E9eXQyO7l4F6rCtOYRmoNnfkc=;
        b=gqCfThYPd8KaTVKOYj+i7t+UU3rMk6xNJJnm97/TD+I1gXM9hYt4NTBc8GwYmOhHxg
         k8CmvZ3gKNbDw4Jfdx/YC7hC2ENydgwne2H9hDTfDYAlXkBed1dZSLJnUEr+XW/kag7v
         vDiJ1A49dk/hoYSy6XCPoRAx8aPWQx+I9V470G2TL86OFXXOs6gGO1K/rH9+hd5rKuPX
         6YZynyLEm9C0esBkUHUFt12nZ96QLjhA4CpQTpd6tk4GspT+XMzigH3V8qZmPski+MQS
         m9NkX7Pr0OgdSot1ZLkZdCBttA5dqVenOMh/4e0DvzCYISUnQLr5xU5Wa4i0DTaZ8Wjp
         EYhQ==
X-Forwarded-Encrypted: i=1; AL+hErE5GFKYAfWpAFJvTOdu87YzSn7yFrsjP7RrxrRPtQy6enHHIvqIrLoHlyxL7kIRmL1ZmGsSkJ041G3wMCca@vger.kernel.org
X-Gm-Message-State: APuU4Z/Hhd/YhzOH4WPaGP23Easl4v2aQ7IsQ9CR+q046gDjn8pf8pkq
	kFiJPFzzYgDrflWOZ3CoiK5ULUjlabLajcda6A6MM58QJstUmMHYcMbEfrqcZpSgz2N48KAiB1B
	4ewnK211hfFY/jJeZ6WaayUUyR3/mCTeIoCksBYTDIBXjo1KSHq22nz0rWkWmDHtv2yF8
X-Gm-Gg: AZFdTZe75OzQxus+DG1EOAkbFAskCPt1kHDoTmg2FkbUbJynHsU05YL4dYAjzVDhdqr
	76AXiiFCRQDCzTaGcjccKVU1XZxlY6n7Hb6LlvyxgVXvU6pWv61XWOkoQP0hcRHV34fCmR7iWvm
	6EEpjwiCbHyediHhKZQt9oqdaI9pP5BIRi9yEUrSW+p5Ol4iPqhL96VsnEOyV4qPOdXd35XLq65
	7JnpZ8WMGRH8oq/li1RcUUn/snZDlKfTnVkN9+WfT1XBXdaBxpmA1TmEctEOScSJTmWxE12Tir8
	W+NuIqP4O1D4irTsYOv4g3Bp7WUNW+7VbHAmmmuT2bY3ZggF8LgzUU9Cd1ugbi9tcmylUsQjwiH
	OveCTJUVhTUS8mAe5ed9nUVD/KvhLlzao2SyHplit/2I1RPx58uDLcBzaPQvh2p1AuAY8mVdv5Z
	BrChVI3273SeYWhyNjXqJe+zenygiztDOl
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-3856fd57eb1mr33901399eec.22.1796048378032;
        Mon, 30 Nov 2026 06:19:38 -0800 (PST)
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-3856fd57eb1mr33901376eec.22.1796048377523;
        Mon, 30 Nov 2026 06:19:37 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm100235157eec.23.2026.11.30.06.19.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:37 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v4 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Date: Mon, 30 Nov 2026 22:19:14 +0800
Message-ID: <20261130141919.105669-1-shengchao.guo@oss.qualcomm.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NiBTYWx0ZWRfX37kyutAL6AEg
 ETrupqFGUy0tu7NCNRw0zNz+1aUvadJq7XEAIwRykrcQ5hmrMmKnfDcX5DDsOn35NFTx0/7vtBq
 cQqQYGx7nS3lgpA5hVzggYM1ra4SeoF7xZ50nSrW2t5RYEM2O6cszKOgiGx9gN/UXq3KEOIa+ez
 rcysXqwIxYVQjOQeAPM9JT5s4NLY2say5s62BSnEVRVqwErH/c4Eo+tlbBYzI4BshfvjSCeHjKG
 IwKCLhw8SZGQiilmbFfA4UHfNIIXjKwgKRRPHaLYvOalwMfbKytY0UOhx+qEQcSAqpPvXnS98lw
 jOFlIW4aEs/nRq6scTU6Ojj+5ZPA9eIacKMbcLOQbMOqtCFezX956Be322YDyzY7v6H84jA3CvU
 1Sh/oVoIHRAhqEcX0iwzWt0gfqPyF8d3mooLnJV7S2hQeVaJRAd/PEFTFuggWTK6ZclWs4oAtuS
 lxT5WN1asOTo+WqWKTQ==
X-Proofpoint-ORIG-GUID: 81mfG3_O8jlQcVwCQNQo_7tf8vuHcoWp
X-Proofpoint-GUID: 81mfG3_O8jlQcVwCQNQo_7tf8vuHcoWp
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d85fa cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=fbWrLbZvLUc08MCw8dcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NiBTYWx0ZWRfXztLSlGAyxo7W
 Ntft4MPmtGPekmECC2kcpfAvJ/JhlghAVHX0I+mjw1vr4IUQDrg8uawYbdSSOx2VvRccueu3SzA
 hj97FkKHsVI96HqbbQQUr6gDifX8APE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300056

This series adds the CoreSight trace topology for the Qualcomm Nord SoC.

Dependencies:
- [PATCH 0/4] Fix the TraceNoC probe issue on QCOM platform
  https://lore.kernel.org/all/20261118-fix-tracenoc-probe-v1-0-0298dc5f05ac@oss.qualcomm.com/

Changes for v4:
- Rebase on next-20261127
- Add arm,primecell-periphid property for tnoc and use arm,primecell
  as fallback (new dependency adaptation)
- Drop cti_aoss device due to it has issue to powerup on secure device
- Link to v3: https://lore.kernel.org/all/20261111041956.3639092-1-shengchao.guo@oss.qualcomm.com/

Changes for v3:
- Rebase on next-20261110
- Drop RFC tag as dependencies are cleared
- Link to v2: https://lore.kernel.org/all/20261028075044.431228-1-shengchao.guo@oss.qualcomm.com/

Changes for v2:
- Tag the series with RFC due to dependencies
- Fixed the ddr2 TPDM labels: tpdm_ddr3_llcc_2/3 → tpdm_ddr2_llcc_2/3
- Renamed tpdm-nsp0-cdsp-llm-2 → tpdm-nsp0-cdsp-llm2 so it matches the nsp1–3 nodes
- Link to v1: https://lore.kernel.org/all/20260922100850.527109-1-shengchao.guo@oss.qualcomm.com/

Jie Gan (2):
  dt-bindings: arm: qcom,coresight-ctcu: add Nord
  arm64: dts: qcom: nord: add CoreSight debug nodes

 .../bindings/arm/qcom,coresight-ctcu.yaml     |    1 +
 arch/arm64/boot/dts/qcom/nord.dtsi            | 3081 +++++++++++++++++
 2 files changed, 3082 insertions(+)

-- 
2.43.0

