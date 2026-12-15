Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329797;
	b=W+7RnSIH5AtrHdJHMu3AIaQ4wqjbLtKUxz7ieUsW3c0ALgEVea9TJub4HbbUf/V2MeFp
	 2++t3B2Uphk2wvP5EVHRdtou0PttQgZMQd/FfgdeZzZg1m3usyD+gbBO6RIEq2WhWPEfy
	 ChayCfaFlmutAbLBlbsTluVlmBXoOsgOmGIZ3O2qkBy6VZFcySIbqQg1XsBoTd9zOkCO1
	 Lb10gb7o7TAkWWjHBsBuuhM6n3DJ3ztFXrpdVXj1t53XzUueuZ97p7TETmapdUwFsanaZ
	 1YjWSXsncuBs3pOqOi+xK/V+fXcLuULOZMKT5LVR8O8v62cAz3/kwXdBpH04Ih/BMgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329797;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W0xVwDOq/V9w5OPol4DJ64zUpGdYl85BTTC99v8lo2k=;
	b=DVm9MeRlOQZ4anQTOeCSm+cvdd1M+5kLystoi1YSYYPPuT18d6orE1QgXKF2wjDHyrBe
	 WChthNPVnTDcaHykPXovtM0wMCNlrkWuVTmFzE4QTlYYlgePCsilLFHhlLFzdLvXONPBk
	 SLx1GojbHIimG+nHSmnZRoGO6hv+gq2mReLJEq/BRxQMlbxcvHBMbAqSXqk4h9dwElVQK
	 9k/bcfzRt44Yto+qDgvSY8RDvwUSPOVCu18mnnvBN0i726tGCDQlPqeGDZGV9YBBhrgHY
	 vjN+9U8lVEOtyvgEVEnfYyIwdGmr4Zs4obfYePKlI8noiHvFSJYF16nV1mYR3ZCk1Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GceZfOAY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRs0ZbUh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30254606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30254606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GceZfOAY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRs0ZbUh
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U2mb2433795
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:16:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=W0xVwDOq/V9w5OPol4DJ64
	zUpGdYl85BTTC99v8lo2k=; b=GceZfOAYcqOyXV8uEDwk6wLA5M/bqCaKkA7N7J
	cJccfYP8JT4ENGbpDZCfANZ5IjXa++B7HzEl/sMPhqrjLB2qiyuvBp+vfede5Mo8
	Ob3KY9tsZkhyB08cRkaEt0in5/RwZeCHCXukNV2aQsJkMC2SgAV7Duqox+zKof2f
	AFeMQ1epr9XD0wZ0NdS8R6PkTd4BZvLjrQew3pLNzS+fTr6whVAmaHIyLKS8OjMh
	Vmi6l5TKa6/HglOw9xD/J16PAof4ujDvw1iVU3OOUtrfNMSKh3ZyTMbDdLXoY+JO
	VoUKLXGluH+qC3Nr8judMgYd6V9XCBhtX63MVBaintwwKj3A==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e0rpg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:16:36 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5fdc87860so737730c88.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329796; x=1797934596; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W0xVwDOq/V9w5OPol4DJ64zUpGdYl85BTTC99v8lo2k=;
        b=KRs0ZbUhojWluKSBwrjChJwxHpVQhp/Ql/1fEwfi1ADNhEHPZxQ2VSzgdUAgyYR/w2
         0vAT361Z/bL7xbH9cteh//ESLgSotrzhKvOpb2wCMbVaMPGCS3enX2Ya6lhDiippXM6l
         hv8MxFcKoCELuxz0y6Vqt9HGn3aeFQSAf0gB1a1cBb5FEUUrBeIowxQPKLpLKwZW/6k1
         l9uKjT0876eUPus0Egb7mBuWTyV3Ee+9zxNgfbfKAlzue4VjdLKezaTssqTW0tyUfiBc
         ExcncOlpneorx7x3UBQqNHe+0h5kGFcVwQw1OAdIHJ9WXe31Yb+iuhoPNPMhDgMR7grE
         whrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329796; x=1797934596;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W0xVwDOq/V9w5OPol4DJ64zUpGdYl85BTTC99v8lo2k=;
        b=lUiJ3G8swhaq7hvrQA6jaXd6gm2Cl4QBdMRlyJkZ0RZKB7gPek2E5yFP8wGfcn1NW6
         rHgI+TR8o/ot0LXSPRIHX0o/UNp4mqVhlcga3UWuAIebYYGT4y1HGS86kkK2aRBH/2ub
         zsUha8nHERctbdSXnRdAeyGEQmRnYzGFXWXqLqK2aBNkWkxZS8T8qyhW9WCc6H3GRGwp
         S0VnzUcdEvCdKSwh7Q/ZGRu2BoEiVIhGoL/9BSneNy6ltAaT66rdBAtdUNArdHjkOI/n
         MprbVEAn/1BrO2ZNZz2x2XMuzIWZUZ4UZpNXYFrgcgxQVyVvqfsv6OXeKS3dqwU73XXW
         B+bQ==
