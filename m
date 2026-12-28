Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798449274;
	b=wCnKZNnIkSARDHNgfcKUZZULmzhvTVkgfBOU3SV4Im+gxsm8tt+BuusELr02Z7mj914A
	 E6GCZaAx1a+F/cmoudwW0Vz+5ZF8Xj68cBvloOkVJXagy0kZnz7sAEgl36L5biOL9PD6n
	 25/TTLhhKcfKFncWhnQF0nNqwmvqh1AfJ8EmL5HxmlqclSLpZpSLoIMtvbfPFZjxWKq+E
	 XNh6mj3rRw7UwLM0iLYjsKlUYIddX2PlYesS0NTbYa5ktb8nQ/u2zuP5b2NuumwomUHRa
	 4/8kpOAo5byQawzBgj8hn6+1OdycjAdPPgL0WEyf3JqUMxHjoaOopvuk9/blKWHHciQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c/MyqkeyPqt54dlclOcssIvBJaybF2T4detADYATG64=;
	b=5NdloBwhqyhkpbSHxw7RUiqLFg3Ac6iFNYo9Wa/quNYovhAjuYADcfyyeUsTJERSdUYk
	 elLK6wyKmPCNtvV//u/fun4obzC2LwY9ulllampodiJ07DxJdYS6h2RojbC9G1ikqgufi
	 5g6nXm1llKhBjD4P4VtR2HCpb0ZL51fKTS1pB4DnHudp+yrMtKzyIqVIzwCCMlBdFj9u9
	 5aXY0ofbJanRe388veWl5aCsvvTiYvYwnxLivYJ2SfrzOFWehsXC+RdnzdxsJoHNXgd4v
	 dev2XlrYpY1i/JffLM8gYqHrKgQKQXb0ZAi+ZMoXopK5sqCoorIq8Q992uShWd63Csw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DgtBXVEz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="KWWHKG/T";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5CD606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF5CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DgtBXVEz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KWWHKG/T
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7p8MA1537809
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:14:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=c/MyqkeyPqt54dlclOcssI
	vBJaybF2T4detADYATG64=; b=DgtBXVEzvG2R1Y9KLRGEv/YULtk5XMn+I8ia/W
	GqcNIJw6v8XtUfY/dp4RaXC35QSizTE9bUM5Egj8Uun+5rXi/nDcO6QqE37TS6Yl
	ZAZBsviGBmMle8bjlsu2T9Ee2adnX/rYD0MmMeQjoxLelbaD/Wcl4Dc5UW0n0QCO
	77XGTiJZWX0d+qhBhCuTJxIEDwX8+HRET9bVE10TNLnO4hKEIhwgtQP5xcb5vmVG
	ahOkvjJeRHEZGpORkcT2SKz+ln8hx4ix2KXD6txEG4o+d302mqLDwvcyhgR/Mb2z
	8qcaeUCQmJDp6AZpHTTf/JG0whWxbUlozHuNm/ZO33qdvAFQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9vj3f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:14:32 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f76b869f9aso71587045ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 01:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798449272; x=1799054072; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=c/MyqkeyPqt54dlclOcssIvBJaybF2T4detADYATG64=;
        b=KWWHKG/TmyjS8D0UezHSkopcGQnLHq0NvyYJYZ+UdDexhuH6dA04K8WdaV8dRd/Rh9
         ZygjsxfxDaJBGjwmN3TXucJqdA/U+Gx+JJAGOuwIFFwCEVTxSwhLodFVR9KTgk0KxTal
         84t/rpZcOeriBr4I/xK4cHU10PdUgkdpNrHRwUnwWpE1DNYE9Qya70a2T4M7ykLBtU2t
         BIbVPQMOUa0uKUmO/U86VPDycLHAGjpUxWFfRCRAYiIuFogR+g3xD9n88lCw34izijzs
         q2JbaRhJuDj45JweJz/LLeQZHi5cv8J03FK07sKSYYz0z4lwCDFeMsiqaohSAcV2qGHh
         QlQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798449272; x=1799054072;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=c/MyqkeyPqt54dlclOcssIvBJaybF2T4detADYATG64=;
        b=HHntzXhfG+jHmeyv3vuxiPCXxghvz7a4vlL07eyX607pMoXS13Qhxf6JYpm3bgzpgx
         70X7HlICx+B/6GZujjeSTD0Ighna4SLXcQg+oUk7XYTixfHYlaBUZDW+yTy7SAULUjPe
         TUUhlF7YeSWSjQes/LTN5HPvbMe9h5wgIMLPOGQFoiiwl+0L2OI2HtIRMMyLckA64EP9
         a7drkhrmSy3j/wqq2Ja0IIFUvJAViUSVkG1fgwfiM4GcHKRI7jWLIlExyncdukrBgIGc
         RMoNaZatgekJOnlgPaKCmvonVrf+FZsARmbktZBKz1IgVKGYx4gH7LD8KhnNjxmD7cJM
         muuA==
