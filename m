Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322902;
	b=Oi6UZdv3+n5RgbTEzZy+MqNkZt2JpnxU1JamPhJ4cwvcvHdN65BDAF6slN6vc00lBEoj
	 Ra2cV0wxk3qs5VIxQ4O5HGsESIZPFEJYLcWk5DJq+9uGz8nGpQF1DM4GnchM17LuPKUtb
	 Ne5QSOwLU+n5EyITYN4ohf+nR86M6mH6wskqJW92kPLkjbq6br3e0K7d4aCIX2d50xYZv
	 UK6tQ6zYZ/FgCpV6SLLRxqILpE9mOukdvbKj1668jd63XtN8jcSlsZSlKgp6+86tJ3x7t
	 QalhcnnlS/lELfLJn1yX8Yep2lABYqwQsUH/kTveELrNtJcTfKUCgUJ+hi+3gxRpPDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322902;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r5J7ITWtFJjRvcHctN5o58byyWKH6FREdZ2h6kLp/Ko=;
	b=U/Ccurs5cPeRxWXp7JeBfeijNIOptqQaOnpZ9idLhrqz9RlYJ9XDDdvjdRikHAyHdPDt
	 5uRhPrrHISyjlu2kqWVHLr2EFXJfczsvNLIt64XGx0TYz4LnT7Luir851def9Z5HesKvZ
	 t+9QwgUhwHPOhzFS5TvX+ddJ74/Pwfiuh/w3XHExfN98nbR3jWyjLJ34++u/UB/DnKfJl
	 Lw8arZDQe5D5UMEEiWYStDfSFc4Dg9N8fDXdnxPZ1xyxD45/9ANwf2nTB643UjvrqsbPj
	 yDnrv5loS0mpFK5PPp1C9Fq9r4MNrvx+jeVJ8kbTGInSg4H3jF9JMBP3ZKbB8Q1FHVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CLB0t9U6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QStEBrg8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3CB6606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3CB6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CLB0t9U6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QStEBrg8
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5YAx54029820
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r5J7ITWtFJjRvcHctN5o58byyWKH6FREdZ2h6kLp/Ko=; b=CLB0t9U69XMyYxqj
	OnkqMjVblgOVki9YX+10KBi4fX6yCThfjmjdYyhLT1qDmrLVJMsTFcARWZ4gAKiu
	PwVyu7P73FbaSDtC28jU+7Q9fk7Lmq9bkVMEb7nlTM1gew/rmzqgQypGtq3NvdyE
	3vV8qqUwSiER8buSa0xK5qkB1wjdECdxSrEKjvPT/z+snRBk0TqKxJT18Hej6fkX
	kCwrRzzAnn3jNblv/d9WbEevtHyOQs8cQ3lP0aK4muiy7LjyuL5oyi00fKak6uqr
	E3pUOletQZ1lv2ln0AWhwSOnOi0hACekL/TkerM1oazfmF0LRcpy0clmCF9MC2UT
	YFya7Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08m9j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:41 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386df943355so600163eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322901; x=1797927701; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r5J7ITWtFJjRvcHctN5o58byyWKH6FREdZ2h6kLp/Ko=;
        b=QStEBrg8sdCIPJU4PW00tNTd6ogkH5JcUDkFEtm8AMW9BungS1F/smVKtIqe1KHXwq
         bW1iNDyS/WcN9xYXAixMoBllevixBWOCSSeQj4B9JUybXw7s2MfBOQu53sVNSw6/o1df
         mzTolsSh2QcTQTc6UbU4Rknn+F+cm7ZhK8iO/SGa86ilITMtcQZ0491jHCTTDexV/qY+
         oodrn6W9NxtQ6Ht5HftMQ/7M8I8hD8nVPyuGDufHY/bVjDtxeDTRBFdTl47g6X+Ojuoe
         IoAMFoVxOPuRgJ2fXi/x7yCUMfCNsXiodnDhP82EQVNpgxjB6STgQ6qPZ6Xz+W1P0Ej5
         qR+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322901; x=1797927701;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r5J7ITWtFJjRvcHctN5o58byyWKH6FREdZ2h6kLp/Ko=;
        b=ItOH6tJ/Jg86+ZDWPbnqLUjL7cAUltRD8KSifWbbnD8/JteiM2C7PVcce5/B6eGEbt
         of/XpeeUWf/r/grmNH2x3/y89YBmRFYfi747/hqKwMW4U2eRAJi89jYg1yxKJLJcLUyO
         SGbfYVrKG+E0VD6V2hSjMqsvBeFaTq6+V5xMPv9dcuRRLIWEjoHq51i4aTB80lQD2kg6
         GB9pTcA94JcDm4N+v3+m5T3f2Ulz0+pj/xyaNrdgZM1L9LTa3S8poXlgLkY039ebrFYW
         K6b1SqvbDEywaDEO2CSrgWgngZp481UAD2UVQnVsBNFAhdsY+u23oxFpULvDgYZ52nJi
         lcHg==
