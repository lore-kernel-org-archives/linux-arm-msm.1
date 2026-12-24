Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155084;
	b=X+kcESx2YiJLFOco51saE1zhQhEiMbybo7B8G9V5TH5g8mje5xiCdijeohglaACmi5TL
	 6p/fyRlHg44O2mIF9BckzKlMLDGpCXT37Z8ixgTpPqAjHne00a3cZDkY4aTYksPCW9lO6
	 GnUGYBwOOljHK4Yl0gt3QcxS+3Cp/tEnOzutLGeywZMG/xCgkFi4KgrgxyC8QtjVd/LVM
	 uZvRra/Enspcl4ipFEPBGg5Pmd2Ws7FNpplNY6FDOjjTYeU6Mss1iFnn4bRwadTeJ3Mae
	 LuB3QmzjUyWUlM3dUCASfjbLlUg45rFd6MSOFHWPoP21uqZdLmEz5k529EvBBKBkW1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155084;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pyIIhrvps4fe+pn5X9cLqxtkojA6eGzQLZCc4gnCyWs=;
	b=Ahc18hN/N37kwx93fTs6rWrOu2s/P4t0qRtjEZGnASeiisronYoLv48BrDOQ2J9O9L6s
	 fmvScgdruKNByiKTspqNcom9EkZUfTD7Dxgu+TE5W6HbYeb8+RZ5Madj3nSyelmv0riPD
	 VS1LcMmyMvi49o15xg3esPP4htXH4QFPBSUCOo/Zn02+RZNYUW1qgB15WynwaWpz5ZTii
	 zehidOLfWAZ3TiatZF1KRlEEexVW3e7RFF/LCT8zs5Zths/lIeJMGaAq5WiZ72kaU1vHl
	 lqndOrDvyUPib5h5hEN9SjjqWNoZOOh3ewPl552n1LhrveqWDvOxjMtmfpoXonaX49Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="P/y+J0uz";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BqZ1W4zZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADC7606A320
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CADC7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P/y+J0uz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BqZ1W4zZ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKlEGA2277069
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:31:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=pyIIhrvps4fe+pn5X9cLqx
	tkojA6eGzQLZCc4gnCyWs=; b=P/y+J0uzwnfXUsltWtywC7X00BG0JnRapWkfWQ
	aIJyivRQN//+s6j7L4WAW7+NDpLTGteeAL0x+76fB75+OBg3CHqUCk54KHUzCCUC
	pSro/ZdFUAC5EGLZmOBDZaFkpdJFHwX1fb0BO7F3f9gvz18ilpCNMIgkRuQ+gL59
	xwze8m1KqnvMZE1dz+HhvfgCY+xEDSTMJ7tE/k3d3Iqa3+7AMECah7A/wwmPABin
	qZOJfRx6kpS/LQRR1B2n3bBPFCqAWCirMl6ez2MYlZr3jQg7/rf9awvtvYCRUkvt
	XtbsvGkMmdzxDuGPH00wbMDQYoBWXPpPnMdFHk7zx3Q1iU4g==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26w9pwc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:31:22 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-924912a7277so68603276d6.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 15:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155082; x=1798759882; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pyIIhrvps4fe+pn5X9cLqxtkojA6eGzQLZCc4gnCyWs=;
        b=BqZ1W4zZfE61FCkIFm1RNznWpeSL8q12+QA2hVzezQvjRNgbBcAjuQ+0QG28tcpVlf
         Kup5ToHlgTp81AxvXWcY+XveQmRDEe8zibOCp1+8cieYe8rGEWui/dL8WJJto7pL9piZ
         nMF9jkXsRgMnHyXP0Wk5llGkXRpGJDTTFr97fp2DjOFXWOiTjagP+QHagTiYTAL6s4If
         7NWRZF6yrIQXemGh1n2nxZVfoozi2rMu8D50JrT88vTiT2JvoHMSepEiHyYoulSZM/bV
         mMxORb9VNRAfc0Hh+b1MzFxnMJ5rfskLqsH8VBsGquzQuRQezW+4jW/ozMn6R6Yu16RC
         bwlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155082; x=1798759882;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pyIIhrvps4fe+pn5X9cLqxtkojA6eGzQLZCc4gnCyWs=;
        b=issSZlOre0W1WCLgPuo5WfvoGpXj07V1lwDdhQIf1KrQWrq7DdJGGABxgCX1DuiwrW
         fuDzdN+MMemimD6PTOTXEiG0PlCZq19NQbibZIqopeqwmSaUx/AztKLrIs7+X66ajlEc
         OwPQvJnm5PUXzZPFOevDY9gqcDc3Ywneg97jlGSCzyTVGQ2Ix+Ixy72l5AUtzCZq2P3w
         /y64weVLWlzy5b+waZu3+0ujXJAJNn5w8nvyNKEdxDjD11a4G/LbXBPR/on+m41NO2cs
         S2N5360Rp9xxBmjnj3MVaiblseiE2PJAtCAo9sRi+lgCrNsvg6LTsr3mMpV/HjDz3sd0
         Q6Ww==
