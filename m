Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844312;
	b=iz+BD9WFvW4pVmiSsP154JK1UGlua6haGl1keyLR+mM7JK7vqObMrg1jZAzOCKcanTdH
	 aPnZElKgoC8xrc4wDwEj8aCjbnZNbeRzUkVMn2XO2Ua0dp/wDddmWcihDCNzN1I8+bQ4X
	 0RacJMeKOO92EGIodO80R7OO9DNhS1yOYDfXex3hHCr5ETezLQPnz9BnTALvGoug41xtG
	 b4ff6LwVH7UnXbU8fq+z83xEQY++4XRedDHlSaRsQ44NGzYClqXdxzOWc7z7pMFNC1B9H
	 vosDz94zpl6t8dF/LSEXYxq2W4K6+SMBDDOhe1/MTSZOrGw0zu38Abz0jGaVKXhIejQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FMTMtdgg9boP7EJ3u4v4vOV0Q8qPIv0721y35nbdR78=;
	b=P9PkXIJwKcX/WpMtM/MAvHcVY2NzarfynrSHCfeFslmfvxBUVs+MmicFG+6jpZWDjwSa
	 IqE1pA/ENuOcEp/csUi3Wc6OH+Q1dGyzZRXywRWb4GC9XJ14TkmyKEY/PH826TfW2dzug
	 72LIPGxyYEwlR8p/HDpb0u9UqSl7428aNBqrOOjH1SNWL7CjH+W8mqXmP7PvVRtwpW/TZ
	 z7kjgkLicodfLOVBmxC3vv+lNBPRccWn5HI+j3ok2MEP348nlQ58CXr/v+79JC+dN4Kon
	 CTERrjKcNbhNLEDiXrNRPbqFckcavZbUiOJuWkiJ0aN4oTWc2SFYOLA85V9S91a3EaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ff0JHgYs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hf/qBk3s";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD55A606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 19:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD55A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ff0JHgYs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hf/qBk3s
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9I8PQ3513623
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 19:25:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=FMTMtdgg9boP7EJ3u4v4vOV0Q8qPIv0721y
	35nbdR78=; b=Ff0JHgYsB1ptGU0n0IGPTttIt2R64k8hpsPHLOBsSoJkAmWV+qs
	iEfbse1jwri2Lpq8Pqg7I38/OaEPTEiex07IJGXqTnIh9WHvOFDY/TXIJlHLWm8a
	g9QAD5iEtz0xBFqCA3fxLUitDeEwXG/b288G+m2IFBVnpfmKQMYv61GQpphhhd1F
	BqWMBbHQXSMFYXoUM0YZXFCqlb6omZpeTGBn+WqGIn6VcCD1Zlk3IAIaHbmySdC1
	NPX3xE/P6cb2T0o4Ekjx6aL9hhA/QRs7EzXO5bWBfeiWjOujvrUb8swRj8l+WjnX
	AKpkM+YVodfcTMS/0CMJRRU9+aQtOCqkiag==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k0a9v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 19:25:10 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so1589021b3a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844309; x=1797449109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FMTMtdgg9boP7EJ3u4v4vOV0Q8qPIv0721y35nbdR78=;
        b=hf/qBk3sSwOiL2/Nre7iAuthXtA5H0VuEhyfE5UcnfCJki/g/CfaJLfSMLoDCvBXjy
         YsEc4r3r4ADcKZDhe2/FLOCT5EMUPpc4CaLxLbmI7CC9A5LmK1MRWAUrtZoTkaeekpZi
         orBZBAMMjMHqI12Lzz5CXfTUM4hwDEy5Ujfg+peACtu22obB6/RQ37p9lt8VDA2V9ZXw
         cnGqxoz5rK1weKwFSoAeYo3H4T9Icid/9NvISu/u4ie5PBR9dfgV4Av8vJ2bfhwemLtQ
         zG+sHusmsiIlZzBw18MIz0zAikBg7AZ/gCFPJrA9xkzUsWp+zmZxcddb9TQZ3bWxT1EF
         oSOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844309; x=1797449109;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FMTMtdgg9boP7EJ3u4v4vOV0Q8qPIv0721y35nbdR78=;
        b=ce7NuRdcc7W3uiRo3MJq5UyjyASWkAIhzaiMwCsi+wOc2Kw+d5BJWYVHSONg7OCUCx
         WR+hB48nMBjA4ywWMWO7AlL2gTNUALKro2mmwYXmh2yolnKVu6nauUnMWUdfSGEERQEn
         66k4ijZ01nQyts0FWlGj0X8AvwJVnyGVnuVH59IXZRV01cuh1L+bZ8fbGysjSEMTNqL+
         GincF1doe0hwrl5Z2dmFj4HhVfN6Dr+xmGAKlXLbsG/6NdqiK9LXcle9d8/p4zMUh8CK
         4CU7wruSemqpBrsGXej9vApq7FUmcpCeYV3vgPhWrrYylLi3GB7p7Le5Le5AOKrs2RXt
         itww==
