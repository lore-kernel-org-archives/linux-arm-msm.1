Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848982;
	b=y9NUCdV6IhuRXWOvnoh6NR23XoYlhpxs5DiWDCx/Ezf4zaQlemTseP8yPvIk+9VHUXXv
	 jreeMjCKXwbX0K5wIzabguREHDd4+ZS23A3/4ymn85WM1keFeIGsmU7gZwoFSLWk46x0o
	 9Avo4Vd6AOt6WLAlFyY9F4T4kk7/3oan0EGTQWYXC7oDY5DOkDwf+lueMP18OQTD6Bdye
	 mKDKdfsjjENbjTlY3Ayu29zQpikWhfI+8bRgX3mVDxTaGu8ilgE90yZSpw5Nq5AIJqb6l
	 RLGMzwfGBIi6MYLOfcz1dDEJSmk17HGpgHRpdiWCSUCdrtD+SeSmIYs9YC6shWpc/Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848982;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FbKEvqlE30w9zqaRtPypWaxkjlAf+IssaZnmChGssFA=;
	b=zC3bj8l4FBzCqMJc4H5fjd1UVMaSZoOv2j/P899l3AcbVh071BHfIK6b+4mQOdhJLd5+
	 eC/km94eyyKmi88lSUHsrv6UZ/es2HKU8vAinFTbwgn86tlRfE1lVvrok027P25u9wney
	 xkpbVv1tNvGCgcwnmimbG+loVloiMZM9V4XvydPbM+RRHe0DbfvBx17Na571+NAn/SXHH
	 RuZrCEszUvdoZlgBis4TXTwMzjpaVyFgoVgwpsGchMTDHtUxQYkuQ7SyDlRLn1TgsKyur
	 RTmn/cwPF10ka7UIX6uoSG/6AUMv+x9UGzqFuHH1F1/IWgQBG2oEKvgNcW0MZ9RSD0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I2dXLhuL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=daYxm4lX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB758606A32E
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 20:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB758606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I2dXLhuL;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=daYxm4lX
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fj28Y708186
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 20:43:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=FbKEvqlE30w9zqaRtPypWaxkjlAf+IssaZn
	mChGssFA=; b=I2dXLhuLVynUzG3JR197oDMqcUAxLvjlx4D9xYRAn6sVs2Yrr4L
	9edNx16mhSnPj9fmrx3EZXvNArDHC0YFCA3V6b4yCtXLIvKZhadKpL8uTDzaDzyo
	g39JUtawJuD9KA/bn0aX856t/hx+WJQbb3QNa9aCxhTN2LW6U6gnoZOX+FX9wxqy
	bODnMS/KsfpZHnAf+35POr74ltNUdQ/rrSIGkFgF+jUEE2Jy3EKfbnrY1IjUgOUG
	HBqwxticG5q+zS+r11GmTc5BEef4GHozYPX0DIeQ2jZNnukgMbfsrWXZOJVlaTWj
	Ry/9P+pWs1pBmSabxN0f1cr1SZRrQCCjUWg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591ahhp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 20:43:00 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b58410c467so1327720a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 12:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796848980; x=1797453780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FbKEvqlE30w9zqaRtPypWaxkjlAf+IssaZnmChGssFA=;
        b=daYxm4lX0nP7JxIly4gL1vu9inq6LnuAHsAvslFTp+VzAd0ZijMHzcik3S/Zyb6aG1
         oJFcofkS1psy9z92t0nLpE1bngRipWPfbGV92lqt4P3MGWDMufhatoziXmgi5K92Q89G
         Wlc9anYtkws3GD9wSgH0dmm+FG9HxDVATkXzAsMKr2ma4kUf78JfeVkd4tADgDbOlwVp
         00IPxrQerkSJNAlsyNgdbIMb8mKdMF6Br5PkMjYszvMDoaDbnX1yZ1hT/zzj1VbMog1v
         CRU2cYX4UjEbO5XrFq7v0qVjL8BBasCeGdC91RUto14Mh3DpKZfW0X4lLXEnxZr/r+2N
         WI0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848980; x=1797453780;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FbKEvqlE30w9zqaRtPypWaxkjlAf+IssaZnmChGssFA=;
        b=wIEpaKSQw2FJwyfvM8V4WZ+bhq72iLhHdifYaiECfW5DEip4p+ov+8hlxjzDRf5iXq
         XBKHYgB//zN3JlbaA63oB+nNMBtpEX8A+QAcWS1R7+qM+41YRJ7ZX3fnYG373zdiVmJS
         1lddpj7KU5bHRchTXk2egz2sIXSGffs7/jLVW/zQvuJHD2AWiSypH+2oDGCWe/GixT9W
         I0W3fS9gcN8t9XF8t/yefCCt7pt0Va897cTg6gIZl5T91++jXPhfXDaZ0raIGjTp1RyS
         lfxCXtBqMxKkKRusXau0CqC4ZvFG7bR8RwR6Xh0D7twWgPqba/pU1d3Us3h1ZsptjUHw
         VRCA==
