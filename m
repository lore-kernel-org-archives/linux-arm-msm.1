Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322884;
	b=ey/TMablXaR36QAwVTCkRw4Uw8JvlC81KvT/gRsYXD6+nK036D1F5842IGWyIn/mm0x0
	 alwWU+KjmFoZNLnzmMum+JsZlwZu6IOuN7nu6TG3SOoS+Hhtk4uzKc/nrQ6NaBHq3oUx3
	 PiDs+vdPTWcjT/hlVN0D0VMyMJh5CZHPtonU7K1M2WYjypEn958S9Ktbal+1hSpOPu0Pg
	 IQmOhLqrg9l0pgyPvoDjMJH6r67KoyCCbp6Jq6Hbf2tCMSG2fLi/J5T9djKLTLamMZuT9
	 g1aRbTjCpIxgNwNsFfM0MJKRh0TWwfRYIaAe4mp8aHh8/bX49EYdhgncLPvWJSBmRLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322884;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kDxDofB7SVjeDly26bPhezjPMZP9mZGNqjccrEChDxU=;
	b=nqaLJQ13NiRQRCxmLn/eUjGl8x+zeb2WgKCU5uCFSVCdXwLmcHSUYqJJfW/1sJ7WLpr0
	 G+2+WnegoXOn2IlY6Bk2lir18aSEdKRsZZXl++ybCM0fnQ2+YaEDhHl3ybt5y0aYBlGBw
	 GC6R6bUi8yvSLWvnaM3qN5nIrNVRCm5d8dvt7QEq23/hwPtAGbNHz7NrCr7l/JLsX6qls
	 0zdLx0FFzAfIX92FBPmVk6O9vQhy/wzPWt+oHKdV/BzqfBw2JzG3tawKvS8tXFFrn7sI0
	 9djirpIOWBA6TcfXRSFVKZDZAeU7S4I1yLfrJZcwykhN5cfKOxz98PXaPKXBSE+kqTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UZZFx2DF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dx43fB6K;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A73C7606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A73C7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UZZFx2DF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dx43fB6K
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3G6hc4125708
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kDxDofB7SVjeDly26bPhezjPMZP9mZGNqjccrEChDxU=; b=UZZFx2DFEYjlYBCt
	onEeWcpdXCN1ojqSxKuwcq/ynhfLaycBX9SYLp9wHoyHClcgI11rG5gybf5b/Q52
	fKYw6xgufBxN03mjnQ2XlfFx/jnoEnyQC4FpGKb77OFtwbSbI+dQa9fj/QyPrszx
	dzSqBklH2OURB41u5URZRRoeg0APRt7IverYEpUmM3vLZ9BgIXahasiFaPnuiKJu
	m1Nzs0axlLtEQm7qwt2YRbgyuxs+I8Nugri0+pTLg5rA7J4poZlFv3NfYVd58fJI
	JsPs+N+qSbibFbgP1oz+wr2KbL+BAF23dT+8CEYj2wM3z2/11igsScxDgikSdkX1
	LgeCuQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1kpd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:22 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso310655c88.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322882; x=1797927682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kDxDofB7SVjeDly26bPhezjPMZP9mZGNqjccrEChDxU=;
        b=Dx43fB6KT+B9tWJW8CP3nfwZA86jizDbg2W0hb8NYOlCwT7N63d0BPpJKdlrliwLfs
         ZHiFw4+30+CrHPWFwQv7d5m9QYGqPP7ZWGpMInZ90C76CVm1bHOXJVDYKRK4he0JJr0a
         HC1VZ6jZbbAtMv4AZEexb+caL8oDD4GWQcrO8Hcvx/1i9/lRw4xWFlkRLeE9rG2YKuzg
         3VV2YQj+jHoR5GBcnfn7i/6MCSPsLHeN5KiISVRsTVpoJSettt25QoJ9Ptc/nxLqZ+/u
         zmwhR8zg6f6xabKsfHdKTsdS9VApRqFRVD+N1w2WKy4OF6MZg5xt2gr6jsFD6Ip4Sq4/
         g6gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322882; x=1797927682;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kDxDofB7SVjeDly26bPhezjPMZP9mZGNqjccrEChDxU=;
        b=IKz/V9lOqp7X5RI6gKZo/PjP4FMLz6TjkR2st3UVi3R6jDA/wAC/oYhJgFzpSzMSVu
         pTwtcY9fQftTBSeyzoVUR2OihkcdDkL+/iv3nuMdVCFedbHe6TcZyyCvtVsf6exI8xyo
         nSX/bYz5b+fwqcJIcXZCxIo26dbKhS0FogpcdQ7sKyaWb9xu5DvzC3ZslxeO2gj5pWhz
         iamz+04PEXxDJB+5FJc15G2ptqFch2G02KTz2QOQq0+SqOLcDR3IsERkWg+xts6w+6SI
         bfCp9ANG04+UvpaCnkuJpNOHnElu8b5qiwQQnGePPc04TxkI6Bt4E+X5s7m+gOOnOMA4
         edKw==