X-Gm-Message-State: APuU4Z9svsOy5d2i8j+/iNmPlmNF2k62gS6IgsQ/mI53CzOWAJVakD7p
	iNk33kDo0d0Ik2No59Vvl/HKaX3zZPfJjW4x67G9VpAFpz7FJqLIypq8M08UAJztCY/BmaeAPc/
	gSh+8SZboq5Sr6jvJnT9Xn36s1q8kGsmtSsWmhlr0Dt8AFSQ38gP4iYl5WvBEORHnpKp6
X-Gm-Gg: AZFdTZe59QN+PtRxNu3JfwLCBNC6COw1Wi7H1ecgNp0oBFxmmfXQalM9/crj7VGzkeT
	xE28JjkhPVlXKgQ0dl3Swnj7uRWm5EIGxe5lHcX5z40sZ4ASOZ+sCV8OYavaLseAw2+sB6VYnIl
	1u03joN9q4qH7vOQcqBAPBuXaHgQo+fF97Ol/tak4WwyM0DtygllbzIWFiTpMkjBU5tjmvBST5b
	R5v3UlCHvP3fza2240XBS7ROvCg7assY4EhsxCN+Sc93M138Ka1HvXagHdQUn/UaNooj4jCEr67
	844U9ozgQwv3ApofUleqcf/xza73BjvAFL6mAfUa1TiPeLb8XlJueQB+HT57c5DKGKo1S6kOs/1
	wAGj7gk3tT16KxTak5F4MowM5FwHzqdoOHNBTL2mSKakHUNvD43F7FqQxFClfHG6sQFP4j8cxkP
	YDiOJndbvWlNs6AkcHGXSV5ULt67nwUQh4+5cd
X-Received: by 2002:a05:7022:ea48:10b0:1b5:aa3f:5eda with SMTP id a92af1059eb24-1b78602f10dmr726345c88.13.1797322900038;
        Tue, 15 Dec 2026 00:21:40 -0800 (PST)
X-Received: by 2002:a05:7022:ea48:10b0:1b5:aa3f:5eda with SMTP id a92af1059eb24-1b78602f10dmr726312c88.13.1797322899483;
        Tue, 15 Dec 2026 00:21:39 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:21:39 -0800 (PST)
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
Subject: [PATCH v2 4/6] drm/msm/a6xx: free the preemption and pwrup_reglist buffers on destroy
Date: Tue, 15 Dec 2026 16:19:14 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-4-c54133fdf882@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfXwYDe2fD1o+AI
 TbNAYaSGGyJi9TM8Q3MebDZKC+kLWGNS/ybEFzB7NAZAjdQXscyAc4QcMcNhNRdi2Nbx7EPwKsz
 eeuQVP0RGBmbvSQ7kftc/aFC//jgoOCdNYoLAWIRS8+m18Ya5Ir8pQJfgKH42HmHDToYwNIQ3ws
 bKckYHQsh214+MfKgLbgHd7hyINDKCrSisLz40H8Dx7SzRKQ239n7PeCNIBPVG9WKb+e9Fgqgev
 z5UA3KECjWNc9+t40flRgZY0HoxVhobiKgZQOuHYzOpBjSP01SBlU67xn6I5Fc7k/VaxKtP9SZQ
 /F3UEy1v1er64yd+gE/3Xe2FY+uf1ct0H3tGYnofukLRsNBIFlzF/f9kAblObGZHYEEQAYDy9RH
 uuexLwfl9y+dYZyrJWhfSUkd3q2/6rrk7DyajsO9f9dtBlMMc2LIpnIsO7DoZmrGk3DMuMfzhMc
 g+e9sUtGcaC7ttVc8vQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b20f895 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=HyfvAh0NV1jr6mwKxCAA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX5gu5keo6Vgu6
 +Mr0ga+lEKd2b5+vTv2T8ooPjjvj6PybHV5Gdi3JQxDTL3ky1ecDsdUGOSxBqL3bpoyQUyhAOUH
 VmLu1TlYHd88aGdnpovrsD3YQ0OoZvg=
X-Proofpoint-ORIG-GUID: Y3x8jZF3xvvYAdAMKCyxVY4SKKxiVTpt
X-Proofpoint-GUID: Y3x8jZF3xvvYAdAMKCyxVY4SKKxiVTpt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

