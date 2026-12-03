Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314269;
	b=sdg4fm76U+EasiiObw7KK083oja3wUDYOMWwQug3DI8gV3sLrm2CCUL+zUbN1Cz9wGAE
	 uZIuGEEYdLnlOsuHitRLsoSXVsjG2Jnzx80kFohjkr5dm36PcPd7s9VjSs5/GjzWXc8V4
	 abpnd9VYBhFvwQ3rPrsFDpv4ja31736DCtRkGbR/kMV0Ma+kXX/fg0Sn3Uts8Z4vkfUMa
	 zrn/kwcQ+gnNNU2xya9DFVT8CDcA01z3DnH6wNgFtGX7g2kfJKnJ4wmuGj9k/s2J2zE6y
	 WggdpA/OZWwWsvvuu5+INQO9WYWrxOaz5yO2sTx1UXYWjQ/3fKi9rhB04wdh50fS/OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4VBGEnrwjZU+Nq62m5JnuuutLPfK5pJRLcvsjsPqkkY=;
	b=0oZO4vMNjdmfZaFoPSHymn7w0AeqkV3rkNOWzDQyPU8H58fzLCOJ0JbeNVeZdrn1h/k9
	 hOW2nEVCQhW2Wpuo03IWr5CCJPwrBqy9s0H1xsDX7OxcF2wTD9RcQ8U9xnZJXxxq043My
	 vEOzEMJlRqW7FMAkmrO24A9KUKx8heOvM+wHkfvi9wNIkARE68TdTRPr6hAmr9tdgNg3T
	 COAabW+CV9K/5yoZe+tvFtSge3RSRxxEc7c9jPcAr66EWZuDJ8g2tbCVIa/pR/g4LO6Mi
	 YL9uizeb8MYcsESPY+HNWE8Zwe+LCEOfbP2OIfPGieWsGf7ePdPtHZd26iiu1qAdW/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KWC4Dygp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=II14T2GX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EDD1606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EDD1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KWC4Dygp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=II14T2GX
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmJfh165206
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 16:11:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4VBGEnrwjZU+Nq62m5Jnuu
	utLPfK5pJRLcvsjsPqkkY=; b=KWC4Dygp/zGXVoryeGbUbRGbmDfSyjOnh+YfPa
	KxiCWeXbsuF/f8BqO9HE0oaYpDsECkET6x3vKPzQUv7/UN2Scyybp97WXS7FHySX
	tCkrk4ShLCPM7+Ud7yEAI04G7/FtC5BxzAeCTuVdZlNmvIxnTlk9Kk2hyRumxMAE
	zsxLlEUIs3HSPUDDeSHEXr3ogN1jJ0FO/14SBV+OOL55u6ITRi+NcHu+UgX3D9xf
	/M4JJ5cYXoSp3NKpdBhpYEX2kAFBCvLHio6PSVFqqA9hHhLk/dWsmKngY0nIlyYc
	D7yowAL7b4dMPgV8CrHho0w5HeWYy8n2Cl0aiQTe4w+8iOow==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c9a6ta-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 16:11:08 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cde02b50dd6so848157a12.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796314268; x=1796919068; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4VBGEnrwjZU+Nq62m5JnuuutLPfK5pJRLcvsjsPqkkY=;
        b=II14T2GXwkYJDggz9nwDsDvdmWWqXdTDOZKpbA9pXzaq5FCQsZKuytTa2nwjbhgBmq
         YQOxD6fyVQs1Qq5dKEoF32ffPP27HaLVaGUub3oHViPOvF32BKHzZyEanv1AQdpvw4Bv
         BLHBUEcd8JpmxmsU3B1uNgR9a4a/yDnUbxDvVbR31VdTmkxxNH4Lb30GaWOxvXOROsY6
         JepXJPkSBDKb6DDVFLbDGW0LRTI9V+yzdnDQ/Fvxe/i88nI5Xr8DB6GsLx8EzBt7U/o8
         WwAF8RWg9BYOxar05NHAA/nSHOmwwec/VooFN+zQ5UpdgaXi7APkWiB2jIQFskrP7+0F
         uEJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314268; x=1796919068;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4VBGEnrwjZU+Nq62m5JnuuutLPfK5pJRLcvsjsPqkkY=;
        b=c7LzRCeivmNtktMjAk9El3IpWI8ZJ5xC1JSL/PmRl3ZeX5v1LMMwQZYFxL6YOzUYh2
         8gsk60iTC2G/XOUt5hWb87tUPJizTLhqEzmcnr901XB+cMKNef7Qw7WXDQQqFi0ol7LQ
         apVWUeJNmq6V5HrkugnWaZUx9/Mlw2RdHI2srOyYBAIxrfzyV778sFQ+5cOfd/tFdeDI
         TtA/q9xTi2vmnUx8mrcZZuLSKGwM7o4lbPeNCjnF5ZQBpMo5vvBZmnk/Xb2gFabB7zqI
         IY6BizXOKBbTS1GP0ED+oIVcbhdyriFoCxYZEYvyNABnvncD9VifdBwKmW9oFQtw/9ad
         Ox+Q==