X-Gm-Message-State: AB4q+uEzUOVTRMUhjlUmn1EmTip2q53P/vDKAsJcQb1QC1GZJP/14Np5
	m8ZIeIjBhXBPhNRro7VhbNKKemHFWcx/piiH5Jg5uI4qT3zTExjxmRgCAYXe0thO+VE/E3R5Bb8
	sKzc35U9L/p2o737knCiHM/T9ZnZCGHJkJwT1LxEXlRILBp6BirUPs0bJcCXmAtpRNRl4
X-Gm-Gg: AZFdTZcG5OSJJakhg82ygmd8S+Zt6AHZ6zzgzOlR644cWSxltAu3SlqLv+1xKXhqsH7
	RU7kkg8xnyLRHVE2VSKLgHcElSHmZw6u5zSK9tuAV9pS67kNo8eEcVJSw/hyzF5n25hX9VXd5iE
	jOX6SPCtt2DAipxqPMdgBZtnSCmeoaRshymgAtPeKYIdlZzuS3ujCN/J/U8/WbsO1cCwSRuEVpo
	42mNx5cuY/jJca3+nKaAtaSuFLGWoGYL6s/nD7jq/uIx84/VNKVFdtikdCLOMY23MWoA0T/dGbM
	n1kMGNs5HW7YmoyqzVKlATcGcK0CFVCLhJauiJoqdxQ9Pkjo6tuEg+dc0dD7sFBZKRYBYEGwX4u
	HnEGrSWUCIk/pqeKhC+a8kzeHgBChppEdt0t0JAl0DsxuIbqzdTOWhvRPvswSHvvrXTPkppnGjw
	OuNtB0W0JTtz8=
X-Received: by 2002:a17:902:d489:b0:2f8:28ea:abc9 with SMTP id d9443c01a7336-2f828eaae09mr17759435ad.49.1798449272250;
        Mon, 28 Dec 2026 01:14:32 -0800 (PST)
X-Received: by 2002:a17:902:d489:b0:2f8:28ea:abc9 with SMTP id d9443c01a7336-2f828eaae09mr17759255ad.49.1798449271817;
        Mon, 28 Dec 2026 01:14:31 -0800 (PST)
Received: from hu-mahap-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm103755895ad.5.2026.12.28.01.14.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:14:31 -0800 (PST)
From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 14:44:25 +0530
Subject: [PATCH v2] drm/msm/dpu: program the source split order for split
 planes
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
Message-Id: <20261228-pipe_order-v2-1-c85a42e00663@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHAoMmsC/03M0QrCIBTG8VcZ5zqHWqR21XvECNOzdqBN05Ji7
 N2z0UU3B/4Hvt8MGRNhhkMzQ8JCmcJUQ24acIOdrsjI1wbJ5V5wblikiOeQPCamldVbJZR1Owd
 1EBP29FqxU1d7oPwI6b3aRXy/P0bwf6YIxpnx+uKl6b3S9hhybu9Pe3NhHNt6oFuW5QPNXCwTq
 wAAAA==
