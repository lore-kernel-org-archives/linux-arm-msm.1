Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655668;
	b=JeJysmk76NkGNmwqWk5Od+/uNPlQ0qjzjzvWGCxgAatjGnX/jG2yCn01IgBeu7UfYvbY
	 CuUVroOGUeGqLI6lfVlcd5NmgOTdgOA8mghprOdWyPZy/sUGbmzjsJkkGxyuX807fx7OM
	 3bNMxgMce8P/8U2GjuUzyZ0DRqKftetW9YWYNb6cg52Tfb3x9PuVoB99NGO1/JSdvjRhL
	 QUS7gHM/fuwpVFcfnnzabG+gq5YGR6MzWzFxj5NBJBTnXoNLUN40V+S86idIGJlIsXJN8
	 QfntA0sTdI2imij9rBE59aBcfO3ZwYWMeNBlZgTu/kxB3CRfnDiEjgKnm8K+Sifaebg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655668;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jo8nLTwY98DeuPR2Ki7M7n/cG605I/znou2D40Nh058=;
	b=2CxrctPuF+uFw5z0Vvs1ZR1nOytvdayQFFHl7R0fmgGoXz5miG+iHFYn1PloXP9naazj
	 IgN0uH7Dfn6QdoIZGxSXdVqQrL1ZksOPE2EFNgWwj6tRZojmt2CdIEuGikmld5icC33SS
	 RrSjxCt3z9/Bi30oKTu+j6bVKPmUi9gKhNCgl5pe3uvfDteiD4dg7SUHEGV8cD3ceGohu
	 6fD/A++rJjfr3U46qdFqmpdseye/o1AQqZCeEUX8MTtBplyfhYDJtsazOpSa4jNy8cnT3
	 dvkON4VHo3kCJjUp8Lr0GltZsnP8XEghCyezSDZGojO2cve5LgMmLOV5Y8lQllEcTZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XckUN7yn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZTF49+KW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F241606A683
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F241606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XckUN7yn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZTF49+KW
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIQPQZ1901941
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:34:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jo8nLTwY98DeuPR2Ki7M7n/cG605I/znou2D40Nh058=; b=XckUN7ynkiXGF0SP
	ID+YIWt7m0TVu637D01sbubb39m4pNx3DbfYb2J5ey7+3/X1nhr2W3WvFYKEzAiL
	vGfTsj9tpnwjje0QEQ0vBWXPR2nH/9zTiA6o5+D8Eb1nxgZhWP0F9KlqqNNcS+2D
	j6rAeXoL0l2N0TENvj1Jowup7s3RW82qyp1xIx+5FOiHdEWxW+xVuBWPGTce+LTf
	ysrO/ZFFJiGiWFdiIu99NKYuqZ+EitQ2LwjAnBaB/GhF/QgcsQz1srNgsQehC2hc
	kD0zuk56s/SZDPLQK1qMYti+gJcKx+3ADjCvxHAhi/AV1gPfJ2717gcq3bXZcNTX
	dRGpNw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnpbp8s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:34:26 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f71af31576so67508125ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798655666; x=1799260466; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jo8nLTwY98DeuPR2Ki7M7n/cG605I/znou2D40Nh058=;
        b=ZTF49+KWbJU+9EWn+oebc26/xYz/FqaNK/0SvcHxm7ncBnkwnicTyqwLVBdM+rsX/b
         HJSHfp2uw7mcidgRmMAIVPL7XDjYeCv2R5pybcqnR9jVUxb9GgjjNT3mX55l2nzOHuZm
         RJZxnAl/uqMU5Lf/lbRF2cCpMzII4IquxtqRSmC2IfggWdrzv7ThdVmZHM2NB7e5JSqF
         YERKangY0EfTFiegFBwEQLDDIwdPEF6zh6ViPPRCnfDNXmN2F+WlEsHLRHaQbJLm3jiV
         xrQXjWXuElPVAlCrsNZqB6qDO86TV3psqw7H68kYCfeZtjV8slF1E7CWu8nTIvc1gkdh
         jw+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655666; x=1799260466;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jo8nLTwY98DeuPR2Ki7M7n/cG605I/znou2D40Nh058=;
        b=MagJWnR8at0PmhZ+1/E/pux1OrMWWKf3Z7LouziIsfcVEacrzW7CbD4WJSUdHkwale
         HqjO9t7hg1m/F6IisXq5xSYr8ELy5x9svEHnkoWTt4Vm5Oai1V5gKruz7b00hwr6GtgJ
         N3XQqpCxgmBdmspXp88QIuX6QCKO6XFW/JxBZ171HAHOoZOIQvOGq7muJ5Afgx8UDymZ
         yK3YloDuP2Mv13iXOjVLtwedUyXO/gycjB5Fb+tz316Jn6CfG3yuTKXDieos1jgrhSwE
         97nictW7Dc91Co1Eonj4O5IT0GW1iOGQjf8sn81xEHcwoVlAZf5woEwRsJbJ7xx4+2t2
         vTFg==
