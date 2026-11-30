Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021820;
	b=xZNIfREhuKXXMSkZcCetpSmF3QS9C1Sf4S7ThUzmH1FRBEOrtNCEJzzHYi7c6Ufal3t5
	 V/gZB9sQsjZxr08MW3pSMiTRcEfayKNgGo8ggbfF3IAqhyIPkT5yNPydZIlpTAUb4/D8A
	 bZrxCKUp52PsVPR5QU+jABBfcrPigzly600niAy5UWijbiCsEa4LU6wER2AQee1PIu0gH
	 wqK3ckTxeykUKy24VsYFamksakUlPOLgZyxJVM14qFdqWfZbydJpa6SKDRJyK0Ev5SiQg
	 4BOGjYiexxEVDgTRhYTALIU0ZhYcu6covO0yhy6PDjyi3Cq+cDazY16DjpmchDUVqhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021820;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7EI3+DKE/NaGqDuFvXztfJsPIeA5VMU+12yJ2qg6aAE=;
	b=DZlSRqZj654O0f71TJuL+mBJ0AOuwye8ZTHhbW4aEQ5pDCyaqlKB53Mec2fQBVf06lWX
	 OkOJYmP+cZye4ceeU230BSZ5Xe15yCTYP7dZngWj/4PlP49SCxcnqLdxi6OzrpI6GUjPW
	 eLgvejYTS6c5qETG5iNPLb13nfcjl9P+IggJQOW9hOjpM1TBVFXt9p13ikykuv/BjSo8y
	 5DTe5pw63uK72n/RlKvKcS3EXaVoZO8xARplTaiga0QPTbOCdiNGOxyOfD7Z5cWxeZ6H0
	 UU9XPiHRFxgi+VhUP811qQ2m6S7nnGwOhTHBgXL491AOmFA+RMJrZ5ymaF4ZqhVrdNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9UPNLsg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aR6fAgbB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C59606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75C59606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9UPNLsg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aR6fAgbB
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GhFD787195
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:56:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7EI3+DKE/NaGqDuFvXztfJsPIeA5VMU+12yJ2qg6aAE=; b=F9UPNLsgoUpeq1Hr
	sLZMCkRsS3rImThuzUyhlChTbUbIQmaYltYoI9TOl22cPpuUKFHLXsb/5gD/79W3
	u3SS9TxS++M+CaWpXFRwmVKeyaJRj+lpIkxVSSvCy7GrScBMypXq5Add/T4FITVk
	8t2VNFWccEWMAKZFzRq6Mq0omV+0Wm7B0WW/Q/X8jOt6mMJeONrTaEHvFVwJ4Vza
	D6FFktHH0VXqWYXloun+fJN4GbQIdGBXlkd0r+V1coMkuVtiASuv1W5MqA5ZAPXH
	Ujv7vB18hvXBoC4hubjjkZWX1neUPTra2eVvGFlNJqcIDwf0Y2pMvS2IeFlIvYkL
	NCcARw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89cvrb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:56:59 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b58410c467so604462a91.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 22:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796021819; x=1796626619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7EI3+DKE/NaGqDuFvXztfJsPIeA5VMU+12yJ2qg6aAE=;
        b=aR6fAgbBS8hnF2DZFZHdjEcP7lgwP4SUl0ovOSqVrH5FJyXPDS4SiFmzX+CKBm6nQT
         /0z287ptF0ojt/RdPyO8+qgkg8nOI+XCw/kDqEaJw0K6rHSt+XbjkLqeP04Yr8jptAhr
         z6Hy1EgSDD2GACAuqYrj1b1AIsYpIuxykFNvnfBOjx0MNhXQD8nBg4Zm/xHk80d8oCrG
         B4qETDoA5qtzP42b8aFBaqm+aQGt1pOfJtjNy4miF2PrzDUwzkar9voX3GD8oNVySzz8
         QeqJIYYF2fUSdmZ6FHiC9zOPPcBa/m4togvlXS3t71NNZRBgu8ucql/efKqsmWt3YuDX
         ylrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021819; x=1796626619;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7EI3+DKE/NaGqDuFvXztfJsPIeA5VMU+12yJ2qg6aAE=;
        b=sNWmOCY5XsTHv1itPSitgUXZKwPKTVubG+zhstjKWntKS6vpfypUodMdZ8+ziRhlU9
         Sh2PEbnfbHpqUK+zxM4JnMDhs6ZQWGmfAztFHH1xW0NS/X1QWHGoD722SiFOJx50lMTN
         wr8YsCOXqJArr+AXDL3g4SXbvCRAgmkpuWYN6RBvvbQsfpBwgu1cCThNO5kFYKgWXLdY
         iW428lK1pxPFIM2e9ZBAttAnOXaiLdFYdZ8XxabKFkWbMFmUvT2YBIPhvmFoDkem5zgJ
         oCR6hfhw7OXix9yIFW1IvBQ3DgABl7LB1/2zUpKRvqwqTFqyr3H87sMWwFIgeefUHq+y
         +Fkg==
