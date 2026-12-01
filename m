Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122755;
	b=smkwVdGtM5OW2mQcagoBEFdh17+0fagaKhkkY/dvMRzYY/TEdJ96f971zVq0Vb3lsmDn
	 nVL2U0iBANjhgaRD5N3b1+H43ArhRmWXSJZMbSqTbCIIhXlWRfiW+wEa1dATjTI0weWxo
	 BLwyC95gBe8nSe3Fk8iq7H9/WMJ0d+XllmVJS0zu1VcxkrUv2hTyPzFA+GYy5Xx529hND
	 ZIbMsl/uStqQaX0ZdR80zl5fyLEAGv9DizbabBDqhqLsI2wb2oMGantDFZmQWtwRwV7uX
	 z7UknBuNqEUksudMX1MdRxxTffHZ7UWf9+wyiZMUiBoAA65+5vO7IwC2NvvE9GeDekw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122755;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FuOz/5G8M3s0cSkbTvCqABOdRpnu4ZCZP1OVOWumlcA=;
	b=qL2eDyaJ5sQTFEvSW0rw7LaaYrUNGQDQsnTAyU7UHSkWHdFtfakyxVpekw9eT22H5wYh
	 5dECC4fWC51AlapgfdC0pB8gHkNAm1MvPNNUT1j1BQSRo7FwxNIEWg/zJgJtsxoW60gf1
	 R3XZJhdf3V30orTyCS+SAQ9pzzqEijPpv/CgUPfQPpDICMA6rguzxtAMSlNuF1EXroUz3
	 I42+u2M6G+kwRxYsc6J0S2c8s7DXWrnDpkRMN3mWtbzpWK6dZhUNdguqUKV2piRGfNrTb
	 DBUK0kM1vyGRQtKMoACCc+HiNnyQiMtgJmVR9hEZdwJNQWh14DDlGm7Z/2nxKGJTjeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B4GvokBy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K+YxUsMr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F57606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 10:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07F57606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B4GvokBy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K+YxUsMr
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQRRI2313505
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 10:59:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=FuOz/5G8M3s0cSkbTvCqAB
	OdRpnu4ZCZP1OVOWumlcA=; b=B4GvokBy48nnrr7anEtLm8mSS3b335Gxjs2I2b
	Oc3iceIDa/bm0t7AhdZ4GcotwmWYsXgGmlNyzgYMsK43nEpza4OlKrbPr9f0Cysu
	smqR8/WzLOQyucCyadikO+6JrI4vLGaMVKOHPIystOfJLTL4AkuqInBdlKy8Ynhe
	pi53yGmNRstrUvt63MlHbrUTHJcaGEfxfPE1lCo86uaGUj9oJWoucjLjD/pUOTyS
	g0C6cjXalmq1RVoOVtqtj2pl07VdgACNCpghnHAZBSHV4C36F4hcL+mZOa+954et
	wZC3CYSPwrEVfp3YgRdhDdJ5Tj6hlawIFPaUev/nA+cgN+Sw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb61ydb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 10:59:14 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb91e288d7so9116414a12.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 02:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796122753; x=1796727553; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FuOz/5G8M3s0cSkbTvCqABOdRpnu4ZCZP1OVOWumlcA=;
        b=K+YxUsMrUkwnKr6dmhncXxc+LWtrrOL5/0RKG0UvlxExask0ojnA4evyliiEO4T4kA
         cX6mJ3IPBMMfgk5il3Cl8H5ilCFaCaFiKrk0WuxcYZFOcAyEpq9NZUMfvhcUh3sJbxdR
         zQkKLmONg1BPK3qAUAoNm38p0g6WnVjygmymRXIQeoUodSLnH7IH2evNOHRqw61sx9vV
         p3ookBd8QHavU9Vx+l34rcuie6/0XwuD72sFB5oOO0T8ezJthfkRd9pILqtAqr8lyEI9
         3POUch0qCCiHXNFhsy19i5Ulghu93PAoITUI2MRzy8iQ1aPVK6lbKWgT261d5ZXPO4M2
         1YMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122753; x=1796727553;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FuOz/5G8M3s0cSkbTvCqABOdRpnu4ZCZP1OVOWumlcA=;
        b=HiVdvcT+sg6doU3DKY2VXhcxC58TCDucoFUqDQ0q41xsFPBIKvq68L7+73280oI5MG
         QzREoFeAfWcMiDMmrWu6Ya/v8O3/m5BDiM4acthgScTbDHpNJW1/okoZ3XbkyRnGW5xe
         jKWlfH7PDF0UwOr2APxswuoFtNn6Q1zqbwsf6mbMt919rgufOb5wt2W5SITRinXU4oTu
         gV6S8hdI6m0m2uc9/1qhmWTJK1b8qWmfOQAOeTESyXvA8a69k1sKt23PVLGO1YXfDAyE
         0LEMrnVDIaPVhFrqUZgvj2q8hEwDPlcsbo+9jQEcoHoSzm3dswi6+tcLJg1071nWaLQw
         6JqA==
