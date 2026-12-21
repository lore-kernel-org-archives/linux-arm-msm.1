Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844457;
	b=cjqDqo/la13tM7zpFvgviXlAZAGzpWOjQ0/IhbhGrbcMlqznLzbHLPEZ9MPC0EF8++TG
	 m2qn2RKUDQTPH6E1+zLak2UgiPxgM0WvA2NQAnfTNct1boqDH3jlhfA2WDGGtnxoDalTd
	 OseySV60nmGCxP8tpGqV9T415R4zXd2+jYCf9hxLwgvR+bvGZvgZEYq9I/5/y6shVnciS
	 W1bzBlrOE5AjlF6wDlGw7FrfFQpemKtfEQnmNLuYyoHDAup1p8M6k+4HgFaY8mtWyRBfX
	 OwdQFZ1So7uajH6aN8rbQ4dOboMmJQbmfM/uwd+fLbKT6s7sj7fTQ1j5w+2MOTZfUJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844457;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RBWBOzi1Y/nWR2ngS6/xOGc6XoL5xpzJlNgl/10zTmQ=;
	b=EkznS2CuLrA8XLAXwIPfi+/toSzHi4N7mSVYhB/maiyrC4aJQDGh0y4WSghY1CBpXUgj
	 +PGOCiOubdMTqYNwjQMgGOvqeX7Q+sVgagLujUT1UDoNdD6pTtMZcFPeU/qUKQKIlmO+C
	 HDGAjYGna432PzYmssxrrJFWpne2oeLg3KWxrFMYIrzFi4IMRT9Q07rvcryKROW7weV5o
	 bihKPn74ybpGRvIZgPrd/onpJ95bl/Tgy6f0ZFUMYn0OQ3ro3oWEcoV633Kxc1V2cVTxx
	 B8joOkOnw4N1UlpMtnrIO+0wcnb9g8T7Tptl+Wz6pHgFuelRd7gl5DQ/7O//TnDRJzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=koVKvY8j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gF2sG6IM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E6C606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81E6C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=koVKvY8j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gF2sG6IM
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pQwG4098069
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RBWBOzi1Y/nWR2ngS6/xOGc6XoL5xpzJlNgl/10zTmQ=; b=koVKvY8jR0dt8rYT
	pmZoVHU05mUnbCIkKrY77yPN2WBEfypJTaxphFZayMg0MxzLmdI5CZSUhWPOqmMh
	Rd2NPkPArxCPsWJSGozN6eP/dq2R1dz/tLtcW9A27bdUYEqtQUw3lqrXRD2liAZZ
	yIHniZmYRf5VJWnQdF2fviganGBJ4ttemRq+Baa6yjrpQ/efVTCDXcnJhwTT1HCu
	CaVhdm0LT5HovSjR7aTWV0IjRaWbumQ7h8HhALQ8/Dw75RCCjxGsnf5x2Fz5kM/0
	mAhe9eCTjvMJdCUvqcyTaT/1NZ2RY0RT7zmStD6n/5X49dpsvtwkd83egEXfqaDL
	xAS4EA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpyuj0ces-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:15 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb813188f1so673832a91.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844454; x=1798449254; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RBWBOzi1Y/nWR2ngS6/xOGc6XoL5xpzJlNgl/10zTmQ=;
        b=gF2sG6IMehgch/7XsWFPn6YYWJ8RLrR3KTDUZ9cNO7fmWyJOyIsJBEnjycAyPfmFj8
         GoHPvgOf640IHYaPPgthtbAdH7THtUDvSarwo7zKVDTSZrDu21TQbGEsWLxSTpwNoVgk
         F9gJAXA8YcIB4/d402suJ3vV/P3R+muSC2S9fhwK+vzW2AGoXWoQWOrMmDRt3/sud3vt
         JxcoKg1wkoT6p/PttHACHf9sLWYWy8LSc4vfb3tTjwO3e00JPfRZEt+I/RsrQhLBbY2O
         dfBSxxXTFRfi1FX94W+mXam7JBAsxoEMzdlqgqa3QcgYgsi56hH29UXqKLGoDaFyNhz6
         P0CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844454; x=1798449254;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RBWBOzi1Y/nWR2ngS6/xOGc6XoL5xpzJlNgl/10zTmQ=;
        b=cLY+X7ml1OHROXkFemoWlrFzKf5UNiTQHYy+QT193+6J6DQVFOWmTPfBFN/Q9R0Fqx
         mkuPpca7Y2fpmQtpLfa0/+qE5noQH+bxtyeJwXWXORVSEEIjBPAafRjheigOZf7kDs9T
         7YHc1wWpiiDjukk1dXmyBswye1W8ZVPCZQQ+WZpTEeyRmTkw+DY8BZIigx0ieJSOIPtU
         Cx1kLfu2do7pxaRN8aVCMB0hlLRECFgJnIwH5L/3ubTjjGauPtuaR/Dv1dEEq0R7GZNH
         TDtkCEIXVmkxdRzMKw1qqiChDUif7EK5049humqENxCBaEW533spcoRlniy+M/Ygzaww
         m9Tg==
