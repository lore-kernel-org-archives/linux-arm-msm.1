Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559385;
	b=RI4IIn8H+g+VqWEgDjyFjNZHOMafg+3qzc99Q1INB49rPqAtsXZEBYn2ETS3VBfXkoo6
	 x45fFtCkw/d7kFEYenbaHCu933XQ9wu/h9aVwHL7aRTY0Usy/P7Lbb0Oc7enpQsVSHdpe
	 OqWoOZO2RkLiIETkhfGu9hx1w/bsgmTvS4f2u5Eamr5MLzF7QYVC4JggvIF+NlsrGlpki
	 bFhB8R6SR05zy8Fu1eOnMPANqCH/fzahEVOMGAWDbmDP8MZEBwSlHEeejCbx8wuqOAsFn
	 Y8hrPdL1bMWZbc5wSs5ocXr4mIipJJNpHehMrL3Vhz4lLd/X/dWzHUczLM1/uwr8f/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559385;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1WeX9f31GV/bz+l55/rugx2/+hZaInQpE1FVreg0Da0=;
	b=2PCZa0CiwbrdGdovsX+lPjnGGxu35bxWK4LfbTcWh1RJ3tZ7TTcllnK43dSvrQH5hWcM
	 HaebiWgOvQgnP5Sih/lFVqtlslPZA2FNBQL+3duYoMMqIeGwBZ6WAkWwYgrcziSg7LPXj
	 05fqGojYk4K8vUuy6Oajvx0q+P2eanl60r2GblArX9LnNaLght2tGXDs/tVY6R/zHtqqy
	 6V+XYAlgTtzBuO9W7f3TfFKJmLMjeCWJSBlONiNDfpbSVUKYTCkjumAoE2ihdlpMylubT
	 Nko6pj3DH4zBuGJ/bNKqWtp3v+mIdsv3HNkJ5beUce/5QDDmQ7X5yajca6K2FlIvf+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WsIwkrfQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjI+5rGA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA61606A335
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA61606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WsIwkrfQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjI+5rGA
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFV5gx3194627
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:49:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1WeX9f31GV/bz+l55/rugx2/+hZaInQpE1FVreg0Da0=; b=WsIwkrfQS4BHWTcu
	4pCIhq5aKOOaROIMIoFErZHrdl9pIuckX6KdHD1Y+XZGL/96WC+yrB5kLfOml3I6
	St4INrYFASinx0adaxf1Anph1/an9qyMFaM7TGesgLq3+mX+0c2FeMS9X5tG9Khv
	evu6v+uZeWRQwuY3y8pmZhUkLlaZA4dsZtk/v71oRbfHuWMZUEKUL7muT3cUvV1z
	IhJAx43uQ6LCWB66+zvLm8x6NhGNswo/Je3XrsDnupesI0Y+D81d/WaivTuJayLZ
	lkpjBcWDwYNvaeuLf2UmBH3OceGOJMmDMzRwdPysOGqc1MhqaeA9HJ3KekxpRDQH
	1e5Ryg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw3sbc0b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:49:44 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so6874840a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798559384; x=1799164184; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1WeX9f31GV/bz+l55/rugx2/+hZaInQpE1FVreg0Da0=;
        b=cjI+5rGA9XDO/iZ1Q6Pp53Gsz7npqOLYdqOEXLehUYn4fi2NlF9q1JquFYBjQEoQOt
         kkMBGKuUCC6Keo6mJIZFJVteyIYlAlRk1VjtNioRA2lTgoBxT0Hgl0oYrGNowaSMJZ6A
         qbN7WGtBRg0QfnivRmIL5W3LNduZyLeGUV3m3aohFrD4cbfAn0dynpIlzAbRpUHO6qo8
         j4Bjt0d9vjypoJnlRGRw0x6+CdHEPYky1I/BUeHRPB8M6KMtwGP7JjizBCzKerUebNFZ
         oxt4isZXGcuB//+514k2A/y5v2socC5HConrrZES6zhVs74Zaw0leDQGmfCr36wVAPTE
         1SPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559384; x=1799164184;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1WeX9f31GV/bz+l55/rugx2/+hZaInQpE1FVreg0Da0=;
        b=DHlbvEhPbXQwZ6XcfrscANU5tgsuleNT+8iyDHa91Yh9n2jqo/chUzwbkOUUdy9QA/
         LV8Y8xQfw5+SLH+X5VyjYUw/V2Rvhhg8JHLXj6xtq17lyV/8GbXfaamZz2Ff5G7+kuZ4
         lsXBXG9GcY1+aYnrYHHmImDGRncAnH6FHMlef8gK7JQm7KccPtmAA/WY5yqhr8qIdSlt
         MyTNIM6gcFUmjGVeh8Ne5DdcUx1bpDQYBp+VyVy7oKnEceNQ5y1ylVT1jWWQmHi/lSMV
         w0konUulDpbnuYNCh+791XECgudOAPkG201oXZTKgqXSeG5ygsBHsQU3c7x86SZOeFqT
         bsdA==
