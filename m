Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611426;
	b=eaZmBotrf3xYysN/xeWzxaXsLnMLAB7eWTBEuN/KvonLxmCkrtsvEmL5zPCKfK09hVhm
	 weOy5IPPBJ+eaJ+DhpoUleEGejLKy/fRa91lQU3TzThU4zw8E7gCn2yHi+SlZMtegGz4G
	 5RXuUMIKMGVFUyVzaajPgnhGtYNEEQ5D5GkILZWqotge8APbJW1pKrL79RLSj3mYdmkAo
	 uP/QbxJwn7VViqa3lAoFJ4qnBJtP/rGZz1GqS5Hd4MwIxmPG8+06/0+/FbAoIL+BeM2cG
	 rhf+6zwuLOgpcKrTvyKKw+yclU026IOdN9dmq2nVXp0VA1wK0KfGgVtdxd/usjlmZ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611426;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
	b=Ht7/hn9Wic9aXYOGeWGhCqQUU+wRbzq5fQf9E1nn+zdUU7fjdWlIvSmHedUwTVMCzryg
	 nXFYg8Z82lLgr7JJzENzGU/y8MNEQCKczKf264lsvlXHYVMaNCXkkJr3riRYVedy1xfGl
	 3jVaIy5tHh7cNSJWW/uQQbfFI4gcLVoRidn0/QNdCu3WC52vpLWJ5vlc8iRzimlsbRVda
	 JTy9FYVI1xgbQbxAJw0axzIxnSA0klc6W6JmkXq9McxqoG4AMri9qDUJSeW8t7gt/jEJt
	 cgfHmY+tdBN9TLjSZpZQ/iMCM1689f1SO2MdAE2DO5PhPzw0/TTfvRIhsdQi5izII7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JmghmioR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N+iqNRs5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BAD606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64BAD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JmghmioR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N+iqNRs5
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbLoT1139051
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:17:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=; b=JmghmioRfKeVRKuH
	Rll/CQoIIFGZRtVOtpTk8vUYrXTh6FJXFlHI0PMbLYJmcgCk9GgFcVChE8MlSlgq
	+EKKF1l/uf58SPH/6C74tAHhRq62N8BVlnMRhxqaweyex3f7DQdbEtd3cn0MgmC8
	52V5YNOvHA/v1Zkx05sXXkRPjK0UqnYU3gQP67/g/EttX3HC80yuw2lxZzfV2ux6
	I2jiKTBtwIIHGQ0l6MKqT9wCUNM38Lb8thM2P75EwWfuc6IxL2znllW45uF7wooJ
	cT1ilLKdOyoGqlpeyo4ej8g9uLl3cmpnHy2tL7WV4FX7foiTOSu/X4gDItdQLLA3
	p3N+bg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kpbjbw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:17:04 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bcaa0b4972so1521469a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 22:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611424; x=1799216224; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=N+iqNRs5TL1zTTuMg0GAtxqILRmFXyYddMlgRKBrqcOLYMaBbMiygRsJlbbPzltJOZ
         bcexC469aB+gkUDVSPGV5dE/ruUMd02SV1CZe0/DPKMPDMm16q+qjPPVIGbWpIRs1RgB
         9HF6DUPerCPp2C3MEOxY2aaqst3QohbSsjUziKKcacoUWd+5ZvhnCFkj0OrPMJvnuuNY
         bSSaT4TzYgDDnRHS1om9xABpI+dnuSZrfTBPJ8Z+I1PIfibsFCFXpf3xKCEqxwFxruEV
         azMJrp+yBNmRaNg8xSawTQYGb2fiGLHn4XEPFPgVytxPy+Ry7zi1f9hQvqaAC5XzV1yO
         cDvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611424; x=1799216224;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=em6qzh6+uWn3MJkloa+u/nO4BUDfmYJwfei6McjQG0v6SahYU1yxDUXoPa9iyt+iDY
         X9BFEv7n+mSAP38Ma2xyJBYvr3hcPWS+DJ1140LuuM0Z3IDcnIgwyM0B+DA1PNowTB+P
         eVvRV1PgGi9p0wl4FONepTf3GNrdEXIPYcYx3vx8IDVZ4XmhJgAZ6Ds5wsXHfAEwvgUv
         PrmRF/8b1DRYubdyJgoKPGtp1KNzD274ywmjFNxn0eRn5BxqvStfiGHUFWsCZut0ODDT
         KO6u5F9Xmy5xC2e9IYJPOYXdRYHMg0nxXufp1IRiwISFHqCD1jvZY8YyFBrMu3Tr204D
         3Rig==
X-Forwarded-Encrypted: i=1; AL+hErEnX56fcGMikXkRnUw7aRXjVoYXwgJcUjITggEIqp47n1Us0Q1iVosvLKCyZHYsafzZLKdS4b3XNo0b0BJB@vger.kernel.org
X-Gm-Message-State: AB4q+uFE2QwXhzUetDiFk8G3rPTFsIQt36jEgsdRdXt0dJ5+O009jXNk
	tmZHCg+Mwk+PeijGp+02a5IlRdu6s/ua2MUkL8LXLRyCRolGclKZbgJWh+b01pwoeTIsPyce5Z4
	Iz8xTj8qCS223T2dTKxXtGQ0p4H/2tS0PAdBhUplC80UlwfptS7TA2jg+U+FDj/KcZTzo