X-Gm-Message-State: AB4q+uEQaNPJ+ywHUh1HlSVyb8W3AlTC2nyQl7IRqNeeTFZ9EfLNHLHK
	oYqUYqnULGlYxDr7bUcBKzKvIwlUKf5QzFIguZKYFpInagM4fIPYWG33mRJKa6JhbmOw/vEGnSE
	qYxnIgistnmB1FFw3KUct8cfgjoUZb79c673DhyPvc/lE8yCrl2jq8al0NRJwB785jsOE
X-Gm-Gg: AZFdTZcdOQC6nGkVPuOOuY4V9SkPwGLB4dpt7W/uY/epudTgRddlo6b9676gva4Neyw
	R+fNkBM26vEk2aXmb8dvOQD9ODLyNuq+WCbFK1FnfgvH78FtDNziLUA212PQKrWQISWJKFBo3RY
	uFBsJTgExpT8W3nbHGUqc+kcMHSHqRpiv4khEEm1xz4I7w60YZVaTmpiy61H6/ACShDBSc49vpy
	4U21mSUB4jo3Df3rdgEODA84jUkjVhSrjvNQqL3fgrcOd2iN0F3/6dDxj2HVVD9nix1CBCk0zqA
	BaMMX9s9jA4VX0c440hIADDH9U8X3afwbIAvrRwXlYgrU3AYUivZp3gK9BVj2MX5sOsxvlf82hB
	isiCo2ar5sRQLuQQDuzRZk1k1R5NB3vT9Xw2xUxjjT39uupZ46xYpd9202cGaWwwr8zhjf/eSlK
	7sH4wanFcTTZ8c4KQidFrcvhAQUA2NcxPidOr3
X-Received: by 2002:a17:90b:510c:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3b9b6a8cc80mr5089136a91.67.1797844454240;
        Mon, 21 Dec 2026 01:14:14 -0800 (PST)
X-Received: by 2002:a17:90b:510c:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3b9b6a8cc80mr5089116a91.67.1797844453747;
        Mon, 21 Dec 2026 01:14:13 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:14:13 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net,
        antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v3 1/9] drm/msm/dp: don't depopulate the eDP AUX bus on component unbind
