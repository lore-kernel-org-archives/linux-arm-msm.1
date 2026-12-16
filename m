Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458838;
	b=TmKNYvW59VgfJUoDhNqG6eQhJMlw80SIvkqYdIpSyacUU551nAmxhkFStrXZ5goIlq/H
	 bAh2/dGRcu4PhIGO837KOmc/55CW0M+DcDrLg2yMpz6sne+FowqWmaxflKwSe89Wrhp2d
	 qkZNu2A4SIvjFs03sNR1dVnvOxFh3Eb1SFaOKY/71gvyAGCuOIPF3lf9gMWS6nVTqSnov
	 /wFKoU0HOHDN+l/1SxnfbCgvWL0wWHm/Sdonc2TfAcYRTdVptBMT5zeklb2itNFgwde2Q
	 itwududQapApkJljjbHeb9L8fpSQZnw3qJe/QaseCE+NcxC6rxcK6EfzVpxwU6UXUcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458838;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
	b=kUPL/7KIPcBLeDAYSy7bRLokn1nTkSvmCFEPZNIbMeXYI775hLZC5Ue9G0PrxnJt1U4D
	 q1I2qbk83EuHVnKL0Y0LGRLUwefRMlM/RmVE1LsRKjvvP4jqLhn/e6p2HnGZ9VAMg7D+J
	 gWZlDyBv91MJrdI2jX+QWphMwIM4JkO9nT0Nf0Ljj0tO6TjnZcv/BUed06bXdgy3vPvLH
	 qR95DB2g/eFuDGVgpKmyaXMXx2s7fbYHvCr9fWKJ2d1BAkLB/LEIXg2Mi5uY1Uw1uRON5
	 wbMKSPFI4vYoGWQV9WhjKzG4ogQKR+JYMgrBoQ3V3E0bdHDlz0Kzm18BbQQgxRVKvyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVUmoc47;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dAXcxmPC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2AC2606A6B6
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2AC2606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVUmoc47;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dAXcxmPC
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6dEB1242345
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=AvZRlWdP8lE
	OVKYNb/e9748j5Krkymf+L3K/kjbe74I=; b=cVUmoc47HeXZYSTc7leor8VYP19
	QPkD0rRcgiXArQHAheBbjJEHvsXsEo4FXThbW4ZqtyYnly3QhdOAqV9tg1jpRZbw
	eC8w1vuOs4mu1T5g4yWmyg4aPnkLBcru5Z7otfVN8SFGq8u61sKTWvtJgzfxMEK4
	2n39qsmV2MNg1dlqm5LQ+O/sqvuXv6DBQH1wzLGJOnWl28mXTYBbYRiBF1hWrArL
	Q24/Ukg0evgDMlgKZ0EDWQUBJHdXYDz7ofCC1RO1hgqy9HuSVQua69AVK/9LJDIc
	Car9xiPeRyRY+UQe4wnyCGPbWgCOddzqRJdW2gg9He5GiR88flDuQ7jRY2A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscstrkf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:17 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f533b196e9so1052475ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458837; x=1798063637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
        b=dAXcxmPCBa9ig/Gh2dFJMC6LvvYuvNnErmDkvuBRSwy4s5g+zajdLIL9kksl5C3aVT
         hOo9BYMGj94gDK8bZyzCmysZyxgEI0yiRKfOQwy9/kaHLtJknt/qTPo7kzNZqum5c0ky
         nxKbaD2ma42zFLMPtmjI87C5+z5Rv0oKznVtQvHYd8ZQmw6fTtwa04bxmC0bhRVkemlm
         ZNazwzFlkTxu+W7W4R7M3jfFxdvVk5i4bB+L1LbgQZMhv1ZHgeo9ymIjJF+fjw0Gl6xT
         NFIEbmZtzAltKH+0a9yQw+SoMtZ9qaoyajxiEta0CjFQ6bk6PyhIynNntiMqtHpa8o9F
         PRoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458837; x=1798063637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
        b=ejOdZ115VtTxqJ/3kpoD0rD4vEQFDP6L1ea07N7fwAVqKx5EzsFsxEeXuk4z8CkIVf
         MjuzWpxYfyePgyjvYCeXj4hLyxXnJkB8I9huVTKuBDwnYYoruiu97lIwyORGFBIzsKJf
         8xshPgDUMIyKOn4HHP1uc4pb4iHq1mT+YYE35nW46SU3XywcPHr4SAr8tThMUK0hjniE
         keKHA+++H4WlzgquySJOp15ItLf8Xc0nCxC00aZ7oAQktFusdpwmZ+oDpOUoB0wLKJqH
         JEG6ra8zw0sqlnGzkjmitBbPeiXBNxBdMvPoOcOYhowzymYT6XI3c6wqoBfzzqWIFPk1
         b17g==
X-Forwarded-Encrypted: i=1; AL+hErEh11L1sZRV4Sxwh+BhFlvdf8HCf9y8BK4HxuZJy7ESj1aFciiMAgj5O+MwnvEV0xI+dhW6kPFUzzY3CtoX@vger.kernel.org
X-Gm-Message-State: AB4q+uEKS82g0viOK+/rpBHeZlXCQ7ZN625ck4DDgaE4BEQexxKd/X+5
	8rRUI2t4pA6zDBo/AoOHcAGDGlHCszr/jXjJUsv+QmX4rByV7RaFVu44OApfOy0mT6I0t05yXWx
	0TnmJCzHkDdrFAm7qVgg+LiggyGwntXp/D6/cLtnSbQMVis4vVGQsHqfWjfIYOVznFjwR
