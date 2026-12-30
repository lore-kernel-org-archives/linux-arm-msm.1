Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611175;
	b=k3Cfm4pR4A5JSaSwX5XjKALxZdooPzjcc6lO1GGDTfdgCNiwzXjUp29SKfU7rbTBpaI9
	 sb3sg5QmEIsAtQHu6A8eUqIwBuJDgwlLJVEqdc9lsGQnQqY1aJuiBzAb0FT8kzwm/r63s
	 KCEIrnVoxMdvP9Blq2trrrLgWdBmonncP2mvu/YxH+AjbOy9JoYs9USdL8oX3Q6jFixhY
	 MWZLKSRMeQAxRi3x9rA9R8Ad1AowT0NCMFQIQtouq68N6YP+Uu4RMVCLYfWPGLtWxTl84
	 B7/ivsdNXEfh9B0F8HDJGHuQVnkKNwUntZHBXa5E/7QxKXem8MO1uWM4lCcNL6qIUAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611175;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Kms+bAI8koXsmOz3G2vkPF0Lkn5LJBgScDToK9BVsHI=;
	b=yVBqlwxWdFr27yoeNMEc/GMyvCoTQciAreFI/ziYmJwN9QRIxRvoyIiUKLtr9zOJQfFk
	 rjMRZeh6l1cZsuW+Uy8SSir87lnHocbXuKEAri1nkBh+fA5VjAa7oTs6By/Fx3ugtn/qR
	 7fq4l5eMT/z92JJWmFBT/Ar4wGtaE3hS4vBB/VKD5iFDSQVhVfYeE2Ia3zeHHXW9IU61W
	 rgQUvv185nZ34FyknpDfmXkfoVWtgbD+rJyJ2ODRXI7oz4HHYnF8KbY+8tLLFltH/guGA
	 9Er9/RQhWW/EqRUn16Cm3wGYJHaKh6Y44NjXH2AimBTLlzbIgZ7MKQpc+H/9fG6h4YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="FS4sU/uA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ceGY9K7c;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09D8606A682
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A09D8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FS4sU/uA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ceGY9K7c
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNcC4m3610389
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:12:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Kms+bAI8koXsmOz3G2vkPF
	0Lkn5LJBgScDToK9BVsHI=; b=FS4sU/uAD4rDAaLd5DqgwSodhZSjQxSM2VjNVV
	MaUs7Jl8XQ0ZI/JmVix179EvgW5XIYYb91P50nJqY8Pwqxe1h5ogPonqSvrffivQ
	ryXvnLLLjGPg72Lj2Sqypu+nmm0kuzIaJMSQAZVdWZhMw3yzVRfeS8dYQMCnMhw0
	zOKCdAqG5f7HPYukyKRb5CHhwg6SVhljdRRSbRk0GF9N2XJvsIYCoLXWMn8yXMsd
	lHW74fYoVaaaxlLAWJXv7f2nq7pZjebNCHO7ApGYYmFIlivfiP4fIiCBLPxAhe39
	YNvJln6QemM8Wvm/qaFTP/xzNZQt96Enb2r/+hEh0wxGdXZg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnp9mkp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:12:53 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb93a6b92eso8491179a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 22:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611173; x=1799215973; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Kms+bAI8koXsmOz3G2vkPF0Lkn5LJBgScDToK9BVsHI=;
        b=ceGY9K7ccdYK8K9ZSr86OnchoiRTpD5WnIgmjOz0Re1EhfMXPO7DNtxRcwXVyIgiAY
         a8OssDBX29q/XuJPb0vViDvma5aX0p1NeI2qe5BeXEk1B0NC1+nxNE/JON6B2B/bF63l
         Z0i1sEX28eWfNa0EUqpf5ucML78/UCzW6HJ6BxBDyPTPsXZoNMHeOzeIs0p3LUPXtuXk
         L3NzRuoQduyvXkgyHdwGGoJmdziA6CZr7PLJw9wOe87SPS7eTtYj+Jy4KBgTusqwRiwc
         x6no4hS7zvchZPonmf2dBMH6c9V7D0/x2+wvtghfC3ej9YZJflsJhe4MZWvO3shiL9Ss
         kxMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611173; x=1799215973;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Kms+bAI8koXsmOz3G2vkPF0Lkn5LJBgScDToK9BVsHI=;
        b=U85C/PFbU7iZ5/whaxfSLdi7nLMNaMl+6W10T7kZCuLVyigsw6sb/ldAgZwrc2NrV0
         KWHiMus0anS2ad6XN9ELpsh7owK1EXHNdVU1fIwvuVsk5QEqXOpfWJ/Nhgb/npCmw9xh
         mA+p7yfeRggJsqpr359p0TTlxXO/IQvELxw51HyiikBnPfOSj+nDtDT8pwvTD9swHl5o
         oo9G6mRgt3Ek+3ILC2Y4SgJn+GAEnyNU52fa8391+1Qhxp/KXnQTx0at/Mf+BM0nXJc0
         czTl6wiu1hYGgamQKO7Pb6XPGCLcR+XwZ/gW0TLZS1HjIiGlzOXhXOK2Z9i6i5XnoCYr
         Bjzw==