X-Change-ID: 20261009-pipe_order-87a83717ac4c
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798449267; l=7447;
 i=mahadevan.p@oss.qualcomm.com; s=20250923; h=from:subject:message-id;
 bh=9kk8jGwnbRhIuWKOYjhe8FztM4+Szk0iNIU0GJAXZ64=;
 b=E0c8hCF9Ra/6bM++cWcJ+I4fDGwbVWOKgMyAb2ZzmKWaoFV/1hUJrVVWDboNKjSn4NCRrRDLC
 MXgo+LqI+FKDMPxvlnpDOGZTLx19yCW62ls/3T8FoIEtRqtyyt4j59T
X-Developer-Key: i=mahadevan.p@oss.qualcomm.com; a=ed25519;
 pk=wed9wuAek0VbCYfkANx7ujIG4VY0XfCYrffFKPN2p0Y=
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b322878 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=XttN6H78xPIpn3cBbjsA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: qKe6GwQWXs5EuQXO-FWaZj92g5w3Sl-d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNSBTYWx0ZWRfX87hhoweZZ7kt
 SBZHiCX0k9A8oQ0E5KQ509yGGiwwB9GA4672dMSDcZDfY2Zq1wlZBLw7axyb6mSTKmQcpU1hgsb
 8pqZu1S5yl4gUE07g6y20c9HTupZF+4jgiquXMW4CQz2V4NJvHrszxuE+PuQZghHENxVYIir46n
 tMQjoCE6UfM4Mf7A+h3pdHJUeemuSYlecoV/5zLfJWM+8lNXma9L0u8wLPiOIrFzY6SJY1qEvbz
 O4T5oFjl7oLzH9iE/N3Vys9NMYTVMfJzg2Vj0jEsNHjLNKvgSAYRTjXOE/x+ZbfPyEfq1joktOA
 liEFCSgBhUJ2ug9Te6WR42GHNvZVI2wb/mTPqndkEKzoEDdAjJPm1RhSwyoDnsiINRHWqsQSOYr
 8Ln741SfSFHAyxwJM95S9Deu9Oomp6MNSdNpTSvYrEZCP62d9JatzjBz0Cpg6oCijbOsrWaVae7
 m0HZrwx0BF/JSsIB13A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNSBTYWx0ZWRfX9GshMY5J0a4M
 wlsD9tqYS2nzvMMLF6GRO1xQKKu922FhLWLZ9Fm3o0QQNo/CImBXDr45cZyr0eIRXhdLgkF16RX
 2nZwdbt512aLShGC6JzcpeUX43u5E2U=
X-Proofpoint-GUID: qKe6GwQWXs5EuQXO-FWaZj92g5w3Sl-d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1011 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280035

Program SRC_SPLIT_ORDER during mixer setup using the pipe index. Set
it for the right source at an odd index and clear it for left and
unsplit sources at even indices.

Add the SSPP operation for both the DPU 5.0 through 12.x register
layout and the DPU 13.x REC0/REC1 banks.

Fixes: 8c62a31607f6 ("drm/msm/dpu: allow using two SSPP blocks for a single plane")
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
---
Changes in v2:
- Drop the pre-DPU-5 SSPP priority patch, which has already been applied.
- Use the odd pipe index to identify the right source instead of comparing destination
  rectangles. (Dmitry)