X-Forwarded-Encrypted: i=1; AL+hErGcqM9QIlEZtJ3k2/8TzlqSvX0KLVNh3aBsggfTSDZqVZ34nfFv+53S9PNGSMolEPhbOEuSDC2hN7l7tgGq@vger.kernel.org
X-Gm-Message-State: AB4q+uEpqXKNdGbn9A0y3GRGhoLURNx95IjkwEvpsrHa5HBSjobAkv7T
	ZC7s1u5Fx5YoraL4IpM2EBEU+HCpzMNB9WZylOJQSnBZyIhHDPp5GdKrPMbQZrh/YPqyvAIGJtY
	4bu9lgWDIMLoUjq7n6E2/SePxS+/0PnC3esaR6P5EisYvZ+g5zZslQWoCRQ2ypj2E3b95
X-Gm-Gg: AZFdTZf5xyhPo0mOHWq4DopzzbxWai2/13uQWn8UkK7jTYFNfPUG3D+J58yaR2SOQZk
	YnAISrtTodHu+EZDV3R6EDIf2vdZjf2RBp69tNXb+KfwiOT96y3I18Vg1P1G6i46o8LVAxKWAH7
	4e2uaJs+c0HeOhvOEMoqT0DkOafSRS7T8tPToGVrOFLjqV/+9v8PaCCRueAtGL3jwu2yfbSMp2d
	fkb9oSS1klzbMD2g4LN2iPdbUYiDm+oAAsp52yx1w8Oq41gV9nANloGN55hn/O5OEd3kJ/ygFV8
	Hc3s4fDE7XJ6bVcekSgO2ZuXgMNnulH/fk2Q7BM5SQe9fNV+b8ziKqY6l11EORZKbe8eF5Xai5S
	mq6x1Lnfpfkz54dcG2DvchlfyL4d32E8EFqW3Wyf15msOxmRzkRiCo07fDUNpnrM+Dsdp5gzes9
	xrprqamSkURoegcqT3TkVubs7G/UWdSGSq8efqg4fGw0NI1QHu3qpq1eaL8Ko9mg==
X-Received: by 2002:a17:90b:180b:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b86f101fb7mr4534643a91.3.1796848980195;
        Wed, 09 Dec 2026 12:43:00 -0800 (PST)
X-Received: by 2002:a17:90b:180b:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b86f101fb7mr4534624a91.3.1796848979726;
        Wed, 09 Dec 2026 12:42:59 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm115577a91.6.2026.12.09.12.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:42:59 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Simona Vetter <simona@ffwll.ch>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH RFC] drm/msm: Add MSM_INFO_SET_CACHED_COHERENT
Date: Wed,  9 Dec 2026 12:42:53 -0800
Message-ID: <20261209204253.1158898-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: XWRaQEn_c0ZmLJFPKgbrGanMniggAWVh
X-Proofpoint-ORIG-GUID: XWRaQEn_c0ZmLJFPKgbrGanMniggAWVh
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b19bd54 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=0cSSGQJJhcA_ldMObm8A:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3OCBTYWx0ZWRfX5ZSg4xZMuJZw
 js6/bAcIN1jwTPO4aNn3/PxCb5KGoBrvKuHaVBzJv9SYrPmn97VY1NgXQB6LFqCg73EyCnrHi6t
 PS57O+qZHiLsr4nfbBv3IgetZGkJP5A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3OCBTYWx0ZWRfX37N/3ugmwF8u
 PDsF48UGz15lvz+DyDSdpMY7aK0T3SovYomLI/n5dD5nNjyK5SCDLnA/q2mc6AZa7LCLxz3g5bg
 UmMrKPMZ1iyt1yqulINfbIo2lPw83KDubtUXdVmK3BdW1U/p8QKJLnx8ooCIuOooRfsJfGHlBlm
 1PZHXdvx+V5QS1uBlis4nSMAvN7IU7nki9YiOEKKcQ4UMShO4DeC1VvJ2SXLMptVQcfmShg7jJB
 xO0T8uWd81JF/4ovAUj1EHNe7buKY/X3r8pfPllZh1/CGeztafwVbaV5buYQcWcvhN+hZeVk7ZD
 KFxgBTCK04BYK6uCxm19pAZdViOcOHAA5ZvvV8J+x9dKgul7X4QvD5hsFi5T1JDFUgUBKhoBy/t
 W+V6ZIW3Pt8USzJrSfqCjVaEuWZQ5KYPXTJxnuF42BFFQElSJOsTcC5LXLBZePmuNwAuY4AiREW
 opA7wRP/UbDf71+CvwA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090078

