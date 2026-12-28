Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436389;
	b=W7R+Xou6q1TfNrkuLItzq8ZlvuBGjxaTRtAyh4dZf6FAWsnIfdEGWF1XoYEbEyosLhBq
	 q0UuqbZ9BP8l1s7LNy3u7EMrZasYESi3LyHkeqPEAAcCUD2MiBdPeVdiNeheg5irPoTHu
	 cmsyLLzfYgGt7honW6sBUd2RJcU+q3ZNwYRUfBkoctzsMDsqiVZkhqn9xn7itjxqGZs/o
	 TGjDJDToEdQLZlv5t9zejbJybJ/rCnmE8mXWPBq2O3sYn3dWyCqr8lylQZye7xtzqVn75
	 ftO9vDzAObBFYW/gLsD0HZdX1I/QiEJ99j+33kJ4wJ+dcPd16yI0UqOTgs+y3/+LlDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436389;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w76aJ4/8nCCHN9KIIOkEE9TvorNUPPMdKJeBf4CHZ0s=;
	b=j8Vt5euoU+hVXtXzT5apLDs5fcuvOFaRs+YBQv85lnnf8/bt24i7KN1ohJ7oat8es920
	 G5eX6jYq7ahcDyaIyvuPqcWALXLMrf0sqFhhte0fSPJ2/BkXSvdLd77oc7R+TnUsV7jOA
	 bFbw6ADbsmqo2B5ZhYSQMSO925ZbJl7RMB72ATN/6bMtyQ5tI3H7KOR4xoW9bLdtd1Ctb
	 4blEXC9EUsUcMLGbcuxWZ8anD7+8RLqe2s5ZQLN3GneJIQFUQiUitDeP8zpvIt7ykPjlo
	 rT/0MP/gtiLaYWLCg6Rb+xF5kN1+aZxYoaU6NZT4ozQcljpidV3eeN/JS9387cYoCbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oZkMwqbc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ge6bN2FT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D977606A682
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D977606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oZkMwqbc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ge6bN2FT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3oxZM106261
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:39:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w76aJ4/8nCCHN9KIIOkEE9TvorNUPPMdKJeBf4CHZ0s=; b=oZkMwqbcT/j8tp8s
	TIdZlFp/ZLO+bU76K7vOhhkXHobaPJPUCI4V11KALMKCf2Y8dtEMI/eWjRjnQM7o
	3ikd+69W7/KhSBzUV9uii3KTAjp1RWCSuGsZAuRHhPLMiVDt9KHVTTOFCT/YUkVs
	Juh2tlb7p9tKjj61BafncXitoBCiLz6aR6Z919QI0KPW7FXqSiwa9BAlk8V/pOn2
	/C1+BH76n8t4wZ97cSX1Asjh+1K4NXqjm03yhLps8nCTqu/XdMxNU9/tFihG/i6A
	Dc+mu91EjIvjjsF6TkuTs8QocKZWfBrTWOtl59aAlWWfFJSKSQR9/eeKYaEcoHUG
	2MG7Rw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp49j0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:39:47 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbd16f349aso4222556a91.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 21:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436386; x=1799041186; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w76aJ4/8nCCHN9KIIOkEE9TvorNUPPMdKJeBf4CHZ0s=;
        b=ge6bN2FTKHkN1r+JlKv/oyl1hBk01J9oXtZC7sdZiNSERhEs5aAK2OTdYxe4K5+SKZ
         TXtNU+dAmWmjJee8LyrDlGGCOfyyWJzoOpATZzGm6AyQe15dI0b9UWecNLo/BbANn6Ic
         MBSuYhUmZmQn+rK0F6ovJp0yzV5+jf4hrT9OEfNVuGgRkQqn8V9brQuPS8cGRg9iVwCS
         lPS/F79gKr2htKMmxFK12tu4EHii6Wilor7nLclIoW6LN1QXkqLY71FO1jsyEsxuHNDW
         5L9OFlsdRxDEzk/MB+gXwDDoDaiUV/Sp+M1nsl2VsjAQViSgY0ho7+7UqTZWNJKpevGd
         Yvsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436386; x=1799041186;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w76aJ4/8nCCHN9KIIOkEE9TvorNUPPMdKJeBf4CHZ0s=;
        b=AxI1bnJDh0gB8XHBmY7vm76EH1geCjvHCqAfYYzDEVkxFFEy8Hz2KWq0eiXS1G8xYI
         5+EnUWSe9dzVu2kPz8ioMEM6T5kq7m7s6X9soAS7xkhOMSjVFyLHmF1IOkmVJEviYIcG
         vzczaKGFhW4dIF1I+m5ZBGSDF9WsDc+K/a9UN6E/JVRCBlWtktR5j1PNqTz7u1GfTaVa
         fHCNyJYLJNGaG05imY84CFXNJ/ErsUOTGHgFfajBgdWdCd1xlVo6BmMx008E7viwmilO
         r2JgH8zLRfF0Tbcg34VCMgwY4xkzu5j9IUV6jor7lLfC07TRB6xqE+EAPw19PeTEcPln
         k5AA==
