Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728059;
	b=JXkFRP8IWGq3lxtBKZLlzn+pMp8A7RLf2FcJvEdcCAzY5FsiUwkBqqMRXw+H6ZwElRwV
	 DGeTn9gozJ5BHn/KhgQ9XIB6nT966D7sr7hlAdmj8cLUyf4IlHg5aUDg4BCqUOK+MsF4H
	 UtPWpm0wOK93kfQpzxT13f3f6QEQDB7ivf7dtfneu1TYkV/B9wR9Viv7VokCLF3WSTYwQ
	 EMYScLsX+h2rQ7yNL6MvCv4LEFouNxdJYY/3EJTANMCvbWZrG7gX9GKNN1SoMqOfV7+Ih
	 Jz719XhWYagwUWDoWU7kclZ8OWTl8rnDtPQYAXjsfMoUhxXmko0olXqIg9CEbHtSUYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728059;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RLpxalVIVTRuML6V8L3AR8+jf1m3NusB0wIsMsvTkpI=;
	b=Vv+DQR6UVDWgAO287m8rNDY4B537OY6F4IC+YDMOR2vzO5p9pB9azbStjH3iplt7PuPz
	 0alAHcJg/WnT4dwwzRNSnFIR16m8StNT8im7CLaa7iiz/RvOWWhBOAqunqHghbPH5xVzU
	 n2bhsW7PjgoOQUYtx+boUMD0ChEmjDKx2RJJCO0AmYyUcUVdvlzmCv8HfKh6qRVp9CafO
	 7pvzH0ZeFY1QWCHYVNQLXdMfdJDYK6yVWPXr1PROUek7ZY5Ax9akaaYoshDct/eADHfWB
	 4Ap1T9oHxB7Sgt+TEvMBms5W0tAqRWjk1B+68022B3Vp0Kraqm8YzHHjbjt9Id6ufyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TNicTHoG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SpG+cjJt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79BA7606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79BA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TNicTHoG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SpG+cjJt
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B866r0q4098309
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:07:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RLpxalVIVTRuML6V8L3AR8+jf1m3NusB0wIsMsvTkpI=; b=TNicTHoGIqMEiYMP
	jtLsaYA33tTXah6vzN8UQwqxwdkCiITR+GV98285spQCegobxPiYQKTJAb/ZlEbK
	D+YDESuQmkhtRqcuwTm4STypnsqEmcz06IN8z3uBWS2Hp2dQxWe9XM1rnQTow/TY
	wC+9+wfJ81srLmUpTUmS6T709Iib5i0n2GAtWJqGN7GgL0Axq3OI454eN+K6u6p0
	V8yP2C+nVJ3z0VqHioxfPLF1+1K1OjzsLAnjjcwav+P8xR6r0CLqp/0640etf35V
	ktKqlaRVsaWe+fylWrspvfLfr2W3SFgJ+YaaStVhV/u109Row/lHbw23WbchcT0L
	KhsL+Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjm7c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:07:38 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a7d3639e1so729398385a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728058; x=1797332858; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RLpxalVIVTRuML6V8L3AR8+jf1m3NusB0wIsMsvTkpI=;
        b=SpG+cjJtt1t3k8mGAiuTObjAElrAr98j7ZU7hbv1KEhI+BVMAX6Vfme6jq4+HKjHlE
         IpIz7A7D3MAEh3bF6KpatwpS5h2Kt4dZOawtFZFXxNJx+9o8iNr9cxxcmoxa54JcQJNU
         cD0W2sLLq087c0yW5Ah8chtyqzYrUDS9qESNLHPT9+8CsLDISrQwynOhs/tm2wZybrhH
         I/z4ZqLOrsZ5GraB6ZOdC0VLpJL/Om6RGbeREYkCyaop45Qh/CXBxJZ+u/N2eyuULjpt
         gibyBGc/UAW50/Oxk/7vFg7lAkd5Id8bV5pP++ChPg6tRT9eMputPpiFb4u3XwaDbQdp
         2rxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728058; x=1797332858;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RLpxalVIVTRuML6V8L3AR8+jf1m3NusB0wIsMsvTkpI=;
        b=wBH26fD77n43quTsY36nvLwsdMDemptbTvlV22lPwGUGlNHwvXxdby9Y/0gw4+uRPr
         6zpiRUW29QVzxA3iPgDGDlkpYhgsVt/nVpT5SlOJPhHEUiNETk/9feyckjlcHSMXUjjj
         FRzqJArX74YXNeLOmczqWpOxEK+ReFWcndjVLC9Id5aCUpAZpWWfizA93h0P+k23KBn2
         GVSWamkJhLcrROve9ybEDdQIEGWxCQTIVdTxR8/aPiCHgLv68g37yBWS48mSBLA3Ga9s
         /TyUnFotZ6WhWZcw4xkEDrKI3BvkfR7mHB+c0hTtdR9R2aWYBA+nyVyFB/D2CcFzfJE0
         Valg==
