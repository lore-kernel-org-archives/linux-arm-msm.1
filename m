Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122571;
	b=F/mTXu5kIltUwWJfpvDNF1O4qZYO+UsOEx1QvL4Jv2XERKltx+GRk0b82TE3q0+8Q0Xd
	 Hii5Z7WIYFZZlAkDloRXpJgP9QHZ1F9kF06hOzunPtKB2zWMQHoX5byV+lPiPO4y1FvaX
	 D/Jh1kLChbYYcvJqxO6cVk0FALD/pW43pb8rFFg9/IVQCYJ7UNExOrSWOPOGdFhTJciPO
	 G09JY69+SM5moLVIvSwUJfYgOtp/RqAB65CPj1vjQgOD40oAvNkfTIyKkvYGEnCx/QKDx
	 3twlMPHBVKl6OOxkqb0/du4nf4LVWU+yiltwNb5OD3J16fZAqNAesvkDQ/mAYXcGd3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=s+NpQp6Zwt6+nRCP5Z4Qhsmo2FtkDI9aVzn1W/epu1A=;
	b=21rkHMPrDL5AOSo61/xZW8Nwr7FjwPyDw9sl4Xzorj2HIsl97PqVO4X4ENRNuol4opK6
	 +OjOxQPyRyvUBw85v5cETsJ/oVG2stuwkaOedfI6+We/OTGhqM8ZX7l/YQNOWKgb3V0R6
	 0N9oELXU0UYNDLTLpdAB8AlHwca+KYprgnYvNdUg254NHncjn8P9NsRGRcuvQdTl/jkqr
	 qFWDTy/IhozKjG+lHJ2v3MyVUYYNHMVzc1iybQkIvgyoUi/yRF0WgHJsNQ5Z3ODC5U3GY
	 oYbQpdN1hxG3xKjdcOQzf8sSD69YzggsQBcoo6AgU16KVPJGauWBmo+vallmiapEJBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="pbPKZAr/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahtPX0++;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18D3606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C18D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pbPKZAr/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahtPX0++
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3Jo41811299
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:29:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=s+NpQp6Zwt6+nRCP5Z4Qhsmo2FtkDI9aVzn1W/epu1A=; b=pb
	PKZAr/zuu518cIN37JeiPB75i6LYuIjJCWFZvqI3ikfL/qfccZUCPp1DyT5lVz6J
	/B62azZjKzgN92yBBLpP7LJxdLHKpcIvUim1LE6OYChb+CxZARRtbqzbHInlkikv
	4IC9JlDPhNXTpSoRt6tY0/wAx57aZ52k+WiwxRD77Tq5S/TgX2tJSwWFVK9MQTPw
	sROQRA2DqVpBMjT826NR6pTTfBMj7nQHiym34HcJsOEpUE6kn6UoJN/4yvONrXVo
	sP4BQLL3n26MhygZ/Ojox07oDM5sVHyTZ4o0PK1bVfAldETWgtzt9Wge6I5i06il
	pBD2XyQbmI7mL4Q9vRiA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js2788gfx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:29:29 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b8f5e7437bso12038317b3.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 06:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798122569; x=1798727369; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=s+NpQp6Zwt6+nRCP5Z4Qhsmo2FtkDI9aVzn1W/epu1A=;
        b=ahtPX0++RhmO/aibbk99NHj1QBO+7MTfdf5Gg+q3hs8SAl85PSPtyc9nS+y1NorQzr
         M0ouUW/ZQAQCvCRlQaOsFv2uZRGCwVtxxDWbxQg4wVn26ncVFdGBOuaqIA8uzprp/574
         jDlsoH8Lzg7mabMRywDL4cifNgESFEWNibGmfgeF7eNM9BBTXJZ8zZFrxSOLGkb6CZWT
         9KbZgIrItTFE2KJsnxympg11fNIGaOJ2dSTO4DJJ3+udNt8dyj6rNsb+aJ8k8evrebyu
         TiZUXEMgfYoUt6iZtbTcX0teiqThQ6dWxye0ieYOucnEnYyMJrBNt3Q2/En5wDHKP9Rs
         akVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122569; x=1798727369;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s+NpQp6Zwt6+nRCP5Z4Qhsmo2FtkDI9aVzn1W/epu1A=;
        b=Yio3ls6kzqBeDlRIvkriGYqemHqtF+H7ln0qxgKmsPE52eSC7y467cQwdj/FbgizF6
         JWZuN8IE4eOmuKBZOnW6iLjezNM5J8xdDeF0mItLSKoxGWhdEvOVBs9HvOlwTfPH4tSE
         PA/8yUaW3ziSH4HXmLZp47wDPCvKZebzBNkE/Bw9TwYafPlYofCpXRrhVHFTq2WEsMYb
         QdVaRTw70GzRiyUWBta2nEw9MC06wQf4wXpxdUdA3SZDly+oyzl+1YTkT2Yd+Vwfjygr
         ja5LrhV/etY8Nwdyu3JHa9/mgPIkpHGZlPW6DHuZjcI8D9sNiVUtL08TZU3eyd5FF65r
         lTdA==
