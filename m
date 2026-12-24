Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091854;
	b=wpQfq4VjPo7s3oe+iAfH3BTFNU89pSj4A9/Bq/OLGAybsG46vLB+RoajQbraB3sXdE62
	 QO/4EnlaYSQS1TZO3peHgeILhm3O6InTpjwu8Sls3JxnhqwpPlStmI0jdi315GkylD+2h
	 MePa9ZjDkeVCI85GeGQCtkbkH6lsebTgo8d2xaO/CL0h21S5MGw0Lk2qj6g3RiqZ1b3R3
	 UiiU9qryF9ruT1+b9mqInAEEpnawY2KM2q83v5TTTrnHNLzaWCJaI75c/vze0SAeIpwon
	 ssyFWO2UnBxLiU1jckuWhkAxK4SeMu9wqa8GGgS3lAKcZ2fZ8Kjrfk2NJm6GR8W90LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
	b=Q5WMp3dZp6fiTtkbYyUwMV83j7ts38OqkCljMCh7AF2IYhptfdgTYDRjEn/nV4bHL8mS
	 m3pvfl9Y1RNI1BILwrPP+uP0wAIJ1EYgevnfsXkwO4DilukaDtop4sLjCQwQyPbVGdbSy
	 1iZHP1IiDK79qIsNWjji9WZ6KcgiVjTb95ymXF///upJqNCP4RGIGaGAdFqic3Sr29cEE
	 XH2sc16LWphtPf8lBb/aGt0BV8OvTXPapQGBZfOYU/HwZ0CwBVrdmsmEpjY8MNq0H6tNp
	 4nWEt9Ns+VpmzbIkJCZxz9tsdvMSZoYUGeZb09t6QY2gGWjI151lvyfcJGBKfiT+tUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f8naPzHt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XNgtiq4G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB7B606A336
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB7B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f8naPzHt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XNgtiq4G
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SPYX3367258
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:57:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=; b=f8naPzHt5idwRPmw
	U4ZBZNAATvKRYQvJHruDGHE4nEMS5RqtCRTpQ38bRn0QUDmrekGwDTZWczsuNfcK
	CpQbBeOHwpko6S57zbqBpHObjioQXRhbVPX4KUBbep1Ohow6NbAw/mMgunTN5AvN
	7BmyweFWav5tYd+pY12N86pYhVS6sLl7sE8IgBBLlVA5xWupxvRAg0jAPqVUgJQ1
	GQV+bdgAPaXfqtJbKaDvYUYydhZEkxuAlwPgV7Vg0G/8kl/yZP5qHuMvVcr3BLcD
	DFoKmtngCLnwJn5E8RsboBhf04v5j8yMLQQ2kHHSexbn/P6ryG6NLbk0yzEcTSXD
	Njk8Yw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0u5gh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:57:32 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so2070900b3a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 21:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091852; x=1798696652; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=XNgtiq4GrxHJ7Bkwmpmk6rBqZp8etyPbNtoHvm0fTfRxLPWehtZQ+iCwji5K+hYbPr
         8WZmsOkjHERGDdxPS+6OieQZ8H78MsfU9Q3cfQdzVqlGN2/0e3B9EaG/TK9RczqR2KMp
         Kml10GAozITHwjo1CdaI+RNJIH0Wr2SqHxS9Aw3rIc8e6SGkGeVQLB3v2H5PGisL2dOT
         okawwsA+xHvmb3U/6RQ8t/L+IUorxwg+0drSW1CC8z75lry0+z6I4d9pNIpBxUOl0DVd
         cqH1HZw3u3y3Y/XSY+T36/A/qx/0oWksRS7RvlewoSzlOtSt5LgImDPDspvIOuzkaTCg
         fG0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091852; x=1798696652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=NLyJp24lZY7cQRECdj4YgciKwfW0F9Kl0i3WwX93/+Dosmg82aCWcZ8np4cSlDjyiY
         RUvX4ybfpx1ON+oOME5+bq0kyNB0bEdewtzd/FK9u9+MCMtul7PL9+SWQL7JLyI1Bf6s
         H+kIvKttSp9MS/Rdui+y4KvErlz+8LdSLMk4tbDyT3EWq4KoYUwTFEnLYwGbkLheWCve
         zPJo45jnBnu+0L82mfYIBj7iZHWpkNYX/48gN1gRCGrx8wWDvHiLTg13LxZmns2U75B6
         Yx7E4i4IuzVy7xHtgU98D50y/Pb5DGtAPQHdCymn50gszrEZuI22ScG3XfEi2nMdGZ86
         N00w==
