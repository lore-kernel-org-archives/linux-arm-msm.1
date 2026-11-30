Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021814;
	b=B7d3gbABKEEvaDbDUuRoM1WWkiHxm/LMMtAhF/2gaFbDmDIzugUWA4RUazf+Lpow/aZ5
	 vmGHHTH7AlEFXScFZDuDBh48jrjQ6DowbxMhVAv5aJWh1n76F2co5Ju22oTOEKEveJLyv
	 WWra9p1Js7dhAnlDuhdz4D3AgiyXkb3H+tV286UXdNQhPGhMWNWHlqzmn/lS8L6m99aRR
	 DiYlZDJAg9MvQsQTL4h0H4toW5rV+YenRPTLpgQRO6fEz3pJNniUH31v+NRr+DRv5TVWr
	 5GevvZx2V9/wK29U9xyrLZWTffkhSnrrOrNEBrHZrF5G4CCcAVxjgmxLV3WL5DjKxcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021814;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cI3+4GumC5F/cYUFu2JKZRB+2M3maUkvmUP/UE4irrI=;
	b=vPoBCZ7G4RXiap5C/dpiupI5whzs7Jxo5CCmfTvVakaFJbox3mhziuUNkXg6jLYxEyHe
	 eQlYzcjyuHapQtPgJ+vSb5Jxg/f1bDTOfmX1yHzQf9NAdJtRYwCXvCRCF1mlJJ5l30Coq
	 +R+PC8H/yR9Y0gC6NFXOMRjdRQ6vzMKHhQkCT6GTzzmh32+BG/1q6HVNuYslc9pGZKjUI
	 62k2UXYW80/yEs39/M8MUvk5bpqKNoulne5G6ErFl2opz1/Qdgz4v045N4xtTyO/v/RpC
	 RPSxHxa5v0IMO1bToogrh86b+xSjRVSrva9NJSHI3qL6yT3LM4E3Vb3g2QKQUBeVRCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MLoM9WzJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e6rSQAGY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD23606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD23606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MLoM9WzJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e6rSQAGY
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU6n39q1639116
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:56:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cI3+4GumC5F/cYUFu2JKZRB+2M3maUkvmUP/UE4irrI=; b=MLoM9WzJzsSNVJAi
	f3OJUyVuvg75JTBL6SkqEWTI9LwwbPJ4KNr4svXeUlYC9Fe69i2Rv0IKpXWuXD38
	JTfSuebuwrPv6uU8atekMakzmhSW3qzVe2vTIjbZwwvpNJsaVY/y+1v8IPMrVsVY
	Jk7b0FbhfWQ+HT7D5Kyb58RU6t1MCDLKj/B6II75D4IsHqYE3r004kuUwn0guM1l
	I9a6DGrkq3HQpEVoTeKIJPIxNrDgjvh0sRnAYy50f2OIh2BFCa+rxhLftXttCmHq
	OH36jqdw5sXCq248N0yshM8o3mBlGiEHR1C6V6HLOZfVMmfHO01hmjbDPnopLRfE
	1WmkgA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477g0y4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:56:53 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so13678035a91.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 22:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796021812; x=1796626612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cI3+4GumC5F/cYUFu2JKZRB+2M3maUkvmUP/UE4irrI=;
        b=e6rSQAGYnXvgk3EopQaIPr+LBOjDuBkRVDrryq4jWTsv3bN2ezudgf7Dyf79aFpUzB
         eDlDGQLhn3+kn9nuzGhrOlyGlD/Tna6PvVr1Joet4tPlTk1Mp/pr8B+zTw1PCZ+Bl4J1
         Vy6Cse/C4FkI46KnXLOVw3H7N4wsOltbCFVr2rXaGFfYL9/OEWbCTrTsaA4Y9xLbXwCw
         wed/gXYdMGAwvuze25Dzi8KV14OmMO0rVExDy0ael0aBAEZBEHmvCX47yc20dVndXMnQ
         IkTBM0rDbz4PZKm3YPMTS7kamki6GZ6Fqgi9ckhqPu8Fdhlndp99ZjsCpjfkmp8SUwL5
         xJlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021812; x=1796626612;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cI3+4GumC5F/cYUFu2JKZRB+2M3maUkvmUP/UE4irrI=;
        b=o62bfdU222HlVM/Zbj/YnpcHzRKlXUA0VzIPMzhlGgzZUk3T44i3Wa0Z7RTNOtIETD
         qRfJtg1eS+M6N2vp5iDD7iYW8jollK4fAzRxkHVJ+ONa1Q0bAqhwUUqQmoF8U/mYA85M
         Dvgc797f7kzwRE+7NRn1TyJB2VbAlBz9eJeoxWCKQOlZQczQUw+doWViLB1rRilp8No5
         o4spyLZcXMS5GpUdGn/fpiDFB5HiApaQ7lf2nwtKIeUt5OX4Bij12UbRVRpJse/OiBaa
         m3rdn2ZCH/dBjthhNkNOJy55Qo9rqrECR69PbFWtt3UP/k4kvXP6vfRgN0mLoxbxBrRg
         Pm8A==
X-Gm-Message-State: APuU4Z+JYomggBOagjqUSr8UqM5c24Ggr637iGJp97x4e1fxKB0W+K9S
	g7NnzyDJ4k0maX2u6Wi3hi11clOZsiX88p5MYW0pTJJ3SEO9P3bLi3hUDrkCoRkz1GbjkiXajto
	QA2DBKBRb1q6rV2ySF+LxiecnH6qjxVZYuqg8+CTpwwhMNomITJrRUCgIP4iTkyX4Q86Q