Date: Mon, 21 Dec 2026 17:11:29 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-1-edc3853202f8@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=A4/5rKWG c=1 sm=1 tr=0 ts=6b28ede7 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Qd0XN51EstydY5QVziAA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX7SQJBteA3d3j
 nLd3DIf747+oHGVynHSYguPCruEHqbHrnPYP+w1RZdvHhDTzjCK9Hl9illxXpVfwqOQ4mpO6fcA
 HO5VRThMLo8HcQsp8mItPaDZIvjAL6CVrb5eanjndPODsFNQQIxIpvlGWPmtk+AlW0E4mBQqOGk
 ymbrP6PV9yyzTM1bbnVxU4oANj/gVz3W22A0J/L4jtO4PtoUV2dYV42BDnZxA+3IVIirqyr6F5X
 GswVF9ckzJH2Htr3g/KreKlfU/0DaM8uAxHMFP0l+5Q5qE7ndXewOZJa88bw/ADTe70hmCSG5Tu
 DU121DCs0sXfXmj+pf6uPaqKmgNYqFdi31Te+OiiQOJxx7h3juqauHQ0DQ4Gc8xOU3ogqgIwe8f
 RfmQYkBckuIZybHfGWlp4jKypnpoJsM9diSAN9N7gmF3yflxgiyBedLv7vGngLWuKJEvLrFYn3m
 ufZxbgBi2kxFAoPhkhw==
X-Proofpoint-ORIG-GUID: 5mlJNNhPU5YdZ592U0lJQ4tXxmtvsWRi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXxCsVbdeQNRyQ
 tN1Ndmp2UpNf8iT4ICkG4zej+UnRlbhvBg7P1+W2T9lj1JEzVeQNSWGeeGnzOmCH0aFCKxKZkqI
 IJA/w4rNkB+v+IiTjesjGO8Jrkr2sWQ=
X-Proofpoint-GUID: 5mlJNNhPU5YdZ592U0lJQ4tXxmtvsWRi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 adultscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

Since commit e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to
eDP probe()") the eDP AUX bus is populated at probe time with
devm_of_dp_aux_populate_bus(), but msm_dp_display_unbind() still
depopulates it. The panel is freed while dp->next_bridge still points at
it, and the first connector probe after a rebind crashes:

  Unable to handle kernel paging request at virtual address
  0000000800000000
  Workqueue: events output_poll_execute
   panel_edp_get_modes+0x1b8/0x480 [panel_edp]

Drop the depopulate and leave it to the devm action. That action runs
after .remove, while the panel removal may still do AUX transfers and
runtime resumes the DP device. So keep what those paths use until
devres runs: drop msm_dp_aux_put() and let devres free the AUX structure
and its mutex, and stop clearing drvdata in .remove, which the runtime
PM callbacks need. The driver core clears drvdata after devres anyway.

Fixes: e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to eDP probe()")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_aux.c     | 20 +++++---------------
 drivers/gpu/drm/msm/dp/dp_aux.h     |  1 -
 drivers/gpu/drm/msm/dp/dp_display.c | 21 ++++++---------------
 3 files changed, 11 insertions(+), 31 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index f46d96b0e4b3..155e844110e4 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.c
+++ b/drivers/gpu/drm/msm/dp/dp_aux.c
@@ -5,6 +5,7 @@
 
 #include <linux/delay.h>
 #include <linux/iopoll.h>
+#include <linux/mutex.h>
 #include <linux/phy/phy.h>
 #include <drm/drm_print.h>
 
@@ -692,6 +693,7 @@ struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
 			      void __iomem *aux_base)
 {
 	struct msm_dp_aux_private *aux;
+	int ret;
 
 	aux = devm_kzalloc_obj(dev, *aux);
 	if (!aux)
@@ -700,7 +702,9 @@ struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
 	init_completion(&aux->comp);
 	aux->cmd_busy = false;
 	aux->is_edp = is_edp;
-	mutex_init(&aux->mutex);
+	ret = devm_mutex_init(dev, &aux->mutex);
+	if (ret)
+		return ERR_PTR(ret);
 
 	aux->dev = dev;
 	aux->phy = phy;
@@ -720,17 +724,3 @@ struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
 
 	return &aux->msm_dp_aux;
 }
