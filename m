Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194449;
	b=OKle1fzleFriakRUpegfF2M+3lLg5XNAr2UKkudoRH3FXyycqSMukgNsRjwYLXGlCWHj
	 DH6uv/eNpgHcwaw1W5k/EJmJgzJYVEwg1yV0ZHBSP1WGBLQ2SrvTdOan7LeKy2voya8K3
	 glBTj6EDNP39CwhFVNUDniqjEfiZiS0bBVJDRu5zUjzRxB2Ug8C2o5+2rYBkh3b7oBGbg
	 Q6YWAO0gC0/jPddFoUAugeJ3q05pz0ScuFQIL/Z0JxM4Xy+9zXQLbsGEDCz5ULa+FovRS
	 QHiiXbN2HMS/d+c4WVdHbi86uWtUuosVzBF/fNYx0w6aDT3rdQmSO43JQipnM5I8wPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194449;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=;
	b=fDfVc9mD2D8m/GY+OIHFKwhG0nA1UlcOi7rIzkSNBzkk0yOJoaM2A083onaiL+BV4Tch
	 xKe7NlCHJS2yBwAXFloHzl6cXVA2NHA6QlfdpF0zDTbXQuiFlXXE40a66lnsljOnJbZpG
	 MBk0+XMQE7lJP0y9zpYWbKBVbYyYNso4Ca87vLOg5btxzZ6s6ffa6tTJbKfOEH1KpscWS
	 roBBL3Usx9FV3gMygCe3XftuNJu69+mt+DDk8kQ79gMc/KY8BpAG3Y5kx274jkBEtq9pC
	 +P4HNTI2BUvYzew0S+jo5dyFWBRo7XOB2kjMQrpAS6ztILPGanqyLtyV8W1zcMTR9MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OqTqGx2D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7N8a7sz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CFB606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 10:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2CFB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OqTqGx2D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7N8a7sz
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP86CXK2620397
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 10:27:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=; b=OqTqGx2DLbvyt0c1
	raqw+W9Uz2UALewGIvg996rIYrUl+Aoiuz3x3vDzSeGZiI7v0C3WIpezhOO6xYLt
	u/HKvk10/zMY6s9VvuFHwiPKua6tMoPpj8wHDqZYqIAbZ3PM63eh39NI9h9MToEl
	fRUz+ePBv9KgzPUunOME5uzXzU29HwQ04j0Y+lYlMVn/ail/asZw/DD8DE+fAEa3
	TtHqaPMWnZRJ5M0mharSKynxecj6eYfj4+dQSNbgrHmhy6rhuIZMBoqgJ6JYOAy2
	B7s5J4VmTWrr4OZQCWtHXA+WPXZaeVrVSj+KU2HchM9vCN6Iqsegsf6nuQUwenUs
	GKNc6w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js8hfhuxj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 10:27:27 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbcb19c339so3293833a91.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 02:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798194446; x=1798799246; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=;
        b=i7N8a7sz3eo4BhsJeo65j8r1+TLsgWOwV/YUc85PdBWz1nLagkMxTH/j8gSZqRhvxJ
         Xetalg1Uw0mN+bf/iWZgXexsoyj+Cu1dLYfPohOKoiaYLLgRkxQX/5RYeIxPzPAr9nNo
         HrzNJpvgS9510HGthtdIcaRFyVDnKzKKCNmr6sZcWvTfImnHhX5ohY+KwE6PN88Nm6aR
         QnA3TX54NOrLF09rLLjnVjA/IWYxxn7YvtwxUsj1QTnYeInwSAoKIckKIwuJW+XN6qYG
         ckqOtJTlDUk8IVPsaKccZLpoVAP3l7GuDyLOccuFojAzFG30DB5dVOuaeh5GapdVgjIz
         osJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194446; x=1798799246;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=;
        b=mXB0lhPTOCRrTc4al24CpZMNmNPqZTpzFA1ECKMZx/auZlDkpoO3z6cSVt6kMjTMAX
         4njxoS3xlRR/Yv7TDWQIkG1XUHSs3uuOAn6sLw4/8Cr8Wh+44ZnjWD3eHEBUb3K/WPIv
         69Mk9GrwEb2o1MWDLWTCbYYCoEYijCF3IhNuF6EYx1d8vXOubnA8SWGPRlOU3vOmbApu
         3Qk52Dh2Gf/SEJGvlBrQSFmXYlnOLB1hgMo+lIdy7ME+FgA4gUqd6x9qqZNKKSi9WZvO
         ZBQBq+dBiaTD6O4egQY7D4fPRSM3rWbbYxGi+jHsfIL46Jjuhoc0n5WMFQG13I4OGK3w
         DWaw==