X-Forwarded-Encrypted: i=1; AL+hErE7a5IF2F+Xb0fSKaCec8OqBjNUodyffXRLom1ZB4o21szVn4WLkKT4epV4DaviT/+uCS9B9hHaVoHWEbY+@vger.kernel.org
X-Gm-Message-State: AB4q+uGO9wtFOc/XSwauXOFYUa4u2IgVF0NG8EBwf9EEbxEL2aIC7d2R
	RdktZKyHqb5Xmdb1mxY3PJVF8jiREtxaTP2hS440df1DF302IQ5ssxMh1XO0rF5sbYfDXwSM0gC
	OQfc6un2KafFo/rd1AnDmURFXw3tUx5Ckp4xJ57/jqzfWMOuTgHVMXhVJ50GDnSHMNe33
X-Gm-Gg: AZFdTZcX/WqTSBKLWCw94DVlhd7x1RNS5bUcdxTfkTs+j0+wVgya0vFUrTqhnxQz/89
	3LNiOEXee5HcOmBe6vzckwhB1Hv9nO+elglm5N+NVhWdNoTVQfbPJ0I+mnJlqqGkmjWFdRHq+cW
	14nTtpZwZxlPfhm3Aur/i1oFJzvHr8LkUsHfz2oEVgkpgDAkMW8LEME5gtqdnns77HBYToXxRMG
	lW5MN1iWmGe5//uGD7jknJVjIgvGeMTXL54Q5g0Cu4gZzhPXJYK0FZgiOwNmebb/Hsy7YkQ3iby
	BDuZMDZSYxhnR5+OyoP9t9q1Lum70C1KUZkr5RZvSgq/SeGt4RmQdVkVRCVAl4P9YFgGwe4O3xS
	/y0w64PQE2MyJIJfM33KxmZa3arxAo0ZLEhec+eV/40OSvdeentMdrZDwUOMPf5ctANJePY7Cal
	juTVWRKEDB/tQ4WtITyRo=
X-Received: by 2002:a17:90a:d2d0:b0:3bc:ce5b:1f0d with SMTP id 98e67ed59e1d1-3bcce5b2106mr2305289a91.0.1798611172819;
        Tue, 29 Dec 2026 22:12:52 -0800 (PST)
X-Received: by 2002:a17:90a:d2d0:b0:3bc:ce5b:1f0d with SMTP id 98e67ed59e1d1-3bcce5b2106mr2305270a91.0.1798611172252;
        Tue, 29 Dec 2026 22:12:52 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:12:51 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: [PATCH v5 00/25] drm/msm/dcp: Add Qualcomm DCP display support
