Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559408;
	b=ALzenWyId8/qQn394QtjL2TeyzqQx2vRqyA47W0+gz6d0Jx7mlGbZo73ruCwUlcyOHqf
	 WHUcDO6pZXMruNfhVB0G7Wa3wTCnXA3SSnT9FPfDayPPSK2gN5W0+28/giEnDqGRH0nDF
	 38RliRr76MWVvn/k++rhZBNiJfuL5rFeoY+MRyQJYWczBjLJpr51+FqY4UQt1LH0A4hCa
	 zCiLQ+ZK2/04X2ZuYAeLUCFuyspY+rATv8Utc3zZOeFpa0W5KG1KwqBTUQia8RxnzVzq2
	 dtncE+hGAqDsu6Af3a6Q/iJxYataj/mrrVDLuASE8VPOx+DRWZWpWHviRyvaP/DgOzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559408;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pJB0FiFaBj3uhpP9eDy0c83DnYcxUYBWfToI2Yq4sYg=;
	b=ibpr+IIaAg4+6yKw50oivTbC7rv1gJyAdnwXvqs05xRZoW9zhYsUVwIl6tVgQkwY0rej
	 hiRKA+Ymx0WaghXWdCaa2mHcE57vsVlHRwnf2gUoy5CzBu7HieSz1ld7Heii95l9tTfVE
	 mDQmhO9rPgmiS6FLGe94BugnlIpwhyIzUK1ZodwLscYsZ8bORvhDTjA4m9cu5m9HoapWj
	 O5+FuGnseEDzjoyhYNiKzqKCXlRyJpf5268+8y9Y4ltkiZJgjjN5RXr7qErkyinBFolqm
	 C0CO7LmPazGtsoPhbuAZZEG+YHy9MK9TYgKegNU24fiCBEXCLmgY6ElbuOFSzzmbttA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OnchOCKW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TM6nNFxJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59CF606A689
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D59CF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OnchOCKW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TM6nNFxJ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFVOgW3691614
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:50:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pJB0FiFaBj3uhpP9eDy0c83DnYcxUYBWfToI2Yq4sYg=; b=OnchOCKWuEQvLCWK
	5Edu2/yiOhCukfffHF7m60THPxb+GCJ2z4nbwEmBf4DD2TgNgCsYHPVR3cwEuzQ/
	teIJkm9kTwn5+GLILSLwO+HDs664miTVABa+GvZAUNq91FGLiz+Yf1OPMj2y9T7q
	sSdGAEW9+kkXcKRSdnUZgvCTWVZVlBp4RM1f0AA/vwnQnapt0oa4GaW1CtL+1vwz
	RUkRUxgohgrRipnuif47U9nuR3LOsJbUwbHrRJvWZrxSJdJKEYRYgtFllgCxr1K+
	g2o6XcU2LtBqAfEr7UxZ993SRd0y74qARVy4iczLd0i5jAk6yJiEntjPNOjUXl9G
	v3bsxQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuu7kfvv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:50:05 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bcb14c6035so891393a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798559405; x=1799164205; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJB0FiFaBj3uhpP9eDy0c83DnYcxUYBWfToI2Yq4sYg=;
        b=TM6nNFxJ1ju1phTcQJgsNSjg2EPvCwBYXaNzqhluEbLJTgE2y9tjhAzI/Z27vdBY6q
         tomu/GmH9S6AKYOwDQMEsM2ZXUUiLw8caXpRTzU9DtEDABO4l22saKH7ULt7XniMm7h8
         g6xAPKFtZXtcnSIzgNfB1Iy0tI+zNxe/cDrvjGFhfgI9T6BscAqZaO67UuXBdSRBSamp
         Y0+00pib1sy8yGLetLoUKEBpiJAc+n/OKxJGjS7thZfboZNiO0xTBmyzEE4FW90HbzCB
         5VGGSqo7KJYmy8wAM9LDNO1vkZwMTrg6t4E9Edo2TB/GKoVD9mSAiK5Pe2SLNp8SyDXy
         VZJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559405; x=1799164205;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pJB0FiFaBj3uhpP9eDy0c83DnYcxUYBWfToI2Yq4sYg=;
        b=hfxUf26EmDjPshAEkYTGdOYj5BbSCKx36j/XVicFei/v34Ht9ORpEaQfYiG1K/7bMl
         KXKghsr7uBIUugGAmiWxktaiDHUjkKoxe/ZDWM6GGX2wgXXzzZ9fzFNw4ydh38pxJWhD
         9yAltIBw8wo5FBSrHBxFWJb1F9/r1sYfk2IYjofmwCqeuRrmbf4QV170yIp59ThHHZGO
         5C8Ns1Zk6vq19GIsuIS7+6B2MtN+rW6NWArt4l0Wt6EL9yGUJkad5wge0JhztPndnXE5
         MJjmsJjxypQoePri+ViQuNxjI36cVY2L0bQbOBMj2JwHplolDNgeOh9I/wtQoy7SwoUw
         YpAQ==