X-Forwarded-Encrypted: i=1; AL+hErHhPVwRUHJP5o3TUMQ3EYbAs9cs2ntkKTIH2bII44XqyusdEeY2pNWI1dUBnJqrldNOG0NIWLmcTtBeOmur@vger.kernel.org
X-Gm-Message-State: AB4q+uE2WNPuxuy1MlKuHtC8Pn93cny3wiIppRG2Wf1hMck8gXQ7CM4I
	vRgzNwMXY+heL6l8W28jZ33akkSRDDEu65M0mU7w+fR9bGl5ZtMENEfuhzV8PlCW9wb3X4lJroW
	oozAL7i/Gs7ML7tGgt5g8G7g6I/8WcHBOpimwSb+rCWgADAmkrn5rQtBxZgAEXZGcSzN+
X-Gm-Gg: AZFdTZcXgidLw5zcEEpYXZi8/+8CtRT928fDTcupqEvNE1NCHpVDED8W8gUMhpxs5cb
	Qok7OrHexTFr52IE5XFfkpapep+ks5JW7Q/U61usixPQRRRqvS/zQKxwveu84DDPuMrPJuwtXwe
	1Hvkg7HaZ6PexdVL74mbt8mGp16Fa8sfFIsOdvOHmOgtNK1NfhAGrcHZmNihHIL2WHhoL5SSZX5
	adlkRkxT4MHYD4MrRmxYjZFabBp4Pmx1fpO5u9U7HPvs9Pvlk9M42IjFJnQGkoXaFhCbwOoqV3n
	xFOXcvHLd70UtnRomFC9AAjCWMPd1QityOv0w71bVR6CJ/nt685p5q30cEsogJ+DLWt5tGzE+GK
	KMy5layklaLzigjI0udffnOxeRmnAgCEks62k66QW8ql1DkP5SKQVup7pz1LYnz0vadOWWlMWuH
	aC2EOcrErZIHAS2mBQ+/c=
X-Received: by 2002:a05:6a00:f8b:b0:8ef:1d06:75d2 with SMTP id d2e1a72fcca58-8f274dfbae4mr6193884b3a.47.1798091851739;
        Wed, 23 Dec 2026 21:57:31 -0800 (PST)
X-Received: by 2002:a05:6a00:f8b:b0:8ef:1d06:75d2 with SMTP id d2e1a72fcca58-8f274dfbae4mr6193843b3a.47.1798091851227;
        Wed, 23 Dec 2026 21:57:31 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.57.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:57:30 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:01 +0530
Subject: [PATCH v4 01/25] virtio: Add vendor-specific device ID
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1122;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=GarfczuQMc+vTCQFOwF20nMoLmGibGyTdxH8fgzaj4Y=;
 b=mjuTU8sOv7RxsoIPJv8wpKpTuPIOWobERPQEeiyXFB1hZL+Kjx3s1jMSaCH64qzBd2N15Y5dO
 X7QihErcitCDO0RToAs+lm2qHRD28YKx1DtOnOhgNE0YvI2Ng/Y+dfk
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX8uAJF6E4nj2Z
 q+2g+JjfxwgSANvMa13dB29RAazzZX58PWON60m3iAJq5zOT31HUCB1uOlqAZ72owx+RBYD0bog
 MnqArqsZIBR0kViesG5+sbWNi+wtcs7tPG/Y6Xb/0crfVXNqcYM2KLN+JtPoNWYXyTgZScf32az
 dVFqtCSHe/8avnqArs2nVUX98OW1TPBNSmi1RcNRJqe4Vu3XAppTU8r9O8VcP5nxgvebAJV9oZj
 UtrxfaXA3uL4gdRTDtOgF1txIJHEEK41GVGYRfVfdqOT6lk87LcjFgDjjHMwKhdMpGdGNC8mblv
 jGNrJPpj+jM5WkqptPypoFcVxJz7ADY+peqQf6J1KpSqTA4qGXUrq8vAW6eLt484Z8tbGpJIMRe
 dmxGw/yblPf1r0kzyjz6zbKtQjel+ljBhIXHZ3nECauegwjMPzsbdTLQIYLtNAuJPpp54Z7ZKYu
 i/tWUWi1s5Pxa0rV+xQ==
X-Proofpoint-ORIG-GUID: Ecdb5NAutJ2VVOep05GEWmygHQToctH0
X-Proofpoint-GUID: Ecdb5NAutJ2VVOep05GEWmygHQToctH0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX9ZwdgYk/2mHv
 Trrrf+wekcbhXHlChWld6p5QuTMGppd40hi5rNdB87+MhoXiJ6RopqoN5G5WNp8LT0ieEn25w2X
 8fncXydPD8hXCOevGkihQ6TNH2IakMs=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2cb44c cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Gva-buRrl8eeyeTSwpAA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023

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

