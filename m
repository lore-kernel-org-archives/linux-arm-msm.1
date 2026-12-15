Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322914;
	b=uNa+CZcbVCFrYNX57wpdKoOWEfWi0HcPwZiLou/r55wfIGdNjWIDFPB/F4S01SEYhN2N
	 pgPH8hYP02OOho+pFlgBu5QrkcCrT9UnSjH8THD5zTILN5hpBmmkUia1bxX6nen4aY7Hv
	 GHdVgquG87CmOjHlfX8X4CQDv29nqi5fvBjWGlfnMEXND+3N4WTCdPvTVrTGFkfgFj8xp
	 Ve/AtdxUrzXTeibYeA0T2d1GezpDggjsQ/UpSs5NuhVOxHOSWpMO6J8i9T3L+4TUJJgBD
	 53JVI5s57vjNWep9jSMkwAgvlibErc7L5CUVV7Dg+xD2dLaGH70ovLzQQxb4vDHHXEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322914;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9tcN0qsf5O8p3jnKUvuZ8csa1Mfg0rAUBAoeMW1Ku1c=;
	b=q4GpVvEjZj3l7XxFd84tsLeDahTfOEG6fQrRFtWIl/47+e8u5ErKEKZzlndhGQZoi4K2
	 li83+iNWOfCC48XRemiKpMRrWDCbihZNtHjAMfUCo8YLGALvyoB4+C5Q94QxNWZmB0jJB
	 w3QeBtwK983lNmgKR2oGEUGBLqw5oKeIPRuFC+68YsTe/oAriJPHe9qOuUpO2u22jNOAd
	 +qgBj9mXES0Jx+tIs71CGzSLvus9zEa/romkXo8sRTOs13Mc3PEhy1x3oWaBz4cxy9eNs
	 YR0+jfZMihW21GObSncFKUkZVr8+M6PsV17s1+8cRfDxdNXdwWXwaMQ4TrEeCeXL6yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WxnceleD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=chxe5D0e;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB74606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB74606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WxnceleD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=chxe5D0e
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3G4oL2170146
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9tcN0qsf5O8p3jnKUvuZ8csa1Mfg0rAUBAoeMW1Ku1c=; b=WxnceleDwX0twWHj
	ltiBdwss7e3r6J8lMiCg5IWrv1KQ7gjLV8ibyvdm2E3XcansHI5HTV/w3ftvt9fc
	/qcMjxnmuc4ZHrtvsjL1mGHOuh+HP84TyONNjkjNMkI5r+ro33NmJr9LIdRFXpA7
	QP0L1YmAD+osgDN0xPj/d2yF0dscDmsqCQOQIer9na54oHJo2QJrKx4dfryXf1lz
	Y/l7L4iqGxHNvza/AAczs3Ka1OKL73wvgsz4kjuyLYAFUgXE1NJoRCH1yB7NFdjG
	u6iWPUBZqPk3vQNKIN/NP/FUySqcqDBA3YgrPXqvO4pbbWGh0FCdfsa0jAEymD//
	KBmolw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja97k1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:52 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386df943355so600240eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322912; x=1797927712; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9tcN0qsf5O8p3jnKUvuZ8csa1Mfg0rAUBAoeMW1Ku1c=;
        b=chxe5D0eYwYZ8U1WFRq37M8m2rZU6LNJixPVECB++p0ZESHPlrfr0blYK06/Y2ThTa
         V38DpA0+6flT0TNTLqajc5BS0xZMCOrn4E7GzZ08UgumH2OVSjCl/EO9+4RwRBomKfnX
         gV77Y92IiVxp3Nz9rS/ffH8n44+jHrHvy+UGLLddMCr3dwEVQ3hMRokpHgkd+pvBRXlj
         nPsX8XP1fqOXKovhyl9rCSUVWvj8iiPLkE3w18fDCT0QIRKXfYGy7JayTxRrBccuDjVK
         cHCNGd2nrKy8o/Y+v82qmks9Rx5KB6Bg/aP8PZ+EUYIIpON5eFExwBwDS/bzWlE4g5bt
         RKSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322912; x=1797927712;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9tcN0qsf5O8p3jnKUvuZ8csa1Mfg0rAUBAoeMW1Ku1c=;
        b=jdUFX1s0ruXjo3Vo97qf7+IEn5IMvQb3+Duv5+VO1Kcvu2d/IHnwiHKrTBV1fbBoXi
         PctYSQvPC6zt8CUYCucq9euGGL4TFI2xX6NsXuXx4gJRs2LpgTi62W51rI1ucYQgUdAy
         5ABLYMdo2ojkKORi7xJAurO/KOSqOgT7BXKVTnQZ2GNjynYgNAdkmG1HRMXCNMLMhdI4
         5ORehMYZ9XzYH6YJ5aHnMXxBecq/om7OsnFNAANErVR7zr8CSsYIG9SyprfqAfM4K9kC
         ZhTXVEixAKbj/MJV5XccOUcJF7Bwg0pYpOO4CaIz6WhiRVhFoJ4/qeUNFtGL7sGu8ucj
         XAqw==
