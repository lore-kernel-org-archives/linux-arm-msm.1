Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655640;
	b=S0zLElxNmgzsaIKPWcIjq03LFz5Xb3Ov2AFJ/OwUgU3+VJkA+xuTYnohwImgIURASuqT
	 iQbyq0Yf6AzkAYrlx6xwNYspp79LzIKIHAh+2W8s0qk3+GRnU4EdkQTGrxIohmv9R06Ez
	 zqxArH/IujwkMglE/fIsk65WyJ7on4PVRI+SBRJVlPd2+sCxa8cwnD6NMrynzA326lqZW
	 RWO0pbFX1ORuO2Kc+YDdpE84SAbN9J34Bs2TgbP8CQ6tTWG1bDG5PazvkSuz8aXqagyVO
	 NNVxq1hzAbkfUW9iYkw9jbuoQb0gxc8FnN5vxiq5dgMUKayOko/8T2qK4sSnp3rAaNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655640;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=;
	b=eS9k7Yx9T+Wej/TkjP+/bhPB5G0cBvkl7/kLMyn++F73kY7c4E1ZwuEUBjCG6kYeU2EK
	 I7veH8XkByqVKs63XsDevsFuziWdUzV5IiBNqKDl9/SnVNTE7UkgTCpgWAsnwrpX0IB3J
	 cfHNlO0lH8+OBkmTkonlAs1WWmGXCnnR6Emlmwf11zAyOn3XYp37Hmkuh0BPxskwgpPhg
	 6qwp7Ylb77xPs9VPOlZnKhPjlC3XQYgjpySfGcGUFi20Tx+OZiFVRlNNbQOUcH0p/TwOr
	 qwrP+kjTpPJvYLLZYZwuXPSHO6BNx7bP9OGnsN9ahBxD0OcFE1UXozJ5Cti9+hDFUnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cg1/9W2t";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OKhMxznG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A07C606A683
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A07C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cg1/9W2t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OKhMxznG
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIQ3hX2759900
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:33:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=; b=cg1/9W2tOJHxzCbh
	T3UZb+vUaw8PhmqZJq5bESfkKQ0ogQPFt64c+a/ph37ia5vQZmXRpa3s51TNeNdv
	6LpaU0/zeRx+H70BvfO3FKehfOb7QJ8S6CVXpJ+HyzU1maNXwWIZlLTU7ZxpRVvR
	BD7pjWMldeT9GbZf5HdYvNeFkFMkBPDRb3BU6j1bcdT3NluvSPh/pigYrlKH7FHu
	+Bma2nIAbxHW+tbvIgKxF0+5aFRWtZbcxZC/B5sil0uOTAcegfCZDSd9my3e5+6s
	SQv7oK/jaA4NyPgfa04nVebgRc3RU2GSt+IH8ekqWLPQN8CdMCGDnszvC0haWJca
	l5CCow==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn8bq0a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:33:58 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7316bfdd6so72806005ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798655638; x=1799260438; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=;
        b=OKhMxznGWOiE7vXim8lQ54kLNsxyz0SjBUAKWa/9MFgC33/EO6RfTm4hkIaoVcfC2t
         dOhpPoIz/g/0IdtkZo8c9gchRT7kcuTVKXmE6RDWoze8Spm87WINyb7XSorb4sa7dWU1
         jCCKoqHwetLHmVByskTvISfDdSotdyThywbgGze4wLHQtdjpIFeEH5TfGX25oiiW6h6X
         WNrMbiM1j6fHUTK6Q6lu2jLpZpd4OtEPRPfXeiKJFoB+r2gWfkn2N0sL1oKw6x/OCwEm
         YDJzeKMR/UqTIsghU5Oe6pkLus3g8FEnaKL71tfI6de75ldx/4yw4AoLs5TP87GnrfBs
         VBPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655638; x=1799260438;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=;
        b=tmSD2WN7pvhvf4LvTj0edYvxNYWt1qI+7+vIKHHBoxMs8SgnpquiRjiUS+xDQj7+6y
         5d/HNP1oyuxI5Aw1ZUMdEEXu4ealmkNRNywYmfJs0sLV3qJWxIy+UGRX5L6KuzemamoZ
         FzVYc440Au9kcRS65oGsmxlt/KZX+Bo9UClELjYOpej3yrn0nf+1p5aAB9AA8RVKEaFK
         EM8xckYS2o96D1jmMhR1O1qTzJkHvAizd3cv4xFhiNCRnI0y8OWrsi+7DyoWwyDJ8j9Q
         9bvyJm8n/Asr3UR0YSgBh3dt2rdl2V3w1TIT0r0JkDr4YUSjdIm+V3MhAu/1nh7irhRh
         bQFw==
X-Forwarded-Encrypted: i=1; AL+hErHJr7cdDJEUCVWIUTt4SLv0RT/jqI8rwMPJuqObzabbHOaJ0Uu1g13aywuQamG4Fi00Faz3yv6lemzj9mYg@vger.kernel.org
X-Gm-Message-State: AB4q+uFGAQXQS5ItIMBBNSGxH6tjeJ3iEDJzdC+leaeyE2HQ2eHIikut
	8rzYOyC9hBwx1MPwcwFtV4g1NRdFmtnpSv65BMVb3FJsFVcCSpi6iJ0bkt6R/z5ME9LDyWIG3un
	sK67AeZX7JZQC6t4fghzUGSrcDHIWlsfRtTWpl9M1fTjNs2JhOD7O8ZuYVELthVcPC0L9