X-Forwarded-Encrypted: i=1; AL+hErEUcP9FB0oCr0Q73cWzktLECUhqBO+POctQBS3hZWwBJmnQ2NMgVbercdBvtKtVX379GqLNpG9pHB5BZJlx@vger.kernel.org
X-Gm-Message-State: AB4q+uH7wHSgrRHQ4XmOgysynjrd4Lv73SnAWs5wgnkFLb1wv8J4FQI+
	JncNskUgmw7BNC/kbMBMAd6ggcGl6wwuM8wpny9iJG3kKVsABUJD7FYzDdlLowHZfWvbjx4gOz8
	DxwZF6Z5NKwjhrkRwrtvsiZCv5pNz7DcuFXdeJQ+7VVt3G/IGDP29CPTqoNEp48KiCEer
X-Gm-Gg: AZFdTZc0yYT2n7GTaXflio3u1528sgdE5/P9nQYRvZEvHVskqM2g+1yorxMygaWFh1k
	Rr44SVRCLpCnXvcDP+yI3os/z2tJvv9scGZdjoHh9WzyDj93zHDnwJI2n8qLWkJmNnlA2hCxn1E
	CG8gsVl4K+Poe5vLo3f/k5MlMWBg/XE7fO1xlgbu6bRVL4Kbl49jiLOXhjRM8avGfa1HALmHMGT
	q3jlXt+mgvTdTy683R6SsgOLr7w6toD9yTuOhMJDHF5YxgUEHQtLg8l9Kqn2U4ALwJPVPoVfmKX
	ixJgZEvqwK62XIIFR44X5ksNayuPDKSZ3D7WcmQPMYuWgSE2WUyYNB2RXGY4unnPuNM4Ads0it3
	v9C6wlmVe9zaLCaqxt2NpKqNvvgrzFezs2Am4amtRW73nfNAJEjJNXzhTOZmj/GLM6KVeGidTlS
	CTPm++fbyy2xpJxkw=
X-Received: by 2002:a17:90b:35c8:b0:3bb:ce1e:62cd with SMTP id 98e67ed59e1d1-3bbce1e63e7mr14043038a91.67.1798436385906;
        Sun, 27 Dec 2026 21:39:45 -0800 (PST)
X-Received: by 2002:a17:90b:35c8:b0:3bb:ce1e:62cd with SMTP id 98e67ed59e1d1-3bbce1e63e7mr14043003a91.67.1798436385249;
        Sun, 27 Dec 2026 21:39:45 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.39.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:39:44 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:56 +0530
Subject: [PATCH v5 25/26] accel/qda: Add poll mode for invocation
 completion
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
Message-Id: <20261228-qda-v2-v5-25-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436113; l=22461;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=qqvNCm+9jPDAK0vlfx0rMFr27qzT1c9KXlDKTHvmtlE=;
 b=7m4jxeC3jcEcXC17d+Xea6wH8IOLqHSd91dVbfgSUSIcopzZ/kUYBxzhYkKkhctMqJ+41xnOi
 7jYldnZZHNqAyl7VkU1hwzNydHD9SFx75lkP/awHStvgPabN+C6YRaa
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-ORIG-GUID: MLXXFaxTSGTYHe3Hxp4-pP-5xHDfw02h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfXzDy1LGBPowAU
 0aEJCWvvLBIvqbBHn7WybMq/PgEjgS+Dju5zhM7n7CAgi3PHrXmvPdq5a43s6wrZNCRu+8PUDjz
 UfpA2+j3ngDfUOEOdflqzxPE6c5ORApkTHljQU1NohO1shRg2J+caAam+Kb/ucolWUSWfrP33o/
 fQzGOOqMpCbqNJDeUMVMWAk3JmS0QRe5Wd3o6q8Fpg9z1DqehYVO7v3VehLyqqmpah54KAjdvkM
 Zu3cXBEkyZ0EJ0gpbs4On6s5dROg+x2b0b04cu+buo+k9p4UJfJfNZQti9MYLz4KhWCf6UoSnQc
 Q863v7mQmP9XGFQJx1RVTQ3HunyevN1H0xi9JFUYojE0IrDoaFH5G8bdiiKLefPSlvoZF/LxN1l
 iOID4d45tdjkvW6bQtzimtJ6sYkZWPAv0KVpvAHW4C4OME3FHjStQSZN5fp6cWgt+d6kIIxg8A2
 puVesGQpx7+sCBv8/qQ==