X-Gm-Message-State: APuU4Z903DmhcpNTgNqoKUHpiRvAJ7EoMQkSJ33SmbpyeHPVGSetubHH
	fbXBXqOKKy1KNAVlmXu2SRaPyFo6GkwiYjj+giHGpzMnyhCkO6nNJ4NbK6OA/2SquHqiU6hhoyI
	CYdmb7amf893vfDoWxYOyO/pGOcRQjcaPdA2/lHsI2zCH2Y0/73x4LVq3kCB1SrCFJsdI
X-Gm-Gg: AZFdTZfsDqxkKrD8CKGQOxigFbEHlwBUtYUuSKrvBZG43JRL1Q0gS52Rip5FnmaRXt5
	ean0zjA9jKYVOzYPkogmVA6vUmFrxUgnvTmLE+GdM59GKXtL64Z+tG/MXkbkNrckfGaJFAvZ7MU
	xWViNNudX+dQkxycAuvo1DHO58o1OQrrBVgNc+SB2QUgAt4GW8kweDbTtc9y5nWnQIBVMb8k3Xa
	yQhgFGILgr59boz1xtN0uDvNLfUmPPgbWFHqs1o0zQpnCyfJiezBxtDiwEYpQtMcj0t76q8fy02
	sRl53zmZ6FZwZPKcKgYtzO8oyPas8n8S1OfPXRD0vCciRkzDGcm2ScEmItkYOFodeSTyW4NZsIe
	cJwr5XAbGhANyWxGr6yM7ehzzYR+bJ6nac5HY+wgJyHS/vxbBZ6/rxpgecRy85FLihqZ9xU8Mk/
	In+T9fPppESdSkESyo36PUuDuAVaFY/g0O9SWE
X-Received: by 2002:a05:7022:981:b0:1b5:d170:6393 with SMTP id a92af1059eb24-1b785fe2497mr1292059c88.6.1797322911996;
        Tue, 15 Dec 2026 00:21:51 -0800 (PST)
X-Received: by 2002:a05:7022:981:b0:1b5:d170:6393 with SMTP id a92af1059eb24-1b785fe2497mr1292016c88.6.1797322911386;
        Tue, 15 Dec 2026 00:21:51 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:21:51 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Antonino Maniscalco <antomani103@gmail.com>,
        Sharat Masetty <smasetty@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v2 6/6] drm/msm/a6xx: wake up a PDC left asleep by a previous GPU instance
Date: Tue, 15 Dec 2026 16:19:16 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-6-c54133fdf882@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX0mWVwHLRhKdM
 33EY2LXLKUBeNZSc4Cpr+xALFt/ISeyj3fTNoxQFum59QLJver1P/KAUMCdXaeuZHd1Ho6O0Y2s
 J/SCg81WQGrGqhYbXUMP9+buUvLPy30=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b20f8a0 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OV5pg2Og8C__QMJfv0sA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: Xc3QCQlNEYLCw4OHk0bo1_53kSU7hHyy
X-Proofpoint-GUID: Xc3QCQlNEYLCw4OHk0bo1_53kSU7hHyy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX/glQUmE4H1iW
 teU0pkfoqy9vFW9qwr95Dze7WObJ1fGBXN8DzceoFtOnKp/YKmE3+Ffitxkkxm1+oeQ2wxgsadc
 ZAuuCd3DIHsQGDHO44RRUK4cu3Kg28jnB9zpZKdgOLyvGh5+rLsxeaUE7OX1RsuNWHAON+ggMsW
 ugdt9GBVZX3tTpJotC8ouwP2xx8UVHEcAtANOQ2p9aW9ijKYMsnTP4V+hTe0cx6ZiYMgyr8hbMW
 7Gg8lPCh7W/ZFGAcGS5DeCrNn+Rk7rFSTRgXlVk+4dnphPxZTrsgIRLc1i582/RogycymDeAXBu
 Adl95UusCVEYCDWPYFw0WL6RrE64+UvMe2RWE/zlBTPAR+E681qh2kFEp/9JrgSK5QgvmxLgIo+
 zb7AZvScvdV89n4z7b7sGUjN5iJvb3Jr9LaPm+7wKVLCcarGjoFdEtEiHM5uTBEn3ZGjqneuBrl
 ca1K1/VHOz1XJ15NJVA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

