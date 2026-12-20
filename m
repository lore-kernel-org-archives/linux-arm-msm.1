Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773984;
	b=nL2OzaLxQB4HoozjQMXfH+kLdU228fRTxZk2ezuwMjh2gxUb5SSViWfvT4TQriZuODkW
	 Jo525wQWP70aLIIeUHK+pYlcihV769T2tqgbO6dl0jgN4u4h0eDi3iqv9NGw2rGRe9OI9
	 wiBPl4p02w6WhjgtDxkNQmIqHporEwoCtweVy+RwhqassfD1ZnNK/T8dPdej5+2lEi7Vz
	 yMQ0StOTsZQjLb7bkz3qceFHu6WICh6C3TOX9l/YlnDQHrGb/wtcEaspBLOSdSP3Q9bAA
	 tdcs89QXX1JiOcZSYRAO3Wh0NLSYES41qFZ4qMv2/bXXVg8Yh2BxrU8NxB0T7CLi8gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773984;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w9xjbyvpFFQf5R1tseorBRsthRilYyk6gBUaFI/m4dQ=;
	b=s1DEKXHA5JoNSDRuKP0ynKL/Py1VMuFPLIfmlrsVNVyo5zWm0zL+iYVfmQWcqj5jseZM
	 xr3qp+SCzxwOMEyApHYi7TW3O8pEg2zgQ5dNe9T6UrQeH/FJsM79UEjKcPEB8cPqNWk6Y
	 NfqXxBc9VNToEZhekllW62WMQG1FJCOkRCWZbEvThlW1gSWKH3kmGs9SRa+pGm0+bPAoG
	 5Nuc2+583DKihtjbbwSHhI7/0BxIhwBRNKDBTpixtLNJeA4HTF6FP1GOcaGr+hwNxIXoT
	 3br69fNvYHWVRrQqTBhaXBv6Gh9MUbXge+iVV8NvJbrman7GOG+1IBLNgBfVPfrk4rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oe88YN4m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iSgQEJ1I;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F281E606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F281E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oe88YN4m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iSgQEJ1I
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9plCf2785500
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:39:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w9xjbyvpFFQf5R1tseorBRsthRilYyk6gBUaFI/m4dQ=; b=Oe88YN4mrao+slje
	iOFBgK0WlcfW7HTC+MKuFdODjZWBWikMQGSZ7ngC6GI2EZzeeILCgVAFsFP+mqhy
	SzRWc1mBML2X44WPrIkj3ACuA55I3rOxTeBbWcQr884yu4pK5t3JySYHkkfhgBWg
	/rLyRKyFyoMrxoTuXANyCoYEnrdQxw1NBGYxc2+JXi8hB8ZSTeHdYqdEfElGwC/4
	0fF/Di169NICvSzJ1tABcmwD0qirxjkvhEgYURbNnDVXUmELfqJvu/P/e2fPBjED
	N+VprxOQtWzZNZuY9LxRLPUNCgzVFLmP6CxHvzOZMEZ3+OZF2Xx4WxWp/TdW7pHE
	JQsVqg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8k2hp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:39:42 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb8581b2f8so22861a91.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 05:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773982; x=1798378782; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w9xjbyvpFFQf5R1tseorBRsthRilYyk6gBUaFI/m4dQ=;
        b=iSgQEJ1IGVFFGHsSk5aFGO4H6sJLk/GA+9fq+weO/nOt0xJML7wXsRcIn4L9coUGzb
         BhlO/2WDgIGKzjAtz6t8amLaqrzPpqCAK59CqyzEqEbIwYWeZCVl8BcN2k0DDpptURvC
         LVxSSxRWTTfZ+bi2Jl/6uz5ryQ9pwr3BQEJZubsuNAH63DE/HV4Z1uOFyoZ3nLFsI186
         BIErxmiW26za4XX41oerhL1Cuoftz42OdFllcN5Q68eCAeEEWC92SyvD9cKlLUBGubx0
         J5JtoLbzd7A8HN1FuwjAw/+Z15Sffm8T1EzRqsysF2T+kh1Q0qOM3bTzrwV/Ri4cikl0
         61rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773982; x=1798378782;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9xjbyvpFFQf5R1tseorBRsthRilYyk6gBUaFI/m4dQ=;
        b=m0vGWIxpZtWrJJ9nLZZy2NAMUb+wakodpvN5PVqUBb80DMM8+33EJw0XElMwomUz2T
         ENRn0bc9OUAji5MyX3rdMgIwIGjeG473Kl4OxDeFxsbs0ImbTcaNcCLwSgB3CJiGuu4X
         fSXODnsRms/gSL1G5Ff/xCkeNqfs5KR4hgZNsMaI/v/s3WlVl++sNi+aGXca5WjSSpIF
         LNl74lppWrZughKSZ9+dPDgMBABrxvtfYLfgO68h4ATiaZ6JDjEk8zI5BahdVQVrKxNa
         MS9iMTdvJiSCL6nUGcwH3VJDOBXI3gDaCwF25lToQp78u4HjLx5I83b+MvVVumf71olo
         d9SQ==