X-Gm-Gg: AZFdTZeLyUADl0mtECZP7xltQcfs10cO9d6nORo4eOI5VRqaMb6gQgN/8uXzLh8Yke/
	NazZiLeHqKieWTyJv+1iarLaNLNenda1rUEaER2nGm3jhQB+4vQoEZ4WotK5amXHF6kPkCEmN0R
	gQ5v/PiZv+FYl/zRjPebKNnMnQdgNssptzNwRX4HoqlAdr/xZ9sidGhRWlu3e4sVGtsUB1uT2dS
	rdAROP2yPBbJw3QZftV1Ox9L5PA7olBrh7D6EyqeMCKdma646zH93W1RbqfI1X14rPWsEquPG8Y
	t79XklhwDszLIyR18P8SgWmZZi7n3mwJMlKyE93bDW2csnfplDQj+FSZKFJQa/w42i1a0Au9IsS
	9OqyNOO2xV3ln/nGUl6qPXjGRXFn/iRgA5izIG94MhvUV/nq1YHt0BeVYd6qCVHndgxiz+hktj2
	zdh/xxtNt6j6YzWYTT+C+XyqWJ64UiIehjTHq68pCKegs1m6LQgVnffM1YAtcEs+XLJcNf260=
X-Received: by 2002:a17:903:1b47:b0:2f5:34d5:54ee with SMTP id d9443c01a7336-2f534d5567bmr18956745ad.36.1797458836641;
        Wed, 16 Dec 2026 14:07:16 -0800 (PST)
X-Received: by 2002:a17:903:1b47:b0:2f5:34d5:54ee with SMTP id d9443c01a7336-2f534d5567bmr18956475ad.36.1797458836163;
        Wed, 16 Dec 2026 14:07:16 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a59c3esm55639875ad.35.2026.12.16.14.07.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:07:15 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v5 1/7] drm/gem: Add some cleanup
Date: Wed, 16 Dec 2026 14:06:51 -0800
Message-ID: <20261216220702.836602-2-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
References: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b230b95 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=2Zyq88snInoEopLxAhUA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: PsrZH5R0Cn972ZeJJOCBgyDgjMHwFYnt
X-Proofpoint-ORIG-GUID: PsrZH5R0Cn972ZeJJOCBgyDgjMHwFYnt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXwgBt7TuOHuK6
 B8R6wb3155lq0c6/A7+Gk8Jj/Z50xkxJa4nsiVaM9Uou3LzzJu7qqFY2yg8ueUJB9cc9i5hSvjm
 WUBj4yCCErb3r/M90L7gMPL9OtUpWzmxrGy2e5HdnUuKBR44aY1WOum1UVre2XYU5sI/eACsnc3
 i74FV5jjMkjxXZ9x9n2aWvR/zFhE+1XLizEXgBKe+4JPlr/VH+Vy/GIoM8e5GA6hJl1laBUfNLC
 705XdeW6RVY7FHmF/ca6Ul0hR/+7dHcwR7B3LZMYDTotwutROAa7SyuFEbpHYWCJkTbmWThsIEA
 2Ii0NtY/owM1DlJmu3uB6TEn5k88NyYwvYQK6YNqzijpQ/ICExnyYv9nbGDgLczLjdyZVk1cmXC
 SpuAy2uS5g6Sk4spIzWQuRRacgxzWVMbGRDVbkldnyWvhUHiFJjQGPSPg9jLQiu/HOoCgVPEYzp
 x8ZtQ6XgvknMidGTpow==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX3zUN+AqwYjJb
 bsIjbzMlk7o4Hcmr8AhlvJvyhexL7g+7Z3EGkCeckZysH6n2CYYr1bdILq7AjKcDOvXxIIUgcqj
 /1qKL2xG3ym6cKjIHYw0wq+MhxsLLSQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160088

This lets you do things like:

	struct drm_gem_object *obj __free(drm_gem_put) =
		drm_gem_object_lookup(file, handle);

And get automagic drm_gem_object_put()s, to simplify error unwinding.
and such.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 include/drm/drm_gem.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/drm/drm_gem.h b/include/drm/drm_gem.h
index ed329408acbe..19d70ada5f6a 100644
--- a/include/drm/drm_gem.h
+++ b/include/drm/drm_gem.h
@@ -34,6 +34,7 @@
  * OTHER DEALINGS IN THE SOFTWARE.
  */
 
+#include <linux/cleanup.h>
 #include <linux/kref.h>
 #include <linux/dma-buf.h>
 #include <linux/dma-resv.h>
@@ -586,6 +587,8 @@ drm_gem_object_put(struct drm_gem_object *obj)
 		__drm_gem_object_put(obj);
 }
 
+DEFINE_FREE(drm_gem_put, struct drm_gem_object *, if (!IS_ERR_OR_NULL(_T)) drm_gem_object_put(_T))
+
 int drm_gem_handle_create(struct drm_file *file_priv,
 			  struct drm_gem_object *obj,
 			  u32 *handlep);
-- 
2.56.1