X-Gm-Message-State: AB4q+uG2yN3D/acrkFMncISMHJp7i55C05NiM6+0Op2We6LB4WP8zpJ9
	vQc60z8Uwd2KO5nV8XnVAgqpyUYyedHdyBl9QBJwDSoqChP0HSwnxL29u+xrnJrrhDAULyCH7Z8
	+a/sKZPORbTL2lr2JSz//x3+TbHR5akCtNO16fcLoEE/6S0cQVu6g0WYei0NNUGZKr1Oe6fbBqC
	Pi
X-Gm-Gg: AZFdTZepuiMGiKYE4DDgkOBU4RGPgWG1hZzs/gxr+HC9vTZCcMclAMyo+DUOMVgfvwe
	i93vKpcf5uQwugdzx7G6ggOUJOiCeV4O7y1lG1V2ci+t8l02gsQfJP1sqTe4lYaecMLgUmnIzra
	qT17tlb3tyY1pMe0fAyIpR8aCz+UAwxrIv7ehNOoCkUOF5gIKUteUhoYzB64SZYzVw+t8YgUPDh
	70pGURiAoNFGzWVmTuoVgVGHsJU4JYb5jpfK66yo6KYFfUR9Mvf99IMfWaK9no+3CVDFSHpFjg+
	2IjSS17rpDyk/xSzsnju97Zu2fu3aQ7asZ0ffVHoiLpCX2Y3Vto4QzXWrTqVzwCO1COTRRqA8bg
	AShMocIKbaJ0AIJNTi4mirA+IrZ6D8g7jRMGwA2vBLTc+7ipOqJ8Be/hC3h/YRdmOJ7VX0nHxqF
	7jbWXPMxyiTA==
X-Received: by 2002:a17:90b:1c09:b0:3bb:af05:8b5a with SMTP id 98e67ed59e1d1-3bbbb7cceaemr18896849a91.37.1798559404692;
        Tue, 29 Dec 2026 07:50:04 -0800 (PST)
X-Received: by 2002:a17:90b:1c09:b0:3bb:af05:8b5a with SMTP id 98e67ed59e1d1-3bbbb7cceaemr18896823a91.37.1798559404004;
        Tue, 29 Dec 2026 07:50:04 -0800 (PST)
Received: from hu-mahap-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm49368658a91.17.2026.12.29.07.49.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:50:03 -0800 (PST)
From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 21:19:24 +0530
Subject: [PATCH v5 5/6] drm/msm/dpu: filter writeback modes using writeback
 maxlinewidth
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
Message-Id: <20261229-lm_fixes_final-v5-5-a8f2cdba78cd@oss.qualcomm.com>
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
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Jessica Zhang <jesszhan0024@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798559372; l=1672;
 i=mahadevan.p@oss.qualcomm.com; s=20250923; h=from:subject:message-id;
 bh=zvEVmvSDJ9JGtMbzEHfewfgahKSa3TTN53UwJNkaaCs=;
 b=d07DKrzKlEMGgjhzXpDQaUlTs6BT/0FUAarS1MF6W4oUTswoGbURWNIoQuBAstlNAf+kX/SbH
 vaH9Y/KmL8SAPA8/3D/JIk5IRT6nluGUFjVAPJr5MJo4MslTtLueYVz