a6xx_destroy() never calls a6xx_preempt_fini(), which only frees
preempt_bo[] anyway, and never frees pwrup_reglist_bo. The leaked BOs
keep gpu->vm alive, so its SMMU context bank is never released and the
next bind of the GPU fails:

  failed to bind 3d00000.gpu (ops a3xx_ops [msm]): -28

Free all the preemption BOs in a6xx_preempt_fini() and call it, plus
the pwrup_reglist_bo release, from a6xx_destroy(). Allocate
pwrup_reglist_bo only once, as a6xx_ucode_load() runs on every
adreno_load_gpu() and would orphan the previous BO after a failed
hw_init. Also shut down the preemption watchdog timer, which would
otherwise fire on the freed a6xx_gpu if a preemption is in flight at
unbind. Do it first in a6xx_destroy(), so that the timer cannot trigger
a recovery that would use the BOs freed right after.

Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
Fixes: 50117cad0c50 ("drm/msm/a6xx: Use posamble to reset counters on preemption")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     | 21 ++++++++++++++-------
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 12 +++++++++++-
 2 files changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 32d09626d379..dfdcf6c99f0b 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1122,15 +1122,18 @@ static int a6xx_ucode_load(struct msm_gpu *gpu)
 		msm_gem_object_set_name(a6xx_gpu->shadow_bo, "shadow");
 	}
 
-	a6xx_gpu->pwrup_reglist_ptr = msm_gem_kernel_new(gpu->dev, PWRUP_REGLIST_SIZE,
-							 MSM_BO_WC  | MSM_BO_MAP_PRIV,
-							 gpu->vm, &a6xx_gpu->pwrup_reglist_bo,
-							 &a6xx_gpu->pwrup_reglist_iova);
+	if (!a6xx_gpu->pwrup_reglist_bo) {
+		a6xx_gpu->pwrup_reglist_ptr = msm_gem_kernel_new(gpu->dev, PWRUP_REGLIST_SIZE,
+								 MSM_BO_WC  | MSM_BO_MAP_PRIV,
+								 gpu->vm,
+								 &a6xx_gpu->pwrup_reglist_bo,
+								 &a6xx_gpu->pwrup_reglist_iova);
 
-	if (IS_ERR(a6xx_gpu->pwrup_reglist_ptr))
-		return PTR_ERR(a6xx_gpu->pwrup_reglist_ptr);
+		if (IS_ERR(a6xx_gpu->pwrup_reglist_ptr))
+			return PTR_ERR(a6xx_gpu->pwrup_reglist_ptr);
 
-	msm_gem_object_set_name(a6xx_gpu->pwrup_reglist_bo, "pwrup_reglist");
+		msm_gem_object_set_name(a6xx_gpu->pwrup_reglist_bo, "pwrup_reglist");
+	}
 
 	return 0;
 }
@@ -2364,6 +2367,8 @@ static void a6xx_destroy(struct msm_gpu *gpu)
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 
+	a6xx_preempt_fini(gpu);
+
 	if (a6xx_gpu->sqe_bo) {
 		msm_gem_unpin_iova(a6xx_gpu->sqe_bo, gpu->vm);
 		drm_gem_object_put(a6xx_gpu->sqe_bo);
@@ -2376,6 +2381,8 @@ static void a6xx_destroy(struct msm_gpu *gpu)
 
 	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
 
+	msm_gem_kernel_put(a6xx_gpu->pwrup_reglist_bo, gpu->vm);
+
 	a6xx_llc_slices_destroy(a6xx_gpu);
 
 	adreno_gpu_cleanup(adreno_gpu);
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
index 1ce224a347cc..35f6204f4761 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
@@ -368,8 +368,18 @@ void a6xx_preempt_fini(struct msm_gpu *gpu)
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	int i;
 
-	for (i = 0; i < gpu->nr_rings; i++)
+	if (a6xx_gpu->preempt_timer.function)
+		timer_shutdown_sync(&a6xx_gpu->preempt_timer);
+
+	for (i = 0; i < gpu->nr_rings; i++) {
 		msm_gem_kernel_put(a6xx_gpu->preempt_bo[i], gpu->vm);
+		a6xx_gpu->preempt_bo[i] = NULL;
+		msm_gem_kernel_put(a6xx_gpu->preempt_smmu_bo[i], gpu->vm);
+		a6xx_gpu->preempt_smmu_bo[i] = NULL;
+	}
+
+	msm_gem_kernel_put(a6xx_gpu->preempt_postamble_bo, gpu->vm);
+	a6xx_gpu->preempt_postamble_bo = NULL;
 }
 
 void a6xx_preempt_init(struct msm_gpu *gpu)

-- 
2.43.0