Date: Wed, 30 Dec 2026 11:42:34 +0530
Message-Id: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIANKgNGsC/2WPzW6DMBCEXwX5XEe28Q9wyntUOazX6+K0CcQG1
 Cri3Qukt15WGml2Zr4nK5QTFdZVT5ZpSSUN902Yt4phD/cP4ilsmimhrFRS82vp6bOHzAOOfNF
 cBDIArnbCItu+xkwxfR+J75eXLrO/Ek57zJ8j02PeqqaXjY0wYb8VdRURxmAtGOObqLzzKqILz
 oZGmgiIIHTTBiH2HA+FOA63W5q6yrdkyShtDbbWSR+FsLXUQktoYxODUc7F1ku2b+pTmYb8c0A
 v+pjw4lP/+XZEjmhVHWUgAHEeSjk9Zvjaq0/bYZd1XX8BP/OHHkkBAAA=
X-Change-ID: 20261214-jshekhar-dcp-v4-0de5aa73706c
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=12102;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=TkQ/lKIpylYwURY4JJKN38dOAieT5HXAukMTrCsXdOc=;
 b=byV6fyYWG5m3KduBjXSZAzB0xzmY1JasneD3UimY9moVmqWPRFbtlMx//5gYrTqRGD+Q2vfHz
 al+nFkUgkgpCB0e8B6Nhg9RNS4haPS91GtEU+v9dcAt5wCUMfzEE/sl
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX+PBADl887LrG
 AwxJqfVa/FemJ14CwtMIOjANj5ksJZGVsgX+DAQGZJ1Pnt47Soh3FhoSku2+/nDTI6q3nwjxbKz
 Mi6wFJ5HT3kF8kAsxWtYVxQLij/1CVA=
X-Proofpoint-ORIG-GUID: h4nTssHAiKXNrnOXMqzSpbk42p34YbPD
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b34a0e5 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=20KFwNOVAAAA:8
 a=pGLkceISAAAA:8 a=SRrdq9N9AAAA:8 a=tVI0ZWmoAAAA:8 a=QyXUC8HyAAAA:8
 a=zd2uoN0lAAAA:8 a=tA7aZXjiAAAA:8 a=7CQSdrXTAAAA:8 a=hD80L64hAAAA:8
 a=e5mUnYsNAAAA:8 a=KKAkSRfTAAAA:8 a=MkOu3c_ptsTcjno7gIIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=-BPWgnxRz2uhmvdm1NTO:22 a=kIIFJ0VLUOy1gFZzwZHL:22 a=a-qgeE7W1pNrGK8U0ZQC:22
 a=Vxmtnl_E_bksehYqCbjh:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX+l7dcfDrgeli
 Cg7rdgv1s6sLCYbtobo9uC6XfsuZaBkAODlktcMqgZKetU3ad96Y4Fb9lVhRFt3/13kaQt4zJxd
 6+CvnavuI9mhtIhQAJTrjy1k6hD6nxJt8NmpawzfI1vPdQcyxM+3JYb052/Tyey2JLa3CkJOxnD
 PGByocrxegD1cyhuAbk7E9kPOagWzj3PaII7ldw86CoDHBnyXL2zPzzaDgoCq9b9fS2ppLtCsHw
 jA9pX0u6NpD5LVQH4E5s8gRsxLoBgm4iYfgkS1SUIPwf4EYD9DdtlG5pbN44xI7NmGfUoSTOM+h
 bDLtytTUTmYlsLxWa7vxQElFCIQlNj81drm1VBXsVQ/HDhdeccr6Oj/wX+3l4SeQG5C466cK2Me
 iqqS0QFYdl3aA0cQW4Uk9afd5uVEQBXohY2ro6hbZ4+XU7TpAF9BWqBrHpab8QKcLfY8cfgVd3u
 1IwTJ/gLYlvxr8JZgQw==