X-Gm-Gg: AZFdTZdhHsK4f4Z9O5YTudXFSct3uVALq9jZrurLxD3O0jOPhUCmBMWimCPJ5KlAEay
	Ol+WgLecaojhMx+VhL3OEJPV/eqideLqG80jcxgEiSz2K4TtsuENo8j8Ps0niui3xivvSJUs7id
	XaFLO5bmB/HdOF0XxOqclIqi6+EgrIvdPuMikqwKycvtLgcL4ILclX1IhAjIIBf5O0nSG3F1BHP
	N90lEGuQHTtG3PhGscCvhkGQWntrVkVpxJ3luz6H2wHkjiNDC9YFbbFqeq1Y/uNJhok9EDBFmRq
	RMKB96ohFsR9FveGaLz3EYtKgW4ztnVepiDdnOefQQe2aixTA7EYCs7TWU0SL24veXfiUGzIcNi
	bP5hVe+viMP2oC/Aa1s/BUMe1mDEcvRRU4A/yduxHl4k/2UGD0Lv/i2pd9kVp7zH34dky6SXpMt
	2NDkgEbOXwNSYW5abGZKrY
X-Received: by 2002:a17:903:ac7:b0:2f5:7bd4:c728 with SMTP id d9443c01a7336-2f772387711mr205812065ad.61.1798655637862;
        Wed, 30 Dec 2026 10:33:57 -0800 (PST)
X-Received: by 2002:a17:903:ac7:b0:2f5:7bd4:c728 with SMTP id d9443c01a7336-2f772387711mr205811965ad.61.1798655637410;
        Wed, 30 Dec 2026 10:33:57 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.33.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:33:57 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:38 +0530
Subject: [PATCH v3 02/15] drm/msm/dp: read the sink FEC capability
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
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-2-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=1817;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=+rdDPymy6XVa6NZeP6aTym35v+Fy656CwV8rgZnIiYE=;
 b=1PNMUp/4ROfB6lLYOexA9fb8/UsYW+k2W20DnpMkajqaQwxKuuWQXLAKhG8yKMNsZ4xopFfye
 TSvL1LmssczCTX7Yzy7wRk3DU/3GmiP4QY30Ctk7dzn0+wrrY1FCmla
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX8n6ASDfJ5WDn
 FVZEHkki6Hi1yfLZLV/4aaMqfD1h6NvIySG9VTIcrTpXarVfiwir935Iucex5kFJ1r2bFR3HJSA
 W4oKYDLivrWHoJ4tuVVao3w0vsahFxrPXMYPDhxRqsrRleYgX5+guSJt83zgM3LBAeCLt2fYWh8
 jcke1RB+HBFhnVG23EqtybA7NnD3i4Wz4wQUlyL8SZupZYALJPgc1VhvmYO9h9mxWgoMWGtzq8L
 sk5zAHsOMfpSnYNcXf5YCCrdA6U8/9TMjI+ckwthAyPOLb1gvPZlQrdFgp9ovZMKeDjujdkMC66
 i8Ng4X8bWViUyEtXlT89YYnN0uNlFutml1AxVFxp/aYsJZIxEN0OHXWKxAijC8dCZ5ANt/Etiwl
 kL9rZfbSCiMik7NeUSsINYoJJ7GFIyLQwDe3bMVZt34ZbuHJlsbaQ5MwtGajERwn/mYhhiQk/6N
 8bpe7T6aKhd7SYc56Ng==
X-Proofpoint-ORIG-GUID: 1b9VlZAX-AdFwjtrsbruVSq8OU5eV7CP
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b354e96 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=Eivfrg3jw7WDYLyS7HMA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: 1b9VlZAX-AdFwjtrsbruVSq8OU5eV7CP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX4gDQyIZGYGTE
 ly+/rL67coGuKUUfYyRij6xWtDdaLpRLSFh22vGnQpuQ4h+dlqO2pY4ZUY6IfVU3AaFIMRFhDH1
 IhX6Eq2zZ1phXAgfR5lAhOk+qQ9RdHM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300071

From: Kuogee Hsieh <quic_khsieh@quicinc.com>

FEC is pre-requirement of DSC. Therefore FEC has to be enabled
before DSC enabled.

Read the sink's FEC capability DPCD and cache it in the DP panel
state so later DSC/FEC sequencing can check whether the sink supports
FEC.

Signed-off-by: Kuogee Hsieh <quic_khsieh@quicinc.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_panel.c | 10 ++++++++++
 drivers/gpu/drm/msm/dp/dp_panel.h |  1 +
 2 files changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index 260deb56a3ea..9205a5a59ee9 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -195,6 +195,16 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 
 	link = panel->link;
 	link->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
+	msm_dp_panel->fec_capability = 0;
+	if (dpcd[DP_DPCD_REV] >= DP_DPCD_REV_14) {
+		u8 fec_capability;
+
+		if (!drm_dp_dpcd_read_byte(panel->aux, DP_FEC_CAPABILITY,
+					   &fec_capability))
+			msm_dp_panel->fec_capability = fec_capability;
+		else
+			drm_dbg_dp(panel->drm_dev, "Failed to read FEC capability\n");
+	}
 	link_info = &link->link_caps;
 	memset(link_info, 0, sizeof(*link_info));
 	link_info->revision = dpcd[DP_DPCD_REV];
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index 7cb9eaeb34c7..365159feb3af 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -46,6 +46,7 @@ struct msm_dp_panel {
 	/* dpcd raw data */
 	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	u8 downstream_ports[DP_MAX_DOWNSTREAM_PORTS];
+	u8 fec_capability;
 
 	struct drm_connector *connector;
 	struct msm_dp_display_mode msm_dp_mode;

-- 
2.34.1