X-Gm-Gg: AZFdTZcJcwSwujHAucqah+W1ecx/Cbu2fwRm5H4iyroceR7+j8cX2BfY/yNELzaSmFm
	QiqCytG6JQDFVZQHzFW1/nmhqnFL97pnPc9KAwmuUb1O4IkerlV/K2ROMKxZlRp7Ajasxm35Q1B
	KTABzldJ6bRlo30nWL7vVSzQFqKOW/ifGuR88tG5zbiaPSmfRUeQ3OAAV9Cuct/DU1WjA/mXxWX
	Gq8sPC0SQ/zCU2e4UAg2d3mXkZ02gNfLcw5BJ2+OoCSTFvgDpLaOud1MDh8qJMl+JpcGpNCKnX3
	w2mHKFBLfbMVBe9HWuy9gpoH1pm55DP5NhQsAaoJATCntzb2I8t3PGr/swXHIaMzm85oX01ItM+
	abMy7awJfebsdUumogypJv5+ggdz56glle9yHxSNLMrUL1my06Bm/9zHh3a1YTAtLWqMtHarxdw
	NgwhFw12kZaY4ouBXRdk4=
X-Received: by 2002:a17:90b:48c7:b0:3bc:8d0a:ff74 with SMTP id 98e67ed59e1d1-3bc8d0b0203mr5959871a91.1.1798611423887;
        Tue, 29 Dec 2026 22:17:03 -0800 (PST)
X-Received: by 2002:a17:90b:48c7:b0:3bc:8d0a:ff74 with SMTP id 98e67ed59e1d1-3bc8d0b0203mr5959818a91.1.1798611423356;
        Tue, 29 Dec 2026 22:17:03 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:17:03 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:57 +0530
Subject: [PATCH v5 23/25] drm/msm: Support KMS backends without a display
 IRQ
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-23-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1173;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=4zvsbHzDiOvU3xR50sPnnab9GszVtSZiEsDSit3TX/8=;
 b=nw6OrUFbSdF1En56O5Ew+fTtAfNC0SrCCdHFgqwO6SL3tezH+luJg5BOkib4sP5akoTy2+vdv
 bz+1VduIMyLBcDJ6ag9kNY3GUHOsClX8No8zL4Yeb70LHV57CsGumDk
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: i52z70nADclzOWAb080uuythZnOcKCpg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXx51NHvA13ewr
 V/fjj4uqKQPVl9YiU4SIZPz5bGmVK2Tsn/mbDR1RTcSxFmE7bTCKd2ZntV3hrqsbloH469br7l3
 8hRIUe5a56fe7pIGSJvJfFyhORJWV1I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXwh9YdVIbqnci
 aMGzwcUIu5UqeoYxce+RMUkyvq+AF2/L8/2bLdRIWeusSpGb236YPx1X4iriOptbkLDbwUfQ+AX
 E7SHlTkIrosaSc1ViBk6O2OaR1RgUXVBygNJ+DPvx8ZdFuhdQrTqKm5SVpmNXOzWb9Ho0qECiZd
 ci8wgg2U/mt/gy7EoOfQ/51QmHmybEuo2AnaoU3kQmWWWPSqRmXPtFJ5pcubQqFgf+c1Re4pz7E
 XdOk9w10a+XXfO+vYkwcwHCyFU+iLigpTOZeG9X2XKSzDCmMZqqccWQmud1JO4gsh9z7H5sncxX
 /jOxqVkZFG+rHzeq7y2zxoXm1zR30Oaggx6beDeLvl7wOp6htbiDEeyNXf3eVcC+DiZ60EiTSq/
 Bqdjd4FwCmk0qKDIacBl0bbI1L7f9N/1CPxkoCpNZxjIHjLqRl+FyVTPvSolzzAH1V4b9J/Ax5d
 Ic7f9+AKBHPZoNX/35Q==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b34a1e1 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=g9RcmOnx5enkyd0xrYgA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: i52z70nADclzOWAb080uuythZnOcKCpg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

The DCP (Display Co-Processor) KMS backend receives display events
through firmware over VirtIO and therefore has no host-visible display
interrupt. Rejecting it during common KMS initialization prevents it
from using the MSM DRM framework.

Allow KMS backends to use IRQ_NOTCONNECTED. DCP receives VSYNC and
frame-scan completion as asynchronous HFI events over VirtIO; its IPCC
interrupt is reserved for power-notify acknowledgments. Existing
IRQ-backed KMS implementations retain their current request and
teardown flow.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_kms.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
index 9fa770db7a48..5b57f2ec77a8 100644
--- a/drivers/gpu/drm/msm/msm_kms.c
+++ b/drivers/gpu/drm/msm/msm_kms.c
@@ -72,7 +72,7 @@ static int msm_irq_install(struct drm_device *dev, unsigned int irq)
 	int ret;
 
 	if (irq == IRQ_NOTCONNECTED)
-		return -ENOTCONN;
+		return 0;
 
 	msm_irq_preinstall(dev);
 

-- 
2.43.0