X-Proofpoint-GUID: h4nTssHAiKXNrnOXMqzSpbk42p34YbPD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

On Qualcomm platforms using the Display Co-Processor (DCP), firmware owns
and programs the display hardware. Linux cannot directly access the display
controller, DSI controller or PHY, display clocks, or pipeline registers.

This series adds a DCP display-function driver as an MSM DRM/KMS backend.
It discovers display capabilities through HFI over VirtIO and translates
DRM atomic operations into firmware commands, while preserving the existing
MSM DRM device and userspace interfaces.

The series adds:

- HFI protocol definitions, packet helpers, command and response handling,
  capability discovery, and asynchronous display-event processing.
- DRM planes, CRTCs, an encoder, a DSI host and bridge, and KMS integration
  for firmware-owned display resources.
- HFI-based DSI mode validation, display power and session management,
  bridge configuration, and DCS transfers.
- A DCP VirtIO function driver that carries HFI traffic over VirtIO queues
  and handles the display function's DMA and IOMMU requirements.
- A DCP IPCC notification driver that wakes firmware before registering
  the VirtIO-MMIO child and coordinates notifications across suspend and
  resume.
- Device-tree bindings and Hawi device-tree support for the DCP display
  function, framebuffer IOMMU context, and DSI connections.

The series uses generic virtio-mmio instead of a separate
Qualcomm-specific host-transport series. The DCP platform driver initializes
IPCC, sends the wake notification before registering the VirtIO-MMIO child,
and coordinates notifications across suspend and resume. The DCP function
driver initializes HFI, discovers firmware resources, and registers the
display backend with MSM DRM.

DCP is integrated as an MSM KMS backend rather than a separate DRM device.
Firmware reports the available display resources and owns the display
pipeline. Linux retains standard DRM/KMS atomic, framebuffer, bridge, and
event handling. Firmware delivers display events over HFI, so the display
backend does not require a host-visible display IRQ.

The initial implementation supports the DSI output described below.
Split-pipe, multirect, cursor-pipe, partial-update, DisplayPort, and
writeback support are deferred.

Testing/Validation:
 - Platform: Qualcomm Hawi MTP with an NT37801 DSC command-mode panel:
 - Display console screen comes up after kernel boots.
 - Panel initialization and DCS transfers complete successfully.
 - Suspend/resume works.
 - modetest -M msm-kms -s 36:#0 -v runs at 120 fps.

Device-tree topology
====================

qcom,dcp-power (IPCC mailbox and notification IRQ)
  └── virtio@N (virtio,mmio)
        └── display-subsystem (virtio,device34)
              ├── framebuffer IOMMU context
              ├── port@N ──────────────────> downstream display endpoint
              └── dsi@N ───────────────────> DSI peripheral

The INTF graph endpoint connects directly to the downstream display
endpoint. Firmware-internal paths, including the INTF-to-DSI connection,
are discovered and managed by firmware rather than described in DT.

Runtime architecture
====================

Linux DRM/KMS
  └── MSM DCP KMS backend
        ├── planes, CRTCs, encoder, and DSI bridge
        └── HFI command and event handling
              │
              │ VirtIO queues
              ▼
        VirtIO core / DCP function driver
              │
              ▼
        generic virtio-mmio device
              │
              ▼
        DCP firmware
          ├── display pipeline and resources
          ├── DSI controller and PHY
          └── display clocks

Probe and initialization
========================

DCP IPCC driver initializes the mailbox and notification IRQ
  │
  ▼
Send the wake notification and wait for its acknowledgment
  │
  ▼
Register the VirtIO-MMIO child
  │
  ▼
VirtIO core binds the DCP function driver
  │
  ▼
Initialize HFI queues, send DEVICE_INIT, and query capabilities
  │
  ▼
Register the MSM DRM/KMS backend

