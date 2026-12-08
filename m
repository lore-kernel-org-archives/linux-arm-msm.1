Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728003;
	b=t9o2GeVkoQTfqm0VOMKx+/J+i0cNqFig2zDhEqrVcOHbpwGg3GCgPV90mQgiGiB7bI2Z
	 Da4CKYYUr7AntXE+znfGZuPdgkutGIU8xhk4VD7U8llNxVj0R1N0HqogKHGnXLLYnW6/i
	 b40caIpw/kxmD25e7GJwuFEV/Gr/siznmw49zyzLCGVgEY0kRNrqprxz0a3wROVdwkEVT
	 k9MVg9UJp8HRJ2uZr3X9jCI+XU/gomR6aNaGWbdFMxLicp8lHD1hJIUHDetdOaaJ4Ug8f
	 BhXnMjWKFSKgIMxJ2GbZ6isUwYzyfYgOgk3FIlrL5+uQ51tFr0GBVchVDtTnTpgCT3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=edCsHNcGyw9TaVRji2yVqNSmYzOa13kQgs/RhzmzA34=;
	b=CMcw/V6NVpE2l1W2A4sfEU5PjdhO02iYGOPDFJ4IaiUsM+wl+a4ipCqOfSKAmE962epm
	 xWZTEEw+hsetm5FyE6p32NagI1o+dQkZq44o+50MYoF1V5oZgUqjMAIlIKCiLo0jaAfHg
	 h0AOFn7TKgz9HrdHipUIJ+K9FHSm99hzTT69SWvv+Yc+mBRPOlA+BOW1rvxt+WA2WadBT
	 5E5BmBUlzqIncCcbBZDkNbHvOoRMqg57cFVK5rpMRr7PUnTrsfMZtLUZftTEfWdaJpmzN
	 bu658OJJ91F6IUQgkGCwPc1KS0crueEL+EaqGv9Hc2RuzmmfuueBEo6a3WGHALAHN7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EEHQeoE8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M0KA27Xl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2ADD606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2ADD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EEHQeoE8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M0KA27Xl
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88R0kj2100386
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:06:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	edCsHNcGyw9TaVRji2yVqNSmYzOa13kQgs/RhzmzA34=; b=EEHQeoE8yQLsGhGE
	0Hov3TMfS4Wkz3UkqCQuYPBMKMQlxF270xzDps+0T/bwmCKR5JIAVMH9JdoST2FI
	MVLFKn9u4IhXEuVKztCmdEE7ZGM6ASc4F1DeiB02SZXc7aNLOUSbhAUH7OpRNIe4
	CB8WCFpOjS+CWsd8IgjoyTR50ydbVq50a0HtQU5G52fof65GhQA9rU3MxwVlUJvm
	Yf6ZglM4eSyWbGahaFTyu0kGR/mcxXRxnkv5syzq/OHMkzci8l+qCE1cu6A4O/R3
	J6HHNVAAV6sucSpHXAQCCXvVwT9gLWpGH/IZWhFQ+OgCd8Lzct1g7kSSu99aHgkv
	7VKHSQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4ghy7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:06:42 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a92c98adcso170412785a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728001; x=1797332801; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=edCsHNcGyw9TaVRji2yVqNSmYzOa13kQgs/RhzmzA34=;
        b=M0KA27XluKiniv4VsRgmSna1TElIzi94OrRAR83PpEYTE/JXJ8Su84pZfdqhHePSIl
         aPtp0b3gporlvO1soVE9KT3rDyrrEg5NEI3wW8oXsaIhG0CPreIoN4FtCWuAuTLmNf+x
         f2Ady2UDZEcRTlzCjQw+GUeIQd9duG9CZ85Jyu02J95By1hcoRw6ExcKqR52boQLi/7y
         j2hYu7lw+WbJOQDJRnJGwnUGwcWEOzDU/AD+3JEHBCYGFDAmW9zQivJ32Ta6/ulap/OP
         7ruBoheyzU4AcTKuBUtdYJ2+PueB2+Druup7Rz2YRc5p3lMw2duIDcNVfS1OXUsVKEGZ
         avqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728001; x=1797332801;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edCsHNcGyw9TaVRji2yVqNSmYzOa13kQgs/RhzmzA34=;
        b=nuLv9L+KzZWj7xMfrBHtwl4AIOoYVGtnySlgP7/A8RxFzP4IrDy0SiIMwhr+UEqaG6
         xiOcVPnvXzKeH4UyQ8RBY2EpnlS4O1xW9VdzK1ctSMeWAxBo4MTXsfAJbjW3OjAriKbp
         zLkZcAfz2BUp0q00aqIezLNNz5ood0tjzxrdZ7mXW5LIQjNTItTEc8WX9uRor873MU1P
         xXJpybA9uho53DgtjbOhTVpAvEZCDifWCQviseWoaZyEBNyWgdegkdfmv+ipFcT3n0O9
         vnrv3sx06HFRSKPaclogHAYPTbvJ7kIbuwrJiCkT086ikUpKL7qSUdW70Hjt12KnNZCY
         ualQ==