X-Gm-Message-State: AB4q+uH+07EHP9m1oHnarxOWraOlZXK1UE8Y5Yvrzs0lOVi8lEQPPVDx
	9yoJCiW2VTvl/QqcH6Oo6mrWH3gRbhpcnhS6oRGPQU9JgmZqac7jouiKH4M7eRJLHO+pzVA8Do1
	VL8K0x8eA2KUdJpS4951cx5zH4XdpPwpOj4+5/Wi0e+bibb2IC213sLgNxy/qP42pTWRPwUmG4x
	iV
X-Gm-Gg: AZFdTZePTk8iUm7j6JQ8tczzWuglCLMTcUIe3NnUQyMfATyUaRkfPHsf/AxbrMPwNtB
	ctiNuYZdfD00x/oAw7dMw4rRPiT02gapJpu856gbQ+y+vL8jbkIW9n+aHa5KE+NHR9RmfGr9nA/
	jY1Cf0MJAMPG3OeUdu5A/hYT109K/Iwr3zREFqNVOwhQp334N26rN0Pji76Vb/6YLCpvkF7BKOb
	Ar9YVcMaKNWlfJeWBl/5H25W7iJOgofKxeuYgvGtW1MW2Mm9QGTgp3W3+58Wu19onvZ4xV0bXJj
	EbVRdQOhJR+5blQDfxBM8GDFpQNlJHwwRzj/TINWsiGBgvmMD2Ikrm3kn3oW2nC9sJxudZCUQVg
	LY8W0m0pZj8DOtmruqZWJ558PrMW73Qn457kTFahykmD2myneESlSTmimqsfwZMrNn10kcubBXb
	xsegTPfNa8gA==
X-Received: by 2002:a17:90b:3a43:b0:3bb:9f9d:e6af with SMTP id 98e67ed59e1d1-3bbbb4515f5mr18324788a91.19.1798559383612;
        Tue, 29 Dec 2026 07:49:43 -0800 (PST)
X-Received: by 2002:a17:90b:3a43:b0:3bb:9f9d:e6af with SMTP id 98e67ed59e1d1-3bbbb4515f5mr18324745a91.19.1798559382950;
        Tue, 29 Dec 2026 07:49:42 -0800 (PST)
Received: from hu-mahap-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm49368658a91.17.2026.12.29.07.49.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:49:42 -0800 (PST)
From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 21:19:20 +0530
Subject: [PATCH v5 1/6] drm/msm/dpu: split modes a single layer mixer
 cannot clock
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
Message-Id: <20261229-lm_fixes_final-v5-1-a8f2cdba78cd@oss.qualcomm.com>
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
        Mahadevan P <mahadevan.p@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798559372; l=2919;
 i=mahadevan.p@oss.qualcomm.com; s=20250923; h=from:subject:message-id;
 bh=P7ZYoaj0DVO5ZxaiLf2ms8L59ZeFLeuGnsYMoM9kdUc=;
 b=+eRu396lbsmOUOgX28RHF4uVyX6lOaJYy3pgz1mzSsuzhkXy9JlDC9htyHHsuTquIyfLdmMNg
 7Kemdq9cyqqCrv2jhRJF83nfNOin5csmIASK1A8H83ZHV7viAF+ICde