X-Forwarded-Encrypted: i=1; AL+hErFgmkXWhLuy+hCpNXW0iNnZs+5P6WSqhWLgilSD2fEqGOV2h/yt2XkRjkxzJ6uQiMrQbsOJw7BK/lwWsgwl@vger.kernel.org
X-Gm-Message-State: AB4q+uGxjhBZGiEzJ6GtAFh6CthDAZK1fSOk+6CiAB/40ZZ+fVdpmYiA
	wSAAkptPx32p6ijxSIqDOcuQkcUPqxLPVDmuM86cSeapEAU2U8nCkcdszml53IgyQwcVNW/JDGq
	rKor3C7cdOXa4xmMJHzeRn2E/sELmaHVOZGhXDw6N9xfcxRbLrUnkDODPzvCqNeuaLKfa
X-Gm-Gg: AZFdTZfmq+ALjZ0mh2GMXseKDq1xScnlBxJwhu2kucTJZMvuVfyp4r6YBC9yt/fAgKi
	eoedWTDZzaJvW4C2N550gML0kGpQDL1ZP3afRnGJAWvow2fyIOK3zK7CcTkxPdVyf903Pg48T10
	uAd8OfuznuuI5yq1FRWfz5qbjNrPLv70qfFek2yjE/bkDO7/IwPc3/aWP7nTKdb3kzHagLoyIEs
	hGNMD3v9wZ0MoEIW1je+3F6ZA7hYDi4ijWjWZ/sBRCxcoOAqfB+OCb9cYeXfE3aXefk6/bxOXUd
	wEtmiX+ZlyzfGtR4QtVix+iq4TErnqagt2NLwFt/eLjeMxCKHYUcSLag8E3VP2UFUUg0QoWL+ie
	mINpde7km/lk/jRoPR/OrGkQhDnzgy9RxznS5onkLdYhEycXShyGqfSpzcSUCGVHV+uzwEQUIvy
	xT
X-Received: by 2002:a17:90b:6cf:b0:3b7:e56e:49b3 with SMTP id 98e67ed59e1d1-3b86f504d87mr3925208a91.25.1796844309446;
        Wed, 09 Dec 2026 11:25:09 -0800 (PST)
X-Received: by 2002:a17:90b:6cf:b0:3b7:e56e:49b3 with SMTP id 98e67ed59e1d1-3b86f504d87mr3925165a91.25.1796844308823;
        Wed, 09 Dec 2026 11:25:08 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.24.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:08 -0800 (PST)
