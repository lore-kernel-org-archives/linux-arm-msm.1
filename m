Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693029;
	b=ZAr8WecSWTTcJ241iNylD6n57vm62xaAMBV8h8wQnmG3eXdmUKKCTP4Z4Qz9LJGVvQCF
	 /PLU4lFstNg82czxtb9ZeZ7CASMNyfZcFNtwtJF8wETgLceJ9wZ/ahWcnU80FkYSMlvsq
	 mDUiDV0cHBSfgBHRX67fGsuK5vQD+FNj0ApnjivhibX+1SVPps9MhjhrpEC0vEUaNppgy
	 H4vyfH4KZGtv+1eSbi4EqEV1O08HY0s95LIOD8irtQfcfrHIE3e2DaT64OQ8TR9cMDuoP
	 SILFCJsa1z9hp1Dkr2FT5K7eRuTwwH69+4AhE/BHuvyoT35DQQqJDpSS86HpB2eo1kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693029;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pH5Qw8wgHD7Vg40I1cRFVwFla55nkuraXHCUus+MNCQ=;
	b=botCZm8L3/3kx55rerJ0acl6D18edh15+fD7Fd8/Q2mPuPBiW/KnqDj0x46d3IhJfGnl
	 bo7NE0d3BkPP69GzjbTeRhO0kqjNV1XfN/YFhG7jo1NYqMN2hyLMkw5cRd8KEwN787Fhe
	 3mZdN2vFzH7d3w/P3jFEBut9aRM6dOszyEWFIHzOlToYeE+/pKq9rd0hUOSTrLFOj+Kjz
	 EO+7cql1epdLunZEdfbm+zqImT7lNZUmLgCFXrmVetorDvTNMHaBBWpcPoIsURCKLCY/d
	 SyquPCGXuT1BS8+2q3ZYvpWIdWmTyNj6YOOD86TjPNPjmq4G/FXOdyP7tAJXsn+VlaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lKjNmt9n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ajGpz91x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06CE1606A687
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06CE1606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lKjNmt9n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ajGpz91x
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV25vac2873376
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:57:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pH5Qw8wgHD7Vg40I1cRFVwFla55nkuraXHCUus+MNCQ=; b=lKjNmt9nIBeM5CmO
	cz76Cr/jZBAQ4f+05YBHpbGDx/fKf9OQ8/DMoC4HWy8+m1qOogKOFZ/IquwauACZ
	j/OPxQvlQsy8AkJYFtY7ZWK4sk6aLLBgp10G6GBJk/zYI0W/VmU6hGW2Qooru3TJ
	iryX2znQXsWUN4X4TKzxa/mXXQ0Ovz56Nt4VNrHIxb1qYAC/I/sHRLpk8KFB1Acd
	DAFyxM9oN/5869Fpkx0P/Yyyf0ZEbf2w4hn3yi7973bi3gYxbjySKGSENAt1z1fd
	2V1vhs2+VvWkhe5ExNzddoq1o6jp4dVFTKFow498H0qI7c0LTlPGd0GkJYHnWkQW
	+1Rc0Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu40ayg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:57:08 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbcb19c339so7185334a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 20:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798693028; x=1799297828; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pH5Qw8wgHD7Vg40I1cRFVwFla55nkuraXHCUus+MNCQ=;
        b=ajGpz91xsqHkA8jpr6WrD78rrVx064nsc9poHyLpnVinQ4mKgEpTSKCgVTs3KW4I5E
         Hkpwhm3aSG53cJzJaO/j6hleBdQzxNHLiso0oMqQcxi2SPFU7JRbwm5nyV8f5Q88aKS6
         ChYWROiSnnCqO0T2nQ5DBRwJH/N2e4i7Y576p5q/vPYE8txYcP7yuah7ySF+p+T3f5U8
         ngBHBC/YJJc5/3TRI2g/A52BYsLYBW+KhvDflPTSOicPtELogLQh8K/P1DAaTJ3EO+W8
         WXIXfqWacg7MYXqt3UW2WJT0aD7ntiM/+IKHVxarW70Ggn8ZTdtQ8ed7hddhskLkVgAT
         4ZFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693028; x=1799297828;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pH5Qw8wgHD7Vg40I1cRFVwFla55nkuraXHCUus+MNCQ=;
        b=K4KbhfR8zGowzao6Wv0Xfpceer/rjpzRLoC3aUoh6lmgdcp1BvPBOTvV1mdw0M9cAn
         HEdBevNI3tgezpUhS/bc9MZVjxlApKt4XjxFZFBxt7u2jN6cwpOnQ3emUu5B5kYy2AY9
         dfThJYv+xnqe+EZ+ToB8VmNJPFvBRnlLGch1tE+fUoKOLXldM2voaT3eTiUMFshyM94a
         dpLhNtSc16lvZGx2/NHQ0kVhJ2LZPXYTMZNpsa8OzZU1H+xceM0LvzjoLr2x7rdZm1rR
         JluylWdO+n5aDBLlfG2Hj9tspLsfuon6rcyE+OrjGBAvJm/Y02fkdO9xzXgcL6GQWcnI
         6wVQ==
