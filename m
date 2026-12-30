Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611185;
	b=uAdBOr7AdhyMS7BTDQrlkV3LCfwsIUJSMKI+vtnl29G3XSAdJ/ghrKOTjbvObHS95T1d
	 0V1891BvDxQsaLNcpMTbXC71elzu/+R5d0RP5ipzHq1h9pPDrznkT3LBpILWHzhNHuRi3
	 aFT9KxIp/ea+rvFJ2wlor0T/L0qfknFvFJnC9n2wD5zuStZHEtHzrAwif0nzO0pcvozEI
	 zwX68Soyka840uRGac2217X/elaSSIJQmjlgi9yJ4h0eZBVa6s3Hr+b+qqLQhpBzR4UDq
	 6BcWB4ly2HS6E8ANa1Q2v80If0Q7X5g2o8ZqM6jxNr9s0K9lIGV1dAbL4/ieD64vIXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611185;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
	b=ixUzGXrXFAKjFgUGQN95WICfQqUXZsLPIHJ0cBbIj1ZbNPdh30CvEw/ascgsrImobo6q
	 tMDKsWSi3ZD2viZ+ydJ8KY4O0wUP3C3nnUhVlzqercKZAPXjM9goms1rji7dm22iglnyJ
	 nO0J5seEPP8L5PrTCbsXzZF80/1OBtvEkGsBoH4JisoRVvZNbyDymt+ApFnPQ7kHh/Ain
	 MM0X7ykn/IwBp+EzICG22FqDl8Z6eektNCIkwA3/bLpHOopFJKZmXyS4z+GvuTDr5JVvY
	 Zc2gGAHCBxI6kbyjXIKHMDCpcTIxKiKkJZALhvNsbckICXEz8I18wwKbVvMHsD3JE5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWfjRtS6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G64vQ7r1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA796606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA796606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWfjRtS6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G64vQ7r1
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbhQN1553462
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:13:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=; b=iWfjRtS62+ei1Y92
	PBFsxncUj8YsOrTmnjFrajnRxVHtEOPgBDhpUbKobdPYjTjYjp9t5JxXwgFZZ18M
	UzOHhB7kc7Nmyu09dPQXV+U0TdjvaeBeARVszlJdGzCev4yyNnEtfclsvpVr0Rj8
	B6vK4805xKFwJY01Vjw8/BY8LFncdWl6RiIUVcWV5vhBBVpXZaIOtDQO4nKYSzfB
	p7skjF8mQgQ7iFZQcy0jryvA+b9bupxi2mMH93tFmIwSDVcsHh6bQ4311w2TWMw/
	DK/M/5TCuVnxgFty5kIxST31mYFbWz3KcF+KIOXHlP1NM7eiKPxxTMZZKoLB1YsK
	KtwzCw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjne1ky9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:13:04 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb813188f1so6083310a91.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 22:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611183; x=1799215983; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=G64vQ7r1Eg8kb6hfLkmumA3Jmq0J2n0X4o3A1X4kE98VXsNervy3zm7GByvyt0nYu7
         LK+M9l9IBs8zvzwnlwBc/MeIY0LURtYlC66EVbD8vqaFsaowkED4T5zfTW4UTLnY2obI
         SJPMV1hh8QcNx/BN+7YEs/nq6c38iBdAxIPQMtIGQFSJPzpZd8IXI77ZAwa1n8vj5Kcc
         idrlMDTVKyIQ0likCA2BzjhVV0JUZrHunBAat7hN/oZGsBm/8X0lgdhcB+xII4yV0LXC
         IFmXdgw86LhaluBI3+UNIVaKmphTcYlnxUwN8KGVZH3wiOZXH9iQTptycKRyBq3wffla
         KCQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611183; x=1799215983;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=10I/MgQOpLBJdeAemPpn+wqSnzGk80HmQ3hg+YHqcibFc5mO87+rMQuVOg7wNEp7ST
         t7yTQZFKim9t14bFY/AdfnVxoQAza2+RgRTsZJQTmidRgfr4qrxfRsFx/xK+HZgG4zI+
         tm3FGdik4JgOroB+AafBDJ1rWQBYD6xQIy2ezVudts3HXvZxYBgp1J3IByqpDxEBrudm
         HiBMXm8fhVDITWMZwtRJ0wYFgAVdRI1h+wBR/mW7tUm2zRtNedIcymmTV3YNGmq6+VGr
         Hn9CsBp0RlByPqTXVv1OUl85T1Jht24AoSrAOLEUJgb2wxNkbVm94uLV/Q+yikEjmuCH
         QTyQ==
X-Forwarded-Encrypted: i=1; AL+hErHsp2FzJJCMQL0lEkFfbJc09rwQcQkGOZESPEd1kB2herJ0E4VuXDO54KlpEGM3rU/xk26aAkn3tvVMHM1a@vger.kernel.org
X-Gm-Message-State: AB4q+uELxD6Fz+NPOv708Svr2y2v3iR4TPyrUVF43PE86pHEPI5yVhEw
	z7fivtADrsdwG6uDMXWIavefTQBK7xGPuBC72R08W10uX9wKqvWFAyKf09BuQn2sidSKuIRXFsH
	XgnKTOV2e0J/DyTqsmYq9r8RoXdHvPqz9CYuXfabZk9p91u69R5GMUCrs3k8/RuYLrUxU