- Squash the SSPP operation, mixer programming, and DPU 13.x support into one fix. (Dmitry)
- Link to v1: https://lore.kernel.org/r/20261010-pipe_order-v1-0-9d8bd29fd78a@oss.qualcomm.com
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c        |  6 +++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c     | 35 +++++++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h     | 11 ++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c | 14 ++++++++++
 4 files changed, 66 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index b6ef9746c2fb..3d35b6938d95 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -443,10 +443,13 @@ static void _dpu_crtc_blend_setup_mixer(struct drm_crtc *crtc,
 	struct drm_plane_state *state;
 	struct dpu_crtc_state *cstate = to_dpu_crtc_state(crtc->state);
 	struct dpu_plane_state *pstate = NULL;
+	struct dpu_sw_pipe *pipe;
 	const struct msm_format *format;
 	struct dpu_hw_ctl *ctl = mixer->lm_ctl;
 	u32 lm_idx, stage, i, pipe_idx, head_pipe_in_stage, lms_in_pair;
 	bool bg_alpha_enable = false;
+	bool src_split = test_bit(DPU_MIXER_SOURCESPLIT,
+				  &mixer->hw_lm->cap->features);
 	DECLARE_BITMAP(active_fetch, SSPP_MAX);
 	DECLARE_BITMAP(active_pipes, SSPP_MAX);
 
@@ -475,6 +478,9 @@ static void _dpu_crtc_blend_setup_mixer(struct drm_crtc *crtc,
 				pipe_idx = i + head_pipe_in_stage;
 				if (!pstate->pipe[pipe_idx].sspp)
 					continue;
+				pipe = &pstate->pipe[pipe_idx];
+				if (src_split && pipe->sspp->ops.setup_src_split_order)
+					pipe->sspp->ops.setup_src_split_order(pipe, pipe_idx & 1);
 				lms_in_pair = min(cstate->num_mixers - (stage * PIPES_PER_STAGE),
 						  PIPES_PER_STAGE);
 				set_bit(pstate->pipe[pipe_idx].sspp->idx, active_fetch);
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c
index b5e50fc1916f..f6ec883f9066 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c
@@ -84,6 +84,7 @@
 #define MDSS_MDP_OP_IGC_EN                 BIT(16)
 #define MDSS_MDP_OP_FLIP_UD                BIT(14)
 #define MDSS_MDP_OP_FLIP_LR                BIT(13)
+#define MDSS_MDP_OP_SRC_SPLIT_ORDER        BIT(4)
 #define MDSS_MDP_OP_BWC_EN                 BIT(0)
 #define MDSS_MDP_OP_PE_OVERRIDE            BIT(31)
 #define MDSS_MDP_OP_BWC_LOSSLESS           (0 << 1)
@@ -260,6 +261,38 @@ static void dpu_hw_sspp_setup_format(struct dpu_sw_pipe *pipe,
 				 ubwc_ctrl_off, ubwc_error_off);
 }
 
+void dpu_hw_setup_src_split_order_impl(struct dpu_hw_sspp *ctx,
+				       u32 op_mode_off, bool right)
+{
+	u32 opmode;
+
+	opmode = DPU_REG_READ(&ctx->hw, op_mode_off);
+	if (right)
+		opmode |= MDSS_MDP_OP_SRC_SPLIT_ORDER;
+	else
+		opmode &= ~MDSS_MDP_OP_SRC_SPLIT_ORDER;
+
+	DPU_REG_WRITE(&ctx->hw, op_mode_off, opmode);
+}
+
+static void dpu_hw_sspp_setup_src_split_order(struct dpu_sw_pipe *pipe,
+					      bool right)
+{
+	struct dpu_hw_sspp *ctx = pipe->sspp;
+	u32 op_mode_off;
+
+	if (!ctx)
+		return;
+
+	if (pipe->multirect_index == DPU_SSPP_RECT_SOLO ||
+	    pipe->multirect_index == DPU_SSPP_RECT_0)
+		op_mode_off = SSPP_SRC_OP_MODE;
+	else
+		op_mode_off = SSPP_SRC_OP_MODE_REC1;
+
+	dpu_hw_setup_src_split_order_impl(ctx, op_mode_off, right);
+}
+
 void dpu_hw_setup_format_impl(struct dpu_sw_pipe *pipe, const struct msm_format *fmt,
 			      u32 flags, struct dpu_hw_sspp *ctx, u32 op_mode_off,
 			      u32 unpack_pat_off, u32 format_off, u32 ubwc_ctrl_off,
@@ -636,6 +669,8 @@ static void _setup_layer_ops(struct dpu_hw_sspp *c,
 	c->ops.setup_sourceaddress = dpu_hw_sspp_setup_sourceaddress;
 	c->ops.setup_solidfill = dpu_hw_sspp_setup_solidfill;
 	c->ops.setup_pe = dpu_hw_sspp_setup_pe_config;
+	if (mdss_rev->core_major_ver >= 5)
+		c->ops.setup_src_split_order = dpu_hw_sspp_setup_src_split_order;
 
 	if (test_bit(DPU_SSPP_QOS, &features)) {
 		c->ops.setup_qos_lut = dpu_hw_sspp_setup_qos_lut;
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h
index 69d68cc916b2..9b9ea2e00a00 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h
@@ -236,6 +236,14 @@ struct dpu_hw_sspp_ops {
 
 	void (*setup_multirect)(struct dpu_sw_pipe *pipe);
 
+	/**
+	 * @setup_src_split_order: program the position of the pipe within
+	 *                         a source split pair
+	 * @pipe: Pointer to pipe context
+	 * @right: true if the pipe fetches the right half of the pair
+	 */
+	void (*setup_src_split_order)(struct dpu_sw_pipe *pipe, bool right);
+
 	/**
 	 * @setup_sharpening: setup sharpening
 	 * @ctx: Pointer to pipe context
@@ -349,6 +357,9 @@ void dpu_hw_setup_multirect_impl(struct dpu_sw_pipe *pipe,
 				 struct dpu_hw_sspp *ctx,
 				 u32 op_mode_off);
 
+void dpu_hw_setup_src_split_order_impl(struct dpu_hw_sspp *ctx,
+				       u32 op_mode_off, bool right);
+
 void dpu_hw_setup_format_impl(struct dpu_sw_pipe *pipe, const struct msm_format *fmt,
 			      u32 flags, struct dpu_hw_sspp *ctx,
 			      u32 op_mode_off, u32 unpack_pat_off, u32 format_off,
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c
index f8f96ad971d7..bdf1201d8134 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c
@@ -149,6 +149,19 @@ static void dpu_hw_sspp_setup_format_v13(struct dpu_sw_pipe *pipe,
 				 unpack_pat_off, format_off, ubwc_ctrl_off, ubwc_err_off);
 }
 
+static void dpu_hw_sspp_setup_src_split_order_v13(struct dpu_sw_pipe *pipe,
+						  bool right)
+{
+	struct dpu_hw_sspp *ctx = pipe->sspp;
+	u32 offset;
+
+	if (!ctx)
+		return;
+
+	offset = dpu_hw_sspp_calculate_rect_off(pipe->multirect_index, ctx);
+	dpu_hw_setup_src_split_order_impl(ctx, offset + SSPP_REC_SRC_OP_MODE, right);
+}
+
 static void dpu_hw_sspp_setup_pe_config_v13(struct dpu_hw_sspp *ctx,
 					    struct dpu_hw_pixel_ext *pe_ext)
 {
@@ -299,6 +312,7 @@ void dpu_hw_sspp_init_v13(struct dpu_hw_sspp *c,
 	c->ops.setup_sourceaddress = dpu_hw_sspp_setup_sourceaddress_v13;
 	c->ops.setup_solidfill = dpu_hw_sspp_setup_solidfill_v13;
 	c->ops.setup_pe = dpu_hw_sspp_setup_pe_config_v13;
+	c->ops.setup_src_split_order = dpu_hw_sspp_setup_src_split_order_v13;
 
 	if (test_bit(DPU_SSPP_QOS, &features)) {
 		c->ops.setup_qos_lut = dpu_hw_sspp_setup_qos_lut_v13;

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261009-pipe_order-87a83717ac4c

Best regards,
-- 
Mahadevan P <mahadevan.p@oss.qualcomm.com>