X-Forwarded-Encrypted: i=1; AL+hErGdLEj2kiVp8IF2dCWtVeqYkZeqAMV8OdSzIebfPBg5JN1kFY77xmaLTHfYhHhiUrWDVT2ewbD1j6aJwRJt@vger.kernel.org
X-Gm-Message-State: AB4q+uGM3aHAA1ijFWF9l/uG1c9irxTUUR4EqEOLQRhlPpxteevON/Fc
	2ZQQXPZ2mT8gNMVy1PjXgGIh/r3NcZnP55CYxoP35cTwcuMrmiw7jn/j3pLKaZCHhoLr1s5lJW3
	Z60FOxMaAA8nbm9H+/9VVVB4f3vMk/ZuTvZTKPtkaWneimQm7/orb2HChxWImn8iIMgR5
X-Gm-Gg: AZFdTZcVU6Tz9ikgT5dtD6PN9McbDJjwRXTP406t8aFB/OFbn20lvvLIXoi/WoIYZL+
	UpKwizTU9ZmkqeMf9mZp5loRgVTcwNITcXVFFfOl3S+3UOPLE914VKUWvhfSDsxiS3bTBYNpzSr
	Jg1r5TaBUBS/Uh4XaU5Eueyoey01TWMsO4j8XUr2ZgQElEljAe95KYhhpXkxqVAS5Uu9vgKwThR
	wQZsq64aNJk2hFK5jn6kxd5WtbeK6PEqZVCDRX4rtpphJtgWLmXQ+cedy8DIRsyw9GH23retDS6
	RnqHSJewxzGeIQ8qXZ9VL6q6cwOA6xavPb3j8kp+bacLXCm7QMayGHUNTY0XYlCBs8p40rlwjBs
	nDWPWGIznTHSNBuHXhc2OLAIUZKiX4QCHoOiwW81ezvLI/mRGERlyDmaTjeKty56OSzPI4rm8XW
	yaa6IrafsiwegCu01FJmP8
X-Received: by 2002:a17:903:26cd:b0:2f8:8b37:5198 with SMTP id d9443c01a7336-2f88b375202mr11196365ad.58.1798655666037;
        Wed, 30 Dec 2026 10:34:26 -0800 (PST)
X-Received: by 2002:a17:903:26cd:b0:2f8:8b37:5198 with SMTP id d9443c01a7336-2f88b375202mr11196175ad.58.1798655665518;
        Wed, 30 Dec 2026 10:34:25 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:34:24 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:44 +0530
Subject: [PATCH v3 08/15] drm/msm/dp: build DSC mode candidates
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
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-8-3fb43c2cd6d8@oss.qualcomm.com>
References: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
In-Reply-To: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=11365;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=R7+AXHDW7UMcyV6D2KZ4KKB2fX8aHuirKkYF8qYXGmw=;
 b=cIAH48o2tB0WxY9MsagiEYI6cB2dgQ/Yxn0gsbIFoxpJRSheV/v2pQD4Xz0Zc8cPN4XmZY6Ux
 m2bAqXyjBN2AfWBkbOXvbG84EeUwuvOesg9KBVfFbXubSCrHnCk9PuQ
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfXwcYZm9L9ZEey
 OASdgg3oT/j416DyALuqjljcYQZmvDPgCNv1/rKAd0sVJaOlBceLA1apHenhtFvjyjFbM9FdhU0
 iKb4pzyfKnFKAwxWXuvNHj60oy7knds=
X-Proofpoint-ORIG-GUID: qspxf1YzcqaF7AFH8ys5RtX2ZJxMTW5z
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b354eb2 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=QOfZdDVtDeTJ12WNd9UA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX1609aXBgqJBT
 SEwWvVmK3ziPkEFLiHuKXZGcvL7t+k8PBINpfJ5Owr0eUhHZGZvVMeHEeDsWAAAWs2zL11ncBI3
 dMfgLy+hl1GSa01i8kUDC9TsLpZzFCWDYhesrQujK5VS09xbZhpBbAoiMBNSRnxODqgrnJbWKKd
 y4BYwPFCVtIS5dQWJtmYb4DZrCrkYgL7Nn+rw3gvdGnMwXNE1gQVI+o39Yw1F+ZTsr03E+aq+M+
 Myj4z1a5CR9djCQJBgfnNRVmChgS52350++cLqDQPc4x4qc4t94m7D6Xt3YeCzuCiSTPV+qZUte
 WTIEnAFDUAIb7lHXd6Ye5/B7S5P9SY0liGYiFduLKXiMwZ35fHjE0SnffRZ3N06zSvKVYgMMVfw
 Nvir93OBX3wdlWH6/KJVkP+fnd6ENolr0d6dm+hLa+eH53/DpX6kDF8o4GVz5whLHTIm9WfyCrs
 sWVzj23ztIzVrOxeLww==