X-Gm-Gg: AZFdTZfuRlU8AUlUutPNouyk6U078e1CQD7sjBpgzN9TrmamO3/zaan1pksIj+ZDCax
	98p6xDSJ8Az5MByRnGneVmw4T/N7GTzMrxy8HG/V1LFhHDK7yTgVrNu7OXLTzGqtMc+1D2szfLU
	GDvTmt+1EoOjgjtprl8CAJPZRLfzrDJdr9ezeGBCFmX96LCXo5lxwvY0InBxJj7KVTh7NTueMQP
	B+gyPtzmBmis/kVkhUOGyc9llE7lKtYPEAxpROVS89utD2m5ehHEpfHN5Mw9UfMYcs8MKnHCxBL
	aQq6OBhu39IVEjW59UOrU3yyNI+ccQ7auwTdpSptjAGK7sg5ee+ptROrObiL4p6HolljNab+7+I
	+ykszb31jj7lA+hEjQ8qFRwCezvBMsjFtcZ4b7LcQJzUhuBTkPjjLgLqtXmYxIVfR313vykV+Ip
	ICqS52CZ3VRAV5lrjK9l8=
X-Received: by 2002:a17:90a:1657:b0:3bb:f590:adc0 with SMTP id 98e67ed59e1d1-3bc2105459emr10315632a91.54.1798611183485;
        Tue, 29 Dec 2026 22:13:03 -0800 (PST)
X-Received: by 2002:a17:90a:1657:b0:3bb:f590:adc0 with SMTP id 98e67ed59e1d1-3bc2105459emr10315621a91.54.1798611183017;
        Tue, 29 Dec 2026 22:13:03 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:13:02 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:35 +0530
Subject: [PATCH v5 01/25] virtio: Add vendor-specific device ID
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-1-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1122;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=GarfczuQMc+vTCQFOwF20nMoLmGibGyTdxH8fgzaj4Y=;
 b=SwmsF1yrQlQh1psOqDsZvkhUx19/jPxadq+uN+ggJ/bG1ejRFwpRfrT5TydfWX4+ndILRzCZn
 0EztJ+axu1hDlty9hgXzgJVdVaQSbXH8qU3AGp9f4ct3AX2Zy1qr+S1
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: vxhPcZEtHxKE_GaGgqGygVhA_CZOpCZG
X-Authority-Analysis: v=2.4 cv=Y/ZtIReN c=1 sm=1 tr=0 ts=6b34a0f0 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Gva-buRrl8eeyeTSwpAA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX/jMKgOHjw2Fk
 Qj+e9YJe2sw9zoNSKyoAz0bYri5DHqzSQGU7svnqljmpuXVkol8xB9umGiEjGlhQrKLbjOqkzxN
 9t2bk3CkZFhVSKGC3FCPfhIwqABNAlU=
X-Proofpoint-ORIG-GUID: vxhPcZEtHxKE_GaGgqGygVhA_CZOpCZG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX7lkv+41ezl1Q
 /vUS0V5beH9t0z2JRCEAKIVSrSA73KmIIH6GGTSAsSpiaEQ9UebLFxsBPKcyQCFCFByWsWNlVFl
 RKXdCD0h6zPJ8Fnk99y0LLoSsvCAbqdbYQtfTcrpjL42R3S42DEc7KBnAcTXreyBuPeQ4OqnRyR
 kQDnsTUZoZ8GJCgzCQHkpSFmsHdvzsftC8TkDYUDy3nrmriPcXqzKIh+NXXNkIcDeMyCQl15jI/
 2pTrrJKJsmzna4cjanOAgPh9Kbn+m8tjO2QjLsM+iut8BXRrv2YUVBP28yt+3CSraV4vsx+0wM0
 tLcXFWZ0+fhp55xXKyDSrbwhW75OjOmL0xr/OqH6HocGzcTkAYCxaRcmdT0JcelCfdWaKH+DL6v
 ngbcUjk2nB3IL3Iz2UpSlnHVh/KdGKxhOyDtYSKj0YWH6f4wjn+Xl5xP60mcrRNHFPfnHNnzUqL
 M2o3WoZiuS4v7cs5DkQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

Define VIRTIO_ID_VENDOR with the proposed device ID value 52 for generic
vendor-specific VirtIO devices. This allows vendor-specific functions to
share one VirtIO device ID and be distinguished using their vendor ID and
platform description.

The value is proposed for VirtIO TC allocation and must not be merged
until the ID is formally allocated. The DCP function driver should match
the generic device ID together with Qualcomm vendor identification and
the DT-described transport.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 include/uapi/linux/virtio_ids.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
index f9056af0c622..9a8b6a6a03a4 100644
--- a/include/uapi/linux/virtio_ids.h
+++ b/include/uapi/linux/virtio_ids.h
@@ -70,6 +70,7 @@
 #define VIRTIO_ID_GPIO			41 /* virtio gpio */
 #define VIRTIO_ID_SPI			45 /* virtio spi */
 #define VIRTIO_ID_MEDIA			48 /* virtio media */
+#define VIRTIO_ID_VENDOR		52 /* virtio vendor-specific device */
 
 /*
  * Virtio Transitional IDs

-- 
2.43.0