X-Gm-Message-State: APuU4Z+5/wFdVOscogyr+R6e0bVsmgZzCZe83no9ucuEKxx/6KvbTkn7
	LLosBQ6BfrzI4dJpZz8mW7Hzo47pP46/yqJCl0VFkB4JfArVr//DbHymBTs3317SEv3Z+3FfPDN
	NYxLE6DnNAD2tw/NdZu7JJIcEOHzKqEv86KhqP9X7P1XOci9Od60L3e4feiu30jIW1r2j
X-Gm-Gg: AZFdTZdiOOPX8iuamO8GJq8FirJfShJqJNj/lnqA64U0IJnix1GRUm1WfhFIGazn7oK
	x/FjbiRMNeApJRX4YQkHFGe4cwy1VdKWUlOdbKCHOs3aV78oUe8D7akXeBvVE9B14pBg7K1A/Uh
	Eep8QpW8gUCikyd6/mqFCzAoOX36LsoNNtnIoKOES2YyNkA2y6H5DehH6evTKWi1+/n3FIe3l22
	rk7AkM3aZpDQNVYJCprPriGW5bptiXA8cfNJHp/Ru75caqycEqTy8O37WKiq26I5u5+m9BKf2xR
	/oQkZxKMouEqYq2UBKs7Gnu6Pu0jMkgscaII+hMUBKc+4fKvZ35uDlFTCUE+YBcMFKDEzH0FHJS
	g31qYUaXgD+DnK7vI4YlzQZ8KTN3dobI400b0rmsTTW3yKrcrT+X3ULpSBeKwNZN+Yna0kk/9gu
	gtHCjzTgoaGK5lmTvnylUgw9XAPUjMNrCgCyJC
X-Received: by 2002:a05:620a:2681:b0:93e:c12c:f11e with SMTP id af79cd13be357-94a82f298b3mr2108860985a.74.1796728057709;
        Tue, 08 Dec 2026 03:07:37 -0800 (PST)
X-Received: by 2002:a05:620a:2681:b0:93e:c12c:f11e with SMTP id af79cd13be357-94a82f298b3mr2108855685a.74.1796728057018;
        Tue, 08 Dec 2026 03:07:37 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:36 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:46 +0800
Subject: [PATCH v10 22/31] drm/msm/dp: wire MST helpers into atomic check
 and commit paths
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
Message-Id: <20261208-msm-dp-mst-v10-22-22c4606f51ac@oss.qualcomm.com>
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
        Abhinav Kumar <quic_abhinavk@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=6619;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=Eie9p4KY//n8b3AC12bpOWpTpA9gUYxbIS2fdr5HUXQ=;
 b=EyglWIMudRRYPd9OBZe0WhZ5m7fYHDvOjbe9I5w3JEFlVK1pBFex7qbpW3wz7s46da0LF+a9Q
 oOnZR7EPYqiDj+hUTNd/fqJZFmi4P3UH26pYb8GXfT060ajvEq9dUyZ
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-GUID: U8bG3fVx4pNvC-11jc8Dlv_wVEt8iD_G
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17e4fa cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=ix0K3YoO-GwBBfwcAkgA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX2nvDmDM4kj26
 GqDoZudR00NZ89WtK+p9K9XpEt9rUeYpfM4SjcwkT5pllv3O0gLxV1Bc7znRMnP9OcwLh1Ju4Ba
 KzG7tyFknqmsIRx5z7JifNLOKsQz6SE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX0JPeW6+ImOf+
 62QTp7xnrwq1DVS84PDZz10HeyuLS3F6+/S+Rnx/ls+DxBPZSpnQ4SmqDYUkqg35BnL0HTO75Xw
 DWj2P4V4v1HrMdoHBVqm2MvWXoUOSmfA7ql4CQKJzEPBz6LlS2jYiyb3k/OFXwx4pyKaQtlkPB/
 zyFrxrBqXyO1n0EljpsToRFYwnoR3kyaTnQo6Pl9tCFmLDbcB2S6/DOjgYRgnP+mZivmDhQG/Uq
 KXzZ9MPdgXLlv40NxCyNqx0PBDooL8aA/Ckq0fi6nCYU1srTQ7cC7la5B66pMYMlYO8vsq2mOqu
 w6CEu5UDV9qt1k0EAKVnOCYfN6ta8nG7LpYSsKXNp/6BPqcc6nA8zgiZ4/t43dAA7vC8/5dz6dK
 XVSyvDR1opjZKK6EMYm5gE4l+mXXBElAVRDvIfJ8bkF1Siv3OmDc/mN0uql0RlQvJnv1vvHZi4q
 Wp90epOtf8eWFJWEmlQ==
