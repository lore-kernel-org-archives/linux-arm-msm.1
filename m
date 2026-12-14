Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260009;
	b=Dq2w2hxLM6OJi9PUUuNa0ReToNIwVW6slgN2Fv9IoSSKdgW8uo7NbZKGCwsFlG2Cy4qX
	 WSr9q6kJGdFocx3Uj0pHxbGSeCQ5WJyIGxNdVreYyQxfImev4XNxYGY81fPyU6fmOxF8q
	 bklG1kTfzvNody64M6akk8bjaVqDxmaC4ULGTV3NRt/fAUx5aGmYv7usJB51c3shpUBQl
	 n0Tnw1gqF9Qnb5eI7kRTo0WHJIguBOQpfq79SzyW1rHybBFjx5oEYf72gJKTb6xIkIB/u
	 +OEl5pz3f705LxzIuFrK4E7Hk52Qd4fBNewXTTgn2yUynMKWrEilU2SMtZb+QFeUKBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260009;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j0KdSCjlwPfDu6biGRu+U72xWKGZOmVopv6V6zMXQpw=;
	b=dyse8tOG1uN0AduJqTxkQt0VmCPlAwSadwYffepnIpY8Rtbz8PlRB+xHTtROtOW/9z0u
	 AB0ZFINxNJc/IuWajvdHLIpzWDV2XcMfBZW+bT9UKzmrfumPabvGKVFzXH9vPbCD8lTP+
	 ro2aSv5PL+tYuYE5qa3YNTiho678RR7tPyh9M2STPm/kN1f2MXjnbB3oE+pCpawkaU/DX
	 IBO6HHE9zUg8ub9kCMvaIqEFCdRB3Xa73WAm7cZ4nSe3mxWodupF9ZbB5mlqvlpF5r9l5
	 5ISfJw+3Rf1+vjqqD8DZ2DmTELtTZQd+6RpG3av8qe2d5rSoARTfGduSLa02TVonzRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYvcmHEa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CV9Gjdo6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE5D606A330
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE5D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYvcmHEa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CV9Gjdo6
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjvuK962917
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:53:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=j0KdSCjlwPfDu6biGRu+U7
	2xWKGZOmVopv6V6zMXQpw=; b=ZYvcmHEaRv8s0NN0xDCH1Gvd0F0dSORxta7Nqf
	79CGySgBMTdf5Ef7HvGDS2BP/E6r7teydVRGsigCGLxhBYF4L2cSOUj6KnsjGwUr
	LtFX0ltp7E2uaKeIlle5wlujlN4nULbh18WvlCXn3UKW6vVesNxCmX59PxqELXb9
	HP5bqZ6CIBtXwEVy6GbwTDI9CrP6S3sspOoV5PYqXGxFrzQnZVOJlqdyOEi73bo5
	ktgOHPSHJE8+9G+8k5XK5/OekjjrJHrq9+F5hmuuKaM2pOKU0p83lSZHZW81NgRd
	Gd0FnHY0XJZqBEjHNHbZYURuO3EspUjekEkCoCBasFxMonVQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjq58-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:53:27 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso2757223a91.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260006; x=1797864806; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j0KdSCjlwPfDu6biGRu+U72xWKGZOmVopv6V6zMXQpw=;
        b=CV9Gjdo6bDOBMLedR16dtCDEV5UdX3JI0Xw+2YigsHKgTEM2jImNS97W/zujo4zHPB
         AwvYCbrHp2VOmaDxw/0DJjFqfRlHUh1qft+IMZGhNT26/BXrbokqLdaUTyzxMbpj7Sga
         cRHPPBv39XkHopMaXlDGumIysut8QJnGCw11CF+lnoPB2sVLMIjjS4H4jd0vM3OroTHi
         15rMMthwG5iG63VMxPpL9fkM59YlPlT9PGNqTGrlnp305nlcvoLL0TVKLB7NNvae+bDi
         nsQjPc7ES1gpZnJhVLXSY35g+dQTLuZowNLAoJS8Jm2b1Lf8qP0IlbDEPMEs6eAko8jb
         hJeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260006; x=1797864806;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j0KdSCjlwPfDu6biGRu+U72xWKGZOmVopv6V6zMXQpw=;
        b=trzyibepzsDg6kBp/c2CoRNgSFqdOCZqHupU+RzvLSpqXu+9Bc7iHcu6T7mViqZYzX
         JNIdpZJAPI0hUIHirHxQ5fzrhvUwH1Lo/jHjxFmkyChxxcqYgCREPBatxo+E/qmBcWis
         h32oed/e/S0o7ZVdW6Kx9iphqqaZu3rm67Ur0sKPm5/iw0QpCtNkMamLArQpRGkR22Vo
         +LEaXaGx7oJ59BlPSfWMUERXyCtwQU4vUmgXp/i1eX+2/5kCn99hhEiwpe308Jv8g6O9
         iFMlxN6ddeWZO38/uikgKCNx0okGGnXhpHexQIqmUTPt18Z9SXHPwpZNW4/x8KmwtAUz
         mlew==