X-Gm-Message-State: APuU4Z8oD4kX+2cyqAlGFzUCYpEEbGSnOTJCyrIFH0ideMqccbECLYGJ
	4X5oTBbytDIetJmD3TD9Ek87SIeszw8HlK4EpGDQTNBa2h3XFVVtzkJ1/fRXGQGNTp7JO/p4z4s
	VbCiyTTYjVq5ZduG8gUVdJ8oe+EZJdLJ3I4W+6kOo5FXpnkBX2uIudicQkKhFtPaPBXG/
X-Gm-Gg: AZFdTZeq4hRJJWJxl6L4vUgB24+puWR1C84sOT+DfVm/BeQdFmEp3PsfU3rv48sxZpV
	ck6EHVsSGso6VEYxXvHCviu3zAuj9QSTVOartvLcBHsikHU3EyWjmR8wAutSh9h4ld/iSdRbiWz
	UQms/YZxKKIPcW0SfgU0DJDS66tyNNj6v1+VQGXNqtpKXCqf6I2GqU4IobvYpKfe9IaTSSAV/om
	cQWnXXNkQTMZntdS3Ty+LiR/LcpNpBhP3/JW4DCJOUGxbWDwOr78P0pUzN9V3YpSmkCYoe6crWt
	Ot0YR4MeABp09SCb9QxX5n5tZGKKHT3M8by7q/hnGm3VEbe1LtzKp2NX2vc3n/coHacjKoXuzjQ
	PpFxav9++UrOMQFe0aocf0noG/Z2YfjcHxljmpUa6bVmaBEMcX/4XRzh5+a8tEq75H7Jk74Tng9
	6DEfOx8Mq67x4s7lmFCJO66tQy
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3b41c9e45c3mr33283258a91.28.1796021818958;
        Sun, 29 Nov 2026 22:56:58 -0800 (PST)
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3b41c9e45c3mr33283240a91.28.1796021818503;
        Sun, 29 Nov 2026 22:56:58 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:56:58 -0800 (PST)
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
Subject: [PATCH 2/9] drm/msm/dp: don't depopulate the eDP AUX bus on component unbind
Date: Mon, 30 Nov 2026 14:55:05 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-2-c335387de1bb@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: zeaVE0BGaiMgQxRVOs7tyyNUzL3ciMs3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX/sjAL+w/T9TZ
 bfMmNHEHOBSurJwCloO4XF2XKVBTLyeK38JBZkIofm5L342ousjv/4dgVFUc4tfNcLQ8/WcitmH
 KQCEX2RBG0F+sCFTkxYnPVsoSH/l0TU=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d1e3b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=3kUChtqXPeFD7WSI_4IA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX9O4PxKlGFFS1
 6/yomciefFJnZ/SPoc0oePwVYfwQ1/zkQko7kE0wYllENnQJtpVKC5Iz6h3VP8S3ibrRcw+fCC4
 fpe5Q+V5+IGKhm99K1A+lKj6kZIsDaGf/XRcPA/Nx4m8MPVKlr7kAhtwRwQbKY1FqLBLUaDQjhH
 JNPXALr0POjtevn6EP5Y4iziCWC1mOIrK0Gdygokik81cL7yMVoRM40T/ZYfoH4qHEg5US8UJRu
 Ju113OwfueO+q8xEim5pWj2mGnkdbQCjrA1iorHs/H4mF+hR1ybeJ4hv+2ZtKXa/j6NlD/jxQMC
 3MNpPEkcYARSvC79tij4kmFVYYIfAvVNEQcGOrmX3YhzG3djbRYv10+Vf74wvmC5YTS6c8Rr3sd
 ZisdagsX82ZNrCeZWPvx1c6wd5WcXDp+jSQQt1+EZ3iiDeiDdQC8QThCDShV8St83OlG7D7JdaU
 zLCk1ixiEcpowRwkDKQ==
X-Proofpoint-GUID: zeaVE0BGaiMgQxRVOs7tyyNUzL3ciMs3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300027

Since commit e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to
eDP probe()") the eDP AUX bus is populated at probe time with
devm_of_dp_aux_populate_bus(), but msm_dp_display_unbind() still
depopulates it. This frees the panel while dp->next_bridge keeps
pointing at it, and the first connector probe after a rebind crashes:

  Unable to handle kernel paging request at virtual address
  0000000800000000
  Workqueue: events output_poll_execute
   panel_edp_get_modes+0x1b8/0x480 [panel_edp]

Drop the depopulate and leave it to the devm action registered at probe
time.

Fixes: e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to eDP probe()")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index c0c150e2c575..895174e04731 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -239,8 +239,6 @@ static void msm_dp_display_unbind(struct device *dev, struct device *master,
 	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
 	struct msm_drm_private *priv = dev_get_drvdata(master);
 
-	of_dp_aux_depopulate_bus(dp->aux);
-
 	msm_dp_aux_unregister(dp->aux);
 	dp->drm_dev = NULL;
 	dp->aux->drm_dev = NULL;

-- 
2.43.0