X-Gm-Message-State: APuU4Z8JNb7WkHopFEaOGPW89StMsddoSY9ZlfjO8hNWeq8Lq/lmBrIw
	TaIhUcoXZIULBW0SGbhKsx/koBUuECI8Yn6blnmfyFzy6elPTyP6kwyCTy45Y/DPrc0fj2sP+NF
	RhLwqSqyK3i6XjKHX5AgMsyYFNNi0P0hUxrXtEcqh7QE+4muVFoFG/tqW1dPX07IDTSIP
X-Gm-Gg: AZFdTZd602CLi6F7DUdx6Kgud8Q+vb9jb0nWCuDd2HMehHUDPN9tee8v4jQlC4Rtkg1
	i3AblmhSFFBIF7U0LE1DBnZtE+ZZH9Kv0MzYMFNoD8IdJuUmze9jk9hRbjTSr+ymyLs4+X1/Ou5
	2MIHAQOB1olpwLktdi1PNwsHE0s0qZOUf7xpx+VO0qDBpLqE4sofXAxCFSP0ABWp4lc1gdeRiok
	5pBBesxuXToDkKDEN3bqM71lHxVsWXqcNiXAHAQ5iNRr1kIg2dU3Umgxmby6xEdzj7g6PbHx+A8
	ws2SlKbDbPnN+XRTInf7zzZjy0Kc3VeKa2jHAo0OUDguQacZlv1NOkJ5xQi+z6dk0ozFtszMNFR
	e3zZyNUMcrrqaipM3ed9SE26j3yTUCdqBMixBKM3mBTk9Yr82R/8QZ32ETZnEXudiLTcZfuaGPc
	cZ
X-Received: by 2002:a05:6a20:43ac:b0:401:1e06:63b8 with SMTP id adf61e73a8af0-401493a668fmr36507374637.8.1796122753259;
        Tue, 01 Dec 2026 02:59:13 -0800 (PST)
X-Received: by 2002:a05:6a20:43ac:b0:401:1e06:63b8 with SMTP id adf61e73a8af0-401493a668fmr36507351637.8.1796122752720;
        Tue, 01 Dec 2026 02:59:12 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde7f91c6f5sm16931328a12.27.2026.12.01.02.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:59:12 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 16:29:02 +0530
Subject: [PATCH] drm/msm: serialize cross-CRTC SSPP reassignment to fix
 underrun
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
Message-Id: <20261201-underrun-fix-v1-1-23af33abd2d7@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHWoDmsC/yXMQQqAIBCF4avErBNUQqWrRIuyqaaFxZgRRHfPa
 vk9eP8FEZkwQl1cwHhQpDVkqLIAP3dhQkFDNmipjdJSiRQGZE5BjHQK652rsHLWGAP5sjHm+cs
 17e+Y+gX9/jbgvh8/wj1XcAAAAA==