X-Gm-Message-State: APuU4Z9vk1IhVVltnzqxM9hiojmpKhwe4V16OaEmo7/X2dQv80HBnd2T
	Dz67ewFTuYnAGWe2EIHuI+KeJK0I3nrKuXzp3Z9rX7YxK1ZfX+B2L2Z0YMnxmGCs1evAFikJ7kr
	gRoFuFZfT827hubKB/wszrC3ZmUYvCTc3+YYgF9VpO5TxZc4j5AMbA1C4K0f67u5i/0PL
X-Gm-Gg: AZFdTZdtDgLH6tYoDHKNfcAsTQKDaLBud7olev190MHbibWTiG5N92mNoWgQd2RMEM9
	IAbvPi/rKC1v8kJ1pMn8EWbRn6xVQUo+QszUKg7ULpS+ID0yPBJvsL1aZQjWA3ARjs63ZKiVSIz
	xo8SJws9CNjdN8oWaYZ1l41sYnSSWJobpmN0w1DCLYReNl58PTGEYHpAxqMo7WAZD62DKcyZxbE
	KoF+veOeXuIUyjAohE5c5+Fgj+K4jlThLrMi8WWfW0NBNixWrAkJpkRQuJzdgLZw7NkRlLb/IVt
	CUVR+VBWu2b7zqsWi1f+2KpiwNl6v1sAclMQSjhH4SdMKXP73MsJaMIIAMm5uylHltavXmRsrhp
	68uysxTh2bQgmMFGAWNhZyGamiwU9J/TXYF0IT9oKU+WcxgDU4FQrYFAOGUEuRQGsxpc3atY7kV
	YaVPHpXmAjSBicCflrOKIihwr/hLIAy1aedyRF
X-Received: by 2002:a05:620a:2a07:b0:93b:d7a4:9d4b with SMTP id af79cd13be357-94ab446fa2bmr399353085a.30.1796728000955;
        Tue, 08 Dec 2026 03:06:40 -0800 (PST)
X-Received: by 2002:a05:620a:2a07:b0:93b:d7a4:9d4b with SMTP id af79cd13be357-94ab446fa2bmr399349285a.30.1796728000463;
        Tue, 08 Dec 2026 03:06:40 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:06:40 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:35 +0800
Subject: [PATCH v10 11/31] drm/msm/dp: add msm_dp_display_get_panel() to
 initialize DP panel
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
Message-Id: <20261208-msm-dp-mst-v10-11-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Abhinav Kumar <quic_abhinavk@quicinc.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=3877;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=k4NYsLoFbj1SnNwR3cD8439/mSBErO7qhWjmWvaW3VA=;
 b=aFqbYseHkkja7WxwpxmDL4CgyqeQ7aqMSTJdI8wiz5X9PLht0dBEr7IUCDczdbjOKyDhivZPM
 HwgOsNCEFQ3C41s2yk9OWlFa9JWICgUIxUI/x8pNuPqAva6wpzgKWSh
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX4nNx+Ip50vAK
 o/rFxGUYHwfYRRIUup0AcCUsTEvaxIROykFvOKrQwyKTPElczcj4OWzKbaa2UF0Ad5xenMNsQXA
 dIay/DWmvDraGxyUMI8CctCxkqj+bMg=
X-Proofpoint-ORIG-GUID: zpryA86Y8DhhZ3pz_D1uGkIKNOWTJgZ_
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17e4c2 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=kCKOgzAXqFYlHSlaV6AA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: zpryA86Y8DhhZ3pz_D1uGkIKNOWTJgZ_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX+1HgeMuhPfrR
 7Ca5GppEEu74vqMQLrwT+Gg4jaw340pOYb3tNlV8NGeY159bv5z33es3ga0KgzEvrgM6MfKRCXw
 tpC7A0QGpMBzK6Sq9+NZc+tEPP7MS6KyhxSiL6gRtQXZBhkvjJTNtTuJYt23FMH2knIf5ee+IYU
 LK7XISDzvnUNr10cDLmCPCyTUq3NHB43K9bq522yGUJ5qDpRo5FWWdMoh4L3KKB63GJEgIsxyVd
 y7IRZPKFVhpJjGe4psP8U/WdMlJ3rUSSSgAx7QJclK62fxuPzAeaoD36DrJlScqqtKI6VnMY0zD
 JR/uBTwYkfqEm1bwu1c5FGeAkLBKHPdlkVgN+zglweQCRzF7a8BGEF8gpMPPBGd4o+P2Kd6R9/i
 od/4s5PZsIzqlG145ODeZeONIS46J1s+Tnd6DMh3sQae93/8EjdZXFPoB8BL14MnM0qqzIJ2PK0
 8RTsqXXX9d94QXowplw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

