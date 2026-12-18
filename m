Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569386;
	b=dw4ctMNDjlvp2RMEhdDVUF+eA/pldjfLlYWwjCxqrrpzX4gdx9KgozOYYbZ9dQyF0j9J
	 U//3nbo+mhrFHtzzxdyV1bG3iZhLTtOEsEJ2GYNBRXuIWIn+FtwupmGOYQHwMUXX8rBKA
	 M+1NakwWF7HzDaREnkJ1klIvkr7OJepRVuQrfwCii9U5nns2VoDycChEIRNpvVKs+wRrM
	 pCk2m3e86mh1IzUZD1CkLtixYpDVxj/5D1VyCvmQfDMtCaIQZ+SuM70Ds3SCRpm+5d7zs
	 RnBURxAVmuVS25S1hsDWt6porrc8Sq1NEVeLZhvmlrILkChg+LT1lPOhEyUP0IfTNSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569386;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xF/DM/3ODDIJUo7jP+V0eAwgKfjh68buN0s2zHjqT/Q=;
	b=JHJPRNeMmJb8mCAHypkrqqDuUx7Q12wliXKX/vYvP2DC/rilBcXH25nS7KiDphNC4Mcr
	 7LSEM7HHB3TvDUe3SKpaTaawxbF0YnaSd/RQG33mClDbbtFcQI8pfthmDEl2zos3LUV5X
	 Jw4TQHlg2M4riuUM+kcaxSDK1Yk3ypiNLS1I/Gv3NztkhysQISBMHNwaMqqahLqbxk0U6
	 5kxfAXN2fu/ojCnM13gRpzHiXrEu7ItNskB8ppjNy44qRO3mk1pNAP0OVHQ7K44WHrOhI
	 fFaHHvWQAEp51RzJfLQ/PtIWgMeViaScnNvIfIVFvKu+q1+D5klmgtdJnnOO9MH7Rcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bVWsn0Kc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fibFar+i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93350606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93350606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bVWsn0Kc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fibFar+i
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3e0mI2328079
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:49:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xF/DM/3ODDIJUo7jP+V0eAwgKfjh68buN0s2zHjqT/Q=; b=bVWsn0KcSRhzoMoB
	vdaIG4cxWNzMs8qKc0DdI0YlKgdJ3w3aDClt8O0ItEuHK1+N+TUw5+wM7V6cZkDF
	cEm0txrJ4lh/TDOkrWJJutuMkExvn3yvmcwBfPKG7Jr/wPG+MKcWdBhZivI6xW3w
	8Wj7xeKbEoUItgzEKtHmhnZEAPmocdehs5k4US7AN57hmVjnEpO4jhnqud9UBwrm
	L1TK774XX5eTJ4r23RF4NOBiOhnNvCziAHEO6Fg9HQAnrs1dDHOFq8PQPCLCbYgQ
	hlqQZEkYabOHz0lebkVahklnmAG/zP6IbICPerfVTSykNqNGAAuIkkO6nWMJ3IwB
	qX/UFg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s42qh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:49:44 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f55dc6138cso2854285ad.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 20:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797569384; x=1798174184; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xF/DM/3ODDIJUo7jP+V0eAwgKfjh68buN0s2zHjqT/Q=;
        b=fibFar+ixPSlSNAPrqU0ZA+jwLr+epvQtVpXJMwtQd0tODVS5f/1KkzeummOL12SdB
         N/K7Ck6E90CQwUG8iwSmSef2woyHd1AmfCJZ0tUL2BPBTG3tyMky6VlqKN8nONrE6OFK
         RZeS/eKtMNFWqqQCC08JWzAeQoeKpwcoGhgMZ4d838kRCtM7da7vyEcaCcPhqv97bNh2
         HNJeKH3IckP1XOvTbO0W+NYz5iSmkNCAvcvAVHSRX8050X2inViFjRQuSZH0YQLrr9lH
         OqZSGKvO39Qz9IIjENtxYi27WTZ8cWU+JAHftzAZ0Aq7s0N60ynyg/tJJncnMfXuYnZw
         ydFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797569384; x=1798174184;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xF/DM/3ODDIJUo7jP+V0eAwgKfjh68buN0s2zHjqT/Q=;
        b=lFaETorzjTXwPOKylEOJufnxG7uf4UPEUm15wGD8/3Icno3Q6LxV9viejfHEtWwWCw
         LjJTfAM7kj0OV1C5aiN+ufaDIStif9tvJmd3fTn8cg1m+Y77JRxRkWFOkJtmvMxXYHxP
         Ep6EOJK9dNkiVzlrDwTJPsO6BvV9fSADzLmQG/VrNBgESFUSRQLas5N2tBgWsqoLIurB
         JUqDdcoMxzVEeM1QB5Qoj5oJm6KVzfjykB4yHnb8W52eUWjTCRMDuFJtU8cc/kdxA+SJ
         9ve3+1zj1JAZdPYwYHdcfIhrsGYZVrOZ9HNOH6c9qauR1hjW8LNkvM5470icfWh9xj9W
         2UlQ==