X-Forwarded-Encrypted: i=1; AL+hErEA6jzDzhevkUgIfKtF5SgCXcl0YK5C+pLlNFbtJwPZ4GBvIjYdXB0+4mmoJojMgVeWtLrJdr/cI4NEUie4@vger.kernel.org
X-Gm-Message-State: AB4q+uGdWmSG0V0nMjLi7ke5ESRqG4aEyF12Dj2wO4IhfTyV2iX31pLT
	ixvG5f7/LgewjvtfP8krzsbo9qMv/4SzZihWchcmhvCJ5YJCG4YQXwoZKzDkWVagyczGBGBnRP/
	aQvOodwME/vb4BKFrFKUVSzogB5boIXpcums7CDMLut9pkFG+47LlvWt/c9otsLQ40cWR
X-Gm-Gg: AZFdTZd17wYJ+kvlY+OS3ALRympTgLgL4e5/+0oSJ3I4rHLaLfJHbOOBTM6ymZkcb21
	Q3EjY2IIH9m9aUFNl93kG9RAcWTX5sKLr52dich6cXb2wJoH0p8sGs8WOEota31/q/RDVbGby7O
	ofVKqcx1DZ6gM0X9mXNq9Ui6wLyJ14m2DO8pf8PwtbVGMmohHqAdzpBTmLZcKIEECvegFTLxKAJ
	tBIaGi0GR33f2XHyRK5QQPkeAm0akG42qhyxQEbgc+N3YDZr4OYxm2i6X0FLhwOTcQYwWPTxJmw
	MkvWpBrxpPVEhREZ4L+RfoZxIUoEXL9YyzeiMlOD5mJmorJjfU/sR0JmBSHrWYsXnFbwX+o/fQt
	v7kznkxhiZr5UPrNEHLpYQpvmWeZh8fsK4IB1mmo7h5Bv8ZA0jqDRM4lyhHkjPMGw0PePjX/Mhc
	Se9j3QlFbqeNO2vQS0
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr9788194a91.55.1798194446344;
        Fri, 25 Dec 2026 02:27:26 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr9788185a91.55.1798194445839;
        Fri, 25 Dec 2026 02:27:25 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm18888483a91.8.2026.12.25.02.27.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:27:25 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 18:27:05 +0800