Allows for mapping imported dma-bufs to the GPU as cached coherent.
Restrictions:

1) Only allowed on imported objs.  Otherwise, set the cache policy
   when the object is allocated.
2) Only allowed if the obj is not yet mapped to the GPU.  Otherwise
   it is too late.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
I don't exactly love this, but I'm also not seeing any better way.

This is to provide a way to implement cl_qcom_ext_host_ptr_iocoherent
in rusticl.  The scenario is a user/app allocates from the system
dma-heap (mmap's to CPU are cached), and wants to import it into the
GPU as coherent.  When the fd is imported into the cl driver, the
app sets CL_MEM_HOST_IOCOHERENT_QCOM for the host_cache_policy.

Ideally I'd like to know about an imported dma-buf, if it were to be
mmap'd, is it a cached mapping?  As-is, I don't see any good way to
determine this.  Ie. if it is a cached CPU mmap, use cached-coherent
gpu mapping.

Alternatively we could add something in dma_buf or dma_buf_ops.

Suggestions welcome.

 drivers/gpu/drm/msm/msm_drv.c | 18 ++++++++++++++++++
 include/uapi/drm/msm_drm.h    |  1 +
 2 files changed, 19 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index f7a0d43cd06b..e9c533b7bf16 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -662,6 +662,7 @@ static int msm_ioctl_gem_info(struct drm_device *dev, void *data,
 	case MSM_INFO_GET_IOVA:
 	case MSM_INFO_SET_IOVA:
 	case MSM_INFO_GET_FLAGS:
+	case MSM_INFO_SET_CACHED_COHERENT:
 		/* value returned as immediate, not pointer, so len==0: */
 		if (args->len)
 			return -EINVAL;
@@ -742,6 +743,23 @@ static int msm_ioctl_gem_info(struct drm_device *dev, void *data,
 		ret = msm_ioctl_gem_info_get_metadata(
 			obj, u64_to_user_ptr(args->value), &args->len);
 		break;
+	case MSM_INFO_SET_CACHED_COHERENT:
+		if (!drm_gem_is_imported(obj)) {
+			ret = UERR(EINVAL, dev, "only allowed on imported buffers");
+			break;
+		}
+		// TODO scoped_cond_guard().. but kinda need cleanup for drm_gem_object_get/put()
+		// for that to work
+		scoped_guard (gem_lock, obj) {
+			if (!list_empty(&obj->gpuva.list)) {
+				ret = UERR(EBUSY, dev, "not allowed on mapped objects");
+				break;
+			}
+			struct msm_gem_object *msm_obj = to_msm_bo(obj);
+			msm_obj->flags = (msm_obj->flags & ~MSM_BO_CACHE_MASK) |
+					 MSM_BO_CACHED_COHERENT;
+		}
+		break;
 	}
 
 	drm_gem_object_put(obj);
diff --git a/include/uapi/drm/msm_drm.h b/include/uapi/drm/msm_drm.h
index 3d363f12f66a..9de5561d051b 100644
--- a/include/uapi/drm/msm_drm.h
+++ b/include/uapi/drm/msm_drm.h
@@ -187,6 +187,7 @@ struct drm_msm_gem_new {
 #define MSM_INFO_GET_FLAGS	0x05   /* get the MSM_BO_x flags */
 #define MSM_INFO_SET_METADATA	0x06   /* set userspace metadata */
 #define MSM_INFO_GET_METADATA	0x07   /* get userspace metadata */
+#define MSM_INFO_SET_CACHED_COHERENT 0x08  /* see commit msg */
 
 struct drm_msm_gem_info {
 	__u32 handle;         /* in */
-- 
2.56.1