The VPU IOMMU series provides IOVA handling required for firmware-visible
DMA mappings:
https://lore.kernel.org/all/20260926-vpu_iommu_iova_handling-v5-4-0322ca5dc10c@oss.qualcomm.com/

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
Changes in v5:
- Removed the DCP genpd provider. (Krzysztof)
- Updated DCP mailbox/IRQ routing and drop interrupt-names. (Krzysztof)
- Described iommu-ranges as a uint32-matrix in the VirtIO-MMIO binding. (Krzysztof)
- Fix Sashiko comments

Link to v4:
https://patch.msgid.link/20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com/

Link to v3:
https://lore.kernel.org/all/20261126-jshekhar-v3-dcp-v3-0-f1e9d7505039@oss.qualcomm.com/

Link to v2:
https://lore.kernel.org/dri-devel/20261026-jshekhar-dcp-hlos-v2-0-7cf014efdee1@oss.qualcomm.com/

Link to v1:
https://patch.msgid.link/20261015-jshekhar-drm-msm-dcp-v1-v1-0-48aad0fe4f72@oss.qualcomm.com/

To: "Michael S. Tsirkin" <mst@redhat.com>
To: Jason Wang <jasowangio@gmail.com>
To: Eugenio Pérez <eperezma@redhat.com>
To: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Sean Paul <sean@poorly.run>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
To: Jean-Philippe Brucker <jpb@kernel.org>
To: Sumit Semwal <sumits@kernel.org>
To: Christian König <christian.koenig@amd.com>
To: Philipp Stanner <phasta@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
To: Saravana Kannan <saravanak@kernel.org>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: virtualization@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-media@vger.kernel.org
Cc: linaro-mm-sig@lists.linaro.org
Cc: iommu@lists.linux.dev