X-Gm-Message-State: APuU4Z889iTes2z5XmO+kg+45TIV+LYj7/NWmntg6HS+/Xfso7Ee2kuy
	eDJXgUkGZKCj0bwugEYnaj+qMkvf/GKMrcpq3T4Ww17z5ccjmycT0gbJ2iniVZbY4rYpjnp7ENP
	v+8nI9l0W2doE+keYXZsY7nhLOc4Eh9lxoOY85bIbnbvhOxM7z40OwWX1zp+H1GFU2TnM
X-Gm-Gg: AZFdTZc/s7EulGbNGI6nOjeqLOkkNJ2beFrXN5OWLizR4T5VglzUi544X/uzTispEYs
	5bNy5OtX7x12Kb5P8iJc3hoUpscoCTayv04s9/zP8HWLwz+tgYxP1AWA+3RbfqDpDOI0M5Y8TJZ
	tYNkJ7nIh4IyusTSMkabI4Wpl8SU3GTmaI9z4X1edLqbc18PyjYuxAB2JS1tU8Y6SIjN0D1nn+K
	6Oa27KSABHtNvxT/HFgbj0KucsjHF6+01iZm4XGNB8bx9jnSAuXomC0/Dk/P1sHPellotYQNdvU
	LfGEP01h02bV778cYMonSeMM3haFKHySql0rJMfh0NZmQnypnYNwp5UF53wKyhd8GEi1T5oIVYi
	ESaw/WUgSbVTy1LnYPnRdXTcwTITseS0UiC+23pyjC/zb707fQR+TkxiQVtb23iUm9M+4fpKmcn
	eHDy+iBFhfjg==
X-Received: by 2002:a05:6a20:2446:b0:408:3e4b:799b with SMTP id adf61e73a8af0-413f7376e56mr2083603637.20.1796314267817;
        Thu, 03 Dec 2026 08:11:07 -0800 (PST)
X-Received: by 2002:a05:6a20:2446:b0:408:3e4b:799b with SMTP id adf61e73a8af0-413f7376e56mr2083575637.20.1796314267341;
        Thu, 03 Dec 2026 08:11:07 -0800 (PST)
Received: from hu-vishsant-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm25011676b3a.36.2026.12.03.08.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:11:06 -0800 (PST)
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Subject: [PATCH net-next 0/3] net: wwan: qcom_bam_dmux: Add QMAP support
Date: Thu, 03 Dec 2026 21:40:51 +0530
Message-Id: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIuUEWsC/x3MzQ5FMBBA4VeRWZtEG9ffq4hFMcMsWrRIE/Hum
 rv8Fuc8EMgLBeiyBzzdEmRzCSrPYFqNWwhlTgZd6ErpQuExbRZHY3G2V8TDmh2rpm655rL5MUM
 Kd08s8T/twdGJjuIJw/t+0o1/Pm4AAAA=