X-Gm-Message-State: APuU4Z/0uCE0oS+ZJvUAMKb//MaihOGgUPNr9oLNRTXR61uUwLx841Aw
	u/0A+beI8MutIPN//IuVvCWvm2tGX/XtIMYQKcaQ4XdsC5/XNDAfiKjgnL5TbjZbJO9akI1oqiP
	Oiy25RJ1BhpTQd7+gkK6USz+NAep8vWUWo+uMTcTBCPAIBbTRlY9JGFrbDABN6+UgU1KJ
X-Gm-Gg: AZFdTZf3XAala0yPl+q/uqDj5jpdiONPueXJq0AGtAYcI38hOeGNvJtJpudceVAaeD1
	WHlImTczPLSBnq1sid9yVKYwzCr7SshbkZ8R4vHWkPv1wrBeAavCurbowC/iJwrYkMd9u3tSmwJ
	YRF8BfLBjPMQL+NWcxGy3i9Mw0LXc2jdjlAv4y4/9fWxtDPJ3++GhhcT3098XxxMWEU+I3HwRt/
	8gvDF8LrwZUWeNxgSFhkDSBNtpHV7MO46e68so3J7LxfKsMuKiXZ7jl1xv9hq2R7kkogezw2a/E
	A81VN1j+KPaOI0FBisnyW8KJmc1LCbRDzdhSwjx5oHFhB3ks2W8WJ9qgCXNaZjc7hKZwNLTsHQu
	QHyArv84aegDAZti6LmB5NhjVU9MHthg+FcN1dF9tqrNg5TrEV1EBqhQFw9FYviutw4EF4WjzR7
	07CLoHnWo54wmtmdag
X-Received: by 2002:a05:701b:2312:b0:1b5:b04:139 with SMTP id a92af1059eb24-1b78384b178mr1388696c88.0.1797329795438;
        Tue, 15 Dec 2026 02:16:35 -0800 (PST)
X-Received: by 2002:a05:701b:2312:b0:1b5:b04:139 with SMTP id a92af1059eb24-1b78384b178mr1388672c88.0.1797329794822;
        Tue, 15 Dec 2026 02:16:34 -0800 (PST)
Received: from hu-luoj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm3168854c88.2.2026.12.15.02.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:16:34 -0800 (PST)
From: Luo Jie <jie.luo@oss.qualcomm.com>
Subject: [PATCH net-next v2 0/2] net: mdio: Add AHB MDIO support for
 IPQ5210 SoC
Date: Tue, 15 Dec 2026 02:15:07 -0800
Message-Id: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACsTIWsC/4VOSw6CMBS8inlrS3jlU3HlPQwhBZ5SIy20hWAId
 7fgAdxMMpnvCo6sIgfX0wqWZuWU0YHw8wmaTuonMdUGDjzmOXJENjamr9QwZhzjSnZ11bfKsKQ
 VhaBMUJJyCNnB0kMtR+8dNHmmafFQ/hQ31S9q/F67ezvlvLGf48KMR+LP2owsZiKlHOsCL5L4z
 TgXjZN8B3sfBYBy27Yv2cngnd0AAAA=
X-Change-ID: 20261211-qcom_ipq5210_ahb_mdio-3d797e57e342
To: Luo Jie <jie.luo@oss.qualcomm.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        lei.wei@oss.qualcomm.com, quic_kkumarcs@quicinc.com,
        quic_linchen@quicinc.com
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329793; l=1996;
 i=jie.luo@oss.qualcomm.com; s=20251128; h=from:subject:message-id;
 bh=puq0++jDNsAn65Si4W6rwtyPHxh6rlw7gXc+S54fk3k=;
 b=PuY9339rzWTjKkGVV5Hoo/ciJNs7LSxF98RBS2knaBWxouOi3yXqWmjcPZbGL7tsf6i5ehWwh
 xPJEaFXPiBjBATOvnSSzabDhHUI+QmZdmQ66tfVLfFVmoy+cJBP0ri8
