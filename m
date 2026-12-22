Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942986;
	b=P+n6oZsebK3ClKYdXaq5wzvjKIchPqWTLPgg+jjUbIpogNG67lHHo2edIqg3GnjLYF55
	 IAZP6wz70R5TCj67F4UEbANd6Yzkop3iS2fRrnm8jvaUB6G995RVUDL9X2U3av9WkQZPR
	 zjaoQqreksuC3XiWmIlDkJFwM0+Z/S1wx4TaNJ0O7doVcmx+3gS623PZSxG63Z8yLsH/z
	 +6RQZT4evvmGYeEEELC/Q8Tj3dCGu1FC7fProy4dzCl3BxN/8kzxELZkeYf1g1LffU2bO
	 7BoY+2dcX/oTNc3K4aGXsPWQHgBmCTJGES2PxHIFeMNd7tVWG0Nsc0j/6n6bpMyTj4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942986;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xRMs+C22pnAshh54i1x+LK3GgK5Zgc+QhVOfxEBfJSQ=;
	b=nMtDNKWZ5riVCSYLKsH11yNRqlVzSoGZSfXzzz7h9YgG9mRpLSGtM5CxEbEvqcMsVJAN
	 x6zTe47u3fL5W3I89HzeGg9MHHmCD4nKFzLdOYZrR6dgny2xZSuz4mRR4HfwfkkMstlk+
	 m8+9RPsBrTipY/VexPfn1D+q1P9J3N08Xxr3xq2qpXoH7WZoiGQS6Y9qNfqweNATBfFUm
	 A5b5y4l3i+tqvX+z10CcxaPUZapQ6tBAPH4y2Jjx9LGbiLr4gnMVjV0hmSwG1L0FiQEd3
	 KjPhe9yipBqwTmdpJD5ePKsE479YxsijN9wI831ad1GPp6BjY9EjHKB1srkUus+YeSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yp7iwQoZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AE94h4Zq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 719D3606A333
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 719D3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yp7iwQoZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AE94h4Zq
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMCaMLL2646000
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:36:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xRMs+C22pnAshh54i1x+LK
	3GgK5Zgc+QhVOfxEBfJSQ=; b=Yp7iwQoZn2+Fs3yGC3mpPl9OCKQY8GKC3oIniE
	VEF1gMfVB11TaeCNiNmU96lW66DEIPadj3iNtGCf2cgXBjV4d6Gylve+Tx/YOf/c
	5EB8ndecnmd2m07RvE01OP6mPrB43lk6Ydo2KTwWyaLFIXCle+ea38jF0YiJE9f/
	iBVsRAC/W8SC+bBFe4wtIZLDROp9VE3DCnoinoHi3FMDIwAHxUYG9WEhjx9bUxrv
	BDyrcXGXjD1Wl8cC0zGv92381EaPBqHW/auQjhUSHTJSpUPn35hnoL0IlpvgzCem
	GwuPgkLmfFp5/AtbomxoCAwQI3uAgq83DmDgMVttsdtYShRQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc40n32-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:36:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9524f0b3854so176728885a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 04:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797942985; x=1798547785; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xRMs+C22pnAshh54i1x+LK3GgK5Zgc+QhVOfxEBfJSQ=;
        b=AE94h4Zqmv3aaJ2K3zSuGPDKOSsEvoMP/l1PDY62+EUQ70V7ZZERnD0oajrpx+ZzqP
         xbg4I9ojG6NAea57EKMXQqEvSZYNMccYE/5Yzbs7Qin0f8VMllehj9mmcZbXU1TMNZK0
         Weoho5EY4GCy54tew1bH8tzn3l91acoF8nnVsYV30FYVy3cYgWa/LAV0MBquWv2RHWln
         xIeMG7KcjgcksM074RN72O86VPg9ioLcvRdLCoE/nfxTe9UymZQ6nDpvNtFpvmEzXPw/
         Zyh4MksA+2BpsIl8pWpeP7PbhpVoarNeapv+wRnwFqUFeDpkqSLIVBNoECzNBim4wYrZ
         GV/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942985; x=1798547785;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xRMs+C22pnAshh54i1x+LK3GgK5Zgc+QhVOfxEBfJSQ=;
        b=IXSvUvyzlV9YCVNmPjXSyARSxolu5nTixflcF2sE5zLi5QQFxfEVdDhPCMIJFF97Ae
         mjSXnRzciDUeugtb1LNwH2qHsjFRJGOhPD6Sr688g6QrlNqWLSovyPioKB5Y6ebSaOVb
         xZ/2k+y5amOJjyTNkmdcwpRZQcMDtHm/b3fD6p7J9EdzzKKqNXqzOg8x8EEFUg9k4KJS
         SMsdeZhd4mGGn+t8Ubs3peDgprO703eTDLDwlUSndGGxfIWnGbl9rMAYts/MoXjZfzh6
         YHEjZfp83nc5cjSlEySgcvAbcdL30nva+puBVSg9qgescHDB/Ji0bPiZSDOoW1JosfSe
         MW4Q==
