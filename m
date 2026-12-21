Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844504;
	b=sA6AsrNS6A6Jh4nw1+HwS41zffdV5YbJsd+fWOvSyQzJqvY0lvJXxNFt19W2GXz/JOOt
	 hjTqM12/FyGzkyD+9OkuaNpt74koAic0AC2zuwQNnrD+teoc5JK+Gd/F9HRM29hdCcfwN
	 AvZ1vY9iNrVvBr9Y0JpM+DAwEiaX5XBG6TMmMaYFp2TDA5H0tbkU1Z2SzhmHJIGdteivo
	 8m11elaaYqT5XWscUZoMzB05yGFAR+Bp45sQTYqdvbnUcB4aVlMWT64cq1yBkJF4HBgBz
	 afSC82qEfpAHex6DTNFMJ5PIkegR/vuU1pO52WRyKDUVQ1/mudt53ZkVnzaTEU1B6bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dxuldbZfI53TRRSEdGWNrwhPdo8ZOCLMwU+jtfCacFM=;
	b=a/QDxP//TXSTx2fYdgZQFBgCHCEDPSJpd84jZxyZaHXZQ5sL3VQ9SF+80fT57xkNqBUs
	 WJoKPYOwSx7YEJufp+WBsla2TFkuhXyc6bPy+GNOJLG0g+C+2f/RZBnOr6/ozaxbkvcHY
	 nai8gcpt1PnoT6+F2d8Uop40iYxu8rkOW4Ca5qCbXfkExUd5ITorjrr/zwr2cJeza/NU2
	 +YBQiE4Nhi4r8WWG36ZWZ3/ibt+cO++eGcNOqRKhmPBIFKRykKDqnJpYM2YNP+bTuULZi
	 YbMLN1M5233tbXvSYIFLOTHY1i8YPIfy1HHhuS+eHyi6u2LYZ1kJ0B7FOCbszmJKk9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CzNU0AWg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BFGnt3Ln;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFAD9606A686
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFAD9606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CzNU0AWg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BFGnt3Ln
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL8jpXN911397
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:15:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dxuldbZfI53TRRSEdGWNrwhPdo8ZOCLMwU+jtfCacFM=; b=CzNU0AWgScR1pATg
	UbGttKIcgzQmt+jTRFXLf+UXtOkbrh2sCLVVpHGXhh2cbO0eXSQSqiyzshBaM8Io
	uMwb0dtkKxbSB0VWlH4agKmOICSh4y+5sRk0gZb0t3YVzByelRVCoCCZkS4p4pG8
	pQS+AsnBGgY+YzcfHi8l0h3eJJDuWTWg4QygiZGo0QFgujAe2eDkUF4RAyHq7dnp
	pE2Bo8tb3m9ypqgK3P3dNiyf8g+9kjUzEHPmJiX9v9h6svRfENez5t2XKsLUDr43
	AzdS0rupqYIs5+4e5G1we9NjTqGcXRbn5DgKD14CwgDVspyA81S3rq7MRLB0B32L
	16S/Cw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx83rw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:15:03 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8ea828e2415so2059917b3a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844502; x=1798449302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dxuldbZfI53TRRSEdGWNrwhPdo8ZOCLMwU+jtfCacFM=;
        b=BFGnt3LnqRzIuRhswEASulPeF2S8H8HNAzp4IvWfWRr4FM43iiK8UyOqiKAQJ9SuZe
         yl6/YM9n5YgQdiS/PGgia+P7VNng21k/I9vlag5lA1rH+rQ6SUhxN+td/ZfolvlUWn2h
         k9wYr0lny7Agd/DwT+9FREtDl2tA0g/DHghmIwvKCDifEehujrBWYyctj2qwTcrL9+D+
         ASu2Gfu8eVApG/WoFnGsP6PhSoE4+LuyFSB3sixM3NPBG06FYK+y6jTjUL58XomsayPD
         fWT0mx8TDtKOSThykkP6+XQeoptMAwqafaluR5hoCk94FeigZz/rfEjc3gKJE9A77mUN
         XDeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844502; x=1798449302;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dxuldbZfI53TRRSEdGWNrwhPdo8ZOCLMwU+jtfCacFM=;
        b=a9JszLlSDnnVIHAEmdq2Csw8kvDqKTjE3ZlPen4MKT1pC529SpP7WDiMfYBonp40TV
         p3fWa3yt1k6EuNsu3VHsnVBoeh7KVbCvb3lVx8Rg/gks1Lw8bk7++r58f8NdNxn97Y7l
         NLEes0ZEghpmbXTceakjL/HK96p9gpjlWtDTXyO3qVzGEZ4SU9kd/PSAnnyZPY4ce3Ec
         iuiqd+v0tllLzpRze6LEaHNo81Ynt7pTd2Qt3L5da4OdZRPJ6/MrTz2BFdZrrVLETXxk
         8D8rY05AbUucgI6FrunY939j+0zt8Xx3Wv3hCz46HEahcogzIZ7BEa67FbtOzedZCn5Q
         pUqg==
