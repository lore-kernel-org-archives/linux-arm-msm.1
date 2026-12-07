Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645581;
	b=BErNwfWyQgsu/ekCa38fubnM9i0arqkgUhJByvs4yurfeyTpjbf5FVcX2PntABkC6YpJ
	 NwdmV465KaRaQaLzSnA3Ij9/HKr5b4qtVWJaDW+9rrykYcaZ8AQXn/9+tw1tl3iwFQemo
	 94w4YdCWXaiLb8YheR2xDUx66Ye7LsugybxMLJd4tuxK1c/1Qy8j30Vth9BLoVjYPq/EL
	 o5EkyoJVuVHzQqOh8ZzoRJ6CkWUpHfe2vWJhtd2yFBNd6JyJsz+3kF1rhH0jpXZ4+olP+
	 dxc9QBjpgVHGBCFrjSDhRSKHJHvZ7yLiAQhAh4Q6UzFo++ojs69f0AlFwm1MM3Ex/hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645581;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ab3jc8vLZ3YA/KDW7x1hVbyNs4DT3po2vxVU+VNIWuE=;
	b=tXk6FAcHaO4qDNB92IxlbopIM0kaUuhyqHAxWZLp5Iipak0SzELsVE//R9p4dBXjsaGR
	 IF+xrj0PbyaHyFrsRTCDbks4k9eZ85iv3plI4E/zsYh6mRIMUBYJrGvEcIYa9V8NDhhXd
	 2Su83IzfOQiGbZpSRd5oVfcUn/9zRYxhkD2t+hpUxQLW765si0wd78RM1wwLaoHIktRn6
	 AGweXPxQ4Y6QXFrxeeKSNvfgvjYLQMchJE6GP+rsbukuGIUEYxdaMvuUfLtqpP/+0+a6K
	 rwA6wNAj5cdn59F4wqmqYaT4UlhocRvkUHxyzSRk7ySZ38F33KsasNFgoAE4iqZQeMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fIvCeGdZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hv8P5MeR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB5F606A321
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB5F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fIvCeGdZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hv8P5MeR
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ0hX070670
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 12:13:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ab3jc8vLZ3YA/KDW7x1hVb
	yNs4DT3po2vxVU+VNIWuE=; b=fIvCeGdZtzFRvomusXxkqQIa2lGnS9UaVd497A
	SnF3x9UxZxE2/J10hi7i8I9anGV1A/ocjs/cJyjosxnUabchKVEJWgwjSBFCFjeq
	OZuBIG8fPhQkVZj9e8+pD2DxNe9IUf7HEovvgTSwhC1gcFLwFpf6KTpenNqzN52Q
	gaVURDas3pIyKa0UTbiN5+BDKarA9F5fyqQmiXUSWMzGZHwWQra7zbyGToCDsaaq
	S/YBwZGcOVU27OapagVHVRmniFScqWpxzpD/lU5kRbur+ClbfHLXJXTBdZLv58s4
	sGOB5lVvsqHBQyVhBbyQy3q7FpW2r4LbM43wX+AEl9od+LZA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8gr6y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:12:59 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so2281558a91.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645579; x=1797250379; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ab3jc8vLZ3YA/KDW7x1hVbyNs4DT3po2vxVU+VNIWuE=;
        b=Hv8P5MeRfRY43Z+ce8f/FrxwbU7byOIK2OtDfk/Go5xYjZo4OWNXrhF1SwgjhFlkqA
         Jb3WbQuLiRXqEGGK6G0/4g/0JJyHq+XGpLDhNzvi8cf+CanlgiEczwMCI4Z62n99jgTt
         Jf0tvsiYd3Gh1MkYpmDgn3r4WYyzy7laWH/1BRv/4l4MkWl0MV3iXPl8kOkA74WS1JMo
         fikfQ6pe0tw02nNEiBI0LG4bOuZDwx5voqbKXVJhzknPyJ6qboUZamxp2CByxa6AGnxi
         cCsjM0YEhzMIOd0M4rtScyfR2X5wEaHL9QXlReZ8JPGQe4KCXMtXegBlOfiI38C6B4JW
         cNOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645579; x=1797250379;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ab3jc8vLZ3YA/KDW7x1hVbyNs4DT3po2vxVU+VNIWuE=;
        b=UQhx+4aWos6mTX93dQoAKLdzRWHtK3ai3Trs5p3ZfTHQ5uerBZBGxrvTMvavhwqI4x
         UTxVE6pdhH+8nRJ3KVJcFca2VzqNOLIxIq3g8l0g6nqwyYTWM9R51RjqyihFbztiVjDE
         9DvHhW1GifbZwul3z3Ty+LyQ9w6ygIpIyCrlK4iUkA/et9oZZ2L8sxDOw4+fe48cEHds
         QKa6RiwOevOoboYEpbdgfzW/deluz2ThkdTSBRDx/j6GIEe4qiG+QoV3tdLvNXYGWe8l
         1M98K7SGaKh0XAFke+VHH7E6GTO12ed5Jvc+yj9SG7L6CmA1adJqJbWw1x0Ue20Wkz+a
         CmaQ==