Since commit f248d5d5159a ("drm/msm/a6xx: Fix PDC sleep sequence") the
PDC is only woken up when GMU_STATUS_PDC_SLEEP is set, i.e. after this
instance put it to sleep. The PDC lives outside the GPU and stays
asleep across a GPU unbind/bind, while gmu->status of the new instance
starts out clear. The wake sequence is then skipped, the GMU cannot
reach RPMh and the first GPU open after a rebind fails:

  *ERROR* Message HFI_H2F_MSG_GX_BW_PERF_VOTE id 8 timed out waiting for
  response
  *ERROR* Timeout waiting for GMU OOB set GPU_SET: 0x0
  *ERROR* gpu hw init failed: -110

Set GMU_STATUS_PDC_SLEEP before the wake sequence if the RSC status
reports the PDC asleep, using the same bit a6xx_rpmh_stop() waits for.
a6xx_rpmh_stop() always sets the flag when it puts the PDC to sleep, so
within one instance this only happens on the first GMU boot after a
rebind, and the wake sequence still only follows a sleep. Move
the bit selection into a helper shared with a6xx_rpmh_stop().

Fixes: f248d5d5159a ("drm/msm/a6xx: Fix PDC sleep sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 90d4bd72f9ad..664a6c2ea29f 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -619,6 +619,15 @@ static int a6xx_gmu_notify_slumber(struct a6xx_gmu *gmu)
 	return ret;
 }
 
+static u32 a6xx_rsc_sleep_mask(struct adreno_gpu *adreno_gpu)
+{
+	if (adreno_is_a829(adreno_gpu) || adreno_is_a840(adreno_gpu) ||
+	    adreno_is_a850_family(adreno_gpu))
+		return BIT(30);
+
+	return BIT(16);
+}
+
 static int a6xx_rpmh_start(struct a6xx_gmu *gmu)
 {
 	int ret;
@@ -653,17 +662,13 @@ static void a6xx_rpmh_stop(struct a6xx_gmu *gmu)
 {
 	struct a6xx_gpu *a6xx_gpu = container_of(gmu, struct a6xx_gpu, gmu);
 	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
-	u32 bitmask = BIT(16);
+	u32 bitmask = a6xx_rsc_sleep_mask(adreno_gpu);
 	int ret;
 	u32 val;
 
 	if (!test_and_clear_bit(GMU_STATUS_FW_START, &gmu->status))
 		return;
 
-	if (adreno_is_a829(adreno_gpu) || adreno_is_a840(adreno_gpu) ||
-	    adreno_is_a850_family(adreno_gpu))
-		bitmask = BIT(30);
-
 	gmu_write(gmu, REG_A6XX_GMU_RSCC_CONTROL_REQ, 1);
 
 	ret = gmu_poll_timeout_rscc(gmu, REG_A6XX_GPU_RSCC_RSC_STATUS0_DRV0,
@@ -968,6 +973,13 @@ static int a6xx_gmu_fw_start(struct a6xx_gmu *gmu, unsigned int state)
 	else if (!adreno_is_a8xx(adreno_gpu))
 		gmu_write(gmu, REG_A6XX_GMU_GENERAL_7, 1);
 
+	if (!test_bit(GMU_STATUS_PDC_SLEEP, &gmu->status) &&
+	    (gmu_read_rscc(gmu, REG_A6XX_GPU_RSCC_RSC_STATUS0_DRV0) &
+	     a6xx_rsc_sleep_mask(adreno_gpu))) {
+		DRM_DEV_DEBUG_DRIVER(gmu->dev, "GPU RSC left asleep, waking it up\n");
+		set_bit(GMU_STATUS_PDC_SLEEP, &gmu->status);
+	}
+
 	ret = a6xx_rpmh_start(gmu);
 	if (ret)
 		return ret;

-- 
2.43.0