X-Developer-Key: i=mahadevan.p@oss.qualcomm.com; a=ed25519;
 pk=wed9wuAek0VbCYfkANx7ujIG4VY0XfCYrffFKPN2p0Y=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX6FHZmdrHmkw7
 /jscphDKcjtptBi0RuLiZVyC4FNxo9i7HW7uj0ZazWd7bqTu0rODOOcHdoJmYEZp5CNFeaXXDj4
 3OPYT5QUZdyQB+fr96Pu3vFr5KONApY=
X-Authority-Analysis: v=2.4 cv=QqfLTlyd c=1 sm=1 tr=0 ts=6b33d6ad cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=K26iOwrG_T4ePdtMxkgA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: VHBUsBgEZod3O34PFYuV0soH_CPK9JNR
X-Proofpoint-GUID: VHBUsBgEZod3O34PFYuV0soH_CPK9JNR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX5NNeWoepy/8C
 kXr2bB6VHWN0fpBkn8zD2w/QhTx3j3Pg5iOVF6QpbHoXcL+nO2wVo+VJTVPeHDKCfr8kbBFkSV3
 0VxlVq9XSSSS1WgvqMagoWQQmQHc0zitJjpaFTN8jrOIgeT8Nu195vcluVX4P+SBb/+aqhSlc3E
 aQnmQftIK50u02krh6q9tKuYXBdbD2GHOJqrbcuo8iBCg09+JuZ/rZBiLQb37V2sqKUg+W2GMdO
 4Q0R01senaJ6MPNpYdhmcMqT6hs78O6hKSXWhhXjtgNRv8fifwi30wuBexm5riif1op4JDXx7fd
 VSqI4COvCCKf5HkH/HEdFsY5JW5eqpCUpOahP8cVmZfgGrdca7LO629qsKA0VcFTQ7zdCMkmExp
 rdBv5oHoF9Kk5ekGrn0BFSEE6u3tA8Jd2HQwdOkUqu+p/FnkuFETXyIb0+tL/r7FCu6EDAKp1rL
 6I9lxQU2TjJhOqjESQA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290062

From: Jessica Zhang <jesszhan0024@gmail.com>

Maximum width of the writeback mode is limited by the hardware buffer in
the WB block rather than by the LM properties (LM doesn't have an actual
buffer). Use the actual hardware limit (the writeback maxlinewidth) to
filter modes.

Signed-off-by: Jessica Zhang <jessica.zhang@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
[DB: fixed commit message]
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c
index 44797c9443ac..25f8e47bc9d9 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c
@@ -15,14 +15,7 @@ static int dpu_wb_conn_get_modes(struct drm_connector *connector)
 	struct msm_drm_private *priv = dev->dev_private;
 	struct dpu_kms *dpu_kms = to_dpu_kms(priv->kms);
 
-	/*
-	 * We should ideally be limiting the modes only to the maxlinewidth but
-	 * on some chipsets this will allow even 4k modes to be added which will
-	 * fail the per SSPP bandwidth checks. So, till we have dual-SSPP support
-	 * and source split support added lets limit the modes based on max_mixer_width
-	 * as 4K modes can then be supported.
-	 */
-	return drm_add_modes_noedid(connector, dpu_kms->catalog->caps->max_mixer_width,
+	return drm_add_modes_noedid(connector, dpu_kms->catalog->wb->maxlinewidth,
 			dev->mode_config.max_height);
 }
 

-- 
2.34.1

