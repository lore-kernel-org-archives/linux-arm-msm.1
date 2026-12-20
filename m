Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773917;
	b=cvcw29zNEYjhc3Q1RYBVNFtBxYJPpnru0Lq9/99UZsIhBQVSjyOpz4A9/dHRgaWDX9vE
	 E4G7Fo5f/EjUzIsjpieec7WjftTW8+Ba8HXjlaeH2DyZK9BpmxTm+EaomCM5NBFXylOtx
	 dOow+UavnP6rHYvVJoCiOEv6qHGneLxqoioA+5MPxNXLm+uXlkcaqgN2eXTFDlTNTm8EI
	 HAl9SXI0GnS8oFnDAyMfLJ1BQONAl1YodYzoBsmEQObcAymxGOzm2C77V7CGiqV6DY226
	 ycRFF1Rmzkg14h5R+Xd6WwVewTvLCY7OxvE9w6U/IMMrTbgfRvYiHJHtnD78q6dt0mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773917;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=;
	b=thLYruSuqoxx98LWgEmhE2SVpYiu2Pv0BiirRhbndvN06vAHzEWQKGhOFN2UFPhuDyMb
	 ieXNG/tMBlZ2Z8CsLBFSmvhEqH7wBPVs6JjM0MJ/Xkn41Ta9ajFfvPX+xLTNl3Cb/DhMS
	 p7NeNWi/E9qc4UYu7d5k3p0T5hA4FExezLQBGtssbmSBrEWO2oQjroIe5tBbNPz5IdZbT
	 rZ3Q7K9pqi6urKkNdQnM6n4DHellb3FE9AFNfaIpT6x9KZzcM1trUNPRP45pfPPwPa4Pt
	 IDy9aCxkkxC5vF6qgf5lSTNJdqioeg45zh7T+5KqX7r3HmxLaXYo0cE/K7CpgwfGKzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n95pmofd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Q/1iFPL0";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF42E606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF42E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n95pmofd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q/1iFPL0
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9opSI983028
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:38:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=; b=n95pmofdIlRovNM0
	1zrTujODJsQPW0Ab7zVY1SvIZp4+u+By9ep8X7Bv8mLh67N7dgAHGyzngfBlBm6a
	ef9eCQjGKZbyo6kOy1187JY0oKBiQeZXd2KCalpwev94enER4fkVBVKqin4cvtaE
	3ncMtUrvjWSTFcMcHU4+5yz0Kd+nfDaqyASmpjcr/TEpyz4D/qkLWhCMNZyYJL9m
	7/zYhu5OXuMGTdPBEvZ0UJCnITK6787P7Yk+tgy6itTqCV9FJVz2/DO8gYvZjtoN
	3vYfZo3w/VvdfkwKL8Yglj69oWkbdNvyuVwkzxuH7LIEOnxf4QsZfSaoThTv2lDc
	4UwQKw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0uk56a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:38:35 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f59742e5d1so8767485ad.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 05:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773915; x=1798378715; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=;
        b=Q/1iFPL021gPxuwKWPl5feMRqYQpeG539Qd6jWOMFr7MEbDV+xau8atwwbpiaWfafy
         rGNDoWzFJ7Yi7WVHrgPvwd1i7HkI69fgbTQHKDBlP7gNwyDO6z9HXm6wv28vf2vVH/1g
         uhnlW3jXKcWyOgzzYliq/qgjm29tKhTI1fw8iL0rsodzb9xsei79EEjEokbEr6GEOziu
         e6qh8j4QMbzhdY6wE+eyT5ew5CvFo20fJqfK/xFfokx5RR3h3rA9PXOgzqtgGT+klAyN
         f2UwW+bCBpWdJaXr2V5YAS5C9SMFh+ZiF4gBeGjDW99c1Zlpkl96EJtShfJt26rzNtuj
         Y8Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773915; x=1798378715;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=;
        b=0ujuRM3lJQrGiIcFBrmly+WtF9f1fG3m+u711vbaySIY4YL3AnSfpb89r9wri+rk1U
         DoPWYfN6sgu+YERxQ0PVrBLmRKG2W2x5jLypgPStuk7t0BWW6rRtNFjJcxVt6AtpbKg2
         rBsHGtfsI6FTW0iM1aNOj1uhVKOFHTAAptSnDzZDs8KHQmIid8KAUpGsthZpdyfzQK/k
         SCofnUZPPQr5uS5EGLqddU4xQb4JFdnzMIv1GGczOclYk44iTkS+0NXgrzN/LP95Atsp
         wFiyHFtlkzY8W89Uafa87/Hsbu7E3ULZ3YpjnnQRTU5r5i5FSi6sVPWye0jy69mT+thK
         aDiQ==