Add an API msm_dp_display_get_panel() to initialize and return a DP
panel to be used by DP MST module. Since some of the fields of
DP panel are private, dp_display module needs to initialize these
parts and return the panel back.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    |  9 +++++++++
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |  1 +
 drivers/gpu/drm/msm/dp/dp_display.c | 28 ++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_display.h |  2 ++
 4 files changed, 40 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 8919e721184e..969ed095adc1 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -3131,6 +3131,15 @@ bool msm_dp_ctrl_stream_clks_on(struct msm_dp_ctrl *msm_dp_ctrl,
 	return ctrl->stream_clks_on[stream_id];
 }
 
+int msm_dp_ctrl_get_stream_cnt(struct msm_dp_ctrl *msm_dp_ctrl)
+{
+	struct msm_dp_ctrl_private *ctrl;
+
+	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
+
+	return ctrl->num_pixel_clks;
+}
+
 struct msm_dp_ctrl *msm_dp_ctrl_get(struct device *dev, struct msm_dp_link *link,
 			struct drm_dp_aux *aux,
 			struct phy *phy,
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.h b/drivers/gpu/drm/msm/dp/dp_ctrl.h
index 9478f127c6d3..8db5f714519d 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.h
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.h
@@ -61,6 +61,7 @@ void msm_dp_ctrl_disable_irq(struct msm_dp_ctrl *msm_dp_ctrl);
 void msm_dp_ctrl_reinit_phy(struct msm_dp_ctrl *msm_dp_ctrl);
 bool msm_dp_ctrl_stream_clks_on(struct msm_dp_ctrl *dp_ctrl,
 				enum msm_dp_stream_id stream_id);
+int msm_dp_ctrl_get_stream_cnt(struct msm_dp_ctrl *dp_ctrl);
 int msm_dp_ctrl_mst_send_act(struct msm_dp_ctrl *msm_dp_ctrl,
 			     struct msm_dp_panel *panel);
 void msm_dp_ctrl_mst_timeslot_setup(struct msm_dp_ctrl *msm_dp_ctrl,
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index e60927d26a75..7d035240b6c3 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -536,6 +536,34 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 	return rc;
 }
 
+struct msm_dp_panel *msm_dp_display_get_panel(struct msm_dp *msm_dp_display,
+					      enum msm_dp_stream_id stream_id)
+{
+	struct msm_dp_display_private *dp;
+	struct msm_dp_panel *dp_panel;
+
+	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
+
+	if (stream_id >= msm_dp_ctrl_get_stream_cnt(dp->ctrl)) {
+		DRM_ERROR("invalid stream_id %d\n", stream_id);
+		return NULL;
+	}
+
+	dp_panel = msm_dp_panel_get(&dp->msm_dp_display.pdev->dev, dp->aux, dp->link,
+				    dp->link_base, dp->mst2link_base, dp->mst3link_base,
+				    dp->pixel_base[stream_id]);
+
+	if (IS_ERR(dp_panel)) {
+		DRM_ERROR("failed to initialize panel\n");
+		return NULL;
+	}
+
+	dp_panel->stream_id = stream_id;
+	dp_panel->hw_revision = dp->panel->hw_revision;
+
+	return dp_panel;
+}
+
 static void msm_dp_display_deinit_sub_modules(struct msm_dp_display_private *dp)
 {
 	msm_dp_audio_put(dp->audio);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index b0b7570cb16c..96be45c3dc92 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -59,4 +59,6 @@ int msm_dp_display_set_mode_helper(struct msm_dp *msm_dp_display,
 int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display);
 void msm_dp_display_unprepare(struct msm_dp *dp);
 
+struct msm_dp_panel *msm_dp_display_get_panel(struct msm_dp *msm_dp_display,
+					      enum msm_dp_stream_id stream_id);
 #endif /* _DP_DISPLAY_H_ */

-- 
2.43.0

