Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913688;
	b=K2yTZAEVazTFH7mNjlxQLCmMQuMD9AKY2+CcOfjT/zTyoRvUgqVd9h25o3bWkwTmWuAf
	 x2amAYa71ZtF1BMvm2t+V03nCcvaFE9tbyKxy3ZUsURHPRa+73QkSE9rM6mjTvoeRQ2bj
	 0Zyj8dC9C/YzVsfFL72GmcxZCopOM/0tOqh1cM4dCRXkwcLqNVOuSJ4V4NFoiV36tHLFD
	 1SA6Zaai6zOyO6rS+8PP7srckB8mRywFHeb21MqsLwIkNAoUpnGGDsy3AsXjYUKKtG7gh
	 PXqqyKxCnjJ2K0uvciykmjHSuo4wxuLBohPLSo2v9i8Hig3ViYTEDllwiba567dCIFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913688;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2ym93YGaw6en99o+NeeD98/SVp+bYfoFweQl9LMnzH0=;
	b=pOpVbkZ8nQegzinYykdJBuIqYyR7hOrXhtFcbPZ2WamwHiPeqbHIADo8FupNfJBu1njG
	 HF8zDhVULErRESAdF09/Z/NmnrUxg8eTpS3jUGGmVEm7KIN0HkbQiFSKdKkpW15Whdvm7
	 8NLH897zq7lfwrq8rttgnzde81cl5MDwnJueqs0A628VwgvfCPb0sSeN2m5KYD/WlfG05
	 zdjIoW4s0DlH6tTE7LL00CdQ6zenQiqXxu8X+KuA7vzOjwpghpNdBJfVVwRiDVNO9ExwV
	 91k0TUadtRffeBWIQAayLZSJRuXIVJMIMIzQwjUS4dCOnWny5ufppZabQXpEcecmrjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ArMx5GC8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HtCvJQTx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C448A606A689
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 04:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C448A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ArMx5GC8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HtCvJQTx
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0kBv5510419
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 04:28:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=2ym93YGaw6en99o+NeeD98
	/SVp+bYfoFweQl9LMnzH0=; b=ArMx5GC8n7pdbaNlEenlDid65S9hLcFPg+nUTH
	f11F+jpR/50oRJCAJr3UaSztRIe+LJnaopero53fAmY2f4+GR13O4nhM8zLY3NfK
	P4Zxo1xT532Y47foUn3g5gMVfOmzJgF4Z7twW7HefYVgnb86gUtdQcRp+u19jTfV
	BVIrY6Xq94WFZQY2p41zVK5J6Im1BI8U231DGNUMS5DuMO19kKhx9kg7LTR13f8y
	P3PleCnsxer6l/HFo8gRIQdExmveotfBQ4/znObYO5+lf0GribRa7yYICHbmCc+C
	e9OgqwI9BXEcXPX7OS90my+52ATuGP3bEDzbUrWHPmWdO/Bw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnh41t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 04:28:05 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so417114b3a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 20:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797913685; x=1798518485; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2ym93YGaw6en99o+NeeD98/SVp+bYfoFweQl9LMnzH0=;
        b=HtCvJQTxkJpkZcVtXaIgAEZWdpWsYEUX3KZ5FuM+vz1vpCD+0uK+XWUDHdkcDF8HNk
         +rnSlCaUIZd6VkTPNCILTrmSluRqCbAphAUEaSu8RVoDuIjKkyTts91BIMuflEqC9qmu
         gipmEDYkEd1SU7B/tAT9oNcW/m/ixV8iJIRCv9ksjypmryiAFcB2TM10iU//SJx41yA0
         OQzX2GbnCwK7SivWXXw6pnPPNi6WyLQMfvs8RxU3EIXZbXgNixtEG0h7x2PQ6J6UeJyi
         Evx7FL/11HAKsc6YP1UZ5OcYynw28IdXwg3h5tvPvaIT/ijuJ1oFdJ+fJxEeG4Jnwq1T
         n6Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797913685; x=1798518485;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2ym93YGaw6en99o+NeeD98/SVp+bYfoFweQl9LMnzH0=;
        b=aLayupWM+M4jTbTEbjv/cRJ+vqsEw20B7ieGC1d663aRJlWxrz/2AJZS5LNp0hi9ub
         7y/sWBiiwuvCGxoH4TK0Tb2RYMiIlUf/Hn4MzFiP/sj3wr98Ka00CwwErr4mnicOpfWh
         Ddg4c5Na4Vy/7FDca4CyUyvn7vNBrp50jT2HI+KH2+Fmkaa7gdg2nOPkip8D9JCNJqCh
         Syyi1lAYHNPfxXp++4GTj5RBR52UCGUS330p+eKzhxmoxOjIZ+YVBHhwtCTCZW1va9xi
         9ybR7yBIAHbJKhZDNUA/k3EN/4IpDen29g47iyOHiKINldU53jkO+NiHd4dzyVzQtkWW
         zjSA==