X-Forwarded-Encrypted: i=1; AL+hErFUVK2ng0htOqiJDp+3iKBkokZIDkm0NmP/kqn7dB+TFbEk2GC0g+Zh0bo+l0QB8cI6C2ZUkCBiiLapd3Wu@vger.kernel.org
X-Gm-Message-State: AB4q+uGe+xkl8bUHYDRtDH7kpMfoQUU638AqxjxdqJJBr1KxU6lnHGO/
	jZRfb780SepOwskowaXpi6uXO56e2DwRSPnTxt8W37DQYvTrbyoJxNmzlsHCHRu1kW521MNM4d3
	bVrBsK+Rmaq96vSMEUzddcQneUiRXV/OONF2307r4BgcC/zV6ZgeE9x/tihghZfNFbwIs
X-Gm-Gg: AZFdTZfqCW9mp7Ad3f7YQRq4svo6m7U2uXF7hxM0LaWao8UxeZaeAd3adxAl6k8BZUj
	fJjOXsIA+yPh+9t/l0BVG3BKMKpOZ0z+zEesx3McEPemB1kiMruiu8feoKFGjQ5WACSlXpLGcFX
	I/RE8L2jgRaKVOOqDbTvUeEmAfLHWL5OQ9Q/GCwag5DxIaTj2hWfLlBU6ebd8FRL1aAHXDm5sJn
	lcKEr1d53+qWVuCSj9h4NdaedOJV+jiZPn2XHoc+De4mMjKMiTD/+6p2d5TU5poVRIPOUYUJgt+
	R+RG+UMuKS6euYovWVgn5JfY4PBzcJtjSo4IgkgLSorjI3nqXVlEI6QcW/wXgAL3GZiUlDYgPjY
	azLOp3ggu7DID2QHW4b25V5Oib3fS0nb0YPkm8quO2OwI697N67vZLQ1J60tUrVv99XpGBjhGcx
	ffWyuj6b5CFfNRn0C1wa8S
X-Received: by 2002:a17:90b:4ecd:b0:3bb:7416:20f6 with SMTP id 98e67ed59e1d1-3bb74162eb0mr1236398a91.19.1797773914855;
        Sun, 20 Dec 2026 05:38:34 -0800 (PST)
X-Received: by 2002:a17:90b:4ecd:b0:3bb:7416:20f6 with SMTP id 98e67ed59e1d1-3bb74162eb0mr1236380a91.19.1797773914365;
        Sun, 20 Dec 2026 05:38:34 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:38:34 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:13 +0530
Subject: [PATCH v2 02/15] drm/msm/dp: read the sink FEC capability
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-2-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=1817;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=+rdDPymy6XVa6NZeP6aTym35v+Fy656CwV8rgZnIiYE=;
 b=hnMQhFs9EcNKhcdeU2Ukj/EXIcTmlZeQ5oN5cfQUt2L9YZeFSgWGI3VBUXUQ2Z/pgGZMEc6Me
 qtSvBGib+PfDgo3pImhPGKNNfgHO7RqwwmUruHMph0DMFtskMJhBiz9
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX/+HaXgjMdmEb
 3+IdHoqAbiN5jJN/PFfvi7dNk8QzJEPg8LK2SWNsO0VGhhertCw+hdl4vJQJ6LFzXZG2jsdx9fE
 GGTOdjIFjt7dMC1hwsGCbPdF3Z5WyPKDD6JCoXr1AtEcsfRt4dVNHhtN8JrM7wIkEGzYGkFoDxL
 fTu+YDkGjpbtq0Am1url98tcfCdQMOOvzO/EnG1vMgbYYCs6L98XA2PqYTZTfaftdd2qjRXxhyE
 nj/Td5mT3eGcJ3uDzlGpu9QNbjLU3H7Jl9ZbIXwGKxzrFGdQ1hIjo1rD1AuQuxPKH6NqgiqmjqP
 vKb8CRL+d6/VPxtTa5Abo5T7SyCVjXmclrBvJf90d5WINEpNTXHRDgVYgK0vpRsa1exgekkaL7F
 QXCiiEFihzWhfrc/FjpNvnpn2h32Wjwh3dbJhVR5ngGO0zsZ7EppZkryZ7+hTigfZ2XXbQbBGNZ
 SJ5ZChJPifn/ohkUu/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX6rbeOOu2nVWA
 fL4CVWPysvYaXQRGXVkSmzPdb6O1s7sb++pMFwg9RpJoOj7QmUb/8TDiQE46QAaEMecyfbjtxSh
 xMxPqUJa423D8sfVzWzIcaUox2SDPXc=
X-Proofpoint-ORIG-GUID: K9QxAg3NwwTSaD7kKTmkbYxnjSEBDwrT
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b27da5b cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=Eivfrg3jw7WDYLyS7HMA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: K9QxAg3NwwTSaD7kKTmkbYxnjSEBDwrT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200040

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

