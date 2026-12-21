Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839364;
	b=XoycKJtpbQ5hdmr5D4tKO3yqfYRrdpJTfT0h9YooulZkr8r/Qy9V549MvPt7AOYumGep
	 LSFB1ilnQ383L5tCKiJVIE7+6I/1RKybrXQKTfCVYW8Hx7KCbObty2MPq8fuZPlrPy8tt
	 bjcy+QDFqdvoQhcJHBdOg+wvHvwaCUotd6QPD6x0JpoFG4eTcUh5NUIK5Gzu3T9F82xtd
	 1fUhuBRxAeX4eGpC7ce3u55Zp50lshUmMiaMJNRdNwv1Sq8nISQg/+2bjiWgBqRCJ6doe
	 Kn2VoGMc6Fwoo8FeQesDJTg5smB9G28eIyYV4CupTOb5iXlijekYrzzmasxR+/1aqIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839364;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=80p85NRv4zWCutk/9nyNLZRhoONsU3FxUONFFYZ6uyI=;
	b=dGA+Eas7JZspbJSWmz81aztA7X+2/RK4jXHislGEWV+lG4ldgatYBqStWVC6UlU+P9Fh
	 3OC9GpvlsUxTKGJnnhl0cG8PAGa6f66Z8lTJGhbcQAXIXxfXJMh1EU7i0rT8Bf/uASICV
	 EgFMYx9sw8pmvopiwy7NtlVZH9jA2+1avhhvQf/92H+zgLByamze7Ea26ahMO7GLi8teb
	 aPLlBYIvvQvVXqZMbUc5ahsGRuFjpA+SvWxCpZHcbtMwlZTIhTj+Y33LtO757Mxpdbt6W
	 eTPttHI5H2bnCLS35L/QvJ6o6M4ohw0E5/Bwo7tVtzQAH4q/osIEElIyNT6Lu86HKJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEfgopRs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=afkT7wp+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D396A606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D396A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEfgopRs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=afkT7wp+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6exng3625908
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:49:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=80p85NRv4zWCutk/9nyNLZ
	RhoONsU3FxUONFFYZ6uyI=; b=LEfgopRsAUle8bA4fElqgUtctY+tZo0h0OVQNl
	KaZOfOfakue+j7MZfDge69/C4OUsA9c+bF8hYfp2UhqC1PcjBa0TwDNWQG/YGue8
	ZvM/vMy2bvhCrZGrEZduD2SgDxMH4bVorY86DrHY97aOp19rmfCIVexporlJQfXw
	6PMTIMk5BxklzteAX79k/nM7ioSCxMHjnor3H/JEeRqyiMAjoDR3kn68XVUGAF9e
	hHz+OYV6SxeC4V0uxiv829bUDTeFNU+Y5+nAyVv2/zzz9rAKnF7jx8OScKgPfSDZ
	1gSS9957yRdlFTXcC2KH1ELCIoaSM/2RCZmTWuz8FtpzAxwg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2ag70h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:49:22 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so2697283a12.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 23:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797839362; x=1798444162; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=80p85NRv4zWCutk/9nyNLZRhoONsU3FxUONFFYZ6uyI=;
        b=afkT7wp+i5jTMkqPB6kfL8gzkdnPIQp6JhQf9K83kgk05MjY4zU/0mc1FM1nD3BAig
         DaTa8e0NYlVohRcc0rlvDo/cjh2gwrjb6w5Tev41KBl5awQ3LJF12oL9DWNDQrEEbUrw
         bDwkQxiG+Zy8JNWBmNrC4zvRVLWTC8lj0CGMpgXkYyrrDKPrrAzA00TzhvMsfpI+jrLl
         6Bne2pAzEB5cpndc9Lxx23RMMXHNc3hHaYI3Yc1vzG3atQNXAYTIz2bKdHnbi8crQ7zh
         a0J998LWIglHjF5uT+Dr0eTJzC8dO/iycXqgtAu063FgTVNUMBRsp2H7sy0NJ/T+++Nf
         2oXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839362; x=1798444162;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=80p85NRv4zWCutk/9nyNLZRhoONsU3FxUONFFYZ6uyI=;
        b=aZXpzbsplQtxlexHEewIR8z+Zgf4lLXM4d9GUiRIId5owxSV+iV/3kknmEHcRz8X06
         5ZhjpMTMm1G87gprtHheaM2c8H2AXl50BFCFsVXaPAamAtqbdXu0R5keYyTv3U/I8EDb
         onGY17kB3nEGAInZzoE/a/XmWtFGipmi5X/E6eRHD0OoVWRz0Ox04ivpZM3S40huk15z
         bT/iBpA+aWdsNBM4uSKjktFGtSzyV4UvdTg85ZSBID/OK4nbO2DdMXz+4eMAryxG83QH
         qMly2X9oERapZgIs2bTWKKgMUGBt0GWORQSPjvp03gfEK8PKrznZqO+fwulpiIPo8YxI
         sMOw==
