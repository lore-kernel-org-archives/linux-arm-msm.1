Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946154;
	b=hNHsUDB6SdQ7Is3GXNw1Hwh9Cuu17mAvJ+0rYI/hitsbQBllurJwk5MN+Ku9W6dohZL+
	 e4xwqTAZSFBTN6sI/6roQQgwA2Ewp6HD4R7YUux2tQH48DmqXF86ghC7EK3+bch0skRdd
	 lzXkqnNKQpnt+P48w3AI3lPh9zk4mnk7Ib1inmx43myURONYlqi1/Q6Qv1N3Z0mgGU/dy
	 39g+ttvq4OUpgcW6+Bc5iGOhEZjzbkxHxMbWDy2uTLpTlG5OIKEknVZ/2QIUxdtXE2+ae
	 Cg3WQr7ZLAgpMz2T0KDwbuP9xVYlitXMCViWU42eEkfxte3hOsY/2/ATwEJYGNcmPsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bnA5SqhBu5kokyY1IPzwKREigIbo5fXAFbHMCLhH71Y=;
	b=jk30PvWHypfGOvdMFL/su3VTZAeeqVFgZeUpA9wX7TMdWBZUWUleTN0g+TVixqFMg7s+
	 P5dbA98KpD0D9/7QHQvXC7YErxeMYkq0EhgAxr2yOcUM/V0QbiMCqR1tsDPQoDMoo/EtG
	 GfugyvIbBn1kPGK4+2o5ho/7mtcGdEt2VbWrnxDn10EhQ+VW0KK/FRv+G5fNXwZpoIYWk
	 8z8QvqcjOj0u4q0oWTMZ9YS+y2gLTz3/837yhsRJfg5fuoNF+VBcz4C3FRt5FHRQmHehN
	 QN63xVfMJwwwBWa4B0SCVBShn++dsX4wBwMOPyX4W+KmGjjASON3zT4sxcGjBI/vykQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WA/xp6lV";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="P68/gTnI";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B2B0606A339
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B2B0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WA/xp6lV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P68/gTnI
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAIbA9D2509712
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bnA5SqhBu5k
	okyY1IPzwKREigIbo5fXAFbHMCLhH71Y=; b=WA/xp6lVCPhkZH6PSFCK4+Ew4fm
	/ehEQZO6KDPHDih08Ht3c4fihUVslVJVZtSQAj6iXMYRkkjESs3DKvy0kLCGyfWT
	t+6pQ/V/FA5uIA2f3HMwKFk5Uu55nbqofcEchAzFTph7E1Q9bC/wb82W7Nnrg50P
	6mTJuyD8/LnLZE4+TAEkLqj1i5mcC0eTYjQoI154xlUepePjQbz6LDzHYij52SrW
	KHTmLkkPyVsHO+0IRsdTlpz19MwK2P12dSSPEU7dnnVk5JzLI5+3BYZ0FvDq75xR
	FC9eds+OAHxCBUJUJiOvDso6bnB8uenUBBYNaiXg73X65UAyrkXnY1N1QgQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1ejs9t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:33 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1a5506329so644335ad.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796946152; x=1797550952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bnA5SqhBu5kokyY1IPzwKREigIbo5fXAFbHMCLhH71Y=;
        b=P68/gTnIwjuFPGJZAD2I0uJX8RQ9Fpbj/6BcGpBdsqJH+w7oA2UelfAqfu8CR8awwB
         XQlLw23BhC4IPYhf2YVRDjA9Gm8l68YkdlxV1EpiQz19hL7CwaVGnci1c8VueOA8mOJE
         /ar03lbYeZkx+hUeh/Lw9ozvJYtqQvZGK/AQHVsuoLclZZutSqUP/TZ054NjwDJFyN8i
         eWyP74eHDIu668WnSr6aVlr4yH51hH6wT5vCEk73r9CHKMN+N01KaWWAydylKnx4JMUy
         KAFQNlyZLY/UjaatbNmZI96q+MYjI3gSgcr9kExLYXVnjLsgrIeHWFVUPtYzut7cp9aG
         NTxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946152; x=1797550952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bnA5SqhBu5kokyY1IPzwKREigIbo5fXAFbHMCLhH71Y=;
        b=BH1mPeG4Oj5z09zmv+qaaJHSRHYrggBXs+6O1wqpi/Dy5sKj2d2Na/xobSwQ+Ik/Qz
         u8ptAbQbBpOITgRJmk9NUwOeaG/7RNVVWSL9C+rP/hNpYnIn6lnlbTVhjvrtqOrFVEoc
         n4Hz3v2OHnTIBq7rDYwhWLe/w46LQVYPOMXowIHL/gxVCA9kroa1kJQnSD83ncSuCqlH
         JaZA/hrf1UcS2Y5+3VTuLAb4l8HbJv+Dz5pvVfMZn6EGlMKMj3vdHn21P30t5SQ2S6tW
         S90ER1n3s65+QSXo++c+to6/K+AzIm6kaYivSApJa2H5zg9vyQtie00iGa1gZXPSVvHu
         iX+g==
X-Forwarded-Encrypted: i=1; AL+hErHeLz920JFXybg4eqCNEbSWqSWmuDLvgA3A3a2dvhMKO6C+FVFYX70uBjDi7zZfu9HMr/BVh0XCr77egwbS@vger.kernel.org
X-Gm-Message-State: AB4q+uF0YSjfx2+7NCmdTJ3iuxacD+JoKId5ar7TxbY1yt98/SfvEaSY
	PgodYGkfnsaGXJAlm61Bx0jPtRgOUSf1z+qoHzBJRNEMWQ5K8FFVhPpUeQ5VAXLEsFBFEzzbiYv
	wsmXVYG/5jBXUDCoN79SIUhkBwcEF8nylmf1NP1naGf0nd902qPz0yr5hBvTL9v7Gzv3k