X-Gm-Message-State: AB4q+uELP93MYWBpA/o21bkT7TlN6bniVfSRIGMw/706OTSeALJPcwR8
	FIwvGV+kPChplfp6bXtkHUj+IEst60HjHDHFfyXykG8gJucCoo4pVufW72iIL2+F8V107reHenA
	UZiXO17SPIBBqDLkVhdS0Cdi7HjsxmDA74GYqHa32rrI6v1YuK9OiMkKkN2lOQIJxS8oh
X-Gm-Gg: AZFdTZdqOcKNJgX6+Ow2cWjT9v0TOqbEXCPFNQT6JjXvXFKeyXn0jTCzGwr1P/LbYZC
	yzYkonvJmzig9nYaK+7Tp3VBFIAs+8Q4dY/88ltRgKPERuuCxJvW7os4cXxHrbsFiJ6PVdQpBvL
	4Cp8PfjFQMBvf+J/MlzAHajV9n4LHS+2p1Ahh3zCm7vydDuJTey8reApFh7iFpiJB8X/480cza/
	7cyabD6HfNLSq63w+NzY+YfNC4GSNSjckLt/Xrtt3dkcaoYl0DYjmMzn9nSozpM1/lbk3unDtX+
	EKGnwBZnVJM7ng3FkmpAH6f80TgXetoukwQRVVLht5oTNeGCPwXHfQGBSr1jZn724Fxul0fUjsT
	RLotJYNg2OWyYn3G2rFJOYJAXQrHoqyGkF+Fqxc2tHcVfvXlTHdPIM8Jg9tLbi2DOPds8BMr+u3
	OrrRc//iBJ
X-Received: by 2002:a17:90b:17c5:b0:3bb:f479:e25e with SMTP id 98e67ed59e1d1-3bbf479e3camr18482125a91.4.1798693027438;
        Wed, 30 Dec 2026 20:57:07 -0800 (PST)
X-Received: by 2002:a17:90b:17c5:b0:3bb:f479:e25e with SMTP id 98e67ed59e1d1-3bbf479e3camr18482110a91.4.1798693026905;
        Wed, 30 Dec 2026 20:57:06 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:57:06 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:26 +0530
Subject: [PATCH 04/10] drm/msm/adreno: Use a separate Gx rail for the
 secondary GPU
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
Message-Id: <20261231-nord-gpu-2-v1-4-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=2934;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=SXtPoAYjug3TpaGfqbZqAbYhalHh3rCgLDga0nvDCdM=;
 b=4mSJ1b/o3zSonW38XcezwxGObsb2lXR/bmik93hv6vAfe+1TLKF1xxeRnJYG2YBxdpUsjTwKa
 jNJakINXiRoAQnSii9BRq6dWMllI6F4MeF3bBKHzhgdgWmEnRW6ktrl
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX9/UdHxuaD/ju
 hTn6dDJoKdOMYRmhYwPrbMPmj+ZZKw8fYzCEY/xJLbJ3ns036nidwGBqyDctwOKVwxU4Mxm1lEZ
 WZxTuCRcdy6DQZ++dNNiNKsg7IqbhlI=