X-Forwarded-Encrypted: i=1; AL+hErGTBjEqobz5pB+0VuLYtKi+0xP+lOc6RgsHHQ1qnwRHbXr4x7wi5ZnlqbTKgWf8HJrQ6vX8YMsZY7qwc7P4@vger.kernel.org
X-Gm-Message-State: AB4q+uEB4V88vJcMbcFrBLG7P3qbycyImmiTaJPniyw8dktMGhm/jUhR
	buUF3F7pYgNHdMJ93pcFDCbL6PJ4dI9Hyy5HJp59olp4C/VoEiu9W8O6UTOQpGyr6asbOCEWq3h
	ewxyohKCG90Z7iBDUaku9dA5LE4ip7VXPQm/TkFpvYH+bY6WYuUBCUUB+/d1Y8BU3gy/Z
X-Gm-Gg: AZFdTZcWXmpnwzBJIw22ewfGCwvOn/1unXPwjj+4ywueUp/0PitQQHQgclLh1ecmGoW
	ZhENCQXhq03yB1HbKo6othaqA4glIB4a1efaysxaEjmYdRrlYevFwA4WWDzyUe/0WprIKwZkX5L
	KlwVgwbTEui9K6wtjwqb/GI2GsKzwEd3fIgPcBOPb7TVcB/iYrzPjhWQ7+/gr1mbMQTDn/VqyLg
	v+fMrVhNUbN081NYKZLymXEsZK6nPNUnm+ineK5wY+u4/ZHwtOMoB/eEP+J3xzLUtrS1V4zb0uI
	XKySiWb2BxQwXak73oto4WH0ffpjuV2+G2atUG1FMeAaVR20j9HoTLVLRoAESyziAN79dN5n53T
	xaI4a+biT9JhFmjkcabHFOQ1ph6kKnmHPGG5pyTXWDtgxpWrAo669xkXpvVIEsy4zxpK1BwLUvz
	ggDF1mbFDlDUUBU0dV
X-Received: by 2002:a17:902:ec84:b0:2f7:41d6:23ae with SMTP id d9443c01a7336-2f741d6263amr11981405ad.29.1797839361541;
        Sun, 20 Dec 2026 23:49:21 -0800 (PST)
X-Received: by 2002:a17:902:ec84:b0:2f7:41d6:23ae with SMTP id d9443c01a7336-2f741d6263amr11981305ad.29.1797839361091;
        Sun, 20 Dec 2026 23:49:21 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f712e37061sm25892895ad.16.2026.12.20.23.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:49:20 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH 0/2] net: stmmac: add FuSa error reporting infrastructure
Date: Mon, 21 Dec 2026 15:49:06 +0800
Message-Id: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a5@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPLZKGsC/yXNUQoCIRSF4a0M9zkhpQLbSoSYHRujGQfvVYJh9
 p7V48eB86/EKAlM52GlgpY45blD7wYKo58fUOneTWZvTtpoq1imyQdXsOQiLlb2riXvKhpmcZB
 Rcn71mSHKRmvhD/FodKD+uBTE9P7VLte/ud6eCPJN0LZ9ANWHSLiPAAAA
