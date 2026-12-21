Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844498;
	b=KVtAnLNVo11Scy1qOufiLS98ktrAXRn4lYoIUJTwsWhht1DMmoeqXyEtziATw1y9y+9r
	 9Vi9DrOnY71Q9T2ZQNk1u4YbT1HJB22i/oTBlScSBNnPLfmDh5QLxSubqGsm4GTu9AKJn
	 9OlGtz84T/RD7Ntszfzsr5bL9Uv9k+u/LetKLzw+r5K1Q+3geIaMblfhF7n62nlywdCXc
	 AMimdVPriM0mOXYaCIBumqZhmwiBZbW8Yujvq+G1A3Mjs4kTs9WlisGkSahSmTuXRoYJJ
	 LOVsVdlr5gGXv0+tnKEG8X0k6Ql4KmudyPaivMFfLSmrVTMaJLTuj5VTZYpaDHGgUUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844498;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9tD/y+H+EMkxT6M8OsjaIEiAKH8DpEvyjhiH4MCBMQs=;
	b=Ua649/4jmuK0bh1zpDox8hQHwa2Fj2a68r8MZY3HSabhkMUqe7fB5IJMRkHrCr8FNuoY
	 ahXlSzwghl3+kfrOs5hFkTBc5437psNahSgwxTbHY424glswX/ARgBQp7Mxw4BzZnA+p4
	 A6IGPAFntIFfm263N1RIIj9j8VvojEgpGc22QUPvx9JaN1PWTUNRhakVj4Nk0oOnWmHt5
	 6L1WUMRKO7rdjbc745D5S9GeNCTn6eS5X8/S32WnZ3SoBlHcD+LVlM7Re9wOp2P4jAkgj
	 vEafDC7UAndVtgYTLZpqwNB9mU1gA2kJEA01bk+MUvvUC5oydosm9Ak7tfM6YN3cVRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jyoWbhFw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VKhKvyTF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02D7606A680
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B02D7606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jyoWbhFw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VKhKvyTF
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pPbr1847009
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9tD/y+H+EMkxT6M8OsjaIEiAKH8DpEvyjhiH4MCBMQs=; b=jyoWbhFwfITzvlm0
	CNVNnhJ1wo2orqU2fmwlpPG4yCA8CE1VtIWCDfX/LfcVp1VM35zDvG8K951I6EvE
	fgX4gZuTFNjqhf5CqVqGNXbsWWoKY5KNYiCkWV+9KI48CyIlzJWSTKaymlP48/pa
	hZRrIFb+B8Xtg4vzapPHQoH0obAghCZ+ckqUAOKnQnMvqETHK1sSHQpSeOlyvYWa
	2GNuPAZ/CAdspNPfXxafCyS3mfJ8sRB+mgwbYGchpzBmka0yjPf5dEWru86azJOc
	s4tUQoieqJGg8gLlFU6Jrd9FEu91F5M1VmiN453Gt23tUvjGCavEEYLzrKb1nwRW
	4uXaew==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8hkw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:57 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f71af31576so9881795ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844496; x=1798449296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9tD/y+H+EMkxT6M8OsjaIEiAKH8DpEvyjhiH4MCBMQs=;
        b=VKhKvyTFUTthAkVX/O8zo52J0YsiuRdi8pU4chPKwiaei66Yrlj6hieyYmA/KmdcLK
         Pl9hbQgcfiE97yg1BwOd7MpoJ0REY/U5AGn29Q8Dgud13jW2uLie6CUv8bCRJeJ64/gr
         ye+Vu7xIh0BCBkHqUcjmp3qbjZqR8egsCrtUlGWdCxv6SBddBSXWkx4GZtbxlWZ7loMz
         sTLAf31+KC+IM9XINgYTjSwf8BLCE0AxfILVc9WrsKDyDLyr+WvlL/UdH5LqPDKUL7j4
         a/J6oDHK90XeI103aHX2P/Icu5Fw26oQqB9N+GprE1ho2DBL+H/vbGJeYucNJY76W3uO
         QN1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844496; x=1798449296;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9tD/y+H+EMkxT6M8OsjaIEiAKH8DpEvyjhiH4MCBMQs=;
        b=sQjrXqoIc6JjXdSrLz8sqjI2Oif9mEeq/hG2leo0oar1c4kz1bKSlX6ow4v/LDu5pv
         VqFYdOkEb0w2URZ6jUJZJ16dpatMJRlFpl6HmvQLYUQW1rzq2g8znglgGMVw2jYqRMLi
         ToweMi5rdWDO4kW2WLnB/DhPNlNFAwm8U9s5u1mhRmnC2qN/XztnyFOk7neoIshOWAkV
         6399S4iG3xZ0yYnd4axHaf4nECqbe0Xmy0V8JdSFH7fBXusILn6rjo17EGqbHuM/xhJo
         MnsKGU898gXIAsXFdOOfBh85EpwjuH4+8HX2PhEmRksNvilJzDd6jni5/6WOKObt3OUf
         5SbA==
X-Gm-Message-State: AB4q+uHhlYGEiVZjsy7zI+vT9hYZwqsiBbYlOkbB6vCw2O+50Z+NCwaX
	k7hnzevNCRW8iP7ioDnBziidM51CA9iErAdUpeik9NlDFjfsjwp85DSxm9wob3hjg5qz6G4Ypk4
	fi+//hldX9BGS2It9y80BLfinqhWFUysTVPTYIeVbDg2bOJd83CJDD5pkKmzM1ejcv//w