X-Forwarded-Encrypted: i=1; AL+hErHJG1+Y25jVj9Xt4TVJolszD+tgxgKIFtc9AJSBWKGswtSOZ0Oql7dNnPniPRNuO79z+kQdH0T2ouFucPP8@vger.kernel.org
X-Gm-Message-State: AB4q+uGHJeI2GhpsYjvLF3mTinPb8031yVw1fWacVJyDmMGRbQvPf9im
	IUaLwTFp/sBsVXnfv4UXuZqKwOSOUv5VYHKjUebX/oGr4EvAky9zuj8tzntSypZB1R74YV2K9Hp
	+aZqhRa2zjWopmobTGIUeiKSIovcJrCa1L1EPeiF0ST/V50o/sDq2kc96lidM5iux5eHl
X-Gm-Gg: AZFdTZflBahojxrSTgpB1j1Q4/MoWOy8JPdaw+7MoiMf6z+qOpbxUFMCi2z2VzaOjas
	qG47fZhPLGFukpW07x39+pAU6o0zAEDi1RjacncVVpM3PXSKSOixXoEKOafCGwSCoZCLqw7jbNS
	Vem811qHg1aqd7iQFPUX4dCW8NCvrghVQ+7I1S4JULTN93pH2Y+R+3wNoTQtictO+3aWTy8Zw2F
	y3hkHXwPDNnDNuMiqDz7Ji6wmxwVOQRW1ZCrrj2MDjqw85siJ/w/do/6MeOmVYVYMi96HYhrVF9
	NP8Ngsrni/LWbPfJ6/0Ql+s2xLNBdOW/UseufbfEPyA/1u+MqXtkusYULF8NOd3oUuUbSoPyL0r
	tGSZnnhgTQ0VWsUJail0Y/9p15tGStJLQE4Rm2APglumfOVGzM3GrSXIbbyvuxeb6AuKEaCiTzL
	OF4NnzIsCiQv1mfb28
X-Received: by 2002:a05:6a00:2d89:b0:8df:49d8:9c9 with SMTP id d2e1a72fcca58-8f26fc37df0mr1284411b3a.31.1797913684999;
        Mon, 21 Dec 2026 20:28:04 -0800 (PST)
X-Received: by 2002:a05:6a00:2d89:b0:8df:49d8:9c9 with SMTP id d2e1a72fcca58-8f26fc37df0mr1284376b3a.31.1797913684330;
        Mon, 21 Dec 2026 20:28:04 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fba4sm7062759b3a.55.2026.12.21.20.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:28:03 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net v8 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Tue, 22 Dec 2026 12:27:22 +0800
Message-Id: <20261222-stmmac-safety-fixes-v8-0-b9c81659dd5d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACr8KWsC/32NwQ6CMBBEf8X0bAlbFIon/8N4KGUrNUK1W4iE8
 O8WvHggXjaZnZk3EyP0FomddhPzOFiyrotC7ndMN6q7Ibd11EykIgcBBafQtkpzUgbDyI19I/G
 iKgENlFUOwGLz6XE1YvHCOgzs+n1SX91Rh4W3xBpLwflx3R7yNfx3Zsh5yo1SgLU8CCPw7IiSV
 68e2rVtEs86NBS/KLmNKiIqk6WW6bHOMoQN1DzPHz/urucfAQAA
