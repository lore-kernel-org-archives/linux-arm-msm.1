Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436199;
	b=HYMSvMTyuQfphXHLRltXAVvpXFztUDpMI8ZCuMtstJKcGvCk7d6zLPJU11s3Qymibz5/
	 BKNZk80klXIy6sP+bOzrtLaSJIXNlu8/JEYfyEkEDxEXKZoaca8uOzckvnx+BUE1gmnVY
	 MEkvKx513afBXz2xZ6tZAiegHBN92OvDDxc9l80pVEPznco4z5UHNfLMzUd1eZcO9lKcq
	 ajyyrJ8X9VZLy8VuFMbhiXJ56u1sHd6qF149oUbKsdC6reAS607rDErYkczD1XgIaimsd
	 ojKrQYGmNdvsHmjMHYk2GeRHLlY/XxD4lfQlFxcGRnru4lIebwrBDQBnR0r0QjUP6ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IeT1SekTsiCV8/qIhuKc2UVkvxdOsUMj8OnNcp2xvq4=;
	b=tfSL7VLf6r4E1w3abZgeh8Eke6mv1upRqKGg52wFaosA2yZhKhGtPPuwlLbt1RVjBhfk
	 C4l4YFtB5FSNpRdt0e6pWCfVuhxxBsXr7YffJXfOPcm5kDGyOO87tmBx96GlKRljdhrxi
	 F/wEBmHtrwAU5xF34fBPHGiNGQmd4NeV4rcusw07cyCXEyZGvJq1eb6I5Kc1lyIgzSvpx
	 H9BwbARwkykHKq6MUoGxrbwqVCnrGbOJ45Su3j7ZmObA22LKITpyI5wuiT9/BAE3mmwdS
	 GoWxPynGReAyj6a73/wg+oP/1zvxx91HzR1oQMUG2ORcq7grTW6NcTJvmC+GV3cV+Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KVplm/q5";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="i7gHqbW/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7288A606A69F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7288A606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KVplm/q5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7gHqbW/
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3ovxx2711665
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:36:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IeT1SekTsiCV8/qIhuKc2UVkvxdOsUMj8OnNcp2xvq4=; b=KVplm/q5/y6ox3wu
	LCQVtKzppZ1FqnF9sVNs3tbGQUSIKHj17SmLxmvIWalAJLBZK81t6O+ceqChJ7Av
	wfibJDhn20bsjpQmM0cnJ7adfheB1XPHEYd+AwkE2d6HcjF/Ve78DYmUbP23db63
	C4liDdXP4w98l8tJE7LkUARfcLmPrTmPQtcxLt/xsUumVUWpbifIQ408rqxtCZcT
	nD+S+/RydG6UjtZtMGL2UARAeCru69Cc7s78oHsTKIN6aEp1NuMSD0c8Nl2RBgyM
	2d09tLFQHXJurVNK0rcQ8WbTbRvFl50ZdZTa31nqUFsS0DhpQmMynFjXMe5NPlbs
	Yl/rpQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrm4wv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:36:37 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc3799ae1bso1902784a91.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 21:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436197; x=1799040997; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IeT1SekTsiCV8/qIhuKc2UVkvxdOsUMj8OnNcp2xvq4=;
        b=i7gHqbW/PebXYw0BVRLSDfpsHM7qcHoNhfWNnfzgwk4Y0HPFSIyl4BPP/D3+aFVIkC
         TcPIaPg/TfRPeAEmnipJtxix0H77IPonifXIdnP9cx5otNHvXjubs7eiq7Zu3A/o+QYp
         RkTE3hDeKw+iGqSDdU5urWpQZcvhMWi5YfYDpaMrOOnx88RFGpU7ZgL1UoUlaciDzaYh
         umbu77H1NsARxDdW8NGBQT3KjztUCuxQPb6i0LysTYjqmBf5lZvhyd8Ajz4DzMB9aX1B
         L6VeW+Q8IDS3yi6RnHFrDrjSmziY5K/vDP0Zt02SCydhkLoe18sPd8kBASSHCf4//2JA
         tt8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436197; x=1799040997;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IeT1SekTsiCV8/qIhuKc2UVkvxdOsUMj8OnNcp2xvq4=;
        b=BR5au3xVBYSrnEMmV41lbLscMiqNC2owGUaOQkYcgZ2p9xy3RWojuHmZxRpdCu/aXg
         QEG6xCrvFjpUNATbDHogJdBHmJMEk/6yzVTXUGNjLl719HkbtoWSuwF85IAp4cSCSU66
         JGT9dcFF4kBUgSW6uHDN2VHONS6TD+CqmjnwcH3bW2RSftvaLyIcDOEmV8iXTt5YM/kY
         QhPhtbaa7sH+q4sN7n/mJ5nBEj5G1ACByfbKoDQRTSvbGsq7rc1FBJQF3rZvEUB3r3+J
         iOWouKK0BzPR2YNd6De5u/noccmhAH2chURzsYBbmCeHbR0I2Iijdnrv295y0+oXLZBG
         88YA==