X-Forwarded-Encrypted: i=1; AL+hErGeHPHAxRl7Hv95jw51Stjx39gWvYzzWJ+DdttVftzUGF+uJr7uDCUylw960Hz6t/PDXPLX+JR85SSUIRYE@vger.kernel.org
X-Gm-Message-State: AB4q+uEMXlNdC/KvPCrczR7r+ngDIoINUXUBO52amtKmqtT6r+5+DAIG
	O068JXSuWwwhLhz3Yiyjz2Z8rWhfKruDpv5nynJSrv+x8yp9aoA7UUGFG+mxw9oGP6+jzcLXShP
	s02G8W6OSsU8AleP4OUIpQu9JnjPcnKUIiJ/8e1rUothaQtdx96/I2hzy7togUigiE+rw
X-Gm-Gg: AZFdTZf4cJkorC3LqRdCWGuKXwW7Uh11W1ULn3sArPjXPiShX+MCPsqslD7jy+R9GUY
	4+V3JYLZ0xFPD275mE594PogQq3bRDdIF22s0zuUYMFzfTyYp9zj2HmRRyBfv4oDGRzEL2Uw2dz
	BkBaMiYTSSZTJ+DspuyeiwBXlapoeMU0Kk1kTwJdnTK89jvfns9hn+/DWGcNJ5vxIgI7u7jqlTL
	CJXk5JbjsSIv99lnJhBTZJWGPeEZ8UUDAzcT30SKMr6GvK+Gxar6Gk9NuVclTeSVit5BHymSAXO
	DCCU9oUyCzKVIK95veaHayKy4y+PlHyzO5MsZe+lOkSdZm3mlFT4yiOy3P5qUI/q6Ac511xvnby
	4zstnjFlt5hY+6Kf80JVeaR9rTtqKX23+zYIB8W68PPIesK1eKqd6Hybqvrclg4c9gzsPtsr7Mj
	+ZfAk=
X-Received: by 2002:a17:90b:54d0:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b8e07529b4mr5991836a91.63.1797260006224;
        Mon, 14 Dec 2026 06:53:26 -0800 (PST)
