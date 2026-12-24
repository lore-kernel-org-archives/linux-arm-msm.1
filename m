Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091865;
	b=sCT1xSlzTBufRRF00njeBQlmC0uNbcXL1fLt75nKrstPtWkmL5NcToyNEDL1GRKVVNdB
	 3InynThaRSWBh7v0exD60M/mtkqScca57BHpXqZ6mhqZdmhl+S2q1uHCXhn3LW8Np6T24
	 SZJZWM7p68I1eQ74u+5QbnfBEc/iF6ABgZguDRPcq7JQA8ksFziG+/FOyaS7xCyjNrHNc
	 OrUr6tC5r3leazWuUwLDDBK/Wsp72Yfd18+lXU9XwVqusswWdGwCCyd0dJ6Jy3/FZ5gts
	 zdRk03wgvP+uP+VgzOg7NB/okBNBY5Aa7whVmQcEXT7uMFA7S7m6WLyT/F90HG8dd8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091865;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
	b=Dr7QMA3f3aZBhGOG91U7sjX7A1jsx1T6J4td1XLBEArGCPqAJzqxMt0PM99l1YoOHLQU
	 vDvUK66vl5roJkzDbF+S/XYBK43qj3ASmNrqmmWZ3c4iNEvRirXTo+O4JzYQtYmmF9iZq
	 7D0xjwa54bvVmMs9v5W5syqzrX/kIUsbcBUo05s9ihFdmUXWWy1DmfkNZULl+dyfN8cEs
	 cqxg1prBjLMY16A6bPDhsHhU7mn7NDaaMqevYrZuxVB6/dgYv07oCyHs1QYlU1aVUE2RV
	 zDuRW9ww+gbbBZ2VOc35lp2hwdienPgnlojU+4J5PumphWKMKFlzYFS/6dKWbNtBK2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QNqcSiPq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q8xSe8n3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89529606A338
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89529606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QNqcSiPq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q8xSe8n3
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SjFp3860364
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:57:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=; b=QNqcSiPq8RaXGPUj
	n1tliBudGwwJtCxE/laPTRqgzUqoejlPK5u1p+wj6gxcKZiGL52RE201l1ZmRakM
	gOhUSQsGN4QTU0WAPF8zjjdLug21r6sXHR2Lud1FDpdqfDpwTm5XelJcFHG2Ekrf
	emceiCXe9nY6P7w1pHVxUWcb9K25dYr16X+zpLdNwSlq+q1jAxjjyg+pyS7s5isJ
	kdq9iaeB6ueoGi1tjBxZsHM0UXGDliZRkMTNPAifwJZnMyrf/06peLjhur8GdZj6
	NVeCXF4bNf085s1PcHuLjnCiIKunndmVCW1zp37mbzyBNk/tkEYMW9TcI4d06mUw
	gOnpvg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2hf3u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:57:43 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so1935229b3a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 21:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091862; x=1798696662; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
        b=Q8xSe8n3BN2C1Xo/ruWobpN18coKory9bpbtKegXDPH08vzqjUOrLspMZubNp1tM2T
         ZXmZsIO7fni2F3e6vVgO6eksubJKfcoyDOucYozeP8bKLPnSo3g9PYkmSPN0Xb8BV68V
         InkjCkVo4YqrZ3XVLcFcEdv7YAM7kTLcLq/0GcoXNxhZ/L87yBtwNdEeF8TJsYb+sHaR
         vVCXza3i190E8AIwxhJLvgrIf4rcG4Ju9s1fYWMT/Cmm8Krj6wwUyEBW5onmnNyIlTfU
         MJW9Elun34Qftj2bqFV6p4K28pQrMxAtDMjb5/DURVUTVIJHbqmk/ALqV4tuPpgFY2l2
         383A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091862; x=1798696662;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
        b=2EYUlA0z3wsX/q3NvLsjFAYjKhWqYEg90lDxknMdb0y48aqbyfezfV47yroKKKcwz+
         Gp4iCmyRHZPjC0bPhdUC+0X4zI6MuuIKgNNwW7EOwsLwtOSA4riujMNSBVG1p0WmpbS/
         CUsHGhBFLzlNeXFBe0eriP8uLlJ60Uk98gn7zFeh7cvT6d50TP0tC3+aO5DAfXvCaV3p
         pb1vrpTsTrYdmSgOWWi1PeXze+oCud4Oe45uzSaP1UD1d2lZQViR3VbgGXOvQQ2CiMYv
         5Rt+51Ul6c/F0Ibsi9nsMOO1rx7ZochxgiIG7g0JQkrWLeN9Kk/IO14GLP2m9xUQIzqr
         YcZg==
X-Forwarded-Encrypted: i=1; AL+hErFc20p2hDXKJEikePYHycJp+M3EitIbrcaw0CCZ9+Vm9R6ypWLMdRZCp7sqeuobBb6Lmn+WbDJV04Mj28TP@vger.kernel.org
X-Gm-Message-State: AB4q+uGQyY3KgJQQBi5g2OInVwPz16+OymvKKLwAO5PgkeXuhn9D0TrS
	6LcHnCj70BcEA61LcFTRQdHKdGmALupgvuEvyYcN2axBvP370J24RpZYyG5wGDupc1kPrwjgkwj
	Cqmtw/Ufy1BA15o6b7viWcWKd9UNtLlNeB/ycLIe4qB52+woE3OoTiW2zQYaD2kv5gquh