X-Change-ID: 20261201-underrun-fix-7c884e487666
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org,
        Nabige Aala <nabige.aala@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796122748; l=10723;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=AMBn5LaMTvTMoMvqLALFIgjoQBw6qHqkDSpe8TqK6Sc=;
 b=wfD03oEC1l6YZ+BB24fcU1XgC0uS4uymVAbgfjfDB5n09hUUTQRAQoU9mjvCHY4qkZg6qy7zv
 TUq060cq/bnAAkIwQ8WeQklUTy0vea0ZOSkbk5USKwtmePqJ+G74Z/H
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MyBTYWx0ZWRfX7EK1YSRL4JFl
 HzMVp6ECgbKbU48dVePiqJwmQEkUJ1Hz0ScKZXXH8AX4FJxB8KlygmrjlCvWnypgGdfRC4c71ie
 VOkzl0dVRa3b67WOW5neoBeOf7GSjrU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MyBTYWx0ZWRfXw3PwGfdk52Be
 gS1fF1OjTkkCMPm16Rn2n/gQjFbAoq9LTkVoQP3akeoiN63wAnIfNATKk+xnjDtrAR/FyQrYwZs
 woYbLdY6sugRgKEpJB44ja+f1Awb/J6cnK499bXKqlLW9GztwnrV/BZ0GMXUIJEVlMOM7EDSUMh
 AO/Q36VDrRdE60yPp7GKLARHFZiYXNdVn0XhejKCAQOgrcvxC0SMD8fsCRH69qHP11ZE+GVp3wW
 9OylBC/wVCtLOSJ1gsFSmilTLRr2sigf11JbjGmJU8Xd7i6loNruiMLYa0p02msZ7SUIRwCKb1W
 m/+0jRuRT7FY/V2Mx5MSbNZzd8cGdOfIcv/G+a708cmtfjfNtdpITbxPf1fsPwu5B/GfTbD2xuX
 ot0EEHpjvlfa+pVRyZvRrHEh3XD35NDcy7L0MHpf9VmHaOS7TZMLnvwDwm57yjq1A9LmOVePblD
 AgiSsYbx6LwiQIkqM7w==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ea882 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=gtWjr_-azLupNYs-jjUA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: SQGhdxbg3ExYetXNF1lHZoFAIBOCx7d_
X-Proofpoint-GUID: SQGhdxbg3ExYetXNF1lHZoFAIBOCx7d_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010043

SSPPs are shared hardware resources. When a virtual plane moves its SSPP
from one CRTC to another, the reassigning commit can take the async
(legacy cursor) path. On that path, hw_done and flip_done are signalled
before the hardware is actually programmed. The destination CRTC's next
commit then calls wait_flush(), which only guards its own CRTC mask and
is blind to the in-flight reassignment on the source CRTC. Both commits
end up racing to program the same SSPP, causing an underrun.

The standard per-CRTC locking cannot catch this because the two commits
operate on different CRTC masks, so the cross-CRTC handoff is invisible
to wait_flush().

Fix this with two cooperating mechanisms:

1. Veto async when SSPP ownership changes: compare sspp_to_crtc_id[]
   between old and new global state in a new can_do_async() hook. If any
   SSPP has moved to a different CRTC, force the commit onto the
   synchronous path so hw_done only fires after hardware is fully
   programmed.

2. Cross-CRTC barrier in prepare_commit: snapshot the drm_crtc_commit
   handle for each affected CRTC into dpu_global_state->pending_commits[]
   at commit setup time. On the next commit, drm_crtc_commit_wait() on
   those handles blocks hardware programming until the prior
   SSPP-reassigning commit has truly completed, regardless of which CRTCs
   are involved.

Fixes: 774bcfb731765 ("drm/msm/dpu: add support for virtual planes")
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c | 83 +++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.h |  3 ++
 drivers/gpu/drm/msm/msm_atomic.c        | 20 ++++++--
 drivers/gpu/drm/msm/msm_drv.h           |  1 +
 drivers/gpu/drm/msm/msm_kms.c           |  1 +
 drivers/gpu/drm/msm/msm_kms.h           | 13 ++++++
 6 files changed, 118 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
index cc86e06790c4..0950983c2911 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -356,6 +356,9 @@ dpu_kms_global_duplicate_state(struct drm_private_obj *obj)
 
 	__drm_atomic_helper_private_obj_duplicate_state(obj, &state->base);
 
+	/* The new state will track its own commits during commit setup. */
+	memset(state->pending_commits, 0, sizeof(state->pending_commits));
+
 	return &state->base;
 }
 
@@ -363,6 +366,12 @@ static void dpu_kms_global_destroy_state(struct drm_private_obj *obj,
 				      struct drm_private_state *state)
 {
 	struct dpu_global_state *dpu_state = to_dpu_global_state(state);
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(dpu_state->pending_commits); i++) {
+		if (dpu_state->pending_commits[i])
+			drm_crtc_commit_put(dpu_state->pending_commits[i]);
+	}
 
 	kfree(dpu_state);
 }
@@ -462,6 +471,77 @@ static int dpu_kms_check_mode_changed(struct msm_kms *kms, struct drm_atomic_com
 	return 0;
 }
 