X-Gm-Gg: AZFdTZfqi4ZQQ3v6QpYhW7ZJpPsExodchDA6Y7Cdi1XbyWj/Ig4g68r/Z9WMN4SSBKk
	7g8rCjIQ6JWaR6+LOKUnF29ibNPcIOUWrtGAAnA2dLk/MW1LassJDkY6BBEuqx5R6KJhQTmNcu3
	aWupouD3A18h5sns4D4tce8iZqhjD2Q07mVt83uGbwpsvfMSj3X1avKkAlqOTDqjqK1wOj8ruHC
	hAOgL5i9RJjvzxd19Uzu8/3noOBpDDynQWT5iHDsa19UN6HwX6erHeUHsjnwmo346H3dSdFncZV
	mZxanef0ukYZiAJfyXPgWVDwT6Z/8avodyelLW+o0S0iO1dkQH5nF8xO8Nvk1wSjtiqNCF5MiKZ
	YLOi2Gx3U7/ycDVPRaFXMtDv/GICpdLPlxH/up6OTayVlzHapzFLi1cBz/8+QjlKY00quF1kE/A
	Za8cBJaJrSZWmf75+7mqnOKXlg
X-Received: by 2002:a17:90b:2e47:b0:3b4:1884:9846 with SMTP id 98e67ed59e1d1-3b41c7e0d55mr29313200a91.6.1796021812045;
        Sun, 29 Nov 2026 22:56:52 -0800 (PST)
X-Received: by 2002:a17:90b:2e47:b0:3b4:1884:9846 with SMTP id 98e67ed59e1d1-3b41c7e0d55mr29313184a91.6.1796021811582;
        Sun, 29 Nov 2026 22:56:51 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.56.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:56:51 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, quic_kalyant@quicinc.com,
        quic_vpolimer@quicinc.com, quic_khsieh@quicinc.com,
        jordan@cosmicpenguin.net, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, antomani103@gmail.com,
        smasetty@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH 1/9] drm/msm/dpu: clean up the self-refresh helper on KMS teardown
Date: Mon, 30 Nov 2026 14:55:04 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-1-c335387de1bb@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: FGMRDXhw_AfNrM-wpcuQq0hciDY1RFZX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNiBTYWx0ZWRfX1W55tEyqLkox
 38Ap8BZtG2CrRouj6rzowgSnrVfBXWyyUnhAfC1T5/EhpJN/zBW3xFlZoGnDjcXlVbVDelkbvqs
 iLmyqOpmpr7LNYDot6a8L8akOsaihYs=
X-Proofpoint-GUID: FGMRDXhw_AfNrM-wpcuQq0hciDY1RFZX
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d1e35 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=oDgR1yVhYMtPdC3DAJsA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNiBTYWx0ZWRfX/MmBnkmzdXMj
 fSaeOxg1omEBEP5TYLdJn7PpKE0vdhGjgzh5O/5WLiytyLorI71/yxrA2GGLuE5u37pQkLkcWse
 gP4VYaP07OgGKAnOsAV2aoOPwmJ+aD4LVIlCJY1ioy25FDFfoTmAMCOeQrb/bM8erQ8eZ284GcJ
 Pq4+HpTNODVTy0pd1ntnn+yvh3ama/9i8B3R1frN+pdTMv/0xesHehBSRoen1pRFV//OMeyYTGB
 O6Qm81mj5b+igTWGeN5lgXF/cOnK7oW9Gkz2viPefrTb2CAgjaapQnHRvoAvGc2xePGOS32O2x0
 KbjBkRTl5izhwgMHQnlhukCC2uIdLXMmx3dbbq71/JDjTDBqEMbMkwxfLGRjFAyBSrL5YP0OI8y
 ujHQsWMrc9dWUJTAANoJap1W98F9q/M2kgKSm90MjbxTlHRGo4fENFSMvUGrNP/8Quh/tUGmUUL
 WSbA8OWF+OCuqoaAiNw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300026

dpu_crtc_init() sets up the self-refresh helper for each CRTC, but
drm_self_refresh_helper_cleanup() is never called. The helper re-arms
its entry_work on every commit, including the one done by
drm_atomic_helper_shutdown() on unbind, so the work later runs on the
freed DRM device and CRTCs:

  Unable to handle kernel NULL pointer dereference at virtual address
  0000000000000300
  Workqueue: events drm_self_refresh_helper_entry_work
  pc : drm_atomic_commit_alloc+0x18/0xb0

Fixes: 1122697810e5 ("drm/msm/disp/dpu: add PSR support for eDP interface in dpu driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
index 1b6286dccfc0..efdde46f67f9 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -17,6 +17,7 @@
 #include <drm/drm_crtc.h>
 #include <drm/drm_file.h>
 #include <drm/drm_framebuffer.h>
+#include <drm/drm_self_refresh_helper.h>
 #include <drm/drm_vblank.h>
 #include <drm/drm_writeback.h>
 
@@ -905,6 +906,7 @@ static void _dpu_kms_hw_destroy(struct dpu_kms *dpu_kms)
 static void dpu_kms_destroy(struct msm_kms *kms)
 {
 	struct dpu_kms *dpu_kms;
+	struct drm_crtc *crtc;
 
 	if (!kms) {
 		DPU_ERROR("invalid kms\n");
@@ -913,6 +915,10 @@ static void dpu_kms_destroy(struct msm_kms *kms)
 
 	dpu_kms = to_dpu_kms(kms);
 
+	if (dpu_kms->dev)
+		drm_for_each_crtc(crtc, dpu_kms->dev)
+			drm_self_refresh_helper_cleanup(crtc);
+
 	_dpu_kms_hw_destroy(dpu_kms);
 
 	msm_kms_destroy(&dpu_kms->base);

-- 
2.43.0