X-Forwarded-Encrypted: i=1; AL+hErHZBn+nN/s7bTlvbkw/CoQTXdt/bbmJmScDXX8ba/JI+2jODLGqE3o1GI4HmItxNDfIjFzkZcN3sc/q/6/W@vger.kernel.org
X-Gm-Message-State: AB4q+uHjfshQ421Mug/oYRSFvA8JI70M1exnX065v0RLAspqQgqQKwcU
	Kb+ZSz4lUxWU4FeLTZJ4xOHIHLXDY1lnF2kVcx0AsjhV5ngyUmLx5RpHhx/jWe38g04ErZeJOiy
	MPxQJWgIvfc1jdjp5cAvWOxpOMBlI+1UJF9dImGE5W/X3ezdzPpmwHU9jKlwNE+Xlt1GK
X-Gm-Gg: AZFdTZedGhnGdtOd5YRlZ9ZOslt3sAyLES8nmny3MMxO5FJxDn0GuJX9xOY9FX2o5AE
	zuViP1JzOU8j1hCLDBNtVWuF7s/OnL/IXMagzrwHECibB5NDeW7ngz3dkyqvA2H4lxzMt5CY12K
	8LRSXI4FFl+wbkEXdpeMDqE5Cy33bXYSR52R1FvkKM9tVce1zov3u4ZPWgnx/+zH3XoM2vOMbLI
	3H2xcqZFZysQ+pYqBCbl3QUT7RdCF80xEcdGvhL/ZA31HsCJfG2TiW4y57D0p7xOfI96Y7qsdog
	mkmoQbyL3GGf5Nl4BGL9skFVdcYZ7rH4Hj3MIAknvx9ZSqJ3jjNC11WgY1xdX6IErLmPLCOiwjR
	5jRHSzASHEvX7Smj9NPqEApPxRvO9j0yinBAjP6qurzx/zntdEQyhLkkLZnH/2bzHlOhJ/Bx+1+
	gTvwz2Px63VkT6xj9hhsC17kKVm3z8d0l5H9+QoNbptef4Y2Vp2m7EO5Ans46K4z/H1uwmGESz
X-Received: by 2002:a05:620a:2985:b0:94c:8f72:5c3c with SMTP id af79cd13be357-9562a7bde26mr331160585a.23.1797942984497;
        Tue, 22 Dec 2026 04:36:24 -0800 (PST)
X-Received: by 2002:a05:620a:2985:b0:94c:8f72:5c3c with SMTP id af79cd13be357-9562a7bde26mr331156585a.23.1797942984003;
        Tue, 22 Dec 2026 04:36:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c58b62a600sm1410100e87.13.2026.12.22.04.36.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:36:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/3] media: venus: fix video encoding on HFI 1xx and 3xx
Date: Tue, 22 Dec 2026 14:36:15 +0200
Message-Id: <20261222-venus-venc-v1-0-4ead6eabb812@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAL9uKmsC/02OQQrCMBBFr1JmbSAZkybpVcRFMp1oBKs2bRHEu
 5taF24GHvz5/72g8Ji5QNe8YOQll3wbKqhdA3QOw4lF7isDSmwVohILD3NZL4nWJuI9JW2shfp
 wHznl57fscNy4zPHCNK0Nv8TIj7muTFsMYigs6Ha95qmukpXORBsVqZBs0F4FSw6tSRIDRWf2r
 KU28G/XNaubdAp/bs77ViiOHrVvgzZ9tyAc3+8P4fLCgewAAAA=