X-Proofpoint-GUID: MLXXFaxTSGTYHe3Hxp4-pP-5xHDfw02h
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b31f623 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=Kqk_kUl6p4pKayYG3EoA:9 a=nk-pagZHyN-IKFJE:21
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX0SoHeihi3L/8
 ic98lIfIJS3sh6OnWCSTbPAMhGhI5q8QpWMovfQrKq+evQSnOCoKULqyZQifYud8lbti3fN6u7r
 JvK9bq2os7GNGRX/UN02YD5uXX6FB6w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021

Let a session opt in to completion polling for dynamically loaded
module invocations in a user PD via a new DRM_IOCTL_QDA_SET_OPTION
ioctl (and the equivalent legacy FASTRPC_IOCTL_SET_OPTION), mirroring
drivers/misc/fastrpc.c's FASTRPC_POLL_MODE.

A poll word is reserved at the end of every invocation's metadata
region. When polling is enabled, in use, and the invocation targets a
dynamically loaded handle in a user PD, the driver busy-waits on that
word for QDA_FASTRPC_POLL_RESPONSE instead of immediately blocking on
the rpmsg response, trading CPU cycles for lower round-trip latency.
If the DSP has not answered by the time the poll loop times out, the
driver falls back to waiting for the interrupt-based rpmsg response as
usual; the two paths share an is_work_done flag so whichever notices
completion first wins without racing the other.

Only SoCs whose DSP firmware actually implements this are allowed to
enable it: qda_soc_data gets a poll_mode_supported flag, set for
Kaanapali, and a closed list of older platforms using the generic
default_soc_data is checked as a fallback.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_drv.c          |  1 +
 drivers/accel/qda/qda_drv.h          |  8 ++++
 drivers/accel/qda/qda_fastrpc.c      | 72 ++++++++++++++++++++++++++++++++++--
 drivers/accel/qda/qda_fastrpc.h      | 15 ++++++++
 drivers/accel/qda/qda_fastrpc_shim.c | 30 +++++++++++++++
 drivers/accel/qda/qda_ioctl.c        | 62 +++++++++++++++++++++++++++++++
 drivers/accel/qda/qda_ioctl.h        |  2 +
 drivers/accel/qda/qda_legacy_ops.c   |  1 +
 drivers/accel/qda/qda_legacy_ops.h   |  2 +
 drivers/accel/qda/qda_rpmsg.c        |  3 ++
 drivers/accel/qda/qda_soc.c          | 33 +++++++++++++++++
 drivers/accel/qda/qda_soc.h          |  3 ++
 include/uapi/drm/qda_accel.h         | 46 +++++++++++++++++++++++
 13 files changed, 274 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index d06c4b615345..2f0849498b55 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -241,6 +241,7 @@ static const struct drm_ioctl_desc qda_ioctls[] = {
 	DRM_IOCTL_DEF_DRV(QDA_REMOTE_MMAP, qda_ioctl_mmap, 0),
 	DRM_IOCTL_DEF_DRV(QDA_REMOTE_MUNMAP, qda_ioctl_munmap, 0),
 	DRM_IOCTL_DEF_DRV(QDA_REMOTE_SESSION_ATTACH, qda_ioctl_attach, 0),
+	DRM_IOCTL_DEF_DRV(QDA_SET_OPTION, qda_ioctl_set_option, 0),
 };
 
 static const struct drm_driver qda_drm_driver = {
diff --git a/drivers/accel/qda/qda_drv.h b/drivers/accel/qda/qda_drv.h
index 6b2e394ca85b..bccafb3b64c8 100644
--- a/drivers/accel/qda/qda_drv.h
+++ b/drivers/accel/qda/qda_drv.h
@@ -120,6 +120,12 @@ struct qda_session {
 	 * ioctls on one file can run concurrently.
 	 */
 	struct qda_gem_obj *init_mem_gem_obj;
+	/**
+	 * @poll_mode: Poll for completion of invocations on dynamically loaded
+	 * modules in a user PD. Set through the set-option ioctl, which can run
+	 * concurrently with invocations on the same file.
+	 */
+	bool poll_mode;
 	/**
 	 * @msg_buf_pool: Invoke header buffers this session is done with,
 	 * kept for its later invocations to reuse.
@@ -212,6 +218,8 @@ struct qda_dev {
 	struct mutex remote_heap_lock;
 	/** @audio_init_mem: True once the DSP has been given the remote heap */
 	bool audio_init_mem;
+	/** @poll_mode_supported: Sessions may opt in to invocation completion polling */
+	bool poll_mode_supported;
 };
 
 /**
diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index 7f4eeda3984d..2f976e46ff7f 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -3,6 +3,7 @@
 #include <linux/bitfield.h>
 #include <linux/capability.h>
 #include <linux/dma-mapping.h>
+#include <linux/iopoll.h>
 #include <linux/limits.h>
 #include <linux/mm.h>
 #include <linux/sched.h>
@@ -96,8 +97,8 @@ static u64 calculate_page_aligned_size(u64 addr, u64 len)
  * import time unless they are. So the metadata region needs exactly one
  * qda_remote_buf, one qda_invoke_buf and one qda_phy_page per scalar; unlike
  * drivers/misc/fastrpc.c, which supports multi-page buffers and so may need
- * several qda_phy_page entries per scalar. It ends with the handle list and
- * the CRC list.
+ * several qda_phy_page entries per scalar. It ends with the handle list, the
+ * CRC list and the poll word.
  */
 static size_t qda_fastrpc_get_meta_size(struct qda_fastrpc_invoke_ctx *ctx)
 {
@@ -105,7 +106,8 @@ static size_t qda_fastrpc_get_meta_size(struct qda_fastrpc_invoke_ctx *ctx)
 		sizeof(struct qda_invoke_buf) +
 		sizeof(struct qda_phy_page)) * ctx->nscalars +
 		sizeof(u64) * QDA_FASTRPC_MAX_HANDLELIST +
-		sizeof(u32) * QDA_FASTRPC_MAX_CRCLIST;
+		sizeof(u32) * QDA_FASTRPC_MAX_CRCLIST +
+		sizeof(u32);
 }
 
 /**
@@ -641,6 +643,15 @@ static int qda_fastrpc_get_args(struct qda_fastrpc_invoke_ctx *ctx, struct qda_m
 	pages = (struct qda_phy_page *)&list[ctx->nscalars];
 	/* Kept so the handle list, which follows the pages, can be found later */
 	ctx->pages = pages;
