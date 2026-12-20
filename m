Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773923;
	b=Z2vxt7FX/AJKTkVnHNIlg2jZKJWCbDvPcLuaD8PyBATanrC26mTrXYqoR389h8wZLlIw
	 2NB9dEW3ZeNeAlLtMu3RQSO4lvRMs5tnWpCgGqnkxFImdmJp2p5YsS2ot9u9BT3hwwGpX
	 lrUM6pOAU1Jljif1rDSuHwS4YSYW3bCBeWTUE+5nU4lwCQy6bcNnZzZV1TJ3kouGgU2Xr
	 Ligr8+yjp/+QDtd5LYaDpWUBMV74JxZqDMmsyYRn6EiJUicGBCjvTxBhxqvAJG/diTC6x
	 QTibm+uztVStTFCsdSCBrvF/d4YemSCfpmpU5rL3GtR4igefrL2Df9aDtDdmjY7cAzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+jpIaE3UxXEZcr4cEQceE3atPq2DqcXfRc3cD8m5cSc=;
	b=PPU45Of7bIbpED8fO3+82BRPgykjSlhpl9sID0CD+szZoBhoSaxNuKikTbAgFN7nCM58
	 GH5zY//EzIE8hkgytBeJVNX91by6ul7m3vfhChMFuqIeMLEJdfzj/R+/gq88t1mhgToRi
	 1gmW7wm+4lXqTTbXOiKozorew9QTkNYNcp9PdGfLm1kBVAhyEHvdbzKXKTbzeLkz13KEF
	 Va1KFv51XwTwrwZ/LVfmUnitfn/mw81ZkCNhRSwA/6KTilB2B6wSPB4vVJx/pCEvtv0+x
	 B0Nx57guFRy7UbPnyIeLm7zGLJ1IFFstfoXj8uJ3pQITZfdYvD1w8ZrwH0IceEdSyeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LC40DV6c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HZV3yQWv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B5C606A32F
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03B5C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LC40DV6c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HZV3yQWv
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9s7Go4146758
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:38:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+jpIaE3UxXEZcr4cEQceE3atPq2DqcXfRc3cD8m5cSc=; b=LC40DV6cwkrQlHUC
	FOhYTcmsgKE+ajYw9fKFU4ghc2ZhQPIzP/fEnerggYBZMrrc2PYBtGgYUZoyXNN5
	TcwNygY0VbBIrbAYeW0QgI5MZkJ2on2FICgngJKdEIE1lDDgm1gGlQV2su2KJ2K9
	mpTGSWKPUOmqkTR8cze1tenr0vfLCrE75vVsdciSeXnkNI59udxz6PH1QxiZ7b8v
	cA8usDnUXXGD3PaQFWl9MmzDGu0MVBxffFpq8PATkxlgo/ZmhQDLbwGShzam2U4G
	xxXQB8neEO8BVjApSkHE1qN9gwUkBpQFoyq46GEAhEc/YHR04M5YFGBChnitTj9w
	3HrpCA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmeuj8x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:38:41 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so2364119b3a.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 05:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773920; x=1798378720; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+jpIaE3UxXEZcr4cEQceE3atPq2DqcXfRc3cD8m5cSc=;
        b=HZV3yQWvyc6E376bQQPTjh6Pe4eV3QCvmaZ2TmBtN4gP/fdWxSboIF/XPfXLEsarpx
         C+R5u8YfcmadnK32fDAqIM2P8YISecG1pHf6nrT7fUqAm05UYIMkofUGB1b1yjJroIzb
         6SiXRAjPALf1xSwytiy32QMCT4a/XjXKjNufOsBLwBWpvNq0s5P5Fa717Jbe+Af1jKeU
         mLtUcFOwOkKY7LPziR/ZD+J1oyfqlLXJGjQFTrMX1qfnD++ZyhrJce3ZqdYT3UL0alAa
         iQfxSsfhqBX6/k9vWTvH1TrsptYcNTD603EEa0stzBTsdAXNAelxZ4Z/6nSXQKnKZtSF
         /SNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773920; x=1798378720;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+jpIaE3UxXEZcr4cEQceE3atPq2DqcXfRc3cD8m5cSc=;
        b=1JAn9BX1IToLz73IpSAeoEP8wrtVX9GWB9uVtM43KwAeqg2Q5I9Hsx8g1Wj1DYxb+j
         eAKildiJjom+fiZQQl579WhBq2jtvcI/Llxq8+6v9vM2MAWA4F8jePd9MbTrPIcW7ID0
         FprnEy+RnfUNa3Q051HEG44PIRC90wowudhf00LR8o5wFd3UP0bzAs4UXm6o542czY+b
         M2Jk18PzkoDwvvAqtpZdNuxmgjwdT1spzYaNitkpJ4BptgCc0AXIb4PwJ1z2WRqWAZ3T
         imYv+i3Oxj0lt4SVCnU+CX74UNsi5qqHJOOMjYtJH1K6okLX+Oz7iZELv1UlNIuoKpYo
         BIvg==
