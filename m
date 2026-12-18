Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587820;
	b=bwhHHhsxlBWKwwB/G+YFas1Q/CFa+11s31nQDvuK36Hc6cFbHI4I32VrHQl452dxFlEY
	 i9UZfGxX0d9iNjJg58N1vqQ9H+YIujQUpbu+JdgWMkbng7eQso6jB2nax8ri0GjsYdfxU
	 BogGio9LGRLwqanc3GZyKFnPsWfnM7PmFisJ2CXXF44UlnvAZAkbZ1OTTpnzKwsOgp+/O
	 AaTZlIfNVJ7//jlRUlUM3MU2gdOY/S34dBAsZjfPFibREbK2PTR46k+YFSwiD/H1Cw+m1
	 jvXME+UTdFwlgDAeoGw2CmtqBZgBtSvZVvObVuca67wOAIeqKl7VVRzI9jKKHkIWtHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587820;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CLAZEBWZf7+BuYfJue2cT9RIIPaspDhDHP0xvQ5AUgg=;
	b=A9BT7tMYRMGR3/Dz40syhfKdsDueA6xAIADfViS2e9yULUKEzHLEiWe2Se5bNvoEGlHy
	 HJxiBI//g94zr2JmieqSQXBnum8v8aWoCjsI8wWVZRym54E4hMLcpldwe/Xd0Fm3IYtFp
	 YEvr3b8lCpsUzRvU9XRcJKt4ElzGQuDVy9sfSUwp+lVrs340/hSfDbSCoi506x5qPBbZT
	 MbiXbv9tCpocV35WspkoslNVHtHEwgj5wP/FzjeYnNTaWc8gMOuP9uUC4dK2KadSAgnHW
	 TQg3NRHaB7WCV5VirOUo2qz3nZmHxLcTQFF+kq2Un3YpGf2BB1X2reDZDL6RpkrzYCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h7Tgdy5Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GjJImD0i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D0ED606A683
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D0ED606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h7Tgdy5Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GjJImD0i
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5aZ3189074
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:56:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CLAZEBWZf7+BuYfJue2cT9RIIPaspDhDHP0xvQ5AUgg=; b=h7Tgdy5QA2t3iC/V
	u6hjV5QcjM+lPflzujBEkyI7vo/UzYt+rQOdUospQ4zQrqX64nHYMuGhvF4N+8vI
	bFJJ3KfzQRX4c2JRMN0IIxMcyCUhNqDNmMg0MSUiTXG+1IefTF2d35+9p7LE9qyW
	CFyfGZWrQ7YwF5vC/ex86Lca2VkAOIs0u/gcxEfuqbF8AAEq7bHCdEm7XNcHjXGX
	N+H/767129OnqqxQff3aWgHWB71mFR6ywoQq10MjsNW9vXzml2yBo5dX5dZD22XQ
	FJLYMFrLiv3LSAWk0BcDAYrbY2VDMPPLH+U/AZOlXVuwUn6OA6O6kz8kYi9Pwtwl
	uC/0XA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313mf4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:56:58 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0ac2d8225so16692555ad.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587818; x=1798192618; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CLAZEBWZf7+BuYfJue2cT9RIIPaspDhDHP0xvQ5AUgg=;
        b=GjJImD0iL9SIBj+xse0XR4LJPavS4/hQ+Y1tGW5tZH5myvh3lpUfIUcE6FfF35J0Oj
         M6RN2fwOFLCucQ3mzSrkslsU5D8PqeaSlWhbGROUmpWJG07pvg5nu6pEyShSz1yGNzUG
         8e6VGb8CaSXFkwM9oG/DT6qMCNLwjoIcJri0ub13dm9Im7SHBVW2QBX4hjMlMTav/y9N
         QyIbOQHioDsYtg4TlKdsXUYs0OvCpRgD+UbgJGGLpSvlKwmlI/lbNFs5NJjY23E6VYt4
         V1Uu6AoMsLz2IK4yJzDDkSnNcKziRUeP0sCbANjgVZxeELf7fAb333HKWYI9+0/zxZjn
         WxCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587818; x=1798192618;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CLAZEBWZf7+BuYfJue2cT9RIIPaspDhDHP0xvQ5AUgg=;
        b=P7LRyl0OwQRam8/EMGZWxLEpOZSvO3IiBaKSbYtkQZ0O8GnmDdcpCnVx6LVEtMJoQ3
         ex+bWPGs6LwdVzv5miP/rV7jT0RaSCyzlTw3LaOIi93XAOOyY1Z7/MNEEh5882JREc2L
         WRipjubpjV2dKp9lRrb2+A6p8javCPRnLQQyURvNV6PMqN6guxlaXQthV1+ZnjTufjwa
         Q8ajhqkmuuuWYy54LPob5mxGLXQckSty1z0EDNpG6IqX0a/Wj804LhhTKrOiIzzDsUnw
         m4EYFblFSid+58Aerh9ozvubaQpdM9iJKiPE4HyPOZVbBc0PFfso5htkKsLPiE1Y/wub
         KanA==
