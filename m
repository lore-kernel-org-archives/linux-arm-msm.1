Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559395;
	b=ja6ORriJ7ZrYVneDgEr31VFqiFtAMGO6WhvIZhuQNtqZ3IOfRMHOabhISg0DRJ9XM6C+
	 aePkXR1UACIiWczaHXXjJn5u+7oXtQH9rKjEOk37yb7pgTvxv477mkv3pC7WV6Hlr5x39
	 1qm+viqcxBdL0xjo/FpVxmzX5NrgqxmDTfKriUHuACqYCKlC+59kDTee9JJYR3hD8fYnK
	 XcRDh26c3gIgDhM+0XbscETg3T0gvPncx40rT7qTrQWEruAGs6HI8Va+CfFN2G1/oakQO
	 pIDZLG7OMa96qbIFwMOrK/ZlmXp/8ROA63kdsXx1LGQsTcnyk8FoajZEwTCXCbO6QSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559395;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0oOqR8trSPBvU9HT2A+NN6b1A6mB80m6iopIcsc2Omo=;
	b=m/TRJXJHcRdKq7SeM6Wqlri9RTlTsqzebe5qlrXcY0yTTytP/mqBNpZY7budKPk9GDwF
	 3kmAE6HvwSUNTgbdyynkvbPibLhxr0L2yJT+ABgCBiLmtAwsIyXSzYoxKTc1iEQkhHOGh
	 Sq8H1R/72I5dWcW7aidGZ7F7JDXY9lI/S+igb6HxlZtytCA6vaghZvXrPVpf3Wdkhkit8
	 y61oZhIoRat11MJvKZLaQodmz9RlkXmBxixdJqg4EEiFPOT8fL1NV34GZvkE5jXRMvPe8
	 kkMXD3oqoQpi6lK/nsJfizc6ohd47Lll2PysNwaalV7iPe+1dUUNI1VFSvuVbm6vHDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SdIEsKEL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bTmHYFQP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CEFC606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CEFC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SdIEsKEL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bTmHYFQP
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFV8st3194951
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:49:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0oOqR8trSPBvU9HT2A+NN6b1A6mB80m6iopIcsc2Omo=; b=SdIEsKELBLBPdsry
	6gTplxkxVRT9Lo9PBv5ILV1R18rphwGeMiRIdnqBcLkZeJKnTp2pKg3kbPJx/TgO
	kztnbWjBTJkS87UR73GhXZl74GwU+Ii52hRnpm9KCvPjcBS+5OHJEinAx1O7Ay7q
	wK+DjHQw739pCCdUA7DJBQy0s9Z35xMFKZGKuEKv4sQhaDioPY/FDosZc9L+klzF
	ykDEo8xNeUxFg9cznzqc+RHDZT7wEdiuvUjX/TPKBABMVlfRMDhlU5WtNbVznOcx
	+mgsXTayXNMaaBAef5CtfC6txJCoGfe8IjmVzeX3BuH2/RUq400jC1IQkKuTiF33
	UM5lDA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw3sbc0v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:49:54 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bba327a527so8724026a91.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:49:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798559394; x=1799164194; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0oOqR8trSPBvU9HT2A+NN6b1A6mB80m6iopIcsc2Omo=;
        b=bTmHYFQPNkBJseTkSc7TXR458WgRZ0DW+9AhQPdPOjbFW0i5134k3N5BzW8WDIcebp
         1/nD1QVACbSuvIDrZc89i69hbMp3OEeYFdIjp6kz76cc4vlTukq0xapTkipU3K8cjmH1
         0BQ9iTLWvyLIFAXNGQPL+IUbnaBGZb7OLkAqwjy6ZEaMGeHyw1KqIA0L1w8Ev/chaiFi
         JSu0jN9+HcIwbmVE7hdkvZDC6C9dGUIW4dsw1EgluK6Bs9w+KGtbQkHqupkXFHrW3kLq
         ps4WkZhcXTTWepilf7+acDf21f81iAWPKvyVyBxqdj69jv2gYrTBwl9KDLjeZWtSabv/
         gAFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559394; x=1799164194;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0oOqR8trSPBvU9HT2A+NN6b1A6mB80m6iopIcsc2Omo=;
        b=VGDTMo8ktlR3Y/hXwzLNI894dm7J0r0HoPmX+nfOPD/zS4Rw/oAgh2kmzboy395q0P
         9eslqZ76s7NekCxXn4pCDZBhvkrmOfut2nLiOnvvvJSR9FnU23W1FEXADWxysUETRcTg
         ImwVlaRh96p1YpwQgcQULOoUGhS/ySZCReyXWVHnx+FJx1Gp081lDj5exHoozJQxqH3x
         a/MorQPcW3mAf/gPlXbd64RdDE19+saF4YJKi1rwuOEbp+8yD/zoyYhvZik47FcOJFEH
         qZwuHJN2TZXhF9II2tZF0uvfd2kGa6NswAE1UZymuDDXQdr07MW6o1IxotawlbajIpyx
         yZhg==
