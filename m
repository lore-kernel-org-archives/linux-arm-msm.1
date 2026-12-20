Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773957;
	b=tTa2G6Tjxz9Z2QYlryBauB/QL97f4aQ+lrg3fOmjBQzzjFzJTGNCRNu04Ay46qUf0lqF
	 Fpy4TPoZWTcYX9QdcOlW8k3YUl+ccu5ftdIdW45u9U57iQwaOLL33k/J/A4SqAiAlUcnh
	 mLBAlPVlEq1a6DSDALue5etJ/9kIftV+PHSAWRJnqEMU2rC4nFXQyZQm0f1MTxP4p5P11
	 wNHa8DdH7xHLSiS6oCjVvG/J894PTmRYMuNnnDkTEXw2uKp+BD3LXZif0GV76mdQoT+ZZ
	 ar60y78jByFaPgvOYn6038VFMODjJ1DMwZhIPTWIf2aVAqFq+x7wHwIT1OQvz4OoDqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773957;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GtbE9Z8pIoj+darngLMOj5PHvynlwWZKaVXySkKF+SI=;
	b=V/F2O1HkYszSX0i1f2DXoMIQyNMzoV/hWAuVRPBlxhPQEtGf7Nm1i3x4f1a+IjJUCDpv
	 tMl7/fJidZEGD+XOEWIsPjJ/6K1mk5w7WAnFt31zY91rRYHbqPF5JsgnKo2bnnNTVQRtE
	 /r5RRX6wU6E646GMx+6fz2TVKB1TGndsuDC6Dd1VcazjpvnOQKa/WrwDAzoUaLysQqKaV
	 qco8t2NFNzv4FSmSLTbH3aS3JRgOmnq6l94sVrbDz/xJkgb1B6SGQrBOVAT1oklRnRGLX
	 0ZT4siWZrZTR6O8iId1rMQCH7wZ7mf54SY1g2w5qmzFuSIUzUfDFrAHdFeMuk0we3RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=px7B48Kf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZUiz7d+u;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF35606A325
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF35606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=px7B48Kf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZUiz7d+u
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9pArq1911861
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:39:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GtbE9Z8pIoj+darngLMOj5PHvynlwWZKaVXySkKF+SI=; b=px7B48KfoNHQwHoY
	kmepfvlVseggSVy5rZopRsyC00pXoXEAaP5als/mqBnB52cZD3C8wyHC6mba+Ni0
	AG0X6aSzbs+s79+LGMP577PxBS4c6bTdE2zVfYUG5qKPEVWE5wp0Aq1GibF8qvET
	h09S+hDE0sDXXraEJCCU6FPdbJz6mcX1QRiDTKlnUM6XCu6Nv7Bg79aL/6cDjVF/
	bYnkq8O2J4hdROG2G51hfkBBi3fkBfwwCPFm8u3QNEM0Rxo/+/cywBmnmahqp6O1
	PUKDsvzVRjYZ0FfVllkuqEaccsaGShWcauU//awlpSonama1WFg0XgPZVDqI7gF7
	IWcM0g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpfb2m1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:39:16 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so2846525a91.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 05:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773956; x=1798378756; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GtbE9Z8pIoj+darngLMOj5PHvynlwWZKaVXySkKF+SI=;
        b=ZUiz7d+uWPW4U7aibz3CxqBk58zN2lUNaHBQTMDf1caVDzgY2f+9GbWjVdinW2g4sV
         2OACyEcpvvwmRiu5xwkcLnsYp1247tKHCZ8FPgpAJawcLAgAOAq3FhcmVJfFNZGM/gSM
         DX9JV/JdH1b5dpk94tZ7QHPbXpQzCYkmOo17/bMguky/quGaYSvhc5EtFrXJuRAI2Q/5
         q+gvyRenz4PZY/nPZKgt8+/sEtCfmv9j3Ie/kkJLMyXg6DP4PI8M36hufN5QqychGAO/
         NJD5eLtKDVY8qJoJOetXUQ7ixk6z7PvnH8OZtuGf2O1fPD0ECdmpiWBrzAr/xxJaaU84
         2abw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773956; x=1798378756;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GtbE9Z8pIoj+darngLMOj5PHvynlwWZKaVXySkKF+SI=;
        b=b4O2UKLi1IaYYAvLxTRfLfIewoWVSytD9/70LTV6Qg8PDH0/tU39gjGQbYyShbmBl5
         101wlQbwg1WfKSsbxuBe9CUWuhuEMW/R42jx6p/U/jWsiNuO1PqYpwPIrPG7Q+hqlcRy
         XWTxlMt6Tlf6Mba2lAAfsiJ9ExTfF0YKHri2zc7+KNnHKnfMSGgSlQ7CgUaAXtqBJzS3
         9AJkJJQYMCz06ACiTGVZEdCN326l+SmOhuBE9E8Fh2zD++ebOHpSii7Kapp5m31zz4bN
         p4gM1wOQJTNjbACoyFD2zHpb6fs7HnfLSefaTLFsK2YvaDfbjfPMlHpEMGgRfzrskUei
         9ofA==