X-Forwarded-Encrypted: i=1; AL+hErHl0NckY6EgH82rNX5uHsMNEU1DRjZotOIysXVvBJl3RceDrqAEV1tTzOKKYFNdrIoqO/XK7oGczLdYk/Xn@vger.kernel.org
X-Gm-Message-State: AB4q+uG91toRia+FJToTNwrmL7ASg7aKUvJmqtsOStJd7AM1QF0lTUjo
	k349NX0nTY0DPhWGnQ9eiW7s9UR7k0e/g2QBeZGWDLd0R19bQ8+YxKU6ThKCRSm7lDOgLZPLWo4
	gfrMseGHee8SrfMgkZtdk0GPuc7Hs2AcN2Q5xlPka4qYtI33PckTu0m8/MZTl3nLJs+QZ
X-Gm-Gg: AZFdTZc21dSc6OAPjmWPC2oIeh5yWciWCPamXU4THYivaMGOP1OAPyZ3mv5KOGJ3kku
	E7hM7srpQDNZF9y6MB+DagYK+FxnE/iBGI0LlCUcE3dxx2uYHYKksU/me9oZcd9zRJF/qQAqEQK
	3InD5yN3y81bVFRv//lWbAACKtyEuRIz2bdvKnsyM26bM+YWT80XDJeoZnMt2BjCAvYoACtbjXQ
	BnKa+K1jUw9OWymFTd0Q2ZMGVqviG6Fip+7XSXT0dCpTKk/PGQ1ZeC2Ph45KPjS1Q5RrupCqagx
	wGWMtR1aTLYyzp8sYkcZbDJpVlxsTE26MsDSCYjinV2Orluvqnl7YjL8INhPB3fwLHF29L9Efqr
	wb4IYU9GuCtpIQPpvQyBITYC3v4U6p0EinqtpC+3eOqJAPznfIeD45tEEAfxkh7TEIr2fqI/ubS
	WuG03bCd61nQoq
X-Received: by 2002:a17:902:d4c1:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f548b69f85mr48098765ad.11.1797587817879;
        Fri, 18 Dec 2026 01:56:57 -0800 (PST)
X-Received: by 2002:a17:902:d4c1:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f548b69f85mr48098445ad.11.1797587817326;
        Fri, 18 Dec 2026 01:56:57 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:56 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:49 +0530
Subject: [PATCH net-next v6 06/10] net: stmmac: qcom-ethqos: set initial
 RGMII link clock to lowest speed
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
Message-Id: <20261218-shikra_ethernet-v6-6-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
In-Reply-To: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=1578;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=Q4CC/jsFOoJCCbmovqUWM2FWM3MYuIPA9ncYg2gBbsg=;
 b=BGX+0k9bT1DeswL6050YNOm7G8158+QnXM5W+Rnb4oNj+oYX7qqUJ25pvJWQkO3VChYQmRqd9
 v/sHRCigf4UDbYBu5MPILZEkUZFr3Gc5IX1ue9NHnKb5I/h4XtehoJc
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX4s92TGMT4IM8
 C2bi0WifdevgNgaE0AvkVJ3/ah/ZWE+LHd68+so8vzIv+Q6uTXwhf2mUpKB55h1fLCoBm4w6B3o
 J6nuj8ThWyK45WWquT+qV3VGs8vKxrc=
X-Proofpoint-GUID: RVVHxYC6qKF06VuTxfhYMaHZZ1f2IGrv
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b25036a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=pwD1iIOGdNV7nma60yEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX/UIaBrtnGRiY
 //VKBF4VT5/KqlMGEh2Tf91XgYlKDmrboTOFil2ZYMvYbfL7BclSTNuVR/XOUGdTjWicA+Vp6mq
 jlaRgTol88LNGJ6N/018hCZ08wwqEhvjzSBXnH7L94xaokp2mOSyWz0/k1/EnvZoXQk5UFwUJVk
 C1zwDUXAK6gd848IXSTEfkH/hzYJYo1zBhNnqmnt7tzjtxtFk8U/7gzBiCBtBieETjE4lnIoM5L
 0+O4Fv2/8tLscpKg6ixsp87yvqXdXq4WSi/XuKqJOBp5SkvIAoZ05xC6LzHFDy9aXgH9d60071g
 o/zNY7X+GE1OQdsj9ERulJ2/LA6kTKsQ3YB1Hz48f9nLi6ppubAroXs9dCEYgd86+NRfmIPuF1A
 DXXzhN2RmeQEpJ4cX07UwC7GF1xSogPA/oNEUuRTxLSVyvn52BMokh81v+IKBB9TqW7lOrrsrO9
 RZ9B6uwOKb36MkeCkEg==
X-Proofpoint-ORIG-GUID: RVVHxYC6qKF06VuTxfhYMaHZZ1f2IGrv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

On probe the RGMII link clock is initialised at SPEED_1000, which
translates to a 250 MHz source clock even when no PHY link is present,
drawing unnecessary power.

Initialise at SPEED_10 instead; set_clk_tx_rate updates the rate once
a link is established.

The DLL locking is not affected by the current clock rate. This has
been confirmed with actual hardware testing as well as the fact that
the existing code performs the DLL lock first before changing the clock
rate when the link speed changes.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v4: add some details in the commit message to address concerns raised
by Sashiko.
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 3d9117481639..48864b9b06ff 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -828,7 +828,7 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
 	if (ret)
 		return ret;
 
-	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_1000);
+	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_10);
 	qcom_ethqos_set_sgmii_loopback(ethqos, true);
 	ethqos_set_func_clk_en(ethqos);
 

-- 
2.34.1

