Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655677;
	b=5jvLPQ+KN78Fj1pDTIcYMduWZJTs3RyEf1ptgBEQmMvxV6VdY4jUhzHtGURH4hlX/ENH
	 5xyyJJPCbBWDy0vvLanOEJVA0z7YW14Qmc2UsHLBDuH2/6eCFiYonyMky9ZMy6dj7yhMh
	 p5YI0L3yuM9PO9c828qP71TsLXJL8byjZ80LcJcUWiD6Cj2+cFBrHmUKlF5YaiKEpSl4j
	 0qXYyC5txr8puJZOTmuQ5tjvD2boKDZsV7i2WNjZf5p3Cuq0mamzJtIIyNHKgWWSH5gVS
	 IEGtlv+DE5OIVz8Oa+aX4Fw8YMXEKmd7JYrqM8uquEOm3uhjg2C6ygzKpJrtexKoi3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/sI36Ch4honCWXFnRhfVSHQiPIgrkOsRHaCZE29jSQ8=;
	b=i0V1N/cIycYJCevLOrFCGrLmMp5Ri6rIIrC/Ju+fPZsmhoWqJddbFQIOAq/v+SeuARW7
	 ayBbuR/3dBeqDF3EcHfzwNmgHIRDZkt1SLmwIl4wEsOqmwtJOSHrrDUCRVMVN9ngm59HP
	 bV5K0M5It0J4CzWLgzqaHDoWBLjEZl6aFv+a24ZpQzg/m7rqD8PxXPsET27GSxyZ5SDkQ
	 0LDdpBFtQA8kaYOxPzVBvnyXIYMi5vQJlhx600oJwxvz0qMABtTSZuVeRl0ASjfh75OFD
	 LdxO9xkYfwI3YQpT+id+2QdrFvqot/jIB79WFAeq5vJkl9dIUkCxtZ+zcp2RTpECecA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AgBtcQRi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GRfrt2tf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CDD8606A684
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CDD8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AgBtcQRi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GRfrt2tf
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIQKYM677749
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:34:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/sI36Ch4honCWXFnRhfVSHQiPIgrkOsRHaCZE29jSQ8=; b=AgBtcQRiQ2LIPw6M
	ytr9FF9Pjxdt7sThrzq/UxrejZCvq44SvvBy66N/iiNWjvmLznXnNFceGfzK7a5/
	BlbDPfL9hbr8XASpw8f19DH4YzgU4GOIquqFXdLvnMG5kSPZ9h8nmiSIrzfHiNU3
	eTVNV6gtCblu7TxWEhlaI1IIH5wfjmOZ7BUdF/cI48w5u6qar6j1qI2YeO5MGYoX
	Wg4PMo9AsZNd0yo8fabBa/o2+Q52KR/Ow+0qC+jB5iXqlScwsuGl+6rjbbdxuDJ7
	EZjNPkeZzw4rekl/yVeXORxkXalFWr0uWrWpMma7EJSN3tom30WwlTqwfzykL3mE
	LevQyA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevunhw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:34:36 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso5893685b3a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798655676; x=1799260476; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/sI36Ch4honCWXFnRhfVSHQiPIgrkOsRHaCZE29jSQ8=;
        b=GRfrt2tf/wBhRGwFmwJAXi73Vo/LrfHVO4HsW0ISfayaW1iXUDitxoTSrggwJoiCjV
         V0IBH+rlIpNJ38KNOQs2A3WWEK7vak16SFcNaCDJPhaW0Esbyf35VujWQ1g0cgpJkzor
         4OGoZl3ozKmlqAvRTsG/8/7NuYjL+CjI9aQLEIL8GBQrkpoiH4W1MDySqkQMnPTOjALU
         LchUYQaVhShR48sCimqm7XAYcP2gcj0m6wifAu53j/5CpUCP6Wo6/7sFu1W1VPoTpx2a
         03MZNIZS/YlXl1F7IH5e0SSbyaESmoOkBDkKP1HRaAr5FEzuLHrr65QC2YuoB/tQASxW
         6zmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655676; x=1799260476;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/sI36Ch4honCWXFnRhfVSHQiPIgrkOsRHaCZE29jSQ8=;
        b=17uJ7m7f25ylduBi1jwA4FIc+6DK+cGad4Z5Ef/hfmQ9tpz92wvb4zXcthG9mcEUrN
         BsurrWZ1QKijb5caqBovNO59uu7BwS7oVn1yeVqREGl/XBolsr0YxmZnr1scS2ILZRW5
         Phfjb6eFjbpJ3Q5lhWbH3swWrc7YmnXMahk4hSI0Cn/SxFFWr3+WX0xJDD50dwJqdjLB
         v/x/T98FlCLeIJmernuuRpyb/daJO3pPWMhxtyWLsaybuHUrLkgusshUmfuCrEQkVI1l
         4ZbqjnnYiNiSpo33wgjOv5Bvhgwk6aaDrTMYtVQbyWmyb84l6ZQn21UWokd56K+fWlsJ
         Cy0w==
X-Forwarded-Encrypted: i=1; AL+hErHH1cDp0UbfrprwQO/wZocThtTa1FRExOCQJVIKoAGjlikViezX0YSEMIygeDTD+DRzNzQKBQvYBGOSTd26@vger.kernel.org
X-Gm-Message-State: AB4q+uF7OaXqIFv5ji8eTliQgk3FzU8Gz2T1qEutFodEQWlLzvXj17i7
	eR7bS+Wodh59h5UpE47y3bybiji27r2ql/BKg1GNuJowCFrOpdkKp0KIvT9xNFtpD6t+GLm3ETB
	3ICvqGI0c2P+c5J2Gn5UXW1Z+bgjkpReC0sNCypgtJzTDkqjBGLlaYUAOV63ht9LgnT2K