X-Proofpoint-ORIG-GUID: U8bG3fVx4pNvC-11jc8Dlv_wVEt8iD_G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

Call drm_dp_mst_atomic_check() from msm_atomic_check() so MST-specific
state, such as connector and topology changes, is validated as part of
the atomic check.

Hook the MST helpers into atomic_commit_setup() and
atomic_commit_tail() to support non-blocking atomic commits for
DisplayPort MST, and ensure MST commits properly wait for dependencies.

For SST, non-blocking commits are already handled via commit_tail(),
which waits for dependencies in the DRM core.

MST uses fake encoders for its virtual connectors, so the atomic
helpers cannot serialize a modeset on the physical DP connector against
pending commits on its MST topology, e.g. an SST sink being enabled on
a connector whose previous MST streams are still being torn down.
drm_dp_mst_root_conn_atomic_check() pulls the topology state into such
a commit so that drm_dp_mst_atomic_wait_for_dependencies() waits for
the prior MST commit. Its documentation asks for it to be called from
the atomic_check hook of the physical connector, but that connector is
created by drm_bridge_connector_init() and offers no such hook to the
DP bridge. Call it from msm_dp_mst_atomic_check() instead, before
drm_dp_mst_atomic_check(), for each DP controller with an MST manager
whose physical connector is part of the commit. This covers the
connector both gaining and losing its CRTC.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 37 +++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/msm_atomic.c    | 13 ++++++++++++-
 drivers/gpu/drm/msm/msm_drv.h       | 18 ++++++++++++++++++
 drivers/gpu/drm/msm/msm_kms.c       |  1 +
 4 files changed, 68 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index 7e96339f95879..d0cb9f9434080 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -9,6 +9,7 @@
 #include <drm/display/drm_dp_mst_helper.h>
 #include <linux/pm_runtime.h>
 
+#include "msm_kms.h"
 #include "dp_mst_drm.h"
 #include "dp_panel.h"
 
@@ -631,3 +632,39 @@ unsigned int msm_dp_mst_get_max_streams(struct msm_dp *dp_display)
 
 	return mst ? mst->max_streams : 1;
 }
+
+int msm_dp_mst_atomic_check(struct drm_atomic_commit *state)
+{
+	struct msm_drm_private *priv = state->dev->dev_private;
+	int i, ret;
+
+	for (i = 0; i < ARRAY_SIZE(priv->kms->dp); i++) {
+		struct msm_dp *dp = priv->kms->dp[i];
+		struct drm_connector_state *conn_state;
+		struct msm_dp_mst *mst;
+
+		if (!dp || !dp->msm_dp_mst)
+			continue;
+
+		conn_state = drm_atomic_get_new_connector_state(state, dp->connector);
+		if (!conn_state)
+			continue;
+
+		mst = dp->msm_dp_mst;
+		ret = drm_dp_mst_root_conn_atomic_check(conn_state, &mst->mst_mgr);
+		if (ret)
+			return ret;
+	}
+
+	return drm_dp_mst_atomic_check(state);
+}
+
+void msm_dp_mst_atomic_wait_for_dependencies(struct drm_atomic_commit *state)
+{
+	drm_dp_mst_atomic_wait_for_dependencies(state);
+}
+
+int msm_dp_mst_atomic_setup_commit(struct drm_atomic_commit *state)
+{
+	return drm_dp_mst_atomic_setup_commit(state);
+}
diff --git a/drivers/gpu/drm/msm/msm_atomic.c b/drivers/gpu/drm/msm/msm_atomic.c
index a8babf1dbe0d3..0a36927695089 100644
--- a/drivers/gpu/drm/msm/msm_atomic.c
+++ b/drivers/gpu/drm/msm/msm_atomic.c
@@ -207,7 +207,11 @@ int msm_atomic_check(struct drm_device *dev, struct drm_atomic_commit *state)
 	if (ret)
 		return ret;
 