X-Forwarded-Encrypted: i=1; AL+hErFeAVqNYWDCRt10005q3atPpWQZO3yZpbdyWd+Ese3tO/eN9Z750ohm8bz1s1H1SQnQh96N77oOyaf27zKt@vger.kernel.org
X-Gm-Message-State: AB4q+uG9J1OxOnILdhtCZhzUcGoet5FVg6hNVFui48/IYTGUFO0KbLzq
	1WuZ/CfyPC+uHFO15AOOi+LmRX3N77ylHtS+t7iibBs+kx3/tuVqeXH4Z7vajmk5krEHl+fV7zZ
	iHjEShDqnPukYQJaaDNNqJECUph1bS/D3Ws4tqO5fMq7N3pnL/Yd/uarRpBJSJcaonkIs
X-Gm-Gg: AZFdTZfymUxCcqF/A5XN65nQyNs69GKet0l9WtpNAq7iJWMksVOJ6hFO2npQ9+Tw8eC
	ZFUmKKmPZh8Omu/lZ9J0i44flVkSel6CzVhm3339dg1pgGJ7xvmHnhToSi1vXMr68k4iF9hPpZp
	4wJZpcHGdEp4gtQ+9xd3WV/fo+pI3ULgMnI4Xg6ON6mv4MuuZJ3+/SaQnXm2Nkl2hPgOLB7BqT7
	b/BLeuDltLvQoHqAjvB6EvYiZ0gneSTPIGwT36pJ6feReUglqNVQ4o1Jd9HuT3KnPlr3+yNnZR9
	zM48NOonHxkprfoEnG56M/QKCvEcZSZY7p0z2ekELlWKVzgRTekCVAxoC/IWqmp+cXZ076+mKlU
	FWz6CgK9CqIgYv8YW/PWe+Yt4DYKY3h6Hs1T/R9l4P8c3EaFsWBgMrFHDMxA/pjATev6e9M8784
	lvlE7nVoOGP+07zPDovdDlbdWvTp6gNvqHmwXPEn7v4us2bdfwYt4lJs3jUY16a3IeCNOIxtsQ
X-Received: by 2002:a05:6214:c82:b0:926:5120:a9d4 with SMTP id 6a1803df08f44-9265120ad84mr125604626d6.28.1798155081608;
        Thu, 24 Dec 2026 15:31:21 -0800 (PST)
X-Received: by 2002:a05:6214:c82:b0:926:5120:a9d4 with SMTP id 6a1803df08f44-9265120ad84mr125604246d6.28.1798155081135;
        Thu, 24 Dec 2026 15:31:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/6] iommu/msm: fix multi-instance masters and the
 attach paths