+	/*
+	 * The poll word follows the handle list and the CRC list. The memset
+	 * above is what leaves it zero, so the poll loop cannot mistake a
+	 * previous invocation's completion for this one's: the payload buffer
+	 * is pooled and reused across invocations on the session.
+	 */
+	ctx->poll_addr = (u32 *)((u8 *)(pages + ctx->nscalars) +
+				 sizeof(u64) * QDA_FASTRPC_MAX_HANDLELIST +
+				 sizeof(u32) * QDA_FASTRPC_MAX_CRCLIST);
 
 	for (i = 0; i < ctx->nbufs; ++i) {
 		rpra[i].buf.addr = 0;
@@ -725,6 +736,54 @@ int qda_fastrpc_invoke_pack(struct qda_fastrpc_invoke_ctx *ctx, struct qda_msg *
 	return 0;
 }
 
+static u32 qda_fastrpc_read_poll_addr(struct qda_fastrpc_invoke_ctx *ctx)
+{
+	dma_rmb();
+
+	return READ_ONCE(*ctx->poll_addr);
+}
+
+/*
+ * Busy-wait for the DSP to write QDA_FASTRPC_POLL_RESPONSE into the poll word,
+ * which saves the interrupt and scheduling latency of waiting for the rpmsg
+ * response. The response still arrives afterwards and drops the reference
+ * qda_rpmsg_send_msg() took for it as usual.
+ *
+ * Return: 0 if the invocation completed, negative error code if it has not
+ * answered within QDA_FASTRPC_POLL_MAX_TIMEOUT_US
+ */
+static int qda_fastrpc_poll_for_rsp(struct qda_fastrpc_invoke_ctx *ctx)
+{
+	u32 val;
+	int err;
+
+	err = read_poll_timeout_atomic(qda_fastrpc_read_poll_addr, val,
+				       val == QDA_FASTRPC_POLL_RESPONSE ||
+				       READ_ONCE(ctx->is_work_done),
+				       1, QDA_FASTRPC_POLL_MAX_TIMEOUT_US, false, ctx);
+	if (err)
+		return err;
+
+	/* The rpmsg path records its own status, so only the poll path's is set here */
+	if (val == QDA_FASTRPC_POLL_RESPONSE) {
+		WRITE_ONCE(ctx->is_work_done, true);
+		ctx->retval = 0;
+	}
+
+	return 0;
+}
+
+static int qda_fastrpc_wait_for_completion(struct qda_fastrpc_invoke_ctx *ctx)
+{
+	if (ctx->is_polled && !qda_fastrpc_poll_for_rsp(ctx))
+		return 0;
+
+	/* Polling timed out, so fall back to waiting for the rpmsg response */
+	ctx->is_polled = false;
+
+	return qda_rpmsg_wait_for_rsp(ctx);
+}
+
 /**
  * qda_fastrpc_flush_pending() - Fail every invocation still in flight
  * @qdev: Device whose invocations should be failed
@@ -779,6 +838,7 @@ void qda_fastrpc_flush_pending(struct qda_dev *qdev)
 			break;
 
 		ctx->retval = -EPIPE;
+		WRITE_ONCE(ctx->is_work_done, true);
 		complete(&ctx->work);
 		kref_put(&ctx->refcount, qda_fastrpc_context_free);
 	} while (true);
@@ -846,11 +906,15 @@ int qda_fastrpc_invoke_common(struct qda_dev *qdev, struct qda_fastrpc_invoke_ct
 	if (err)
 		return err;
 
+	/* Only invocations of a dynamically loaded module in a user PD are polled */
+	ctx->is_polled = READ_ONCE(ctx->session->poll_mode) && ctx->pd == QDA_USER_PD &&
+			 ctx->handle > QDA_FASTRPC_MAX_STATIC_HANDLE;
+
 	err = qda_rpmsg_send_msg(qdev, &msg);
 	if (err)
 		return err;
 
-	err = qda_rpmsg_wait_for_rsp(ctx);
+	err = qda_fastrpc_wait_for_completion(ctx);
 	if (err)
 		return err;
 
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index 1404f2a5a0fc..8b97c2cbb3c8 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -87,6 +87,15 @@ struct qda_session;
  */
 #define QDA_FASTRPC_TEARDOWN_TIMEOUT_MS	10000
 
+/* Handles up to this value name static DSP services, not loaded modules */
+#define QDA_FASTRPC_MAX_STATIC_HANDLE	20
+
+/* Value the DSP writes to the poll word once a polled invocation completes */
+#define QDA_FASTRPC_POLL_RESPONSE	0xdecaf
+
+/* How long to poll before falling back to waiting for the rpmsg response */
+#define QDA_FASTRPC_POLL_MAX_TIMEOUT_US	10000
+
 /* Largest ELF image a process may be created from */
 #define QDA_FASTRPC_INIT_FILELEN_MAX	(4 * 1024 * 1024)
 
@@ -359,6 +368,12 @@ struct qda_fastrpc_invoke_ctx {
 	struct drm_gem_object *map_obj;
 	/** @pages: Array of physical page descriptors inside the payload */
 	struct qda_phy_page *pages;
+	/** @poll_addr: Poll word at the end of the payload, written by the DSP */
+	u32 *poll_addr;
+	/** @is_polled: Wait for completion by polling @poll_addr first */
+	bool is_polled;
+	/** @is_work_done: Set once either the poll or the rpmsg path saw completion */
+	bool is_work_done;
 	/** @work: Completed once the DSP has answered */
 	struct completion work;
 	/**
diff --git a/drivers/accel/qda/qda_fastrpc_shim.c b/drivers/accel/qda/qda_fastrpc_shim.c
index 23587fc9cc8a..5cdd15650723 100644
--- a/drivers/accel/qda/qda_fastrpc_shim.c
+++ b/drivers/accel/qda/qda_fastrpc_shim.c
@@ -515,6 +515,34 @@ static long qda_shim_mem_unmap(struct qda_shim_file *sf, void __user *argp)
 	return 0;
 }
 
+/*
+ * The legacy request IDs and values match the accel ones, but they are
+ * translated rather than passed through, so the two ABIs stay independent.
+ */
+static long qda_shim_set_option(struct qda_shim_file *sf, void __user *argp)
+{
+	struct fastrpc_ioctl_set_option args;
+	int i;
+
+	if (copy_from_user(&args, argp, sizeof(args)))
+		return -EFAULT;
+
+	for (i = 0; i < ARRAY_SIZE(args.reserved); i++)
+		if (args.reserved[i])
+			return -EINVAL;
+
+	if (args.request_id != FASTRPC_POLL_MODE)
+		return -EINVAL;
+
+	if (args.value != FASTRPC_POLL_MODE_ENABLE &&
+	    args.value != FASTRPC_POLL_MODE_DISABLE)
+		return -EINVAL;
+
+	return qda_legacy_ops_table.set_option(sf->session, QDA_SET_OPTION_POLL_MODE,
+					       args.value == FASTRPC_POLL_MODE_ENABLE ?
+					       QDA_POLL_MODE_ENABLE : QDA_POLL_MODE_DISABLE);
+}
+
 /*
  * args.unused named a domain in the driver this replaces, which stopped
  * checking it once the field was deprecated. It is ignored here too: a node
@@ -629,6 +657,8 @@ static long qda_shim_dispatch(struct qda_shim_file *sf, unsigned int cmd, void _
 		return qda_shim_invoke(sf, argp);
 	case FASTRPC_IOCTL_GET_DSP_INFO:
 		return qda_shim_get_dsp_info(sf, argp);
+	case FASTRPC_IOCTL_SET_OPTION:
+		return qda_shim_set_option(sf, argp);
 	default:
 		/*
 		 * Includes FASTRPC_IOCTL_FREE_DMA_BUFF, which the driver this
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
index 14d5c05ea0ea..4e9c504c7e72 100644
--- a/drivers/accel/qda/qda_ioctl.c
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -563,6 +563,68 @@ int qda_ioctl_munmap(struct drm_device *dev, void *data, struct drm_file *file_p
 	return qda_session_mem_unmap(file_priv->driver_priv, unmap_req->map_handle);
 }
 
+/**
+ * qda_session_set_option() - Set a per-session option
+ * @session: Session to update
+ * @request_id: Option to set (QDA_SET_OPTION_*)
+ * @value: Option-specific value
+ *
+ * Shared by the accel UAPI and the legacy shim's FASTRPC_IOCTL_SET_OPTION.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_session_set_option(struct qda_session *session, u32 request_id, u32 value)
+{
+	switch (request_id) {
+	case QDA_SET_OPTION_POLL_MODE:
+		if (!session->qda_dev->poll_mode_supported)
+			return -EOPNOTSUPP;
+
+		if (value == QDA_POLL_MODE_ENABLE)
+			WRITE_ONCE(session->poll_mode, true);
+		else if (value == QDA_POLL_MODE_DISABLE)
+			WRITE_ONCE(session->poll_mode, false);
+		else
+			return -EINVAL;
+
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+/**
+ * qda_ioctl_set_option() - Set a per-file option
+ * @dev: DRM device structure
+ * @data: User-space data (struct drm_qda_set_option)
+ * @file_priv: DRM file private data
+ *
+ * The payload an option does not use must be zero, so that a field given a
+ * meaning later cannot already carry a value an older caller left in it. The
+ * check is therefore per option: the bytes an option defines are its own, and
+ * only the rest have to be zero.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_ioctl_set_option(struct drm_device *dev, void *data, struct drm_file *file_priv)
+{
+	struct drm_qda_set_option *args = data;
+
+	switch (args->request_id) {
+	case QDA_SET_OPTION_POLL_MODE:
+		/* POLL_MODE owns @value, so only the payload past it must be zero */
+		if (!mem_is_zero(args->payload.reserved + sizeof(args->payload.value),
+				 sizeof(args->payload.reserved) - sizeof(args->payload.value)))
+			return -EINVAL;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return qda_session_set_option(file_priv->driver_priv, args->request_id,
+				      args->payload.value);
+}
+
 /**
  * qda_session_mem_unmap() - Remove a mapping, naming it by handle
  * @session: Session the mapping belongs to
diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
index 3cd678195b5b..f9fbdb334cf7 100644
--- a/drivers/accel/qda/qda_ioctl.h
+++ b/drivers/accel/qda/qda_ioctl.h
@@ -19,6 +19,8 @@ int qda_ioctl_init_create(struct drm_device *dev, void *data, struct drm_file *f
 int qda_ioctl_mmap(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_munmap(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_attach(struct drm_device *dev, void *data, struct drm_file *file_priv);
+int qda_ioctl_set_option(struct drm_device *dev, void *data, struct drm_file *file_priv);
+int qda_session_set_option(struct qda_session *session, u32 request_id, u32 value);
 int qda_session_init_create(struct qda_session *session, struct qda_init_create_args *create);
 int qda_session_attach(struct qda_session *session, u32 pd_type, const char *name,
 		       u32 namelen);
diff --git a/drivers/accel/qda/qda_legacy_ops.c b/drivers/accel/qda/qda_legacy_ops.c
index f4b68e0954c9..537c8d4cf14b 100644
--- a/drivers/accel/qda/qda_legacy_ops.c
+++ b/drivers/accel/qda/qda_legacy_ops.c
@@ -202,6 +202,7 @@ const struct qda_legacy_ops qda_legacy_ops_table = {
 	.session_destroy = legacy_session_destroy,
 	.init_create = legacy_init_create,
 	.attach = qda_session_attach,
+	.set_option = qda_session_set_option,
 	.release = legacy_release,
 	.mmap = legacy_mmap,
 	.mem_map = legacy_mem_map,
diff --git a/drivers/accel/qda/qda_legacy_ops.h b/drivers/accel/qda/qda_legacy_ops.h
index 468d827e452b..eff326631c9a 100644
--- a/drivers/accel/qda/qda_legacy_ops.h
+++ b/drivers/accel/qda/qda_legacy_ops.h
@@ -36,6 +36,8 @@ struct qda_legacy_ops {
 	/** @attach: Attach the session to a DSP-resident protection domain */
 	int (*attach)(struct qda_session *session, u32 pd_type, const char *name,
 		      u32 namelen);
+	/** @set_option: Set a per-session option */
+	int (*set_option)(struct qda_session *session, u32 request_id, u32 value);
 	/** @release: Release the session's DSP process, if it has one */
 	int (*release)(struct qda_session *session);
 	/**
diff --git a/drivers/accel/qda/qda_rpmsg.c b/drivers/accel/qda/qda_rpmsg.c
index 326013899f03..d8d502929731 100644
--- a/drivers/accel/qda/qda_rpmsg.c
+++ b/drivers/accel/qda/qda_rpmsg.c
@@ -180,6 +180,7 @@ static int qda_rpmsg_cb(struct rpmsg_device *rpdev, void *data, int len,
 	}
 
 	ctx->retval = resp_msg->retval;
+	WRITE_ONCE(ctx->is_work_done, true);
 	complete(&ctx->work);
 
 	/*
@@ -315,6 +316,8 @@ static int qda_rpmsg_probe(struct rpmsg_device *rpdev)
 	if (!qdev->soc_data)
 		return -ENODEV;
 
+	qdev->poll_mode_supported = qda_soc_poll_mode_supported(qdev->soc_data);
+
 	ret = of_property_read_string(rpdev->dev.of_node, "label", &qdev->dsp_name);
 	if (ret) {
 		dev_err(&rpdev->dev, "Missing 'label' property in DT node: %d\n", ret);
diff --git a/drivers/accel/qda/qda_soc.c b/drivers/accel/qda/qda_soc.c
index b826fa2135ff..3a3e7ab290e3 100644
--- a/drivers/accel/qda/qda_soc.c
+++ b/drivers/accel/qda/qda_soc.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 // Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#include <linux/of.h>
 #include "qda_drv.h"
 #include "qda_soc.h"
 
@@ -7,6 +8,7 @@ const struct qda_soc_data kaanapali_soc_data = {
 	.sid_pos = 56,
 	.dma_addr_bits_cdsp = 34,
 	.dma_addr_bits_default = 32,
+	.poll_mode_supported = true,
 };
 
 const struct qda_soc_data default_soc_data = {
@@ -15,6 +17,37 @@ const struct qda_soc_data default_soc_data = {
 	.dma_addr_bits_default = 32,
 };
 
+/*
+ * Platforms that share default_soc_data but whose DSP firmware does implement
+ * invocation completion polling. The list is closed: new SoCs advertise
+ * polling support through their own qda_soc_data instead.
+ */
+static const struct of_device_id qda_poll_mode_machines[] = {
+	{ .compatible = "qcom,milos" },
+	{ .compatible = "qcom,qcs8300" },
+	{ .compatible = "qcom,sa8775p" },
+	{ .compatible = "qcom,sar2130p" },
+	{ .compatible = "qcom,sm8450" },
+	{ .compatible = "qcom,sm8550" },
+	{ .compatible = "qcom,sm8650" },
+	{ .compatible = "qcom,sm8750" },
+	{ .compatible = "qcom,x1e80100" },
+	{ .compatible = "qcom,x1p42100" },
+	{ }
+};
+
+/**
+ * qda_soc_poll_mode_supported() - Whether the DSP supports completion polling
+ * @soc_data: SoC parameters of the device
+ *
+ * Return: true if invocations on this SoC may use poll mode
+ */
+bool qda_soc_poll_mode_supported(const struct qda_soc_data *soc_data)
+{
+	return soc_data->poll_mode_supported ||
+	       of_machine_get_match(qda_poll_mode_machines);
+}
+
 /**
  * qda_soc_dma_addr_bits() - DMA address width of a device's context banks
  * @qdev: QDA device
diff --git a/drivers/accel/qda/qda_soc.h b/drivers/accel/qda/qda_soc.h
index 33d8ba81403f..a8d540338a70 100644
--- a/drivers/accel/qda/qda_soc.h
+++ b/drivers/accel/qda/qda_soc.h
@@ -24,11 +24,14 @@ struct qda_soc_data {
 	u32 dma_addr_bits_cdsp;
 	/** @dma_addr_bits_default: DMA address width of all other context banks */
 	u32 dma_addr_bits_default;
+	/** @poll_mode_supported: DSP firmware supports invocation completion polling */
+	bool poll_mode_supported;
 };
 
 extern const struct qda_soc_data kaanapali_soc_data;
 extern const struct qda_soc_data default_soc_data;
 