X-Forwarded-Encrypted: i=1; AL+hErG4aNnfSloqXMOqbFDodkUgFA6+6nBWAO5gs9xU7in8je+RaH5WbcZSdCn60zRFkD3EEQKp5wbpzAG5yBuo@vger.kernel.org
X-Gm-Message-State: AB4q+uFGp5+pvVca578VSaxK+PdOz486jE0MJ7GTazMWFmJD59gV0BIR
	5DoBm1jzIapgjJPlc78obXMiPuIhOv4dvBoSfALxxs/seUL8SrK82ikFa4S/4a1OZ5dRKKQ8Zz2
	W2PAZsiqZgW4IPIT7rmkFgXxAZDO1plsaKzSx02jt8R96MAmRFlKQbxL//N9KEV/dxUzn
X-Gm-Gg: AZFdTZeXfD5r89nsBd/tNRyaKLNqxJBPTAnLNXTa8hM2Cq3rLS9HtUjBxTRs4Py4/Yo
	m3KcENhM2AW5McAVxpBCanlYj7OiZZklMIDQbT6+o+P38IcKFaDr450zuvhgMbzwYrKp43a6BVF
	HuZuM1y000ecyp2TpvCG0OPDVTjZEJEOkJpd4xCwWnM7mgn28MOjYmqSdXIIAnrKYBG23oCZtvI
	eKQsLJjUrR5wEHFdLRigCBonol+5vlQ0oU5Z5HC8kBb1mbIUCRJlBT3RKzBL3ujRmfjtxoQ4zY6
	Gs4sHpwTPniYC8PcJ/imskFO3KBLJwmITV4+0sdUtlPkp7ADo+J2VQy3G1LMtK+ZbLRhb7/ELgy
	HiffzM7tIv5wQOXWcLa0tPNMwYJMWD15mjkaF4ha/uIMslelOlzPPiAwIyp0tu3XIO3TsSYTU9A
	VXmSutTV6zbfGLB567uyXTgLCYo/6azsAX
X-Received: by 2002:a17:90b:3d8d:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b5e0603ab7mr8234673a91.19.1796645579286;
        Mon, 07 Dec 2026 04:12:59 -0800 (PST)
X-Received: by 2002:a17:90b:3d8d:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b5e0603ab7mr8234637a91.19.1796645578727;
        Mon, 07 Dec 2026 04:12:58 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm6416983a91.0.2026.12.07.04.12.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:12:58 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net 0/2] net: stmmac: Fix regressions from dedicated safety
 IRQ support
Date: Mon, 07 Dec 2026 20:12:45 +0800
Message-Id: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAL2iFmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKFbnJiWWlIZn5ZZoWuclmRgbJhkkGZqYakE1FBQlAoUBhsWrZSXWqI
 UCxEsLk3KSk0uARmjVFsLAPwmTvtzAAAA
