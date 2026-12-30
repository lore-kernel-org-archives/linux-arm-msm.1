Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611392;
	b=fve7SW9iMwQubBMow4SBN4kvoAW+2CJW/42K/zrKRsTEUBSq1tHDgkLrokRnMXkbhHEJ
	 mbuAoy8NdJugbH7L6EddStuB4eRcaUeAEwqUlpgaPIq3A5kz+iTjowE36+5VNoXgc7df2
	 X9VE/xASzNuAew87dE+KdNw+FEeRpxyjOB8uGRDZo/DLRg77G+tvkBE0CyJjGpD5Qzen3
	 tvqrEpD8q9ujMVIOMm73UoYPYTgaxW2bpkU7Fpo/OWv+I4aMP4NJOcj+PlsUw8u17Fshz
	 JrMgXH/9mqK88F1pAo9IClXj9guLus0OJsWQWjmTZopIgzAzCULJSp1+cxK2+1K1r6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611392;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
	b=i3r29yvst6L+yZiFhE4MzCkUSIqxf0S2Y6qruISP84QNe0m+/lWOl21mUAH0jii8NBvn
	 m73D2jDghrrAH58mNJzE7NmJYRnl8FAktOm82e7kATNsEcP15l4RQWTlywJzQL3qw47js
	 qBNAu8kFFlGtQGO1rqem8UMxqKYduc4m5YO5wk16acs89HWEdt/9j+XaJdJEgtSuRLLNx
	 tash/cGAqyvCc6hc6tWNtUa22basZGE9iDrM3fVVUdLSG5gQdoEKD/oQyDgtOOBVR9TG0
	 jC+SfYKg0RGJcchgSKq/uMRTwY3czzsE/d92YjB8LgH8bJXWGbTPPdhKb0rfTtenifA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSzp5auQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AgzHE+go;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE974606A685
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE974606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSzp5auQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AgzHE+go
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU4rSuH736599
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:16:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=; b=MSzp5auQq/nSCDqC
	VBxFZIpFbX5CZE6MieCkiqkTfTFAE6NZ4HLufUNix85aRRtTfTvXfHsd+J5q9FzJ
	5zDvZtQ1t9UeSNZIEtv+vCd93tZS0YVh/axxAlHlzvWeROktAPfWwi+0/m3gAT2j
	Bl9Tfa4c8lfKqYO/aqjShG3/SqQ/hCPH+Ec2k8dkNo56RbJouxFI08bpDEsveLiQ
	lysSllcXcoYzYN2GZN8t5jur+vafAK5mbAIP9R3+3OLh1lfF4k11c0HdfBR38naz
	09ykUJ8hUTj+HkTC2SuD+5Jy9F8sRzKLO4T3GqjSNotE9dQ9cZ+CEI1ebYjIasS4
	mQJ/Ng==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayr7y5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:16:31 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bba327a527so9454037a91.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 22:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611391; x=1799216191; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
        b=AgzHE+go9i31xnr0/+pE8/fuyAApgDylyO/RWBKJ9bmwPjkqC3ix6QoVrcx3fs9jlo
         fAv4pD5uPD9x3S+t0uzgNIyvhJcIAN+WalH2PeRLmoyJyVHNBosWmm0ht19UhC9LBZyW
         eqkoU8uXm+Cs50DYxbTEW7f2thnbTzE6UC6b8sNF2I5wMRZsSBr6Tce5GfiJ9x80Qqy5
         y9OSHZmpZICaz1aQphERnJKp2rGKZj58aakCmU3fuWHHUZft44iBJpykuscV1lBGAYxz
         Ft8e1pmEMDX/AP7S952y4hOGo85cYbQd5/gmPLUyDOhkt1qekCEWfp1PwBHuMNYfTrCh
         H0Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611391; x=1799216191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
        b=Z6mXiXHm6GvUaRx2UuES/sjnOmjd5beWMF7M6RHUjdAL7dMCQC+HrUuppDo0xqvJ5U
         +954QpwB2ckA0CnrDfF9KrUVDcu6eexEFLuJGY5ZhDVc5PbLsj37Ivz9PbmEyaut6ihM
         ZJSevoMnO2ZA0SotVIoTGPDiQDdZpHO/8KIU4x9Ql0bfv3lWWLgChEDRC54rlmCx2fBY
         MPhB5p0eIsA2FGKxnm/Htqz1t25ILvX8ZQ4blY3NpqfwrJkn2IlJJ0Bn1YYc1Mx5KtRH
         eUxh6YrbWVvbOvY5BQUPTpxb5CxbADjNAAxEXKAfBdq5xr8i8aL0zzqITpR0cU2gJMj6
         hLeg==
X-Forwarded-Encrypted: i=1; AL+hErH0ySyed9wjhwunWlIr7VSxuEVPgNrqevp9Y7iGbVxs14oHZQH7QnVWAUULWsjtF4mt0Mk6a6s/rhyug+Vk@vger.kernel.org
X-Gm-Message-State: AB4q+uHCgY0ho4RIQ3nfL1aTEoAPKwAh+k85CpdSqBk8r1NdPZYK1zZM
	/j4J2Q4KZWw1pu0fH6oPi94orXa3x427T3Qa1H3UOcK+ZYS3DiPctual8dcIz/jJg02z/vbocDl
	m37rodLXJKcKu06ZVSezA0ErawG7Uwae8akQhOTQoHBzHdc/6K4IHPwalUg54TM6kp/7U