X-Gm-Message-State: AB4q+uHEu76whPlu4NI4vi7acQ4VKRJN++O+msjszmVYAyKiV5WVRKe3
	mIw77N3SPE5mQsk2WSjRyF5BsPRAasGKJN0+surO956+gHSg29dpunggJL8cAgLPUZUCnzoOD72
	OeDtxhiQWFA7Bsw4wPpXbOH2roPNAPpypcmoMcJ/x4UI+PJE3lJJZC6KVjSV0xsWp0lxJ
X-Gm-Gg: AZFdTZcTIRBSsSHnDcJwQo+FLl7lq8WuAdgyg+Sxa3sNaVPNM8mqlwgRHiAg8jNOKnt
	jyHfveS7ml36c17JKEOu7YSvcR3zole032QnNDlPwuxaLWrKAOpUdXAfbXk089Vr4pE2m5AewHz
	hOxU6mjIcKVEAr9FH9mTHh1iODoZVwONzWgze5uR6jzfUEgV8XWBbBlGDgdV8mtCDpJjyPIDHMI
	PVoJ3PdckMvuUSaSIf7O6XEtnPFYrAe6OwP73l+JuRHFkh/PrKXS/M+Kz3FZqmm3Ca0Ubte8715
	dwaOBkUq0Fn4GPaslf7HN2YUbI6ZJmw28dmOs53lprblKb2jwtRkAQKOSEGaoJ3dquiajJnqQlR
	JdLGp+6745XB+sY/jfXjPcSjl2uGDWzfgYltSKFTlDdW6C2hsDdSBWD7vtVku6YD6Jr/hT0YAdL
	nt5vHlg1iQ6tznUfKa368vcHJdFa873grHqsl1
X-Received: by 2002:a05:6a00:a0c:b0:8e3:671d:c37b with SMTP id d2e1a72fcca58-8f246d641f4mr4526314b3a.34.1797844502422;
        Mon, 21 Dec 2026 01:15:02 -0800 (PST)
X-Received: by 2002:a05:6a00:a0c:b0:8e3:671d:c37b with SMTP id d2e1a72fcca58-8f246d641f4mr4526296b3a.34.1797844501981;
        Mon, 21 Dec 2026 01:15:01 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:01 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net,
        antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v3 9/9] drm/msm/a6xx: wake up a PDC left asleep by a previous GPU instance
Date: Mon, 21 Dec 2026 17:11:37 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-9-edc3853202f8@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXz8Lz2VTxj0Tt
 w0Pwtyl3dFJLRO2vJoScZJX9HQhVUtKgm3ukLfIjX+9ztdUKpQ4loYWflzYWqm+RBOVUhfc+7dw
 TuTIXw29VJeS6o+d1djDOf2Um3W7V6s=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28ee17 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OV5pg2Og8C__QMJfv0sA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: pnYmwdDs-gWFENa_GVbxjjB50xRQfxJs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX2+41mEjs3KWh
 U32INGBMex5rsN48A9YU8dG+0o7JOz0db9H/YGoZ9LFYXWI2S+mwmZuOrnhfyypO2IJuAzksgqy
 QDfv8X7vnvW3FsODwQfKoqdhyFrCovDSrbPPDQUF7reEcDn2TXER06UHUtRf/YEWjc3nRAh9AAK
 FPkdsp/gKlD1CIfEuJ3Ekygl0+/Om/LHQx4y9pEg06kMQdlxO8kp2ZGf17oobCG1bRaS1r5U4C8
 BOFR99d7IUCuGO3XFVbAma5OTwfj2v75lpja0WbgZ8GL4As8Y+az4IAHDiCFt0hpC0Vfuopqn6f
 29tHilajRobkmm/Lk2hd5BL6EsyzMSN9s4K7s68GTUuUJhThifBJ9qQN8flYk46r2M4/K76IIKr
 wnylR543aCZsZxq3VcGy4EP4ASNsUGzlYmDYTGkF37EwGB4rsvipT4i4XJpIDvDNogr11ggzrGA
 +OsNB+96nhjCBVAHwzg==
X-Proofpoint-ORIG-GUID: pnYmwdDs-gWFENa_GVbxjjB50xRQfxJs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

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
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index ceadf6ada462..c40ddf265c44 100644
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