X-Developer-Key: i=mahadevan.p@oss.qualcomm.com; a=ed25519;
 pk=wed9wuAek0VbCYfkANx7ujIG4VY0XfCYrffFKPN2p0Y=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfXy7ao6tgiLXpQ
 nGJRvOrdxOzka/qBVpjcGCNRXsqTGXXzQvWUrcNfE8rmLsaIG8ygrEVjnRkX9cmxMvbVppP2miJ
 ovPCFTDwhBQh7p7dqxW1AdsuKOVefhI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX43TVhB7RSnyB
 mykXLWo10SuoOpsRW2N8qUwloNzMr0VilW77uCVM4pQpbkIzgy2qjgWB8xClJVRR4TuFlxP2z2w
 khH0SBJRBxPExlOBSzT4HJOeijQw2wvNcFT7Br/ghvaqbWawocaR6RsAlwz1VvdcB43P0gbpXGE
 gLbXqIMXMzQVYqRYOjSg5TXMgmAFddtNcbLSyCRMxL/60s84apuJv4bNx6QQsiGW5+2feti1XzZ
 lmcLi/3UOcqN2KjpC+avGMpOY8nvm+SORBK2bscq7o9+i8j81qKQ14QjIHO0JAv8QG0tfJinWQ6
 JcAuitNZFw+xj/9AT7XGXlMdX/TpFSQvxPYgRjo8qUuJgpXNn4UYSB02PZfDyEX6Psqv/O2wdLJ
 wEe5vbqgAfClD0NRCFfhTjJ9u3yCrKWvFmDTcdunGLTYpL8JrC6yOxdocVll/LUKbTzEvAxkv+D
 I1NvcIwla4aMWT3e3nA==
X-Authority-Analysis: v=2.4 cv=NLVAaE6g c=1 sm=1 tr=0 ts=6b33d698 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=hBLlU2GVctrw3cDPktIA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: STC7-qh4wYgm1XC9kHje7NcCp4lPR6LU
X-Proofpoint-ORIG-GUID: STC7-qh4wYgm1XC9kHje7NcCp4lPR6LU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290062

The layer mixer count is picked purely from the mode width, via the
MAX_HDISPLAY_SPLIT threshold. Width is only half of what constrains a
mixer: it also processes one pixel per core clock cycle, so a mode narrow
enough to stay under the width threshold can still demand a higher pixel
rate than one mixer sustains. A 1080 wide panel at a few hundred Hz is
enough to get there.

Such a mode is currently given a single mixer and then has to be clocked
past the maximum core clock rate, which that mixer cannot do.

Factor the decision out into dpu_crtc_num_lm_for_mode() and have it ask
for a second mixer when the adjusted mode clock does not fit the maximum
core clock rate, in addition to the existing width test. Modes that
already fit within one mixer are unaffected, so the only decisions that
change are the ones that could not be driven as they were.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index b6ef9746c2fb..241e0e5f1043 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -1387,6 +1387,25 @@ static int dpu_crtc_reassign_planes(struct drm_crtc *crtc, struct drm_crtc_state
 #define MAX_CHANNELS_PER_CRTC PIPES_PER_PLANE
 #define MAX_HDISPLAY_SPLIT 1080
 
+static u32 dpu_crtc_num_lm_for_mode(struct dpu_kms *dpu_kms,
+				    const struct drm_display_mode *mode)
+{
+	u64 mode_clk;
+
+	if (!dpu_kms->catalog->caps->has_3d_merge)
+		return 1;
+
+	if (mode->hdisplay > MAX_HDISPLAY_SPLIT)
+		return 2;
+
+	mode_clk = dpu_core_perf_adjusted_mode_clk(mode->clock,
+						   dpu_kms->perf.perf_cfg);
+	if (mode_clk * 1000 > dpu_kms->perf.max_core_clk_rate)
+		return 2;
+
+	return 1;
+}
+
 static struct msm_display_topology dpu_crtc_get_topology(
 		struct drm_crtc *crtc,
 		struct dpu_kms *dpu_kms,
@@ -1420,8 +1439,8 @@ static struct msm_display_topology dpu_crtc_get_topology(
 	 * enabled. This is because in cases where CWB is enabled, num_intf will
 	 * count both the WB and real-time phys encoders.
 	 *
-	 * For non-DSC CWB usecases, have the num_lm be decided by the
-	 * (mode->hdisplay > MAX_HDISPLAY_SPLIT) check.
+	 * For non-DSC CWB usecases, have the num_lm be decided by
+	 * dpu_crtc_num_lm_for_mode().
 	 */
 
 	if (topology.num_intf == 2 && !topology.cwb_enabled)
@@ -1430,7 +1449,7 @@ static struct msm_display_topology dpu_crtc_get_topology(
 		topology.num_lm = 2;
 	else if (dpu_kms->catalog->caps->has_3d_merge &&
 		 topology.num_dsc == 0)
-		topology.num_lm = (mode->hdisplay > MAX_HDISPLAY_SPLIT) ? 2 : 1;
+		topology.num_lm = dpu_crtc_num_lm_for_mode(dpu_kms, mode);
 	else
 		topology.num_lm = 1;
 

-- 
2.34.1