X-Forwarded-Encrypted: i=1; AL+hErGEc+I8FskaOTnpO1OErlonqmvcnr8+UCAUsM0nRLeu8LX9Sa5hsFHdu+kMJjuJdJjkTn0pxIVizAlzC94C@vger.kernel.org
X-Gm-Message-State: AB4q+uGoE1xCIR4D9LKc5GK3x2RtmpvRlVQwhBwbfosGDbr873eEbxT6
	NS9Ef2wzyumq61Vbhv4M1c+TP2Dr4gA5GRRlApkaLsqb5yL8Xat+Y3pbS4/USsCJCPfPK/t+U0K
	3nKh8B8/ABZWek/cL/bsCztoUHDIG30yqY2PaSskJJOuN7xrGWqPhrQ+0N106tPOAQ8WgbTuQcp
	iT
X-Gm-Gg: AZFdTZfNiTL3G5b5Ixe5ORIOypZuCD/hLEg2fv70+Gd7/5KgP94qHdJyucfiNUVNExK
	Q/uUCMaIlNTNNJY+Vrckt2tdCL/ogHFWCDBknf9PkaNQLxN+bJMcRcdD+o+xThfqRwmfSZrT6i8
	XRvWmSnTXyKtMy5OgqB8gNUlWB7ec2iri1phkvjPpbG0VdlRZ/dC6/EZuSlbvrq//MKzzy0ivjm
	AxbIKBk+e0XfTV0orXTE7QT11xWjVif76/JS8NjVgf8paxTlAPWOoaKqxCTVfLaFHKsTxmbDeWL
	lZWvdi3O0bIqg2I4RVEYXsP+pGNVtRLAnhihA8vZMYFOJVH8VDDlnVsAmximgY9qzYyGSO2WhPA
	ZFdUWZB++foi/5RKBCGovnMkpLEq8A6zjQOkUsdWHZxou4zXtnTuq+H7KwksvCrIJXedHtYgAij
	NQS69wXcTdhQ1ba40=
X-Received: by 2002:a17:90b:1809:b0:3bb:47bc:e88a with SMTP id 98e67ed59e1d1-3bbbb6b6092mr14743463a91.52.1798436196605;
        Sun, 27 Dec 2026 21:36:36 -0800 (PST)
X-Received: by 2002:a17:90b:1809:b0:3bb:47bc:e88a with SMTP id 98e67ed59e1d1-3bbbb6b6092mr14743448a91.52.1798436195923;
        Sun, 27 Dec 2026 21:36:35 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.36.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:36:35 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:38 +0530