X-Developer-Key: i=jie.luo@oss.qualcomm.com; a=ed25519;
 pk=gSsYMDakxtd6UDFYDdA9y9yjIs5Etp5GK/3DoXWPyS0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXyPSCi/T0kI6M
 W/MPOjzUodJkrZ7Z/UAqccUPuIBPVQKvqA3fZrN+IT6srvNeskAOy2UH9TBNF+tcwi08577aW+Y
 mPZiLPjoi6qjgfVVQjhfyEBY5cbYfCA=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b211384 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=tjBcdYvHYE-aS3iDw9QA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: R1tx4GeBckZGJrQO_sRgSi_Q832lJP6s
X-Proofpoint-GUID: R1tx4GeBckZGJrQO_sRgSi_Q832lJP6s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXyKUldXL/5Lyo
 n9P2UlXuT6cXN6gT5mvA2uxgIgwIy1qcYfvlCLhBB/SEbkon30uSu3/EVF33lSQJwc1fwRohIVn
 3rFCMVPx1HyeRvKEoK3uLMPGYqMeikc9DE2e1hIDkhRS1q1HUWX8wvDAxrDMn7bn1qIPA4rIJsH
 ujwBJfbnHKfde+kzWDQwoyD/BynknDTKuGvNYtQ8gc9/rbUPXejUfDRS4Icsjrez3TzbGmT9pSK
 EGx9VvfVtsc6nJwOI2yFvUrnKwg8eDeYkMxDK66v1VphbHcFNQjyJ5ti8KhjdPxJjGo7eAndHE0
 eL4rfihZBEm06QM5bzZ3WzC0Q+TVzBtsy9u24ICvhQw5vkaWXfLlTyHzvG7jg4Z8SE3EaqQZa1V
 b43HuQPfziGvr3adisvqVUwhMLr/AoSWte8DBIJaKbdHrNyyQJUGkjSyz6Eo06VbKdu40XsbXvA
 SnHymB0+UkbEOocYERA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150040

The IPQ5210 SoC integrates an Ethernet PHY whose registers are not
reached over a real MDC/MDIO bus; they are mapped into a 2MB AHB
register window. Each 16-bit register occupies one 32-bit word, and
bits [20:18] of the window offset select the MMD (MMD1, MMD3, MMD7,
MMD31 and two debug ports) while bits [17:2] carry the register
address.

This series adds a small MDIO bus driver that translates Clause 45
MMD/register accesses into offsets within that window, so the PHY can
be described as a normal child of a standard MDIO bus. The PHY address
is not part of the window, so the bus serves a single Clause 45 PHY at
address 0.

The controller takes the AHB clock and AHB reset for register access,
plus the system clock and system reset, which must be enabled and
deasserted before the window can be accessed.

The patch series is organised as follows:

1/2  dt-bindings for the IPQ5210 AHB MDIO controller
2/2  AHB MDIO bus driver for IPQ5210

Changes in v2:
- Validate the register window size (2MB) at probe and drop the
  per-access bound check.
- Check that the PHY node is at address 0, as the binding requires,
  and drop phy_addr and size from the private data.
- Link to v1: https://patch.msgid.link/20261211-qcom_ipq5210_ahb_mdio-v1-0-74e61b918ae2@oss.qualcomm.com

---
Luo Jie (2):
      dt-bindings: net: add Qualcomm IPQ5210 AHB MDIO controller
      net: mdio: Add AHB MDIO driver for IPQ5210 SoC

 .../bindings/net/qcom,ipq5210-mdio-ahb.yaml        | 102 +++++++++
 MAINTAINERS                                        |   7 +
 drivers/net/mdio/Kconfig                           |  10 +
 drivers/net/mdio/Makefile                          |   1 +
 drivers/net/mdio/mdio-ipq5210-ahb.c                | 231 +++++++++++++++++++++
 5 files changed, 351 insertions(+)
---
base-commit: 078098e3d3c79b629bcc59bec0ee7f3f260b4d93
change-id: 20261211-qcom_ipq5210_ahb_mdio-3d797e57e342

Best regards,
--  
Luo Jie <jie.luo@oss.qualcomm.com>