X-Proofpoint-GUID: qspxf1YzcqaF7AFH8ys5RtX2ZJxMTW5z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300071

Mode validation currently determines only whether the uncompressed stream
fits the link. Selecting DSC also requires choosing the source depth, slice
geometry, compressed rate and transport parameters.

Add caller-owned mode builders that separate source-format initialization
from physical-link budgeting. Account for YUV420 and wide-bus clock rules,
prefer an uncompressed mode when it fits, otherwise select a DSC
configuration within the cached source and sink limits, and retain the
existing lower-bpc fallback.

Use a temporary candidate when mode validation needs DSC. Keeping the
candidate caller-owned avoids changing the active panel while an atomic
transaction can still fail.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 206 ++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_display.h |   9 ++
 drivers/gpu/drm/msm/dp/dp_drm.c     |   2 +-
 3 files changed, 216 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 95b00d416733..ed2a4ac16146 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -634,6 +634,20 @@ struct msm_dp_panel *msm_dp_display_get_panel(struct msm_dp *msm_dp_display,
 	return dp_panel;
 }
 
+void msm_dp_display_get_link_info(struct msm_dp *msm_dp_display,
+				  struct msm_dp_link_info *link_info)
+{
+	struct msm_dp_display_private *dp =
+		container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
+	const struct msm_dp_link_info *trained = &dp->link->link_params;
+
+	*link_info = dp->panel->link_info;
+	if (trained->num_lanes && trained->num_lanes < link_info->num_lanes)
+		link_info->num_lanes = trained->num_lanes;
+	if (trained->rate && trained->rate < link_info->rate)
+		link_info->rate = trained->rate;
+}
+
 static void msm_dp_display_deinit_sub_modules(struct msm_dp_display_private *dp)
 {
 	msm_dp_audio_put(dp->audio);
@@ -865,6 +879,194 @@ static int msm_dp_display_disable(struct msm_dp_display_private *dp,
 	return 0;
 }
 
+static u32 msm_dp_display_link_rate_khz(const struct msm_dp_link_info *link)
+{
+	return link->num_lanes * link->rate * 8;
+}
+
+static u32 msm_dp_display_ctrl_pclk(const struct msm_dp_display_private *dp,
+				    const struct msm_dp_display_mode *mode)
+{
+	u32 pclk = mode->drm_mode.clock;
+
+	if (mode->out_fmt_is_yuv_420 || dp->wide_bus_supported)
+		pclk /= 2;
+
+	return pclk;
+}
+
+static u32 msm_dp_display_link_pclk(const struct msm_dp_display_mode *mode)
+{
+	if (mode->out_fmt_is_yuv_420)
+		return mode->drm_mode.clock / 2;
+
+	return mode->drm_mode.clock;
+}
+
+static u32 msm_dp_display_choose_bpp(const struct msm_dp_link_info *link,
+				     u32 bpp, u32 pclk)
+{
+	u64 capacity = msm_dp_display_link_rate_khz(link);
+
+	bpp = min_t(u32, bpp, 30);
+
+	do {
+		if ((u64)pclk * bpp <= capacity)
+			return bpp;
+		bpp -= 6;
+	} while (bpp >= 18);
+
+	return 0;
+}
+
+static bool msm_dp_display_can_use_dsc(struct msm_dp *dp,
+				       const struct msm_dp_display_private *display)
+{
+	return !dp->is_edp && !dp->mst_active && display->wide_bus_supported &&
+	       !msm_dp_display_check_video_test(dp) &&
+	       !drm_dp_is_branch(display->panel->dpcd);
+}
+
+static int msm_dp_display_try_dsc(struct msm_dp *dp,
+				  const struct msm_dp_display_private *display,
+				  const struct msm_dp_link_info *link,
+				  struct msm_dp_display_mode *mode)
+{
+	u32 source_bpp = mode->bpp;
+	int ret;
+
+	for (; mode->bpp >= 24; mode->bpp -= 6) {
+		ret = msm_dp_dsc_prepare(display->panel, &dp->dsc_caps, mode, false);
+		if (!ret && msm_dp_dsc_fits_link(mode, link->rate, link->num_lanes, false))
+			return 0;
+
+		mode->dsc_enabled = false;
+	}
+
+	mode->bpp = source_bpp;
+	return -ENOSPC;
+}
+
+/**
+ * msm_dp_display_init_mode - initialize a mode without link budgeting
+ * @dp: Pointer to DP display structure
+ * @info: Display information
+ * @mode: Requested DRM mode
+ * @max_bpc: Maximum requested component depth, or zero for the sink limit
+ * @dp_mode: Candidate mode owned by the caller
+ *
+ * Returns: Zero on success, or a negative errno for invalid source parameters
+ */
+int msm_dp_display_init_mode(struct msm_dp *dp, const struct drm_display_info *info,
+			     const struct drm_display_mode *mode, unsigned int max_bpc,
+			     struct msm_dp_display_mode *dp_mode)
+{
+	struct msm_dp_display_private *display;
+	unsigned int bpc;
+	u32 pclk;
+
+	if (!dp || !info || !mode || !dp_mode || !mode->clock ||
+	    mode->hdisplay <= 0 || mode->vdisplay <= 0)
+		return -EINVAL;
+
+	display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
+	memset(dp_mode, 0, sizeof(*dp_mode));
+	bpc = min(info->bpc ?: 8, 10U);
+	if (max_bpc)
+		bpc = min(bpc, max_bpc);
+
+	/* The controller accepts 6, 8 or 10 bpc, not intermediate depths. */
+	bpc = bpc >= 10 ? 10 : bpc >= 8 ? 8 : 6;
+	drm_mode_init(&dp_mode->drm_mode, mode);
+	dp_mode->bpp = bpc * 3;
+	dp_mode->h_active_low = !!(mode->flags & DRM_MODE_FLAG_NHSYNC);
+	dp_mode->v_active_low = !!(mode->flags & DRM_MODE_FLAG_NVSYNC);
+	dp_mode->out_fmt_is_yuv_420 = drm_mode_is_420_only(info, mode);
+	if (dp_mode->out_fmt_is_yuv_420 && !display->link->vsc_sdp_supported)
+		return -EOPNOTSUPP;
+
+	pclk = msm_dp_display_ctrl_pclk(display, dp_mode);
+	if (pclk > DP_MAX_PIXEL_CLK_KHZ)
+		return -ERANGE;
+
+	if (msm_dp_display_check_video_test(dp)) {
+		dp_mode->bpp = msm_dp_display_get_test_bpp(dp);
+		if (!dp_mode->bpp)
+			dp_mode->bpp = 24;
+	}
+
+	return 0;
+}
+
+/**
+ * msm_dp_display_build_mode - calculate a candidate without changing live state
+ * @dp: Pointer to DP display structure
+ * @info: Display information
+ * @mode: Requested DRM mode
+ * @max_bpc: Maximum requested component depth, or zero for the sink limit
+ * @dp_mode: Candidate mode owned by the caller
+ *
+ * Returns: Zero on success, or a negative errno if no configuration fits
+ */
+int msm_dp_display_build_mode(struct msm_dp *dp, const struct drm_display_info *info,
+			      const struct drm_display_mode *mode, unsigned int max_bpc,
+			      struct msm_dp_display_mode *dp_mode)
+{
+	struct msm_dp_display_private *display;
+	struct msm_dp_link_info link;
+	u32 pclk;
+	u64 capacity, needed;
+	int ret;
+
+	ret = msm_dp_display_init_mode(dp, info, mode, max_bpc, dp_mode);
+	if (ret)
+		return ret;
+
+	display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
+
+	/*
+	 * dp->link->link_params and panel->dpcd/dsc_dpcd are rewritten by the
+	 * HPD thread (msm_dp_hpd_plug_handle()/msm_dp_hpd_unplug_handle()),
+	 * which isn't serialized against this function by the modeset locks.
+	 * Snapshot them under plugged_lock, the same lock the HPD thread
+	 * holds while updating them, so a concurrent replug can't be observed
+	 * half-applied (e.g. a reset link_params paired with the new sink's
+	 * dpcd, or vice versa).
+	 */
+	scoped_guard(mutex, &display->plugged_lock) {
+		msm_dp_display_get_link_info(dp, &link);
+		if (!link.num_lanes || !link.rate)
+			return -EINVAL;
+
+		pclk = msm_dp_display_link_pclk(dp_mode);
+		capacity = msm_dp_display_link_rate_khz(&link);
+		needed = (u64)pclk * dp_mode->bpp;
+		if (needed <= capacity)
+			return 0;
+
+		if (msm_dp_display_can_use_dsc(dp, display) &&
+		    !msm_dp_display_try_dsc(dp, display, &link, dp_mode))
+			return 0;
+	}
+
+	/*
+	 * The video_test bpp is mandated by the compliance test request, not
+	 * negotiable like the uncompressed lower-bpc fallback below.
+	 */
+	if (!msm_dp_display_check_video_test(dp)) {
+		dp_mode->bpp = msm_dp_display_choose_bpp(&link, dp_mode->bpp, pclk);
+		if (dp_mode->bpp)
+			return 0;
+	}
+
+	drm_dbg_dp(dp->drm_dev,
+		   "mode %s rejected: needs %llu kHz, link carries %llu kHz (%u lanes @ %u)\n",
+		   mode->name, (unsigned long long)needed,
+		   (unsigned long long)capacity,
+		   link.num_lanes, link.rate);
+	return -ENOSPC;
+}
+
 /**
  * msm_dp_display_mode_valid - callback to determine if specified mode is valid
  * @dp: Pointer to dp display structure
@@ -880,6 +1082,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 	struct msm_dp_display_private *msm_dp_display;
 	const struct msm_dp_link_info *trained;
 	struct msm_dp_link_info *link_info;
+	struct msm_dp_display_mode dp_mode;
 	u32 mode_rate_khz = 0, supported_rate_khz = 0, mode_bpp = 0;
 	unsigned int num_lanes, rate;
 	int mode_pclk_khz = mode->clock;
@@ -951,6 +1154,9 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 	supported_rate_khz = num_lanes * rate * 8;
 
 	if (mode_rate_khz > supported_rate_khz) {
+		if (!msm_dp_display_build_mode(dp, info, mode, 0, &dp_mode))
+			return MODE_OK;
+
 		drm_dbg_dp(dp->drm_dev,
 			   "mode %s rejected: needs %u kHz, link carries %u kHz (%u lanes @ %u)\n",
 			   mode->name, mode_rate_khz, supported_rate_khz,
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index 8a7c60b3d8c6..89a52b3f0897 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -32,6 +32,13 @@ struct msm_dp {
 	struct msm_dp_dsc_caps dsc_caps;
 };
 
+int msm_dp_display_init_mode(struct msm_dp *dp, const struct drm_display_info *info,
+			     const struct drm_display_mode *mode, unsigned int max_bpc,
+			     struct msm_dp_display_mode *dp_mode);
+int msm_dp_display_build_mode(struct msm_dp *dp, const struct drm_display_info *info,
+			      const struct drm_display_mode *mode, unsigned int max_bpc,
+			      struct msm_dp_display_mode *dp_mode);
+
 int msm_dp_display_get_modes(struct msm_dp *msm_dp_display);
 bool msm_dp_display_check_video_test(struct msm_dp *msm_dp_display);
 int msm_dp_display_get_test_bpp(struct msm_dp *msm_dp_display);
@@ -63,6 +70,8 @@ int msm_dp_display_set_mode_helper(struct msm_dp *msm_dp_display,
 				   u32 bpp);
 int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display);
 void msm_dp_display_unprepare(struct msm_dp *dp);
+void msm_dp_display_get_link_info(struct msm_dp *msm_dp_display,
+				  struct msm_dp_link_info *link_info);
 
 int msm_dp_get_dt_stream_cnt(struct msm_dp *msm_dp_display);
 int msm_dp_mst_register(struct msm_dp *msm_dp_display, unsigned int max_streams);
diff --git a/drivers/gpu/drm/msm/dp/dp_drm.c b/drivers/gpu/drm/msm/dp/dp_drm.c
index 030a210a3393..65bc1b5cd5bc 100644
--- a/drivers/gpu/drm/msm/dp/dp_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_drm.c
@@ -106,7 +106,7 @@ void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders, u16 max_input_width
 static const struct drm_bridge_funcs msm_dp_bridge_ops = {
 	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
 	.atomic_destroy_state   = drm_atomic_helper_bridge_destroy_state,
-	.atomic_create_state           = drm_atomic_helper_bridge_create_state,
+	.atomic_create_state    = drm_atomic_helper_bridge_create_state,
 	.atomic_pre_enable      = msm_dp_bridge_atomic_pre_enable,
 	.atomic_enable          = msm_dp_bridge_atomic_enable,
 	.atomic_disable         = msm_dp_bridge_atomic_disable,

-- 
2.34.1

