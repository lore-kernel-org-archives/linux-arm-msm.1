Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844340;
	b=N1Rglm1MXB1jm0GTt1YuuKXDsqBSmxSAh6eWkF520GuXfujwj5Fy63d3Hzgnl7H4zdK9
	 HE37XOgJwppUHQYNieX7aA8pgp10znaRVNa0wSsYsSaMV5g+i9WeigHiT+7Ga/OsRlf6Q
	 jUrWYE4MPfN6es8RoQsPMa6FVnjiz8x+C2g7tOmcloo0Ub5DHhf5Dk1+PnodhOJlGsUUE
	 hIxUFNcwFb9g2bGI97ltRpL05sKA6bj84HvhQi9fcBiYqb/DdIixWM0z5NTfXS0L5SZmm
	 ICYAPpjJeQDHXX6LbESe6DTz0VLS4bnjlOip1pVGXZ4pyyV+oXewPG1ZscRZ/T4XUEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844340;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=raA8N23KTyt51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=;
	b=2TMG41z/HyXMj8bKygLER6QnPl7zxgONokSAxlzKJZm6LNdKchAIB5UI/gdJlenlFDdL
	 S2RNbF/Y5lWFWTfHJG5vMNYIYG9c5xmVmdFo6VWBgMxVgYx1TvwqoMEWu7juy2G0oeiQI
	 UHflQVqbHoL/KJnbtJlsKlhfZHtIaE/9wnZc8wUmvANIPPPuJXmMjjGAmBFFApN34LOiT
	 dk0sn5wWvTy9oM+zg48GQ4NdPK+US37EPx2bxvChSv6fyF3qMXxIWT07sUfvoB2xcFuB9
	 oD1uK7Yy6GmtrcTGIw8Wrnt3PadacOc+kVvS4P8SbVykMazZ6qGjYWtKVdAbYNqrSLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H5iSf9Vo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hRa3N77V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B3A606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 19:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H5iSf9Vo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hRa3N77V
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FgGee1114400
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 19:25:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=raA8N23KTyt
	51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=; b=H5iSf9VouDzspnm6Izpb82yMAIs
	zhjtV+FHuLqoJ5wm2NWkFkB/W3HezmvvzWFT0EBmwMvIHxjw6rHxnfA6GVEWtCOm
	uwK+2laLWiwScFYgz2jRl/dcQENWFYeaw9426Y3UILqRCBjXrZbq3fK4QVh6zTft
	3bwSaWN1jZb4Cqy5WQBB5ujYDFRDgE2L6R9yBdOPo2U8Fzyq2IRdBv3/b98WmTrC
	Ip1pthT1fKVK97PfMjcAOalEEDz2+DqWGmyMnA0ExRHBxdom79onNRvhE264w6p/
	mkt2Cnt1fgCWYEu/HR2uw/mIFIT+7Rw/N9q2rUGkQCKkFN8PclO82TB+YTQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mr9ea6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 19:25:39 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so1015799a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844338; x=1797449138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=raA8N23KTyt51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=;
        b=hRa3N77VULkn7f6RGfPpPhPyyj9wQ7Ew0nnWtAJK0/NKcYCYoaDx8d18rvi3Rah4Fg
         bYIF2K1fWPd8byNCQwZsjybUHJn/RSmn6StdG5BXYQPrHcxjjA2nZ1OpL2lAmIP9/LL/
         Z4m+1lUY14xgKepSI6s0gm4puWqN871PazcNJnE/ZYo2uaRKg3wjG6+SYXr3WHpNtBOa
         GP7AXg3powiNVCVcfr58CG4FYlO+rF4WRU2aoSGA9u4Ws6O4c3+LW96YVfo3Xd6kJafI
         wJ90+8yK0/Ev1+oWB0t9sK561CO7o12ojDOuEPDbjanaB/WYluFbpdeEEMTqRFZYUUfu
         tfbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844338; x=1797449138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=raA8N23KTyt51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=;
        b=KQ2nEz9kQa/YwIYQQ6xr+WM4EiWhqx5oIvCmpsky3NLVDogRYsbOxr4/XtOhBChI3H
         5PuToWwIU1oXEZ1BLfpGQd/EOTcXSbTMxshnNj9H/nT0XA1hNMj/2ekLHywhO6VJMDY4
         jkmTcRRj1ZeAcuUmsYWBZe9mzoEZ0Oz5L4qfHCnj64Lk3H2j+AJwQczZzgkwdNgih7kN
         wHe++ZGnthuTUurUIaJ1g5kOhgiZ/rCZa8/YRu9xGGDo4pE5Uq80NsuBRTPTomC7W3k1
         ZyzhOWsbTUg/LDhwQWKS9+Kh8opJpPsCf6bI7QnB29/P571h3fReG+xGKf5xZYlfAYDr
         y+Tw==