---
Jayant Shekhar (25):
      virtio: Add vendor-specific device ID
      dt-bindings: virtio: mmio: add iommu-ranges
      dt-bindings: display: msm: Add Qualcomm DCP
      drm/msm/dcp: Add HFI packet helpers
      drm/msm/dcp: Add HFI device definitions
      drm/msm/dcp: Add HFI display definitions
      drm/msm/dcp: Add HFI panel definitions
      drm/msm/dcp: Add HFI VirtIO transport
      drm/msm/dcp: Handle asynchronous HFI responses
      drm/msm/dcp: Add generic HFI display commands
      drm/msm/dcp: Add HFI DSI and panel commands
      drm/msm/dcp: Add DCP CRTCs
      drm/msm/dcp: Add DCP planes
      drm/msm/dcp: Route HFI display events
      drm/msm/dcp: Add DCP encoder
      drm/msm/dcp: Add DCP DSI host and panel support
      drm/msm/dcp: Integrate the DSI bridge with KMS
      drm/msm/dcp: Register DCP display pipeline
      drm/msm: Export GPU component matching helper
      drm/msm: Factor DRM private data devres registration
      drm/msm/dcp: Add DCP IPCC power notification driver
      drm/msm/dcp: Add DCP VirtIO driver
      drm/msm: Support KMS backends without a display IRQ
      drm/msm: Register the DCP backend
      arm64: dts: qcom: hawi: Add DCP support

 .../bindings/display/msm/qcom,dcp-power.yaml       |   96 ++
 .../devicetree/bindings/display/msm/qcom,dcp.yaml  |  177 +++
 Documentation/devicetree/bindings/virtio/mmio.yaml |    8 +
 arch/arm64/boot/dts/qcom/hawi-mtp.dts              |  108 ++
 arch/arm64/boot/dts/qcom/hawi.dtsi                 |   52 +
 drivers/gpu/drm/msm/Kconfig                        |   25 +
 drivers/gpu/drm/msm/Makefile                       |   21 +
 drivers/gpu/drm/msm/dcp/dcp_crtc.c                 |  818 +++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_crtc.h                 |   87 ++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c              |  791 +++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h              |   62 +
 drivers/gpu/drm/msm/dcp/dcp_drv.c                  |  216 ++++
 drivers/gpu/drm/msm/dcp/dcp_drv.h                  |   46 +
 drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.c           | 1042 +++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.h           |   75 ++
 drivers/gpu/drm/msm/dcp/dcp_dsi_config.h           |   72 ++
 drivers/gpu/drm/msm/dcp/dcp_encoder.c              |   29 +
 drivers/gpu/drm/msm/dcp/dcp_encoder.h              |   16 +
 drivers/gpu/drm/msm/dcp/dcp_hfi.h                  |  264 +++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_core.c             | 1231 ++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_crtc.c             |  178 +++
 drivers/gpu/drm/msm/dcp/dcp_hfi_dsi.c              |  166 +++
 drivers/gpu/drm/msm/dcp/dcp_hfi_dsi_config.c       |  629 ++++++++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_encoder.c          |   60 +
 drivers/gpu/drm/msm/dcp/dcp_hfi_kms.c              |  348 ++++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_plane.c            |   44 +
 drivers/gpu/drm/msm/dcp/dcp_hfi_priv.h             |   47 +
 drivers/gpu/drm/msm/dcp/dcp_plane.c                | 1125 ++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_plane.h                |   36 +
 drivers/gpu/drm/msm/dcp/dcp_plane_state.h          |   37 +
 drivers/gpu/drm/msm/dcp/dcp_power.c                |  300 +++++
 drivers/gpu/drm/msm/dcp/dcp_power.h                |   16 +
 drivers/gpu/drm/msm/dcp/dcp_virtio.c               |  339 ++++++
 drivers/gpu/drm/msm/dcp/dcp_virtio.h               |   12 +
 drivers/gpu/drm/msm/dcp/hfi/hfi_commands_device.h  |   78 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_commands_display.h |  105 ++
 .../drm/msm/dcp/hfi/hfi_commands_display_events.h  |   90 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_commands_panel.h   |   27 +
 drivers/gpu/drm/msm/dcp/hfi/hfi_defs_common.h      |  182 +++
 drivers/gpu/drm/msm/dcp/hfi/hfi_defs_device.h      |   61 +
 drivers/gpu/drm/msm/dcp/hfi/hfi_defs_display.h     |  464 ++++++++
 .../gpu/drm/msm/dcp/hfi/hfi_defs_display_color.h   |  247 ++++
 drivers/gpu/drm/msm/dcp/hfi/hfi_defs_panel.h       |  287 +++++
 .../gpu/drm/msm/dcp/hfi/hfi_pack_unpack_common.h   |   79 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_packer.c           |  106 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_packer.h           |   65 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_packet.h           |   76 ++
 .../gpu/drm/msm/dcp/hfi/hfi_properties_device.h    |  102 ++
 .../gpu/drm/msm/dcp/hfi/hfi_properties_display.h   |  480 ++++++++
 drivers/gpu/drm/msm/dcp/hfi/hfi_properties_panel.h |  198 ++++
 drivers/gpu/drm/msm/dcp/hfi/hfi_unpacker.c         |  157 +++
 drivers/gpu/drm/msm/dcp/hfi/hfi_unpacker.h         |   77 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_utils.c            |   62 +
 drivers/gpu/drm/msm/dcp/hfi/hfi_utils.h            |   56 +
 drivers/gpu/drm/msm/msm_drv.c                      |   28 +-
 drivers/gpu/drm/msm/msm_drv.h                      |   12 +
 drivers/gpu/drm/msm/msm_kms.c                      |    2 +-
 include/uapi/linux/virtio_ids.h                    |    1 +
 58 files changed, 11607 insertions(+), 8 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-jshekhar-dcp-v4-0de5aa73706c
prerequisite-patch-id: eecfd66a55b8f2b7b2fc7d76d815facca0489d00

Best regards,
--  
Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