X-Gm-Gg: AZFdTZcVsa1UPSyjsvHsRNhvSSaVhIcBxb3tOaN6nImYMLwbeUpBeFuBSudEQBx+aC4
	wKTRdNgrsTh9QCm7inwQtgwVB3tJUBlwJrREhYI3g4LsK/dCfuWA8UKZlo77HJm09aOvVwWFVcI
	eqUeiIz5Bx3TvpKa90VvSGWj+PDUQuEK4ZaMWJ8FRDiVDqGWUyuO7yeJpasY/WHyspNG4jxLaZO
	Z6eJXXq6xy6x9XaHAkfVd9CVfyuvhBqCSnyVJSoeEtA5p20jTag/GTWiuemylqQZcWzG5dZo5Kn
	UnRvimUaFsgxM3SAWunzudMiiMAW/2M0rCNSVgerhwn+D1a3CtxLIQFOPMfbmlBsIC52jzKHQIv
	ICVC8JcCzICnGVC9ync9Q4viAE2AcXIDXp5s+85SgcJTc7JcEuBgBe6WDAXozJUxObluGSJxxZS
	ZRvexEdZT6x9It9AzHE8MU
X-Received: by 2002:a17:903:2285:b0:2f1:6bb:55e3 with SMTP id d9443c01a7336-2f7722ebb6cmr222564555ad.46.1798655675752;
        Wed, 30 Dec 2026 10:34:35 -0800 (PST)
X-Received: by 2002:a17:903:2285:b0:2f1:6bb:55e3 with SMTP id d9443c01a7336-2f7722ebb6cmr222564275ad.46.1798655675239;
        Wed, 30 Dec 2026 10:34:35 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:34:34 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:46 +0530
Subject: [PATCH v3 10/15] drm/msm/dpu: program DP DSC compressed interface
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
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-10-3fb43c2cd6d8@oss.qualcomm.com>
References: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
In-Reply-To: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=5776;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=FymtDEogMz4TMd1VTy4VutgF9Q9Fu5SGCXAGDZ+2cw4=;
 b=8K8eEiEr3nsETVIbN41eq4V5b9ZvKKSYvmQl4PA34nGc+OWVLJLPavL+S2wPQGibnuXRoFdew
 jljpW09DcifAvEBJooA1BCPjUzjedL1w9Akiz8pkalHZbcvpD5t8wm1
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX8Iae3AYydth5
 GGJhK8XkVTbsI8YKfYBF8OjsPyix+RXROauBMF4WHAPfAMex0voJjBLh047kNNCwCws8dNQnafG
 L+0ClwUKDscGm/ZERtMn/EHz5yITjxs=
X-Proofpoint-ORIG-GUID: th0QViW_pFggllZKi7DJGRLtPcggrlOZ
X-Proofpoint-GUID: th0QViW_pFggllZKi7DJGRLtPcggrlOZ
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b354ebc cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=V02tk8DqIKndp1TTvKsA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX/Ma3iViwQlAg
 L2zWlc0JaVGom2Fypp3s7a5Vb0x9BMoX0y7qtln3zH1F98G8axzReBASaeaHFWFcHaJc//ECgUi
 g9vhNNAUzNZn3tiqG8OgfJFoH0do03Hwf7bGvTifz4o0Usd0ZjAy93ztdzo3kZ0bymya8sij2f4
 e8eft4K0TEHerjeRufmY9r1FUWACwFMuucIOuqVDYUB2YRBePI4BvkI2/GTEWT6CcdsEVyIpD4/
 zGWTK42HjB4TJHEYwBCtVe/SanM+c2eZDHs92OGwr4ORmuiAM+zLmV8VTB59Ok+FzNTnHQhxLk8
 r05aWM1ostpJojUwc0fvOQmOlq0jdET3MS5T3SV91NinmnPcNvCKax1ti9rag1EWwrRAupvpp6m
 gNDpz8ivfPbtc7PPZQ960At21rYB4Pl3IFxLA8osmTdWRbJe6BxF3zXN3SWiZb9DDTPwqL509co
 Gi8ulLoNvGbFc0ipzcg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300071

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
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c | 18 +++++++++++++++++-
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c          | 12 +++++++-----
 4 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 6b78f9e9763e..0862fe6f277c 100644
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
index 2ac517db50fc..32bc83488704 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
@@ -122,6 +122,22 @@ static void drm_mode_to_intf_timing_params(
 		timing->hsync_pulse_width = timing->hsync_pulse_width >> 1;
 	}
 
+	if (phys_enc->hw_intf->cap->type == INTF_DP && timing->compression_en) {
+		struct drm_dsc_config *dsc = dpu_encoder_get_dsc_config(phys_enc->parent);
+		u32 extra_pclk = dpu_encoder_get_dsc_extra_pclk(phys_enc->parent);
+
+		/*
+		 * The tail is in source wide-bus clocks, not compressed bytes.
+		 * Grow xres along with width so the active window covers the
+		 * tail, and borrow the same clocks from h_back_porch rather
+		 * than adding them so hsync_period stays at drm_mode->htotal / 2.
+		 */
+		timing->width += extra_pclk;
+		timing->xres += extra_pclk;
+		timing->h_back_porch -= min(timing->h_back_porch, extra_pclk);
+		timing->dce_bytes_per_line = msm_dsc_get_bytes_per_line(dsc);
+	}
+
 	/*
 	 * for DSI, if compression is enabled, then divide the horizonal active
 	 * timing parameters by compression ratio. bits of 3 components(R/G/B)
@@ -143,7 +159,7 @@ static void drm_mode_to_intf_timing_params(
 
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