From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        "Bryan O'Donoghue" <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: [PATCH v4 0/9] Migrate PAS clients to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:42 +0530
Message-ID: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: qP8jxEKmnyVz63V2_zgs7yU2wQ6Hlt3U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX6Oz3JUZhEFhl
 6eQmyiXDATI2hK9/jeVZ+OQNYGLuS89BAzk+1ggGFJc+2yIuNyM8gEfccyYxKsMx8u/FaNvpLH9
 ZGArjWUjcfQXooUGmqmrQLus2sgTCjM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX8PhZVYniDWqa
 9HYf2u7WjGduT5C3JXw6WT5pNaQz3S7Cqs4EgVaIdoHSIzHfvDBHHoarkp8UF/1kvDyi5cj5AXx
 hHoKUyhqRPF/Mdz2+MjHb7LHE1MVJaoMwN7BowOxfAFsWOFzvio/5rZxnJrIK4dbfUQ10JHVGpN
 ACONEvC6XMiXZo81edul8RZEnxRd7mQkjYhlB7BAINXutcY3TR3CxmeA1Xe2s/mDCxemf60g+Ou
 AQ/c0n6X40+bgRxkfk5m+Uj4pQZDvEKIOzv4pz0k7J7InygSMOOjV/YS61vuVUinET9/oinuLDl
 lgcSZ6eQFLvhhl4drr8M5a3847Kt7JRHf4FBXcx9HuVzp3qy6Xv6Er61KEQP/wguo20WdMfwNCd
 f/utolhmGahIm8hJ4p6T9MkOBibCU7KTU0A20QdYuSc2pZ0GmvX9Jpxp+sZOI5KL4pn0lvJVPfi
 I8KqmTAJtvv5PTPnmKw==
X-Proofpoint-ORIG-GUID: qP8jxEKmnyVz63V2_zgs7yU2wQ6Hlt3U
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b19ab16 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=HLFs0uR_R7ZgEvxmAyIA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090073

In preparation to remove qcom_mdt_load() and qcom_pas_auth_and_reset()
public function, migrate every user to the new PAS context-aware API
qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset().

This series migrates every remaining caller of the deprecated APIs
(qcom_wcnss, adreno zap shader, iris, venus, IPA, ath12k) and then
removes qcom_mdt_load() and qcom_pas_auth_and_reset() entirely.

Requesting the Ack from subsystem owners to get this series merge
through Bjorn's tree.

Changes in v4:
 - Addressed Sasiko comments and added new R-b tags.
 -  Link to v3: https://lore.kernel.org/lkml/20261116162148.2864501-1-mukesh.ojha@oss.qualcomm.com/

Changes in v3:
 - Added Acked by tag.
 - Fixed build warning.
 - Link to v2: https://lore.kernel.org/lkml/20261113185009.157893-1-mukesh.ojha@oss.qualcomm.com/

Changes in v2:
 - Addressed Sasiko comments.
 - Addressed Alex comment and added 1/9 as new patch in this
   series and use the  API to other patches.
 - Commit description change.
 - Link to v1: https://lore.kernel.org/lkml/20260925155737.4161358-1-mukesh.ojha@oss.qualcomm.com/

Mukesh Ojha (9):
  firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated
    context
  remoteproc: qcom_wcnss: migrate to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  drm/msm/adreno: migrate zap shader loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  media: iris: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  media: venus: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  net: ipa: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  wifi: ath12k: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  soc: qcom: mdt_loader: remove qcom_mdt_load()
  firmware: qcom: pas: remove qcom_pas_auth_and_reset()

 drivers/firmware/qcom/qcom_pas.c              | 42 +++++++------
 drivers/firmware/qcom/qcom_pas.h              |  3 -
 drivers/firmware/qcom/qcom_pas_tee.c          |  6 --
 drivers/firmware/qcom/qcom_scm.c              |  7 +--
 drivers/gpu/drm/msm/adreno/adreno_gpu.c       | 22 ++-----
 drivers/media/platform/qcom/iris/iris_core.h  |  3 +
 .../media/platform/qcom/iris/iris_firmware.c  |  9 +--
 drivers/media/platform/qcom/venus/core.h      |  2 +
 drivers/media/platform/qcom/venus/firmware.c  | 29 ++++-----
 drivers/net/ipa/ipa_main.c                    | 23 +++----
 drivers/net/wireless/ath/ath12k/ahb.c         | 23 ++++---
 drivers/remoteproc/qcom_wcnss.c               | 12 ++--
 drivers/soc/qcom/mdt_loader.c                 | 63 +++++++------------
 include/linux/firmware/qcom/qcom_pas.h        |  3 +-
 include/linux/soc/qcom/mdt_loader.h           | 12 ----
 15 files changed, 109 insertions(+), 150 deletions(-)

-- 
2.56.1