X-Forwarded-Encrypted: i=1; AL+hErF8//9zhXE4E6RCuV0kX9CfDs1LXk8wshhoiZBXVQOVoYDtIWXQocFjdWwILZSIGFt5+Ts+VPCho8/BaErI@vger.kernel.org
X-Gm-Message-State: AB4q+uGHjhJnVxF/Vt70NRC2CYz8OaFJ+mO9RJbtabBOfyCyxaTpsGYT
	OqVgb7wp4TS2hwihJq1kHFhk3/URZOy1U7QrfRVGntw5SUVAYMV4fqk8oEKvUhvDsTfWoc9myZ7
	HN0+rxWMLTaq/poKYCSR08xix1yBHaKDv5wquNiw5wtFG5HSMIrxAfpGeXECHBmTjek67JYH1Qz
	ZT
X-Gm-Gg: AZFdTZebjN65+fUgTYXQSR3Gspb3g6ZYFD64D3kQRle0VexVL9EGn6w9j23l5RKr2LB
	9Lz59X7vDrpNBz8ben5NBpJtEtYEPqCJJYp4HeVV+oJ+b3XjcRHlPcDv4aQ60nvPdMyRPgkvAXO
	bt12vEn42fBhM9k5Pc5d7daTqZ/TnCvWRV1BSERRxPUzopTW5GUayc6OXek43wgZK8LJoMzwKC1
	/nmlZ5jYtKNcKAmy0+Qi3Ws3K2JqbFFAWwu3R62eBjYN8WBkk1AORP31wh9A1wfiq7AteE6SrSz
	L5q8S/GX20Oa+8DWzgIObEZKJqDWDmqN+Lwk7pdnRjlui97ZElVvf0IjCoS/YaCnsdqBOMS0pIg
	e1oOW4qz6cxUNxxaxAlP4YEpdiXIZh525vTX5849z5DUH+2jgJ2+AHxm+wjHT8urLoTDUXCRVsx
	m00nSsBMfN+fHQYKWFO7eH
X-Received: by 2002:a17:90b:3d81:b0:3bb:7f33:58e3 with SMTP id 98e67ed59e1d1-3bb7f335a7bmr430017a91.40.1797773955889;
        Sun, 20 Dec 2026 05:39:15 -0800 (PST)
X-Received: by 2002:a17:90b:3d81:b0:3bb:7f33:58e3 with SMTP id 98e67ed59e1d1-3bb7f335a7bmr430003a91.40.1797773955415;
        Sun, 20 Dec 2026 05:39:15 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.39.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:39:15 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:21 +0530
Subject: [PATCH v2 10/15] drm/msm/dpu: program DP DSC compressed interface
 timing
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-10-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=5506;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=ktk5Kw9KwFezuEs7WCqzEQFq0J2qo6FWh9iOv+a20WY=;
 b=xMZud7/vt9idTAO/WXHpHAk/iTftkQeB5muXUW8oWvgSoYRP3fhV4ww6Bq87sEQwYBthuXz39
 X6NG5EZXeO8BNZ0Rc1tf+i1CBre4POOLeFm7M0mHq2Qv5Pks49fYcb6
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-ORIG-GUID: oV--rpAEniZh8OfKz-TZ3wWNQWcwDkVw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX9PJcYJ/Qp0p9
 BPeverVS6Pu7TxVSorP8DhMW/heBA9VNRBrIQJrOTdO17mQuIbxH36vsEsK3c8LN6ZttwBh0fbX
 LlULpDSKUcVjniQw9YSzBc3T+UXOpg8=
X-Proofpoint-GUID: oV--rpAEniZh8OfKz-TZ3wWNQWcwDkVw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX77Hx7nvEozqt
 2NGUpHMuLRYkC7he3xlKkcrtGoLBNV5by2W0JaqQ7KYeSR7/+9lGHOV28wfdXfWXluQucUKYWO+
 ZPnkhReu4xag0DuLWr4f01XVIOEYqvumFozEfm0GHhnKJH81HvWk9ZdkhvcLCoJHh1YUdj0lS0M
 BtFesZKuqpRMqq/slIt/MIDNZT5dJEU2zBnpt5oNgnyxznsg9Qhrge9ePycoW/6QdSX2URkrAh7
 GAVw9PGjjAnI5gKYSrKLNWhnwY6f+m8V54INWfcxuUqe2bg1ve2CfJv//yDN2Fs/Y3BEpdW54Wu
 xUOr411GufgfHILsbwQkVAAKuJOrGXIKGOSkGqib3yjV5kXt9oCxDxzG1lT0ONriZ+56QIBgxLH
 KZk/zvxxbXe/eSrqxgqKkoiy0+5l2HsdhSIsPRm2hNnw65I6YKpNZ+i/JYQY+j/Le/gSksttRsq
 v08uur0Wt3sd35F1KLQ==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b27da84 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=V02tk8DqIKndp1TTvKsA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

Pass the selected compressed bytes per line and DTO tail clocks from the
encoder-owned DP configuration to the DPU interface timing block.

