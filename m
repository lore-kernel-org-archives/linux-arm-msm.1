Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826901;
	b=AdXwbF5dS5U6eLIsWhCVj3QBNyPG3kS5P3wuuqfJgCQm2H/pfP0QwFa3FhT36J77l9+t
	 AFRH/1b9KY0Li7EGj2PdLCSDdAkEU3+Pp6msSTsctFT6likjuxbeDX1Esrc35CvXjH1in
	 ogU/UXQCh4Hz9+uN/RVjdWxc0eKW/M3Ru/tx5UcWPX2FvjOE1CyOH7TFmtD5i1ueh9kYm
	 62nAjAxNMAosxZXLr9XMcBjIBeg7Yn1Of++8P2nr/CZhUyiKbWa3CWgwkW3T3qHVPnBP6
	 pDsweJ88RyX9NjQYICez5PmcFqpU+8vk9Jq9qwSSaap0pgCFvnIbiBnry+md/1Kd//w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=inVda074iIKFDkDkD5mZ95avAyalIsgYPU7dyxpFeVw=;
	b=dhuLYmjD/O0E6W8w+9Mc9N9pjLRX7v0nGf6BYpWNw16k5prS2grrEN7ybd2522PSjJoB
	 9+L+xjMy2eA9qIi0dZWHPtb+hy1DUG/UCw9yw14tpdnUYP70qhjdvtvtYbteQbSsW5+Ix
	 QHy6XVqG/dJ0dgzTW4EC+IhQQQfdIVhYrKg7cdio0KVnlNPaztrJ/1V1NQcTRQwsiSA96
	 LTIWYHwzX1OPIJ89IZGMutZYjxyitJ1F/sTY8Wuj0ULuTHfaV2r35I2V6wPTrn1TKkX9n
	 i19irwZSqdUlReYR/ChKxCgMvRBwMdY1LkFJffKA9pvhmqLhDP9NaQvodHmIi8e3whQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VkIm0C1x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KuKJqk+1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61155606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61155606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VkIm0C1x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KuKJqk+1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0vBYh477589
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:21:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=inVda074iIKFDkDkD5mZ95avAyalIsgYPU7
	dyxpFeVw=; b=VkIm0C1xWMSRUwE+qfpKJHD8TJooW4+H8aXS6gVpe4GUNeqKOa0
	7/Kp4dgKu5PJf9YDfTtmklmk6hnZX+GzUArZGsBPkcGrAUbqpNudjEmfcWgNoFEZ
	KbfPgMbLQko/FEflxe7TPzws0aDtV8+HHFFVf1P00EdiCchjieM0SRIozz30tN8J
	RpbjQ36WeOOt4d1jeDQ3dqohe+swComyiT0Ntm0pcylWIIPui5BrUFwMIyPSO7I5
	wx1d8nJQ8HK+zYF/nh5G9EsMU/ivaRpLoj5tPQ/acfMOmYZY672LAHcZM5GdPJo0
	Rmxlz15vkoHq/8xlpIAj7ikOVnI7XN4tMvg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8mgr2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:21:40 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aae88a7b5so4060521eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 20:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797826899; x=1798431699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=inVda074iIKFDkDkD5mZ95avAyalIsgYPU7dyxpFeVw=;
        b=KuKJqk+1kxkSHORxOjfVZILMvAneinXLmJQQHUbHKPlj4BKbObfTkLF2rQ9MbSPk1c
         NyY0pg1tpLQtDqw40uMVPPKCRCdmdhbyb6ZLdufRikmgUDYKKiGGBEoaYBvVMEgdjp0Q
         Mm/3xX3SE6d0eO2E2JwcE/slV9CPdz4aCvJOAk9+WWFFPOX6Ajys3gEBgF3DuBAm4qCh
         0c+YS7XwMgTUYb860d5juepPykaWA53wdfZAFClozr1W6/KjM95cn6Tssx/Fx3B35Zx1
         Ek1vqLOaTUHsLx2DSfn4eaTlwwSV/GeQMgtJnLhUwa68xVmRZjP2xtStmiKYFUx24n3+
         mkdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826899; x=1798431699;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=inVda074iIKFDkDkD5mZ95avAyalIsgYPU7dyxpFeVw=;
        b=vCyO9cYQMqnVvFH4DXdnTUdnHkIRNkL9KaRjWCfbpA2hCyL7521rigm/jywvM3+6/c
         vP29pI8EwwqvreyMPL07oy1hzfS5SB5IMD5Dm7yek5AKgjpoUdkjwdLBZamqwkxeA7SG
         2M/ODIBl3xdlfYwDUbmuFP9uIxWL2d8bQ3skRXIm09DR5kGq2B2Xo0Jl64AwAxmn5BWj
         raox0+PcZep668LAhMMfDOT8K3Ac4byad6oQeLRzudhqaJUeSoOmtPqUHvafte7rpYm1
         dDVVxjSqWKpD4XYdsJwt3oL7T3DL331s5OnW9l1BW72CYcWCYdIzZNBebCaERu39U+Qy
         WDng==
X-Forwarded-Encrypted: i=1; AL+hErFMZqX7c5RZayUCppimNGThpQW863WPWVOwjLDyUudk5/UzwAORf7jxGZck+47dOj/d/l7lmgUW9i/SHu9t@vger.kernel.org
X-Gm-Message-State: AB4q+uHpOf8ggT0vH+2klYfrFFKuIpIjdDCs/GCkzZSRCV0oGAHrO63w
	msrgzf4+SjxHezAItpCd6b3x3sHbWtE08ahHaAci5eQDv+b/KBosLhndOOvdxQaSgEP892hDC/h
	iwpl5ZixK3Ih5qux2GFDzVApSFUSKzh+dIFry34JGXioltbpcqsp1cXspAUZlCpCTD2AE