X-Forwarded-Encrypted: i=1; AL+hErF+y/T0kRThxtQOG0afHeNFQVaG8gIYRNdv/Vfl6p4M0n1w+XRJCjDI0dD0qb9pj+Uy2Di+SsliV3K8QFL8@vger.kernel.org
X-Gm-Message-State: AB4q+uHaWZSBjjibR6W+o8fc+eXndb0aWCpt/IFDjH90dM84YDh6RmlB
	l2XjIPXp6L7TAiZJ6wY6YU1x7h+yQf5ovqQODTLoz/FS8pk9+4F5Bell0uMrCkxWUoV4PwrXwJH
	BZ3n7J+VGql92Xl0phOjCK9bPWXDn5aUGuplxlwGaR1bdjkpCrqzKGc0CHfSESqXKdBSx
X-Gm-Gg: AZFdTZf24XdAGEjs7coBUc4SvQ9syS6vWz6p5uUU3/XgpdrjQK4AikXhpBuJSf7RQD4
	LriyvYZZaZyFtZ4Xux/+rk+V4GYHKRtP4CEDIqqMbPE6qpaMtn/vgMuDP9KkKHoxuqBjTPOjaDI
	aTMhFbcFFLnNu/90lSYpp3QdrbUnk5mYOLpgg/l8Lb2d/p6n5jNSy0LPCoZNlwPn6MK6fdvDavR
	y8w+WzMGCXTTyG45GNIoP2AQr+ysrtSI3vI6dcO694+QrOD1CLmfsTpeWWwCRXr1eMSIYUEQqnK
	TIb2fUpJd7wSlghUIi/otz6C4YOLlyWiTrN1p90QSmP+UazHarlE7hsnJh/p9VRtsin4KMcYwt0
	EyM1FMM6fI3hFCZ7/PccU6/T8REioiAeh5EERen2bUrNrkQfRYuoUCFsJZL/vrXFIUZ6SZQqpcy
	9ASOZUqNzN9P5QasMj
X-Received: by 2002:a17:903:22ca:b0:2ed:3032:ec21 with SMTP id d9443c01a7336-2f548c6fc17mr27823035ad.21.1797569383314;
        Thu, 17 Dec 2026 20:49:43 -0800 (PST)
X-Received: by 2002:a17:903:22ca:b0:2ed:3032:ec21 with SMTP id d9443c01a7336-2f548c6fc17mr27822625ad.21.1797569382641;
        Thu, 17 Dec 2026 20:49:42 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm86827235ad.26.2026.12.17.20.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:49:42 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:49:17 +0800