X-Gm-Message-State: AB4q+uHjFfa82SJTzVuyyJRgQIfVwu+0MHAng42l1sW7njmdlbldY1Df
	o5MyJVcgPZkDYDiZIapDLKkeBNVSvUsKR5HQ82kWctujGQOf2jDoQR/OnzxwvuQ6fykcWEYy/5Y
	N361UqqQoNHszQ3UB4nw+28EJlO6dfnNrppQnISQL919a8xJ5uJLDSDiv9c22JAc0OZTW1Lr0xw
	Sp
X-Gm-Gg: AZFdTZcTbf9ZHc0iWLD8p+oGHgpImbX317IKGUXMVxnozoStb2b2HdW13o6qB5WKjGh
	rClJ2qpLjVltuxQ+nB03obeiuODmASnSag8Gy2gm0o4k57RmNplntcbIW3QVeYODps1LocXEzf7
	3ksxSTI4zs9nqacfw9Aoe32FKd0201rVZ74dyzrzeHQxYshAT8pBZm7N/6WdunwIqlvphfMTgmY
	VI6qCw7el6R6bn7/K2FWI7zBTJJcQgEQyti2wxuadegEHD9COFgAXupnaA6oHZLJINgNFAK1k4f
	p4gLNNmjS3nTuIPokBDhcaAvs9IyqvxMAv/iJvjryMk6xyaBygX3ewtULwjgsIFJ3tdULMda6W1
	nmKQij4z0PaWn2r4daTTf69u4goEBmYzZNCXm/q+q1iPQbUAGVwr/xMw7R9GuleFBK1LIc9m6Se
	7onsWBLw9OSg==
X-Received: by 2002:a17:90b:562f:b0:3bc:587a:3adf with SMTP id 98e67ed59e1d1-3bc587a42cdmr8180318a91.65.1798559393766;
        Tue, 29 Dec 2026 07:49:53 -0800 (PST)
X-Received: by 2002:a17:90b:562f:b0:3bc:587a:3adf with SMTP id 98e67ed59e1d1-3bc587a42cdmr8180290a91.65.1798559393230;
        Tue, 29 Dec 2026 07:49:53 -0800 (PST)
Received: from hu-mahap-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm49368658a91.17.2026.12.29.07.49.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:49:52 -0800 (PST)
From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 21:19:22 +0530
Subject: [PATCH v5 3/6] drm/msm/dpu: limit the mode width to a pipe if the
 LM has no source split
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
Message-Id: <20261229-lm_fixes_final-v5-3-a8f2cdba78cd@oss.qualcomm.com>
References: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
In-Reply-To: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Xilin Wu <sophon@radxa.com>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798559372; l=1703;
 i=mahadevan.p@oss.qualcomm.com; s=20250923; h=from:subject:message-id;
 bh=wiW/ZFP0Q/sgi48bjDwukH1FUtKvYXcaXsvKAvkP54w=;
 b=UKcstsSI/3n54bKKqHKAJXg2O2WKgxx4Fxix7iMYZNWIxJoa1CYu8Yyu/AViYgiZCUObjvhhn
 9fxfwrIB8dcCB1TKekNRy3zduJx9ShULuvY/aBFEvuw+x97MwEz2C8E