-
-void msm_dp_aux_put(struct drm_dp_aux *msm_dp_aux)
-{
-	struct msm_dp_aux_private *aux;
-
-	if (!msm_dp_aux)
-		return;
-
-	aux = container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
-
-	mutex_destroy(&aux->mutex);
-
-	devm_kfree(aux->dev, aux);
-}
diff --git a/drivers/gpu/drm/msm/dp/dp_aux.h b/drivers/gpu/drm/msm/dp/dp_aux.h
index 4be02e8b4d0b..d6b29934d731 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.h
+++ b/drivers/gpu/drm/msm/dp/dp_aux.h
@@ -28,6 +28,5 @@ struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
 			      struct phy *phy,
 			      bool is_edp,
 			      void __iomem *aux_base);
-void msm_dp_aux_put(struct drm_dp_aux *aux);
 
 #endif /*__DP_AUX_H_*/
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 3493cffb989a..aaabb953fdad 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -239,8 +239,6 @@ static void msm_dp_display_unbind(struct device *dev, struct device *master,
 	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
 	struct msm_drm_private *priv = msm_drm_get_priv(master);
 
-	of_dp_aux_depopulate_bus(dp->aux);
-
 	msm_dp_aux_unregister(dp->aux);
 	dp->drm_dev = NULL;
 	dp->aux->drm_dev = NULL;
@@ -552,7 +550,6 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 static void msm_dp_display_deinit_sub_modules(struct msm_dp_display_private *dp)
 {
 	msm_dp_audio_put(dp->audio);
-	msm_dp_aux_put(dp->aux);
 }
 
 static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
@@ -569,7 +566,7 @@ static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 			      dp->msm_dp_display.is_edp ? PHY_SUBMODE_EDP : PHY_SUBMODE_DP);
 	if (rc) {
 		DRM_ERROR("failed to set phy submode, rc = %d\n", rc);
-		goto error;
+		return rc;
 	}
 
 	dp->aux = msm_dp_aux_get(dev, phy, dp->msm_dp_display.is_edp, dp->aux_base);
@@ -577,7 +574,7 @@ static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 		rc = PTR_ERR(dp->aux);
 		DRM_ERROR("failed to initialize aux, rc = %d\n", rc);
 		dp->aux = NULL;
-		goto error;
+		return rc;
 	}
 
 	dp->link = msm_dp_link_get(dev, dp->aux);
@@ -585,7 +582,7 @@ static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 		rc = PTR_ERR(dp->link);
 		DRM_ERROR("failed to initialize link, rc = %d\n", rc);
 		dp->link = NULL;
-		goto error_link;
+		return rc;
 	}
 
 	dp->panel = msm_dp_panel_get(dev, dp->aux, dp->link, dp->link_base,
@@ -594,7 +591,7 @@ static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 		rc = PTR_ERR(dp->panel);
 		DRM_ERROR("failed to initialize panel, rc = %d\n", rc);
 		dp->panel = NULL;
-		goto error_link;
+		return rc;
 	}
 
 	dp->ctrl = msm_dp_ctrl_get(dev, dp->link, dp->aux,
@@ -604,7 +601,7 @@ static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 		rc = PTR_ERR(dp->ctrl);
 		DRM_ERROR("failed to initialize ctrl, rc = %d\n", rc);
 		dp->ctrl = NULL;
-		goto error_link;
+		return rc;
 	}
 
 	dp->audio = msm_dp_audio_get(dp->msm_dp_display.pdev, dp->link_base);
@@ -612,15 +609,10 @@ static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 		rc = PTR_ERR(dp->audio);
 		pr_err("failed to initialize audio, rc = %d\n", rc);
 		dp->audio = NULL;
-		goto error_link;
+		return rc;
 	}
 
 	return rc;
-
-error_link:
-	msm_dp_aux_put(dp->aux);
-error:
-	return rc;
 }
 
 static int msm_dp_display_set_mode(struct msm_dp *msm_dp_display,
@@ -1384,7 +1376,6 @@ static void msm_dp_display_remove(struct platform_device *pdev)
 
 	component_del(&pdev->dev, &msm_dp_display_comp_ops);
 	msm_dp_display_deinit_sub_modules(dp);
-	platform_set_drvdata(pdev, NULL);
 }
 
 static int msm_dp_pm_runtime_suspend(struct device *dev)

-- 
2.43.0