X-Change-ID: 20261201-qcom-bam-dmux-qmap-6879f7f485ff
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796314262; l=1628;
 i=vishnu.santhosh@oss.qualcomm.com; s=20251203; h=from:subject:message-id;
 bh=BD6aIzsmX588R5LcIT5+i7sgty9xhc7ZZ3YJfgxAFRM=;
 b=izA5LxWXTwEx8+qGQXm0sdX5QCNbCPQ/bQipF1QJkNVfQQ1fs1gRlWJTSJpvMY0M5ksHLRd56
 857Jyp5Q74MBTPQ582I0XV46HSoCG21OVkQepLoMFBAMATIGKkyoIdt
X-Developer-Key: i=vishnu.santhosh@oss.qualcomm.com; a=ed25519;
 pk=G8/AJPecB1feGI7wxArGWGN0PPGQS0GUaD4THQCbdis=
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b11949c cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=b1Mqds1u8HVsHpZKM9oA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: vuHBAB2TVRt4i9-D1rvzk0N6XM5-lQpI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX0kIbj+WrBO+b
 u+t5uoKqhto/0+fLuckzINtFhE6l5F5VyhEdbg5FDlU6pVpX4phocEOHlCwB9GJ3/eF72/xcYKI
 GRA6bFGVMRK9yoOhhSro23nXahB+hWNx6H9ZyzQS5NlVuEhm7ZrakvHEY/P4iTUQO00ySXCQ5FP
 GjdZW04hg01oybuFWBAKqSwpLLxsacwtGoLOVc/EGJKNV2ZCsgMwzhnPezF7IJd6qXsCD/GfRqj
 w+QMVZfHB5Nt620bj7d/VWFzDyeABRhAU4guW1ft9rAhajyZyqN+jmOKelG0W1tFSzc1UDQfyvu
 5Uey+SHDhqW32OFqRLAHPk6OOWZXfA/fc65WIFopb6BOFV4y6LJZ8WaQUdb2x5RPtQ8oHDK3+43
 884xehpdIHg+NBUl1vcyca9xtb1zt1znB8wiY/FpzK/oibMCZKpI2CQDrVJWKCT2lOpqMDZ8hT7
 meW3h5ZUHdwGSRIPTxQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX4x1poJ5MLEgY
 g7uwlriA9H1LzEm1PEYNAaRZeFpRpyHeMjmlMnFPvztjSX5KlUdyFIgKKSmas9bxrx7MKo+x9Gx
 Qsq7LL864ty8EUHcD6IHAbzhr3IG+jY=
X-Proofpoint-GUID: vuHBAB2TVRt4i9-D1rvzk0N6XM5-lQpI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030064

Newer modem firmware supports QMAP as an additional multiplexing layer
on top of BAM-DMUX. QMAP is handled by the rmnet driver on top of the
BAM-DMUX network interfaces, and allows multiple data connections over
a single BAM-DMUX channel.

Two changes are needed in BAM-DMUX for this:

- With QMAP, the modem sets the length in the header of DATA packets to
  0xffff, which means the payload covers the rest of the DMA transfer.
  The BAM DMA driver does not report the size of completed RX transfers
  today. Patch 1 reports it as residue through callback_result, and
  patch 2 uses it in BAM-DMUX.
- The modem only uses QMAP on a channel if the OPEN command it receives
  has the QMAP signal bit set. Patch 3 sets the bit if the modem set it
  in its own OPEN command.

Patch 2 depends on patch 1. Vinod, if you are fine with patch 1, could
you ack it so that the series can go through net-next?

Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
---
Vishnu Santhosh (3):
      dmaengine: qcom: bam_dma: report residue for completed RX transfers
      net: wwan: qcom_bam_dmux: use DMA transfer size for RX packets
      net: wwan: qcom_bam_dmux: enable QMAP if supported by the modem

 drivers/dma/qcom/bam_dma.c       | 53 ++++++++++++++++++++++++++++++++++++++++
 drivers/net/wwan/qcom_bam_dmux.c | 50 ++++++++++++++++++++++++++++++-------
 2 files changed, 94 insertions(+), 9 deletions(-)
---
base-commit: 34d30f9e1f2d8cb25c12ae48572143411a6d278b
change-id: 20261201-qcom-bam-dmux-qmap-6879f7f485ff

Best regards,
-- 
Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>