X-Gm-Message-State: APuU4Z8kbgWtc2Cvc7HiUl2ooEfeRxTOPPQcI7r5pn8+e32c9wd6l62N
	JvKejA3r600It59U8bbABcq2bR2IDNs16y+35IoSel3v+gevitmPHHTI53/kOwTfqPrhwBYEqCh
	0MBoHBf8aSlvO+AwJ2VdNl8tCCRaFybpr+/MGSh7hDq6HcF2wGlAkgz9WUetDm5gU7FC2
X-Gm-Gg: AZFdTZe+aH0wjMaDkj6wpW4H5iZ3GrG1Ha4Xvo2ughoDMBrvfeYdFdXPj57RSqXiDf0
	MviecETKZ+fefMqNGe/hTQY8kMFOyklsEcyX7PKD/7p+NWLDd33sL69JBysdRBOpO6XHhO03Lm2
	yS659vB+eZZV4w7aZBHx5SiQLQ1B6JqfF73CkxJdyTPhP1Cq0HzObUDAKu+jJjiA0C5GXfOnyHz
	VfxHTHqc99oOealmiPq3k8sGNr/ABvZSvaMsVLAfhK889aXfoFneYLJx0FH7ETlMwta7p/hG5ii
	iRFi0FJoROM0gieJq+ww2oCJMs3GA1IbzrcreLi0GY1PdMm3ysJYW236mzrCiXiLpXcdP2LC3am
	QyWdBwyjtQWAP6FYlDKVSnS2O7FlnxfhnRO/GPZuxWRhfgbTtGYIcbJFLPQRvf0jCMflkIzt980
	Edvb765vBz/MjJfMlk3yxlODXIpHzVXKKk8evN
X-Received: by 2002:a05:7022:281:10b0:1b7:78c9:68c5 with SMTP id a92af1059eb24-1b778c97087mr3457183c88.0.1797322881862;
        Tue, 15 Dec 2026 00:21:21 -0800 (PST)
X-Received: by 2002:a05:7022:281:10b0:1b7:78c9:68c5 with SMTP id a92af1059eb24-1b778c97087mr3457150c88.0.1797322881284;
        Tue, 15 Dec 2026 00:21:21 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:21:21 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Antonino Maniscalco <antomani103@gmail.com>,
        Sharat Masetty <smasetty@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v2 1/6] drm/msm/dp: don't depopulate the eDP AUX bus on component unbind
Date: Tue, 15 Dec 2026 16:19:11 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20f882 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=qF_439s5jCgYxsSbRsYA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: RrGvMZrjApSd__rQBPHFiTYzYVPVU5V6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX3i4iqZwJQW9S
 6cNR3y4xFBg+4K06GuI7UPUWDFL95LaMikdJc7A4PoNDuyycIyoD044NMTgqzWSNgob1j3F1omi
 N6Kr9Hy4amK2mMncgu6jEcXKw5e4avVUbd9xP/9mqGKsAX0CfBdRP760XgAz8/EFXzBXHTgJ424
 GAFUV8i/Xu7/8su0GDvElxGYnAanbSLJas2Malb6bSZbW74F7atNcQNz2DGtmuRo53KOBUfqpmQ
 gaEvHNoHi8VqmKq8/vo11iqB/19VUVJ2nKGfqcptWilajycELwWGZKdzPd2znJUsyUneovB/K5L
 DyNUMHMBtJzDRo64M9mfsl8HxSqHryuaxBaWrpyf6urRwk+/G5lAz5s6Cbb0wVEINQKoqd5pMSL
 r9y75509BeMt0Y/rNTxQ2xDmJ//fkauagFOKLQLZV4RF6EBNztVvre4RORcKqzHjW0QTwPlBKyb
 zXXUQYSkmh1LSLI6BTg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfXxjk7KmGtN9pT
 3TPQbq8Z1O5sqsHNVSOpfnW75gjnO7+cMBqdgybXFyZcdm51wkuRM6ibwTBdsvzvgh9tPnpXvgk
 xRyLdRU91Mikr/FIbo+mEvWK+CfxQoc=
X-Proofpoint-ORIG-GUID: RrGvMZrjApSd__rQBPHFiTYzYVPVU5V6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150033

Since commit e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to
eDP probe()") the eDP AUX bus is populated at probe time with
devm_of_dp_aux_populate_bus(), but msm_dp_display_unbind() still
depopulates it. This frees the panel while dp->next_bridge keeps
pointing at it, and the first connector probe after a rebind crashes:

  Unable to handle kernel paging request at virtual address
  0000000800000000
  Workqueue: events output_poll_execute
   panel_edp_get_modes+0x1b8/0x480 [panel_edp]

Drop the depopulate and leave it to the devm action registered at probe
time.

Fixes: e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to eDP probe()")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 3493cffb989a..bcbcb1aa013f 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -239,8 +239,6 @@ static void msm_dp_display_unbind(struct device *dev, struct device *master,
 	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
 	struct msm_drm_private *priv = msm_drm_get_priv(master);
 
-	of_dp_aux_depopulate_bus(dp->aux);
-
 	msm_dp_aux_unregister(dp->aux);
 	dp->drm_dev = NULL;
 	dp->aux->drm_dev = NULL;

-- 
2.43.0