X-Gm-Gg: AZFdTZf/qFoGs9wyjHBhCY0rckS2qnWelEx6QuevSQpi4P04e48DLhoGGD1y2XFv+rr
	8jyPJTJhpHSni3Dx9VdfeaIN94c0Y3OjaZqMs0JuPAOKt65kdq4c3Dmtz1QUtk1wekYK1Hoydax
	RGmMve8tQ9OBcdsS2h3XFHTakjZc5hVUb5JUG0LoVHL81FqzAAQkvSaXAnudE8To2C9VG5CsOVc
	lzcDcSOGSmSMM+NtN9iwHNoa7kY1EsRFkiUeG7tl0kb2qLGGheDb+mntRmu71ZwK5ok20Dsxrpt
	SFYj3m5VywjD3CUlEkEC09YVPY8J//O7P7kFR6QKUtWukb5L2Jonzkz2kADp0DunZy5TiVZW8zm
	hOtF44wEaqny0KdIKdrATfyuBywQzylvM6A/OfzKhcJkftTH7weYktyzZj+5KYHtVjJGWzbPn90
	CN/Ht4A2oISNxO1MLv0xQ=
X-Received: by 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3bbbb7daaa1mr20319092a91.46.1798611390565;
        Tue, 29 Dec 2026 22:16:30 -0800 (PST)
X-Received: by 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3bbbb7daaa1mr20319073a91.46.1798611390041;
        Tue, 29 Dec 2026 22:16:30 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:16:29 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:54 +0530
Subject: [PATCH v5 20/25] drm/msm: Factor DRM private data devres
 registration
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-20-a036104d5bbf@oss.qualcomm.com>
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
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=2370;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=0exBDwjkNFIXdd2pyxVHOxjjOsQ3T20EFLHnEwM9Rrg=;
 b=P0A6LKP6h1YKPmQ0vcLtZMqYAhHNSRyv/yWzHE8jV5YbDXo/l5G1gjy/rGkyee70Puim/WoyY
 E4P41TDqaCIDcBadUszv9VIxC9kRecRUCkPzLjFfzYwxjGM9Ie2scyH
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXxztrxZk1tZKx
 wCmOF0qQHi5uCBmr0bz8Y7oyfeYHOgBnTs2HvQ1uwlS+nkXhMtEXKbpkcbZDfKmAx/k3PMVkn02
 lcQAObU/4eOkvNnSKqxG2GVAxjSSffQ=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34a1bf cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Btq-CrBZ4dOK8GCVLg4A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: zp4pQRaJ1NVQX6OREu6PqNDSQJyI1Ac7
X-Proofpoint-ORIG-GUID: zp4pQRaJ1NVQX6OREu6PqNDSQJyI1Ac7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX0nFhiO9vD/Ig
 2H59PKBT+EAJ1lcmxVZXGqipUbOFvZA0IGZFdJhKd53e0ELCDAKB0GobxMstA4gbL69W2NI6AYU
 riiwye1M2floudB+Zi3+ldK9kanls+oVK6THGZUkh/n8c6iqHD9PDNjdCdzFDPBp+DzcrID2Ohv
 Z4icNAViyIFT3qcLFth8/eO5fwptEjuQjTnr6to3Ese8gq+08CyUIqCKX2GZ8QWKbxpt2RQI3WT
 4aK/UUgH9VCEKsS2J92A98psj77hhVb9t+qi95ZyxGUuSjWCMuIbPAMUYSvwil+rLkf00GyEp0i
 m6Q9CsFBTxEFUZ+di/OsmsmtoTuzw23kRhNL7dZWIiaVA+wgMjVrKGyeqVoexOBPmgilAocdvjw
 rOrmwco2kAjpSlWIbRZ+UPXQbfR5pmThJKXHN4lQGG/EuVJbvgfgPN3TnTdKV/+oCSgQaQLd9c7
 wFj1r3yKHqgN9UCzu5A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

Move allocation and devres registration of struct msm_drm_private from
msm_drv_probe() into msm_drm_alloc_priv(). This keeps existing probe
behavior unchanged and provides a helper for DCP to register DRM private
data before component registration.

No functional change in this patch.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 18 +++++++++++++++---
 drivers/gpu/drm/msm/msm_drv.h |  1 +
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index be00e72bc624..20bf751fb360 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -143,6 +143,20 @@ static void msm_drm_priv_release(struct device *dev, void *res)
 	/* The devres core frees the allocation after this callback. */
 }
 
+struct msm_drm_private *msm_drm_alloc_priv(struct device *dev)
+{
+	struct msm_drm_private *priv;
+
+	priv = devres_alloc(msm_drm_priv_release, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return NULL;
+
+	/* Register before component binding so priv survives unbind/rebind. */
+	devres_add(dev, priv);
+
+	return priv;
+}
+
 struct msm_drm_private *msm_drm_get_priv(struct device *dev)
 {
 	return devres_find(dev, msm_drm_priv_release, NULL, NULL);
@@ -1156,14 +1170,12 @@ int msm_drv_probe(struct device *master_dev,
 	struct component_match *match = NULL;
 	int ret;
 
-	priv = devres_alloc(msm_drm_priv_release, sizeof(*priv), GFP_KERNEL);
+	priv = msm_drm_alloc_priv(master_dev);
 	if (!priv)
 		return -ENOMEM;
 
 	priv->kms = kms;
 	priv->kms_init = kms_init;
-	/* Register before component binding so priv survives unbind/rebind. */
-	devres_add(master_dev, priv);
 
 	/* Add mdp components if we have KMS. */
 	if (kms_init) {
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 102b855129cf..eb41b3d97bf2 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -530,6 +530,7 @@ int msm_add_gpu_components(struct device *dev,
 			   struct device_node *gpu_np,
 			   struct component_match **matchptr);
 
+struct msm_drm_private *msm_drm_alloc_priv(struct device *dev);
 struct msm_drm_private *msm_drm_get_priv(struct device *dev);
 
 int msm_kms_pm_prepare(struct device *dev);

-- 
2.43.0