X-Forwarded-Encrypted: i=1; AL+hErGhd25YMbPb2eNe2/OKKL7X/FgvoPzro3Kf+6pH2bf2H8V7aXayg7n9N5kar9h9NmUePyUW8mBktukHMeBz@vger.kernel.org
X-Gm-Message-State: AB4q+uHlJ75P7i8mhPX1jJoWGYxBXqekZI2WKFGCr3ZvKYmVi/KJ4zKM
	WnUp4KObVyWqUDZoh3f5eeQ/k46pvavJ0n80d1ALUsOpKw8zKkJFpmbxJDWabtK/Vx9A0DRkJp7
	wQ8jXXurfdhCs3UuvB7sUYqUEzQod7H7hBtvglv6gQ37wKCTCutW13sJjMTPd3uqiN8q3
X-Gm-Gg: AZFdTZfLk681tOJzxlcy6rte0495QxpR56chWb4vvxXQlDkR4m3GzylgXtTInT1p+TF
	admL4w5+guraFJ2OwPGAUIcyBPInJWLJnUWZhvxS2/CceYQavcynhkKxZdW2gTuPg9HLuidheip
	ufZ80hEvfkYrfDRua2V9afSqGOWc8zwnzyWDhhdiLOjhWfwLFDL+FC3oQ3uz6UctyGAsLb/Fblk
	Ce9L+y4BHLIb6YgkxFhMxKATmVXwwJ3nOK/B9b9VGvHjL98XX4GKrCgZd5gVJgTuqwy1mM4/Wsc
	g2a24hH+wtdB7nzNMxQCkkgqgJtDnp2tLg197R1JFiLDcaZy6QJksd8vo7mLA7k6N8b8+RkND5g
	zJ5Z3JIP1gJKBC7qsEcXyUShvB9ESx6usRrLJWuCvLRSeFCmGllXt57aa1UqcuHgtABfWp/32dm
	MUOFKfXdELu00dlZAkaF5L
X-Received: by 2002:a17:90b:2d87:b0:3b9:5c7c:d492 with SMTP id 98e67ed59e1d1-3b9b4213069mr3342819a91.49.1797773920433;
        Sun, 20 Dec 2026 05:38:40 -0800 (PST)
X-Received: by 2002:a17:90b:2d87:b0:3b9:5c7c:d492 with SMTP id 98e67ed59e1d1-3b9b4213069mr3342808a91.49.1797773919988;
        Sun, 20 Dec 2026 05:38:39 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:38:39 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:14 +0530