X-Gm-Gg: AZFdTZcNH+IgDxVV2veHok1dXR85mekEkqze7r0klh/UJ5dPpY2n/Rxg6LajM1NJL4L
	MrQlI1Bi2SHAqWgJz2Sy/PC4s8GSoWQfZ8jy7//hWReuf9gkIs4m8x5IeRNE+lJfTCzRN7ms90K
	kD+4+EzEfTThIxSAGQqYzNZcrB8KqtbI3bmpBYEXh1bzs00HpCWJte6JK4cEUYpbaz8TVEYjQpI
	/yi4XFLqFTdP1t8qyWm5NoIPJofez1M3In8JwWYa+iOIRgZDzOdq+AEGyJ3Pu7vrx8QiuqeSy4S
	ALrJ11DX6C2h7+r6/LM9fzitb8bxVU7pTo1BNEcuYiaVDdXWzaV+zgrvgTwG5fPDAFMwNmC7sGu
	yKRVsQW/LtnZ3LWPUWoDJdbZQENNrHewYqKYloMiiup7sbPpAl/NkV293vVdB0Y0laIXQ9lAiDe
	YAL8izcDb84aJ+n09Uk8uGtHpsbmozrkDtVlvvY/bvxMQ=
X-Received: by 2002:a05:7300:7315:b0:38a:c08d:78d0 with SMTP id 5a478bee46e88-38ac08d79c4mr2933154eec.31.1797826899080;
        Sun, 20 Dec 2026 20:21:39 -0800 (PST)
X-Received: by 2002:a05:7300:7315:b0:38a:c08d:78d0 with SMTP id 5a478bee46e88-38ac08d79c4mr2933123eec.31.1797826898626;
        Sun, 20 Dec 2026 20:21:38 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm21753449eec.13.2026.12.20.20.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:21:38 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2 0/3] arm64: dts: qcom: nord: Add ADSP1/2 remoteproc
Date: Mon, 21 Dec 2026 12:21:19 +0800
Message-ID: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: glW1fyAOnJ5C2wYe3rmzf0eiGw4LCXNO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX3AQV9xNadwct
 4lYUXa4IhDa5HLaldb7GtNF8o7ZRNhK4nK/wMh08eTgwDIi0/LgD422B/esGVGS2JyVGesDZMmZ
 QluhMKDFSgG7sqhT3D7+H+71p7h0J5A=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b28a954 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Q38M8PDQnMUN1sKdf7MA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: glW1fyAOnJ5C2wYe3rmzf0eiGw4LCXNO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX5qbYsjZvFlGl
 0Hgqn6GND82L7WL+12Ri0hDiZJfJVlSdLEsYM/LBnRUf6SMp5x293PL4diZL++vsXKgiqgmDoqY
 IkvA4cXSCiomuERWQk48XNdUJ1S6JBXEgabVTiWuWoZi8L0WE+pO/KfUwQUkH+bK87VkzMH7wHh
 VSMBavwaLOk3ShfTBssyGCReJsOu5ks9i9QrpnDHPH/VCIDlsuz1tLEKPBclEaZ+2I35jy7wQch
 zP/QUSyGWEIFUv1N8oRKyAyNSk50RJbT2dhJN4Yv7T2mFSYBJsQML5xUmsndAS78hbbRd+V/nJB
 Pkc5rWVL1YN79iaz7TYGnanBdy1anJddHAyJ/TZoATElyrlbFXiM54UULQ15zvu27VmiMKRuaNm
 mTDjYtV+xzlM8GI2NRxIxUBAd11vyWzaF85QubOK42and1m8Y6ZLrzAsMOx4SuRHPF/nw9mcWCs
 wuzMIk23BdmLESDH3ug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210012

Add the remoteproc and fastrpc nodes for the Nord HPASS ADSP1/2, and
enable them on the RRD and Ride Embedded boards. ADSP1/2 depend on
resources owned by ADSP0, which the remoteproc driver handles from the
per-instance compatibles, so no extra DT property is needed.

Dependencies:
- [PATCH v2 0/8] remoteproc: qcom: Support the Nord HPASS ADSP cluster
  https://lore.kernel.org/all/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/
- [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2 labels
  https://lore.kernel.org/all/20261201090219.414376-1-shengchao.guo@oss.qualcomm.com/
- [PATCH RFC v2] arm64: dts: qcom: nord: Add DTs for "AD" SKUs
  https://lore.kernel.org/all/20261221025509.555162-1-shengchao.guo@oss.qualcomm.com/

Changes in v2:
- Use hex unit addresses and reg values for ADSP1 compute-cb nodes (Ekansh)
- Disable ADSP2 remoteproc and its SMP2P node in nord-sku-ad.dtsi, as
  ADSP2 is not available on "AD" SKUs
- Link to v1: https://lore.kernel.org/all/20261201091727.415871-1-shengchao.guo@oss.qualcomm.com/

Shawn Guo (3):
  arm64: dts: qcom: nord: Add remoteproc for ADSP1/2
  arm64: dts: qcom: nord-rrd: Enable ADSP1/2 remoteproc
  arm64: dts: qcom: nord-ride-embedded: Enable ADSP1/2 remoteproc

 arch/arm64/boot/dts/qcom/nord-embedded.dtsi   |  22 ++
 .../boot/dts/qcom/nord-ride-embedded.dts      |  14 ++
 arch/arm64/boot/dts/qcom/nord-rrd.dts         |  14 ++
 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi     |   8 +
 arch/arm64/boot/dts/qcom/nord.dtsi            | 220 ++++++++++++++++++
 5 files changed, 278 insertions(+)

-- 
2.43.0

