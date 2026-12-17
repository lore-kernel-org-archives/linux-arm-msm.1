Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530405;
	b=IXpMZOhiVvnKG/PQOnvpvZ1xHiFoDqJAqHP1W4xiwfFYqeeShtoIt/+2dAsqQsKHp/E9
	 noV7LxwXzxp1N9NfqSmUBixlr2gId8WiZKKlvIrahK4v3VgCAhP2vB5NdNsAfu7jqh7qt
	 Es17Uxqd4K8ybbXrAQIvKVPXxRudWAhV+TPV1ui7TZlxY63oa/3ffPA+UxxYwf0P+dU5+
	 3WIJgzHKwnin0LqkqbHCdcctkbzIxzZSKvyCaT57pgx+EC8OPI+eqBrR2iSeoxPabt2to
	 Jvo2FEsds3z6uiRbjdyN7Y1Oz7J5ptXFo6J23XpT/Lfdh9J6VbuDpvcpKrPBPfgaKPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530405;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
	b=RfaCf8EqTKSPCwQnT0nK4C/qsv3D1zaYzfgXM/jv5giMgqEHvrVfO0QssV41Z/hBiCV7
	 vOeLz/xWk2n3kE0A9Z6gavOPs1N/8TV7dU2s0g4ExiHvG1H/GQDT839lBCyeFqcMR2Hrf
	 BU9P/yDnFnyZfHc3W6PSC1gk699IZZpWagcCWbrn1skuD5egchHiBSYKhX46XEYtYJsVw
	 riL2Y77lxgn76kbtPKSZ6svB9oykAQcHLAYbnGRACic7LC6lRUTgX38eSJAloSDXZ5DTY
	 4TKs6ia9uB6ZDAAMCpHMQPD49Z98khI+tpHCRH/kTEz5g/MLvsPUoV/lijwwlPyR7Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HQSmcVWU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B2acia5z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6AE606A33E
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD6AE606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HQSmcVWU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B2acia5z
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8qRs674174
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=AvZRlWdP8lE
	OVKYNb/e9748j5Krkymf+L3K/kjbe74I=; b=HQSmcVWUfrCRngGDwSqcgamp6lp
	nZfhwy2+Os9UXKBDNmsi4EBXaFwTYEIsxLWLkMquFPePu3z2x3m840PBskahONGw
	/gOKJExyPn4XVqzrltNkFX+jW1i54i7wLsYiaaTVdJXKCNovb5L9nDwkes/8hOKA
	87AUa1hmJAbhdNHgzAS7Rzqs2QUt7RC68FG5EJFNK5Nx5Eli6TGR+Nrox2s1S+To
	uPOg2rk3hRf94qrmWP9oJkkuHPQMJY0p0pOB5t0S8Wyuzw8U6CwQNzVlppAuREKl
	n3UL0+xChvKeor/WA45GLgDPDWpvgihNgCyS/D/ttYSTf/j7XUOtCokPV1g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce9yr4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:03 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2edd25534afso11259795ad.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530403; x=1798135203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
        b=B2acia5zNFaHhfj3DKG0UUyTRhD8vfp+RwMSCy5kGIMTGV4oSvIqHx74cfxCjgODfO
         h6t8v9NOqpIiQB0xmKo0QLWmCYWmZgm1UxoO0J4jHLfKrsYqRoHpRgHeTtxczzcB0jfl
         fCXlK3o0wL+iZlTPuSrNOFJ5X7jfyTzV15md9Xa7Byql3VLaV6zjgNq7uxvXKosUQAZE
         kdK4ube42wrgEux8JI8hQ0/bZXutGPDXuKL41EWB5a/JQ1ZWqaOVu/J7iS/5vMTiWgK6
         oIviZzLr73RUHTQdGt/aC+y9jQwrrP4zq6t6nY56/8/4vbpISaH/lID8oOHXAtvmQ42B
         XnRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530403; x=1798135203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
        b=nnTGIUFAVnT1seEHJS1Q+ltrfiP9itZT1JNZWOTEOf+ATJM0DVmSqNvup6ZtY07HXE
         EBVfL+qpOI1+kVcVbSN4hwLwLAyTbMsc0Lv5xFap3ZdEnESz+Tnsw+RPj1PQWeCH/0Pb
         vu6WdiQ2VGgUQo8gMyrbQXDmwGeF8QiCoo0a4Lw2A0zl2PdoUnULpHklOpBCokOBKXJ+
         ++pHN5sJGofw2SGSFT8fn2AGuLopWDER7Q/E9sJLb7e46B8+lJkBByvSzMqfYxAgFUoZ
         ibfKggv1PTwmiWb06eQseRHSI9qESxQErasgsmgrsQzFg8WomOPVD7/m7wnMznPrwjDl
         bUhg==