+static int dpu_kms_atomic_commit_setup(struct msm_kms *kms,
+				       struct drm_atomic_commit *state)
+{
+	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
+	struct drm_private_state *priv_state;
+	struct dpu_global_state *global_state;
+	struct drm_crtc_state *crtc_state;
+	struct drm_crtc *crtc;
+	int i;
+
+	priv_state = drm_atomic_get_new_private_obj_state(state, &dpu_kms->global_state);
+	if (!priv_state)
+		return 0;
+
+	global_state = to_dpu_global_state(priv_state);
+	for_each_new_crtc_in_state(state, crtc, crtc_state, i) {
+		if (crtc_state->commit)
+			global_state->pending_commits[drm_crtc_index(crtc)] =
+				drm_crtc_commit_get(crtc_state->commit);
+	}
+
+	return 0;
+}
+
+static void dpu_kms_prepare_commit(struct msm_kms *kms, struct drm_atomic_commit *state)
+{
+	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
+	struct drm_private_state *priv_state;
+	struct dpu_global_state *global_state;
+	unsigned int i;
+	int ret;
+
+	priv_state = drm_atomic_get_old_private_obj_state(state, &dpu_kms->global_state);
+	if (!priv_state)
+		return;
+
+	global_state = to_dpu_global_state(priv_state);
+	/*
+	 * Virtual planes on different CRTCs can reuse the same SSPP. The
+	 * per-CRTC and per-plane dependencies do not cover that handoff.
+	 * Wait for the previous resource update before programming hardware.
+	 */
+	for (i = 0; i < ARRAY_SIZE(global_state->pending_commits); i++) {
+		if (!global_state->pending_commits[i])
+			continue;
+
+		ret = drm_crtc_commit_wait(global_state->pending_commits[i]);
+		if (ret)
+			drm_err(kms->dev, "CRTC %u resource commit wait timed out\n", i);
+	}
+}
+
+static bool dpu_kms_can_do_async(struct msm_kms *kms, struct drm_atomic_commit *state)
+{
+	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
+	struct drm_private_state *old_priv_state, *new_priv_state;
+	const struct dpu_global_state *old_global_state, *new_global_state;
+
+	new_priv_state = drm_atomic_get_new_private_obj_state(state, &dpu_kms->global_state);
+	if (!new_priv_state)
+		return true;
+
+	old_priv_state = drm_atomic_get_old_private_obj_state(state, &dpu_kms->global_state);
+	old_global_state = to_dpu_global_state(old_priv_state);
+	new_global_state = to_dpu_global_state(new_priv_state);
+
+	return !memcmp(old_global_state->sspp_to_crtc_id,
+		       new_global_state->sspp_to_crtc_id,
+		       sizeof(new_global_state->sspp_to_crtc_id));
+}
+
 static void dpu_kms_flush_commit(struct msm_kms *kms, unsigned crtc_mask)
 {
 	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
@@ -1075,6 +1155,9 @@ static const struct msm_kms_funcs kms_funcs = {
 	.enable_commit   = dpu_kms_enable_commit,
 	.disable_commit  = dpu_kms_disable_commit,
 	.check_mode_changed = dpu_kms_check_mode_changed,
+	.atomic_commit_setup = dpu_kms_atomic_commit_setup,
+	.prepare_commit  = dpu_kms_prepare_commit,
+	.can_do_async    = dpu_kms_can_do_async,
 	.flush_commit    = dpu_kms_flush_commit,
 	.wait_flush      = dpu_kms_wait_flush,
 	.complete_commit = dpu_kms_complete_commit,
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.h
index e39831a397b1..92f7defeaf27 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.h
@@ -124,6 +124,9 @@ struct dpu_global_state {
 
 	struct dpu_rm *rm;
 
+	/* Commits updating this resource state, held until it is destroyed. */
+	struct drm_crtc_commit *pending_commits[MAX_CRTCS];
+
 	uint32_t pingpong_to_crtc_id[PINGPONG_MAX - PINGPONG_0];
 	uint32_t mixer_to_crtc_id[LM_MAX - LM_0];
 	uint32_t ctl_to_crtc_id[CTL_MAX - CTL_0];
diff --git a/drivers/gpu/drm/msm/msm_atomic.c b/drivers/gpu/drm/msm/msm_atomic.c
index a8babf1dbe0d..e59b4cc7077d 100644
--- a/drivers/gpu/drm/msm/msm_atomic.c
+++ b/drivers/gpu/drm/msm/msm_atomic.c
@@ -136,8 +136,8 @@ void msm_atomic_destroy_pending_timer(struct msm_pending_timer *timer)
 		kthread_destroy_worker(timer->worker);
 }
 
-static bool can_do_async(struct drm_atomic_commit *state,
-		struct drm_crtc **async_crtc)
+static bool can_do_async(struct msm_kms *kms, struct drm_atomic_commit *state,
+				 struct drm_crtc **async_crtc)
 {
 	struct drm_connector_state *connector_state;
 	struct drm_connector *connector;
@@ -162,6 +162,9 @@ static bool can_do_async(struct drm_atomic_commit *state,
 		*async_crtc = crtc;
 	}
 
+	if (kms->funcs->can_do_async && !kms->funcs->can_do_async(kms, state))
+		return false;
+
 	return true;
 }
 
@@ -217,7 +220,7 @@ void msm_atomic_commit_tail(struct drm_atomic_commit *state)
 	struct msm_kms *kms = priv->kms;
 	struct drm_crtc *async_crtc = NULL;
 	unsigned crtc_mask = get_crtc_mask(state);
-	bool async = can_do_async(state, &async_crtc);
+	bool async = can_do_async(kms, state, &async_crtc);
 
 	trace_msm_atomic_commit_tail_start(async, crtc_mask);
 
@@ -322,3 +325,14 @@ void msm_atomic_commit_tail(struct drm_atomic_commit *state)
 
 	trace_msm_atomic_commit_tail_finish(async, crtc_mask);
 }
+
+int msm_atomic_commit_setup(struct drm_atomic_commit *state)
+{
+	struct msm_drm_private *priv = state->dev->dev_private;
+	struct msm_kms *kms = priv->kms;
+
+	if (kms->funcs->atomic_commit_setup)
+		return kms->funcs->atomic_commit_setup(kms, state);
+
+	return 0;
+}
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index b65702ac0140..2d95326b191c 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -212,6 +212,7 @@ int msm_atomic_init_pending_timer(struct msm_pending_timer *timer,
 void msm_atomic_destroy_pending_timer(struct msm_pending_timer *timer);
 void msm_atomic_commit_tail(struct drm_atomic_commit *state);
 int msm_atomic_check(struct drm_device *dev, struct drm_atomic_commit *state);
+int msm_atomic_commit_setup(struct drm_atomic_commit *state);
 struct drm_atomic_commit *msm_atomic_state_alloc(struct drm_device *dev);
 
 int msm_crtc_enable_vblank(struct drm_crtc *crtc);
diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
index 4c7d9a06cc22..0310af0e986b 100644
--- a/drivers/gpu/drm/msm/msm_kms.c
+++ b/drivers/gpu/drm/msm/msm_kms.c
@@ -29,6 +29,7 @@ static const struct drm_mode_config_funcs mode_config_funcs = {
 
 static const struct drm_mode_config_helper_funcs mode_config_helper_funcs = {
 	.atomic_commit_tail = msm_atomic_commit_tail,
+	.atomic_commit_setup = msm_atomic_commit_setup,
 };
 
 static irqreturn_t msm_irq(int irq, void *arg)
diff --git a/drivers/gpu/drm/msm/msm_kms.h b/drivers/gpu/drm/msm/msm_kms.h
index f25b31e502d2..104145b41fe3 100644
--- a/drivers/gpu/drm/msm/msm_kms.h
+++ b/drivers/gpu/drm/msm/msm_kms.h
@@ -68,6 +68,19 @@ struct msm_kms_funcs {
 	 */
 	int (*check_mode_changed)(struct msm_kms *kms, struct drm_atomic_commit *state);
 
+	/**
+	 * Track dependencies on shared resources before swapping the atomic
+	 * state. The CRTC commit objects have already been allocated.
+	 */
+	int (*atomic_commit_setup)(struct msm_kms *kms, struct drm_atomic_commit *state);
+
+	/**
+	 * Return whether this update may defer its flush until the pending
+	 * timer runs. Resource changes that require hardware completion before
+	 * another commit can reuse them must not defer the flush.
+	 */
+	bool (*can_do_async)(struct msm_kms *kms, struct drm_atomic_commit *state);
+
 	/**
 	 * Prepare for atomic commit.  This is called after any previous
 	 * (async or otherwise) commit has completed.

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-underrun-fix-7c884e487666

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>