Subject: [PATCH v5 07/26] accel/qda: Add DMA-BUF import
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
Message-Id: <20261228-qda-v2-v5-7-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
In-Reply-To: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
To: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>
Cc: Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        krzk@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        andersson@kernel.org, rob.clark@oss.qualcomm.com,
        lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com,
        sandheep@qti.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Daniel Pereira <danielmaraboo@gmail.com>,
        Tomeu Vizoso <tomeu@tomeuvizoso.net>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava Raju <quic_chennak@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=17912;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=JmqNlj38scoDsAdaHuVQ1XSFUhjoHexX35LuvpwzP/0=;
 b=273mnpR+84dyH9pXbzfzwbswN2kBCHBHvtqZTULolbfRq6ETdEuNtg5m5knM2hcRaAsbS8Rod
 hOz+bSE8RFYDXQCbvQ4EyeUHensyzQYVyluA/pNqLtZO+NVj0P1nq4n
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b31f565 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=ftkH7XsEJ6MlY0eaUvoA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: 1agGfrsiYcw_dB8i5WbsXBd8vbIx8jB2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfXyWgSCXOLvaIx
 lFKug/fel9/PM98GTQSOLwT5nAyna3DHKkzyPCm29RSfgDbVAcvFiOow4ANACNFLtfZzL2uK2RU
 6Fky+VIj7/cePAuF7PR7LDURK0ATo4Q=
X-Proofpoint-ORIG-GUID: 1agGfrsiYcw_dB8i5WbsXBd8vbIx8jB2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX6cVFCBt1L8fa
 ZrsCROsq+aEEUImjY8b18/GpVKIXY5ZQo1Hx+2pBLXeNYV8TOHtEDp8CzhHtUcl6f2fARGWCLSB
 S7Yve4anKH97FgMZ/sTJgwBfXCtbzKogcPQFd+7uFiPAZrIzCErtZWj2sToJrHVIs4PfCxlzxiV
 2GHCM+2bwekh+574Ka3sPhqC2AMVi7KO+ItGFWl8i/I1vMMsVtTfi6vDOgx86y5ALenSXgOvJQO
 LAIMv7kUgbotNaBcHVRAY9zdswmOCRkLtph2OWrOde73VGr1ZIuSTzsLP5k4JSvgpcObP2hzvLo
 2aaNZdccgZCO2yNSO6j8vusiLVaQaKXrwS66rJjKoOlEyM3JPZoxJeFGlS85SaMsf/r1UPOIket
 2iMorfPqpUew279ePoLY5SJwioUiJ99cioDjBzeoo+393b56FSdHvyULd0U8Cn6cdIMl8OKP2ae
 MSo1tlOKvFTGMIpr/wA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021

Buffers the DSP works on often originate elsewhere - a camera frame to
run inference on, a video surface to post-process. Importing those
directly avoids a copy, so wire up the DRM PRIME import path.

A buffer has to be mapped into the context bank of the session that
imports it, not into the parent device's address space, or the DSP
would not be able to reach it under the session's stream ID. The core
PRIME helper takes the device to attach to, so pass the session's
context bank. It does not pass the calling file down to the import
callback, so the session is published on the device for the duration
of the call.

The DSP is told where a buffer is by a single address, so only buffers
that map as one contiguous range can be described to it. Whether an
exporter or an IOMMU produces a single range is not guaranteed, so
check rather than assume: handing over a multi-range buffer as its
first range alone would leave the DSP reading and writing past the end
of it into whatever follows in the context bank. Contiguous imports,
such as from the CMA DMA-BUF heap, are accepted; the rest are rejected.

Imported buffers own no memory, they only hold a mapping of the
exporter's, so they are released by handing the mapping back rather
than freeing anything, and cannot be mmap()ed through this driver.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/Makefile         |   1 +
 drivers/accel/qda/qda_drv.c        |   6 ++
 drivers/accel/qda/qda_drv.h        |  10 ++
 drivers/accel/qda/qda_gem.c        |  21 ++++-
 drivers/accel/qda/qda_gem.h        |  11 ++-
 drivers/accel/qda/qda_memory_dma.c |  13 +++
 drivers/accel/qda/qda_memory_dma.h |   2 +
 drivers/accel/qda/qda_prime.c      | 189 +++++++++++++++++++++++++++++++++++++
 drivers/accel/qda/qda_prime.h      |  25 +++++
 drivers/accel/qda/qda_soc.h        |  12 ---
 10 files changed, 276 insertions(+), 14 deletions(-)