X-Change-ID: 20261217-stmmac-safety-fixes-7b91ef19b611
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
        bpf@vger.kernel.org, Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797913676; l=7129;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=QEXmMPxgit1ZBHlZjrqUy8R7DekUGQ7SqYpQ/Rqw+qw=;
 b=0Q0HtiCWFnxbazXgkubuEEEB5fb2Q2FsN6SLP19uEEfOZkZFOIlzMib0gY3a0s84r4G6LRq6p
 ivaiQFmodrNCgMreqDlhJPH6qvP3fqb5hPOEAJkUUA2Q+xf1GesEfH8
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-ORIG-GUID: cbzwitsQVo2emTT4l9Ufq4nqU7HoQ776
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b29fc55 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=CF3XPJomW-8aXntL3OwA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=2VI0MkxyNR6bbpdq8BZq:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxMyBTYWx0ZWRfXxeV/kn1Dt3Sz
 D9I6ztRiSMsKTEyPcZQ9uF6RqiYd8BL9iXc17FY5+OShR5/+8M+c/OKmuSejMm/sAWprA38wCd3
 hc3NSIG+3bR2R4/RtX89hFeOHC1tQRA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxMyBTYWx0ZWRfXwXaQeoQSu2za
 yTco8F8ETEZqs489DnlblWFILg+1263WusrefcqITlhTiZvfHJ82e0ZB0oIeH4zxBXhjgxyItZ7
 yerKvDBHiDYsjxsP0fTDcC0nTxjGfL5eB6qqMEbppCV5BAquK5MPdFg4VTzldK5AJF98iH0odsF
 4nrxjOeyGnP2tsz234NkUNnfwQWo8BeOxnR+0QTEYmQsxHHhWnMk8z3mSX7UvkcMLByVxMHpYeU
 r0x1++SEpke8D32ZjmX8JuGmGr9MbPpx08eHWOAy2f4Ke0DWadUCSLxnl+BsEN9tzHMB8Y8Ya3n
 ZUc7UxaxOhD8ArwyjVkN0o8HJdFCb40bC76kXKciAe6Vpa+9P0P+4p74dDdPLApnzxPh3gnPQlf
 vpzLHLs1igjwjmm7d4W7De7IBM37N5bWZbZw4Uwi4cyu5Ch3jXLzMOZ8ji9r2nwXybAEh/b5HUO
 yzY4FiIK2d+zFIiOcgg==
X-Proofpoint-GUID: cbzwitsQVo2emTT4l9Ufq4nqU7HoQ776
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220013