X-Forwarded-Encrypted: i=1; AL+hErFUoAqFqnyAfeCS5J8JXQdSwe7yFQGzUZmW6WqNloLeVjwmChZ6M7a+0AEWmjxB/o9UrrNPUkR6clrJW/1C@vger.kernel.org
X-Gm-Message-State: AB4q+uFZitAYQg0GdSUf6MXlA4WlZ+Y9uIZ51vQ9f/MDl5kq9oykSi5i
	HyxvSLQLClhE7Lmj52SQYfgoEqMyeaV8ZAZADrAbIhUnZXjEqJJWCTAy50355tAfySBtCoDzWU6
	nppmpdUcNiKdepGsAK+ikpTtx5+AqvFngC+tI+CAd03Na9+QCAFByj/3lx85MEN83x5uz
X-Gm-Gg: AZFdTZeNSZ8F9LCs7CJV524OuuJA5HVihjqD+p8w39T7lZ0nYDX1QoO/7vnwLnal1vW
	e4ETRCJN67nZzxpUhWJ9+uf64gDQb7ONzYj0NJvUhZ+h2o2E+cYQ6xyPxGk5Ue4157s02ckWLtQ
	3lymB5bFkk9/vgBP/T9asgMUDOQta+BjzEt+2g8bxMDLcB+2vdw+8t+t11O4j07P18oy/KgznP2
	LN48/94/1ELVgeMxUlJvV3aQY6944q0zbU0TZ45sW1yEv5yGmpj0y5PlSUKycdu1wySJcQ21ypi
	0PxqDJIFFn24JyrkKTS09kvhi0pt4EgurQ5wngYtcKDylHGhzj43Af8b6VMKFLWyu5l8duYIfSf
	8hHdm1g+fb39SAQwg7qbcIcW+aPNHAjEANN7r/+vpfO1BmZ5uXejIEg9o+yPIu545sVGsnWVp7C
	yGrCDM0GshusCds2v7mmJ8DIKXjGfX87rl4uuqU4bgysAulI3tC6LHX4XHijj4+Cscg+MRDuhe
X-Received: by 2002:a17:902:ef52:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f548cab2afmr25243245ad.55.1797530402545;
        Thu, 17 Dec 2026 10:00:02 -0800 (PST)
X-Received: by 2002:a17:902:ef52:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f548cab2afmr25242895ad.55.1797530402044;
        Thu, 17 Dec 2026 10:00:02 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm80221225ad.39.2026.12.17.10.00.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:01 -0800 (PST)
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
Subject: [PATCH v6 1/7] drm/gem: Add some cleanup
Date: Thu, 17 Dec 2026 09:59:47 -0800
Message-ID: <20261217175957.31567-2-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
References: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b242323 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=2Zyq88snInoEopLxAhUA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: HaL8zF3agQEGDr59Kx4oDD8a1-F999vm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX71DtiNfAeErG
 ff25U7yePa7xHiVtb8GX9mKFu8MB51e0um+SiAaykmNInhdD1ERDOSyT/77VhgRTU9R7g6VsPe3
 vNc3grBgzVspfv/PvY6jcUKsoMsmNGA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX+PbXK/VHiYvV
 KErXu65eTH7bT55dgtsGGAmjIQFS2+5Ywf5ZVokZfdBif2IVNI5+x8isateehW46iTiXx8xHoDJ
 iNrUBrirn68hdMfnt137rFkM8AVeoQRtVRcSxpaAtRLW83R2AlpIVebmls82G25XreNyJrQ/Wow
 khWOFZ9AI7MaapJUZHp+XhpOZwaqmC692nOKUS9BcbCU+rjkNBgx1yblUghH4JBw7ut4KT38fRH
 PKa/bwn7243rQdM8JC5bwmp4T5zlwQ9ZQCCDzVUubAlnNiDJeA12Z+UVoqtM+N3MfVLAKUbmWPb
 SfxYfrQpOu3uoKWJSbmlcLqVPxT44LcEflnxASgkeiEHIiwRQsWe4CEhKXGB/XKN4AsDp8Cjk+i
 aXrnCRHT9vTqE7QV27RPnkbdMXxgwEVrnJTczdxjFm+LwU3Kes0xjkrbVhExXY07/+avFUe0CeJ
 2X/R4UL2PS4riXmTEwQ==
X-Proofpoint-GUID: HaL8zF3agQEGDr59Kx4oDD8a1-F999vm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170071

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