X-Forwarded-Encrypted: i=1; AL+hErFDdMvzc/zuhU1X6lSsHHaMiQ9/HRHVycpL8Lar7bt7M3FxTt2dogkOWD0PsJMouDVC8U0XQdiVoQI0tbfG@vger.kernel.org
X-Gm-Message-State: AB4q+uHmV/ansfSaPobAJ5geo5y40uO0yRx+jndM9KbzBaohyv2gZzwh
	MeZ3kKZm9jUqkxEVDuxG3DlWVITSrFJsTs25uB+mR74XZcBqxj+Mq3CLJ7JBMmxDG5pA+qg0+s+
	Vpp5iYKjisJxewQ/evV8QE08/DddvkJ1iji9iZLqpPmeOFwCQka+CiqMhll0j6jUoY6QQ
X-Gm-Gg: AZFdTZfKO0tDp/z7EVHPGrTWfgGOZ3ZzgBeRbaPzO/VDU3s43avtVRC9aG1YEy4JZFk
	LjKIKq18nyIIOK5uTAvKFtfZbK9fR3jjbAV4rtBBO3KHQuEd1goytc6JPT25U22dx0c0yxmi/MT
	a6pQFLaPuESYIx43leqnnOjm6lzG5465LJMKt89xZvvs+hp2mop1NPUp1BT02AMzFd6fdlOkCrF
	T+L0qpCiIBdpa88fGrhW6Ep1k071VUukD1mxvBN6XDlub1ooowuCjiKgagpAVzgoEr0AhWpfCw4
	EEI+MoMuMGIz9GKPY5t1l55tysURhulhQ7nC3Mu4QSiXyl8GNaSlgGYylobjaXYX7G5lJixSKqT
	LSo3B34GVlBhJYKBC5GkmIKZpKOyc1OePyPEaI5ImhWYq/K3hM87MasEMkE8K98RTsSxcf+3As3
	T2kJHfCByzICeADFCbiVRl
X-Received: by 2002:a17:90b:1c0d:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3b9b41e8349mr2607529a91.30.1797773981740;
        Sun, 20 Dec 2026 05:39:41 -0800 (PST)
X-Received: by 2002:a17:90b:1c0d:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3b9b41e8349mr2607518a91.30.1797773981305;
        Sun, 20 Dec 2026 05:39:41 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.39.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:39:40 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:26 +0530
Subject: [PATCH v2 15/15] drm/msm/dp: clear MST DSC state before AUX
 teardown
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-15-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=3886;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=NOCq+kAY0u/vNEq1nQpjCl9me/yjXq/2mqRwMPKrXck=;
 b=Wdm/sQ9yi+aum80B1KPPcKf7NuRiRd2SQ4kOTwwiiK6d+XDnyxollStWaBh00fatoEhSYV3dH
 /hRV82IrMmbDP6xVTlQwojnBA+ss1Jg7hWvoHBCCQfyJ3v2Av9UaSJJ
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-ORIG-GUID: GRFoX1_42Kz8eFVAqvsmhJ9vU8YBVcCw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX7Nruk387cczw
 tG6EUbx2G81blcsHNksQ/bbR+ZAREjKgiuSdL9V+Zj/IN350pfrtm4y4JBbDMLCAaTkIZyDfOY5
 twsS0yeNV0GEd1mFDu+aUfy9JLo4Fzc=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b27da9e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=EWRvevhUv4CkYwD6IvcA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: GRFoX1_42Kz8eFVAqvsmhJ9vU8YBVcCw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX74yoZElIUd0+
 9uhyqfl9ezlhnoLxW88CmJfaQaulXp1adbW4YmVzFocoX559l2c2tEzH0q7NuwQZl18xAaSyWtG
 vK7kvMD6LSV0Spnp70Gx4/PcF6w5U36f4DwhM7j+ECJyjcFLiXD5X/Pi0EnB0VNWFWq8L0C1dyN
 OWzU5vi1HN2r5Rxsqn0hmjdducviDdG9r0DGr7betQIBtZEEBBxpzdDqAMt6aKox36P5uSvQOD4
 yE2l41WkZYK55YHmfs7xvgGR08EkDmRU6ad/ohRf2CUblwKxx8y1fJzqQKlcHuoIsyJjzX2Gaxe
 jmTD7Eo0FA/ta0kjcscF0coWim5REU9l9jRKQHJbzM1jtdH11cPE2ff7IzZUl/997/WLW03EL+N
 DWr0TwXDb9s3BqHxDF1iJFx41MDKLKB4c5lIQWy0iBf/kucNmn8dMbEmBeImItVBb7ZlbqN1A0E
 TRZcrnSMoo01vcIsM/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