X-Forwarded-Encrypted: i=1; AL+hErHnVAjPCWI9MLrRWWwuSOOnruRl1O1cn+6Sn/L1WdxuZcLdz3ZhoN5BSVKRYkm5eHbXLw72WCWjJjlRVZu7@vger.kernel.org
X-Gm-Message-State: AB4q+uGG1DHBiKtzlRxjVOWsSquYGLpCbLSUgqEEJypRdIOLJc9slEly
	WAcuQC2CfcIgmHh+6dGgKHJUgJmHEyQxYM9lCkjCDyPDfQJRj6yJl2UQ+Lh229X/jF1kH1W4N6d
	0MZ6gVuvyaabU9A4LV3PNchpr7/j/mrra6bXF5IRUn/XnaMkQ/HBpegWV8ShftZWHmz1Z
X-Gm-Gg: AZFdTZdLclMCyHLxxym3ghz54pGrh98H5gNrSZPG6+BIdg/mNt+v886qPrZPfhwFv39
	C83RcX/O2hCnznoYgZv+n3A1sRhTcVTl9RUdmYrV4zGXQgpUWykI8xdeVg55hyWfr+3i2ONRfR1
	XpLPjSH8MQ9dUi5Au7bjP3BTdym4FYNcNEAQg+j2N513Pnrrxw/KAIQV8E7vxY242GWTVGb8vyP
	+30WLw0QojxVci6CVpPcqO2zEqdFYGz6EY6GC9cpMWKL6w5eXCc9CisOtwwlhkSfKwiK/a99oa/
	TWD4Lc1ov0Ejfp4BaFZH0oXxBKOKF2eXngAfENu9Du27soluccOg7rj738hVZ50Ybvp4FOUCUbq
	DtWwHgnxrdP6y5ZkiHnYsL4UbsetHSE10n6D8vXe8tWDl3FryoN6UjevYa0AU1ksJxZrm86j3gE
	0V7yaWQReP0ApJ5fngwAQTxy8COki5C7OT6eFzcUE+ruuodDBqW7is8hg=
X-Received: by 2002:a05:690c:f88:b0:8b4:cab7:9b72 with SMTP id 00721157ae682-8b91936a827mr27214027b3.61.1798122568785;
        Thu, 24 Dec 2026 06:29:28 -0800 (PST)
X-Received: by 2002:a05:690c:f88:b0:8b4:cab7:9b72 with SMTP id 00721157ae682-8b91936a827mr27213867b3.61.1798122568166;
        Thu, 24 Dec 2026 06:29:28 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ecb6f3sm77097897b3.29.2026.12.24.06.29.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:29:27 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Beat M. Liechti <beat@softbase.tech>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Federico Amedeo Izzo <federico@izzo.pro>,
        Zhongyuan Zhang <zhongyuan026@gmail.com>,
        Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] drm/msm/dpu: clear stale mixer state when reassigning CRTC resources