X-Developer-Key: i=mahadevan.p@oss.qualcomm.com; a=ed25519;
 pk=wed9wuAek0VbCYfkANx7ujIG4VY0XfCYrffFKPN2p0Y=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfXye+eADr6TniL
 WymhJr3C+0Jqq36RZZtVhLEAy7kf1x+/CQAE6hSYR82BvQY7jAVJoFiQyrGhvMtPAzvYw+Jnny/
 VvrL5Kp9843lEVl6L/gQzpQqoAXCQsY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX2iTFGoS2HxnB
 GRQXyNEoFRgVPoYa0L5pkpGi6JDpFXFouFBkfNDTCQFE+ZqILDKOgQmGDX7y0uNaEjbuvE+k1Jn
 7z5CL7I+QRxXRPzNoN1QROIdqvD/Q7LTKgK62GccUQ9tTjrYdQ+HM6nOb9spcnDJyPJ1UEP2x/Y
 za7mny9kTSwFIVQKg26+fBqg9InEmRKeDx5KrPDqLxxsrfNb1ulr+j/Oq3rtYmUlVy6GgWnlUy3
 eRiYVXTPegjn2GvH5y2JCLs4vi6HEUT6Sh5AzPEu4EL1KJ8S/2p1QHrBCVq2VjJ75RerPSHgUl9
 SyXx/doxT+uUw8YbHw8Bsgq7cpKwMuzpDBr4bPT+sNuN0jItMgXCFhfIluPFNEfSQ5jIVfItnWy
 QwN6A1h2i/n/QUYtdz5It4Hk0BTWGpVLYbJCszjxA7ieMm9tSuBM1gGavObV73gw2/JLV3mobXO
 uTQmAvemFgBNXvrkoCQ==
X-Authority-Analysis: v=2.4 cv=NLVAaE6g c=1 sm=1 tr=0 ts=6b33d6a2 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=RCAr_VjVQrktO2oC:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=67skgTjD9neFK7rYSF4A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: C-YhPE4gwttCJTOnsOxh-FxLwrX54MPU
X-Proofpoint-ORIG-GUID: C-YhPE4gwttCJTOnsOxh-FxLwrX54MPU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290062

Layer mixers without DPU_MIXER_SOURCESPLIT stage one pipe per blend level,
so a plane is fetched by a single pipe of at most max_linewidth pixels.

max_mixer_width used to reject wider modes. Now that the mode is checked
against the PINGPONG width (4096/5120), keep max_linewidth as an extra
bound when source split isn't available.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 361d296da8b0..fd0905cb0a10 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -775,6 +775,10 @@ static int _dpu_crtc_check_and_setup_lm_bounds(struct drm_crtc *crtc,
 	    adj_mode->hdisplay > dpu_kms->catalog->caps->max_mixer_width)
 		return -E2BIG;
 
+	if (!test_bit(DPU_MIXER_SOURCESPLIT, &dpu_kms->catalog->mixer[0].features) &&
+	    adj_mode->hdisplay > dpu_kms->catalog->caps->max_linewidth)
+		return -E2BIG;
+
 	for (i = 0; i < cstate->num_mixers; i++) {
 		struct drm_rect *r = &cstate->lm_bounds[i];
 		r->x1 = crtc_split_width * i;
@@ -1655,6 +1659,10 @@ static enum drm_mode_status dpu_crtc_mode_valid(struct drm_crtc *crtc,
 	    mode->hdisplay > dpu_kms->catalog->caps->max_mixer_width)
 		return MODE_BAD_HVALUE;
 
+	if (!test_bit(DPU_MIXER_SOURCESPLIT, &dpu_kms->catalog->mixer[0].features) &&
+	    mode->hdisplay > dpu_kms->catalog->caps->max_linewidth)
+		return MODE_BAD_HVALUE;
+
 	adjusted_mode_clk = dpu_core_perf_adjusted_mode_clk(mode->clock,
 							    dpu_kms->perf.perf_cfg);
 

-- 
2.34.1