X-Gm-Gg: AZFdTZe4hz3elcjVlpmxbLCXESUa+mhEqgfKn4ZOaZ9n6dvv1n3b6vERaCyQ3jdAaYv
	qHL6K5DwvdW3fbB2amvdQcVrxI/YzhgakTnQfR1txLbJGnxh/I+KF3rlhf12i4XdtUTMZ3NWeLy
	9rYrI9Cqwb6w7DCQdVEh5+NUwsSk7GoW+CAcjO6B4IaEAYYO1gXSuCF91pGs3OPtVS/gVbcMrKX
	5KvP9WGbQH78MiNxVbPYULkJQc3Uc1fLXo0hMb6dKeHVM0L9b544rh7+M/tcK59zSDmTuS8hsbU
	sH1iZ5xLoI15q+Iqs67wo/dDV4MQjizWd0iqDozo10ciq9Wwkmagwn8ZOA3+7SB++E20x5VNyPX
	403nV2nrduqocBisB3IrjWfXssqHvn8J1ZjwtZj4fi0mrA2JI0WI4rtIKFLAfko7z4lOMdekece
	1MU50cAy9ZiX8ouEUFLliQOBoFd13TpP6jJ3XamNnty1g8TQiJV0bZv11OrjP9
X-Received: by 2002:a17:902:e850:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f47d3bd5e8mr4671405ad.42.1796946152273;
        Thu, 10 Dec 2026 15:42:32 -0800 (PST)
X-Received: by 2002:a17:902:e850:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f47d3bd5e8mr4671165ad.42.1796946151824;
        Thu, 10 Dec 2026 15:42:31 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm2950655ad.18.2026.12.10.15.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:42:31 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v3 1/7] drm/gem: Add some cleanup
Date: Thu, 10 Dec 2026 15:42:08 -0800
Message-ID: <20261210234218.19900-2-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1b38e9 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=K3_YPpXzQf2qwYZgzNcA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX2LKApYlavgIG
 Z6uTH14ZATqFWeJuULK4igekHlRVsuY+AnCRvCImHcN5RrSz8IY8Y5PIMABZCcH8TcrGzK2TKbM
 h+G19Zojwx5S7DLfB4CiMTiAxHUW+nw=
X-Proofpoint-ORIG-GUID: umUYgbXXksm38JKgsgy-7QKd7Snswv8a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX10qn2C7BWhpK
 WUXtC1I6HSV4jwuZVXFp9bSLgSi7JL0bXcjt1y4PeoMHAFT9blbcWQaBclYSiuOe91fZ+saa+H5
 6hKHRpcbioPU1aKjxJUtqgkeWIPFToRFC41Q9n7JqBfgBMNYjWzsnfjk4uUW4OVMA49XXSP88TK
 8FEZZzYOWBk1AsSYi7vaqsBmcTpzKd7dv2qZzaxU11vFArV4Ihp7/gw25Fls+4y5ajGE9ZtZdVb
 MvsEuirDSLFWMtQu7qWFZtEjrmxyBJJBi8qIPlTsDdniP4s9qYoluE2XoNf7vJ9diw0jkClSY1c
 EPF4m2kwqLPKHJSYSbfJ8FQ9vl2vwPuNVE9xWn0DbjT0+92hAvJyxun3vyUtoCzYz6Qq8nlVc9H
 43CtlJJ0mBsWW383L0kAaBb+C6JHWUokvNAwNRQrTZ8K3R3Ph04i4O7jq/4fFGyKC4odOeqVexn
 CNzli/dxKlhOvuiZq2Q==
X-Proofpoint-GUID: umUYgbXXksm38JKgsgy-7QKd7Snswv8a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094

This lets you do things like:

	struct drm_gem_object *obj __free(gem_put) =
		drm_gem_object_lookup(file, handle);

or:

	guard(gem_ref)(obj);

And get automagic drm_gem_object_put()s, to simplify error unwinding,
and such.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 include/drm/drm_gem.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/drm/drm_gem.h b/include/drm/drm_gem.h
index ed329408acbe..3f21a81f6f7c 100644
--- a/include/drm/drm_gem.h
+++ b/include/drm/drm_gem.h
@@ -34,6 +34,7 @@
  * OTHER DEALINGS IN THE SOFTWARE.
  */
 
+#include <linux/cleanup.h>
 #include <linux/kref.h>
 #include <linux/dma-buf.h>
 #include <linux/dma-resv.h>
@@ -586,6 +587,9 @@ drm_gem_object_put(struct drm_gem_object *obj)
 		__drm_gem_object_put(obj);
 }
 
+DEFINE_FREE(drm_gem_put, struct drm_gem_object *, if (!IS_ERR_OR_NULL(_T)) drm_gem_object_put(_T))
+DEFINE_LOCK_GUARD_1(drm_gem_ref, struct drm_gem_object, drm_gem_object_get(_T->lock), drm_gem_object_put(_T->lock))
+
 int drm_gem_handle_create(struct drm_file *file_priv,
 			  struct drm_gem_object *obj,
 			  u32 *handlep);
-- 
2.56.1