-	return drm_atomic_helper_check(dev, state);
+	ret = drm_atomic_helper_check(dev, state);
+	if (ret)
+		return ret;
+
+	return msm_dp_mst_atomic_check(state);
 }
 
 void msm_atomic_commit_tail(struct drm_atomic_commit *state)
@@ -221,6 +225,8 @@ void msm_atomic_commit_tail(struct drm_atomic_commit *state)
 
 	trace_msm_atomic_commit_tail_start(async, crtc_mask);
 
+	msm_dp_mst_atomic_wait_for_dependencies(state);
+
 	kms->funcs->enable_commit(kms);
 
 	/*
@@ -322,3 +328,8 @@ void msm_atomic_commit_tail(struct drm_atomic_commit *state)
 
 	trace_msm_atomic_commit_tail_finish(async, crtc_mask);
 }
+
+int msm_atomic_commit_setup(struct drm_atomic_commit *state)
+{
+	return msm_dp_mst_atomic_setup_commit(state);
+}
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 0c1a3c975c10c..f922fb3739eb3 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -211,6 +211,7 @@ int msm_atomic_init_pending_timer(struct msm_pending_timer *timer,
 		struct msm_kms *kms, int crtc_idx);
 void msm_atomic_destroy_pending_timer(struct msm_pending_timer *timer);
 void msm_atomic_commit_tail(struct drm_atomic_commit *state);
+int msm_atomic_commit_setup(struct drm_atomic_commit *state);
 int msm_atomic_check(struct drm_device *dev, struct drm_atomic_commit *state);
 struct drm_atomic_commit *msm_atomic_state_alloc(struct drm_device *dev);
 
@@ -368,6 +369,9 @@ void msm_dp_mst_stream_post_disable(struct drm_encoder *enc, struct drm_atomic_c
 int msm_dp_mst_stream_atomic_check(struct drm_encoder *enc,
 				   struct drm_crtc_state *crtc_state,
 				   struct drm_connector_state *conn_state);
+int msm_dp_mst_atomic_check(struct drm_atomic_commit *state);
+void msm_dp_mst_atomic_wait_for_dependencies(struct drm_atomic_commit *state);
+int msm_dp_mst_atomic_setup_commit(struct drm_atomic_commit *state);
 
 #else
 static inline int __init msm_dp_register(void)
@@ -436,6 +440,20 @@ static inline int msm_dp_mst_stream_atomic_check(struct drm_encoder *enc,
 	return -EINVAL;
 }
 
+static inline int msm_dp_mst_atomic_check(struct drm_atomic_commit *state)
+{
+	return 0;
+}
+
+static inline void msm_dp_mst_atomic_wait_for_dependencies(struct drm_atomic_commit *state)
+{
+}
+
+static inline int msm_dp_mst_atomic_setup_commit(struct drm_atomic_commit *state)
+{
+	return 0;
+}
+
 #endif
 
 #ifdef CONFIG_DRM_MSM_MDP4
diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
index 4c7d9a06cc221..0310af0e986b2 100644
--- a/drivers/gpu/drm/msm/msm_kms.c
+++ b/drivers/gpu/drm/msm/msm_kms.c
@@ -29,6 +29,7 @@ static const struct drm_mode_config_funcs mode_config_funcs = {
 
 static const struct drm_mode_config_helper_funcs mode_config_helper_funcs = {
 	.atomic_commit_tail = msm_atomic_commit_tail,
+	.atomic_commit_setup = msm_atomic_commit_setup,
 };
 
 static irqreturn_t msm_irq(int irq, void *arg)

-- 
2.43.0