diff --git a/drivers/accel/qda/Makefile b/drivers/accel/qda/Makefile
index 2d3bcc3050eb..01c0319da900 100644
--- a/drivers/accel/qda/Makefile
+++ b/drivers/accel/qda/Makefile
@@ -12,5 +12,6 @@ qda-y := \
 	qda_ioctl.o \
 	qda_memory_dma.o \
 	qda_memory_manager.o \
+	qda_prime.o \
 	qda_rpmsg.o \
 	qda_soc.o
diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index 37019ff38ecb..5e953d1f98bf 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -12,6 +12,7 @@
 
 #include "qda_drv.h"
 #include "qda_ioctl.h"
+#include "qda_prime.h"
 
 static struct qda_session *qda_session_alloc(struct qda_dev *qdev)
 {
@@ -69,6 +70,9 @@ static const struct drm_driver qda_drm_driver = {
 	.postclose = qda_postclose,
 	.ioctls = qda_ioctls,
 	.num_ioctls = ARRAY_SIZE(qda_ioctls),
+	.gem_prime_import = qda_gem_prime_import,
+	.gem_prime_import_sg_table = qda_gem_prime_import_sg_table,
+	.prime_fd_to_handle = qda_prime_fd_to_handle,
 	.name = QDA_DRIVER_NAME,
 	.desc = "Qualcomm DSP Accelerator Driver",
 };
@@ -82,6 +86,7 @@ struct qda_dev *qda_alloc_device(struct device *dev)
 		return ERR_CAST(qdev);
 
 	INIT_LIST_HEAD(&qdev->cb_devs);
+	mutex_init(&qdev->import_lock);
 
 	return qdev;
 }
@@ -104,6 +109,7 @@ int qda_init_device(struct qda_dev *qdev, int num_cbs)
 void qda_deinit_device(struct qda_dev *qdev)
 {
 	qda_memory_manager_exit(qdev->iommu_mgr);
+	mutex_destroy(&qdev->import_lock);
 }
 
 int qda_register_device(struct qda_dev *qdev)
diff --git a/drivers/accel/qda/qda_drv.h b/drivers/accel/qda/qda_drv.h
index 8a5ccf8496af..991c5d61e476 100644
--- a/drivers/accel/qda/qda_drv.h
+++ b/drivers/accel/qda/qda_drv.h
@@ -8,6 +8,7 @@
 
 #include <linux/device.h>
 #include <linux/list.h>
+#include <linux/mutex.h>
 #include <linux/rpmsg.h>
 #include <linux/types.h>
 #include <drm/drm_device.h>