Date: Fri, 25 Dec 2026 01:31:03 +0200
Message-Id: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADerLWsC/33Oy07DMBAF0F+JvMaVPX62K/4DsfBjTI1I09hJB
 Kry7zgJK4TYWLrS9Zn7IBVLxkou3YMUXHLNw60F8dSRcHW3N6Q5tkyAgWYGBE35k45h6Gnt+5l
 6Zc42aBW1PZP2516wFXbv5fXIdfbvGKYN+WkUHOd2aDpqxLuKtIl9ni6dkeCD8okHDlEGZ3VEE
 aVKQQhpjOVCQIxKkk2/5joN5Wsfv/AdO3YK9mvnwimjnkNyTBvLJD4PtZ7G2X1sh0/t2cEF/kW
 gIdwiiy5BtEL/gazr+g0rhCzVVAEAAA==
X-Change-ID: 20260723-fix-qcom-smmu-b5798c65d689
To: Robin Murphy <robin.murphy@arm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Joerg Roedel <jroedel@suse.de>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4657;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=BTMGrh+neUDCTxTctjJ8Lv2yLYDz/R+e2awTN8v8hzA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLas8/SeB5LrIZOTRJjwPU38fP8F9B+7t7UOrU
 XDDddr61z+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rPAAKCRCLPIo+Aiko
 1YfOB/4jjvXbJVkW/KHo+5cy1DZT270IpAogrKkSSmYsgklq2LGjKDmywlgJUho56xYbIILeMX2
 Tq73NXMlxhJHai12Ix6/GDp5tSqkbi5NY3uafEmB3HnTyxfjrheTHzR9Oq9X0TGfpJ/mI7qLXrX
 1hK6mT3s5tFmnIpFyjGEhw9qoEasXmA0uBwrL88V8GT2TTekju+dWXsUDZecAF6BV5BZ8w1W9JW
 7xxc9PhjEN5cS7ok4TiAAz9sgtzBIaujPQ+F8pg/gEewIZILVFOJdRNNNelb/Cd+fJok4bf7ZZZ
 t4bogPe46Ypfbgv0jSXH+iM6+totTYEg3x5r9Nd1ngOJQLiW
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: CZ-cIDqYeWy7R3vgpduqMrnP8MvQ6ZSB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfXxIuXurXbn6mq
 6UOXNItyWMrE3xqolk6bd0YV3+jjpCA/1kogmKdYFloIyn571VCOkng+ma+gYR0xvd9EJWoq5Xn
 AS4n17X9dSGN3tE57rD7CvRO5mSLutE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfXy41LMctnj/4J
 M0YYFIFRxajhREh+17QeH/2GYADSa9k0ea6a3Dzui+EyAm0V9wfWXQSHqUvESJpiJgW2yX/ih9u
 eF8g13A845Bh05BSisk9tubXD9t4aqN+CMIlbjxRqM7ujC9u1mgOtUODZS9Z9/s/7jv/Bpz6E0J
 TGYUSSDdsWJPjc9F43jDr+lPPbd/ZaqodxUoLoROW9ikB//yLhOzMwOFEDYYhsMf0AkJ26yNJ5H
 56mJbhAMjR9OkcylZNMLsaPlIvjIuBCUdIFgiG39GBOiZema54fdLkz9VltHXYx5YNLv3NL7Fld
 VEneaXIvadDul7Atln3+NGL6CWVI+PyJOgA/0u6OdpybAkYvxcZhU3VFv3cBlzzac7Myyr4WmOG
 e4OONro9zSCIZJ9Vn6n9FzxTAw/p2aarqsj4xvJhi3WkpJEMCEvypcXLvaL+UirjNpyFJ9V3wuD
 1tae3mqMUWCBll7BdSg==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2dab4a cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=tA7aZXjiAAAA:8 a=VwQbUJbxAAAA:8 a=7CQSdrXTAAAA:8
 a=COk6AnOGAAAA:8 a=pGLkceISAAAA:8 a=tVI0ZWmoAAAA:8 a=e5mUnYsNAAAA:8
 a=JfrnYn6hAAAA:8 a=ZWoMqLD1WEjetSJIrmAA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22 a=FO4_E8m0qiDe52t0p3_H:22 a=kIIFJ0VLUOy1gFZzwZHL:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=TjNXssC_j7lpFel5tvFf:22 a=-BPWgnxRz2uhmvdm1NTO:22
 a=Vxmtnl_E_bksehYqCbjh:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-GUID: CZ-cIDqYeWy7R3vgpduqMrnP8MvQ6ZSB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093