+bool qda_soc_poll_mode_supported(const struct qda_soc_data *soc_data);
 u32 qda_soc_dma_addr_bits(const struct qda_dev *qdev);
 
 /**
diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
index eca30615635f..5b8fac6e5b57 100644
--- a/include/uapi/drm/qda_accel.h
+++ b/include/uapi/drm/qda_accel.h
@@ -20,6 +20,7 @@ extern "C" {
 #define DRM_QDA_REMOTE_MMAP		0x05
 #define DRM_QDA_REMOTE_MUNMAP		0x06
 #define DRM_QDA_REMOTE_SESSION_ATTACH	0x07
+#define DRM_QDA_SET_OPTION		0x08
 
 #define DRM_IOCTL_QDA_QUERY		DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_QUERY, \
 					 struct drm_qda_query)
@@ -39,6 +40,8 @@ extern "C" {
 #define DRM_IOCTL_QDA_REMOTE_SESSION_ATTACH					\
 	DRM_IOW(DRM_COMMAND_BASE + DRM_QDA_REMOTE_SESSION_ATTACH,		\
 		struct drm_qda_remote_attach)
+#define DRM_IOCTL_QDA_SET_OPTION	DRM_IOW(DRM_COMMAND_BASE + DRM_QDA_SET_OPTION, \
+					 struct drm_qda_set_option)
 
 /* Request types for drm_qda_mem_map.request */
 #define QDA_REQUEST_MMAP	1	/* Map a whole buffer */