Subject: [PATCH v7 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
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
Message-Id: <20261218-stmmac-safety-fixes-v7-2-389c805d33e1@oss.qualcomm.com>
References: <20261218-stmmac-safety-fixes-v7-0-389c805d33e1@oss.qualcomm.com>
In-Reply-To: <20261218-stmmac-safety-fixes-v7-0-389c805d33e1@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Serge Semin <fancer.lancer@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org, Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797569358; l=18541;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=fHfQOqrtxqlAj5pteYJ4RiluRk41d6qIhe7t/T1Ps3E=;
 b=l/+oU6pWHfJCC9sRhQwZ0zHIKE1ywBf7hkDJrEvbh44r+HGpqHfbS84a5UgnMtEibu8KF76eb
 qtRNtPWyJDwAZmE8nZe3J7cr5QOMC33hnSYr58iu2fqmqYKCTYxweAW
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-ORIG-GUID: RKlDKqAWxF_YKgDbPihXqi-Dq2s_SNNO
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b24bb68 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Oduz-IOFXQYFhdkVkCkA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: RKlDKqAWxF_YKgDbPihXqi-Dq2s_SNNO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxOCBTYWx0ZWRfX4U2WcYhL+07U
 r1UAD7XIE9tWpmqJUGyVIxR6eslfQXTTDtNPo5pn/TbPtHFFBE0xXncU9oXan4kPW5XBybUK4VV
 q9DkXTkHh1DsVkNhBjcSFLMESlIGux25OPaz0bpBWIVJtpF5inAJT+TImXcn0Vl64nh8w0p66XM
 HrzKlS85dMoeErPW1n49xWBP7L8daIaftvB1PicNViKPNQ4CQ7GjSw7UQUEiWz948cM6Q8c2mWu
 QwnXSVkEPY7wwQFz/1gX1YPkluLUYLP+llXbBgk8sDY6Gg14+J+PifcRbUOxFq1BdKJNJu/b6jM
 jndZsXXux47Iq9RU/R6uzzorcb/q8RPo+awvSdzMzQ3T/ru0TgeYYCqSj3d5CVzwBDAHRTw+JQY
 1RCL6mnToNGptswn81FJqW0tQiF4vCMDAmxd3apk874keJNqcLvnA89XT7+nCD92cP2i2rC/3vP
 aKcvt08YbVWXFtANGMg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxOCBTYWx0ZWRfX3gcBbDAVnTqn
 dFRlwJYfleTJZdTo0miFuMlVQmV+zpk/FoQX1H8i8Fv8hgitBumaU7g463nVASLZIdSnTINaTXM
 34ebZi6aT4NFSJEtnXoTW7vHZ9yAw8Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180018

MAC fault HW interrupt is enabled by default at power-on. Stale status
accumulated during boot asserts the HW interrupt line before the handler
is registered. When the safety IRQ is registered in stmmac_open() on
ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfig
is preempted continuously, leading to RCU stalls and a watchdog crash.

Rework dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config() to
mask all FuSa interrupt enables and drain stale status registers when
called with any non-NULL safety_cfg. dwxgmac3_safety_feat_config() also
introduces per-field gating based on safety_cfg flags. Add such a call
at the end of stmmac_hw_setup() before request_irq(). When called with
NULL, skip disable/drain and re-enable all features directly (the
platform provides no per-feature config).

Rework stmmac_safety_feat_configuration() to accept a boolean enable
parameter. Call it with false in stmmac_hw_setup() to drain and suppress
safety interrupts before the safety IRQ handler is registered, and with
true in stmmac_mac_link_up() to re-enable safety features after link is
established. Also call it with false in stmmac_mac_link_down() to
suppress safety interrupts during link-down/up cycles. Both call sites
are gated on !stmmac_xdp_is_enabled() to avoid conflicting with XDP
open/release paths.

Additional changes:
- dwxgmac3_handle_mac_err() checks XGMAC_RCWE in XGMAC_MAC_CSR_SW_CTRL
  before writing back XGMAC_MAC_DPP_FSM_INT_STATUS
- struct stmmac_safety_feature_cfg gains mrxfee and hdmaee fields;
  dwxgmac2.h adds XGMAC_MTL_ECC_CONTROL bits and XGMAC_RXFCEIE;
  dwxgmac3_mtl_errors[] exposes new ethtool -S counters: RXFCES, SCES,
  SAMS, SUES, RXFAMS, RXFUES
- stmmac_safety_feat_configuration() downgrades netdev_info() logs to
  netdev_dbg() to avoid log spam on every link down/up cycle
- reorder phylink_start() and stmmac_vlan_restore() after
  stmmac_request_irq() in __stmmac_open(); remove phylink_stop() from
  irq_error: label as a consequence of the reorder
- early return in stmmac_safety_feat_interrupt() when !dma_cap.asp

Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ")
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  39 +++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  10 ++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 135 +++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  55 ++++++---
 include/linux/stmmac.h                             |  20 +--
 5 files changed, 208 insertions(+), 51 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
index f1bb981cab7c..36e1de772a1a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
@@ -202,8 +202,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 	if (!asp)
 		return -EINVAL;
 
-	if (!safety_feat_cfg)
+	if (safety_feat_cfg) {
+		/* 1. Disable and drain ECC interrupt sources */
+		writel(0x0, ioaddr + MTL_ECC_INT_ENABLE);
+		writel(0x0, ioaddr + DMA_ECC_INT_ENABLE);
+
+		value = readl(ioaddr + MTL_ECC_CONTROL);
+		value &= ~(TSOEE | MRXPEE | MESTEE | MRXEE | MTXEE);
+		writel(value, ioaddr + MTL_ECC_CONTROL);
+
+		value = readl(ioaddr + MTL_ECC_INT_STATUS);
+		writel(value, ioaddr + MTL_ECC_INT_STATUS);
+
+		value = readl(ioaddr + DMA_ECC_INT_STATUS);
+		writel(value, ioaddr + DMA_ECC_INT_STATUS);
+
+		/* 2. Disable FSM parity/timeout and DPP */
+		if (asp > 0x1) {
+			value = readl(ioaddr + MAC_FSM_CONTROL);
+			value &= ~(PRTYEN | TMOUTEN);
+			writel(value, ioaddr + MAC_FSM_CONTROL);
+
+			value = readl(ioaddr + MTL_DPP_CONTROL);
+			value &= ~(EPSI | EDPP);
+			writel(value, ioaddr + MTL_DPP_CONTROL);
+
+			value = readl(ioaddr + MAC_DPP_FSM_INT_STATUS);
+			writel(value, ioaddr + MAC_DPP_FSM_INT_STATUS);
+		}
+
+		/* All-zero cfg: disable-only path, return without re-enabling */
+		if (!safety_feat_cfg->tsoee && !safety_feat_cfg->mestee &&
+		    !safety_feat_cfg->mrxee && !safety_feat_cfg->mtxee &&
+		    !safety_feat_cfg->mrxpee && !safety_feat_cfg->prtyen &&
+		    !safety_feat_cfg->tmouten && !safety_feat_cfg->edpp &&
+		    !safety_feat_cfg->epsi)
+			return 0;
+	} else {
 		safety_feat_cfg = &all_safety_feats;
+	}
 
 	/* 1. Enable Safety Features */
 	value = readl(ioaddr + MTL_ECC_CONTROL);
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
index f8ab347f7b5b..c7bb4d3d215c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
@@ -274,10 +274,20 @@
 #define XGMAC_ADDR			GENMASK(9, 0)
 #define XGMAC_MTL_RXP_IACC_DATA		0x000010b4
 #define XGMAC_MTL_ECC_CONTROL		0x000010c0
+#define XGMAC_MTL_ECC_CONTROL_MTXED	BIT(0)   /* MTL Tx FIFO ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MRXED	BIT(1)   /* MTL Rx FIFO ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MGCLED	BIT(2)   /* MTL GCL ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MRXPED	BIT(3)   /* MTL Rx Parser ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_TSOED	BIT(4)   /* TSO Memory ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_HDMAED	BIT(6)   /* HDMA ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_RXFED	BIT(16)  /* MAC RXF Memory ECC Checker Disable */
+#define XGMAC_MAC_CSR_SW_CTRL		0x00000290
+#define XGMAC_RCWE			BIT(0)
 #define XGMAC_MTL_SAFETY_INT_STATUS	0x000010c4
 #define XGMAC_MEUIS			BIT(1)
 #define XGMAC_MECIS			BIT(0)
 #define XGMAC_MTL_ECC_INT_ENABLE	0x000010c8
+#define XGMAC_RXFCEIE			BIT(16)
 #define XGMAC_RPCEIE			BIT(12)
 #define XGMAC_ECEIE			BIT(8)
 #define XGMAC_RXCEIE			BIT(4)
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index c43e8c597a09..cd19210258fb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -684,10 +684,12 @@ static void dwxgmac3_handle_mac_err(struct net_device *ndev,
 				    void __iomem *ioaddr, bool correctable,
 				    struct stmmac_safety_stats *stats)
 {
+	bool w1c = !!(readl(ioaddr + XGMAC_MAC_CSR_SW_CTRL) & XGMAC_RCWE);
 	u32 value;
 
 	value = readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
-	writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
+	if (w1c)
+		writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
 
 	dwxgmac3_log_error(ndev, value, correctable, "MAC",
 			   dwxgmac3_mac_errors, STAT_OFF(mac_errors), stats);
@@ -710,13 +712,13 @@ static const struct dwxgmac3_error_desc dwxgmac3_mtl_errors[32]= {
 	{ true, "RPAMS", "MTL RX Parser Memory Address Mismatch Error" },
 	{ true, "RPUES", "MTL RX Parser Memory Error" },
 	{ false, "UNKNOWN", "Unknown Error" }, /* 15 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 16 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 17 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 18 */
+	{ true, "SCES", "MTL SGF GCL Memory Correctable Error" }, /* 16 */
+	{ true, "SAMS", "MTL SGF GCL Memory Address Mismatch Error" }, /* 17 */
+	{ true, "SUES", "MTL SGF GCL Memory Uncorrectable Error" }, /* 18 */
 	{ false, "UNKNOWN", "Unknown Error" }, /* 19 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 20 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 21 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 22 */
+	{ true, "RXFCES", "MAC RXF Memory Correctable Error" }, /* 20 */
+	{ true, "RXFAMS", "MAC RXF Memory Address Mismatch Error" }, /* 21 */
+	{ true, "RXFUES", "MAC RXF Memory Uncorrectable Error" }, /* 22 */
 	{ false, "UNKNOWN", "Unknown Error" }, /* 23 */
 	{ false, "UNKNOWN", "Unknown Error" }, /* 24 */
 	{ false, "UNKNOWN", "Unknown Error" }, /* 25 */
@@ -837,26 +839,113 @@ static int
 dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 			    struct stmmac_safety_feature_cfg *safety_cfg)
 {
+	/* all_safety_feats is used when safety_cfg is NULL (enable everything) */
+	struct stmmac_safety_feature_cfg all_safety_feats = {
+		.mrxfee = 1,
+		.hdmaee = 1,
+		.tsoee = 1,
+		.mrxpee = 1,
+		.mestee = 1,
+		.mrxee = 1,
+		.mtxee = 1,
+		.edpp = 1,
+		.prtyen = 1,
+		.tmouten = 1,
+	};
 	u32 value;
 
 	if (!asp)
 		return -EINVAL;
 
-	/* 1. Enable Safety Features */
-	writel(0x0, ioaddr + XGMAC_MTL_ECC_CONTROL);
+	if (safety_cfg) {
+		/* 1. Disable and drain ECC interrupt sources */
+		writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
+		writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
+		value = readl(ioaddr + XGMAC_MTL_ECC_CONTROL);
+		value |= XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
+			 XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
+			 XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMAED |
+			 XGMAC_MTL_ECC_CONTROL_RXFED;
+		writel(value, ioaddr + XGMAC_MTL_ECC_CONTROL);
+
+		value = readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
+		writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
+
+		value = readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
+		writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
+
+		/* 2. Disable and drain FSM/DPP interrupt sources */
+		if (asp != 0x4) {
+			bool w1c = !!(readl(ioaddr + XGMAC_MAC_CSR_SW_CTRL) & XGMAC_RCWE);
+
+			value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
+			value &= ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
+			writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
+
+			value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
+			value |= XGMAC_DPP_DISABLE;
+			writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
+
+			value = readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
+			if (w1c)
+				writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
+
+			value = readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS);
+			writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
+		}
+
+		/* All-zero cfg: disable-only path, return without re-enabling */
+		if (!safety_cfg->mrxfee && !safety_cfg->hdmaee &&
+		    !safety_cfg->tsoee && !safety_cfg->mrxpee &&
+		    !safety_cfg->mestee && !safety_cfg->mrxee &&
+		    !safety_cfg->mtxee && !safety_cfg->prtyen &&
+		    !safety_cfg->tmouten && !safety_cfg->edpp)
+			return 0;
+	} else {
+		safety_cfg = &all_safety_feats;
+	}
 
-	/* 2. Enable MTL Safety Interrupts */
+	/* 3. Enable ECC control based on safety_cfg */
+	value = readl(ioaddr + XGMAC_MTL_ECC_CONTROL);
+	value |= XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
+		 XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
+		 XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMAED |
+		 XGMAC_MTL_ECC_CONTROL_RXFED;
+	if (safety_cfg->mtxee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MTXED;
+	if (safety_cfg->mrxee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MRXED;
+	if (safety_cfg->mestee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MGCLED;
+	if (safety_cfg->mrxpee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MRXPED;
+	if (safety_cfg->tsoee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_TSOED;
+	if (safety_cfg->hdmaee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_HDMAED;
+	if (safety_cfg->mrxfee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_RXFED;
+	writel(value, ioaddr + XGMAC_MTL_ECC_CONTROL);
+
+	/* 4. Enable MTL Safety Interrupts */
 	value = readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
-	value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
-	value |= XGMAC_ECEIE; /* EST Memory Correctable Error */
-	value |= XGMAC_RXCEIE; /* RX Memory Correctable Error */
-	value |= XGMAC_TXCEIE; /* TX Memory Correctable Error */
+	if (safety_cfg->mrxfee)
+		value |= XGMAC_RXFCEIE; /* RXF Memory Correctable Error */
+	if (safety_cfg->mrxpee)
+		value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
+	if (safety_cfg->mestee)
+		value |= XGMAC_ECEIE;  /* EST Memory Correctable Error */
+	if (safety_cfg->mrxee)
+		value |= XGMAC_RXCEIE; /* RX Memory Correctable Error */
+	if (safety_cfg->mtxee)
+		value |= XGMAC_TXCEIE; /* TX Memory Correctable Error */
 	writel(value, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
 
-	/* 3. Enable DMA Safety Interrupts */
+	/* 5. Enable DMA Safety Interrupts */
 	value = readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
 	value |= XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Error */
-	value |= XGMAC_TCEIE; /* TSO Memory Correctable Error */
+	if (safety_cfg->tsoee)
+		value |= XGMAC_TCEIE; /* TSO Memory Correctable Error */
 	writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
 
 	/* 0x4: Only ECC Protection for External Memory feature is
@@ -865,16 +954,18 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 	if (asp == 0x4)
 		return 0;
 
-	/* 4. Enable Parity and Timeout for FSM */
+	/* 6. Enable Parity and Timeout for FSM */
 	value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
-	value |= XGMAC_PRTYEN; /* FSM Parity Feature */
-	value |= XGMAC_TMOUTEN; /* FSM Timeout Feature */
+	if (safety_cfg->prtyen)
+		value |= XGMAC_PRTYEN; /* FSM Parity Feature */
+	if (safety_cfg->tmouten)
+		value |= XGMAC_TMOUTEN; /* FSM Timeout Feature */
 	writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
 
-	/* 5. Enable Data Path Parity Protection */
+	/* 7. Enable Data Path Parity Protection */
 	value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
-	/* already enabled by default, explicit enable it again */
-	value &= ~XGMAC_DPP_DISABLE;
+	if (safety_cfg->edpp)
+		value &= ~XGMAC_DPP_DISABLE;
 	writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
 
 	return 0;
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 39a65e9753ab..472858e3588e 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -1085,11 +1085,33 @@ static int stmmac_mac_finish(struct phylink_config *config, unsigned int mode,
 	return 0;
 }
 
+static void stmmac_safety_feat_configuration(struct stmmac_priv *priv, bool en)
+{
+	if (priv->dma_cap.asp) {
+		if (en) {
+			netdev_dbg(priv->dev, "Enabling Safety Features\n");
+			stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
+						  priv->plat->safety_feat_cfg);
+		} else {
+			struct stmmac_safety_feature_cfg disable_cfg = {};
+
+			netdev_dbg(priv->dev, "Disabling Safety Features\n");
+			stmmac_safety_feat_config(priv, priv->ioaddr,
+						  priv->dma_cap.asp, &disable_cfg);
+		}
+	} else {
+		netdev_dbg(priv->dev, "No Safety Features support found\n");
+	}
+}
+
 static void stmmac_mac_link_down(struct phylink_config *config,
 				 unsigned int mode, phy_interface_t interface)
 {
 	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
 
+	if (!stmmac_xdp_is_enabled(priv))
+		stmmac_safety_feat_configuration(priv, false);
+
 	stmmac_mac_set(priv, priv->ioaddr, false);
 	if (priv->dma_cap.eee)
 		stmmac_set_eee_pls(priv, priv->hw, false);
@@ -1199,6 +1221,9 @@ static void stmmac_mac_link_up(struct phylink_config *config,
 
 	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
 		stmmac_hwtstamp_correct_latency(priv, priv);
+
+	if (!stmmac_xdp_is_enabled(priv))
+		stmmac_safety_feat_configuration(priv, true);
 }
 
 static void stmmac_mac_disable_tx_lpi(struct phylink_config *config)
@@ -3099,6 +3124,9 @@ static bool stmmac_safety_feat_interrupt(struct stmmac_priv *priv)
 {
 	int ret;
 
+	if (!priv->dma_cap.asp)
+		return false;
+
 	ret = stmmac_safety_feat_irq_status(priv, priv->dev,
 			priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
 	if (ret && (ret != -EINVAL)) {
@@ -3652,17 +3680,6 @@ static void stmmac_mtl_configuration(struct stmmac_priv *priv)
 		stmmac_mac_config_rss(priv);
 }
 
-static void stmmac_safety_feat_configuration(struct stmmac_priv *priv)
-{
-	if (priv->dma_cap.asp) {
-		netdev_info(priv->dev, "Enabling Safety Features\n");
-		stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
-					  priv->plat->safety_feat_cfg);
-	} else {
-		netdev_info(priv->dev, "No Safety Features support found\n");
-	}
-}
-
 /* STM32MP25xx (dwmac v5.3) states "Do not enable time-based scheduling for
  * channels on which the TSO feature is enabled." If we have a skb for a
  * channel which has TBS enabled, fall back to software GSO.
@@ -3734,8 +3751,10 @@ static int stmmac_hw_setup(struct net_device *dev)
 			return ret;
 	}
 
-	/* Initialize Safety Features */
-	stmmac_safety_feat_configuration(priv);
+	/* Disable and drain FuSa HW before IRQ registration to prevent
+	 * a default-enabled safety IRQ storm during request_irq().
+	 */
+	stmmac_safety_feat_configuration(priv, false);
 
 	ret = stmmac_rx_ipc(priv, priv->hw);
 	if (!ret) {
@@ -4226,14 +4245,14 @@ static int __stmmac_open(struct net_device *dev,
 
 	stmmac_init_coalesce(priv);
 
-	phylink_start(priv->phylink);
-
-	stmmac_vlan_restore(priv);
-
 	ret = stmmac_request_irq(dev);
 	if (ret)
 		goto irq_error;
 
+	phylink_start(priv->phylink);
+
+	stmmac_vlan_restore(priv);
+
 	stmmac_enable_all_queues(priv);
 	netif_tx_start_all_queues(priv->dev);
 	stmmac_enable_all_dma_irq(priv);
@@ -4241,8 +4260,6 @@ static int __stmmac_open(struct net_device *dev,
 	return 0;
 
 irq_error:
-	phylink_stop(priv->phylink);
-
 	stmmac_stop_all_dma(priv);
 
 	for (chan = 0; chan < priv->plat->tx_queues_to_use; chan++)
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index 528da651ed7f..dda37b711eb2 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -159,15 +159,17 @@ struct stmmac_txq_cfg {
 };
 
 struct stmmac_safety_feature_cfg {
-	u32 tsoee;
-	u32 mrxpee;
-	u32 mestee;
-	u32 mrxee;
-	u32 mtxee;
-	u32 epsi;
-	u32 edpp;
-	u32 prtyen;
-	u32 tmouten;
+	u32 mrxfee;   /* XGMAC3: enable MAC RXF memory ECC */
+	u32 hdmaee;   /* XGMAC3: enable HDMA memory ECC */
+	u32 tsoee;    /* enable TSO memory ECC */
+	u32 mrxpee;   /* enable MTL RX parser memory ECC */
+	u32 mestee;   /* enable MTL EST (GCL) memory ECC */
+	u32 mrxee;    /* enable MTL RX FIFO memory ECC */
+	u32 mtxee;    /* enable MTL TX FIFO memory ECC */
+	u32 epsi;     /* GMAC4: enable parity port for external interface */
+	u32 edpp;     /* enable data path parity protection */
+	u32 prtyen;   /* enable FSM parity checking */
+	u32 tmouten;  /* enable FSM timeout feature */
 };
 
 /* Addresses that may be customized by a platform */

-- 
2.34.1