MST topology disable and HPD unplug need AUX transactions to clear branch
decompression and pass-through state. Disable the MST topology before
turning off AUX transfers, clear cached DSC state while AUX is still
available, and avoid redundant DP_DSC_ENABLE writes.

Keep physical branch decompression enabled while individual streams are
modeset and clear it only during full MST teardown.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 18 ++++++++++--------
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 14 +++++++++++---
 2 files changed, 21 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index e45ba1b10091..057783cae4ea 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -508,19 +508,26 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 
 	dp->panel->video_test = false;
 
-	msm_dp_aux_enable_xfers(dp->aux, false);
-
 	drm_dbg_dp(dp->drm_dev, "Before, type=%d sink_count=%d\n",
 			dp->msm_dp_display.connector_type,
 			dp->link->sink_count);
 
-	if (!dp->plugged)
+	if (!dp->plugged) {
+		msm_dp_aux_enable_xfers(dp->aux, false);
 		return 0;
+	}
 
 	/* Don't forget modes for eDP */
 	if (!dp->msm_dp_display.is_edp)
 		drm_edid_connector_update(dp->msm_dp_display.connector, NULL);
 
+	if (dp->msm_dp_display.mst_active) {
+		msm_dp_mst_display_set_mgr_state(&dp->msm_dp_display, false);
+		dp->msm_dp_display.mst_active = false;
+	}
+
+	msm_dp_aux_enable_xfers(dp->aux, false);
+
 	/* triggered by irq_hdp with sink_count = 0 */
 	if (dp->link->sink_count == 0 || !dp->msm_dp_display.link_ready)
 		msm_dp_display_host_phy_exit(dp);
@@ -535,11 +542,6 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 						 dp->panel->dpcd,
 						 dp->panel->downstream_ports);
 
-	if (dp->msm_dp_display.mst_active) {
-		msm_dp_mst_display_set_mgr_state(&dp->msm_dp_display, false);
-		dp->msm_dp_display.mst_active = false;
-	}
-
 	/* signal the disconnect event early to ensure proper teardown */
 	msm_dp_display_handle_plugged_change(&dp->msm_dp_display, false);
 
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index e054a00de5a4..3bd81810a6d3 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -609,18 +609,22 @@ static bool msm_dp_mst_aux_in_use(struct msm_dp_mst *mst,
 
 static int msm_dp_mst_dsc_update(struct drm_dp_aux *aux, u8 flag, bool enable)
 {
-	u8 value;
+	u8 old, value;
 	int ret;
 
-	ret = drm_dp_dpcd_read_byte(aux, DP_DSC_ENABLE, &value);
+	ret = drm_dp_dpcd_read_byte(aux, DP_DSC_ENABLE, &old);
 	if (ret)
 		return ret;
 
+	value = old;
 	if (enable)
 		value |= flag;
 	else
 		value &= ~flag;
 
+	if (value == old)
+		return 0;
+
 	return drm_dp_dpcd_write_byte(aux, DP_DSC_ENABLE, value);
 }
 
@@ -663,7 +667,8 @@ static int msm_dp_mst_set_decompression(struct msm_dp_mst *mst,
 		enc->dsc_enabled = true;
 	} else {
 		enc->dsc_enabled = false;
-		if (!msm_dp_mst_aux_in_use(mst, aux, false))
+		/* Keep physical branch decompression on until link teardown. */
+		if (aux != mst->dp_aux && !msm_dp_mst_aux_in_use(mst, aux, false))
 			ret = msm_dp_mst_dsc_update(aux, DP_DECOMPRESSION_EN, false);
 		if (passthrough && !msm_dp_mst_aux_in_use(mst, passthrough, true)) {
 			int passthrough_ret;
@@ -1130,6 +1135,9 @@ int msm_dp_mst_display_set_mgr_state(struct msm_dp *dp_display, bool state)
 	int rc;
 	bool mst_fec;
 
+	if (!state)
+		msm_dp_mst_clear_dsc_state(mst);
+
 	mst_fec = state && drm_dp_sink_supports_fec(mst->panel->fec_capability) &&
 		dp_display->dsc_caps.num_encoders &&
 		msm_dp_wide_bus_available(dp_display);

-- 
2.34.1