This series contains 2 patches, both fixing regressions introduced by
commit 5c2215167d12 ("net: stmmac: Add driver support for common safety
IRQ"), which added a dedicated sfty_irq line to the stmmac driver.

Patch 1 fixes a DMA soft reset hang in dwmac-qcom-ethqos. After a
functional safety error, stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts
down the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
The fix registers a pre_reset hook that enables SGMII TX-to-RX loopback
before each DMA reset, providing an internal clock reference independent
of the external PHY. The loopback is cleared on subsequent link start
via mac_finish(). This issue is reported from Qualcomm 8775 and 8255
devices when performing FuSa error injecting test.

Patch 2 fixes a watchdog crash on PREEMPT_RT kernels caused by an IRQ
storm on the dedicated safety IRQ line. The XGMAC MAC fault hardware
interrupt is enabled by default at power-on and stale status accumulates
during boot. When stmmac_open() registers the safety IRQ, the interrupt
fires immediately. On PREEMPT_RT, ifconfig is preempted repeatedly by the
safety IRQ handle looping through stmmac_global_err() ->
stmmac_reset_subtask() -> dev_close()/dev_open() again, leading to
RCU stalls and a watchdog crash. The fix masks all FuSa interrupt enables
and drains stale status registers in stmmac_hw_setup() before IRQ
registration, and re-enables them after link is established. This issue is
reported in Qualcomm 8797 device when performing device reboot loop test.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Changes in v8:
- Remove !stmmac_xdp_is_enabled(priv) guard in stmmac link down and up
  before doing safety configuration.
- Add target tree name in the subject.
- Link to v7: https://patch.msgid.link/20261218-stmmac-safety-fixes-v7-0-389c805d33e1@oss.qualcomm.com

Changes in v7:
- Use read-modify-write for XGMAC_MTL_ECC_CONTROL in both disable and
  enable paths to avoid clobbering unrelated control bits
- Remove safety_lock spinlock: in single-IRQ mode safety and DMA share
  the same IRQ, the lock adds overhead to every TX/RX interrupt; the
  drain/read race it protected against only risks missing one safety
  event which is acceptable
- Update commit message to accurately reflect all ABI changes: add
  missing hdmaee field, full list of new ethtool -S counters, XDP gate,
  and per-field safety_cfg gating; fix "zeroed safety_cfg" description
- No changes in patch 1, resent for completeness
- Link to v6: https://patch.msgid.link/20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com

Changes in v6:
- Rebase onto latest net tree
- Add Reviewed-by tag for patch 1
- Link to v5: https://patch.msgid.link/20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com

Changes in v5:
- All changes are in patch 2, no changes in patch 1, patch 1 got
  reviewed-by tag from Bartosz Golaszewski
- Update bits 16,17,18,20,21,22 in dwxgmac3_mtl_errors[]
- Add hdmaee to stmmac_safety_feature_cfg structure and guard HDMA ECC
  error enablement
- Skip safety configuration for stmmac_xdp
- Move safety_lock to its own cacheline
- Link to v4: https://patch.msgid.link/20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com

Changes in v4:
- Change in patch 1:
  1. Replace fix_soc_reset with a new pre_reset hook in
     plat_stmmacenet_data structure. And assign callback in the Qualcomm Ethqos
     glue driver. The glue driver previously called stmmac_do_callback() via
     fix_soc_reset, which is a core-internal macro not intended for platform
     drivers. The pre_reset callback now only performs pre-reset setup, leaving
     the DMA reset to the core.
  2. Call pre_reset in stmmac_reset().
- Change in patch 2:
  1. Add drain of MAC_DPP_FSM_INT_STATUS in dwmac5_safety_feat_config() when
     asp > 0x1
  2. Add early return in stmmac_safety_feat_interrupt() when !dma_cap.asp to
     skip spinlock acquisition on non-FuSa devices.
  3. Remove unbalanced phylink_stop() from irq_error: in __stmmac_open(),
     introduced by moving phylink_start() to after stmmac_request_irq().
  4. Move safety_lock next to sfty_irq in stmmac_priv structure.
- Link to v3: https://patch.msgid.link/20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com

Changes in v3:
- Update commit message for both patches with detail changes
- Add disable and drain logic for dwmac5_safety_feat_config()
- Add XGMAC_DCEIE back
- Add a IRQ-safe spinlock to serializing safety status registers
  accessing to avoid race between draining and hwirq safety reading
- Move safety config call before phylink_start() to avoid safety being
  re-enabled before IRQ registration.
- Link to v2: https://patch.msgid.link/20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com

Changes in v2:
- Rebase onto net incorporating commit ed3135d0881a ("net: stmmac: program
  the FSM timeout timer") and 9c9863f9b9f1 ("net: stmmac: re-enable on-chip
  parity checkers for XGMAC ASP 0x2")
- Change in patch 1:
  1. Call stmmac_do_callback() directly in qcom_ethqos_dma_reset() instead of
     dereferencing priv->hw->dma->reset
  2. Remove plat_dat->core_type check before assigning the fix_soc_reset
     callback
- Change in patch 2:
  1. Change error status clear to be based on RCWE
  2. Add mrxfee field to struct stmmac_safety_feature_cfg and guard
     XGMAC_RXFCEIE enable on mrxfee
  3. Disable MTL_ECC_CONTROL in the XGMAC safety disable path
  4. Enable MTL_ECC_CONTROL based on safety_cfg settings in the XGMAC safety
     enable path
  5. Add early return in dwmac4 safety config when safety_feat_cfg is non-NULL
     but all-zero
  6. Remove stmmac_safety_irq_configuration(); HW-level FuSa interrupt masking
     ensures no spurious IRQ fires before requesting irq
  7. Check asp in xgmac safety disable path, skip DPP/FSM settings if
     asp = 0x4 to align with enable path
- Link to v1: https://patch.msgid.link/20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com

---
Hongmei Xu (2):
      net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
      net: stmmac: fix MAC safety IRQ storm before handler registration

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    |  15 +++
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  39 +++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  10 ++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 135 +++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   3 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  53 +++++---
 include/linux/stmmac.h                             |  21 ++--
 7 files changed, 225 insertions(+), 51 deletions(-)
---
base-commit: 11c49aab69561fecbf7640c5e0bd6c5d74f5fa84
change-id: 20261217-stmmac-safety-fixes-7b91ef19b611

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