X-Forwarded-Encrypted: i=1; AL+hErGm0VMa5FZ4ui3+mCdupHU/56TbwE2p45cK+VPm26g/T0g4viCHNUft9CIL+78q5NXX+1FDVHTnaHlbSF7y@vger.kernel.org
X-Gm-Message-State: AB4q+uEjsYiMbz4gilMp8E+HXRqgelbXzwgEdjTvEpFXES83qB3t1Hdz
	l7NVnTL7cvRjSs/RPLoStP+7RhKMIb5OvsTxBoIziKIHMqGYOJ7YuChc6gkPapZGLTVewcMCo0s
	kpKdB1wU7jXH3H9/euEh0UlNHRwPEmYnMfrycQdWNgDwuEEq77TbtKTGjZ5yG5R47GYLv
X-Gm-Gg: AZFdTZdOCewtXMfZ8fzvDFX2a7mrjhtqrlAQ4z+QDkB6u9w5RqR5/qfVvJ8okTzCwYB
	a217Ja/MhFpAlYWfmBOE3T6+MXhjM8uxp/XviiD6xLV2tFpMaxQz+mYIbus+XLH0W3wGLISMSlV
	fo7sf0kaQ2t9e9fHCZg5Sw7fPfT1GHZvPD7iCpCaF+qm04GPDbGxDjdOfAv9fn86z071ROzwWs4
	/toavj0dd6A1gB0TWLuN0Q7j260l+L8UiusiBMe8tYKwoq/P8q098mn/JsRknpkR3ADXEXA727m
	JwGuOne6VK04DplTfI4XPSL9V3liH0nlND1snM0IN/YFZi9uhCbWX7KKcPQ6TLstigiA/nZ6lg7
	xJxJtjJlGb7PL1AWOacSW0ZTVapd6NXMarpyJ8nadJydBX1EQduRGFWHVj8M8QQs5CzbO7Z2nrr
	3K
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr3953875a91.32.1796844338303;
        Wed, 09 Dec 2026 11:25:38 -0800 (PST)
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr3953828a91.32.1796844337615;
        Wed, 09 Dec 2026 11:25:37 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:37 -0800 (PST)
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
Subject: [PATCH v4 3/9] drm/msm/adreno: migrate zap shader loading to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:45 +0530
Message-ID: <20261209192451.2978605-4-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: UD6Ct9ytzobbiNeYzJ5llI_GA8wEbSzI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXy+BP0YBjBGru
 ki68qFVvz7HpPwiODe9gq2KKNf0F+1av6WZvT/401mhCzWGPGC+j5uW1yGwkxh9Armc974p4obK
 hdZN6nC+BYvi2tpqyAdNoqsnMZ290/k=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b19ab33 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=zg618T-2U28-L6wfSYIA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: UD6Ct9ytzobbiNeYzJ5llI_GA8wEbSzI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX487sqgqlgJmT
 3QToCabNmgia7xbTUBS1Bh7xRdNmCSHjk/hpep/Al7tGgg0wQFX6UyJVKHxnp9whyBfxmnD0e5j
 hB+V9H5JhtOTQw13PNDewHTEoypQfQeHpxb5YtKCiZOvbj2xdP4pKTSZ4mH5fWLRH9exnDe7o6D
 Dnz/fZ/eHJpqIAn0A0/KMH82ZlCdWtZiykJJxQtjiiKGud4jeWJ0IVxUmmNrV/n9A/GPiocVRz/
 ERh/OTPHyLpyM12OJQCtd47jn9sikq6tyyfOpHeSPaR9uKOWjFoJ4nKhokP9C/mZmTw+qCW4Dx6
 Mj8ef10JNvenNrswG7gb3SAiS9fQ3oJ8+IrmiAa+XIgYIqWcMSlpMZDEg2kU43f/Sc9OVvKS2RG
 zLFp5OePzNVUxqA6ft1A9sV0B89u20AbkV8N8deXYrqrfeBvcUdcrh8ddenvaar/jZ8ErGvLNYT
 Wb54Dx27f7yDWdhaNLA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073