Subject: [PATCH net v9 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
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
Message-Id: <20261225-stmmac-safety-fixes-v9-1-5545d6eacf21@oss.qualcomm.com>
References: <20261225-stmmac-safety-fixes-v9-0-5545d6eacf21@oss.qualcomm.com>
In-Reply-To: <20261225-stmmac-safety-fixes-v9-0-5545d6eacf21@oss.qualcomm.com>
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
Cc: Choong Yong Liang <yong.liang.choong@linux.intel.com>,
        Wong Vee Khee <vee.khee.wong@linux.intel.com>,
        Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org, Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798194429; l=5583;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=JK94NhtHY4Gw+3qb5E3XqQLRhvdLAIZMss3EzqLoJ/I=;
 b=qCHPFDwJxAmN+qzTj8ApHcW74II8wk3hUAUQZuQ+OigPCi4L66wuhhIyo05CSNowezOzR65aL
 SMgFg8Zq9yeBsj99sfpV7qxrMMZkbBDWmqDxoMyH1sFKJyFmGznHkSa
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA0MSBTYWx0ZWRfXwRB54i3t3CqT
 N2KG4ZQsJEHMH8mptEhWKaDrdqX0Et/v4tc67SrP4cT5jVq47jhUHDJSudh545bjPO/+NUDayz6
 kBHReCLqQIUYDO5vxrnyFUgOHH8LQZg=
X-Authority-Analysis: v=2.4 cv=OI+yTiaB c=1 sm=1 tr=0 ts=6b2e450f cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=eiKkAcUCDHOdLUrZml4A:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: 8jbvpOsm1exrhwQPGiC6wrEymUhLuL7D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA0MSBTYWx0ZWRfX8iRQrQWAVBDQ
 ml48cqdeiLZnGKHlQZW1Yo7RFLOue3NnPQuig6VRCgbaVmTQt8xhvUS7X2PMSion25Jy0AODhHB
 t/5R1yeVN3Y705TmTEJ2x12BBSMyAfs42qwgBNN5alP2KPMr22yMoKZFXkJMrGWSirh0Q3Ryn2Z
 YKiAK5uLJFM8wCLQmKhPvagRxEOOGZbvK9iqTWUvSFwDwVTH1SXSzGQlKrTkJhM4Gezbp8ejZTx
 /00ETLb9fpeIrU+n8zqQ5AuOEYToWuMUEhlL4fAtDU5WkdWKkBcSkDy/juERGeZmN8r97M5NkZ3
 AJVjl3ObU2+DGtmAaSQKyetnmD2nn/p90YBo7MWysBJNAgRCYYEgCGtHEgXakHcjhiLGKdrCyVK
 ylM73+irqSP8x6bfcLvks18t55XENvzLHhteNgXptUqX8xth50PfD9sXAJxZiLo5dKEHJi1HNWq
 3uzG4xgKVfMJ3m2FRvA==
X-Proofpoint-ORIG-GUID: 8jbvpOsm1exrhwQPGiC6wrEymUhLuL7D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250041

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset fails.

Commit 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback
during DMA reset on sa8775p-ride-r3") fixed the DMA reset timeout seen
when the PHY gives no RX clock at reset time, by enabling the SGMII
TX-to-RX loopback before the DMA reset on needs_sgmii_loopback
platforms. However, it only enables the loopback at probe and on
runtime resume, through ethqos_clks_config(true). It does not cover a
dev_close()/dev_open() sequence with only a short gap in between, which
is what the safety error recovery does.

In the safety error recovery path, dev_close() and dev_open() run back to
back. stmmac_release() calls pm_runtime_put(), which only queues the
runtime suspend. stmmac_open() then calls pm_runtime_resume_and_get()
before that suspend has run, so the device is still active and the
resume callback is not invoked. The loopback therefore stays disabled
from the last mac_finish, and stmmac_reset() runs with neither the PHY
RX clock nor the loopback. The DMA reset bit never self-clears and the
reset times out. Any other path that reaches stmmac_reset() without a
runtime resume first while the PHY gives no RX clock is affected the same
way.

Add a new pre_reset hook to plat_stmmacenet_data. stmmac_reset() calls it
right before the DMA soft reset. The Qualcomm ETHQOS glue driver uses it
to enable the SGMII loopback and RGMII_CONFIG_FUNC_CLK_EN. The loopback
is still only enabled on needs_sgmii_loopback platforms in SGMII or
2500BASE-X mode, and ethqos_mac_finish_serdes() disables it again once
the link is configured. On the other compatibles the hook only sets
RGMII_CONFIG_FUNC_CLK_EN again. That bit is already set after probe and
nothing clears it, so this is harmless.

Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 18 ++++++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.c             |  3 +++
 include/linux/stmmac.h                                 |  1 +
 3 files changed, 22 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..7968b6445292 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,23 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
 	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
 }
 
+/* The DMA soft reset needs an RX clock. When the external PHY provides
+ * none (e.g. CDR not yet locked right after serdes_powerup()),
+ * needs_sgmii_loopback platforms rely on the SGMII TX-to-RX loopback.
+ * ethqos_mac_finish_serdes() disables the loopback and only a runtime
+ * resume enables it again, which a quick close/open does not go through.
+ * Enable it, together with the functional clock, before every DMA reset.
+ * On other platforms this only sets RGMII_CONFIG_FUNC_CLK_EN again.
+ */
+static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
+{
+	struct plat_stmmacenet_data *plat = priv->plat;
+	struct qcom_ethqos *ethqos = plat->bsp_priv;
+
+	qcom_ethqos_set_sgmii_loopback(ethqos, true);
+	ethqos_set_func_clk_en(ethqos);
+}
+
 static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 {
 	struct qcom_ethqos *ethqos = priv;
@@ -951,6 +968,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	plat_dat->pre_reset = qcom_ethqos_dma_pre_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index c0560109c90a..072358966460 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -102,6 +102,9 @@ int stmmac_reset(struct stmmac_priv *priv)
 	struct plat_stmmacenet_data *plat = priv->plat;
 	void __iomem *ioaddr = priv->ioaddr;
 
+	if (plat && plat->pre_reset)
+		plat->pre_reset(priv);
+
 	if (plat && plat->fix_soc_reset)
 		return plat->fix_soc_reset(priv);
 
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index a67f1f71eb28..d01ab35bc712 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -280,6 +280,7 @@ struct plat_stmmacenet_data {
 	void (*fix_mac_speed)(void *priv, phy_interface_t interface,
 			      int speed, unsigned int mode);
 	int (*fix_soc_reset)(struct stmmac_priv *priv);
+	void (*pre_reset)(struct stmmac_priv *priv);
 	int (*serdes_powerup)(struct net_device *ndev, void *priv);
 	void (*serdes_powerdown)(struct net_device *ndev, void *priv);
 	int (*mac_finish)(struct net_device *ndev,

-- 
2.34.1