X-Change-ID: 20261219-stmmac_report_fusa_via_uevent_ethtool_reset-9f99ea4f521c
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839356; l=2781;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=XMHunPjRtW0Uo0vXiHQ3iVjCZW5lZs2L/mYw8FVIiY0=;
 b=imab+MbcEMQ+oaoTIuD1LjohVpB6DD1TYknRkXW6OGv7GLKMiXPA3NFnQbt9smX9yVj9CrGkn
 jQTxlbJaKpMDa4AD3CXOtJ0ufrVfwWS3jBytcPTb5FEITYoKfUQ07bB
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMSBTYWx0ZWRfX4wFNbwBFMFlv
 D+8qkqKQmHzsFxFHmSctj6lo2L4/tQpx3A3Rw8nS3byjNu3IiKa44aUtlGmfuIeRIFtQPeroINI
 4XcoZJdTjMo569qEAVs+wMAvv9FlBQk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMSBTYWx0ZWRfXwBlxLzDrCJDy
 RYWwlR59NQJYs5Ibf9sS7cByNDlFnYP5GJY8RmBaiglNbQQr3QSCsmP8zQzz/D3Gfjd+JhMdSrg
 b1Ff/XvurPNhN2EzIWLC7wtXweGOqnSSo9Yd0Uy9tqpzsbMdc7UHACuST80UHYw+jI361uIwtYU
 mfZooR9atiFdXLcS1p89j8COKCxrvDxuCX+OYbf669N3+XbYQi4sAPdtpuqNE2GuLNJtQRcHc3m
 jo7TYaIE0ZJj9QbJFJ90T4nJfswmm2jmsksWKhSfR/qinvzJmxlwAFv3e6ILjplSkEK38ifGaq3
 Tyw1rIQZy5s/gI5OYniOyLGqt/xEJvs1x8NmRtwbRDWEcmAF8Ifz/3vMmos5ejJ8Kqw6i2kY7Tl
 G/sZcrzXG3Vrpujqbjb4cShW2OFhfDQ8dI1+tQrkY7/3/z6rUi2BGyjMnG82/vwBudLmRhkd0dP
 Zgn7oxrj85OIbOTyLtA==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b28da02 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Rz6NB3Hfx3r6ZN0rDR0A:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: _kRiRBhKIL48vzQ12i30LrwqAVerSQox
X-Proofpoint-ORIG-GUID: _kRiRBhKIL48vzQ12i30LrwqAVerSQox
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210021

Functional Safety (FuSa) applications running alongside a stmmac-based
Ethernet controller need two capabilities the driver currently lacks:

  1. Asynchronous notification when the hardware detects an error, so a
     safety monitor can react without polling.

  2. A controlled path to request a synchronous full-device reset after
     an uncorrectable error is handled.

This series adds both.

Patch 1 reworks the safety_feat_irq_status() return convention from a
single boolean to two independent bits (STMMAC_SAFETY_UNCORR / CORR),
introduces STMMAC_FLAG_HAS_ERROR_UEVENT as the platform opt-in, and
wires up the error reporting path and an ethtool .reset callback
(stmmac_fusa_reset()) for synchronous reset.

Patch 2 enables the feature for Qualcomm ETHQOS platforms that expose a
safety IRQ.

Design notes:

- stmmac_fusa_reset() calls stmmac_release() / stmmac_open() directly,
  consistent with stmmac_reinit_queues() and stmmac_reinit_ringparam(),
  rather than dev_close() / dev_open(), which would trigger IFF_UP
  state changes and would deadlock if netdev ops locking is enabled.

- RX error promotion to FuSa events uses a threshold counter
  (XGMAC_RX_ERR_THRESHOLD = 16) rather than triggering on every
  discarded frame, to avoid flooding the safety monitor with transient
  CRC or checksum errors.

Hongmei Xu (2):
  net: stmmac: add FuSa error detection and uevent reporting infrastructure
  net: stmmac: dwmac-qcom-ethqos: enable FuSa uevent reporting

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Hongmei Xu (2):
      net: stmmac: add FuSa error detection and uevent reporting infrastructure
      net: stmmac: dwmac-qcom-ethqos: enable FuSa uevent reporting

 drivers/net/ethernet/stmicro/stmmac/common.h       |  5 ++
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    |  2 +
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       | 12 +++--
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  8 ++++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 12 +++--
 .../net/ethernet/stmicro/stmmac/dwxgmac2_descs.c   | 34 ++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c | 37 ++++++++++++++-
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  5 ++
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |  2 +
 .../net/ethernet/stmicro/stmmac/stmmac_ethtool.c   |  1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 54 +++++++++++++++++++++-
 include/linux/stmmac.h                             |  1 +
 12 files changed, 165 insertions(+), 8 deletions(-)
---
base-commit: 30c32ed49bb6dd9c786612372ae651273ebf1919
change-id: 20261219-stmmac_report_fusa_via_uevent_ethtool_reset-9f99ea4f521c

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

