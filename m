Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279359;
	b=zZNQYPvFrd6H93xInc8vdEb6psoydnCOZ3NLIbU0PQExGPY0FeIgk6hCfuiDVem3kIu+
	 kjQ7KFhDuzDVpKXZ4KHnycQNTotpxPWHNSt/x2J3NT0FqszZaV3RHOtuMk+chUhleHzjp
	 sVoRoLgdnk97w/zFvNaV78hjb8zMYKLut377T/5zXvbdkQjRCJTBOeRxSeGIvxic3gviz
	 71M7cPQj4+tQcpMA8W8tCc5EjxPo3rrRpjAnqImqQpQbK22BveObR3uTfPb/m5mSUqaBN
	 pmF510jkFPIcKKG6qY+pBjhtYHWnGqZtgkb+iwsRu0fzp/MTWZLErSACq+Jf0UKSulA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
	b=Lx9mpaKCbcYv88+FRcrO+DDkiolpxbLkhwNQQKAXiUJqgiPNvU5BUTBuiAZPKV4BnBkS
	 OM81J5TGPV9MSZ3oWsQo52U3KFqdlxk3y3px+ugqy7nFEiQuyRRWr8PRfPQE9mhKKuZ33
	 NW535skNDKGAHd2PFd42ulBMtXeT6pEn/wrUNaWvixEfhEap8xubAco20GXM7oUMWW7YP
	 UJXb5w+bqBu7KFDuW4Ktbhy+m6YRFQ5I0kvh2AYNPCw0WujTtqxSQYWUQqXqvojqLPfGg
	 PIi1e7VnvXsRWMc9kpt0kvOWRd8tJlNHouC2ZLzPiWV45vzRQw7z9K2AX5V9y6YgYyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mCb4X0NB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EiLAo0HR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD7D606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD7D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mCb4X0NB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EiLAo0HR
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK923e349142
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:15:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=AvZRlWdP8lE
	OVKYNb/e9748j5Krkymf+L3K/kjbe74I=; b=mCb4X0NB4EWYu8714iYRTA82pS8
	Z6GbnlVb+ugOgCEMbahAzMouv0eyA0dY0H6awAsF63egl8W8S2ZTY3sMgnK5BpjY
	7BgDW19tvfLhNTqfXijZIBtyhXbZvJN88i3uML8fk84z1QNOUc7/F769/C9iI0hi
	MEe/izb22n622g09w6+ijeFBDn8UX+91Ajwo9AYneJqkuvh5+7blT6hw4KPCa7+M
	dqekEnRrf5AFTBSZ5F4+3GPvNhNfdqJQTEnNBSo6M7ddZ/ZmM7xsT52uLCtNck7d
	SODH4AQ9dlq7QiFnJow30hsg//1+W1idaGXEEvnE6Q5I27EdSjpg8gfcxdg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kt9te-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:15:57 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f053f9631cso471695ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797279355; x=1797884155; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
        b=EiLAo0HR8Lm6fXb8LjBrp8A6HNu7D/Xpe0o7LrdKU/GL01JRou6L4Cx8xp7Fc1o0aj
         ef1K5ZyHIa112uEZuT16ixELVACaCPr24P+JJWGzNiZjnAPahujSKUit9LkQC7cJXT0x
         KarrOq63AIXqIB9lWPkzlcEb/lMlgUrRmGYiHdouW4+/AdDTXC/+3bbFinCZZJYQC4ko
         PYa0/M56VzX6fUbjtgs5vyBMdwTY/WHyIb6RKhsQdcgTlxIdfdMZq9FmAV+1NJ64kVGt
         ACa1TiWnLe0hNkcgEMru+HRBYrpV5dDxKxlXm7YymFIUb+7lROpUS40HtaW0hPJGYJxL
         HCAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279355; x=1797884155;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
        b=RghYwAsuX8CtaqkmYqiX2ojHtLQ89/x4azoBGPSmhqbvbT5I8TL0JfLvG1JSO2uvpb
         Du7gvEJk9idePg18Ha2gYlsiHME7BfV8+7ADuE96ynur9JbJZblPNd2mCDjd7V8bl3sQ
         /btaAkKXB02dKHHrW1Z9Rp8Ly/8nbRuQSnGA9v8HJ1Jt0RfXWJx44fzNDOE8zC04fvxN
         vMe3hlwykRZZASlmm+nSNP80Akgh2IN7aDYukG6ssz8wlAz8j5SgqVeNaeWP+2XbVCpF
         WU/jHOGUN/MFItlVlAPF4fii4SYcGN0z/ToRaGFFwbEsEiigGrNKi5jbJyZEAVoELt3s
         NePA==