Subject: [PATCH v2 03/15] drm/msm/dp: cache the sink DSC capability block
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-3-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=1909;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=dUhHATHSwS/gb6IDmX+Gk+1+4RlT6cOOp3PdZBG+b8A=;
 b=N/jo0XJE9Y4jh6qfh8XjEyc9riXCp7TuPnzA+VWSkTCN7eGROwD2CXQA0WpA/Hnm+OxBgqxOX
 WgWslPpkDNeBm7jtuDcE+YQ2lp1JvEg2yEniGaVPU6dbyXlXyeurMgy
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: y8jxkK5JhE9DI34wo3e0i-FGgKiyM-yI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX57mjM500SV/1
 pyZ44zqTTnAKc0C3V0Rv/nAp8aL4CF15RPfSAGdRxREidAHICJu6PCZ29J+Qx6RpFhPLm6sRG65
 d/QDIX/TDziaaUHTR0q1a+IgiyO3hXuamaWk7YtDKnaS4T38D2fH9oEXksrZr5aB8Pw4TEEAl6I
 0WTb40+IKVnFLfK52arq9wwZuO8K1HebB4nXabaOOyusX33bWPdkvmPcQX4i0K5HbvXB7xVfP56
 BLCPtEOyMFCNfhPkyjHMxt7rQJyiCnb6ggl9R0uhgmg8O1deDOoywrdrKSq4hvC7LA6maKGWiJx
 MeTfB7mNKRxdO9+1sXQQtyFopCcI9yj1YlqvCyMklLIwPunSH7E19cv3r6crahZUtrS4aQli5G+
 1jQ1GkqJKi+TRiydkgvX8hKrcPsPKSZISTDy9vuw9obnOPZ6FhTQdPgi+zuP6VLVm4C+WeZBQTh
 9SuYwM434o5DLH+vCBw==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b27da61 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=Eivfrg3jw7WDYLyS7HMA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: y8jxkK5JhE9DI34wo3e0i-FGgKiyM-yI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX0URxQnSSw2SP
 TZYGYOkOOf8TC9BX2qpCRPzEzjOi18MdnjCZSvHPIHZXizIAPvo0gFBuRJAVknzcOL667Y+QrcZ
 xnbxBPHL6SfEgQX9Qlr0iGeerqY12uo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

From: Kuogee Hsieh <quic_khsieh@quicinc.com>

DSC mode validation needs the sink's DSC receiver capability block.

Read the sink's DSC capability DPCD and cache the raw block in the DP
panel state so later mode validation can use the standard DSC DPCD
layout directly.

Signed-off-by: Kuogee Hsieh <quic_khsieh@quicinc.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_panel.c | 10 ++++++++++
 drivers/gpu/drm/msm/dp/dp_panel.h |  1 +
 2 files changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index 9205a5a59ee9..bc8f12f8fb09 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -195,6 +195,16 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 
 	link = panel->link;
 	link->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
+	memset(msm_dp_panel->dsc_dpcd, 0, sizeof(msm_dp_panel->dsc_dpcd));
+	if (dpcd[DP_DPCD_REV] >= DP_DPCD_REV_14) {
+		u8 dsc_dpcd[DP_DSC_RECEIVER_CAP_SIZE];
+
+		if (drm_dp_dpcd_read(panel->aux, DP_DSC_SUPPORT, dsc_dpcd,
+				     sizeof(dsc_dpcd)) == sizeof(dsc_dpcd))
+			memcpy(msm_dp_panel->dsc_dpcd, dsc_dpcd, sizeof(dsc_dpcd));
+		else
+			drm_dbg_dp(panel->drm_dev, "Failed to read DSC capabilities\n");
+	}
 	msm_dp_panel->fec_capability = 0;
 	if (dpcd[DP_DPCD_REV] >= DP_DPCD_REV_14) {
 		u8 fec_capability;
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index 365159feb3af..38b08a157565 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -47,6 +47,7 @@ struct msm_dp_panel {
 	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	u8 downstream_ports[DP_MAX_DOWNSTREAM_PORTS];
 	u8 fec_capability;
+	u8 dsc_dpcd[DP_DSC_RECEIVER_CAP_SIZE];
 
 	struct drm_connector *connector;
 	struct msm_dp_display_mode msm_dp_mode;

-- 
2.34.1