X-Gm-Gg: AZFdTZfzbyaZ/cQAozxguF1i/+hVDU0zpQFMSV/zDts9EtikyE1JOrx36MnFB2jcILL
	qNLFnK/ET1x/8vQPwodmjnkn+5KJ4B0isz2m941MY1bpXurmQ9PMosn02yTtbR9Q/q8gl5DRsGJ
	Ky7nTNXW72TTUw2hui9QkSbBUeqJJ5SBX0NIjlGqlzEP/3jhpu9xcEv3mbNc3tZqtGB4TLPhMCq
	MAvv47cw79+AIsagCXtOrFUK0O88guYxjf3sFOPV/ymaxP42nkjeUojW0B15fydaD8rdIzrIkJ/
	FssuqM7Nj9PN3EuhlyVwt8nDmc1Bko3QHo4NPYAIdnIZecbSrbkVi/jAtRqB9CP6ZH5B8zBzeWl
	Lf/Dhob0mA7e5bnC9Hfd56i2jxWtpggJhm4CIpxUGGgImzFwaTA/caGfmm+4Uu6aDds9r3Peh0W
	hhMMs311yRaVwbG2R/Jao=
X-Received: by 2002:a05:6a00:189a:b0:8f2:4125:192d with SMTP id d2e1a72fcca58-8f274dfcdb7mr6286398b3a.33.1798091862442;
        Wed, 23 Dec 2026 21:57:42 -0800 (PST)
X-Received: by 2002:a05:6a00:189a:b0:8f2:4125:192d with SMTP id d2e1a72fcca58-8f274dfcdb7mr6286383b3a.33.1798091862021;
        Wed, 23 Dec 2026 21:57:42 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.57.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:57:41 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:02 +0530
Subject: [PATCH v4 02/25] dt-bindings: virtio: mmio: add optional
 power-domains and iommu-ranges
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-2-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1393;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AoAnXnxGGolysJoiIlDy99yRq1930JTTF0vTJ7Q8vBw=;
 b=bO5fXnfLqxb/QIqpsE98vUWkHAUfT1IDMnLvGfxL7mRxaZL+vLuhK+Lu3e6IJLaaIVKuhGifa
 qpRK+/j9ay3CXHMj6CbwYE3RyVCnykKQpqSjpbhnYl0TmEsDDp0BN1V
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX/KdlRAwP+TVZ
 FM1NxX68wSbwI9drsGMTGztZnKQyUCXdgeFPQ6QNqqCPc+kVEll2OMA3xYsSHx/fZEd/GOQD1gM
 +pNyjPNnfKvcOYsAxTe8xGfa2IrO92wvscL5sWytPaueWMaGsxf/yGFy19YsB/cj/dnTHOrr8ob
 w8be4L67nn8YJ8kkzDRGOKTuxCecSrZkwvc3HDq8ZRRc+0+TEaNcPqONi3tAL3zSFtM/nBh3BnI
 Fi5PV6h8qCbNtAgOgAp/MY5nLArmYFXwvwn3qSfzpyubjG5FEDMHg2CTIfZvVX9RV/7JAWtosUC
 UibC0u6+f5dS1LH8UjO6P/gtgRYJR+8Bb+hWFG0vYaITvfFfUGwz4IKaC3tl2eqBoYBkDsvIpAc
 a4dk/pEYewX939txSeZLuvSiKr0gyGEtxDLJt3QFiyjzkWQB/rv1VSZ8L1v6mg6HAZQfpGeeLxm
 KrDqYIj59SKcKt+OBqQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX1o41I/3l4Bnz
 /Rr6Jkhr2NSy9/GS7z1YkiVg5tmAZuyEz2jyGRTAl10LQCAg5J8X3xztcC8bc3dSigKI21ZKNMs
 cixs43BE+GKCaTMwQtLXdaBzJ49Bczc=
X-Proofpoint-GUID: DZbchmcAWUZ7wiiBid8MZdxlBLb4rfGM
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2cb457 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=x1HAkEAbD1Cq_DHxxPwA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: DZbchmcAWUZ7wiiBid8MZdxlBLb4rfGM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

Document the optional power domain for accessing VirtIO-MMIO
registers and the optional IOVA ranges available to devices behind an
IOMMU.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/virtio/mmio.yaml | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/virtio/mmio.yaml b/Documentation/devicetree/bindings/virtio/mmio.yaml
index 0aa8433f0a5e..f71c8487a50c 100644
--- a/Documentation/devicetree/bindings/virtio/mmio.yaml
+++ b/Documentation/devicetree/bindings/virtio/mmio.yaml
@@ -33,6 +33,19 @@ properties:
     description: Required for devices making accesses thru an IOMMU.
     maxItems: 1
 
+  iommu-ranges:
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+    description: |
+      Usable I/O virtual address ranges for the device. Each range is
+      encoded as an address followed by a size, using the parent bus's
+      #address-cells and #size-cells values. The address is translated
+      through the device tree bus hierarchy.
+
+  power-domains:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    description:
+      Power domain required to access the VirtIO-MMIO registers.
+
   wakeup-source:
     type: boolean
     description: Required for setting irq of a virtio_mmio device as wakeup source.

-- 
2.43.0