X-Proofpoint-GUID: J1blD5KMWaB1RZIbz8z5g3YyZP2EpcoQ
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b35e0a4 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=LXkXdlcFWqOJCbLdE9YA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX+g9VjIbozUEv
 qdeb2Cak2zbA3tcfY2WtiVqyL3yaka3/MpepP0YRjFBxW0mDqRYj97ewo0n/dh8Yr0A3Reo5iXO
 KAv6jNtYnhxYCWazWThSFhzdXx7tn6r7Zh7s4S30zvsdY2KfnWIwLcWEbTCVpPMLbH8iBHSNcWs
 Hq6ixXaVkF6uQCGJfmfAY5mN0Zm/huOFefX5hiQLy0MjnVMt5BwzYGtqFoqFUI1yoF775FDzrvX
 sgn5fVlcHxaNC0sH1P/czPErwta5hICx2rreLPSsyd6690G8Z0KgqP/Fw8AvCD9QpI+0x9VxnK1
 OD57xBsWhfK9ONva7UvrozkXRb/elujolRrtSdz9tzZcjhqLoX9Fu8cyJARfYvaa+YV7+WkrO0V
 q44o7a9G821iEDGyUPQ0UWdBwQnNHQJGoVzf2PH1x+4AQahf1dyw+bM6uJkHKBokxoWk4daPGCf
 DPF91Iv7cdxCeziWsgQ==
X-Proofpoint-ORIG-GUID: J1blD5KMWaB1RZIbz8z5g3YyZP2EpcoQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310019

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

The GMU votes are always built from the "gfx.lvl" Gx rail in cmd-db. On
a SoC with 2 GPUs, the secondary GPU can have its own Gx rail, so pick
it based on ADRENO_QUIRK_SECONDARY_GPU.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 48f61b62b58a..d62f900d61a1 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1829,7 +1829,7 @@ static int a6xx_gmu_rpmh_arc_votes_init(struct device *dev, u32 *votes,
 #define GMU_BX_MASK	GENMASK(25, 20)
 
 static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
-		unsigned long *freqs, int freqs_count)
+		unsigned long *freqs, int freqs_count, const char *gx_id)
 {
 	const u16 *mx, *gx = NULL, *gbx;
 	size_t count, gx_count = 0, gbx_count = 0;
@@ -1842,14 +1842,14 @@ static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
 	 * Targets with a third memory rail (BX), in addition to GX and MX,
 	 * expect a per-corner BX vote packed into the dependency vote. Detect
 	 * such targets by the presence of the "gbx.lvl" RPMh resource. The BX
-	 * corner is matched against the Gx rail level, so the "gfx.lvl" corners
-	 * are needed as well.
+	 * corner is matched against the Gx rail level, so the Gx corners are
+	 * needed as well.
 	 */
 	gbx = a6xx_gmu_rpmh_read_arc("gbx.lvl", &gbx_count);
 	if (IS_ERR(gbx)) {
 		gbx = NULL;
 	} else {
-		gx = a6xx_gmu_rpmh_read_arc("gfx.lvl", &gx_count);
+		gx = a6xx_gmu_rpmh_read_arc(gx_id, &gx_count);
 		if (IS_ERR(gx))
 			return PTR_ERR(gx);
 	}
@@ -1905,6 +1905,7 @@ static int a6xx_gmu_rpmh_votes_init(struct a6xx_gmu *gmu)
 	const struct a6xx_info *info = adreno_gpu->info->a6xx;
 	struct msm_gpu *gpu = &adreno_gpu->base;
 	size_t gmxc_lvl_count;
+	const char *gx_id;
 	const char *sec_id;
 	const u16 *gmxc;
 	int ret;
@@ -1916,12 +1917,16 @@ static int a6xx_gmu_rpmh_votes_init(struct a6xx_gmu *gmu)
 	/* If GMxC has levels, prefer it as the secondary rail for GX votes */
 	sec_id = IS_ERR_OR_NULL(gmxc) ? "mx.lvl" : "gmxc.lvl";
 
+	gx_id = (adreno_gpu->info->quirks & ADRENO_QUIRK_SECONDARY_GPU) ?
+		"gfx1.lvl" : "gfx.lvl";
+
 	/* Build the GX votes */
 	ret = a6xx_gmu_rpmh_arc_votes_init(&gpu->pdev->dev, gmu->gx_arc_votes,
-		gmu->gpu_freqs, gmu->nr_gpu_freqs, "gfx.lvl", sec_id);
+		gmu->gpu_freqs, gmu->nr_gpu_freqs,
+		gx_id, sec_id);
 
 	ret |= a6xx_gmu_rpmh_dep_votes_init(&gpu->pdev->dev, gmu->dep_arc_votes,
-		gmu->gpu_freqs, gmu->nr_gpu_freqs);
+		gmu->gpu_freqs, gmu->nr_gpu_freqs, gx_id);
 
 	/* Build the CX votes */
 	ret |= a6xx_gmu_rpmh_arc_votes_init(gmu->dev, gmu->cx_arc_votes,

-- 
2.55.0