@@ -72,6 +73,15 @@ struct qda_dev {
 	struct list_head cb_devs;
 	/** @iommu_mgr: Registry of this device's context banks */
 	struct qda_memory_manager *iommu_mgr;
+	/** @import_lock: Serialises PRIME imports, protects @importing_session */
+	struct mutex import_lock;
+	/**
+	 * @importing_session: Session currently importing a buffer. Set only
+	 * while @import_lock is held, to pass the session down to the
+	 * .gem_prime_import callback, which the DRM core does not hand the
+	 * calling file to.
+	 */
+	struct qda_session *importing_session;
 	/** @soc_data: Per-SoC DSP integration parameters */
 	const struct qda_soc_data *soc_data;
 	/**
diff --git a/drivers/accel/qda/qda_gem.c b/drivers/accel/qda/qda_gem.c
index 05c7ed29bfea..7d891345c542 100644
--- a/drivers/accel/qda/qda_gem.c
+++ b/drivers/accel/qda/qda_gem.c
@@ -3,6 +3,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/slab.h>
 #include <drm/drm_gem.h>
+#include <drm/drm_prime.h>
 #include "qda_drv.h"
 #include "qda_gem.h"
 #include "qda_memory_dma.h"
@@ -12,8 +13,21 @@ static void qda_gem_free_object(struct drm_gem_object *gem_obj)
 {
 	struct qda_gem_obj *qda_gem_obj = to_qda_gem_obj(gem_obj);
 
-	if (qda_gem_obj->virt)
+	/*
+	 * An imported buffer only holds a mapping of memory the exporter owns,
+	 * so hand the mapping back rather than freeing anything. Either way the
+	 * buffer stops naming its context bank here, so its claim on the bank
+	 * and on the bank's device is dropped.
+	 */
+	if (drm_gem_is_imported(gem_obj)) {
+		struct qda_iommu_device *iommu_dev = qda_gem_obj->iommu_dev;
+
+		drm_prime_gem_destroy(gem_obj, qda_gem_obj->sgt);
+		qda_gem_obj->iommu_dev = NULL;
+		qda_iommu_device_put_buffer(iommu_dev);
+	} else if (qda_gem_obj->virt) {
 		qda_memory_manager_free(qda_gem_obj);
+	}
 
 	drm_gem_object_release(gem_obj);
 	kfree(qda_gem_obj);
@@ -24,6 +38,10 @@ static int qda_gem_mmap_obj(struct drm_gem_object *gem_obj, struct vm_area_struc
 	struct qda_gem_obj *qda_gem_obj = to_qda_gem_obj(gem_obj);
 	int ret;
 
+	/* Imported buffers have to be mapped through the exporter */
+	if (drm_gem_is_imported(gem_obj))
+		return -EINVAL;
+
 	/* The fake offset only identifies the object, it does not index into it */
 	vma->vm_pgoff = 0;
 
@@ -75,6 +93,7 @@ static struct sg_table *qda_gem_get_sg_table(struct drm_gem_object *gem_obj)
 
 const struct drm_gem_object_funcs qda_gem_object_funcs = {
 	.free = qda_gem_free_object,
+	.get_sg_table = qda_gem_get_sg_table,
 	.mmap = qda_gem_mmap_obj,
 	.vm_ops = &qda_gem_vm_ops,
 };
diff --git a/drivers/accel/qda/qda_gem.h b/drivers/accel/qda/qda_gem.h
index af966a37931e..03b3a728321c 100644
--- a/drivers/accel/qda/qda_gem.h
+++ b/drivers/accel/qda/qda_gem.h
@@ -6,6 +6,7 @@
 #define __QDA_GEM_H__
 
 #include <linux/dma-mapping.h>
+#include <linux/scatterlist.h>
 #include <drm/drm_device.h>
 #include <drm/drm_file.h>
 #include <drm/drm_gem.h>
@@ -16,6 +17,10 @@ struct qda_session;
 
 /**
  * struct qda_gem_obj - A buffer the DSP can access
+ *
+ * Either allocated by this driver or imported from another one. Use
+ * drm_gem_is_imported() on @base to tell which; imported buffers have no
+ * @virt and own no memory, they only hold a mapping of someone else's.
  */
 struct qda_gem_obj {
 	/** @base: DRM GEM object base; must be first member */
@@ -26,8 +31,10 @@ struct qda_gem_obj {
 	 * both outlive the buffer however the two are torn down.
 	 */
 	struct qda_iommu_device *iommu_dev;
-	/** @virt: Kernel virtual address of the buffer */
+	/** @virt: Kernel virtual address, NULL for imported buffers */
 	void *virt;
+	/** @sgt: Mapping of an imported buffer, NULL otherwise */
+	struct sg_table *sgt;
 	/**
 	 * @dma_addr: Plain DMA API address of the buffer. The stream ID that
 	 * tells the DSP which context bank this is only gets folded in when an
@@ -44,6 +51,8 @@ struct qda_gem_obj {
  */
 #define to_qda_gem_obj(gem_obj) container_of(gem_obj, struct qda_gem_obj, base)
 
+extern const struct drm_gem_object_funcs qda_gem_object_funcs;
+
 struct drm_gem_object *qda_gem_create_object(struct drm_device *drm_dev,
 					     struct qda_memory_manager *iommu_mgr,
 					     u64 size, struct qda_session *session);
diff --git a/drivers/accel/qda/qda_memory_dma.c b/drivers/accel/qda/qda_memory_dma.c
index cab941e4abf9..a655781244d3 100644
--- a/drivers/accel/qda/qda_memory_dma.c
+++ b/drivers/accel/qda/qda_memory_dma.c
@@ -94,3 +94,16 @@ int qda_dma_mmap(struct qda_gem_obj *gem_obj, struct vm_area_struct *vma)
 	return dma_mmap_coherent(gem_obj->iommu_dev->dev, vma, gem_obj->virt,
 				 gem_obj->dma_addr, gem_obj->size);
 }
+
+/**
+ * qda_dma_get_sgtable() - Describe a buffer's pages for an importer
+ * @gem_obj: GEM object to describe
+ * @sgt: Table to fill in; the caller frees it with sg_free_table()
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_dma_get_sgtable(struct qda_gem_obj *gem_obj, struct sg_table *sgt)
+{
+	return dma_get_sgtable(gem_obj->iommu_dev->dev, sgt, gem_obj->virt,
+			       gem_obj->dma_addr, gem_obj->size);
+}
diff --git a/drivers/accel/qda/qda_memory_dma.h b/drivers/accel/qda/qda_memory_dma.h
index abcdc0a84085..c26bceb86a5e 100644
--- a/drivers/accel/qda/qda_memory_dma.h
+++ b/drivers/accel/qda/qda_memory_dma.h
@@ -10,6 +10,7 @@
 #include <linux/mm_types.h>
 #include <linux/types.h>
 
+struct sg_table;
 struct qda_gem_obj;
 struct qda_iommu_device;
 
@@ -18,5 +19,6 @@ int qda_dma_alloc(struct qda_iommu_device *iommu_dev,
 		  struct qda_gem_obj *gem_obj, size_t size);
 void qda_dma_free(struct qda_gem_obj *gem_obj);
 int qda_dma_mmap(struct qda_gem_obj *gem_obj, struct vm_area_struct *vma);
+int qda_dma_get_sgtable(struct qda_gem_obj *gem_obj, struct sg_table *sgt);
 
 #endif /* __QDA_MEMORY_DMA_H__ */
diff --git a/drivers/accel/qda/qda_prime.c b/drivers/accel/qda/qda_prime.c
new file mode 100644
index 000000000000..5fc85e289660
--- /dev/null
+++ b/drivers/accel/qda/qda_prime.c
@@ -0,0 +1,189 @@
+// SPDX-License-Identifier: GPL-2.0-only
+// Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#include <linux/dma-buf.h>
+#include <linux/scatterlist.h>
+#include <linux/slab.h>
+#include <drm/drm_gem.h>
+#include <drm/drm_prime.h>
+#include <drm/drm_print.h>
+#include "qda_drv.h"
+#include "qda_gem.h"
+#include "qda_memory_manager.h"
+#include "qda_prime.h"
+#include "qda_soc.h"
+
+/**
+ * qda_gem_prime_import_sg_table() - Wrap an imported buffer in a GEM object
+ * @drm_dev: DRM device
+ * @attach: Attachment the DRM core made to the exporter
+ * @sgt: Mapping of the buffer in the context bank's address space
+ *
+ * Called by the DRM PRIME helpers once they have attached to the exporter
+ * and mapped the buffer into the context bank this session owns.
+ *
+ * The DSP is told where a buffer is by a single address, so only buffers
+ * that map as one contiguous range can be described to it. Whether an
+ * exporter or an IOMMU produces a single range is not guaranteed, so check
+ * rather than assume: a buffer mapped as several ranges would otherwise be
+ * handed to the DSP as its first range alone, leaving the DSP to read and
+ * write past the end of it into whatever happens to follow in the context
+ * bank.
+ *
+ * Return: The new GEM object on success, ERR_PTR on failure
+ */
+struct drm_gem_object *qda_gem_prime_import_sg_table(struct drm_device *drm_dev,
+						     struct dma_buf_attachment *attach,
+						     struct sg_table *sgt)
+{
+	size_t size = PAGE_ALIGN(attach->dmabuf->size);
+	struct qda_iommu_device *iommu_dev;
+	struct qda_gem_obj *qda_gem_obj;
+	int ret;
+
+	if (drm_prime_get_contiguous_size(sgt) < size) {
+		drm_dbg_driver(drm_dev, "Rejecting non-contiguous buffer of %zu bytes\n", size);
+		return ERR_PTR(-EINVAL);
+	}
+
+	/*
+	 * The buffer was mapped into the context bank of the session doing the
+	 * import, so that is the bank the DSP has to be told about.
+	 */
+	iommu_dev = dev_get_drvdata(attach->dev);
+	if (!iommu_dev)
+		return ERR_PTR(-ENODEV);
+
+	qda_gem_obj = kzalloc_obj(*qda_gem_obj);
+	if (!qda_gem_obj)
+		return ERR_PTR(-ENOMEM);
+
+	ret = drm_gem_object_init(drm_dev, &qda_gem_obj->base, size);
+	if (ret) {
+		kfree(qda_gem_obj);
+		return ERR_PTR(ret);
+	}
+
+	qda_gem_obj->base.funcs = &qda_gem_object_funcs;
+	qda_gem_obj->size = size;
+	qda_gem_obj->sgt = sgt;
+	qda_gem_obj->iommu_dev = iommu_dev;
+	qda_gem_obj->dma_addr = sg_dma_address(sgt->sgl);
+
+	/*
+	 * An imported buffer names the context bank just as an allocated one
+	 * does, and its dma-buf fd can outlive the file it was imported
+	 * through, so it has to keep the bank and its device alive too.
+	 */
+	qda_iommu_device_get_buffer(iommu_dev);
+
+	return &qda_gem_obj->base;
+}
+
+/**
+ * qda_gem_prime_import() - Import a DMA-BUF into the calling session
+ * @drm_dev: DRM device
+ * @dma_buf: Buffer to import
+ *
+ * A buffer has to be mapped into the context bank of the session importing
+ * it, rather than into the address space of the parent device, so the
+ * attachment is made to that bank.
+ *
+ * drm_gem_prime_fd_to_handle() does not pass the calling file down to this
+ * callback, so the session is recovered from @qda_dev.importing_session,
+ * which qda_prime_fd_to_handle() publishes for the duration of the call.
+ *
+ * Return: The new GEM object on success, ERR_PTR on failure
+ */
+struct drm_gem_object *qda_gem_prime_import(struct drm_device *drm_dev,
+					    struct dma_buf *dma_buf)
+{
+	struct qda_dev *qdev = qda_dev_from_drm(drm_dev);
+	struct qda_session *session = qdev->importing_session;
+	struct dma_buf_attachment *attach;
+	struct drm_gem_object *obj;
+	struct sg_table *sgt;
+	int ret;
+
+	if (!session || !session->assigned_iommu_dev)
+		return ERR_PTR(-EINVAL);
+
+	if (drm_gem_is_prime_exported_dma_buf(drm_dev, dma_buf)) {
+		/*
+		 * A buffer this driver exported. The DRM core would hand back
+		 * the original object, which stays in the context bank of the
+		 * session that allocated it, while the DSP of this session
+		 * translates addresses in its own bank. Share the object only
+		 * within a bank, and map it again for any other.
+		 */
+		obj = dma_buf->priv;
+		if (to_qda_gem_obj(obj)->iommu_dev == session->assigned_iommu_dev) {
+			drm_gem_object_get(obj);
+			return obj;
+		}
+	}
+
+	attach = dma_buf_attach(dma_buf, session->assigned_iommu_dev->dev);
+	if (IS_ERR(attach))
+		return ERR_CAST(attach);
+
+	get_dma_buf(dma_buf);
+
+	sgt = dma_buf_map_sgt_unlocked(attach, DMA_BIDIRECTIONAL);
+	if (IS_ERR(sgt)) {
+		ret = PTR_ERR(sgt);
+		goto err_detach;
+	}
+
+	obj = qda_gem_prime_import_sg_table(drm_dev, attach, sgt);
+	if (IS_ERR(obj)) {
+		ret = PTR_ERR(obj);
+		goto err_unmap;
+	}
+
+	obj->import_attach = attach;
+	obj->resv = dma_buf->resv;
+
+	return obj;
+
+err_unmap:
+	dma_buf_unmap_sgt_unlocked(attach, sgt, DMA_BIDIRECTIONAL);
+err_detach:
+	dma_buf_detach(dma_buf, attach);
+	dma_buf_put(dma_buf);
+
+	return ERR_PTR(ret);
+}
+
+/**
+ * qda_prime_fd_to_handle() - Import a DMA-BUF into a session
+ * @drm_dev: DRM device
+ * @file_priv: DRM file doing the import
+ * @prime_fd: File descriptor of the buffer to import
+ * @handle: Returned handle for the buffer
+ *
+ * Makes sure the session owns a context bank to map the buffer into, then
+ * publishes it for qda_gem_prime_import() to pick up.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_prime_fd_to_handle(struct drm_device *drm_dev, struct drm_file *file_priv,
+			   int prime_fd, u32 *handle)
+{
+	struct qda_dev *qdev = qda_dev_from_drm(drm_dev);
+	struct qda_session *session = file_priv->driver_priv;
+	int ret;
+
+	ret = qda_memory_manager_assign_device(qdev->iommu_mgr, session);
+	if (ret)
+		return ret;
+
+	guard(mutex)(&qdev->import_lock);
+
+	qdev->importing_session = session;
+	ret = drm_gem_prime_fd_to_handle(drm_dev, file_priv, prime_fd, handle);
+	qdev->importing_session = NULL;
+
+	return ret;
+}
+
+MODULE_IMPORT_NS("DMA_BUF");
diff --git a/drivers/accel/qda/qda_prime.h b/drivers/accel/qda/qda_prime.h
new file mode 100644
index 000000000000..eb2d8cbc8cd3
--- /dev/null
+++ b/drivers/accel/qda/qda_prime.h
@@ -0,0 +1,25 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __QDA_PRIME_H__
+#define __QDA_PRIME_H__
+
+#include <drm/drm_device.h>
+#include <drm/drm_file.h>
+#include <drm/drm_gem.h>
+
+struct dma_buf;
+struct dma_buf_attachment;
+struct sg_table;
+
+struct drm_gem_object *qda_gem_prime_import_sg_table(struct drm_device *drm_dev,
+						     struct dma_buf_attachment *attach,
+						     struct sg_table *sgt);
+struct drm_gem_object *qda_gem_prime_import(struct drm_device *drm_dev,
+					    struct dma_buf *dma_buf);
+int qda_prime_fd_to_handle(struct drm_device *drm_dev, struct drm_file *file_priv,
+			   int prime_fd, u32 *handle);
+
+#endif /* __QDA_PRIME_H__ */
diff --git a/drivers/accel/qda/qda_soc.h b/drivers/accel/qda/qda_soc.h
index fb5b786d0928..33d8ba81403f 100644
--- a/drivers/accel/qda/qda_soc.h
+++ b/drivers/accel/qda/qda_soc.h
@@ -43,16 +43,4 @@ static inline u64 qda_soc_sid_offset(const struct qda_soc_data *soc_data, u32 si
 	return (u64)sid << soc_data->sid_pos;
 }
 
-/**
- * qda_soc_dma_addr() - Recover the DMA API address from a DSP-visible address
- * @soc_data: SoC parameters of the device
- * @iova: Address with the stream ID folded in
- *
- * Return: @iova with the stream ID bits cleared
- */
-static inline dma_addr_t qda_soc_dma_addr(const struct qda_soc_data *soc_data, u64 iova)
-{
-	return iova & GENMASK_ULL(soc_data->sid_pos - 1, 0);
-}
-
 #endif /* __QDA_SOC_H__ */

-- 
2.34.1