X-Gm-Gg: AZFdTZfBJMJHyLSVwVTi8oJZcAQC6nHrftYhmg5ioUtoTJXmsn85ImN4OdLQLTrOPvB
	pwrEwEn5ju9WbGA04IXjS9PVGHcRnRLJsZ+HBhXI0m7q+sp+nzqmqMbHy5lNapjbof8cNAfJE8x
	GPMZXiewjA4Ih14L2n0b0QvAGotno1F4PGWc4bBlYjaJwtnDO2s2cMrVwQn/g6m6ucIxakWS+wY
	Z5qV4ShcDKywbPjUfj34nZ8p93N4Bk3qPDonVY6Z5ENhSQ0a0bn3kc5rfjuPdlYZC5TmpSUWIZS
	IptHc3vl+QuX/CGB3GK706vA/0w/+BiLnfyIOlEVlBXU411ZGIHyclmdIfxJ4GOuBZDJXc7LU4v
	sgz6bu0Jyf2ow8ZIdPGd+OgFstbRCJzOtu00OoH/+DB1RSZ3O/YTXVx/CmbCxKslZGTzopyXs/Z
	aTJhrZ3gue2LcF8SDtIS3tW8HS1olSXU5dg1AJ
X-Received: by 2002:a17:902:ea01:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f590f21d80mr52808295ad.45.1797844496369;
        Mon, 21 Dec 2026 01:14:56 -0800 (PST)
X-Received: by 2002:a17:902:ea01:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f590f21d80mr52808105ad.45.1797844495941;
        Mon, 21 Dec 2026 01:14:55 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:14:55 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net,
        antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v3 8/9] drm/msm/a6xx: clear the GMU TCM retention on destroy
Date: Mon, 21 Dec 2026 17:11:36 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-8-edc3853202f8@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX63nAGurB2jLC
 reuiiio9LD4ISLUdd7pOm4WWGDtI5euN63Xr2NSlvDCokjMJwx5KjwDNGK53hDh5sriRFRGHjSU
 sAh9iG2mtza1PUP16ZTonqZc4jq7GMM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX6fVnhi7pf9Kt
 NKsOgZjk5SEccEpLYeW6dnBBM0zR3jap7uGk7yB9zg7bYd8cUG6UENSbPTy6Ak0z+0ViX2d8nsb
 A5o13H3H3MZsogwq5Y3d/O9+QKoDf1To71nkSj5BCDlNGjINz8WvmzwKR6zt5be5qS9//RimgbZ
 QvQ8hhsFAYKVb5p78iBoiNUuONDi4feWrgGtt0lDdvfBBfMTEVjNABB3CGpJX9BaIKk1W9KpESg
 rpdwkaBMKQd1oLeNyqKo8nMp8TrNO5nqhHnjHUvr2yn1lHJ+3n08ZJlzwTSj1EwclaedvRfR5l4
 73b++dXOQ/TxXSqpaZs8t2+lBitWhWQWCdNUCqTl45v1Yd7YGXlsBu1JIVLAHn5+vMeAaQs5z7T
 Mk2gliKv03U9E0vm0GvcZCJWoeVERNtxHwonxQhbgzmwOQC2cFET1w8I1KQDq/93Oz6zXtdIiVG
 9piIWJ9vXbpsFhaIx8Q==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28ee11 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=2aEz2wFtjhfY9F7XtvgA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: IGmdkSVQOQuRc3hhBHWr4QalffqEc2aH
X-Proofpoint-GUID: IGmdkSVQOQuRc3hhBHWr4QalffqEc2aH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

a6xx_gmu_resume() warm boots the GMU when the TCM retention flag
(CX_MISC_TCM_RET_CNTL on a7xx/a8xx, GMU_GENERAL_7 on legacy a6xx) reads
back 1. The flag survives a GPU unbind/bind as long as CX stays powered,
but a warm boot skips a6xx_gmu_fw_load() while the icache/dcache/dummy
buffers of the new instance are empty, so the first GPU open after a
rebind fails:

  *ERROR* GMU firmware initialization timed out
  *ERROR* Couldn't power up the GPU: -110

Clear the flag when the GMU is destroyed, so that the next instance
starts with a cold boot like after power-on. Skip the GMU wrapper and
RGMU, which have no GMU firmware and never use the flag.

Fixes: 4b565ca5a2cb ("drm/msm: Add A6XX device support")
Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 48f61b62b58a..ceadf6ada462 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -2167,6 +2167,31 @@ void a6xx_gmu_ifpc_update(struct msm_gpu *gpu)
 	}
 }
 
+static void a6xx_gmu_clear_tcm_retention(struct a6xx_gpu *a6xx_gpu)
+{
+	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
+	struct a6xx_gmu *gmu = &a6xx_gpu->gmu;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(gmu->dev);
+	if (ret)
+		goto out;
+
+	ret = clk_bulk_prepare_enable(gmu->nr_clocks, gmu->clocks);
+	if (!ret) {
+		if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu))
+			a6xx_cx_misc_write(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL, 0);
+		else
+			gmu_write(gmu, REG_A6XX_GMU_GENERAL_7, 0);
+		clk_bulk_disable_unprepare(gmu->nr_clocks, gmu->clocks);
+	}
+
+	pm_runtime_put_sync(gmu->dev);
+out:
+	if (ret)
+		dev_warn(gmu->dev, "failed to clear the TCM retention: %d\n", ret);
+}
+
 static void a6xx_gmu_destroy(struct a6xx_gpu *a6xx_gpu)
 {
 	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
@@ -2182,6 +2207,10 @@ static void a6xx_gmu_destroy(struct a6xx_gpu *a6xx_gpu)
 
 	mutex_unlock(&gmu->lock);
 
+	if (!adreno_has_gmu_wrapper(adreno_gpu) &&
+	    !adreno_has_rgmu(adreno_gpu))
+		a6xx_gmu_clear_tcm_retention(a6xx_gpu);
+
 	pm_runtime_force_suspend(gmu->dev);
 
 	/*

-- 
2.43.0