X-Change-ID: 20261202-safety_fix-3fb031b0f589
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796645573; l=2324;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=2YxtjM7oe0az8mLeFDqn1cYxP3H66ZsMd0rYGZZkyUA=;
 b=3HplnLgKLXPA2mFBATInRMHRf8i3bHBtktbh8AjObsOHVzI4MiZkzZFCOhzPfVkGxOJXtoZx+
 /WhT1ajzi02CwHgH8X3iLUAk75Z9hCByi80bxConONzo69LDaf2eGi1
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX5J7CQ/LcA0eo
 AufXAc7CI0qWTVcRU0SnL5BB3prYZwvjRd7BT5VaI18noiTYHX6WXNjq98zKx09+uXJB+PhoWhO
 iL6jCCRfZxUjH1svoMjJrPS4LebOoz4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX/nocxG5rRmfu
 QsFUYushhpvu/aYkv+gYCuRktf4tBaGQE5RkdIvAlMnGKfHO9qe5bn//7bZiO7zaZ8fDzbGiOHd
 PbO+QGwXx8vR7FcuvzmbPFAOdYz5aHJdQo8vcglPtObQeuPzvQHZGflWwqy0QvuOUaww4S8TxN9
 rPTy/eR2xLWXLX16Y0O/6rq6tmeut6TF8YIU/y67rJfsyW7fdpJpwSgbHokhaugKIA9Zo+UehmE
 70G7h8xlZkPsPnR+GZiW+FyNt4hhg/2QqajddZN1oN27VEPR0KUFAcsN4sWC2EoZvhThG2/+ijt
 B+MlRl+dB4xmBgc1tujx/TOlPKP8UMcXxLumMyDM5bf8SmWPQOU1Dw4167mEUAKenRoaK4yMgwm
 WQOZyEZUwQwpacOMv+TVJamCDPKb2tBJLghr4fm5PNNw75qpcMSIgOW9UoVp8AtotGTvuOFQQzd
 nd/IxZkIMzsa/ByEypQ==
X-Proofpoint-GUID: vjIb5GN3gNoYmrTsu8wXDg5hXzIibgjH
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16a2cc cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=IYjJZdVcGDzRIidVkBsA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: vjIb5GN3gNoYmrTsu8wXDg5hXzIibgjH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1011 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070038

This series contains 2 patches, both fixing regressions introduced by commit
5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ"), which
added a dedicated sfty_irq line to the stmmac driver.

Patch 1 fixes a DMA soft reset hang in dwmac-qcom-ethqos. After a functional
safety error (TXUES), stmmac_reset_subtask() performs dev_close()/dev_open().
During dev_close(), serdes_powerdown() shuts down the SerDes. When dev_open()
calls stmmac_reset() shortly after serdes_powerup(), the external PHY has not
yet recovered its CDR lock, so the GMAC4 RX clock domain has no clock and the
DMA soft reset hangs. The fix registers a fix_soc_reset hook that enables SGMII
TX-to-RX loopback before each DMA reset, providing an internal clock reference
independent of the external PHY. The loopback is cleared on subsequent link-up
via mac_finish().

Patch 2 fixes a watchdog crash on PREEMPT_RT kernels caused by an IRQ storm on
the dedicated safety IRQ line. The XGMAC MAC fault hardware interrupt is
enabled by default at power-on and stale status accumulates during boot. When
stmmac_open() registers the safety IRQ, the interrupt fires immediately. On
PREEMPT_RT, ifconfig is preempted repeatedly by the safety IRQ handler looping
through stmmac_global_err() -> stmmac_reset_subtask() -> dev_close()/dev_open()
again, leading to RCU stalls and a watchdog crash. The fix masks all FuSa
interrupt enables and drains stale status registers in stmmac_hw_setup() before
IRQ registration, then keeps the safety IRQ disabled via disable_irq() until
link up.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Hongmei Xu (2):
      net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
      net: stmmac: fix MAC safety IRQ storm before handler registration

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 21 ++++++
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  1 +
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 86 ++++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 56 ++++++++++----
 4 files changed, 136 insertions(+), 28 deletions(-)
---
base-commit: 19c484e12ed269c1ce734f049cc5ccf12cb93a20
change-id: 20261202-safety_fix-3fb031b0f589

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