X-Forwarded-Encrypted: i=1; AL+hErGnzSuvnCCxWuKet/hAgGR0FxKBAxQ1r31tkzaEcBjWEwygd6AIpa0OaGfhus+mhqI/Cbio20ecLRRlKB18@vger.kernel.org
X-Gm-Message-State: AB4q+uGHXdIKp06jxkDEI6Tm4lcE207HBIZ8neR7vAnhy8UxggaSDT8s
	OehNECw8Jm1p4BDZtJXz0CPJbxRGHvSCAl+t3Kswe84k8KqO5tLRvVOmGgK0Dt4julvXQBnLSzg
	snIHR9RNGgax9JZNsmfa9MpIwfODPE9TzDaXQK0km5uKkEt0QHXyw8wgc9xM2xOtM/yRZ
X-Gm-Gg: AZFdTZctp36GFchc6YWIpLcusS0BUkUGDxaWxtBe9vyI0WLSYbOSx3zsDFhFfyxoFsy
	LsR2CVhDydkO13vnfuCaOhDCuXEvN0KptuDVJyPjbQBZM1rJ9zSvUETDiW92kYw8YAnLUSVIEPt
	rPW9TW81o0kB8zHkFRmFI9aT2dYQCO5qtjrNpBqI11e6bm1pVD7icsOtoUtE6Gbhfl2ja9OGSMy
	v4xTp1zHA9o9NC15gmaV4ITgjv3z4rEiqDFk9e737pZ8EgjlpElyImYXLEz/EkvVt2fEQRQ9BH0
	50soKkEHzsRH8qeRcSiwNzX6IP/HC8EF/TPf8MlLBKZ+d6AYXJcmDtFurH2yNYPjZ4T4blfOTB4
	/XcQCE51n+dZ2pzn8M4Rqrsd7X9ouaHDYxFgS3260UkKxSjGmb8T53rxqZgb6wxoK2rlvdU7zNC
	OF+JnMJNdBCZHU5MfdJcvSy3kiZQoLZNJc2MCRI5nz/CZv1mjch1iJs2ZmJkE4
X-Received: by 2002:a17:903:124a:b0:2ef:efae:e8e7 with SMTP id d9443c01a7336-2f4a8e5ff23mr68611955ad.0.1797279355379;
        Mon, 14 Dec 2026 12:15:55 -0800 (PST)
X-Received: by 2002:a17:903:124a:b0:2ef:efae:e8e7 with SMTP id d9443c01a7336-2f4a8e5ff23mr68611635ad.0.1797279354796;
        Mon, 14 Dec 2026 12:15:54 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm53862655ad.16.2026.12.14.12.15.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:15:54 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v4 1/7] drm/gem: Add some cleanup
Date: Mon, 14 Dec 2026 12:15:36 -0800
Message-ID: <20261214201546.1569466-2-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfXwP7aNyzUqqpo
 6iMtTvsqeB1/uwELMqZg0ZhThli1SRbKBaxgOyN9Nao4/5NFZYUzzqPcWP3xfN92QPUdIkUX4xx
 Gz194xljqEU9/VFqkYdrZnT/qSeC4tI14IIuRGYfbmAfCjIdYe9lylx3czmpTHxDg2TOKlfgVaP
 JU0yA7ev16DUSYOsV0oBvyKsBZEDcOZBAPbzBnovixhhbOfIXxZYbQwrspB7toP2ZJNHEF8dv/9
 FCSEVOm6TsbRhBdeSVIKIRABOxMnTSdI49BTtCXAQvNNWH5ZxKzlYpuMCCxHBPzWLvUVXpcYrlI
 2DU40Gq4ouye58o4NUlB0XAoiT5coN/FNyw8SYHWiVMbW/IW3Sllu+MlOlQiPcUB4nK8o8XSnQs
 tjpLVUVQBIqr2ZN8YVEAyOaBPG3xT7X5QhDKwBmfuG6tUIt3BZRMo5xAKMvXeTm3B7CZCmPY3KX
 o8hXJVpiyabLw7cMUCw==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b204e7d cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=2Zyq88snInoEopLxAhUA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: sLu5JZkM9Fk_Ws8AK7mOd3qCUlDWhoi0
X-Proofpoint-ORIG-GUID: sLu5JZkM9Fk_Ws8AK7mOd3qCUlDWhoi0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX4du+S3ZJBJ3v
 mJeahpxD2UGH0Bq8NIZTCEF1qE64080FNBPIIO+dxO+3qBIwtmrz80dfG+5ht5oVco+HMxg/yDi
 vtRrJ/e1iO9OTSSzcSE4rSoz+fUvZ+o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140080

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