@@ -290,6 +293,49 @@ struct drm_qda_remote_attach {
 	__u8 name[64];
 };
 
+/* Option selectors for drm_qda_set_option.request_id */
+#define QDA_SET_OPTION_POLL_MODE	1
+
+/* Values for drm_qda_set_option.payload.value with QDA_SET_OPTION_POLL_MODE */
+#define QDA_POLL_MODE_DISABLE	0
+#define QDA_POLL_MODE_ENABLE	1
+
+/**
+ * struct drm_qda_set_option - Set a per-file option
+ * @request_id: QDA_SET_OPTION_* selector naming the option to set (input)
+ * @payload: Per-option payload, selected by @request_id
+ * @payload.value: Value of the option (input, QDA_SET_OPTION_POLL_MODE)
+ * @payload.reserved: Fixes the size of @payload; must be zero on input
+ *
+ * Used with DRM_IOCTL_QDA_SET_OPTION to change how the driver handles later
+ * requests on this file. One option is set per call, and @request_id selects
+ * which member of @payload that call uses:
+ *
+ * - QDA_SET_OPTION_POLL_MODE: takes @payload.value, QDA_POLL_MODE_ENABLE or
+ *   QDA_POLL_MODE_DISABLE. While enabled, the driver polls shared memory for
+ *   completion of invocations of a dynamically loaded module in a user PD,
+ *   instead of waiting for the interrupt-based response, trading CPU cycles
+ *   for lower round-trip latency. If the DSP has not answered within the
+ *   polling window, the driver falls back to waiting for the response. Fails
+ *   with -EOPNOTSUPP on a DSP whose firmware does not support it.
+ *
+ * The bytes of @payload that the selected option does not define must be zero,
+ * so that a field given a meaning later cannot already carry a value an older
+ * caller left in it; an option added later may take input in its own member,
+ * but never in bytes another option has already defined. The driver rejects a
+ * non-zero value where it expects zero with -EINVAL, and rejects an unknown
+ * @request_id the same way, so that user space can tell an unsupported option
+ * on an older kernel apart from one that took effect. @payload.reserved fixes
+ * the size of the structure, so adding an option does not change the ABI.
+ */
+struct drm_qda_set_option {
+	__u32 request_id;
+	union {
+		__u32 value;
+		__u8 reserved[28];
+	} payload;
+};
+
 #if defined(__cplusplus)
 }
 #endif

-- 
2.34.1