In-Reply-To: <20261219154003.33024-1-beat@softbase.tech>
References: <20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech> <20261219-dpu-no-resource-swap-v3-v4-1-bc2ca86ca387@softbase.tech> <sashiko-outbox-279606@kernel.org> <20261219154003.33024-1-beat@softbase.tech>
Date: Thu, 24 Dec 2026 09:29:24 -0500
Message-ID: <179812256487.2039800.15463528572196046351@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NyBTYWx0ZWRfX+f+j3PeQQjdt
 X+9HsSEAdL9WH6ZTOROhmdIPHrfTyrqHzPIHOij36EYB2X8BPaM4PmHdWgWnmZuLbbDvE1h+h8o
 B+38Cn+Nba7man33/FBN4HXw5Dmi7RZSJZUBe1o7jgfArJLl9NRNXLOea79Z2KmxUX6GjPcUCGT
 6DVr2WKWIe0Yr78Zk1Sd5+B+k520Pe0miId3C/f2NcckCMvGrnenwWNRRZxbT6UqVI8zlhV+MWf
 zm2WSJNxZ7YcJHZYSlySI+AHOs+8/99FUbTrFHUTQHoHd16pSlwaY0mWN6CgBX5tQRm2muvcKQY
 JMlBrCkBypFxhIG2Rlv6B5wuYA4tVoRb+j6yk2F5jFB0BWobmYYlrWwyUV4dk75wB9KrzldQZcP
 xebJ6eE4N2+7ae5laSRMVMEOxN33LNhz5xihfHBEpekHNKvSeYGq/r7uAMr/SK8KHdJrnzv1445
 3EGLktafccS0rcNeZtA==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2d2c49 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=6jbKIeu7AAAA:8
 a=ce_DQm_W7C9VyS0JJfcA:9 a=WgItmB6HBUc_1uVUp3mg:22 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NyBTYWx0ZWRfX1GoNE6VUFhmW
 j7NpWMRqsjEI3r/rz9SJ+EPAVszAtCPpGAGghjmpJ24OOUa19STbeE6P+FqwG41g+QOgeiJuC/I
 ARjB5VCDPWSJLtzRH5X1EpBn0lRhUPs=
X-Proofpoint-ORIG-GUID: kPLGxUKWk5JSF-W-wb46Qp-q3Jhqd2Nx
X-Proofpoint-GUID: kPLGxUKWk5JSF-W-wb46Qp-q3Jhqd2Nx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 suspectscore=0 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240057
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

On Sat, Dec 19, 2026 at 04:40:03PM +0100, Beat M. Liechti wrote:
> [...]
> The Sashiko report is valid: with patch 1, a modeset that also clears CTM
> and GAMMA_LUT can leave PCC/GC enabled in the DSPP behind the reused
> mixer. I will fix this in v5.

I reproduced this with v4 on the Eliza EVK. A writeback session with an
inverting GAMMA_LUT followed by one without, on the same or another
CRTC, reads 0x204060 back as 0xdfbf9f.

v4: https://lava.infra.foundries.io/scheduler/job/748480#L3901
v4 + fix: https://lava.infra.foundries.io/scheduler/job/748480#L5880

Since a DSPP is wired to its mixer, reserving it whenever the mixer has
one lets modesets disable unused PCC and GC. Here are the main dpu_rm.c
hunks on top of v4:

@@ -332,13 +332,11 @@ static bool _dpu_rm_check_lm_and_get_connected_blks(struct dpu_rm *rm,
 	}
 	*pp_idx = idx;
 
-	if (!topology->num_dspp)
-		return true;
-
+	/* The DSPP is wired to the mixer, so it always goes along with it */
 	idx = lm_cfg->dspp - DSPP_0;
 	if (idx < 0 || idx >= ARRAY_SIZE(rm->dspp_blks) || !rm->dspp_blks[idx]) {
-		DPU_ERROR("LM_%d, invalid DSPP_%d\n", lm_idx, idx);
-		return false;
+		*dspp_idx = -1;
+		return !topology->num_dspp;
 	}
 
 	if (reserved_by_other(global_state->dspp_to_crtc_id, idx, crtc_id)) {
@@ -358,7 +356,7 @@ static int _dpu_rm_reserve_lms(struct dpu_rm *rm,
 {
 	int lm_idx[MAX_BLOCKS];
 	int pp_idx[MAX_BLOCKS];
-	int dspp_idx[MAX_BLOCKS] = {0};
+	int dspp_idx[MAX_BLOCKS];
 	int i, lm_count = 0;
 
 	if (!topology->num_lm) {
@@ -418,8 +416,8 @@ static int _dpu_rm_reserve_lms(struct dpu_rm *rm,
 	for (i = 0; i < lm_count; i++) {
 		global_state->mixer_to_crtc_id[lm_idx[i]] = crtc_id;
 		global_state->pingpong_to_crtc_id[pp_idx[i]] = crtc_id;
-		global_state->dspp_to_crtc_id[dspp_idx[i]] =
-			topology->num_dspp ? crtc_id : 0;
+		if (dspp_idx[i] >= 0)
+			global_state->dspp_to_crtc_id[dspp_idx[i]] = crtc_id;
 
 		trace_dpu_rm_reserve_lms(lm_idx[i] + LM_0, crtc_id,
 					 pp_idx[i] + PINGPONG_0);

The rest is in dpu_crtc_check_mode_changed: check that num_mixers > 0
and every mixer has a DSPP, not just the first. Feel free to fold this
into v5, or I can send the full patch on top. Happy to test v5 here.

Tyler