zap_shader_load_mdt() calls qcom_mdt_load(), which bundles metadata
initialization, memory setup, and segment loading into a single API that
does not expose a PAS context.  zap_shader_load_mdt() also calls
qcom_pas_auth_and_reset() for TrustZone authentication, which is the
intended behaviour.  However, a new qcom_mdt_pas_load() has recently been
introduced that works with a PAS context and can handle everything
qcom_mdt_load() provides, along with additional functionality such as
shmbridge creation and retrieving memory from the shmbridge buffer when the
same remote processor needs to run while Linux runs at EL2.

Replace both with qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
using a stack-allocated struct qcom_pas_context initialized by
qcom_pas_context_init().  zap_shader_load_mdt() is guarded by a
'static bool loaded' flag so it only runs once; the stack allocation is
sufficient and avoids any heap overhead.  The manual memremap/memunmap
pair is removed because qcom_mdt_pas_load() handles memory mapping
internally.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index f527ea1aaab9..63a572a15620 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -34,11 +34,11 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 	struct device *dev = &gpu->pdev->dev;
 	const struct firmware *fw;
 	const char *signed_fwname = NULL;
+	struct qcom_pas_context ctx;
 	struct device_node *np;
 	struct resource r;
 	phys_addr_t mem_phys;
 	ssize_t mem_size;
-	void *mem_region = NULL;
 	int ret;
 
 	if (!IS_ENABLED(CONFIG_ARCH_QCOM)) {
@@ -121,39 +121,32 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 		goto out;
 	}
 
-	/* Allocate memory for the firmware image */
-	mem_region = memremap(mem_phys, mem_size,  MEMREMAP_WC);
-	if (!mem_region) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	qcom_pas_context_init(&ctx, dev, pasid, mem_phys, mem_size);
 
 	/*
 	 * Load the rest of the MDT
 	 *
 	 * Note that we could be dealing with two different paths, since
 	 * with upstream linux-firmware it would be in a qcom/ subdir..
-	 * adreno_request_fw() handles this, but qcom_mdt_load() does
+	 * adreno_request_fw() handles this, but qcom_mdt_pas_load() does
 	 * not.  But since we've already gotten through adreno_request_fw()
 	 * we know which of the two cases it is:
 	 */
 	if (signed_fwname || (to_adreno_gpu(gpu)->fwloc == FW_LOCATION_LEGACY)) {
-		ret = qcom_mdt_load(dev, fw, fwname, pasid,
-				mem_region, mem_phys, mem_size, NULL);
+		ret = qcom_mdt_pas_load(&ctx, fw, fwname, NULL);
 	} else {
 		char *newname;
 
 		newname = kasprintf(GFP_KERNEL, "qcom/%s", fwname);
 
-		ret = qcom_mdt_load(dev, fw, newname, pasid,
-				mem_region, mem_phys, mem_size, NULL);
+		ret = qcom_mdt_pas_load(&ctx, fw, newname, NULL);
 		kfree(newname);
 	}
 	if (ret)
 		goto out;
 
 	/* Send the image to the secure world */
-	ret = qcom_pas_auth_and_reset(pasid);
+	ret = qcom_pas_prepare_and_auth_reset(&ctx);
 
 	/*
 	 * If the pas call returns -EOPNOTSUPP we assume that this target
@@ -165,9 +158,6 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 		DRM_DEV_ERROR(dev, "Unable to authorize the image\n");
 
 out:
-	if (mem_region)
-		memunmap(mem_region);
-
 	release_firmware(fw);
 
 	return ret;
-- 
2.56.1