X-Received: by 2002:a17:90b:54d0:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b8e07529b4mr5991779a91.63.1797260005585;
        Mon, 14 Dec 2026 06:53:25 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:25 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: [PATCH net-next v5 00/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
Date: Mon, 14 Dec 2026 20:23:07 +0530
Message-Id: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIANMCIGsC/3XN0QqCMBQG4FeRXTc5m5u6rnqPiJh6zFHO2kwM8
 d1bEhFYNwd+/nO+MxGPzqAn22giDgfjTWdDkJuIlI22J6SmCplw4CkoSKhvzNnpI/YNOos91Zg
 ViBJzEEjC1dVhbcZF3JPXgsWxJ4fQNMb3nXssrwa29G9VrNSBUaBaQpZKpVJI5K7zPr7d9aXs2
 jYOYyEH/s3ka4YHpigwSXJVQSr5H0Z8GMZYtmZEYErBFHCUNa/1D2ae5yfap8qATQEAAA==
X-Change-ID: 20260903-shikra_ethernet-ae7bee5e804e
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=7916;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=kh+2TK6E2XIfL+kU/Nyyn/NeW2ASVIh9TE+t8/s7o1k=;
 b=xr6ze7TlTDKMjviWaztd7+uXdwEKNSjvOtUum42vAcH2BnqjG/k97Rtjfp7Tcu9cENgR3xj+U
 8vJX8/H4/ooCSjNJ0vAqPJvGc5NI4FeqxYZB2MEw9B8ZbKitglvpIl1
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXyo2f1uNNUmtN
 hibV0wnzyn/wJGd1eEOhcVIMMtFkd84II1TcnKdIwH8fppGVNWvOrQqqJpBqgSyZ1o8xhApiqGa
 /8RlAHvY2tOrksplgK3ei8LRbjJsKig=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX5KaDFmi9eoyg
 bqimM0h/Ggbo29fTf0Qjoj/cvjwVw22D0TAqz5Ald/Hy6Sa8adyD9ZXD32stkKSApJZKi0eC1S8
 2b/O5KVRgw7D1Vxvu81wLUmkbHxTGo5Og82nt5ftFQILc4NOgeo12aI8En/ITNKruZk5lgxxw42
 kOOmhxG/22NV/QNlo46onrS9AeLbQ6sZPtp0Keb5uty47YIp54lyEmYMJ4fCjkrDEEHybYhm6Sv
 opxR9DrGBKjcYHyCcqxpIZkXOtJPVM5cp8wRLxoub9QNe3g2BstYDYdJcmK2UMIoIhwYMlV5clm
 IZNdFc1FO3N/tbCtS8kZvL0+OvklKbcsiYC+8hidU5qJt8XEtzUbTlzsyjFLgPYl3Q51lX7b9Jf
 r19Kso55ssDOt6glZpsulydZk6Ip0SZ0lWW9Z+m1sd7s8dz0u3dC76F3f6K6tvAopOhuZc7XnOh
 PZCccHtBvAFrKNqq1OA==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b2002e7 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=ee_2aqc6AAAA:8 a=EUspDBNiAAAA:8 a=kesbREgcq9udjDExbegA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-ORIG-GUID: _ZAmaVe-NP9YlwiSZrnMfCHc0OVGYWg7
X-Proofpoint-GUID: _ZAmaVe-NP9YlwiSZrnMfCHc0OVGYWg7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

This series incorporates feedback from the RFC and adds the dt-bindings
and driver changes required to enable Gigabit Ethernet support on the
Qualcomm Shikra SoC. DTS changes will be sent out separately.

The series has grown from the RFC and can be broadly divided into three
areas: PHY power supply management, proper support for RGMII ID mode in
the Qualcomm ETHQOS driver, and Shikra specific clock dependencies
required for NOC access.

1. Shikra EVK boards use a GPIO-gated regulator for the DP83867 PHY
power supply. Patches 1 and 2 add supply management to the DP83867
driver so the PHY driver holds the regulator vote at probe. These
changes are largely inspired by similar work done for the QCA8081 PHY:
https://lore.kernel.org/netdev/20261015143849.483339-1-elder@riscstar.com/

2. The generic RGMII fixes from the RFC remain. As suggested, the new
flow to use phy managed delays is protected by a platform specific
boolean to ensure that it affects only tested hardware. Legacy boards
will remain unaffected. Some other optimizations are carried forward
(initial link clock to SPEED_10, common structure for custom
dwmac4_addrs).

3. NOC clock voting (patch 8) now uses dev_pm_opp_set_opp() so the
required VDD_CX performance state can be propagated through the clock
controller. The Shikra binding (patch 3) is updated accordingly: an
if/else block constrains Shikra to exactly six clocks and requires
operating-points-v2 and power-domains.

Testing:
The following boards were tested with the PHY-managed RGMII ID
sequence in earlier revisions:
  - Shikra CQ/IQ variants (with the TI DP83867 PHY)
  - QCS615 Ride (with the Micrel KSZ9031 PHY)
  - Talos EVK (again with the Micrel KSZ9031 PHY)
  - Talos Lyra EVK (TI DP83867 PHY, this board also has a GPIO-gated
    regulator for the PHY power supply)

Changes in v5:
 - Collect Rob and Lorenzo's Reviewed-by tags.
 - In the dp83867 driver change, clarify PHY discovery and
   supply-enable delay in the commit message -- Sashiko.
 - Simplify the Shikra clock-name constraints and retain the four-clock
   limits for existing compatibles -- Rob.
 - Clarify Shikra's RGMII-only hardware support and explain that the
   EMAC RCG clocks gate DMA NOC access outside interconnect-provider
   control -- Rob, Sashiko.
 - Guard the reduced 100M/10M clock rates with phy_managed_delays to
   preserve the existing clock requests on legacy platforms -- Sashiko.
 - Add a probe warning for other RGMII modes on flagged platforms and
   clarify the bypassed delay fields -- Sashiko.
 - Pass the requested frequency into qcom_ethqos_set_opp() -- Lorenzo.
 - Describe the OPP sequence in detail and clarify the implemented
   RGMII_ID support and QCS615 POR omission -- Sashiko.
 - Link to v4: https://lore.kernel.org/netdev/20261117-shikra_ethernet-v4-0-c41902e5f2fa@oss.qualcomm.com/

Changes in v4:
 - Re-added the bindings patch for DP83867 PHY regulators which was
   accidentally dropped in v3.
 - Skip dp83867_power_on() if CONFIG_REGULATOR is disabled to avoid
   unintentional delay due to its code stub: Sashiko.
 - Moved operating-points description to the top-level of ethqos
   bindings: Krzysztof.
 - Added power-domains as a required property for Shikra due to its OPP
   dependency: Sashiko.
 - Protect the phy-managed delay sequence with a platform specific
   boolean to avoid impact on legacy hardware: Andrew.
 - Dropped "net: stmmac: qcom-ethqos: warn about legacy RGMII PHY modes"
   since only Shikra and QCS615 are going to use the RGMII-ID mode.
 - Added additional details to some commit messages to clarify Sashiko
   queries.
 - Since QCS615/Talos was also tested, a new patch adds its platform
   descriptor with phy_managed_delays set to true.
 - Link to v3: https://lore.kernel.org/netdev/20261017-shikra_ethernet-v3-0-26a8beb44b8f@oss.qualcomm.com/

Changes in v3:
 - Remove #ifdef CONFIG_OF from the dp83867_power_on() function. This is
   a result of the recent discussion regarding similar handling in the
   qca808x driver:
   https://lore.kernel.org/netdev/atCSWZQAyqvz62_K@aspen.lan/
 - Clean up the -ENODEV handling in dp83867_power_on() and use a boolean
   to identify if supplies are provided -- Lorenzo.
 - Patch 7's commit message now says set_clk_tx_rate instead of
   fix_mac_speed -- Sashiko.
 - Add a new patch to abstract away the common dwma4_addrs for different
   versions of ethqos rather than duplicating them -- Lorenzo.
 - Use OPP table to set both the required clock rates and power state,
   update ethqos bindings accordingly to specify how the clock rates are
   described in DTS -- Konrad, Lorenzo.
 - Link to v2: https://lore.kernel.org/r/20260908-shikra_ethernet-v2-0-bbe3389d0652@oss.qualcomm.com

Changes in v2:
  - Collected Maxime's Reviewed-by tags.
  - Updated Patch 9's commit message to explain the double enable vote
    on the "stmmaceth" clock. Open to discussion on how best to handle
    this.
  - Wrapped regulator vote for dp83867 inside an #ifdef CONFIG_OF check
    to avoid adding an unnecessary 200 ms delay on systems where
    devm_regulator_get_enable_optional() would return 0. The change now
    mirrors the QCA8081 patch -- Sashiko.
  - Fixed ethqos_set_clk_tx_rate() to double the rate for all PHY modes
    other than RGMII-ID -- Sashiko.
  - Moved warning about the use of non RGMII-ID mode to probe instead
    of fix_mac_speed to avoid spamming during each link up event --
    Sashiko.
  - Fixed error unwind drops OPP before stopping link_clk -- Sashiko.
  - Fixed OPP vote set in probe not cleaned up on error -- Sashiko.
  - Link to v1: https://lore.kernel.org/netdev/20260904-shikra_ethernet-v1-0-a50765996035@oss.qualcomm.com/#t

Changes since RFC:
  - Two new patches add supply management for the DP83867, replacing
    the gpio-hog approach for PHY power -- Konrad, Andrew.
  - Use dev_pm_opp_set_rate() for the NOC AXI clock and require
    operating-points-v2 for Shikra -- Konrad.
  - Warn on legacy "rgmii"/"rgmii-txid" to encourage DTB migration --
    Andrew, Maxime.
  - Updated binding document for qcom,ethqos and snps,dwmac.
  - Drop the duplicate "axi" clock from Shikra's DT; use "axi-noc" and
    "pcie-tile-axi-noc" as the only additional clock-names.
  - Initialise RGMII link clock at SPEED_10 rather than SPEED_1000 on
    probe.
  - Link to RFC: https://lore.kernel.org/netdev/20260612-shikra_ethernet-v1-0-f0f4a1d19929@oss.qualcomm.com/

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Mohd Ayaan Anwar (10):
      dt-bindings: net: ti,dp83867: add supply properties
      net: phy: dp83867: add regulator supply management
      dt-bindings: net: qcom,ethqos: add qcom,shikra-ethqos compatible
      net: stmmac: qcom-ethqos: convert ethqos_rgmii_macro_init() to void
      net: stmmac: qcom-ethqos: add DLL-bypass for PHY-managed RGMII delays
      net: stmmac: qcom-ethqos: set initial RGMII link clock to lowest speed
      net: stmmac: qcom-ethqos: share common GMAC4 address table
      net: stmmac: qcom-ethqos: add per-platform NOC clock voting
      net: stmmac: qcom-ethqos: add Shikra EMAC support
      net: stmmac: qcom-ethqos: add QCS615 EMAC support

 .../devicetree/bindings/net/qcom,ethqos.yaml       |  44 ++-
 .../devicetree/bindings/net/snps,dwmac.yaml        |   2 +
 .../devicetree/bindings/net/ti,dp83867.yaml        |  14 +
 drivers/net/ethernet/stmicro/stmmac/Kconfig        |   1 +
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 294 ++++++++++++++++-----
 drivers/net/phy/dp83867.c                          |  35 +++
 6 files changed, 325 insertions(+), 65 deletions(-)
---
base-commit: a53bed0517b24acc34c90244e81c675f9afa6056
change-id: 20260903-shikra_ethernet-ae7bee5e804e

Best regards,
--  
Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