On apq8064 (tested on the IFC6410 board) neither the GPU nor the display
controller comes up on current linux-next: the kernel takes a NULL
pointer dereference in insert_iommu_master() while the IOMMU core probes
the display controller, and once that is papered over it crashes freeing
the page tables from msm_iommu_identity_attach().

The MSM IOMMU driver does not handle a device that is attached to several
IOMMU instances, which is exactly how apq8064 describes both the GPU
(&gfx3d and &gfx3d1) and the display controller (&mdp_port0 and
&mdp_port1). It keyed the per-device bookkeeping off two mismatched
things, a per-IOMMU list and a per-device pointer, so only one of the
instances ever got programmed with the stream IDs. That had been merely
wrong for years, but it turned into a NULL dereference once the IOMMU
core started deferring probe per instance.

The page tables were also allocated through the client device on every
attach and freed on the first detach. On ARM32 the client's DMA ops may
map them through the very IOMMU they describe, and the arch code tears
those ops down in the opposite order from the one it set them up in, so
the free runs with the wrong ops installed.

Reviewing these turned up a handful of neighbouring defects in the same
paths: the master lookup reads past the end of an IOMMU that has no
client yet, a failed attach leaves the IOMMU clocks enabled, and probe
programs the IOMMU with its clocks only prepared. They are fixed here as
well, the lookup one ahead of the rest because the multi-instance
support depends on it.

The drm/msm half of the original series has landed as 140b13475302
("drm/msm: detach the ARM DMA mapping before attaching our own domain"),
and commit 9b35eaac1f08 ("iommu/msm: Use identity domain for GPU and
display") now starts both devices in the identity domain; neither makes
these fixes unnecessary.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- rebased on next-20261221, dropped the drm/msm patch, merged as
  140b13475302, and the msm-fix-crash prerequisite, merged as
  78f50aaf3d28
- new patch enabling the clocks around the probe-time register
  setup (Sashiko bot)
- dropped the Assisted-by trailers
- look the context master up by walking the IOMMU's ctx_list instead of
  taking the first entry, which read past the end of an IOMMU with no
  master and could only ever match one device per IOMMU (Sashiko bot)
- allocate the page tables once per domain and free them when the domain
  is freed, instead of on every attach and on the first detach (Sashiko
  bot)
- disable the IOMMU clocks and leave master->num alone when attaching a
  context bank fails (Sashiko bot)
- Link to v2: https://patch.msgid.link/20260730-fix-qcom-smmu-v2-0-18e0daf2d836@oss.qualcomm.com

Changes in v2:
- dropped dev_warn -> dev_dbg chunk (Konrad)
- rewrote second patch to use correct device inside msm_iommu unmapping
  (Robin)
- Link to v1: https://patch.msgid.link/20260730-fix-qcom-smmu-v1-0-b12fa067804e@oss.qualcomm.com

To: Rob Clark <robin.clark@oss.qualcomm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
To: Joerg Roedel <jroedel@suse.de>
To: Sricharan Ramabadhran <quic_srichara@quicinc.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Sean Paul <sean@poorly.run>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-rockchip@lists.infradead.org

---
Dmitry Baryshkov (6):
      iommu/msm: look up the context master that belongs to the device
      iommu/msm: track a context master per device and IOMMU
      iommu/msm: use the IOMMU device for page table allocation
      iommu/msm: tie the page table lifetime to the domain
      iommu/msm: unwind the attach path when programming a context fails
      iommu/msm: enable the clocks while probe programs the IOMMU

 drivers/iommu/msm_iommu.c | 181 ++++++++++++++++++++++++++++++----------------
 1 file changed, 119 insertions(+), 62 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20260723-fix-qcom-smmu-b5798c65d689

Best regards,
--  
With best wishes
Dmitry