X-Change-ID: 20261221-venus-venc-67fce3cf4577
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Mansur Alisha Shaik <mansur@codeaurora.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2268;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=T+O5jXZf9nCwwpEYTA/79Z3Wx2UmyCsXIpTe8pdGx2Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKm7BRrxtzh6FA0c6f70oiOqL7u0InmtgTT3sM
 TxnKyNzHvGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaypuwQAKCRCLPIo+Aiko
 1X/QB/9nrgb1gjjOuaIXpU/Aro9kk39OfRIZJ8oktdrAzYGx3+C4F82CogC2RwJ4ByJ8t4oz10g
 NM1zfa3pnGjAPi7g3CyqNLpc2B6gT4q/KBgrhYoR6YTLQ5LxrC3sbR9EEse6wL0Ie+iv8yw5QYq
 Q7/5xMgsTjhdrAnWrImWLU4es18qyX/gmxCamYOnNnu66J1ygZvm5kDJFj8gWgQarXSaMNvdFT5
 Rx6bwiBpti8A0fM0eeZ/Haa68GpbyP/ANreiXUeOdcIDBHusvkSmSBlskJu97YcmZv0bA5+8xOd
 ka5rjc0qF0997U9Vl1fyW+0r/ercsLhjOT6jkC8bW+t4fQGN
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: iBkrRNcTxu5T7_I7HxTYrW8sJzDMT1pp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfX94cv1Oj0cmUG
 cVPeVUfsVjlPYUp2Hcpfz+aTUdXYifA+vKxNZWfcscHBl4OM6iNUlee7h5uDZws/NLuQUaVo+N2
 ng3N/Vgr/OawXE/toxKAKPU6af4EYksRraomv90c8F0RsxoxP/zOzcKmwKbXbYxcbUK45EhdyQ8
 Ildb1mgXENLpPUAZyMMahPQf4n1tsrnF6h2DyWOKZ1dduhRogpCEjGrqO/P+0XsHe+Phey6LEj3
 s/0woRDbMqn0mWoDvOi+LV2CjU4bhzKQHX1tqetkcnsJ3Rb4vZsyBhYv/qKzesEUgTRHhHkd0e9
 TPsBYpFvlhBP+TE9YnAYyfMvfkp3ilCbZRaaybqsK5ia+FIXDhHJzpNIg5kEtU8UUv5D44ZUQsj
 im9Tm37OvI4qRVjLZHjStTb3AYLGuO283Nvd+QbeTd/kZ5TvSu1F+OmSDgSsQnl4630LxWuveak
 Mntzk79JO0ov1N1jSNQ==
X-Proofpoint-ORIG-GUID: iBkrRNcTxu5T7_I7HxTYrW8sJzDMT1pp
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2a6ec9 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Nu2s-lsgxeXg0J9_lKcA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfX4arb1rxIhxyK
 baHGHUOcXvCBiFEna9p03Q1wNd/qyEJnHJvP5964zw6xX7ckxeMFNjzAuXlQoBe751abvXmksGg
 GMQfh+GLWbBIKmVv/EgHxd78ZWjbl2o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220034

Video encoding does not work on the platforms using HFI 1xx and 3xx
(MSM8916, MSM8996 and SDM660). An H.264 encoder session cannot even be
started, and once that is fixed, encoding with GStreamer crashes the
firmware a few frames into the stream; on MSM8996 the following SMMU
faults can take the whole board down. Plain v4l2-ctl happens to avoid
the crash, which is why this went unnoticed.

Fix both problems, and close the runtime PM race in the encoder buffer
queueing path, the counterpart of the decoder fix in the MSM8996
decoding series.

Tested on DB410c (MSM8916), DB820c (MSM8996) and IFC6560 (SDA660, with
Venus enabled in DT): H.264, HEVC (MSM8996) and VP8 encoding with
GStreamer up to 1280x720, CREATE_BUFS while streaming and encoding after
a runtime suspend; the H.264 decoder conformance results are unchanged.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (3):
      media: venus: fix H.264 encoding on HFI 1xx and 3xx
      media: venus: refuse to add capture buffers while streaming in static mode
      media: venus: venc: hold a runtime PM reference while queueing buffers

 drivers/media/platform/qcom/venus/helpers.c  | 15 ++++++++++++
 drivers/media/platform/qcom/venus/helpers.h  |  2 ++
 drivers/media/platform/qcom/venus/hfi_cmds.c |  8 +++++++
 drivers/media/platform/qcom/venus/vdec.c     |  2 +-
 drivers/media/platform/qcom/venus/venc.c     | 34 +++++++---------------------
 5 files changed, 34 insertions(+), 27 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261221-venus-venc-67fce3cf4577
prerequisite-change-id: 20260812-venus-8996-1eb92496a45d:v2
prerequisite-patch-id: 09b7484ca9a91e527f68c53502d436a18eea9980
prerequisite-patch-id: 9931dcb1f643fb7e6430e038782fe9c5a42761ff
prerequisite-patch-id: cccc6333b48f2192a0e9f662893d831ec2b8692f
prerequisite-patch-id: d7085e8e68e72f593a493a4bb506046d8da31df5
prerequisite-patch-id: 95651c0a562474aa5e1e7fdc32451fea1fe9e7d9
prerequisite-patch-id: 79f7f3bd2e14ef020dcf80db7c621445e24957b4
prerequisite-patch-id: 3340f63b2a41a1d75f4ae09a7ed64c8d44fdd50e
prerequisite-patch-id: 24c414f2918b3c46002fc5aad2860c9485ee0a74

Best regards,
--  
With best wishes
Dmitry