The values use different units. The data-valid window is derived from the
slice chunk size and count, then converted to interface clocks by the
wide-bus rule. The DTO tail is already in source wide-bus pixel clocks, so
add it to the width and back porch without byte conversion. Use the
adjusted width when calculating the horizontal total.

Enable DCE compression data-window programming for DP on supported DPU 7+
hardware. DP DSC has no border, so program the active-data window from the
same byte-derived value as the display-data window. This keeps both windows
consistent with the DP DTO count.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c          |  5 +++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h     |  1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c | 12 +++++++++++-
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c          | 12 +++++++-----
 4 files changed, 24 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 7d3893cf6cb7..0d1f9a982cba 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -659,6 +659,11 @@ struct drm_dsc_config *dpu_encoder_get_dsc_config(struct drm_encoder *drm_enc)
 	return NULL;
 }
 
+u32 dpu_encoder_get_dsc_extra_pclk(struct drm_encoder *drm_enc)
+{
+	return to_dpu_encoder_virt(drm_enc)->dp_dsc_extra_pclk;
+}
+
 void dpu_encoder_update_topology(struct drm_encoder *drm_enc,
 				 struct msm_display_topology *topology,
 				 struct drm_atomic_commit *state,
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
index 61b22d949454..845e456fed8f 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
@@ -314,6 +314,7 @@ unsigned int dpu_encoder_helper_get_cwb_mask(struct dpu_encoder_phys *phys_enc);
 unsigned int dpu_encoder_helper_get_dsc(struct dpu_encoder_phys *phys_enc);
 
 struct drm_dsc_config *dpu_encoder_get_dsc_config(struct drm_encoder *drm_enc);
+u32 dpu_encoder_get_dsc_extra_pclk(struct drm_encoder *drm_enc);
 
 u32 dpu_encoder_get_drm_fmt(struct dpu_encoder_phys *phys_enc);
 
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
index 2ac517db50fc..74518f8ff055 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
@@ -122,6 +122,16 @@ static void drm_mode_to_intf_timing_params(
 		timing->hsync_pulse_width = timing->hsync_pulse_width >> 1;
 	}
 
+	if (phys_enc->hw_intf->cap->type == INTF_DP && timing->compression_en) {
+		struct drm_dsc_config *dsc = dpu_encoder_get_dsc_config(phys_enc->parent);
+		u32 extra_pclk = dpu_encoder_get_dsc_extra_pclk(phys_enc->parent);
+
+		/* The tail is in source wide-bus clocks, not compressed bytes. */
+		timing->width += extra_pclk;
+		timing->h_back_porch += extra_pclk;
+		timing->dce_bytes_per_line = dsc->slice_chunk_size * dsc->slice_count;
+	}
+
 	/*
 	 * for DSI, if compression is enabled, then divide the horizonal active
 	 * timing parameters by compression ratio. bits of 3 components(R/G/B)
@@ -143,7 +153,7 @@ static void drm_mode_to_intf_timing_params(
 
 static u32 get_horizontal_total(const struct dpu_hw_intf_timing_params *timing)
 {
-	u32 active = timing->xres;
+	u32 active = timing->width;
 	u32 inactive =
 	    timing->h_back_porch + timing->h_front_porch +
 	    timing->hsync_pulse_width;
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c
index ac82b69aedf6..d9b4f37c27dc 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c
@@ -185,10 +185,10 @@ static void dpu_hw_intf_setup_timing_engine(struct dpu_hw_intf *intf,
 	 * For compressed stream, data validity window needs to be adjusted for
 	 * compression ratio and then further halved.
 	 *
-	 * For the compression mode in DP case, the p->width is already
-	 * adjusted in drm_mode_to_intf_timing_params().
+	 * DP horizontal timings are already in wide-bus clocks. Compressed
+	 * data still occupies only the byte-count window within that period.
 	 */
-	if (p->compression_en && !dp_intf) {
+	if (p->compression_en) {
 		if (p->wide_bus_en)
 			data_width = DIV_ROUND_UP(p->dce_bytes_per_line, 6);
 		else
@@ -197,8 +197,7 @@ static void dpu_hw_intf_setup_timing_engine(struct dpu_hw_intf *intf,
 		data_width = p->width >> 1;
 	}
 
-	/* TODO: handle DSC+DP case, we only handle DSC+DSI case so far */
-	if (p->compression_en && !dp_intf &&
+	if (p->compression_en &&
 	    intf->mdss_ver->core_major_ver >= 7)
 		intf_cfg2 |= INTF_CFG2_DCE_DATA_COMPRESS;
 
@@ -219,6 +218,9 @@ static void dpu_hw_intf_setup_timing_engine(struct dpu_hw_intf *intf,
 
 		active_hctl = (active_h_end << 16) | active_h_start;
 		display_hctl = active_hctl;
+		/* DP DSC has no border; both data windows carry the DTO count. */
+		if (p->compression_en)
+			active_data_hctl = display_data_hctl;
 
 		intf_cfg |= INTF_CFG_ACTIVE_H_EN | INTF_CFG_ACTIVE_V_EN;
 	}

-- 
2.34.1

